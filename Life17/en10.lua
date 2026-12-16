local A=L17
do
local a=A.V
local X,L,D,R,V=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b=a.L
local q,aQ,O,v,U=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local z=v.dice
local function J(p)return b(p[1],p[2])end
local h={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=h
local function u()return a.elapsed or 0 end
function a.jailed()return(U.prisonDays or 0)>0 end
local bw={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: +20 days'}},}v.ext.resp=function(I,p)h.resp=V(h.resp+p,0,100);return b(false,'Respect ')..(p>0 and'+'or'')..p..'.'end
v.ext.guard=function(I,p)h.guard=V(h.guard+p,0,100);return b(false,'Guards ')..(p>0 and'+'or'')..p..'.'end
v.ext.days=function(I,p)if not a.jailed()then return end;U.prisonDays=D(1,U.prisonDays+p);return(p>0 and b(false,'Term +')or b(false,'Term '))..p..b(false,' days.')end
local function a_(c,k,a2,aS)local E=z(100)<=30+c.stats[1]*4+O.craftLevel(c,24)/2
return v.fx(c,E and a2 or aS,k)..(E and b(false,' You held your ground.')or b(false,' It went badly.'))end
v.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(c,k)return a_(c,k,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(c,k)return a_(c,k,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(c,k)local E=z(12)<=c.stats[4];return v.fx(c,E and{guard=16,resp=8}or{guard=8,mood=4},k)..(E and b(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or b(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(c,k)local E=z(2)==1;return v.fx(c,E and{resp=8,satiety=12}or{satiety=-8,stress=4},k)..(E and b(false,' You won the queen of spades and ate her.')or b(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})v.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(c,k)local E=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return v.fx(c,E and{resp=14,stress=-6}or{resp=2,satiety=-6},k)..(E and b(false,' The pillow came back, and a blanket with it.')or b(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(c,k)local E=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return v.fx(c,E and{resp=16,mood=6}or{mood=2},k)..(E and b(false,' The post is running. She charges cheese.')or b(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(c,k)local E=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if E then h.dig=L(100,h.dig+12)end;return E and b(false,'"Third brick from the left." The brick is indeed loose.')or b(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(c,k)return a_(c,k,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(c,k)local E=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return v.fx(c,E and{health=10,stress=-12}or{guard=-5,stress=3},k)..(E and b(false,' A week by the river. The steamers hooted for you personally.')or b(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(c,k)h.dig=L(100,h.dig+10);return v.fx(c,{mood=4},k)..b(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local aR={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function h.has(d)local r=q.Cities()[d]return r and not r.ghost and(q.Countries()[r.country].cap==d or r.class>=3 and a.roll(d,611,3)==1)or false
end
function h.town(d)if not d or h.has(d)then return d end
local o,i=q.xy(q.cityHex(d));local bi,aT
for g,r in ipairs(q.Cities())do if r.country==q.Cities()[d].country and h.has(g)then local k,C=q.xy(q.cityHex(g));local t=(k-o)^2+(C-i)^2;if not aT or t<aT then bi,aT=g,t end end end
return bi or d
end
function h.enter(aJ)local d=q.S(a.hero)local av=aJ>7 and h.town(d)or d
h.from=nil
if av and av~=d then
h.from=d
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=q.cityHex(av);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();q.updateRoutes()aQ.onArrive(av);if a.Store.swapActiveTown then a.Store.swapActiveTown(av)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..q.title(q.Cities()[av])..'.')end
h.act,h.resp,h.guard,h.dig,h.total,h.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,aJ,0
h.terms,h.asked,h.next=h.terms+1,-99,u()+8+z(4)v.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local e=a.Politics
if e then
for d,B in pairs(e.fame)do e.fame[d]=B<0 and B or X(B*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for I,F in ipairs(aQ.contacts)do F.trust=D(5,X((F.trust or 14)*0.75))end
if h.terms<=2 then v.push(h.terms==2 and'jail_back'or'jail_first',{})else h.next=u()+3 end
end
function h.parole()local c=a.person
if h.served*2<h.total then return false,b(false,'You may ask after half of the term.')end
if u()-h.asked<14 then return false,b(false,'The board meets every two weeks.')end
return A.tx(function()h.asked=u()local bI=V(h.guard-10+c.stats[5]*2+X(O.craftLevel(c,14)/3)-h.terms*8,3,92)if z(100)<=bI then
U.prisonDays=1
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function h.escape()local c=a.person
return A.tx(function()local E=z(100)<=45+c.stats[2]*3+X(O.craftLevel(c,24)/4)if E then
local an=U.prisonDays
U.prisonDays=0
local d=q.S(a.hero)or 1
U.openCase(d,b(false,'Escape'),200,L(120,an+40),10)
if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')
a.screen=q.S(a.hero)and'place'or'map'else
h.dig=20;h.guard=D(0,h.guard-30)U.prisonDays=L(160,U.prisonDays+25);h.total=h.total+25;c.health=D(8,c.health-10)a.err=b(false,'Caught at the wall. Term +25 days.')
end
return true
end)end
local function aq(c)if not a.jailed()then
if h.from and h.total>0 then local j=8;c.cash=c.cash+j;a.err=b(false,'You are free. This is ')..q.title(q.city(a.hero))..b(false,'; you were given $8 for the way home.');a.log(b(false,'Prison'),a.err);h.from=nil end
return
end
h.served=h.served+1
local k=h.act
local function au(j)c.stress=V((c.stress or 0)+j,0,100)end
if k=='quiet'then au(-4);if h.served%3==0 then h.guard=L(100,h.guard+1)end
elseif k=='work'then c.cash=c.cash+1;au(-1);h.guard=L(100,h.guard+1);if h.served%4==0 then O.gainCraft(c,3,1)end
elseif k=='books'then au(-3);if h.served%3==0 then O.gainCraft(c,h.served%2==0 and 14 or 13,1)end
elseif k=='gym'then au(-2);O.heal(c,1);if h.served%4==0 then O.gainCraft(c,24,1)end;a.Odds.grow(1,3)elseif k=='gang'then
h.resp=L(100,h.resp+1);if h.served%2==0 then h.guard=D(0,h.guard-1)end
if h.served%5==0 then O.gainCraft(c,24,1)end
elseif k=='dig'then
h.dig=L(100,h.dig+4+X(c.stats[1]/4));au(1)if z(100)<=(h.guard<35 and 5 or 3)then
U.prisonDays=L(160,U.prisonDays+20);h.total=h.total+20;h.dig,h.guard,h.act=0,D(0,h.guard-25),'quiet'
a.log(b(false,'Prison'),b(false,'The tunnel was found. Term +20 days.'))end
end
if h.resp<12 and z(12)==1 then c.health=D(8,c.health-6);au(6);a.log(b(false,'Prison'),b(false,'At night they took your blanket and parcel.'))end
if u()>=h.next and U.prisonDays>2 and not v.q[1]then
h.told=h.told or{}local an={};for G,l in ipairs(aR)do if not h.told[G]then an[#an+1]=G end end
if#an==0 then h.told={};for G=1,#aR do an[G]=G end end
local G=an[z(#an)];local g=aR[G]
if v.push(g,{})then h.told[G]=1;h.last=g;h.next=u()+7+z(6)end
end
end
local function aW()local c=a.person
if not a.jailed()then a.screen=q.S(a.hero)and'place'or'map';return end
local t=U.prisonDays
a.header(b(false,'Prison of ')..q.title(q.city(a.hero)),b(false,'left ')..t..b(false,' days of ')..D(h.total,t+h.served)..(h.terms>1 and b(false,' · sentence number ')..h.terms or''))
a.bar(70,b(false,'Health'),c.health,100)a.bar(102,b(false,'Stress'),c.stress or 0,100)a.bar(134,b(false,'Respect'),h.resp,100)a.bar(166,b(false,'Guards'),h.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)
for G,k in ipairs(bw)do
local i=230+(G-1)*60
local bq=h.act==k[1]a.card(8,i,464,55,function()A.tx(function()h.act=k[1]end)end)if bq then a.box(11,i+3,458,49);a.box(12,i+4,456,47)end
a.bold(20,i+5,(bq and'● 'or'')..J(k[2])..(k[1]=='dig'and h.dig>0 and' · '..h.dig..'%'or''),440,19)
a.text(20,i+30,J(k[3]),440,16)end
a.btn(8,598,228,56,b(false,'One day'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,t>7 and b(false,'A week')or b(false,'Serve the rest'),function()a.Week.advanceTurn(L(7,t))end)
if h.dig>=100 then a.btn(8,660,228,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, 25 more days. If you get away, this country will be looking for you.'),h.escape,b(false,'Run'))end)
else a.btn(8,660,228,56,b(false,'Ask for parole'),function()local E,W=h.parole();if not E then a.err=W end end)end
a.btn(244,660,228,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
local function al()h.from=nil;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last='quiet',15,50,0,0,0,0,-99,0,nil end
A.reg('prison',{
reset=al,day_step=aq,extra=function()return{a=h.act,r=h.resp,g=h.guard,d=h.dig,t=h.total,s=h.served,n=h.terms,k=h.asked,x=h.next,l=h.last,f=h.from}end,setExtra=function(o)al();h.from=o.f;h.act,h.resp,h.guard,h.dig,h.total,h.served,h.terms,h.asked,h.next,h.last=o.a or'quiet',o.r or 15,o.g or 50,o.d or 0,o.t or 0,o.s or 0,o.n or 0,o.k or-99,o.x or 0,o.l end,
screens={prison=aW},})
end
do
local a=A.V
local X,L,D,R,V=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aN=a.L,a.roll
local q,ad,aQ,O,v,s=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local z=v.dice
local function J(p)return b(p[1],p[2])end
local function u()return a.elapsed or 0 end
local f={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=f
local ax={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}f.LINES=ax
function f.level(d,aC)local C=f.budget[d];return C and C[aC]or 100 end
local function aY(r,N)if not N[4]or N[1]=='social'then return true end
for I,g in ipairs(N[4])do local ae=r.services[g];if ae and ae.count>0 then return true end end
return false
end
function f.cost(d,N,Z)local r=q.Cities()[d]if not aY(r,N)then return 0 end
local _,j=0,0
for I,g in ipairs(N[4]or{})do if r.services[g]then j=j+1;_=_+a.Works.loss(d,g)end end
return R(s.potential(d)*0.92*N[3]*(Z or f.level(d,N[1]))/100*(j>0 and 1-0.8*_/j or 1))
end
function f.spending(d)local j=0;for I,N in ipairs(ax)do j=j+f.cost(d,N)end;return j+(f.debt>0 and s.mayorCid==d and 24 or 0)end
function f.change(d,aC,t)if s.mayorCid~=d then return false end
local bv=f.level(d,aC)local Z=V(bv+t,0,150)
if Z==bv then return false end
return A.tx(function()f.budget[d]=f.budget[d]or{}f.budget[d][aC]=Z~=100 and Z or nil
if t<0 then s.changeApproval(d,-2)end
ad.refresh();a.Town.touch()if Z==0 then a.log(b(false,'Mayor'),b(false,'Funding stopped: ')..aC..'.')end
return true
end)end
function f.mood(d)local j,r=0,q.Cities()[d]for I,N in ipairs(ax)do
if aY(r,N)then j=j+N[5]*(f.level(d,N[1])-100)/100
elseif N[1]=='care'or N[1]=='edu'then j=j-0.5 end
end
return j+a.Works.mood(d)end
local function bJ(r,t)
local C=f.budget[r.id or 0]if not C or r.ghost then return end
for I,N in ipairs(ax)do
local Z=C[N[1]]if Z then
local B=N[6]if B then t[B]=V((t[B]or 5)+R((Z-100)/25*(B=='care'and 0.9 or 0.7)),0,10)end
if Z<50 and N[4]then for I,g in ipairs(N[4])do local ae=r.services[g];if ae then ad.setOpen(r,g,Z==0 and 0 or math.ceil(ae.open/2))end end end
end
end
end
function f.deposit(d)return 50+(q.Cities()[d].class or 1)*35 end
function f.checks(d)local c=a.person
local a3=a.Past and a.Past.hero(c)or 0
local bp=a3>0 and 35 or 45
local bK=not(c.traits and c.traits.record)or u()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(c.edu or 1)>=2},{b(false,'fame ')..s.getFame(d)..b(false,' of ')..bp,s.getFame(d)>=bp},{b(false,'half a year of work')..(a3>0 and b(false,' (not for a war hero)')or''),a3>0 or(c.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),c.housing~='none'and c.homeCid==d},{b(false,'no record in the last 3 years'),bK},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(f.deposit(d)),c.cash>=f.deposit(d)},}end
function f.nominate(d)for I,F in ipairs(f.checks(d))do if not F[2]then return false,b(false,'Condition not met: ')..F[1]..'.'end end
if s.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if u()-s.lastRunDay<182 then return false,b(false,'Next election in ')..(182-u()+s.lastRunDay)..b(false,' days')end
return A.tx(function()local c=a.person
c.cash=c.cash-f.deposit(d)s.lastRunDay=u()f.camp={cid=d,day=u()+28,pts=0,deb=u()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ad.mayor(q.Cities()[d])..'.')return true
end)end
v.ext.appr=function(I,p)local F=s.mayorCid;if F>0 then s.changeApproval(F,p);return b(false,'Approval ')..(p>0 and'+'or'')..p..'%.'end end
v.ext.treas=function(I,p)local F=s.mayorCid;if F>0 then s.ensureCityGov(F);s.treasury[F]=s.treasury[F]+p;return b(false,'Treasury ')..(p>0 and'+$'or'-$')..math.abs(p)..'.'end end
v.ext.susp=function(I,p)f.susp=V(f.susp+p,0,100);return p>0 and b(false,'People may find out.')or nil end
v.ext.votes=function(I,p)if f.camp then f.camp.pts=f.camp.pts+p;return b(false,'Votes ')..(p>0 and'+'or'')..p..'.'end end
v.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(c,k)local E=z(12)<=c.stats[4];return v.fx(c,{votes=E and 8 or-3,stress=5},k)..(E and b(false,' The knitters put down their needles.')or b(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(c,k)local E=z(12)<=c.stats[5];return v.fx(c,{votes=E and 9 or-4},k)..(E and b(false,' Even your rival laughed. Then regretted it.')or b(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(c,k)local ak=a.Past and a.Past.hero(c)or 0;return v.fx(c,{votes=ak>0 and 11 or c.vet and-5 or-6},k)..(ak>0 and b(false,' The hall stood up.')or c.vet and b(false,' Nobody wants to hear about a lost war.')or b(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are $120 and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{cash=120,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=120,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give $60 from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take $80 for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · $40'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(c,k)return v.fx(c,f.susp>20 and{appr=-10,susp=12}or{appr=8},k)..(f.susp>20 and b(false,' He found something extra in them.')or b(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local ay={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function f.fall(ao)f.camp=nil
if s.mayorCid<=0 then return end
s.mayorCid=0;s.lastRunDay=u()a.person.jobTitle=nil
s.lastActionMsg=ao
f.susp,f.took,f.terms,f.debt=0,0,0,0
a.log(b(false,'Dismissed'),ao)end
function f.onCase(bj,aJ)if f.camp then
f.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local d=s.mayorCid
if d<=0 then return end
s.changeApproval(d,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(bj)..b(false,'. Approval -25%.'))if aJ>=21 or s.approval[d]<35 then f.fall(b(false,'The council dismissed you pending trial: ')..a.lower(bj)..'.')end
end
function f.reelect(c,d)local I,I,aG=s.ensureCityGov(d)local _=V(R(aG*0.82+8-f.susp/4)+z(9)-5,5,92)f.terms=f.terms+1
if f.terms>=3 then f.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if _>=51 then
s.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ').._..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ').._..'%.')end
else f.fall(b(false,'The term is over and the election lost: ').._..'%.')end
end
local function aq(c,K)local F=f.camp
if not F then return end
if u()>=F.deb and not F.done and q.S(a.hero)==F.cid then F.done=1;v.push('debate',{c=F.cid})end
if u()>=F.day then
f.camp=nil
s.campPts=F.pts
if q.S(a.hero)~=F.cid then s.lastActionMsg=b(false,'You were not in town on election day and lost.');a.log(b(false,'Election'),s.lastActionMsg)
else s.runForMayor(F.cid,true)end
s.campPts=nil
if K then K.stopReason=s.lastActionMsg end
end
end
function f.week(c,d,K)local j=f.mood(d)if s.approval[d]>65 then j=j-1 end
if q.S(a.hero)~=d then f.away=f.away+1;if f.away>=2 then j=j-4 end else f.away=0 end
if f.debt>0 then f.debt=D(0,f.debt-21)end
f.susp=D(0,f.susp-1)if f.susp>8 and z(100)<=f.susp/4 then
a.EduLaw.openCase(d,b(false,'Bribery'),120+f.took*2,45,7)if K then K.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
f.susp=0
return 0
end
if u()>=f.next and q.S(a.hero)==d and s.mayorCid==d then
local g=ay[z(#ay)]if g~=f.last and v.push(g,{c=d})then f.last=g;f.next=u()+12+z(12)end
end
return j
end
local function bO()local d=s.mayorCid
local c=a.person
if d<=0 or q.S(a.hero)~=d then a.screen='politics';return end
local r=q.Cities()[d]local b9,aE,aG=s.ensureCityGov(d)local b4,b6,aL=s.cityBudgetNumbers(d)local function H(aj)return function()local E,W=aj();if not E then a.err=W or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..q.title(r),b(false,'treasury ')..a.dollars(aE)..(aL>=0 and' +'or' ')..aL..b(false,'/wk · approval ')..aG..'%')a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})
if a.filter==1 then
local i=206
for I,N in ipairs(ax)do
local Z,bR=f.level(d,N[1]),aY(r,N)a.bold(14,i+4,J(N[2]),226,19)if bR then
for g=1,6 do local o=14+(g-1)*26;if Z>=g*25 then a.ink(o,i+33,22,12)else a.box(o,i+33,22,12)end end
a.text(176,i+29,Z..'%',64,18)
a.bold(240,i+16,'$'..f.cost(d,N),74,20,true)a.btn(318,i+4,74,48,'-',H(function()return f.change(d,N[1],-25)end))a.btn(398,i+4,74,48,'+',H(function()return f.change(d,N[1],25)end))else
a.text(14,i+30,b(false,'none in town, people travel'),296,16)
a.btn(318,i+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,i+57,466,i+57)i=i+61
end
a.bold(14,i+12,b(false,'Tax ')..b9..'%',226,20)a.btn(244,i+4,110,48,'-2%',H(function()return s.adjustTax(d,-2)end))a.btn(362,i+4,110,48,'+2%',H(function()return s.adjustTax(d,2)end))
i=i+60
a.text(14,i,b(false,'taxes $')..b4..b(false,' · spending $')..b6..b(false,' · result ')..(aL>=0 and'+'or'')..aL..b(false,' a week'),452,18)local a6=f.mood(d)a.wrap(b(false,'Mood from the budget: ')..(a6==0 and'0'or(a6>0 and'+'or'')..string.format('%.1f',a6))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),i+26,444,22,3)
elseif a.filter==2 then
local i=206
local as,k,C=a.Town.menu(d,0,7,606)local bs=a.Town.site(d)for l=k,C do
local W=as[l]local m=W[1]local ae=type(m)=='number'and(r.services[m]or r.business[m])local aH,aP=0,nil
for I,y in pairs(a.Town.own[d]or{})do if y.k=='m'and y.s==tostring(m)then if y.w then aP=L(aP or 99,y.w)else aH=aH+1 end end end
local bn=m=='park'and aH+((r.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or D(ae and ae.open or 0,aH)a.bold(14,i+3,J(W[2]),300,19)a.text(14,i+28,(aP and(b(false,'building, weeks: ')..aP)or(bn>0 and b(false,'have: ')..bn or b(false,'none')))..' · '..J(W[5]),316,16)
local aK=bs and a.Works.plan(d,bs,'build',tostring(m),'city')a.btn(336,i+2,136,48,aK and a.dollars(a.Works.usual(d,aK))or b(false,'no land'),function()if aK then a.Works.tender(aK)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,i+53,466,i+53)i=i+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(d)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),aG,100)a.text(16,246,b(false,'Weeks to the election: ')..s.termWeeksLeft..b(false,' · salary $')..s.mayorSalary()..b(false,'/wk · term ')..(f.terms+1)..b(false,' of 3'),448,17)
local i=276
local function C(bX,aj)a.btn(8,i,464,54,bX,aj);i=i+60 end
C(b(false,'Receive citizens · 3 h · approval +4'),H(function()if u()-f.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return A.tx(function()f.meet=u();s.changeApproval(d,4);O.gainCraft(c,16,2);c.stress=L(100,(c.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))C(b(false,'Ask the capital for money · 2 h'),H(function()if u()-f.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-u()+f.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()f.grant=u()local E=z(100)<=35+X(O.craftLevel(c,16)/2)+c.stats[5]*2
local j=120+(r.class or 1)*110
if E then s.treasury[d]=aE+j;a.err=b(false,'The capital gave ')..a.dollars(j)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))C(f.debt>0 and b(false,'Town loan: left ')..a.dollars(f.debt)or b(false,'Take a town loan of $600'),H(function()if f.debt>0 then return false,b(false,'Repaid at $24 a week.')end
return A.tx(function()f.debt=690;s.treasury[d]=aE+600;a.err=b(false,'The treasury is refilled. Repay $24 a week.');return true end)end))C(b(false,'Take $60 from the treasury for yourself'),function()
a.confirm(b(false,'Dip into the treasury?'),b(false,'The money is yours, but auditors may find the trail. Then a trial, dismissal and up to a month and a half in jail.'),H(function()
if aE<60 then return false,b(false,'The treasury is empty.')end
return A.tx(function()s.treasury[d]=aE-60;c.cash=c.cash+60;f.took=f.took+60;f.susp=L(100,f.susp+22);a.err=b(false,'Nobody noticed. It seems.');return true end)
end),b(false,'Take'))end)C(b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()A.tx(function()f.fall(b(false,'You resigned of your own accord.'))end);a.screen='politics'end,b(false,'Resign'))
end)if s.lastActionMsg then i=a.wrap(s.lastActionMsg,i+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or -$300 the council removes you. Two weeks out of town cost votes too.'),D(i+6,660),444,21,3)
else
local t=r.d
local i=212
local function aO(j,p)a.bold(16,i,j,170,19);for g=1,10 do local o=190+(g-1)*22;if g<=p then a.ink(o,i+4,18,14)else a.box(o,i+4,18,14)end end;a.bold(416,i,tostring(p),50,20,true);i=i+36 end
aO(b(false,'Health care'),t.care);aO(b(false,'Cleanliness'),t.clean);aO(b(false,'Safety'),t.safe);aO(b(false,'Roads'),t.road)
i=i+6
local function aD(k,C)a.text(16,i,k,270,18);a.bold(280,i,tostring(C),186,19,true);i=i+30 end
aD(b(false,'People'),a.num(t.pop));aD(b(false,'Looking for work'),a.num(t.seek));aD(b(false,'Poor'),a.num(t.poor));aD(b(false,'Firms'),a.num(r.firms))
aD(b(false,'Born and died a year'),a.num(t.births)..' / '..a.num(t.deaths))local M,Q=a.Past.ruinText(d)if M then i=a.wrap(b(false,'The town is recovering: ')..M..'.',i+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(d)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function al()f.budget,f.camp,f.susp,f.took,f.terms,f.next,f.meet,f.grant,f.debt,f.away,f.last={},nil,0,0,0,0,-99,-99,0,0,nil end
A.reg('mayor',{reset=al,day_step=aq,city_mod=bJ,extra=function()return{b=f.budget,c=f.camp,s=f.susp,t=f.took,n=f.terms,x=f.next,m=f.meet,g=f.grant,d=f.debt,a=f.away,l=f.last}end,setExtra=function(o)al()f.budget,f.camp,f.susp,f.took,f.terms,f.next,f.meet,f.grant,f.debt,f.away,f.last=o.b or{},o.c,o.s or 0,o.t or 0,o.n or 0,o.x or 0,o.m or-99,o.g or-99,o.d or 0,o.a or 0,o.l
if next(f.budget)and#q.Cities()>0 then ad.refresh()end
end,deal_cards=function(ah)if f.camp then ah[#ah+1]={b(false,'Mayoral election in ')..D(0,f.camp.day-u())..b(false,' days · for you ')..s.pollSupport(f.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=bO},})
end
do
local a=A.V
local X,L,D,R,V=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aN=a.L,a.roll
local q,ad,by,P,at,s,f,aa,v=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function J(p)return b(p[1],p[2])end
local function u()return a.elapsed or 0 end
local z=v.dice
local e={}a.Power=e
local function al()e.st,e.dirt,e.honor,e.next,e.know,e.fell,e.no,e.app,e.perm,e.deny,e.trail,e.deal,e.pick='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil end
al()function e.epoch(d)return d and e.fell[d]or 0 end
function e.law(d)return aN(q.Cities()[d].country or 1,971,10)end
function e.takes(d)local r=q.Cities()[d]if not r or r.ghost or s.mayorCid==d then return false end
local bo,br=e.law(d),r.d and r.d.safe or 5
if bo>=8 or br>=9 then return false end
return aN(d*61+e.epoch(d),972,60)+(8-bo)*5+(8-br)*3>=44
end
local bz={{false,'weak'},{false,'so-so'},{false,'strict'}}function e.lawWord(d)local j=e.law(d);return J(bz[j<=3 and 1 or j<=7 and 2 or 3])end
local function a9(d,am)local j=5+e.law(d)*3+(q.Cities()[d].d.safe or 5);return V(am and X(j/2)or j,3,45)end
e.risk=a9
local function b2(d,G)local b_=at.razeMan(P.plan(d)[G])return R((q.Cities()[d].class or 1)*18+b_*2*at.wage(d)*0.35+at.anger(d,G)*7)
end
function e.price(d,l)local r=q.Cities()[d]local j=l.k=='plot'and b2(d,l.i)or l.k=='case'and R(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(r.class or 1)*30)*(l.f==4 and 2 or 1)+D(0,60-e.chance(d,l.f,l.b,l.d))*2
return D(20,R(j/5)*5)end
function e.take(d,G,b0)local y=P.plan(d)[G]local M={k='lot',c=b0}if y.t=='obj'then M.b,M.bk='bld',y.k
elseif y.t=='park'or y.t=='church'or y.t=='bank'or y.t=='club'then M.b,M.bk='bld',y.t
elseif y.t=='own'and y.o.k=='m'then M.b,M.bk='bld',tonumber(y.o.s)or y.o.s
elseif y.t=='own'and y.o.k=='clear'then M.b=nil
elseif y.t=='free'then M.b=nil
elseif P.LAND[y.t]then M.b=y.t
else return false end
at.drop(d,y)P.own[d]=P.own[d]or{}P.own[d][G]=M
P.touch();ad.refresh()return true
end
function e.forSale(y)
return y.t=='obj'and ad.private(y.k)end
function e.unseat(d)e.fell[d]=(e.fell[d]or 0)+1;e.no[d]=nil;if e.app and e.app.c==d then e.app=nil end end
function e.canAsk(d,G)local y=P.plan(d)[G]if s.mayorCid==d then return false end
return y.t=='obj'and not(y.k>=5 and y.k<=8 or y.k==14)or y.t=='park'or y.t=='church'or y.t=='own'and y.o.k=='m'and not y.o.w
end
function e.buyPrice(d,G)local y=P.plan(d)[G]local r=q.Cities()[d]local bY=(by.homePrice(r)or 400)*0.06*(G<=36 and 1.25 or 1)local ae,bL=P.grade(d,y.k,y.u)local bG=(y.k==13 and 1500 or y.k==21 and 4200 or 420)*(bL and 0.4 or 0.6+ae*0.05)
return R((bY+bG)/5)*5
end
function e.buy(d,G)local y,c=P.plan(d)[G],a.person
if not e.forSale(y)then return false,b(false,'This building is not for sale.')end
local j=e.buyPrice(d,G)if c.cash<j then return false,b(false,'You are short of ')..a.dollars(j-c.cash)..'.'end
return A.tx(function()c.cash=c.cash-j
a.log(b(false,'Land'),b(false,'Bought together with the plot: ')..ad.placeName(y.k)..', '..a.dollars(j)..'.')return e.take(d,G,j)end)end
function e.shut(d,G)local y=P.plan(d)[G]
local l=y.t=='own'and y.o
if not l or l.k~='firm'then return false end
local B,j=at.firm(l.f)if not B then return false end
return A.tx(function()if(B.acqK or 0)>0 then at.drop(d,{t='obj',k=B.acqK,u=B.acqU})end
local b5=aa.retail(B)aa.closeAndSellFirm(j)
P.own[d][G]={k='lot',b='bld',bk=b5 and 19 or 13,c=P.landPrice(d,G)or 20}for x,w in pairs(P.own[d])do if w.f==B.id and w.k~='lot'then P.own[d][x]={k='lot',b='bld',bk=13,c=20}end end
P.touch()return true
end)end
function e.offer(d,l,am)
local c,j=a.person,e.price(d,l)*(am and 2 or 1)if c.cash<j then return false,b(false,'You are short of ')..a.dollars(j-c.cash)..'.'end
if u()-(e.no[d]or-999)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if not a.Week.spend(60)then return false,a.err end
return A.tx(function()local a7=ad.mayor(q.Cities()[d])if not e.takes(d)then
e.know[d]={e.epoch(d),0};e.no[d]=u()s.addFame(d,-5)if z(100)<=20+e.law(d)*5 then
a.EduLaw.openCase(d,b(false,'Attempted bribery'),R(j/2),15,7)
e.msg=a7..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else e.msg=a7..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
c.cash=c.cash-j
e.know[d]={e.epoch(d),1}if l.k=='plot'then e.take(d,l.i,j)elseif l.k=='permit'then e.perm[e.key(d,l.f,l.b)]={t=u()+180,d=l.d};if e.app and e.app.c==d then e.app=nil end
elseif l.k=='case'then a.EduLaw.legalCase=nil end
e.trail[#e.trail+1]={c=d,s=j,r=a9(d,am),w=12}e.msg=a7..(l.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or l.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))
a.log(b(false,'Town Hall'),b(false,'You came to terms with the mayor: ')..a.dollars(j)..'.')return true
end)end
function e.ask(d)local c=a.person
if c.cash<5 then return false,b(false,'You need $5 for drinks.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()c.cash=c.cash-5
e.know[d]={e.epoch(d),e.takes(d)and 1 or 0}return true
end)end
function e.known(d)local g=e.know[d];if g and g[1]==e.epoch(d)then return g[2]==1 end end
function e.go(l)e.deal=l;e.msg=nil;a.screen='bribe'end
local function bN()local d,l=q.S(a.hero),e.deal
if not d or not l or s.mayorCid==d or l.k=='case'and not a.EduLaw.legalCase and not e.msg then a.screen=d and'place'or'map';return end
local r=q.Cities()[d]a.header(b(false,'A talk without witnesses'),q.title(r))
if e.msg then
local i=a.wrap(e.msg,100,444,30)a.btn(8,D(300,i+24),464,68,b(false,'Go on'),function()e.msg,e.deal=nil,nil;a.screen=l.k=='plot'and'town'or l.k=='permit'and'business'or'place'end)return
end
local g=e.known(d)a.bold(16,78,b(false,'Mayor: ')..ad.mayor(r),448,22)
a.text(16,110,g==nil and b(false,'You do not know whether he takes money.')or g and b(false,'They say he takes. And is building a villa.')or b(false,'They say he is honest. A pity.'),448,19)
a.text(16,136,b(false,'Order in the country: ')..e.lawWord(d)..b(false,' · in the town ')..r.d.safe..'/10',448,19)a.line(14,168,466,168)a.bold(16,180,b(false,'What you need'),448,20)local bc=l.k=='plot'and b(false,'The whole plot, to be cleared: ')..P.nameOf(d,l.i)or l.k=='case'and b(false,'Close the case: ')..a.lower(a.EduLaw.legalCase.charge)or b(false,'A permit: ')..e.title(l.f,l.b)
local i=a.wrap(bc..'.',208,444,25,3)+12
local j=e.price(d,l)local function H(aj)return function()local E,W=aj();if not E then a.err=W or b(false,'Not now.')end end end
if g==nil then a.btn(8,i,464,62,b(false,'Ask around first · 2 h, $5'),H(function()return e.ask(d)end));i=i+72 end
local function C(am)local m=j*(am and 2 or 1)a.btn(8,i,464,62,b(false,'An envelope · ')..a.dollars(m)..b(false,' · found out: ')..a9(d,am)..'%',function()a.confirm(b(false,'Offer a bribe?'),a.dollars(m)..b(false,'. An honest mayor refuses and may call the police. A corrupt one does it at once, but for three months it may come to light: then a trial.'),H(function()return e.offer(d,l,am)end),b(false,'Offer'))
end)i=i+72
end
C(false);C(true)a.wrap(b(false,'A double envelope covers the secretary too, so there is less talk. After a scandal the new mayor must be sounded out again.'),i+8,444,23,4)
a.bottom(a.go(l.k=='plot'and'town'or l.k=='permit'and'permit'or'place'))end
local bB={3,1,1,1,2}function e.key(d,B,C)return d..':'..B..':'..C end
function e.needs(B)return B==3 or B==4 or B==5 end
function e.title(B,C)return a.lower(b(aa.FORMATS[B][2],aa.FORMATS[B][3]))..', '..a.lower(aa.branchName(C))end
function e.granted(d,B,C)local o=e.perm[e.key(d,B,C)];return o and o.t>u()and o or nil end
function e.chance(d,B,C,t,aV)local r=q.Cities()[d]local F,j=r.class or 1,P.districts(r)local az,bm=t==1 and j>1,t==j and j>1 or j==1
local aA=r.d or{}local b3=(aA.poor or 0)/D(1,aA.pop or 1)
local bW=(aA.seek or 0)/D(1,(aA.seek or 0)+(aA.work or 0))local Q={}local function S(p,ba,aX)p=R(p);if p~=0 then Q[#Q+1]={p,ba,aX}end;return p end
local m=62
m=m+S(-bB[C]*(B==3 and 6 or 11)*(az and 1.7 or bm and 0.6 or 1)*(aV and 0.4 or 1),'дым и грохот','smoke and noise')
m=m+S(-(F-1)*(az and 13 or bm and 2 or 6),az and'центр богатого города'or'город небедный',az and'the centre of a rich town'or'the town is not poor')m=m+S(L(26,b3*45),'городу нужны деньги','the town needs money')m=m+S(L(24,bW*170),'людям нужна работа','people need jobs')
if az and F>=2 then m=m+S(-10,'жители центра напишут жалобу','the centre will complain')end
m=m+S(L(8,s.getFame(d)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then m=m+S(-12,'у вас судимость','you have a record')end
table.sort(Q,function(o,i)return math.abs(o[1])>math.abs(i[1])end)return V(m,2,97),Q
end
function e.fee(d)return 8+(q.Cities()[d].class or 1)*8 end
function e.filterCost(B)return R(aa.FORMATS[B][4]*0.22)end
function e.file(d,B,C,t,aV)
local c,j=a.person,e.fee(d)if e.app then return false,b(false,'One paper is already being considered.')end
local g=e.key(d,B,C)if(e.deny[g..':'..t]or 0)>u()then return false,b(false,'Refused here. Again in ')..(e.deny[g..':'..t]-u())..b(false,' days, or another district.')end
if c.cash<j then return false,b(false,'You need ')..a.dollars(j)..'.'end
if not a.Week.spend(60)then return false,a.err end
return A.tx(function()c.cash=c.cash-j
e.app={c=d,f=B,b=C,d=t,k=aV and 1 or nil,t=u()+6+z(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..e.title(B,C)..'.')
return true
end)end
function e.answer()local k=e.app
if not k then return end
e.app=nil
local g=e.key(k.c,k.f,k.b)local F,Q=e.chance(k.c,k.f,k.b,k.d,k.k)local m
if z(100)<=F then e.perm[g]={t=u()+180,d=k.d,k=k.k};m=b(false,'Permit granted: ')..e.title(k.f,k.b)..b(false,'. Valid for half a year.')
else
e.deny[g..':'..k.d]=u()+60
local M;for I,o in ipairs(Q)do if o[1]<0 then M=b(o[2],o[3]);break end end
m=b(false,'Refused: ')..e.title(k.f,k.b)..(M and b(false,'. Reason: ')..M or'')..'.'end
a.log(b(false,'Papers'),m)return m
end
function e.sign(d,B,C,t)
local F=e.chance(d,B,C,t)return A.tx(function()e.perm[e.key(d,B,C)]={t=u()+180,d=t}local j=4+X(D(0,70-F)/6)s.changeApproval(d,-j);f.susp=L(100,f.susp+12)a.err=b(false,'Signed. The town noticed: approval -')..j..'%.'
return true
end)end
function e.settle(B,o)local r=q.Cities()[B.cid]local t=V(o and o.d or 1,1,P.districts(r))local b1=P.plan(B.cid)local m=aN(B.cid*7+B.id,973,36)for I,bc in ipairs({'free','field','wood','ruin','house'})do
for x=0,35 do
local G=(t-1)*36+(m+x-1)%36+1
if b1[G].t==bc then P.own[B.cid]=P.own[B.cid]or{};P.own[B.cid][G]={k='firm',f=B.id};P.touch();return G end
end
end
end
function e.open(d,B,C)local o=e.granted(d,B,C)if not o then return false,b(false,'A town permit is needed.')end
local aZ=o.k and e.filterCost(B)or 0
if a.person.cash<aa.FORMATS[B][4]+80+aZ then return false,b(false,'You need ')..a.dollars(aa.FORMATS[B][4]+80+aZ)..'.'end
local E,w=aa.openNew(d,B,80,nil,false,C)if not E then return false,w end
a.person.cash=a.person.cash-aZ
e.perm[e.key(d,B,C)]=nil
e.settle(aa.firms[#aa.firms],o)return true
end
local bd={{false,'Centre'},{false,'Suburb'},{false,'Riverside'},{false,'Outskirts'}}local function bP()local d,l=q.S(a.hero),e.pick
local r=d and q.Cities()[d]
if not r or r.ghost or not l then a.screen='business';return end
local j=P.districts(r)l.d=V(l.d or j,1,j)local ap=aa.chosenBranch or 1
a.header(b(false,'A permit for production'),e.title(l.f,ap))local k=e.app
if k then
a.wrap(b(false,'The committee is considering: ')..e.title(k.f,k.b)..', '..q.title(q.Cities()[k.c])..b(false,'. The answer in days: ')..D(1,k.t-u())..'.',90,444,28)
if k.c==d and s.mayorCid~=d then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()e.go({k='permit',f=k.f,b=k.b,d=k.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()A.tx(function()e.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local o=e.granted(d,l.f,ap)if o then
a.wrap(b(false,'The permit is here: ')..J(bd[o.d or 1])..b(false,', days left ')..o.t-u()..b(false,'. The business will open in this district, the plot is set aside.')..(o.k and b(false,' The paper demands filters: another ')..a.dollars(e.filterCost(l.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(aa.FORMATS[l.f][4]+80+(o.k and e.filterCost(l.f)or 0)),function()local E,W=e.open(d,l.f,ap)if E then a.screen='business';a.filter=1;a.navFilter=true else a.err=W end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local S=X(464/j)for g=1,j do
a.btn(8+(g-1)*S,102,S-4,54,j==1 and b(false,'By the village')or J(bd[g]),function()l.d=g end)if g==l.d then a.ink(14+(g-1)*S,148,S-16,5)end
end
a.btn(8,166,464,54,(l.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(e.filterCost(l.f)),function()l.k=not l.k end)
local F,Q=e.chance(d,l.f,ap,l.d,l.k)a.bar(236,b(false,'Chance'),F,100)local i=280
for g=1,L(5,#Q)do a.bold(16,i,(Q[g][1]>0 and'+'or'')..Q[g][1],60,19);a.text(80,i,b(Q[g][2],Q[g][3]),384,19);i=i+28 end
i=432
local function H(aj)return function()local E,W=aj();if not E then a.err=W or b(false,'Not now.')end end end
a.btn(8,i,464,62,b(false,'File the application · 1 h, ')..a.dollars(e.fee(d)),H(function()return e.file(d,l.f,ap,l.d,l.k)end))if s.mayorCid==d then
a.btn(8,i+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()e.sign(d,l.f,ap,l.d)end,b(false,'Sign'))
end)else a.btn(8,i+72,464,62,b(false,'Talk to the mayor'),function()e.go({k='permit',f=l.f,b=ap,d=l.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),i+148,444,23,4)
a.bottom(a.go('business'))end
function e.clerk()local x=a.Jobs and a.Jobs.current;return x and x.craftId==16 and x or nil end
function e.office()return s.mayorCid>0 and'mayor'or e.clerk()and'clerk'or nil end
function e.dirty()return e.st=='take'end
local function bh(p)if s.mayorCid>0 then f.susp=V(f.susp+p,0,100)else e.dirt=V(e.dirt+p,0,100)end end
v.ext.dirt=function(I,p)bh(p);return p>0 and b(false,'People may find out.')or nil end
v.ext.honor=function(I,p)e.honor=e.honor+p end
v.ext.pay=function(I,p)local x=e.clerk();if x then x.weeklyPay=R(x.weeklyPay*(1+p/100));return b(false,'Pay +')..p..'%.'end end
v.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(c,k)e.honor=e.honor+4;local F=k.c or q.S(a.hero);if F and s.mayorCid~=F and e.takes(F)and z(2)==1 then e.ousted(F);return b(false,'They pulled a thread and out came the mayor. The town has a new one. ')..v.fx(c,{fame=10,stress=10},k)end;return v.fx(c,{fame=6,stress=10},k)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(c,k)if c.cash<120 then a.err=b(false,'You need $120.');return false end;bh(-60);e.honor=0;return v.fx(c,{cash=-120,fame=-6,stress=-8},k)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local ay={'g_permit','g_land','g_nephew','g_folder'}function e.ousted(d)e.fell[d]=e.epoch(d)+1
a.log(b(false,'Scandal'),b(false,'The mayor was dismissed for bribery: ')..q.title(q.Cities()[d])..b(false,'. The new mayor: ')..ad.mayor(q.Cities()[d])..'.')
end
local bf={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function e.income(d)local F,x=q.Cities()[d].class or 1,e.clerk();return s.mayorCid==d and 20+F*15 or 4+F*3+(x and x.tier or 1)*4 end
local function bQ()local y=e.office()if not y then a.screen='deals';return end
local d=y=='mayor'and s.mayorCid or e.clerk().cid
a.header(b(false,'How you serve'),y=='mayor'and b(false,'you are the mayor')or e.clerk().posTitle)local i=78
for I,m in ipairs(bf)do
a.card(8,i,464,124,function()A.tx(function()e.st=m[1];return true end)end)if e.st==m[1]then a.box(11,i+3,458,118)end
a.bold(20,i+10,(e.st==m[1]and'● 'or'○ ')..J(m[2])..(m[1]=='take'and' · +'..a.dollars(e.income(d))..b(false,'/wk')or''),430,21)a.wrap(J(m[3]),i+42,432,23,3)i=i+134
end
local t=y=='mayor'and f.susp or e.dirt
a.bar(i+6,b(false,'Traces'),t,100)a.wrap((e.st=='honest'and y=='clerk'and b(false,'Weeks to the rise: ')..D(1,12-e.honor)..'. 'or'')
..b(false,'Order in the country: ')..e.lawWord(d)..b(false,'. The stricter it is, the sooner traces are found.'),i+46,444,24,3)a.bottom(a.go('deals'))end
local function aF(c,K)local function ac(m)if K and not K.stopReason then K.stopReason=m end end
for g=#e.trail,1,-1 do
local C=e.trail[g]C.w=C.w-1
if z(1000)<=C.r*10/12 then
table.remove(e.trail,g)if s.mayorCid~=C.c then e.ousted(C.c)end
a.EduLaw.openCase(C.c,b(false,'Bribery'),C.s,20,7)ac(b(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif C.w<=0 then table.remove(e.trail,g)end
end
for g,o in pairs(e.perm)do if o.t<=u()then e.perm[g]=nil end end
for g,t in pairs(e.deny)do if t<=u()then e.deny[g]=nil end end
local y=e.office()if not y then e.dirt=D(0,e.dirt-1);e.honor=0;return end
local d=y=='mayor'and s.mayorCid or e.clerk().cid
local b8=0.5+e.law(d)/10
if e.st=='take'then
local j=e.income(d)c.cash=c.cash+j;if K then K.earned=(K.earned or 0)+j end
e.honor=0
if y=='mayor'then f.susp,f.took=L(100,f.susp+3),f.took+j else e.dirt=L(100,e.dirt+3)end
elseif e.st=='honest'then
e.honor=e.honor+1
if y=='mayor'then f.susp=D(0,f.susp-1);if e.honor%2==0 then s.changeApproval(d,1)end
else
e.dirt=D(0,e.dirt-2)if e.honor>=12 then
e.honor=0;local x=e.clerk();x.weeklyPay=R(x.weeklyPay*1.06);s.addFame(d,4)a.log(b(false,'Service'),b(false,'A rise for honest service: ')..a.dollars(x.weeklyPay)..b(false,' a week.'))
end
end
else e.dirt=D(0,e.dirt-1)end
if y=='clerk'and e.dirt>8 and z(1000)<=e.dirt*2.2*b8 then
a.EduLaw.openCase(d,b(false,'Bribery'),60+e.dirt*2,30,7)a.Jobs.quit();e.dirt=0
ac(b(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))
return
end
if u()>=e.next and q.S(a.hero)==d then
local t=y=='mayor'and f.susp or e.dirt
local g=t>=22 and z(2)==1 and'g_black'or e.st=='honest'and z(4)==1 and'g_pie'or ay[z(#ay)]if g~=e.last and v.push(g,{c=d})then e.last=g;e.next=u()+18+z(16)end
end
end
local function aq(c,K)if e.app and u()>=e.app.t then local m=e.answer();if K and m and not K.stopReason then K.stopReason=m end end
end
local be={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last'}A.reg('power',{
reset=function()al();e.last=nil end,week_end=aF,day_step=aq,extra=function()local o={};for I,g in ipairs(be)do o[g]=e[g]end;return o end,setExtra=function(o)al();for I,g in ipairs(be)do if o[g]~=nil then e[g]=o[g]end end end,deal_cards=function(ah)
if e.app then ah[#ah+1]={b(false,'Permit: an answer in days: ')..D(1,e.app.t-u()),function()e.pick={f=e.app.f,d=e.app.d};a.screen='permit'end}end
local y=e.office()if y then local m;for I,w in ipairs(bf)do if w[1]==e.st then m=J(w[2])end end;ah[#ah+1]={b(false,'Service: ')..a.lower(m),a.go('stance')}end
local a4=a.EduLaw.legalCase
if a4 and q.S(a.hero)==a4.cid and s.mayorCid~=a4.cid then ah[#ah+1]={b(false,'Hush up the case through the mayor'),function()e.go({k='case'})end}end
end,screens={bribe=bN,permit=bP,stance=bQ},
})
end
do
local a=A.V
local X,L,D,R,V=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b=a.L
local q,O,v,U=a.World,a.Hero,a.Scene,a.EduLaw
local function J(p)return b(p[1],p[2])end
local function u()return a.elapsed or 0 end
local z=v.dice
local Y=12345
local function af(_)Y=Y%44488*48271-Y//44488*3399;if Y<=0 then Y=Y+2147483647 end;Y=Y-(a.hr or 1)%100003;if Y<=0 then Y=Y+2147483646 end;return Y/2147483647*100<_ end
local n={next=40,seen={},msg=nil}
a.Body=n
function n.die(aU,aM)local c=a.person
if not c or not c.alive then return end
c.alive,c.health,c.deathCause,c.deathNote=false,0,aU,aM
U.checkDeathBio()end
local ab={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}n.AIL=ab
local bA={'heart','tb','ulcer','tumor','sugar','back'}local bC={{false,'early'},{false,'middle'},{false,'severe'}}
function n.yearly(c,g)local k,r=O.age(c),q.city(a.hero)local t=r and r.d or{}local ag,x=c.stress or 0,a.Jobs and a.Jobs.current
if g=='heart'then return(k<40 and 0.1 or k<55 and 0.9 or k<70 and 2.8 or 5)*(1+ag/60)elseif g=='tb'then return(a.year<1950 and 1.1 or 0.25)*((t.clean or 5)<=4 and 1.6 or 1)*(c.housing=='none'and 3 or 1)*(O.trait(c,'lungs')and 2 or 1)*((c.satiety or 60)<35 and 1.6 or 1)
elseif g=='ulcer'then return 0.9*(ag>50 and 2.5 or 1)*((c.satiety or 60)<40 and 2 or 1)elseif g=='tumor'then return(k<40 and 0.1 or k<60 and 0.9 or 2.6)*((t.clean or 5)<=3 and 1.5 or 1)elseif g=='sugar'then return k<40 and 0.12 or 1.1
else return(k>=50 and 3 or 0.4)+(x and x.load==3 and 2.5 or 0)end
end
function n.odds(g,m)local i=a.year
if g=='heart'then return 0,i<1950 and 65 or i<1980 and 80 or 93,0
elseif g=='tb'then if i<1946 then return 34-m*6,45,0 end;return 96-m*4,4,0
elseif g=='ulcer'then return i<1945 and 80 or 93,10,i<1930 and 6 or i<1945 and 3 or 1
elseif g=='tumor'then return V(R(50+(i-1930)*0.5-m*14),8,85),12,(i<1945 and 6 or 2)+m
elseif g=='sugar'then return 0,i<1923 and 35 or 95,0
else return 10,80,0 end
end
function n.find(c,g)for G,w in ipairs(c.ail or{})do if w.k==g then return w,G end end end
local function ar(w)return(w.h or 0)>u()end
function n.catch(c,g)c.ail=c.ail or{};if not n.find(c,g)then c.ail[#c.ail+1]={k=g,s=1};a.dirty=true end end
function n.treat(g)local c,d=a.person,q.S(a.hero)local w,G=n.find(c,g)if not w or not d then return false end
if ar(w)then return false,b(false,'The treatment still holds.')end
local ag,ao=U.localClinicState(d)if ag~='open'then return false,ao end
local j=n.price(g,w.s)if c.cash<j then return false,b(false,'You need ')..a.dollars(j)..'.'end
if not a.Week.spend(240)then return false,a.err end
return A.tx(function()c.cash=c.cash-j
local bk,bU,bM=n.odds(g,w.s)local M=z(100)if M<=bM then n.die(g,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if ab[g][5]then c.energy=D(5,c.energy-40)end
local l=z(100)if l<=bk then table.remove(c.ail,G);n.msg=J(ab[g][1])..b(false,': cured.')elseif l<=bk+bU then w.h=u()+182;w.s=D(1,w.s-1);n.msg=J(ab[g][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else w.f=u();n.msg=J(ab[g][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),n.msg)return true
end)end
function n.price(g,m)return R(ab[g][4]*(0.7+m*0.3))end
function n.exam()
local c,d=a.person,q.S(a.hero)if not d then return false,b(false,'Doctors are found in towns.')end
local ag,ao=U.localClinicState(d)if ag~='open'then return false,ao end
if c.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()c.cash=c.cash-8;c.exam=u()local j=0
for I,w in ipairs(c.ail or{})do if not w.v then j=j+1;w.v=1 end end
n.msg=j>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local aw={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function n.hurt(c,g,Q)local t=aw[g]if c.inj and c.inj.w>=t[2]then return end
c.inj={k=g,w=t[2]}c.health=D(8,c.health-8*t[3]);c.energy=D(5,c.energy-20)a.log(b(false,'Injury'),J(t[1])..'. '..(Q or''))return J(t[1])..'. '..(Q or'')end
function n.heal()
local c,d=a.person,q.S(a.hero)local l=c.inj
if not l or l.c then return false,b(false,'The injury is being treated.')end
if not d then return false,b(false,'Doctors are found in towns.')end
local ag,ao=U.localClinicState(d)
if ag~='open'then return false,ao end
if c.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()c.cash=c.cash-12;l.c=1;l.w=D(1,math.ceil(l.w*0.6));n.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function bF(c,K)local ac
local a5=K and K.loadToday
local bu=(c.energy or 50)<30 and 1.6 or 1
local x=a.Jobs and a.Jobs.current
if a5 and a5>=2 and x and af((a5==3 and 0.1 or 0.035)*bu*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if z(100)<=4 then return n.die('work',b(false,'The machine was not stopped in time. The shift was sent home.'))end
ac=n.hurt(c,({'arm','cut','burn','leg','ribs'})[z(5)],b(false,'It happened at work. The shop collected ')..a.dollars(x.weeklyPay)..'.')
c.cash=c.cash+x.weeklyPay
end
local W,r=a.current(),q.city(a.hero)if(W==12 or W<=2)and a.heat(a.hero)<=2 and af(0.03*bu*(O.age(c)>60 and 2.5 or 1))then
ac=n.hurt(c,z(2)==1 and'leg'or'arm',b(false,'Ice, a porch, three steps.'))
end
if not a.Street and r and not r.ghost and r.d and r.d.safe<=4 and af(0.02*(5-r.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if z(100)<=3 then return n.die('crime',b(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local j=L(c.cash,10+X(c.cash*0.15));if j>120 then j=120 end
c.cash=c.cash-j
ac=n.hurt(c,z(2)==1 and'ribs'or'head',b(false,'You were beaten and robbed of ')..a.dollars(j)..'.')end
if af(0.0006)then
local m=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[z(4)]
return n.die('luck',J(m))end
return ac
end
function n.road(bV)local c=a.person
if not c or not c.alive or a.noEvents then return end
if af(bV*0.012*(a.year<1960 and 1.3 or 1))then
if z(100)<=14 then n.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=n.hurt(c,({'ribs','head','leg','arm'})[z(4)],b(false,'An accident on the way.'))end
end
function n.ageRisk(c)local k=O.age(c)return k<50 and 0 or L(60,1.5*1.1^(k-55)*(1.7-(c.health or 80)/130))end
function n.risk(c)local Q,m={},0
local function S(j,ba,aX)if j>=0.1 then m=m+j;Q[#Q+1]={j,b(ba,aX)}end end
S(n.ageRisk(c),'возраст','age')for I,w in ipairs(c.ail or{})do
if w.v or w.s>=2 then local t=ab[w.k];if t[3]>0 and not ar(w)then S(w.s==3 and L(90,t[3]*40)or w.s==2 and t[3]*9 or t[3]*2.5,a.lower(J(t[1])),a.lower(J(t[1])))end end
end
local x,r=a.Jobs and a.Jobs.current,q.city(a.hero)if x and(x.load or 1)>=2 then S((x.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(c.health or 80)<40 then S((40-c.health)*0.8,'слабое здоровье','poor health')end
if(c.illness or 0)>=2 then S(c.illness*12,'тяжёлая болезнь','a serious illness')end
if(c.satiety or 60)<20 then S(15,'голод','hunger')end
if c.housing=='none'and not c.tent then S(4,'ночёвки на улице','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then S((5-r.d.safe)*0.22,'опасный город','a dangerous town')end
S(0.6,'случай','chance')table.sort(Q,function(o,i)return o[1]>i[1]end)return L(99,m),Q
end
local function aq(c,K)if not c.alive then return end
if c.inj then c.energy=D(0,c.energy-5*aw[c.inj.k][3])end
for I,w in ipairs(c.ail or{})do if w.s>=2 and not ar(w)then c.energy=D(0,c.energy-(w.s==3 and 10 or 4))end end
if a.noEvents then return end
local m=bF(c,K)if m and K and not K.stopReason then K.stopReason=m end
end
local bx={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function aF(c,K)if not c.alive then return end
local function ac(m)a.log(b(false,'Health'),m);if K and not K.stopReason then K.stopReason=m end end
local l=c.inj
if l then
if not l.c and(l.k=='cut'or l.k=='burn')and af(a.year<1943 and 14 or 6)and(c.illness or 0)<2 then c.illness=2;ac(b(false,'The wound is infected. You need a doctor.'))end
l.w=l.w-1
if l.w<=0 then
c.inj=nil
if not l.c and(l.k=='leg'or l.k=='arm')and z(100)<=30 then
local j=l.k=='leg'and 2 or 3;c.stats[j]=D(1,c.stats[j]-1)ac(J(aw[l.k][1])..b(false,': it healed badly. ')..O.statNames()[j]..' -1.')else ac(J(aw[l.k][1])..b(false,': healed.'))end
end
end
if a.noEvents then return end
if af(n.ageRisk(c)/52)then
return n.die(O.age(c)>=65 and'age'or'heart',O.age(c)>=65 and b(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or b(false,'The heart stopped in the middle of an ordinary day.'))
end
for I,g in ipairs(bA)do if not n.find(c,g)and af(n.yearly(c,g)/52)then n.catch(c,g)end end
for I,w in ipairs(c.ail or{})do
local t=ab[w.k]if ar(w)then
elseif w.s==3 then
c.health=D(5,c.health-1)if t[3]>0 and af(t[3])then return n.die(w.k,b(false,'The illness outlived you, but not by much.'))end
elseif af(w.k=='tumor'and 4 or 1.3)then
w.s=w.s+1;w.v=1
ac(J(t[1])..': '..J(t[2])..'. '..(w.s==3 and b(false,'This is now dangerous.')or b(false,'You should see a doctor.')))end
end
if u()>=n.next and q.S(a.hero)then
local ak=n.find(c,'heart')local aB={}for I,g in ipairs(bx)do if g=='b_side'and not n.seen[g]and z(4)==1 or g~='b_side'and(not n.seen[g]or u()-n.seen[g]>900)then aB[#aB+1]=g end end
local g=ak and ak.s>=2 and not ar(ak)and z(3)==1 and'b_heart'or aB[1]and aB[z(#aB)]
if g=='b_heart'and not ak and(O.age(c)<48 or z(3)>1)then g=nil end
if not g then n.next=u()+60 elseif v.push(g,{c=q.S(a.hero)})then n.seen[g]=u();n.next=u()+80+z(110)end
end
end
local function aI(k)local ag=k.c and U.localClinicState(k.c);return ag=='open'end
local function ai(a8,aU,aM,a1,bt)return function(c,k)local j=type(a8)=='function'and a8(c,k)or a8
if z(100)<=j then n.die(aU,J(aM));return J(aM)end
return v.fx(c,type(a1)=='function'and a1(c,k)or a1,k)..(bt and' '..J(bt)or'')end
end
local function ca(g)return function(c)return n.hurt(c,g)or''end end
v.ext.hurt=function(c,p)return n.hurt(c,p)end
v.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(c,k)if c.cash<30 and aI(k)then c.cash=0 elseif c.cash>=30 then c.cash=c.cash-30 end
local j=aI(k)and(a.year<1945 and 3 or 1)or 12
if z(100)<=j then n.die('side',b(false,'The operation was an hour too late.'));return''end
c.energy=20;return v.fx(c,{health=-6,stress=6},k)..(aI(k)and b(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or b(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},ai(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(c,k)c.cash=D(0,c.cash-20);if z(100)<=(aI(k)and(a.year<1960 and 8 or 4)or 18)then n.die('heart',b(false,'Help was running up the stairs. One floor short.'));return''end;n.catch(c,'heart');local w=n.find(c,'heart');w.v=1;return v.fx(c,{health=-18,stress=5},k)..b(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},ai(28,'heart',{false,'They found the key in the lock, already turned.'},function(c)n.catch(c,'heart');n.find(c,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},ai(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},ai(function(c)return D(2,12-c.stats[2]-X(c.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},ai(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(c)if z(3)==1 then c.illness=D(c.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(c,k)if c.cash<15 then a.err=b(false,'You need $15.');return false end;return v.fx(c,{cash=-15,energy=-10,stress=5},k)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},ai(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},ai(function(c)return D(1,5-X(c.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(c)return z(12)>c.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},ai(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},ai(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function aW()local c=a.person
local M,Q=n.risk(c)a.header(b(false,'Health'),a.years(O.age(c))..b(false,' · the most health ')..O.healthCap(c))a.bar(76,b(false,'Health'),c.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(M<1 and'<1'or tostring(R(M)))..'%',448,22)
local m=''for g=1,L(4,#Q)do m=m..(g>1 and', 'or'')..Q[g][2]..' '..(Q[g][1]<1 and'<1'or tostring(R(Q[g][1])))end
local i=a.wrap(b(false,'It is made of: ')..m..'.',138,444,22,2)+6
a.line(14,i,466,i);i=i+8
local function H(aj)return function()local E,W=aj();if not E then a.err=W or b(false,'Not now.')else a.err=n.msg end;n.msg=nil end end
if(c.illness or 0)>0 then
a.card(8,i,464,58,a.go('clinic'));a.bold(18,i+6,O.illName(c.illness),420,19);a.text(18,i+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,i+12,'›',22,26);i=i+64
end
if c.inj then
a.card(8,i,464,58);a.bold(18,i+6,J(aw[c.inj.k][1]),300,19);a.text(18,i+32,b(false,'heals in weeks: ')..c.inj.w..(c.inj.c and b(false,' · treated')or''),310,16)if not c.inj.c then a.btn(344,i+6,122,46,b(false,'Treat · $12'),H(n.heal))end
i=i+64
end
local bb=0
for I,w in ipairs(c.ail or{})do
if(w.v or w.s>=2)and i<540 then
bb=bb+1
a.card(8,i,464,58);a.bold(18,i+6,J(ab[w.k][1])..' · '..J(bC[w.s]),320,18)a.text(18,i+32,ar(w)and b(false,'quiet, days left: ')..w.h-u()or J(ab[w.k][2]),320,16)
if not ar(w)then
a.btn(344,i+6,122,46,b(false,'Treat'),function()local F,ak,t=n.odds(w.k,w.s)a.confirm(J(ab[w.k][1]),a.upper(J(ab[w.k][6]))..', '..a.dollars(n.price(w.k,w.s))..b(false,'. Cures it: ')..F..b(false,'%, quiet for half a year: ')..L(100-F,ak)..'%'..(t>0 and b(false,'. Risk to die on the table: ')..t..'%'or'')..'.',H(function()return n.treat(w.k)end),b(false,'Treat it'))
end)end
i=i+64
end
end
if bb==0 and not c.inj and(c.illness or 0)==0 then i=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),i+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),H(n.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if c.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..u()-c.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
A.reg('body',{reset=function()n.next,n.seen,n.msg=40,{},nil end,day_step=aq,week_end=aF,extra=function()return{n=n.next,l=n.seen,r=Y}end,setExtra=function(o)n.next,n.seen,n.msg=o.n or u()+20,type(o.l)=='table'and o.l or{},nil;Y=o.r or Y end,
screens={body=aW},})
end
do
local a=A.V
local D,L,R,V=A.math.max,A.math.min,A.math.round,A.math.clamp
local b=a.L
local q,O,v=a.World,a.Hero,a.Scene
local z=v.dice
local function u()return a.elapsed or 0 end
local T={next=12,seen={}}a.Days=T
local function H(j,a2,aS,bT,bH)
return function(c,k)local x=a.Jobs and a.Jobs.current
local p=j==0 and 3+O.craftLevel(c,x and x.craftId or 3)/12 or c.stats[j]local E=z(11)<=p+1
local r=E and bT or bH
return b(r[1],r[2])..' '..v.fx(c,E and a2 or aS,k)end
end
v.ext.skl=function(c,p)local x=a.Jobs and a.Jobs.current;if x then O.gainCraft(c,x.craftId or 3,p);return b(false,'Skill +')..p..'.'end end
v.ext.raise=function(c,p)local x=a.Jobs and a.Jobs.current
if x then x.basePay=(x.basePay or x.weeklyPay)+D(1,R(x.weeklyPay*p/100));x.weeklyPay=a.Jobs.effectivePay(c,x.basePay,x.craftId or 3);return b(false,'Pay is now ')..a.dollars(x.weeklyPay)..b(false,' a week.')end
end
v.ext.fine=function(c,p)local x=a.Jobs and a.Jobs.current;local j=L(c.cash,D(2,R((x and x.weeklyPay or 20)*p/100)));c.cash=c.cash-j;return b(false,'Docked ')..a.dollars(j)..'.'end
v.ext.bonus=function(c,p)local x=a.Jobs and a.Jobs.current;local j=D(2,R((x and x.weeklyPay or 20)*p/100));c.cash=c.cash+j;return b(false,'A bonus of ')..a.dollars(j)..'.'end
v.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return b(false,'You are out of work. The days worked were paid.')end end
v.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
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
o={{{false,'Patent it · $25'},function(c,k)if c.cash<25 then a.err=b(false,'You need $25.');return false end;c.cash=c.cash-25;if z(12)<=c.stats[4]then c.cash=c.cash+160;return b(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..v.fx(c,{fame=5},k)end;return b(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(c)c.cash=D(0,c.cash-2);local M=z(1000);local j=M<=2 and 1000 or M<=30 and 60 or M<=180 and 5 or 0;c.cash=c.cash+j;return j==0 and b(false,'Nothing. The cashier said she had known it.')or j>=1000 and b(false,'A thousand dollars! The cashier sat down.')or b(false,'You won ')..a.dollars(j)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(c,k)if a.Past then a.Past.add(b(false,'A photograph in the square.'))end;return v.fx(c,{cash=-3,mood=12},k)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},H(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(c,k)local M=z(3);return v.fx(c,{cash=-6,stress=-12,mood=M==1 and-2 or 14,rec=M==2 and 1 or nil},k)..' '..(M==1 and b(false,'Everybody has become a boss. You said so too.')or M==2 and b(false,'Dull Peters is a director now and remembers who let him copy.')or b(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local bg={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for F=1,7 do bg[F]={'d_press','d_plan'}end
local bE={'d_cut','d_strike','d_invent'}local bD={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function bZ(c,K)local x=a.Jobs and a.Jobs.current
if not c.alive or a.noEvents or not x or(x.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local bl=a.Civic.econState(q.Cities()[x.cid])local _=({decline=25,stagnant=12,stable=5,boom=2})[bl.id]or 5
if(x.tier or 1)>=3 then _=_*0.6 end
if z(10000)>_*10 then return end
local j=x.weeklyPay
local m=b(false,'You were laid off: ')..(x.employer or'')..b(false,'. You got a week of pay, ')..a.dollars(j)..'.'a.Jobs.quit();c.cash=c.cash+j;c.stress=L(100,(c.stress or 0)+10);T.off={x.cid,u()+(({decline=42,stagnant=28})[bl.id]or 14)}
m=m..b(false,' Good posts in town are taken; for now there is only simple work.')a.log(b(false,'Job'),m)if K and not K.stopReason then K.stopReason=m end
end
function T.shut(d)return T.off and T.off[1]==d and u()<T.off[2]and T.off[2]-u()or nil end
local function aF(c,K)bZ(c,K)local d=q.S(a.hero)if not c.alive or u()<T.next or not d or(a.EduLaw.prisonDays or 0)>0 or v.q[1]or a.Trip and a.Trip.away()then return end
local x=a.Jobs and a.Jobs.current
local as={}local function a0(b7,j,bS)for I,g in ipairs(b7 or{})do if not T.seen[g]or u()-T.seen[g]>bS then for I=1,j do as[#as+1]=g end end end end
if x then a0(bg[x.craftId or 3],5,400);if(x.weeksWorked or 0)>=8 then a0(bE,1,900)end end
a0(bD,1,900)local g=as[1]and as[z(#as)]if g and v.push(g,{c=d})then T.seen[g]=u()end
T.next=u()+17+z(22)end
A.reg('days',{reset=function()T.next,T.seen,T.off=12,{},nil end,week_end=aF,extra=function()return{n=T.next,s=T.seen,o=T.off}end,setExtra=function(o)T.next,T.seen,T.off=o.n or 0,o.s or{},o.o end})
end
