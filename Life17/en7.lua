local v=L17
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,at,A=a.World,a.Know,a.Hero
local f={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}a.Scene=f
function f.dice(h)f.rng=(f.rng*16807+13)%100019
return 1+K(f.rng/7)%h
end
local C=f.dice
local function N(l)return l and d(l[1],l[2])or''end
local a_={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function f.cases(ai,ag)
local h=ai:match('^%S+')or ai
if not a.ru or a_[h]then return a_[h]or h,a_[h]or h end
local q=h:match('^(.*)а$')if q then
local cg=not(q:match('г$')or q:match('к$')or q:match('х$')or q:match('ж$')or q:match('ш$')or q:match('ч$')or q:match('щ$'))return q..(cg and'ы'or'и'),q..'у'
end
q=h:match('^(.*)я$')if q then return q..'и',q..'ю'end
if ag then return h,h end
q=h:match('^(.*)й$')or h:match('^(.*)ь$')if q then return q..'я',q..'я'end
return h..'а',h..'а'end
function f.say(l,j)j=j or{}local M=B.Cities()[j.c or B.S(a.hero)or 0]local a6,b_=f.cases(tostring(j.n or''),j.f)
local q=N(l):gsub('{n}',tostring(j.n or'')):gsub('{g}',a6):gsub('{v}',b_):gsub('{c}',M and B.title(M)or'?'):gsub('{m}',tostring(j.m or''))for u,c in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do q=q:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(aa)return aa..a.lower(c)end)end
q=q:gsub('{([^{}|]*)|([^{}|]*)}',j.f and'%2'or'%1')return(q:gsub('<([^<>|]*)|([^<>|]*)>',a.person and a.person.sex==2 and'%2'or'%1'))end
function f.add(b3)for c,D in pairs(b3)do f.defs[c]=D end end
function f.push(c,j)local D=f.defs[c]if not D or(a.noEvents and not D.must)then return false end
if a.jailed and a.jailed()and not D.jail and not D.must then return false end
for u,p in ipairs(f.q)do if p.k==c then return false end end
f.q[#f.q+1]={k=c,a=j or{}}a.dirty=true
return true
end
function f.fx(b,R,j)local S=a.Press and a.Press.fx(b,R,B.S(a.hero))or''
for c,aD in pairs(f.ext)do
if R[c]then local q=aD(b,R[c],j);if q then S=S..' '..q end end
end
return S
end
f.ext.tr=function(u,l,j)for u,w in ipairs(at.contacts)do
if w.name==j.n then
w.trust=F((w.trust or 14)+l,0,100)return w.name..d(false,': trust ')..(l>0 and'+'or'')..l..'.'
end
end
end
f.ext.fame=function(u,l)local w=B.S(a.hero);if w and a.Politics then a.Politics.addFame(w,l);return d(false,'Fame ')..(l>0 and'+'or'')..l..'.'end end
f.ext.rec=function(b)b.hasRec=true;return d(false,'You have a recommendation.')end
function f.options(p)local D=f.defs[p.k]return type(D.o)=='function'and D.o(a.person,p.a)or D.o
end
function f.choose(t)local p,b=f.q[1],a.person
if not p or p.r then return false end
local af=f.options(p)[t]if not af then return false end
local R=af[2]
if type(R)=='table'and(R.cash or 0)<0 and b.cash<-R.cash then
a.err=d(false,'Not enough money: ')..a.dollars(-R.cash);return false
end
return v.tx(function()local aW=''if type(R)=='function'then
local r=R(b,p.a)if r==false then return false end
aW=type(r)=='string'and r or''elseif R then aW=f.fx(b,R,p.a)end
local D=f.defs[p.k]local aT=af[3]and f.say(af[3],p.a)or''if a.Odds then a.Odds.xp(1)end
p.r=aT..(aT~=''and aW~=''and'\n'or'')..aW
if p.r==''then p.r=d(false,'So it was done.')end
if not D.quiet then a.log(f.say(D.t,p.a),f.say(af[1],p.a)..(aT~=''and'. '..aT or'.'))end
return true
end)end
function f.close()v.tx(function()table.remove(f.q,1)end)if f.q[1]then a.screen='scene';return end
local r=a.Week and a.Week.lastReport
a.screen=r and not r.seen and'week_report'or(B.S(a.hero)and'place'or'map')end
local function ca()local p=f.q[1]if not p or not f.defs[p.k]then f.q={};a.screen=B.S(a.hero)and'place'or'map';return end
local D=f.defs[p.k]a.header(f.say(D.t,p.a))
local aK=p.a.n and p.a.n~=''and not D.thing and type(p.a.n)=='string'and p.a.f~=nil
local aQ=aK and p.a.k and a.Family and a.Family.kids[p.a.k]local function bx(bC)a.card(8,68,116,124)if type(aQ)=='table'and aQ.n==p.a.n then a.Face.draw(13,74,1.06,a.Face.kid(aQ),a.Family.kidAge(aQ),bC)else a.Face.who(13,74,1.06,{name=p.a.n,cid=p.a.c,fem=p.a.f and true or false},bC)end
end
if p.r then
local k=aK and x(204,a.wrapAt(p.r,136,76,332,27))+24 or a.wrap(p.r,100,444,30)+24
if aK then bx(1)end
a.btn(8,x(k,300),464,70,d(false,'Go on'),f.close)return
end
local k=aK and x(200,a.wrapAt(f.say(D.x,p.a),136,76,332,27))or a.wrap(f.say(D.x,p.a),92,444,29)
if aK then bx()end
if D.more then local G=D.more[(a.year+#p.k)%#D.more+1];k=a.wrap(f.say(G,p.a),k+8,444,27)end
k=k+20
for t,af in ipairs(f.options(p))do
a.btn(8,k,464,66,f.say(af[1],p.a),function()f.choose(t)end)k=k+75
end
end
local aX={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}f.add({newyear={t={false,'New Year'},x={false,'{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
more={{false,'The town hall clock struck thirteen. Nobody objected.'},{false,'The snow came exactly at midnight, as if ordered.'},{false,'The children wished for a holiday until spring. So did the adults.'}},
o={{{false,'Set a table for the neighbours · $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{false,'There were not enough chairs, so people sat on crates. They left by noon.'}},
{{false,'Keep it quiet and look back'},{stress=-14,mood=5},{false,'You wrote down three things that went well. There were four.'}},{{false,'Deliver presents for pay'},{cash=7,energy=-18,mood=4},{false,'Twenty-six doors and twenty-six glasses of fruit punch.'}}}},
thaw={t={false,'Farewell to winter'},x={false,'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
more={{false,'The straw figure looks like the mayor. By chance, they say.'},{false,'The river ice cracked like a cannon and everyone cheered.'}},
o={{{false,'Climb the pole for the boots'},function(b,j)local Y=C(10)<=(b.stats[1]+b.stats[5]+1)/2
return f.fx(b,Y and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},j)..(Y and d(false,' The boots are yours! Too big, so you sold them at once.')or d(false,' You were a hand short of the boots. At least everyone saw.'))end},
{{false,'Eat pancakes while they last'},{satiety=40,mood=8},{false,'You lost count after seven.'}},{{false,'Make peace with people'},{trust=10,stress=-8},{false,'On this day people hurry to apologise first. You were in time.'}}}},
labour={t={false,'Labour Day'},x={false,'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
more={{false,'An old worker tells how they won the free Sunday. There used to be none.'},{false,'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'}},
o={{{false,'March in the front row'},{fame=6,mood=8,energy=-8},{false,'A photographer took your picture. You blinked.'}},{{false,'Plant trees with the neighbours'},{trust=8,energy=-12,mood=8,craft={8,2}},{false,'Ten lime trees. There will be shade for the grandchildren.'}},
{{false,'Sleep through it'},{energy=25,stress=-8},{false,'The best tribute to labour there is.'}}}},fires={t={false,'Night of bonfires'},x={false,'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
more={{false,'They say a fern flower brings riches. People mostly find nettles.'},{false,'Mist lies on the water, and voices from the other bank sound like yours.'}},
o={{{false,'Jump over the fire'},{mood=16,stress=-10,trust=5,energy=-6},{false,'Your sole smoked a little, but the flight was beautiful.'}},{{false,'Gather healing herbs'},{meds=1,health=3,energy=-8},{false,'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'}},
{{false,'Look for the fern flower'},function(b,j)local bB=C(12)==1
return f.fx(b,bB and{cash=25,mood=10}or{mood=5,energy=-8},j)..(bB and d(false,' There was a purse under the fern. Nobody knows whose.')or d(false,' No flower. But you saw the sun come up.'))end}}},
fair={t={false,'Harvest fair'},x={false,'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
more={{false,'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'},{false,'A strongman lifts an anvil and asks people not to tell his mother.'}},
o={{{false,'Stock up for winter · $8'},{cash=-8,rations=5,mood=4},{false,'Flour, bacon, dried apples. The seller added a handful of nuts.'}},{{false,'Sell your own craft'},function(b,j)
local V=0
for u,l in pairs(b.crafts or{})do V=x(V,l)end
local h=3+K(V/5)+C(4)return f.fx(b,{cash=h,energy=-16,fame=3},j)..d(false,' By evening the stall was empty.')end},{{false,'Bet $5 on the piglet race'},function(b,j)
if b.cash<5 then a.err=d(false,'You need $5.');return false end
local bK=C(5)<=2
return f.fx(b,{cash=bK and 8 or-5,mood=8},j)..(bK and d(false,' Yours came first. The others stopped to eat.')or d(false,' Yours ran to the trough and considered the job done.'))end}}},
memory={t={false,'Remembrance Day'},x={false,'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
more={{false,'One name was read twice: the grandson came late and had not heard.'},{false,'The wind put out all the candles but one. They lit the rest from it.'}},
o={{{false,'Read names with the others'},{trust=6,stress=-6,fame=3},{false,'The last name was the same as yours. You read it louder.'}},{{false,'Remember your own'},{stress=-10,mood=4},{false,'You stood in silence for a long time. It did not get easier, but steadier.'}},
{{false,'Give $5 to the widows'},{cash=-5,fame=8,mood=8},{false,'The box was made by a carpenter to whom nobody came back.'}}}},})function f.nextHoliday()local G,D=a.current(),a.day
for u,g in ipairs(aX)do if g[1]>G or(g[1]==G and g[2]>D)then return N(g[4])..', '..string.format('%02d.%02d',g[2],g[1])end end
return N(aX[1][4])..', 01.01'end
local az={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}f.WORK=az
function f.workNow(G)local S={}
G=G or a.current()local y=a.World.S(a.hero)local cp=y and a.modernTown(y)for t,E in ipairs(az)do
if cp and(E[3][2]=='Cutting river ice'or E[3][2]=='Wood and coal round the yards')then
elseif(E[1]<=E[2]and G>=E[1]and G<=E[2])or(E[1]>E[2]and(G>=E[1]or G<=E[2]))then S[#S+1]=t end
end
return S
end
local bV={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function f.playWork(t)local E,b,c=az[t],a.person,bV[t]if not c or not a.Gigs then return f.doWork(t)end
if f.workDay==a.elapsed or b.energy<E[5]+5 then return f.doWork(t)end
if a.Hands.cur and not a.Hands.cur.stars then a.screen='hands';return false end
if not a.Week.spend(E[4]*60)then return false end
return v.tx(function()f.workDay=a.elapsed
a.Gigs.NAMES.season,a.Gigs.ENDS.season=E[3],function(w,am,cf)f.doWork(cf.w,am);return f.workMsg end
return a.Hands.gig(c,{id='season',w=t,lv=1+t%2,back='season_work'})end)end
function f.doWork(t,am)local E,b=az[t],a.person
if not am and f.workDay==a.elapsed then a.err=d(false,'Enough seasonal work for today.');return false end
if not am and b.energy<E[5]+5 then a.err=d(false,'Not enough energy. Get some sleep.');return false end
if not am and not a.Week.spend(E[4]*60)then return false end
return v.tx(function()f.workDay=a.elapsed
b.energy=x(0,b.energy-E[5])
local R,bI=E[6],E[7]if R=='fish'then
local h=am or C(4)-1
R={rations=h>0 and h or nil,stress=-10,mood=h>0 and 5 or 2}bI=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[h]end
if am and am~=1 and R.cash then local i={};for j,aa in pairs(R)do i[j]=aa end;i.cash=x(1,X(R.cash*({0.5,1,1.3,1.7})[am+1]));R=i end
local q=N(bI)..' '..f.fx(b,R,{})if E[8]and C(100)<=E[8]then q=q..d(false,' You got hurt: ')..f.fx(b,{health=-7},{})end
b.satiety=x(0,b.satiety-E[4]*2)f.workMsg=q
return true
end)end
local bo={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function cc()if not B.S(a.hero)then a.screen='map';return end
local cm=a.Week.minutesLeft()a.header(d(false,'Seasonal work'),N(bo[a.season]or bo[1])..d(false,' · free ')..x(0,K(cm/60))..d(false,' h'))local k=a.wrap(f.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for u,t in ipairs(f.workNow())do
local E=az[t]a.card(8,k,464,62,function()f.playWork(t)end)a.bold(18,k+7,N(E[3]),440,20)local aS=type(E[6])=='table'and((E[6].cash and' · $'..E[6].cash or'')..(E[6].rations and d(false,' · rations +')..E[6].rations or''))or d(false,' · a catch')
a.text(18,k+34,E[4]..d(false,' h · energy -')..E[5]..aS..(E[8]and d(false,' · risky')or''),440,17)k=k+69
end
a.text(16,k+6,d(false,'Next holiday: ')..f.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
end
local a2={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
{{{false,'Make the gear together'},{energy=-14,craft={7,4},tr=12},{false,'By midnight the clock said "tick". "Tock" is still far off.'}},{{false,'Buy one · $5'},{cash=-5,tr=9},{false,'It fitted at the third tap.'}}},
{false,'A letter came from the sea: the son is alive and coming home. {n} stands in the middle of the room, wondering where to put the clock so it is seen at once.'},
{{{false,'Help to welcome him'},{tr=15,mood=15,stress=-10},{false,'He walked in, heard the ticking and knew at once whose hands had done it.'}},{{false,'Leave the family alone'},{tr=8,rations=2},{false,'In the morning there was a basket at your door.'}}}},
{{false,'A ticket to the sea'},{false,'"I have never seen the sea," says {n}. "I have been saving for a ticket for eleven years. Every year some roof leaks."'},
{{{false,'Add $10 for the ticket'},{cash=-10,tr=14,mood=6},{false,'{n} counts the money twice and puts it in the sugar bowl.'}},{{false,'Tell how you imagine it'},{tr=9,stress=-6},{false,'You talked until dark. The sea came out with gulls and, for some reason, apple trees.'}}},
{false,'{n} is back, with a tan, a shell in the pocket and a strange silence. "It is big," {he|she} says. "But there is nobody to talk to."'},
{{{false,'Take the shell'},{tr=12,mood=12,stress=-12},{false,'Put it to your ear and you can hear {n} telling the story.'}},{{false,'Write the story for the paper'},{tr=10,fame=8,cash=6},{false,'It was printed on page two, with a drawing.'}}}},
{{false,'Letters to a brother'},{false,'Every week {n} writes to a brother and never hears back. The postman told you that the address is gone: the house was pulled down.'},
{{{false,'Tell the truth'},{tr=8,stress=4},{false,'{n} was silent for a long time. "I knew. But one has to write."'}},{{false,'Trace the brother through an office'},{cash=-4,energy=-10,tr=12},{false,'Three requests, two stamps, one hope.'}}},
{false,'An answer came, not from the brother but from his daughter. Her father kept every letter and was ashamed to reply. Now she is coming to meet the family.'},
{{{false,'Walk {n} to the station'},{tr=15,mood=14},{false,'They knew each other by their noses.'}},{{false,'Give paper and ink · $3'},{cash=-3,tr=12,stress=-6},{false,'Now there is someone to write to. It changes the handwriting.'}}}},
{{false,'Thunder'},{false,'There was a clap of thunder and {n} is under the table. "Sorry. It is from the war. I only bake in clear weather."'},
{{{false,'Sit under the table too'},{tr=15,stress=-4},{false,'It was dry and even cosy there. You talked about the weather, but only the good kind.'}},{{false,'Play loud music'},{tr=9,mood=8},{false,'The thunder lost to a waltz on points.'}}},
{false,'The worst storm in ten years. A knock: {n}, wet to the skin. "The bridge is going. I walked the whole town in this. Help me get people out."'},
{{{false,'Run to the bridge'},{tr=18,fame=14,energy=-25,health=-3},{false,'You led out seven people and a goat. It thundered and {n} did not even look round.'}},{{false,'Heat water and take people in'},{tr=13,fame=8,energy=-12},{false,'By morning nine people slept in the house, and there were enough blankets.'}}}},
{{false,'Paintings in the closet'},{false,'You were looking for a broom and found canvases: all of {c}, house by house, with living faces. "Do not tell anyone," {n} asks. "They will laugh."'},
{{{false,'Keep quiet and ask for a portrait'},{tr=12,mood=8},{false,'In the portrait you are younger and seem to have decided something.'}},{{false,'Bring good paints · $6'},{cash=-6,tr=14},{false,'{n} smells the tube as if it were bread.'}}},
{false,'{c} has an anniversary and nothing to show. You know whose canvases are in the closet.'},{{{false,'Talk {him|her} into a show'},{tr=14,fame=12,mood=12},{false,'People found themselves in the paintings and cried. Only {n} laughed, out of joy.'}},{{false,'Keep the promise'},{tr=18,stress=-6},{false,'One painting hangs at your place now. On the back: "To one who can keep silent."'}}}},
{{false,'The pear tree on the border'},{false,'{n} has not spoken to the neighbour for nine years. A pear tree grows between the yards, and nobody remembers who planted it. The pears rot.'},
{{{false,'Pick the pears and share them'},{tr=10,energy=-10,rations=2,trust=4},{false,'Both took a bucket in silence. But they took it.'}},{{false,'Search the archive'},{tr=8,craft={11,2}},{false,'Both grandfathers planted it, together, after a fire.'}}},
{false,'The neighbour was taken to hospital. {n} looks at the dark window. "For nine years I waited for him to come first. What if he never does?"'},
{{{false,'Go to the hospital together'},{tr=16,mood=10,stress=-6},{false,'They talked about the pear tree and agreed on jam.'}},{{false,'Carry a jar of jam from {n}'},{tr=11,energy=-6},{false,'The jar came back empty and washed, with a note: "Not enough."'}}}},
{{false,'Letters'},{false,'{n} asks you to read a sign: "I forgot my glasses." You have never seen any glasses. "All right," {n} says quietly. "I cannot read. I am ashamed."'},
{{{false,'Teach in the evenings'},{tr=15,energy=-10,craft={11,1}},{false,'The first word was "bread". The second was a rude one.'}},{{false,'Pay for evening school · $4'},{cash=-4,tr=10},{false,'{n} sits at a desk between two grandchildren.'}}},
{false,'There is a note under your door in large letters: "THANK YU FOR THE LETERS. COME FOR PYE. {n}." Three mistakes and not a single blot.'},
{{{false,'Come for the pie'},{tr=14,satiety=40,mood=14},{false,'The menu was handwritten too: "Pye".'}},{{false,'Answer with a letter'},{tr=16,mood=10},{false,'The whole street heard it read aloud. Now everyone writes to you.'}}}},
{{false,'Red and black'},{false,'{n} owes $20 at cards and is expecting visitors. "I will win it back, honestly. I just need until Saturday."'},
{{{false,'Pay the $20 and take the cards'},{cash=-20,tr=18},{false,'The cards burned with a blue flame. They must have been marked.'}},{{false,'Be there when they come'},{tr=12,stress=8,health=-4},{false,'They were not afraid of the two of you, but did no real harm. They gave a month.'}},{{false,'Stay out of it'},{tr=-8},{false,'On Sunday {n} had no watch and no smile.'}}},
{false,'{n} brings an envelope. "Eight months without a game. Here is what I owe, and more. And I keep the books at the workshop now. They trust me with the till, can you believe it?"'},
{{{false,'Take the money: it matters'},{cash=28,tr=10},{false,'{n} left with a straight back.'}},{{false,'Give it back'},{tr=18,mood=12,rec=1},{false,'"Then I will vouch for you. I have a name now."'}}}},
{{false,'The dog at the station'},{false,'Every day at five a ginger dog meets the train. Its owner left and never came back. {n} feeds it and grumbles: "Fool. Like me."'},
{{{false,'Build a kennel'},{energy=-14,tr=12,craft={4,3}},{false,'The dog sniffed the kennel and lay down beside it. A cat moved in.'}},{{false,'Ask who {n} is waiting for'},{tr=14,stress=-4},{false,'It is a story for three cups of tea. It has no ending yet.'}}},
{false,'At five a man with a stick got off the train. The ginger dog did not bark, it screamed. You see {n}\'s shoulders shaking.'},
{{{false,'Hug {n}'},{tr=16,mood=16,stress=-10},{false,'"So it does happen," {he|she} said, and bought a ticket. To the place {he|she} had been waiting for.'}},{{false,'Buy the dog a sausage · $2'},{cash=-2,tr=12,mood=14},{false,'It ate without leaving its owner. It does not look at trains any more.'}}}},
{{false,'The last waltz'},{false,'{n} once played in an orchestra. The violin is at the pawnshop and the term ends on Friday. "My fingers are not what they were," {he|she} lies.'},
{{{false,'Buy the violin back · $14'},{cash=-14,tr=18,mood=6},{false,'The first notes squeaked. Then the whole yard opened its windows.'}},{{false,'Collect from the neighbours'},{energy=-14,tr=13,trust=3,fame=4},{false,'Everyone gave. The one who used to complain about the noise gave most.'}}},
{false,'{n} is putting a band together: violin, accordion, saw and spoons. One person is missing. {He|She} looks at you.'},{{{false,'Take the spoons'},{tr=15,mood=18,stress=-14,fame=6},{false,'The waltz came out in four and a half. Everyone danced.'}},{{false,'Sell the tickets'},{tr=10,cash=12,fame=4},{false,'A full house, not enough chairs, and the takings shared fairly.'}}}},
}f.VIL=a2
local function bk(H)return(a.seed%97+H.cid*5+H.slot)%#a2+1 end
f.vilOf=bk
for t,l in ipairs(a2)do
f.defs['v'..t..'a']={t=l[1],x=l[2],o=l[3]}f.defs['v'..t..'b']={t=l[1],x=l[4],o=l[5]}end
f.add({quarrel={t={false,'A quarrel'},x={false,'{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
more={{false,'It seems to be about a shovel you supposedly never returned.'},{false,'They say you laughed at {his|her} hat. The hat is indeed funny.'},{false,'The root of it is a birthday that you forgot.'}},
o={{{false,'Explain at once'},function(b,j)local Y=C(10)<=4+K((b.stats[5]or 5)/2);if not Y then f.cold(j)end;return f.fx(b,Y and{tr=4,stress=2}or{tr=-12,stress=5},j)..(Y and d(false,' You laughed and shook hands.')or d(false,' It only got worse, one word after another.'))end},
{{false,'Pay back in kind'},function(b,j)f.cold(j);return f.fx(b,{tr=-20,stress=-3,mood=-4},j)end,{false,'A lot was said, and said well. Now it is quiet.'}},{{false,'Let it cool down'},function(b,j)f.cold(j);return f.fx(b,{tr=-7},j)end,{false,'Sometimes time is a friend too, though a slow one.'}}}},
peace={t={false,'Making up'},x={false,'{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
o={{{false,'Sit down and take an apple'},{tr=20,mood=10,stress=-10,satiety=5},{false,'The apples were sour. You ate them all.'}},{{false,'Accept, but remember'},{tr=8,stress=-3},{false,'A thin peace, but without splinters.'}}}},
})function f.cold(j)local q=j.key and f.vil[j.key];if q then q.q=a.elapsed or 0 end end
local function cy()local y,z=B.S(a.hero),a.elapsed or 0
if not y or not a.Social or z<f.vnext or a.noEvents then return end
local aF=a.Social.townPeople(y)
if#aF==0 then return end
local ap=C(#aF)for t=1,#aF do
local H=aF[(ap+t)%#aF+1]local a7=y..':'..H.slot
local q=f.vil[a7]or{s=0}local j={n=H.name,f=H.fem,c=y,key=a7}local ar
if q.q then ar=z-q.q>=21 and'peace'or nil;if ar then q.q=nil end
elseif q.s==0 and H.trust>=30 then ar='v'..bk(H)..'a';q.s=1
elseif q.s==1 and H.trust>=60 then ar='v'..bk(H)..'b';q.s=2
elseif q.s>=1 and H.trust>=45 and C(16)==1 then ar='quarrel'end
if ar and f.push(ar,j)then f.vil[a7]=q;f.vnext=z+14+C(14);return end
end
end
local function al()f.q,f.done,f.vil,f.vnext,f.workDay,f.workMsg={},{},{},20,-1,nil
f.rng=1+(a.seed or 1)%99991
end
v.reg('scenes',{reset=al,day_step=function(b)f.workMsg=nil
if not B.S(a.hero)or(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then return end
local D,G=a.future(1)for u,g in ipairs(aX)do if g[1]==G and g[2]==D then f.push(g[3],{c=B.S(a.hero)})end end
end,week_end=function(b)if b.alive and(a.EduLaw and a.EduLaw.prisonDays or 0)<=0 then cy()end end,extra=function()return{q=f.q,v=f.vil,n=f.vnext,w=f.workDay,r=f.rng}end,
setExtra=function(I)al()f.q,f.vil,f.vnext,f.workDay,f.rng=I.q or{},I.v or{},I.n or(a.elapsed or 0)+7,I.w or-1,I.r or f.rng
for t=#f.q,1,-1 do local p=f.q[t];if type(p)~='table'or not f.defs[p.k or'']then table.remove(f.q,t)elseif not p.a then p.a={}end end
end,screens={scene=ca,season_work=cc},})
end
do
local a=v.V
local K,O,x,X,F,aA=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp,v.math.abs
local d=a.L
local B,A,f=a.World,a.Hero,a.Scene
local C=f.dice
local function N(l)return d(l[1],l[2])end
local function z()return a.elapsed or 0 end
local n={}a.Odds=n
local o
local function aM()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
o=aM()function n.get()return o end
local function ax()local b=a.person;if b and b.name then local E=(b.birthY or 0)*400+(b.m or 1)*31+(b.day or 1);if o.w and o.w~=E then o=aM()end;o.w=E end;if not o.b and b and b.stats then o.b={};for c=1,6 do o.b[c]=b.stats[c]or 5 end end;return o.b or{5,5,5,5,5,5}end
function n.s(c)local b=a.person
local h=b and b.stats and b.stats[c]or 5
if not b then return h end
if c~=5 and(b.energy or 50)<20 then h=h-1 end
if c<=3 and((b.illness or 0)>=2 or b.inj)then h=h-2 elseif(b.illness or 0)==1 and c<=2 then h=h-1 end
if c<=2 and(b.satiety or 50)<15 then h=h-1 end
if(c==4 or c==6)and(b.stress or 0)>=80 then h=h-1 end
return F(h,1,10)end
local a0={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}n.PERK=a0
function n.has(ck)return o.k[ck]==true end
function n.level()ax();return o.l,o.x,40+o.l*30,o.f end
function n.xp(h)if not a.person or not a.person.alive then return end
ax();o.x=o.x+x(0,X(h))while o.l<18 and o.x>=40+o.l*30 do
o.x=o.x-(40+o.l*30);o.l=o.l+1;o.f=o.f+1
local q=d(false,'Level ')..o.l..d(false,'! You may learn a new skill: Affairs, Development.')a.log(d(false,'Experience'),q);n.said=q;o.up=1
end
end
function n.canLearn(i)if o.k[i[1]]then return false,d(false,'Already learned.')end
if(a.person.stats[i[2]]or 0)<i[3]then return false,d(false,'Needed: ')..a.lower(A.statNames()[i[2]])..' '..i[3]..'.'end
if o.f<1 then return false,d(false,'No skill points. A new level gives one.')end
return true
end
function n.learn(i)local Y,G=n.canLearn(i);if not Y then a.err=G;return false end
return v.tx(function()o.k[i[1]]=true;o.f=o.f-1;o.up=nil;a.log(d(false,'Experience'),d(false,'A new skill: ')..N(i[4])..'.');return true end)end
local bS={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function n.nick()local b,V=a.person,1
for c=2,6 do if b.stats[c]>b.stats[V]then V=c end end
local ah=a.Street and a.Street.get()or{};local bW=a.Ring and a.Ring.get()or{}if(bW.w or 0)>=8 then return d(false,'The fighter')elseif(ah.rep or 0)>=50 then return d(false,'Terror of the streets')elseif(ah.jobs or 0)>=12 then return d(false,'The shadow')end
return N(bS[V])end
local bR={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function ao(Q,aH,cn,ch)local h,aj=Q,{}for u,r in ipairs(aH)do
local l,ai=r[1],r[2]if r.k then l,ai=(n.s(r.k)-5)*r.w,bR[r.k]end
l=X(l);h=h+l
if l~=0 then aj[#aj+1]={l,ai,#aj}end
end
table.sort(aj,function(j,aa)if aA(j[1])==aA(aa[1])then return j[3]<aa[3]end;return aA(j[1])>aA(aa[1])end)return X(F(h,cn or 3,ch or 92)),aj
end
n.calc=ao
function n.why(aj,h)local M={}for c=1,O(h or 3,#aj)do M[#M+1]=N(aj[c][2])..(aj[c][1]>0 and' +'or' -')..aA(aj[c][1])end
return table.concat(M,', ')end
local function aC(y)return a.Politics and a.Politics.getFame(y)or 0 end
n.fame=aC
function n.fameWord(y)local h=aC(y)return h>=50 and d(false,'you are loved here')or h>=15 and d(false,'people speak well of you')or h>-15 and d(false,'hardly anybody knows you')or h>-50 and d(false,'people speak ill of you')or d(false,'you are feared here')
end
function n.caught(y,Q)local b,M=a.person,B.Cities()[y or 0]local ah=a.Street and a.Street.get()or{cop={},heat={},rep=0}local cj=a.Street and a.Street.heat(y)or 0
local s=aC(y)return ao(Q,{{((M and M.d and M.d.safe or 5)-5)*4,{false,'order in the town'}},
{cj/4,{false,'you are wanted'}},{ah.cop[y or 0]and-18 or 0,{false,'the station is bought'}},{s<0 and-s/6 or-s/10,s<0 and{false,'a bad name'}or{false,'a good name'}},{-A.craftLevel(b,24)/8,{false,'drill'}},{-(ah.jobs or 0)/4>-8 and-(ah.jobs or 0)/4 or-8,{false,'experience'}},
{n.has('trace')and-10 or 0,{false,'no traces'}},{(A.trait(b,'scar')and 5 or 0)+(A.trait(b,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function n.talk(y,Q,cx)local b=a.person;local s=aC(y)
return ao(Q,{{k=5,w=5},{k=4,w=1},{s/4,s<0 and{false,'a bad name'}or{false,'a good name'}},{n.has('charm')and 10 or 0,{false,'life of the party'}},{(cx or 0)/3,{false,'trust'}},{a.Items and a.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{A.trait(b,'scar')and-4 or 0,{false,'the scar'}},{A.trait(b,'record')and-4 or 0,{false,'a record'}},},3,95)end
function n.scare(y,Q)local b=a.person;local s=aC(y)return ao(Q,{{k=1,w=4},{k=5,w=2},{-s/3,s<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(a.Street and a.Street.get().rep or 0)/3,{false,'a street name'}},{A.craftLevel(b,24)/8,{false,'drill'}},{A.trait(b,'scar')and 6 or 0,{false,'the scar'}},{n.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function n.fight(Q,cr)
local b=a.person
return ao(Q,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{A.craftLevel(b,24)/4,{false,'drill'}},{b.inj and-15 or 0,{false,'an injury'}},cr},4,94)end
function n.run(Q)return ao(Q,{{k=3,w=4},{k=2,w=4},{A.trait(a.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function n.sneak(Q)return ao(Q,{{k=3,w=5},{k=6,w=3},{n.has('soft')and 12 or 0,{false,'a soft step'}},{A.trait(a.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function n.prey()local b=a.person
return X(F(100-(n.s(5)-5)*9-(n.s(1)-5)*6-(n.s(6)-5)*4-A.craftLevel(b,24)/3-(a.Street and a.Street.get().rep or 0)/2+(A.age(b)>=60 and 20 or 0),20,190)*(n.has('sense')and 0.6 or 1))
end
function n.hit(h)return C(100)<=h end
local bO=3
function n.cap(c)local ac=A.age(a.person)local h=O(10,ax()[c]+bO)if c<=3 then h=h-x(0,K((ac-42)/8))elseif c==6 then h=h-x(0,K((ac-55)/10))end
return x(2,h)end
local function bi(c,_,h)a.log(h>_ and d(false,'Growth')or d(false,'The years'),A.statNames()[c]..': '.._..' → '..h..'.')end
function n.grow(c,bd)local b=a.person
if not b or not b.stats then return false end
local _=b.stats[c];o.d[c]=z()if _>=n.cap(c)then o.p[c]=O(o.p[c],60);return false end
o.p[c]=o.p[c]+x(1,X(bd))if o.p[c]>=100 then o.p[c]=0;b.stats[c]=_+1;bi(c,_,_+1);return true end
return false
end
function n.sink(c,bd)local b=a.person
local _=b.stats[c]o.p[c]=o.p[c]-bd
if o.p[c]<0 then
if _>2 then o.p[c]=70;b.stats[c]=_-1;bi(c,_,_-1);return true end
o.p[c]=0
end
return false
end
function n.step(c)local b=a.person
local ac=A.age(b)
local h=(12-b.stats[c])*0.9
if c<=3 then h=h*(ac<30 and 1.2 or ac<45 and 1 or ac<60 and 0.65 or 0.4)end
if(b.illness or 0)>0 or b.inj then h=h*0.4 end
return x(1,X(h))end
local aL={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function n.train(c)local b=a.person
if o.t==z()then a.err=d(false,'Enough for today: one grows while asleep.');return false end
if b.inj and c<=3 then a.err=d(false,'Heal the injury first.');return false end
if b.energy<aL[c][3]+10 then a.err=d(false,'No strength. Get some sleep.');return false end
if b.stats[c]>=n.cap(c)then a.err=d(false,'This is your ceiling. From here one only keeps in shape.');o.d[c]=z()end
if not a.Week.spend(60)then return false end
return v.tx(function()o.t=z();b.energy=b.energy-aL[c][3]local h=n.step(c)if c==4 then o.bk=o.bk+1 end
if c<=2 then b.satiety=x(0,b.satiety-5)end
n.xp(3);n.said=N(aL[c][2])..(n.grow(c,h)and' '..A.statNames()[c]..d(false,' is up!')or'')
return true
end)end
function n.read(h)o.bk=o.bk+(h or 1)end
function n.knows()local b=a.person
local h=x(n.s(4)*10+(n.has('trade')and 15 or 0),n.s(4)*6+O(40,o.bk*2),A.craftLevel(b,9)*2+30,A.craftLevel(b,11)*2+30)return h>=70 and x(5,45-X((h-70)*0.8))or nil
end
function n.guess(h,cw)local p=n.knows()if not p then return nil end
local aE=h*(100+(a.roll(cw or 1,977,2*p+1)-p-1)/2)/100
local r=aE>=400 and 50 or aE>=80 and 10 or aE>=20 and 5 or 1
return x(1,X(aE*(100-p/2)/100/r)*r),x(2,X(aE*(100+p/2)/100/r)*r)
end
function n.birthday(b)local ac=b.age or A.age(b);ax()local function L(c,ap,cd)if ac>=ap and(ac-ap)%cd==0 then
if z()-(o.d[c]or 0)<60 and C(2)==1 then a.log(d(false,'The years'),A.statNames()[c]..d(false,': the years gave way to exercise.'));return end
if b.stats[c]>2 then local _=b.stats[c];b.stats[c]=_-1;bi(c,_,_-1)end
end
end
L(1,46,4);L(2,48,4);L(3,50,5);L(6,58,6);L(4,74,6)end
local function aJ(b)if not b.alive or not b.stats then return end
ax()if(b.illness or 0)>=2 then n.sink(1,12);n.sink(2,18)end
for u,p in ipairs(b.ail or{})do if(p.s or 1)>=2 then n.sink(2,6);n.sink(1,4);break end end
if b.satiety<12 then n.sink(1,8)end
for c=1,6 do if b.stats[c]>ax()[c]and z()-(o.d[c]or 0)>(c<=3 and 70 or 180)then n.sink(c,c<=3 and 5 or 2)end end
end
local bZ={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function cb(k)local b=a.person
local a9=A.statNames()for c=1,6 do
a.card(8,k,464,70)a.bold(18,k+5,a9[c]..' '..b.stats[c],190,19)a.text(206,k+7,b.stats[c]>=n.cap(c)and d(false,'the ceiling')or d(false,'ceiling ')..n.cap(c),90,16)a.text(300,k+7,N(aL[c][1]),166,15,true)
a.box(18,k+32,270,12);a.ink(20,k+34,K(266*F(o.p[c],0,100)/100),8)a.text(18,k+48,N(bZ[c]),272,14)a.btn(300,k+28,166,39,b.stats[c]>=n.cap(c)and d(false,'Keep fit')or'+'..n.step(c)..'%',function()n.train(c)end)k=k+72
end
a.wrap(n.said or d(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),k+2,444,20,2)
end
local function b9(k)local b,a9=a.person,A.statNames()local j,aa=a.pager(610,#a0,6)for c=j,aa do
local i=a0[c];local bb=o.k[i[1]]a.card(8,k,464,62,function()n.learn(i)end)if bb then a.box(11,k+3,458,56);a.box(12,k+4,456,54)end
a.bold(20,k+7,(bb and'● 'or'○ ')..N(i[4]),270,20)
a.text(296,k+9,bb and d(false,'learned')or a9[i[2]]..' '..b.stats[i[2]]..'/'..i[3],168,16)a.text(20,k+35,N(i[5]),440,16)k=k+66
end
end
local function b4()local b=a.person;local cl,I,ba,a5=n.level()a.header(d(false,'Development'),n.nick()..d(false,' · level ')..cl..d(false,' · experience ')..I..d(false,' of ')..ba)
a.box(16,72,448,14);a.ink(18,74,K(444*O(I,ba)/ba),10)a.wrap(d(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..a5..'.',94,444,21,2)
a.tabs({d(false,'Training'),a5>0 and d(false,'Skills: ')..'+'..a5 or d(false,'Skills')})if a.filter==1 then cb(208)else b9(208)end
a.bottom(a.back)end
v.reg('odds',{reset=function()o=aM();n.said=nil end,week_end=aJ,
extra=function()return o end,setExtra=function(I)o=aM();for c,l in pairs(I or{})do o[c]=l end end,deal_cards=function(aB)aB[#aB+1]={d(false,'Development: level ')..n.level()..(o.f>0 and d(false,' · a new skill!')or''),function()n.said=nil;a.open('train',o.f>0 and 2 or 1)end}end,
screens={train=b4},})
end
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,bM,at,A,P,f=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not f then return end
local C,bE=f.dice,f.say
local e={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=e
local bP={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local bN={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function N(l)return d(l[1],l[2])end
local function z()return a.elapsed or 0 end
function e.kidAge(c)return K((z()-c.b)/365)end
local function av(I)return a.year-I.by end
local function bg(ai,ag)local q=ai:match('%S+$')or''if a.ru then
local Q=q:gsub('а$','')
if Q:match('ов$')or Q:match('ев$')or Q:match('ёв$')or Q:match('ин$')then q=ag and Q..'а'or Q end
local bq=q:match('^(.*)ский$')or q:match('^(.*)ская$')if bq then q=bq..(ag and'ская'or'ский')end
end
return q
end
e.surname=bg
local function aO()local b=a.person;return b.housing~='none'and b.homeCid==B.S(a.hero)and B.S(a.hero)or nil end
function e.together()return e.p and e.p.st>=2 and e.p.cid==B.S(a.hero)end
local function aI()local S={};for u,c in ipairs(e.kids)do if not c.away then S[#S+1]=c end end;return S end
e.atHome=aI
f.ext.love=function(u,l)if e.p then e.p.love=F(e.p.love+l,0,100);return d(false,'Closeness ')..(l>0 and'+'or'')..l..'.'end end
f.ext.bond=function(u,l,j)local c=e.kids[j.k or 0];if c then c.bond=F(c.bond+l,0,100);return c.n..d(false,': closeness ')..(l>0 and'+'or'')..l..'.'end end
f.ext.kidcraft=function(u,l,j)local c=e.kids[j.k or 0];if c then c.craft=l end end
f.ext.kidedu=function(u,l,j)local c=e.kids[j.k or 0];if c then c.edu=x(c.edu or 1,l)end end
f.ext.away=function(u,u,j)local c=e.kids[j.k or 0];if c then c.away=true end end
function e.canCourt(H)local b=a.person
return not e.p and H.trust>=45 and A.age(b)>=18 and math.abs(H.age-A.age(b))<=20
end
function e.court(H)local b=a.person
if not e.canCourt(H)then return false end
if b.cash<4 then a.err=d(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()b.cash=b.cash-4
local Y=C(100)<=20+H.trust/2+(b.stats[5]or 5)*4-(A.trait(b,'scar')and 8 or 0)if not Y then
f.ext.tr(b,-4,{n=H.name})a.Social.lastLine=bE({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=H.name})
b.mood=F((b.mood or 60)-6,0,100)return true
end
e.p={n=H.name,f=H.fem,cid=H.cid,by=a.year-H.age,role=H.role,craft=H.craftId,love=35,st=1,seen=z()}a.log(d(false,'Family'),H.name..d(false,': first date.'))f.push('love_first',{n=H.name:match('^%S+')or H.name,f=H.fem,c=H.cid})
a.screen='scene'return true
end)end
local function a8(cv)local i=e.p
if not i then return end
local h=i.n
e.p,e.due,e.want=nil,nil,false
for u,w in ipairs(at.contacts)do if w.name==h then w.trust=O(w.trust or 14,25)end end
a.log(d(false,'Family'),h..': '..cv)
end
local function bp(ag,as,ai)local D,G=a.day,a.current()local c={n=ai,f=ag,b=z()-as*365,by=a.year-as,m=G,d=O(D,28),bond=as>0 and 35 or 60,done=as,edu=1}e.kids[#e.kids+1]=c
e.due,e.want=nil,false
a.log(d(false,'Family'),d(false,'The family now has ')..ai..'.')
return#e.kids
end
local function bD(ag,t)return N((ag and bN or bP)[(t-1)%8+1])end
local function by(ag,ap)for t=0,7 do
local h,bj=bD(ag,ap+t),false
for u,c in ipairs(e.kids)do bj=bj or c.n==h end
if not bj then return h end
end
return bD(ag,ap)
end
local function cA()return{{{false,'A feast for the whole street · $40'},function(b,j)if b.cash<40 then a.err=d(false,'You need $40.');return false end
e.p.st=3
for u,w in ipairs(at.contacts)do if w.cid==B.S(a.hero)then w.trust=F((w.trust or 14)+6,0,100)end end
return f.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},j)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(b,j)if b.cash<5 then a.err=d(false,'You need $5.');return false end
e.p.st=3
return f.fx(b,{cash=-5,mood=18,stress=-12,love=14},j)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
f.add({love_first={must=true,t={false,'An evening for two'},x={false,'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
o={{{false,'Walk to the door'},{love=8,mood=14,stress=-10},{false,'"See you tomorrow," you both said. It was tomorrow already.'}},{{false,'Tell everything about yourself'},{love=12,stress=-6},{false,'{n} listens without looking away. The hardest part turned out to be the easiest.'}},
{{false,'Make {him|her} laugh'},{love=10,mood=16},{false,'The watchman shook his stick at you. You ran like children.'}}}},wedding={must=true,t={false,'The wedding'},x={false,'{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'},o=cA},
quarrel_money={t={false,'A talk about money'},x={false,'The bills are on the table. {n} counted them twice: "It does not add up again. Do you even know what bread costs?"'},
o={{{false,'Sit down and count together'},{love=7,stress=4,craft={11,1}},{false,'You found a mistake and four dollars in an old coat.'}},{{false,'Give $10 for the house'},{cash=-10,love=10},{false,'{n} silently takes out the butter hidden for better times.'}},
{{false,'Slam the door'},{love=-14,stress=-4,mood=-8},{false,'The door came off. You both had to mend it, in silence.'}}}},quarrel_time={t={false,'You are never home'},x={false,'Dinner is cold for the second time. {n} covers it with a plate. "It is not about the food. It is that I talk to your coat."'},
o={{{false,'Stay home tomorrow'},{love=14,stress=-10,energy=10},{false,'Nothing happened all day. That was what happiness looked like.'}},{{false,'Explain what the work is for'},{love=2,stress=3},{false,'{n} nods. But the coat was moved to a farther hook.'}},
{{false,'"Do not start"'},{love=-12,mood=-5},{false,'So nobody started. You sat in silence until night.'}}}},partner_ill={t={false,'Fever'},x={false,'{n} is ill, with a hot forehead and odd jokes. "It will pass," {he|she} says and drops a cup.'},
o={{{false,'Call a doctor · $9'},{cash=-9,love=12},{false,'The doctor prescribed powders, quiet and your company.'}},{{false,'Sit up nights yourself'},{energy=-28,stress=8,love=15,craft={12,1}},{false,'On the third night the fever broke. You fell asleep too, sitting up.'}},
{{false,'Hope it passes'},{love=-15,mood=-6},{false,'It did. But {n} remembers who brought the water. The neighbour.'}}}},partner_offer={t={false,'A good position'},x={false,'{n} holds a letter: a senior post in a workshop, good money, but the first month is at the other end of the country. "I will not go if you say so."'},
o={{{false,'"Go, I will manage"'},{cash=26,love=4,stress=8},{false,'For a month you lived on porridge and letters. The letters were better.'}},{{false,'"Stay"'},{love=8,mood=6},{false,'The letter was torn to pieces. {n} looked at them a little longer than needed.'}},
{{false,'"It is up to you"'},{love=-7,cash=14},{false,'{n} decided. But the question had not been about the job.'}}}},partner_day={t={false,'A forgotten date'},x={false,'There is a tablecloth and two candles. {n} is dressed up and looks at you with interest: do you remember what day it is?'},
o={{{false,'Produce a present · $7'},{cash=-7,love=14,mood=10},{false,'You guessed right. Almost: it was the day of your first quarrel.'}},{{false,'Admit that you forgot'},{love=5,mood=4},{false,'"So did I," laughs {n}. "I just wanted candles."'}},
{{false,'"Payday?"'},{love=-6,mood=3},{false,'The candles were blown out. One was lit again later.'}}}},leaving={must=true,t={false,'An empty hook'},quiet=true,x={false,'There is a suitcase by the door. "I am not angry," says {n}. "There has just been nobody here for a long time. Even when you are home."'},
o={{{false,'Ask {him|her} to stay'},function(b,j)if e.p and C(100)<=40+(b.stats[5]or 5)*4 then e.p.love=32;e.p.seen=z();return d(false,'The suitcase went back on the wardrobe. It is the last time, and you both know it.')end
a8(d(false,'you are no longer together.'));b.mood=x(0,(b.mood or 50)-25);b.stress=F((b.stress or 0)+18,0,100)return d(false,'The door closed quietly. That is how it closes when the matter is settled.')end},
{{false,'Help to carry the suitcase'},function(b,j)a8(d(false,'you parted kindly.'));b.mood=x(0,(b.mood or 50)-15)return d(false,'At the station you talked about the weather. The train was on time.')end}}},
expecting={must=true,t={false,'There will be more of us'},x={false,'{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
o={{{false,'Hug and dance in the kitchen'},{love=14,mood=22,stress=-8},{false,'The neighbours below knocked. You knocked back.'}},{{false,'Start building a cradle'},{love=10,energy=-12,craft={4,4}},{false,'The cradle rocks slightly sideways. But it is solid.'}},
{{false,'Admit that you are scared'},{love=12,stress=-6},{false,'"Me too," says {n}. Being afraid is easier together.'}}}},born={must=true,t={false,'A name'},x={false,'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
o=function(u,j)local S={}for t=0,1 do
local h=by(j.f,(j.i or 1)+t*3)S[#S+1]={{h,h},function(b)bp(j.f,0,h);b.mood=F((b.mood or 60)+25,0,100);if e.p then e.p.love=F(e.p.love+10,0,100)end;return d(false,'Now there is ')..h..d(false,' in the house. Nobody will sleep for a year.')end}
end
return S
end},adopt={must=true,t={false,'The orphanage'},quiet=true,x={false,'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
o={{{false,'Hand over a tool and wait'},function(b,j)if b.cash<25 then a.err=d(false,'You need $25 for papers and clothes.');return false end
b.cash=b.cash-25
local t=bp(j.f,j.m,j.n);e.kids[t].craft=6
b.mood=F((b.mood or 60)+18,0,100)return bE({false,'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'},j)end},
{{false,'Leave: you are not ready'},{stress=5},{false,'The engine hit the floor behind you. You did not look back.'}}}},k1={t={false,'The first step'},x={false,'{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
o={{{false,'Catch {him|her}'},{bond=8,mood=12},{false,'Four steps and your hands. Then twenty more times.'}},{{false,'Let {him|her} get there alone'},{bond=5,mood=12},{false,'{n} reached the window and slapped it: mine.'}}}},
k3={t={false,'A cough at night'},x={false,'{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
o={{{false,'Run for the doctor · $10'},{cash=-10,bond=8,energy=-14},{false,'The doctor came in a coat over pyjamas. In time.'}},{{false,'Give medicine from the bag'},function(b,j)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;return f.fx(b,{bond=8,stress=6},j)end,{false,'By dawn {n} asked about breakfast. The best question in the world.'}},{{false,'Give tea and stay awake'},{energy=-30,stress=14,bond=10},{false,'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'}}}},
k5={t={false,'Why'},x={false,'"Why does the sun not fall? Why does that man limp? Why do we have little money?" {n} asks forty questions over lunch and wants an answer to each.'},
o={{{false,'Answer them all'},{bond=10,energy=-8,kidedu=1},{false,'The thirty-eighth made you think too.'}},{{false,'Invent funny answers'},{bond=9,mood=8},{false,'Now the whole street knows that the sun is nailed on.'}},{{false,'"You will learn when you grow up"'},{bond=-5},{false,'{n} went to ask the neighbours. They answered gladly.'}}}},
k7={t={false,'School'},x={false,'{n} has outgrown every shirt. The teacher says a slate, boots and books will cost $8. Or let the child help at home, as many do.'},
o={{{false,'Get ready for school · $8'},{cash=-8,bond=6,kidedu=2},{false,'On the first day {n} came back without boots: {he|she} gave them to someone who had none.'}},{{false,'Teach at home in the evenings'},{energy=-16,bond=12,kidedu=2},{false,'You learned letters from the newspaper. The first word was "loss".'}},{{false,'Let {him|her} help at home'},{bond=-4,cash=4},{false,'{n} carries water and watches the ones who walk by with books.'}}}},
k9={t={false,'A ginger mongrel'},x={false,'Something is whining inside {n}\'s coat. "He followed me. He hardly eats. He will be a watchdog." Meanwhile the dog is eating your boot.'},
o={{{false,'Keep him'},{bond=14,mood=10,cash=-3},{false,'They named the dog General. He is afraid of chickens.'}},{{false,'Find the dog a good yard'},{bond=2,energy=-5},{false,'{n} visits him daily. The General grew up and pretends to remember.'}},{{false,'Turn him out'},{bond=-14,stress=3},{false,'Three days of silence. You even missed the "why".'}}}},
k11={t={false,'Someone else\'s apples'},x={false,'The gardener brought {n} in by the ear. A shirt full of apples, a grazed knee, and the look is not guilty but defiant.'},
o={{{false,'Work it off together'},{bond=12,energy=-14,trust=4},{false,'By evening the gardener filled a bucket for you himself.'}},{{false,'Pay $4 and talk'},{cash=-4,bond=6},{false,'It turned out the apples were for a sick girl next door.'}},{{false,'Punish'},{bond=-10,stress=4},{false,'{n} was never caught again. That is not the same as never doing it again.'}}}},
k13={t={false,'"You understand nothing"'},x={false,'The door is shut and there is silence behind it. A note says "Keep out". {n} grew up in one summer and is now ashamed of your hat.'},
o={{{false,'Slip a funny note under the door'},{bond=10,mood=8},{false,'An hour later it came back with the spelling corrected and a drawing.'}},{{false,'Leave {him|her} alone'},{bond=4},{false,'By dinner {n} came out and said: "The hat is all right."'}},{{false,'Take the door off'},{bond=-12,craft={4,1}},{false,'Now there is no door and no conversation.'}}}},
k15={t={false,'What to become'},x={false,'{n} is as tall as you are. "It is time to decide. The teacher praises me, the craftsman wants me, and I do not know. How did you choose?"'},
o={{{false,'Study further · $45'},{cash=-45,bond=10,kidedu=3},{false,'Letters from college come on Wednesdays. Each asks for jam.'}},{{false,'Teach your own craft'},function(b,j)
local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
local c=e.kids[j.k or 0];if c then c.craft,c.lv=V,x(12,K(ab*0.5))end
return f.fx(b,{bond=12,energy=-8},j)end,{false,'The first piece came out crooked. You put it where everyone can see it.'}},
{{false,'"Listen to yourself"'},{bond=8,kidcraft=15},{false,'{n} was silent for a week and then said: "I will write for a newspaper."'}}}},k18={t={false,'A suitcase by the door'},x={false,'{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
o={{{false,'Give $30 for the road'},{cash=-30,bond=14,away=1,mood=-4},{false,'The train left. You kept waving for a long time, by then only at the signal.'}},{{false,'Hug and let go'},{bond=8,away=1,mood=-6},{false,'At home you can hear the clock now.'}},{{false,'Ask {him|her} to stay near'},{bond=-2,mood=4},{false,'{n} stayed. The suitcase is under the bed, still packed.'}}}},
k_letter={t={false,'A letter from {n}'},x={false,'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
o={{{false,'Write a long answer'},{bond=8,stress=-8},{false,'You meant to write three lines. It came to six pages.'}},{{false,'Send $10'},{cash=-10,bond=7},{false,'A month later the money came back: "Buy yourself a coat."'}},{{false,'Invite {him|her}'},{bond=10,mood=14,energy=-5},{false,'{n} came for two days and mended everything that creaked.'}}}},
k_help={t={false,'Help from the children'},x={false,'{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},o={{{false,'Accept'},{cash=24,bond=4,mood=8},{false,'Accepting turned out harder than giving.'}},{{false,'Take just enough for tea'},{cash=4,bond=9,mood=10},{false,'You drank tea until midnight.'}}}},
kin_ill={t={false,'A telegram from home'},x={false,'"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},o={{{false,'Send $20 for a doctor'},function(b,j)if b.cash<20 then a.err=d(false,'You need $20.');return false end;b.cash=b.cash-20;e.cure(j.n,92);b.mood=F((b.mood or 60)+4,0,100)end,{false,'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}},
{{false,'Send medicine'},function(b,j)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;e.cure(j.n,80)end,{false,'The parcel took four days. You counted each one.'}},
{{false,'Write that you will come later'},function(b,j)e.cure(j.n,55);b.stress=F((b.stress or 0)+10,0,100)end,{false,'"Later" is a good word. Only a long one.'}}}},kin_parcel={t={false,'A parcel from home'},x={false,'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
o={{{false,'Put the socks on at once'},{rations=2,mood=14,stress=-8},{false,'One is longer than the other. Nothing is warmer.'}},{{false,'Send back $8 and a letter'},{rations=2,cash=-8,mood=16,stress=-10},{false,'{n} hid the money and read the letter to the neighbours.'}}}},
kin_help={t={false,'The roof at home leaks'},x={false,'{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
o={{{false,'Send $12 for the roof'},{cash=-12,mood=10},{false,'The basin now holds flowers.'}},{{false,'Ask the neighbours to help'},{energy=-5,stress=3},{false,'They mended it for one evening and one dinner. You will hear about that dinner.'}}}},
kin_dead={must=true,t={false,'A black border'},x={false,'{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
o={{{false,'Go to say goodbye · $10'},{cash=-10,stress=6,mood=-14,energy=-10},{false,'More people stood at the grave than you expected. Each told a story.'}},{{false,'Light a candle here'},{mood=-16,stress=4},{false,'The candle burned steadily to the end.'}}}},
kin_house={must=true,t={false,'The key to the house'},quiet=true,x={false,'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
o={{{false,'Keep the house'},function(b,j)P.addProp(j.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{false,'There are marks of your height on the door frame. The last is from age twelve.'}},{{false,'Sell it'},function(b)b.cash=b.cash+120;b.mood=x(0,(b.mood or 60)-8);return'+$120'end,{false,'The buyer promised not to cut down the apple tree.'}}}},
})function e.cure(h,b1)for u,c in ipairs(e.kin)do if c.n==h then c.sick=C(100)>b1 and z()+20+C(30)or nil end end
end
function e.weekCost()local w=0
for u,c in ipairs(aI())do local j=e.kidAge(c);w=w+(j<7 and 2 or j<16 and 3 or 1)end
return w
end
function e.weekIncome()
local i=e.p
if not i or i.st<2 then return 0 end
local bs=false
for u,c in ipairs(aI())do if e.kidAge(c)<3 then bs=true end end
local cz=bM.meanWeeklyWage(B.Cities()[i.cid])or 20
return bs and 0 or x(1,X(cz*0.2))end
local bT={1,3,5,7,9,11,13,15,18}
local bU={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function aJ(b,ad)if not b.alive then return end
local i=e.p
local bt,bA=e.weekCost(),e.weekIncome()b.cash=b.cash+bA
local bc=O(b.cash,bt);b.cash=b.cash-bc
if ad then ad.family=(ad.family or 0)+bA-bc end
if bc<bt then
for u,c in ipairs(aI())do c.bond=x(0,c.bond-3)end
if i then i.love=x(0,i.love-3)end
b.stress=F((b.stress or 0)+6,0,100)if ad then ad.note=d(false,'There was not enough for the children\'s food and shoes.')end
end
if i then
local bz=z()-(i.seen or 0)local br=i.cid~=B.S(a.hero)if bz>21 or(br and bz>10)then i.love=x(0,i.love-(br and 3 or 2))elseif i.st>=2 and i.love<90 then i.love=i.love+1 end
if i.love<=12 and f.push('leaving',{n=i.n:match('^%S+')or i.n,f=i.f,c=i.cid})then return end
if i.st==2 and i.love>=75 and not i.asked and e.together()and f.push('wedding',{n=i.n:match('^%S+')or i.n,f=i.f})then i.asked=z();return end
if i.asked and z()-i.asked>120 then i.asked=nil end
end
if e.due and z()>=e.due and(not i or e.together())then
e.due=nil
if f.push('born',{f=C(2)==1,i=C(8)})then return end
e.due=z()end
for t,c in ipairs(e.kids)do
local j=e.kidAge(c)for u,T in ipairs(bT)do
if j>=T and c.done<T and not c.away then
c.done=T
if j<=T+1 and f.push('k'..T,{n=c.n,f=c.f,k=t})then return end
end
end
end
if z()<e.gap then return end
local J={}if e.together()then for u,q in ipairs(bU)do J[#J+1]={q,{n=i.n:match('^%S+')or i.n,f=i.f}}end end
for t,c in ipairs(e.kids)do
if c.away and e.kidAge(c)>=18 then J[#J+1]={(c.bond>=60 and b.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=t}}end
end
for u,c in ipairs(e.kin)do
if not c.sick then
local L=av(c)>=62
J[#J+1]={L and C(2)==1 and'kin_ill'or C(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=b.home}}end
end
if#J>0 and C(3)==1 then
local p=J[C(#J)]if p[1]~=e.last and f.push(p[1],p[2])then e.last=p[1];e.gap=z()+26+C(24)end
end
end
local function cq(b)local i=e.p
if i and e.want and not e.due and e.together()and i.love>=50 and(i.f and true or false)~=(b.sex==2)then
if x(i.f and av(i)or 0,b.sex==2 and A.age(b)or 0)<45 and C(4)==1 then
e.due=z()+250+C(25);e.want=false
f.push('expecting',{n=i.n:match('^%S+')or i.n,f=i.f})end
end
for t=#e.kin,1,-1 do
local c=e.kin[t]local j=av(c)if(c.sick and z()>=c.sick)or(j>=70 and C(1000)<=(j-66)*2)then
if not f.push('kin_dead',{n=c.n,f=c.f,c=b.home})then break end
table.remove(e.kin,t)
if#e.kin==0 then
b.noKin=true
f.push('kin_house',{c=b.home})P.syncHousing()end
break
end
end
end
function e.heirs()local S={}for t,c in ipairs(e.kids)do if e.kidAge(c)>=1 then S[#S+1]=t end end
table.sort(S,function(j,aa)return e.kids[j].b<e.kids[aa].b end)
return S
end
function e.continueAs(t)local L,c=a.person,e.kids[t]if not L or L.alive or not c then return false end
return v.tx(function()local aU=x(0,16*365+4-(z()-c.b))local as=K(aU/365)if aU>0 then
local cB=a.year
local D,G,k=a.future(aU)
a.day=D;a.date(G);a.year=k;a.elapsed=z()+aU
for cC=cB+1,k do v.emit('year_end',cC)end
end
local ac=e.kidAge(c)local q={}for aP=1,6 do q[aP]=F(K(((L.stats or{})[aP]or 5)/2+2.5)+C(3)-2,2,9)end
local bu={}if c.craft then bu[c.craft]=c.lv or 14 end
local b={name=c.n..' '..bg(L.name,c.f),sex=c.f and 2 or 1,age=ac,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=q,home=L.homeCid and L.homeCid>0 and L.homeCid or L.home,startCid=B.S(a.hero)or L.home,familyTier=L.cash>=400 and 3 or L.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=x(6,K(L.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=x(1,L.bagType or 1),tent=L.tent,skills={work=10,nav=10,drive=0,count=q[4]*4},crafts=bu,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local ci,ce,b0,bv=P.ownedHome,P.flats,P.bag,a.Under and a.Under.deadNpcs
for u,h in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local G=v.mods[h]if G then
if G.reset then G.reset()elseif G.unpack then G.unpack(nil)end
if G.setExtra then G.setExtra({})end
end
end
P.ownedHome,P.flats,P.bag=ci,ce,b0
if bv then a.Under.deadNpcs=bv end
for u,w in ipairs(at.contacts)do w.trust=x(12,K((w.trust or 14)*0.5))end
local aq,i={},e.p
if i and a.year-i.by<80 then aq[1]={n=i.n,f=i.f,by=i.by};b.noKin=false;b.home=i.cid end
for aP,af in ipairs(e.kids)do
if aP~=t then local w=at.addContact(af.n..' '..bg(L.name,af.f),af.f and d(false,'sister')or d(false,'brother'),b.home,0);w.trust=F(40+K(af.bond/3),40,80)end
end
local a6=e.gen+1
e.p,e.kids,e.kin,e.due,e.want,e.gap,e.gen=nil,{},aq,nil,false,z()+30,a6
f.q={}a.person=b
local T=b.home
if B.Cities()[T]and not B.Cities()[T].ghost then a.hero=B.cityHex(T)end
b.start=a.hero;b.startCid=B.S(a.hero)or T
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
B.updateRoutes()P.syncHousing()if a.Past then
a.Past.before={{c.by,d(false,'Parent: ')..L.name..d(false,'. Childhood was spent in this very house.')},{a.year,d(false,'Inheritance: ')..a.dollars(b.cash)..d(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d(false,'Independent life begins after a parent: ')..L.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d(false,'A new generation'),b.name..d(false,', ')..ac..d(false,' y. Life goes on.')..(as>0 and d(false,' Years passed: ')..as..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local bX={{false,'dating'},{false,'living together'},{false,'married'}}local function cs(b,i)local aN=B.S(a.hero)==i.cid
local aH={}local function au(M,aD)aH[#aH+1]={M,aD}end
au(d(false,'Evening together · 2 h, $3'),function()if not aN then a.err=i.n..d(false,' lives in ')..B.title(B.Cities()[i.cid])..'.';return end
if i.day==z()then a.err=d(false,'You have already spent this evening together.');return end
if b.cash<3 then a.err=d(false,'You need $3.');return end
if not a.Week.spend(120)then return end
v.tx(function()b.cash=b.cash-3;i.day,i.seen=z(),z();i.love=F(i.love+5,0,100);b.mood=F((b.mood or 60)+8,0,100);b.stress=x(0,(b.stress or 0)-10)end)
a.err=d(false,'A good evening. Closeness +5.')end)au(aN and d(false,'A present · $8, once a week')or d(false,'A letter and a present · $8'),function()if(i.gift or-9)>z()-7 then a.err=d(false,'There was a present this week already.');return end
if b.cash<8 then a.err=d(false,'You need $8.');return end
v.tx(function()b.cash=b.cash-8;i.gift,i.seen=z(),z();i.love=F(i.love+8,0,100)end)a.err=d(false,'Closeness +8.')end)if i.st==1 then
au(d(false,'Live together'),function()
if not aN or not aO()then a.err=d(false,'You need a home in the same town.');return end
if b.housing=='rent'and P.lease and P.lease.kind=='dorm'then a.err=d(false,'A dormitory does not take couples.');return end
if i.love<60 then a.err=d(false,'Too early: closeness 60 is needed.');return end
v.tx(function()i.st=2;i.love=F(i.love+6,0,100);a.log(d(false,'Family'),i.n..d(false,': we live together now.'))end)end)
else
if not aN and aO()then
au(d(false,'Ask to move here'),function()if i.love<50 then a.err=d(false,'Closeness 50 is needed.');return end
if b.cash<15 then a.err=d(false,'Moving costs $15.');return end
v.tx(function()b.cash=b.cash-15;i.cid=B.S(a.hero);i.love=i.love-5;i.seen=z();a.log(d(false,'Family'),d(false,'The family moved to ')..B.title(B.Cities()[i.cid])..'.')end)end)end
if(i.f and true or false)~=(b.sex==2)then
au(e.due and d(false,'Expecting a child')or e.want and d(false,'Want a child: yes')or d(false,'Want a child: no'),function()if e.due then a.err=d(false,'Weeks left: ')..x(1,K((e.due-z())/7));return end
v.tx(function()e.want=not e.want end)end)end
end
au(d(false,'Part'),function()a.confirm(d(false,'Part?'),d(false,'This cannot be undone. The children stay with you.'),function()v.tx(function()a8(d(false,'you parted.'))end);a.screen='family'end,d(false,'Part'))
end)return aH
end
local function b5()local b=a.person
a.header(d(false,'Family'),e.gen>1 and d(false,'generation ')..e.gen or nil)local k,i=72,e.p
if i then
a.card(8,k,88,94);a.Face.who(11,k+5,0.8,{name=i.n,fem=i.f or false,age=av(i),cid=i.cid},i.love>=70 and 1 or i.love<30 and 2 or nil)
a.bold(106,k+4,i.n..', '..av(i),360,22)a.text(106,k+34,N(bX[i.st]),360,17)a.text(106,k+60,d(false,'Closeness ')..i.love,130,17);a.box(240,k+64,226,12);a.ink(242,k+66,K(222*F(i.love,0,100)/100),8)k=k+102
for u,r in ipairs(cs(b,i))do a.btn(8,k,464,48,r[1],r[2]);k=k+54 end
else
k=a.wrap(d(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),k,444,24)+8
end
a.line(14,k+2,466,k+2);k=k+10
local h=#e.kids
local ct=x(1,K((570-k)/56))local j,aa=a.pager(650,h,O(ct,5))for t=j,aa do
local c=e.kids[t]a.card(8,k,464,50,function()e.sel=t;a.screen='kid'end)a.Face.draw(12,k+2,0.41,a.Face.kid(c),e.kidAge(c))a.bold(62,k+13,c.n..', '..e.kidAge(c),146,20)
a.text(210,k+15,c.away and d(false,'lives apart')or d(false,'at home'),130,16)a.box(346,k+18,90,12);a.ink(348,k+20,K(86*c.bond/100),8)a.bold(446,k+8,'›',22,28)k=k+56
end
local aq={}for u,c in ipairs(e.kin)do aq[#aq+1]=c.n..' ('..av(c)..')'end
if h==0 then k=a.wrap(#aq>0 and d(false,'Parents: ')..table.concat(aq,', ')..'.'or d(false,'Your parents are gone.'),k,444,22)+4 end
local M=B.city(a.hero)if M and(M.class or 1)>=2 and h<5 and(aO()and(b.housing=='own'or(i and i.st>=2)))then
a.btn(8,O(k,592),464,50,d(false,'Adopt a child'),function()if e.adoptDay and z()-e.adoptDay<30 then a.err=d(false,'The orphanage sees you once a month.');return end
local s=C(2)==1
v.tx(function()e.adoptDay=z();f.push('adopt',{n=by(s,C(8)),f=s,m=3+C(6)})end)
if f.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local bl={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function b8()local b,c=a.person,e.kids[e.sel]
if not c then a.screen='family';return end
local j=e.kidAge(c)a.header(c.n..', '..j,(c.f and d(false,'born ')or d(false,'born '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),j,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d(false,'Closeness ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,K(326*F(c.bond,0,100)/100),8)local k=a.wrapAt((j<7 and d(false,'For now the lessons are a spoon, stairs and words.')or d(false,'Education: ')..N(bl[c.edu or 1])..'.')
..(c.craft and' '..d(false,'Drawn to a trade: ')..A.craftName(c.craft)..'.'or'')..d(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
k=x(k,212)if c.away then
a.btn(8,k,464,62,d(false,'Write a letter · 30 min'),function()if(c.day or-9)>z()-7 then a.err=d(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
v.tx(function()c.day=z();c.bond=F(c.bond+4,0,100)end)
a.err=d(false,'Closeness +4.')end)else
local function bL(co,bw,aD)return function()if not aO()then a.err=d(false,'The children are at home and you are away.');return end
if c.day==z()then a.err=d(false,'Enough for today: bedtime.');return end
if b.energy<bw+5 then a.err=d(false,'Not enough energy.');return end
if not a.Week.spend(co)then return end
v.tx(function()c.day=z();b.energy=b.energy-bw;aD()end)end
end
a.btn(8,k,464,62,j<10 and d(false,'Play · 1 h')or d(false,'Walk and talk · 1 h'),bL(60,4,function()c.bond=F(c.bond+4,0,100);b.stress=x(0,(b.stress or 0)-8);b.mood=F((b.mood or 60)+6,0,100);a.err=d(false,'Closeness +4, stress -8.')end))
if j>=8 then
a.btn(8,k+70,464,62,d(false,'Teach your craft · 2 h'),bL(120,10,function()local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
if c.craft~=V then c.craft,c.lv=V,0 end
c.lv=O(x(5,K(ab*0.7)),(c.lv or 0)+1);c.bond=F(c.bond+2,0,100)
a.err=A.craftName(V)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function b6()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d(false,'Who goes on'))local k=a.wrap(d(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for h,t in ipairs(e.heirs())do
if h<=5 then
local c=e.kids[t]a.card(8,k,464,70,function()e.continueAs(t)end)a.bold(20,k+9,c.n..', '..e.kidAge(c),400,22)a.text(20,k+40,N(bl[c.edu or 1])..(c.craft and' · '..A.craftName(c.craft)or'')..d(false,' · closeness ')..c.bond,410,17)
a.bold(446,k+18,'›',22,28)k=k+78
end
end
a.btn(8,706,464,58,d(false,'Back'),a.go('bio_end'))end
local function al()e.p,e.kids,e.kin,e.want,e.due,e.gap,e.gen,e.sel,e.last,e.adoptDay,e.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function e.begin(b)al()f.rng=1+(a.seed*7+11)%99991
if b.noKin then return end
local ac=A.age(b)for t,s in ipairs({true,false})do
local j=ac+19+C(14)if j<78 and not(b.noDad and not s)then e.kin[#e.kin+1]={n=s and d(false,'Mother')or d(false,'Father'),f=s,by=a.year-j}end
end
end
v.reg('family',{reset=al,week_end=aJ,day_step=function(b)local G=a.current()if e.mon~=G then if e.mon then cq(b)end;e.mon=G end
end,extra=function()return{p=e.p,k=e.kids,o=e.kin,w=e.want,d=e.due,g=e.gap,n=e.gen,l=e.last,a=e.adoptDay,m=e.mon}end,
setExtra=function(I)al()e.p,e.kids,e.kin,e.want,e.due=I.p,I.k or{},I.o or{},I.w or false,I.d
e.gap,e.gen,e.last,e.adoptDay,e.mon=I.g or(a.elapsed or 0)+20,I.n or 1,I.l,I.a,I.m
if not I.o and a.person and(a.elapsed or 0)>0 then e.begin(a.person)end
end,deal_cards=function(aB)local i,h=e.p,#aI()aB[#aB+1]={d(false,'Family: ')..(i and i.n..(h>0 and d(false,', children at home: ')..h or'')or h>0 and d(false,'children at home: ')..h or#e.kin>0 and d(false,'parents')or d(false,'nobody yet')),a.go('family')}
end,screens={family=b5,kid=b8,heir=b6},})
end
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,A,P,bY,f=a.World,a.Hero,a.Items,a.Store,a.Scene
if not f then return end
local C=f.dice
local function N(l)return d(l[1],l[2])end
local m={gap=30,mon=nil,workDay=-1,free=300}a.Home=m
local a1={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}m.UP=a1
local aZ,bm,bQ=12,6,4
m.MAX_ROOMS=aZ
local bn={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}m.ROOMS=bn
local ay={}for u,r in ipairs(bn)do ay[r[1]]=r end
function m.roomName(c)return c=='empty'and d(false,'Empty room')or N(ay[c][2])end
function m.total(g)local h=0;for u,s in ipairs(m.rooms(g))do h=h+#s end;return h end
function m.count(g,ae)local h=0;for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if c==ae then h=h+1 end end end;return h end
function m.shape(g)local M={};for c,s in ipairs(m.rooms(g))do M[c]=#s end;return M end
local function bF(g)local r,W=g.r,g.up
for u,c in ipairs({'bath','garage'})do
if W[c]then
W[c]=nil
local h,T=0,nil
for u,s in ipairs(r)do h=h+#s end
for w,l in ipairs(r[1])do if l=='empty'then T=w end end
if not T and h<aZ and#r[1]<bm then T=#r[1]+1 end
if not T then for u,cu in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for w,l in ipairs(r[1])do if l==cu then T=T or w end end end end
if T then r[1][T]=c end
end
end
end
function m.rooms(g,bf)if g.r then if g.up and(g.up.bath or g.up.garage)then bF(g)end;return g.r end
local aY=a.Market
bf=bf or g.tp and aY and aY.HOMES[g.tp]and aY.HOMES[g.tp][8][1]or{2,1}local aw,r={},{}for s,h in ipairs(bf)do r[s]={};for w=1,h do r[s][w]='empty';aw[#aw+1]={s,w}end end
local W=g.up or{}local function a4(ae)for u,bH in ipairs({'empty','living','kitchen','bed'})do
if bH=='bed'and ae=='rent'then return end
for u,b in ipairs(aw)do if r[b[1]][b[2]]==bH then r[b[1]][b[2]]=ae;return end end
end
end
if#aw>1 then r[#r][#r[#r]]='bed';a4('kitchen');if#aw>2 then a4('living')end else r[1][1]='bed'end
for u,c in ipairs({'work','books','nursery','lodger'})do if W[c]then a4(c=='lodger'and'rent'or c);W[c]=nil end end
if W.beds then for u,b in ipairs(aw)do r[b[1]][b[2]]='dorm'end;W.beds=nil end
if g.mode=='beds'then g.mode='rooms'end
g.r=r
if g.up and(g.up.bath or g.up.garage)then bF(g)end
return r
end
local an={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function m.ownRooms(g)local h=0;for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if not an[c]then h=h+1 end end end;return h end
function m.roomIncome(g,M)if not M or M.ghost then return 0 end
local W,aR=g.up or{},{}
for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do
if an[c]then
local l=an[c]if c=='shop'then l=l*(0.6+0.2*(M.class or 1))elseif c=='plant'then l=l*(W.power and 1.2 or 0.8)else l=l*(W.furn and 1.2 or 1)end
aR[#aR+1]=l
end
end end
table.sort(aR,function(j,aa)return j>aa end)
local aV=0
for c,l in ipairs(aR)do aV=aV+l*(c>6 and 0.7 or 1)end
if aV==0 then return 0 end
return x(1,X((P.weeklyRoomRent(M)or 6)*aV*(0.5+0.06*g.cond)*(1+(W.pipes and 0.12 or 0)+(W.power and 0.08 or 0)+(W.stove and 0.05 or 0))))end
local function be(g,ak)
local b=a.person
if g.cond<4 then a.err=d(false,'Repair first: the house is below 4.');return false end
if b.cash<ak then a.err=d(false,'You are short of ')..a.dollars(ak-b.cash)..'.';return false end
return true
end
function m.setRoom(g,s,w,ae)local aG,D=m.rooms(g)[s],ay[ae]if not aG or not aG[w]or not D or aG[w]==ae then return false end
if D[7]and not a.Market.hasYard(g)then a.err=d(false,'Not in a flat: it takes a house of your own.');return false end
if D[6]and a.year<D[6]then a.err=d(false,'Not invented yet. Wait until ')..D[6]..d(false,'.');return false end
if D[5]and s>1 then a.err=d(false,'Only on the ground floor.');return false end
if an[ae]and not an[aG[w]]and not g.tenant and g==m.here()and m.ownRooms(g)<=1 then a.err=d(false,'This is the last room you live in yourself.');return false end
if not be(g,D[3])then return false end
return v.tx(function()
local b=a.person
b.cash=b.cash-D[3];aG[w]=ae
b.mood=F((b.mood or 60)+3,0,100)return true
end)end
function m.allLet(g,ae)local h=0
for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if not an[c]then h=h+1 end end end
local ak=h*ay[ae][3]return h,ak,function()
if not be(g,ak)then return false end
return v.tx(function()a.person.cash=a.person.cash-ak
for u,s in ipairs(g.r)do for w,c in ipairs(s)do if not an[c]then s[w]=ae end end end
return true
end)end
end
function m.canAdd(g,s)local r=m.rooms(g)if not a.Market.hasYard(g)or m.total(g)>=aZ then return false end
if s==#r+1 then return s<=bQ end
return r[s]~=nil and#r[s]<(s==1 and bm or#r[s-1])end
function m.addCost(y,s)return x(16,X((P.homePrice(B.Cities()[y])or 300)*(s>1 and 0.19 or 0.22)))end
function m.addRoom(g,y,s)local ak=m.addCost(y,s)
if not m.canAdd(g,s)or not be(g,ak)then return false end
return v.tx(function()a.person.cash=a.person.cash-ak
local r=m.rooms(g)r[s]=r[s]or{}r[s][#r[s]+1]='empty'g.f=(g.f or 1)+0.18
g.upkeep=(g.upkeep or 4)+1
a.log(d(false,'Home'),(s>1 and d(false,'A new room upstairs, rooms now: ')or d(false,'The extension is ready, rooms now: '))..m.total(g)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function m.upName(Z,y)if Z[1]=='stove'then return a.modernTown(y)and d(false,'Radiators')or d(false,'A new stove')end
if Z[1]=='garden'and a.modernTown(y)then return d(false,'Garden and greenhouse')end
if Z[1]=='power'and a.year>=1945 then return d(false,'New wiring')end
return N(Z[2])end
function m.target()local y=B.S(a.hero)if not y then return nil end
for u,g in ipairs(P.props(y))do if g==a.estate then return g,y end end
return m.here()
end
function m.here()local b,y=a.person,B.S(a.hero)local g=y and P.ownedHome[y]if g and not g.tenant and b.housing=='own'then return g,y end
end
function m.has(g,c)return g~=nil and m.count(g,c)>0 end
local function U(g,c)return g and(g.up and g.up[c]or ay[c]and m.count(g,c)>0)end
local function bJ(b)local V,ab=4,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
return V,ab
end
function m.buildKey(c)for t,Z in ipairs(a1)do if Z[1]==c then return m.build(t)end end end
function m.build(t)local Z,b=a1[t],a.person
local g,y=m.target()
if not g or U(g,Z[1])then return false end
if Z[5]and a.year<Z[5]then a.err=d(false,'Not invented yet. Wait until ')..Z[5]..d(false,'.');return false end
if g.cond<4 then a.err=d(false,'Repair first: the house is below 4.');return false end
if b.cash<Z[3]then a.err=d(false,'You are short of ')..a.dollars(Z[3]-b.cash);return false end
return v.tx(function()b.cash=b.cash-Z[3]g.up=g.up or{};g.up[Z[1]]=1
b.mood=F((b.mood or 60)+8,0,100)a.log(d(false,'Home'),m.upName(Z,y)..d(false,': done.'))
return true
end)end
function m.evening()local b=a.person
local g=m.here()if not U(g,'work')then return false end
if m.workDay==a.elapsed then a.err=d(false,'Enough at the bench for today.');return false end
if b.energy<20 then a.err=d(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return v.tx(function()local w,ab=bJ(b)local aS=2+K(ab/12)+C(2)m.workDay=a.elapsed
b.energy=b.energy-15;b.cash=b.cash+aS
A.gainCraft(b,w,1)a.err=A.craftName(w)..': +$'..aS..d(false,', craft +1')
return true
end)end
f.ext.cond=function(u,l)local g=m.here();if g then g.cond=F(g.cond+l,1,10);return d(false,'House ')..(l>0 and'+'or'')..l..'.'end end
f.add({leak={t={false,'Dripping'},x={false,'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
o={{{false,'Hire a roofer · $14'},{cash=-14,cond=1},{false,'He found a nest in the roof and carefully worked around it.'}},{{false,'Climb up yourself'},function(b,j)local Y=C(100)<=45+(b.crafts[4]or 0);return f.fx(b,Y and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},j)..(Y and d(false,' Dry! Almost.')or d(false,' You came down faster than you went up.'))end},{{false,'Put another basin'},{cond=-1,stress=4},{false,'At night the house plays the basins. The tune is dull.'}}}},
mice={t={false,'Mice'},x={false,'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
o={{{false,'Get a cat'},{mood=8,stress=-4,cash=-2},{false,'The cat looked at the mice, at you, and went to sleep. But the mice left.'}},{{false,'Block the holes'},{energy=-12,craft={4,1}},{false,'Nineteen holes. You left the twentieth out of respect.'}}}},
wall={t={false,'Behind the wallpaper'},x={false,'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
o={{{false,'Open the niche'},function(b,j)local r=C(3);return f.fx(b,r==1 and{cash=18,mood=8}or r==2 and{mood=10}or{cond=-1},j)..(r==1 and d(false,' There was a jar of coins.')or r==2 and d(false,' There was a tin soldier. He had waited long enough.')or d(false,' There was a pipe. Now it is in the room.'))end},{{false,'Keep the drawing and paper over'},{mood=8,stress=-5},{false,'You framed the drawing. It shows this very house, with a flag.'}}}},
lodger={t={false,'The lodger'},x={false,'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},more={{false,'The instrument is already outside, in the rain.'},{false,'He plays, in his own words, "almost".'}},
o={{{false,'Yes'},{mood=12,stress=-8,fame=2},{false,'Passers-by now stop under your windows. Some with a slipper in hand.'}},{{false,'Yes, for $6'},{cash=6,mood=4},{false,'He paid at once and played something ironic.'}},{{false,'No'},{mood=-4},{false,'The piano was taken away. In the evenings he drums his fingers on the table.'}}}},
orchard={t={false,'Harvest'},x={false,'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
o={{{false,'Give to the neighbours'},{trust=8,fame=4,mood=8},{false,'For a month you were treated to your own apples in various pies.'}},{{false,'Take to the market'},{cash=11,energy=-14},{false,'Everything was sold. Even the wormy ones, "for honesty".'}},{{false,'Make jam'},{rations=4,energy=-10},{false,'Twenty jars. There were nineteen lids.'}}}},
guests={t={false,'Visitors asking'},x={false,'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
o={{{false,'Give the society $25'},{cash=-25,fame=14,mood=8},{false,'The shelter got new blankets. And your surname, misspelled.'}},{{false,'Give the inventor $30'},function(b,j)if b.cash<30 then a.err=d(false,'You need $30.');return false end;local Y=C(5)<=2;return f.fx(b,{cash=Y and 45 or-30,mood=4},j)..(Y and d(false,' The potato peeler sells! Here is your share.')or d(false,' The machine took off. It was a potato peeler.'))end},{{false,'See nobody'},{fame=-4,stress=-2},{false,'They argued outside for a long time about whose fault it was.'}}}},
})local function aJ(b,ad)for u,p in ipairs(P.allProps())do
local y,g=p[1],p[2]local M=B.Cities()[y]if not g.tenant and g.cond>=3 then
local h=m.roomIncome(g,M)if h>0 then
b.cash=b.cash+h;g.wear=(g.wear or 0)+1
if ad then ad.earned=ad.earned+h end
end
end
if U(g,'garden')and a.current()>=5 and a.current()<=10 and y==B.S(a.hero)then
local ah=bY.swapActiveTown(y)if(ah.locker[1]or 0)<12 then ah.locker[1]=(ah.locker[1]or 0)+2;ah.dirty=true end
end
end
local g=m.here()if g then
local bG=m.count(g,'books')
if bG>0 then local w,ab=bJ(b);if ab>0 then A.gainCraft(b,w,O(2,bG))end end
if U(g,'gym')then A.heal(b,1)end
if U(g,'office')then A.gainCraft(b,16,1)end
if U(g,'stove')and(a.current()>=11 or a.current()<=3)then A.heal(b,1)end
if U(g,'pipes')then A.heal(b,2)end
if U(g,'nursery')and a.Family then for u,c in ipairs(a.Family.atHome())do c.bond=O(100,c.bond+1)end end
end
if(a.elapsed or 0)<m.gap then return end
local J={}if g then
J={'mice','wall'}if g.cond<=7 then J[#J+1]='leak';J[#J+1]='leak'end
if U(g,'rent')then J[#J+1]='lodger'end
if U(g,'garden')and(a.current()==9 or a.current()==8)then J[#J+1]='orchard';J[#J+1]='orchard'end
end
if b.cash>=600 and B.S(a.hero)then J[#J+1]='guests'end
if#J>0 and C(3)==1 then
local c=J[C(#J)]
if c~=m.last and f.push(c,{})then m.last=c;m.gap=(a.elapsed or 0)+35+C(30)end
end
end
function m.monthTax(b)local a3=-1
a3=a3+#P.allProps()return x(0,X((b.cash-m.free)*0.015))+x(0,a3)*4
end
local function b2(b,ad)
local g=m.here()if g then
if U(g,'stove')and(a.current()>=11 or a.current()<=3)then b.energy=O(100,b.energy+5)end
if U(g,'bed')then b.energy=O(100,b.energy+4)end
if U(g,'kitchen')then b.satiety=O(100,b.satiety+5)end
if U(g,'living')then b.mood=O(100,(b.mood or 60)+2)end
if U(g,'gym')then b.stress=x(0,(b.stress or 0)-1)end
if U(g,'plant')then b.mood=x(0,(b.mood or 60)-2)end
if U(g,'power')then b.mood=O(100,(b.mood or 60)+2)end
if U(g,'pipes')then b.stress=x(0,(b.stress or 0)-1)end
if U(g,'bath')then b.stress=x(0,(b.stress or 0)-3)end
end
local G=a.current()if m.mon~=G then
if m.mon then
local bh=O(b.cash,m.monthTax(b))if bh>0 then b.cash=b.cash-bh;if ad then ad.tax=(ad.tax or 0)+bh end end
end
m.mon=G
end
end
local function b7()local g,y=m.target()if not g then a.screen=B.S(a.hero)and'housing'or'map';return end
a.House.screen(g,y)end
local function al()m.gap,m.mon,m.workDay,m.last=30,nil,-1,nil end
v.reg('home',{reset=al,day_step=b2,week_end=aJ,extra=function()local W={}for y,g in pairs(P.ownedHome)do if g.up then W[y]=g.up end end
return{u=W,g=m.gap,m=m.mon,w=m.workDay,l=m.last}end,setExtra=function(I)al()for y,W in pairs(I.u or{})do if P.ownedHome[y]then P.ownedHome[y].up=W end end
m.gap,m.mon,m.workDay,m.last=I.g or(a.elapsed or 0)+30,I.m,I.w or-1,I.l
end,screens={home_up=b7},})
end
