return function()
local c=L17
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,E,a9,bH,as=a.L,a.Hands,a.Pen,a.Rules,a.Odds
local P,aZ,bb,r=E.G,E.finish,E.act,a.Scene.dice
local aH,a1=a.Gigs,a.EduLaw
local function D(I)return b(I[1],I[2])end
local a6={{{false,'Fedor Kryazh'},false,52,1,{false,'Made off with the statue of a donkey from the square. It is bronze and weighs as much as a donkey.'},{
{{false,'The sweeper'},{false,'I saw a barrow at night, and ears in the barrow.'},{false,'That night he mended my roof until morning.'}},{{false,'The scrap dealer'},{false,'He brought a hoof and asked if I took the rest.'},{false,'Another man brought me bronze, one in a hat.'}},
{{false,'A neighbour'},{false,'Something stands under a sheet in the shed, and it shines.'},{false,'Under the sheet in the shed is a chest. I covered it myself.'}},
{{false,'The tracks'},{false,'The wheel marks lead from the square to his gate.'},{false,'The wheel marks end at another gate, across the street.'}}}},{{false,'Clara Muller'},true,44,2,{false,'Sold tickets for the end of the world. The end did not take place and the money was not returned.'},{
{{false,'A buyer'},{false,'I took two seats in the stalls. Here they are.'},{false,'The tickets were sold by a woman a head taller.'}},{{false,'The printer'},{false,'The order for the tickets is in her hand.'},{false,'A man placed the order and paid in small change.'}},
{{false,'Bank slips'},{false,'A deposit was made the day after the sale.'},{false,'Her account has held the same two dollars all year.'}},{{false,'An astronomer'},{false,'She asked me for a convenient date.'},{false,'All that evening she argued with me that there would be no end.'}}}},
{{false,'Semyon Dratva'},false,29,2,{false,'Stole a tram and took the passengers home, right to their doors.'},{{{false,'The driver'},{false,'I know him: he thanked me for the key.'},{false,'That one had a beard. This one was born shaven.'}},
{{false,'A passenger'},{false,'He took me right to the kitchen. I remember the face.'},{false,'It was another, he sang. This one cannot sing.'}},{{false,'The cap'},{false,'His cap was found on the stolen tram.'},{false,'The cap from the tram is three sizes too big for him.'}},
{{false,'The depot barmaid'},{false,'All evening he boasted that a tram is easier than a cart.'},{false,'He sat with me until closing time and cried about skates.'}}}},
{{false,'Vera Tikhaya'},true,61,1,{false,'Swapped the champion cat at a show for her own. The jury noticed in a week.'},{{{false,'The champion\'s owner'},{false,'My cat answers to Caesar. This one answers to soup.'},{false,'I think it is my cat after all. Fame has made him thin.'}},
{{false,'The show\'s guard'},{false,'She came in with one basket and left with another.'},{false,'I checked the basket. There was knitting in it.'}},{{false,'The vet'},{false,'The cat on show lacks the champion\'s scar.'},{false,'The scar is there. The cat has been washed, that is all.'}},
{{false,'A boy with a sweet'},{false,'Granny told the cat: "Bear it, you will be great."'},{false,'A man with glasses swapped the cats. He gave me a sweet.'}}}},
{{false,'Anton Rubets'},false,38,3,{false,'Set fire to his own shop for the insurance. The next one burned down too.'},{{{false,'The insurer'},{false,'He doubled the sum three days before the fire.'},{false,'The policy ran out last month, he forgot to renew it.'}},
{{false,'A fireman'},{false,'It caught in three corners at once. Fire cannot do that by itself.'},{false,'It began with the wiring. I would show you, but it burned.'}},
{{false,'The next shopkeeper'},{false,'The day before he carried his favourite chair out of the shop.'},{false,'He dragged my chest out of the fire and had no time for his own.'}},
{{false,'A train ticket'},{false,'The ticket was bought early, one way.'},{false,'By the ticket he was in another town all day.'}}}},{{false,'Jan Vetrov'},false,24,3,{false,'Robbed the circus till. The clowns gave chase but fell over, by habit.'},{
{{false,'The cashier'},{false,'The mask slipped. It is he, and the nose is the same.'},{false,'The robber was left-handed. This one crosses himself with the right.'}},
{{false,'The strongman'},{false,'I held him by the sleeve. The sleeve stayed with me, and it fits.'},{false,'The sleeve stayed with me. It is too small for him.'}},
{{false,'The landlady'},{false,'He paid half a year ahead, all in coins.'},{false,'All evening he washed my floor, I stood by.'}},{{false,'The fakir\'s parrot'},{false,'It keeps saying: "Quiet, Jan, quiet."'},{false,'It keeps saying: "Faster, Grisha."'}}}},
{{false,'Olga Zimina'},true,35,2,{false,'Treated townsfolk with sugar water under the name of elixir. The townsfolk felt splendid.'},{{{false,'The pharmacist'},{false,'She bought sugar from me by the sack.'},{false,'She bought herbs from me, dear and real.'}},
{{false,'A patient'},{false,'I drank twenty bottles. The illness is gone, and so are the teeth.'},{false,'She told me honestly: "This is syrup, go to a doctor."'}},
{{false,'The label'},{false,'The label says: "For everything. And for that too."'},{false,'The label says in small but honest print: "Syrup".'}},{{false,'Her assistant'},{false,'We bottled it singing. The recipe fitted on a fingernail.'},{false,'Her former partner brewed the elixir, and he left with the till.'}}}},
{{false,'Ilya Gromov'},false,47,1,{false,'For three years posed as the town clock, ringing the bell whenever he liked.'},{{{false,'The bell-ringer'},{false,'The rope is worn to his callus.'},{false,'His callus is from the violin, the bell has nothing to do with it.'}},
{{false,'A late bridegroom'},{false,'I saw him on the tower. He waved and struck five. It was three.'},{false,'There was a man with a ginger beard on the tower.'}},
{{false,'The tower book'},{false,'The signature is his, the time is any.'},{false,'By the book he lay in hospital on those days.'}},{{false,'The watchmaker'},{false,'He brought me the hands and asked me to "forget".'},{false,'The clock broke by itself. I reported it, the mayor has the paper.'}}}},
{{false,'Gertrude Wolf'},true,58,4,{false,'Poisoned three husbands in a row. All three had praised her mushroom soup.'},{{{false,'The pharmacist'},{false,'She bought arsenic for mice. She has no mice.'},{false,'The neighbour bought the arsenic. I mixed up the houses.'}},
{{false,'The cook'},{false,'She never ate the soup. She said she was keeping her figure.'},{false,'The whole house ate the soup. I had seconds too.'}},{{false,'The insurance papers'},{false,'Three policies, one hand, one week.'},{false,'The first husband\'s son took them out, for himself.'}},
{{false,'The doctor'},{false,'All three had the same thing. And the same plate.'},{false,'Old age, a cold and a staircase. I wrote the papers myself.'}}}},
{{false,'Roman Strigun'},false,33,4,{false,'Robbed a bank and shot the watchman. He took just enough for a new hat.'},{{{false,'The cashier'},{false,'He took his hat off when he came in. I saw the face clearly.'},{false,'The robber was lower than the counter. This one is taller than the door.'}},
{{false,'The hatter'},{false,'He paid in new notes, the numbers in a row.'},{false,'He ordered and paid for the hat a month before.'}},{{false,'The revolver'},{false,'Found under his floorboard, one round missing.'},{false,'Rusted through. Nobody has fired it since grandfather\'s day.'}},
{{false,'His sister'},{false,'He came back at night and told me to keep quiet. I cannot.'},{false,'That evening he was minding my three. Ask them.'}}}},}
E.CASES=a6
local eL={{false,'Three children at home and a granny with a temper. Nobody in the family has been in court before.'},{false,'The damage has been paid for, and a pie was added.'},{false,'The whole town signed a letter asking for mercy. One signature is a paw.'}}
local em={{false,'It is the third time. The other two files lie here, in a thicker folder.'},{false,'The victim was left without winter wood or faith in people.'},{false,'There was laughter at the questioning. The record confirms it was loud.'}}
local eF={{false,'An ordinary life, an ordinary debt at the shop, an ordinary cat.'}}local ei={{false,'Let off with a warning'},{false,'A fine'},{false,'Corrective labour'},{false,'Prison'},{false,'The highest measure'}}
local d9={{false,'Repeats it word for word and looks straight at you.'},{false,'Takes offence but does not stumble.'},{false,'Adds a detail, and the detail fits.'}}
local er={{false,'Mixes up the day, then the hour, then the courtroom.'},{false,'Blushes and asks for water. The third glass.'},{false,'Suddenly recalls having stood with his back turned.'}}
local eC={{false,'It is forged: the ink still smells.'},{false,'Genuine. The stamp, the date, the greasy spot, all in place.'}}local eP={['9:3']=1,['10:3']=1,['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
P.judge={name={false,'In court'},at={438,64}}bH.add('judge',P.judge.name,{false,'Decide whether the person is guilty and choose a fitting sentence.'},{false,'You have fewer moves than you would like. Hearing a witness takes a move, and so does pressing them. Some of the four are lying: pressed, they stumble. The fifth paper tells the circumstances.'},
{false,'The law suggests the usual sentence. Mitigating circumstances make it one step lighter, aggravating ones one step harsher. A mistake about guilt is the worst.'})
function P.judge.new(...)return(c.F[7010]or c.cold(7010,function()return a6,E,as,r end))(...)end
function P.judge.right(p)return K(1+a6[p.n][4]+p.cir,1,a6[p.n][4]==4 and 5 or 4)end
function P.judge.top()local ay=a.Code.law(a.World.C(a.hero));return ay.death and b(false,'The death penalty')or ay.life and b(false,'Prison for life')or b(false,'The longest term: ')..a.Code.span(ay.top*365)end
function P.judge.ask(p,e)if p.s[e]>=(e==5 and 1 or 2)then return end
if p.left<=0 then a.err=b(false,'Time is up: you must decide.');return end
p.s[e]=p.s[e]+1;p.left=p.left-1
end
function P.judge.rule(...)return(c.F[7011]or c.cold(7011,function()return P,b,aZ end))(...)end
local function dp(l,C,a5)a.box(8,C,104,118);a.Face.who(10,C+2,1,{name=D(l[1]),fem=l[2],age=l[3]},a5)a.bold(122,C+2,D(l[1]),300,21)end
function P.judge.draw(...)return(c.F[7012]or c.cold(7012,function()return d9,a6,ei,P,em,b,er,eC,eF,eL,D,eP,a,dp,bb end))(...)end
local bq={{1,{false,'The witness saw it all from the window. The window, true, looks onto another street.'}},
{1,{false,'The witness knew the voice. She hears with the left ear and stood on the right.'}},{1,{false,'The watchman swears he was awake. The record was made from his words, after his sleep.'}},
{1,{false,'A neighbour saw the accused at night by the moon. No moon was due that night.'}},{1,{false,'The cabman remembered the face. He remembers everyone who owes him money.'}},
{2,{false,'A glove with the accused\'s initials was found on the spot.'}},{2,{false,'The day before the accused bought a rope, a sack and a lantern.'}},
{2,{false,'After the event the accused did not leave home for three days.'}},{2,{false,'In the pocket there was a plan of the building, drawn by hand.'}},
{2,{false,'At the questioning the accused twice named a different hour.'}},{3,{false,'The accused admits taking bread and a blanket. The law is one for all.'}},
{3,{false,'Yes, the accused went back for the dog and so was caught. It changes nothing.'}},{3,{false,'The family is crying in the third row. Please pay no attention.'}},
{3,{false,'The accused asks for forgiveness. The prosecution is not authorised to forgive.'}},{3,{false,'The accused is eighteen years and two days old. An adult, then.'}},
{4,{false,'At school the accused had a bad mark for conduct.'}},{4,{false,'The accused\'s uncle played cards and, they say, won.'}},{4,{false,'The accused does not like the opera. Draw your conclusions.'}},
{4,{false,'Look at that moustache. Honest people do not wear such a thing.'}},{4,{false,'There is too much crime in this town, and somebody must answer for it.'}},
}E.CLAIM=bq
local eJ={{false,'Question the witness'},{false,'Explain it simply'},{false,'Speak to the heart'},{false,'Object: not relevant'}}local ez={{false,'The witness gets lost in streets, windows and his own name.'},{false,'The explanation is so simple that the prosecutor wrote it down.'},{false,'The third juror took out a handkerchief, the seventh asked to borrow it.'},{false,'The judge agreed. The prosecutor missed his chair.'}}
local ex={{false,'The witness proved firmer than you. The room noticed.'},{false,'The longer you explained, the guiltier it sounded.'},{false,'The jurors looked at the clock. All at once.'},{false,'Overruled. The judge asked you not to make a noise.'}}
local eq={{false,'The jurors are pedantic today: they like it when someone is caught out.'},{false,'The jurors are craftsmen today: they like a clear explanation.'},{false,'The jurors are soft today: half of them came with grandchildren.'},{false,'The jurors are in a hurry today: they like it when the needless is cut away.'}}
P.plead={name={false,'For the defence'},at={438,64}}bH.add('plead',P.plead.name,{false,'Win over at least seven of the twelve jurors.'},{false,'The prosecutor makes five points. Choose an answer to each: question a weak witness, explain a suspicious thing, answer cruelty with a word about the person, object to what is beside the point. A right answer brings two jurors, a wrong one loses one. Once you may confer: two wrong answers drop out.'},
{false,'The jurors have a taste, written above: the favourite answer, if right, brings three. Ten votes or more is a brilliant win.'})
function P.plead.new(p,a_)p.c,p.j,p.i,p.like,p.n={},4-a_,1,r(4),r(#a6)local bo,cM={},{}while#p.c<5 do local e=r(#bq);local A=bq[e][1];if not bo[e]and(cM[A]or 0)<2 then bo[e]=1;cM[A]=(cM[A]or 0)+1;p.c[#p.c+1]=e end end
end
function P.plead.reply(...)return(c.F[7013]or c.cold(7013,function()return bq,b,ex,as,ez,D,K,r,aZ end))(...)end
function P.plead.confer(p)if p.ask then return end
local A,ai=bq[p.c[p.i]][1],{}for e=1,4 do if e~=A then ai[#ai+1]=e end end
table.remove(ai,r(3));p.ask=1;p.two={ai[1],ai[2]}end
function P.plead.draw(...)return(c.F[7014]or c.cold(7014,function()return a6,bq,P,b,eq,a9,eJ,D,a,dp,bb,G end))(...)end
E.ROLE[18],E.ROLE[114],E.ROLE[115],E.ROLE[19]='plead','plead','judge','judge'E.CALL.judge={false,'Today\'s case: four witnesses, and somebody will lie. The courtroom is full, and so is the buffet.'}
E.CALL.plead={false,'The jurors have sat down and your client holds you by the sleeve. The prosecutor sharpens his pencil.'}E.THANKS.judge={false,'Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
E.THANKS.plead={false,'Your former client opened a shop and named a pie after you. A cabbage pie.'}aH.GAME.judge,aH.GAME.plead={false,'a trial'},{false,'a defence'}
aH.JOB[#aH.JOB+1]={'jury',{false,'Juror for a day'},{false,'Eleven people already agree. You are the twelfth, and they want their lunch.'},'judge',180,8,0.7,14}
aH.NAMES.own_case={false,'Your own case'}function aH.ENDS.own_case(p,dZ)local M=a1.legalCase;if not M then return''end
M.speech=({-6,6,16,26})[dZ+1]return dZ==0 and b(false,'The judge wrote "persists" and underlined it.')or b(false,'The speech was added to the file. It will help on the day of the hearing.')
end
function a1.defend()local M=a1.legalCase
if not M or M.speech then return false end
if a.person.energy<20 then a.err=b(false,'You need 20 energy.');return false end
if not a.Week.spend(120)then return false end
return c.tx(function()a.person.energy=a.person.energy-10;return E.gig('plead',{id='own_case',lv=M.prisonDays>1500 and 3 or M.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()E.lastCase=nil end})
end
do
local a=c.V
local R,G,s,y,K,eX=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,E,a9,bH,as,u=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local P,aZ,bb,r=E.G,E.finish,E.act,u.dice
local n,ag,aH,au,a1=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local Y,g={},{}a.Army,a.Maim=Y,g
local am={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}g.KIND=am
for e,H in pairs(am)do a.Story.TRAITS[e]={H[1],H[2]}end
function g.has(h,e)local A=h and h.traits;return A and A[e]or nil end
function g.any(h)for e in pairs(am)do if g.has(h,e)then return true end end return false end
function g.give(...)return(c.F[7015]or c.cold(7015,function()return Y,am,b,g,au,u,D,a,n,K,s,y end))(...)end
local d7={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function g.unfit(h,aU,bw,cO)local b2,cN,dC,dt=g.has(h,'arm'),g.has(h,'leg'),g.has(h,'eye'),g.has(h,'blind')if dt and not(d7[aU]or bw==25 or bw==13 or bw==16 or bw==15)then return b(false,'it needs eyesight')end
if dC and(bw==19 or aU==60)then return b(false,'nobody with one eye is put at the wheel')end
if b2 and(aU==14 or aU==15 or aU==72 or aU==50)then return b(false,'it needs both hands')end
if b2==1 and((cO or 1)>=2 or bw==19 or aU==60)then return b(false,'it cannot be done without an artificial arm')end
if cN==1 and(cO or 1)>=2 then return b(false,'nobody can stand all day without an artificial leg')end
if(b2 or cN)and(cO or 1)>=3 then return b(false,'too heavy')end
if(b2 or cN or dC or dt)and aU and aU>=116 and aU<=118 then return b(false,'not taken into the ranks')end
end
function g.noWheel(h)return g.has(h,'blind')and b(false,'You cannot see the road. There are tickets, lifts and friends.')or g.has(h,'arm')==1 and b(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function g.step(h)return(g.has(h,'leg')==2 and 1.3 or g.has(h,'leg')and 2 or 1)*(g.has(h,'blind')and 1.4 or 1)end
function g.price()return s(12,y((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or 1])or 20)*1.6))end
function g.aid(...)return(c.F[7016]or c.cold(7016,function()return c,am,b,g,a,G end))(...)end
function g.sight(...)return(c.F[7017]or c.cold(7017,function()return c,b,g,au,a,r,G end))(...)end
function g.rows(h,C)for J,e in ipairs({'arm','leg'})do if g.has(h,e)==1 then
a.btn(8,C,464,52,(e=='arm'and b(false,'An artificial arm · ')or b(false,'An artificial leg · '))..(h.vet and b(false,'free for a veteran')or a.dollars(g.price())),function()g.aid(e)end);C=C+58
end end
if g.has(h,'blind')and h.cat and a.year>=1950 then a.btn(8,C,464,52,b(false,'Eye surgery · ')..a.dollars(g.price()*2),g.sight);C=C+58 end
return C
end
u.later('maimed:big:must pension_first',117,function()return u end)
local function ax(h)if not h.alive then return end
if h.pension then h.cash=h.cash+h.pension;if not h.pen1 then h.pen1=1;u.push('pension_first')end end
if a.noEvents then return end
if ag.age(h)>=60 and not h.traits.blind and a.Body.lot(0.045)then
h.cat=1;g.give(h,'blind',b(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
Y.week(h)end
local ee,eb,eV,eW,bF,a8=64,44,16,96,7,8
P.soldier={name={false,'The battlefield'},at={440,480}}bH.add('soldier',P.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function bO(w,C)return w+(C-1)*bF end
local function dS(p,w,C)for e,ab in ipairs(p.ne)do if ab[1]==w and C==1 and ab[2]==1 then return e end end end
local function dQ(p,w,C)for e,F in ipairs(p.fr)do if F[1]==w and F[2]==C then return e end end end
function P.soldier.aim(...)return(c.F[7018]or c.cold(7018,function()return bF,a8,K,r,bO,s,G end))(...)end
function P.soldier.new(p,a_)
p.lv,p.m,p.ne,p.fr,p.gr,p.t,p.hit,p.sv,p.low=a_,{},{},{},2,17-a_,0,0,nil
for C=1,a8 do for w=1,bF do p.m[bO(w,C)]=C>1 and C<a8 and(r(100)<=24 and 1 or r(100)<=13 and 2 or 0)or 0 end end
p.x,p.y=4,a8
local a3={1,2,3,4,5,6,7}for J=1,a_+1 do local e=r(#a3);p.ne[#p.ne+1]={table.remove(a3,e),1,0}end
for e=1,3 do p.fr[e]={({2,3,6})[e],a8,1}end
P.soldier.aim(p)end
local function gq(p,aP)p.hit=p.hit+1
p.msg=aP
if p.hit>=3 then aZ(0,b(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local ep={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function d0(...)return(c.F[7019]or c.cold(7019,function()return P,ep,b,bF,a8,as,D,K,r,aZ,bO,dQ,G,dS,gq end))(...)end
function P.soldier.tap(...)return(c.F[7020]or c.cold(7020,function()return b,as,a,eX,r,bO,dQ,s,dS,d0 end))(...)end
local function fu(w,C,cz,e9)if e9 then a.ink(w-13,C+8,26,4);a.box(w-18,C+4,9,8);a.line(w-4,C-8,w+4,C-8);a.line(w,C-12,w,C-4);return end
local h={w-12,C-2,w-10,C-10,w-4,C-15,w+4,C-15,w+10,C-10,w+12,C-2,w-12,C-2}a.cut(w-12,C-15,24,32)if cz then a.ink(w-10,C-10,21,8);a.ink(w-5,C-14,11,4);a.ink(w-9,C+7,19,9)else a.box(w-9,C+7,19,9)end
a.g:polyline(h);a.box(w-6,C-2,13,9)end
function P.soldier.draw(...)return(c.F[7021]or c.cold(7021,function()return eb,ee,P,b,bF,a8,a,eV,eW,bb,aZ,R,fu,bO,y,d0 end))(...)end
local ck={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}P.command={name={false,'The staff map'},at={440,64}}bH.add('command',P.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function P.command.plan(p)local aB,cf
for e,k in ipairs(p.s)do k.hit=nil;local i=k.e-k.u-(k.p>0 and-1 or 0)-ck[k.t][2]*0.5+r(3);if k.e>=2 and(not cf or i>cf)then aB,cf=e,i end end
if aB and(cf>=1 or r(3)>1)then p.s[aB].hit=1 end
if p.lv==3 and r(2)==1 then local e=r(5);if p.s[e].e>=3 then p.s[e].hit=1 end end
end
function P.command.new(p,a_)p.lv,p.s,p.r,p.o,p.d,p.gun,p.lost,p.sel,p.log=a_,{},4,3,1,3,0,3,{}for e=1,5 do p.s[e]={u=2,e=2+(r(3)==1 and 1 or 0)-(r(4)==1 and 1 or 0),p=0,t=r(5)}end
for J=1,a_ do local k=p.s[r(5)];k.e=k.e+1 end
p.er=1+a_
P.command.plan(p)
end
local eB={add=function(p,k)if p.r<1 then return b(false,'The reserve is empty.')end;if k.u>=6 then return b(false,'No room for more here.')end;p.r=p.r-1;k.u=k.u+1 end,back=function(p,k)if k.u<1 then return b(false,'Nobody is here.')end;p.r=p.r+1;k.u=k.u-1;k.atk=nil end,
see=function(p,k)if k.see then return b(false,'This has been scouted.')end;k.see=1 end,gun=function(p,k)if p.gun<1 then return b(false,'The shells have run out.')end;p.gun=p.gun-1;k.e=s(0,k.e-1);k.fire=1;k.see=1 end,dig=function(p,k)if k.dig then return b(false,'Trenches are dug here.')end;if k.u<1 then return b(false,'Nobody is here.')end;k.dig=1;k.atk=nil end,
atk=function(p,k)if k.atk then return b(false,'The order is given.')end;if k.u<1 then return b(false,'Nobody is here.')end;k.atk=1 end,}function P.command.order(p,f)if p.o<1 then a.err=b(false,'No more orders today: let the night come.');return end
local bu=eB[f](p,p.s[p.sel]);if bu then a.err=bu;return end
p.o=p.o-1
end
function P.command.night(...)return(c.F[7022]or c.cold(7022,function()return P,b,ck,as,r,aZ,s,G,y end))(...)end
local eN,ev,eu,eM=91,12,250,26
local function fx(...)return(c.F[7023]or c.cold(7023,function()return a9 end))(...)end
local function fy(A,w,C)local Z=pcall(fx,A,w,C);if not Z and A==5 then for e=0,1 do local m=w-24+e*28;a9.shape({m,C+10,m,C-4,m+10,C-12,m+20,C-4,m+20,C+10},3);a9.solid(m+7,C+2,6,8)end end end
local function fn(w,C,k,cz)a.cut(w-20,C-13,40,26);a.box(w-20,C-13,40,26);a.box(w-19,C-12,38,24)if cz then a.ink(w-17,C-10,10,20)else a.line(w-18,C-11,w-8,C+11);a.line(w-8,C-11,w-18,C+11);a.line(w-7,C-11,w-7,C+11)end
a.bold(w-6,C-11,k,24,18,true)
end
function P.command.draw(...)return(c.F[7024]or c.cold(7024,function()return P,b,ck,eu,ev,a9,eM,eN,D,a,bb,K,R,fn,fy end))(...)end
local bG={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function Y.war()local d=n.S(a.hero);for J,aa in ipairs(a.Events.list)do if aa.k=='war'and(aa.co==nil or aa.co==n.C(a.hero)or aa.cid==d)then return aa end end end
function Y.inArmy()local S=a.Jobs.current;return S and S.roleId>=116 and S.roleId<=120 and S.roleId or nil end
function Y.locked()return Y.f~=nil end
local eD={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function Y.start(...)return(c.F[7025]or c.cold(7025,function()return Y,b,g,a,n,r end))(...)end
local function fG(...)return(c.F[7026]or c.cold(7026,function()return Y,a,s end))(...)end
function Y.fighting()local p=E.cur;return p and not p.stars and p.gig and p.gig.id=='front'end
function Y.battle(...)return(c.F[7027]or c.cold(7027,function()return Y,c,E,ag,a,K,fG end))(...)end
local function e7(h,aP)h.alive=false;h.health=0;h.deathCause='violence';h.deathNote=aP;Y.f=nil;a1.checkDeathBio()end
local df={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}aH.NAMES.front={false,'At the front'}function aH.ENDS.front(...)return(c.F[7028]or c.cold(7028,function()return Y,ag,b,g,bG,D,a,K,r,e7,s end))(...)end
function Y.home(...)return(c.F[7029]or c.cold(7029,function()return Y,c,ag,am,b,g,df,au,bG,u,D,a,n,s end))(...)end
function Y.promote(W)local S=a.Jobs.current;local l=a.Jobs.role(W);if not S or not l then return end
local bX=a.Jobs.role(S.roleId);local e=l[6]/bX[6]S.roleId,S.posTitle,S.tier,S.load=W,b(l[4],l[5]),l[3],l[8];S.basePay=y((S.basePay or S.weeklyPay)*e);S.weeklyPay=y(S.weeklyPay*e)
a.person.job,a.person.jobTitle=W,S.posTitle..' · '..(S.employer or'')end
function Y.desert(...)return(c.F[7030]or c.cold(7030,function()return Y,c,a1,b,as,au,a,n end))(...)end
local function fd(...)return(c.F[7031]or c.cold(7031,function()return Y,ag,b,df,eD,a9,bG,D,a,n,G end))(...)end
u.later('army_call:big',118,function()return Y,b,u,a,n end)
function Y.week(h)local aa=Y.war()if aa and Y.inArmy()and not Y.f and not aa.served and not u.q[1]and n.S(a.hero)then aa.served=1;u.push('army_call',{})end
end
E.ROLE[116],E.ROLE[117],E.ROLE[118],E.ROLE[119],E.ROLE[120]='seek','seek','truth','truth','truth'
E.CALL.soldier,E.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}E.THANKS.soldier,E.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
aH.GAME.soldier,aH.GAME.command={false,'a battle'},{false,'command'}c.reg('army',{reset=function()Y.f=nil end,week_end=ax,extra=function()return{f=Y.f}end,setExtra=function(w)Y.f=w.f end,screens={front=fd},})
end
do
local a=c.V
local b,u,bC=a.L,a.Scene,a.Days
local r,aV,cI=u.dice,bC.try,u.fx
local function D(I)return b(I[1],I[2])end
local function fB(bl,b6,fs,bu,e_)return function(h,m)if r(100)<=bl then return D(fs)..' '..cI(h,b6,m)end;return D(e_)..' '..cI(h,bu,m)end end
u.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,u,a,r,cI,fB,aV end)for J,e in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bC.STREET[#bC.STREET+1]=e end
local bs=bC.TRADE
bs[16],bs[23],bs[24],bs[25],bs[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bs[14]={'d_case','q_defend'}function bC.fits(e)local H,x=u.mark(e),a.heat(a.hero)return not(H.cold and x>-1 or H.hot and x<22 or H.when and a.year<H.when or e=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local co=a.Runs.EV
local function a2(ad,j)if co[ad]then co[ad][#co[ad]+1]=j end end
for J,ad in ipairs({'lorry','bus','call'})do
a2(ad,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
a2(ad,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
a2(ad,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
a2(ad,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local V=a.Way.EV
local function bp(ad,j)V[ad][#V[ad]+1]=j end
bp('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
bp('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
bp('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
bp('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
bp('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
bp('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
bp('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
c.reg('chance',{})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,u=a.L,a.Scene
local n,ag,r=a.World,a.Hero,u.dice
local function t()return a.elapsed or 0 end
local N={last={}}a.Care=N
local dh={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function D(I)return b(I[1],I[2])end
local function c2(h,e)return y(e==1 and h.health or e==2 and h.energy or e==3 and h.satiety or h.stress or 0)end
local function bu(h,e)local I=c2(h,e);if e==4 then return I>=70 end;return I<=({35,18,25})[e]end
local function bb(...)return(c.F[7032]or c.cold(7032,function()return c,ag,b,a,K end))(...)end
local function fr(bh,k,gc)return{bh,function()a.open(k,gc or 1)end}end
local function f0(bh)return{bh,function()c.tx(function()a.Week.restDay()end)end}end
local function dV(...)return(c.F[7033]or c.cold(7033,function()return c,N,b,a,n,bb,K,fr,s,t,f0 end))(...)end
local function aP(...)return(c.F[7034]or c.cold(7034,function()return b,a end))(...)end
local function aq(...)return(c.F[7035]or c.cold(7035,function()return b,dh,D,a,K,R,dV,c2,aP end))(...)end
local function fJ()a.screen='care';a.filter=4;aq()end
local function al(e)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',e)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function fl(e)return function(h)if r(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if e==4 then h.mood=K((h.mood or 60)-8,0,100);h.stress=G(100,h.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if e==1 then h.health=s(8,h.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
h.health=s(8,h.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
u.later('care_4 care_3 care_2 care_1',120,function()return u,al,fl end)local function cA(h,af)if not h.alive or a.noEvents or a.Army and a.Army.f or not n.S(a.hero)or a.EduLaw.prisonDays>0 or u.q[1]or a.Way and a.Way.cur then return end
local A=n.city(a.hero);if not A or A.ghost then return end
for J,e in ipairs({1,4,3,2})do
if bu(h,e)and t()-(N.last[e]or-99)>=12 and t()-(N.any or-99)>=4 then
N.last[e],N.any=t(),t();u.push('care_'..e,{})if af and not af.stopReason then af.stopReason=D(dh[e])..': '..c2(h,e)..'.'end
return
end
end
end
N.remedies=dV
c.reg('care',{reset=function()N.last,N.any,N.guest,N.cup,N.walk={},nil,nil,nil,nil end,day_step=cA,extra=function()return{l=N.last,a=N.any,g=N.guest}end,setExtra=function(w)N.last,N.any,N.guest=w.l or{},w.a,w.g end,screens={care=aq,nerves=fJ}})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,aE,u,ak,Q,aR,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local function r(i)return u.dice(i)end
local U={}a.Purse=U
local q
local function aL()return{g={},t=0}end
q=aL()U.short=a.money
local cp={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}U.STAFF=cp
local function a4(X)for J,bQ in ipairs(aR.LINES)do if bQ[1]==X then return bQ end end end
function U.staff(d,X,e)local j,aX=cp[X][e],aR.cost(d,a4(X))local ah=aX*j[2]if not j[3]then return nil,nil,y(ah)end
local ca=s(1,y(ak.flow(d).wage*j[3]))return ah>0 and s(1,y(ah/ca))or 0,ca,y(ah)end
function U.doctors(d)
local A=n.Cities()[d]if(A.d and A.d.doctors or 0)<=0 then return 0 end
return(U.staff(d,'care',1))end
U.sum=0
local function cV(...)return(c.F[7036]or c.cold(7036,function()return b,U,a,K,R,s,G end))(...)end
function U.noise(gk,i)return K(6+y(120*(i/s(1,gk))^0.7),7,100)end
function U.steal(...)return(c.F[7037]or c.cold(7037,function()return c,b,aR,U,ak,a,R,s,G end))(...)end
function U.term(d,gg)return a.Code.term(d,gg)end
function U.owed()return q.back and q.back[2]or 0 end
function U.clear()q.back=nil end
function U.owe(d,i)if i>0 then q.back={d,i}end end
function U.seize()local L,h=q.back,a.person
if not L then return 0 end
q.back=nil
local i=G(s(0,h.cash),L[2])if i<1 then return 0 end
h.cash=h.cash-i
if n.Cities()[L[1]]then local J,gi=ak.ensureCityGov(L[1]);ak.treasury[L[1]]=gi+i end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(i)..'.')return i
end
local cq={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}U.WAY=cq
function U.fare(e,d)if e==1 then return(ak.flow(d).wage)*6 elseif e==2 then return s(50,R(a.person.cash/6))end
return 0
end
function U.chance(e)return K(y((a.Odds.sneak(cq[e][2]))-aR.susp*(e==3 and 0.75 or e==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7038]or c.cold(7038,function()return n end))(...)end
local function fE(c0)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(c0);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aE.onArrive(c0);if a.Store.swapActiveTown then a.Store.swapActiveTown(c0)end
end
function U.flee(...)return(c.F[7039]or c.cold(7039,function()return c,b,_,aR,U,ak,q,a,n,r,R,G,fE,t end))(...)end
u.later('p_hunt',121,function()return b,_,U,q,u,a,r,R,s,G,t end)local en={0.8,1,1.3,1.7,2,2.5}local function gm(d,i)return 7*math.log(1+i/(2*ak.flow(d).wage))/(en[n.Cities()[d].class or 1]or 1)end
local bG={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function U.given(d)return q.g[d]or 0 end
function U.rank(d,i)local W
for J,l in ipairs(bG)do if(i or U.given(d))>=l[1]*ak.flow(d).wage then W=l end end
return W
end
function U.note(...)return(c.F[7040]or c.cold(7040,function()return b,U,ak,q,D,a,n,s,G,y,gm end))(...)end
local c9={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}U.GIFT=c9
function U.weeks(d,X,i)local bQ=a4(X);if not bQ then return 0 end
local p=s(1,ak.base(d)*0.92*bQ[3]*0.1)return G(104,R(i/p))end
function U.give(...)return(c.F[7041]or c.cold(7041,function()return c,aj,b,aR,U,ak,D,Q,a,n,R,s,G,y end))(...)end
function U.go(fD,m)U.mode,U.arg,U.sum,U.way,U.to,U.from=fD,m,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function dP()local L=U.back or{'politics'};a.screen=L[1];a.filter=L[2]end
local function aV(bN)return function()local Z,ad=bN();if not Z then a.err=ad or b(false,'Not now.')end end end
local function aF(C,m,L,p)a.text(16,C,m,292,18);if L then a.bold(312,C,L,152,19,true)end;if p then a.text(16,C+24,p,448,16)end end
local function cb(i)local k=string.format('%.1f',i):gsub('%.0$','');return b(false,k)..'%'end
local bd={}function bd.flow(...)return(c.F[7042]or c.cold(7042,function()return b,aR,U,ak,D,Q,a,n,s,cb,aF end))(...)end
function bd.line(...)return(c.F[7043]or c.cold(7043,function()return b,aR,U,ak,cp,D,a,n,a4 end))(...)end
function bd.steal(...)return(c.F[7044]or c.cold(7044,function()return b,aR,U,ak,a,s,cV,aV end))(...)end
function bd.gift(...)return(c.F[7045]or c.cold(7045,function()return c9,b,U,D,a,a4,s,cV,aV end))(...)end
function bd.great(...)return(c.F[7046]or c.cold(7046,function()return b,U,a,dP,s,cV end))(...)end
function bd.flee(...)return(c.F[7047]or c.cold(7047,function()return b,aR,U,D,a,n,cq,K,aV end))(...)end
local function aq(...)return(c.F[7048]or c.cold(7048,function()return U,ak,Q,a,n,bd,dP end))(...)end
local function ax(h)if q.back and not q.hunt and not _.legalCase and not a.jailed()then q.back=nil end
local x=q.hunt
if x and not a.noEvents and not a.jailed()and t()>=x[3]and n.S(a.hero)and n.Cities()[n.S(a.hero)].country~=x[1]then
if u.push('p_hunt',{c=n.S(a.hero),m=a.dollars(x[2]),s=x[2]})then x[3]=t()+45 end
end
end
c.reg('purse',{reset=function()q=aL();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=ax,extra=function()return q end,setExtra=function(w)q=aL();for e,I in pairs(w)do q[e]=I end;local ab={};for e,I in pairs(q.g or{})do ab[tonumber(e)or e]=I end;q.g=ab end,
screens={purse=aq},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,T,u,as,ak=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local N={};a.Code=N
local ac,bZ=365,99999
N.YEAR,N.EVER=ac,bZ
function N.law(...)return(c.F[7049]or c.cold(7049,function()return a end))(...)end
local function go(i,m,L,p)local ad,e=i%10,i%100;return i..' '..(ad==1 and e~=11 and m or ad>=2 and ad<=4 and(e<12 or e>14)and L or p)end
function N.span(H)if H>=90000 then return b(false,'for life')end
if H<60 then return H..b(false,' days')end
local C=R(H/ac);local ad=R((H-C*ac)/30.5)local k=C>0 and(a.ru and go(C,'год','года','лет')or C..(C==1 and' year'or' years'))or''if ad>0 and C<10 then k=k..(k~=''and' 'or'')..(a.ru and ad..' мес.'or ad..(ad==1 and' month'or' months'))end
return k
end
local am={{{false,'Murder'},15*ac,1},{{false,'Violent felony'},15*ac,1},{{false,'Armed raid'},6*ac},{{false,'Assault & raid'},2*ac},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*ac},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*ac},
{{false,'Desertion'},2*ac,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},ac},
}local function aA(k)for J,e in ipairs(am)do if D(e[1])==k then return e end end end
function N.theft(d,i)local A=n.Cities()[d]local ca=s(500,(a.Civic.meanWeeklyWage(A)or 40)*52)return y(1.2*ac*(s(0,i)/ca)^0.5)end
function N.term(d,i)return K(N.theft(d,i),45,30*ac)end
function N.grand(d,i)return i>=ak.base(d)*2 end
function N.threat(...)return(c.F[7050]or c.cold(7050,function()return N,b,a,n,ac,R,G,y end))(...)end
function _.openCase(...)return(c.F[7051]or c.cold(7051,function()return _,T,a,n,R,aA,s,G,t,y end))(...)end
function N.capital(M,av)av=av or N.law(M.country)return av.death and((M.kills or 0)>=2 or av.harsh>=2 and(M.kills or 0)>=1 or M.war==1 or av.harsh==3 and M.grand==1)or false
end
function N.range(M)local av=N.law(M.country)local H=M.prisonDays*av.k*N.soft(M)local m,L=y(H*0.75),y(H*1.25)local fO=L>av.top*ac or(M.kills or 0)>=1
return G(m,av.top*ac),G(L,av.top*ac),N.capital(M,av)and'death'or fO and av.life and(L>av.top*ac or(M.kills or 0)>=2 or av.harsh>=2)and'life'or nil
end
function N.soft(M)local e=1
if M.hasLawyer then e=e*(M.star and 0.6 or 0.78)end
if M.speech then e=e*(M.speech>=26 and 0.6 or M.speech>=16 and 0.75 or M.speech>0 and 0.88 or 1.1)end
if M.plea=='guilty'then e=e*0.7 elseif M.plea=='back'then e=e*0.55 end
return e
end
function N.fee(M,bV)return y((35+G(M.prisonDays,25*ac)*0.25)/5)*5*(bV and 4 or 1)end
local cQ=_.mercy
function _.mercy(M)local i,aP=cQ(M)local ab=M.prisonDays>10*ac and 0.45 or M.prisonDays>2*ac and 0.65 or M.prisonDays>200 and 0.85 or 1
if M.plea then ab=0 end
return y((i+(M.star and 10 or 0))*ab),aP
end
local function az(af,k)a.log(b(false,'Court'),k);if af then af.stopReason=k end;a.err=k end
local function dK(...)return(c.F[7052]or c.cold(7052,function()return N,_,T,u,a,r,aA,t end))(...)end
N.jail=dK
local function fz(M,av)local i=M.kills or 0;return i>=2 and 50 or i==1 and(av.harsh==3 and 35 or av.harsh==2 and 14)or 0 end
function N.verdict(...)return(c.F[7053]or c.cold(7053,function()return N,bZ,b,_,as,T,a,ac,r,dK,fz,s,G,t,y,az end))(...)end
function _.hearing(h,af)local M=_.legalCase
if not M or _.prisonDays>0 then return end
if n.C(a.hero)~=M.country then
if not M.absent and t()>=M.dueDay+30 then
M.absent=t();M.prisonDays=y(M.prisonDays*1.15)+7;M.fine=R(M.fine*1.5)if af then af.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif M.absent and not M.kills and t()>(tonumber(M.absent)or M.dueDay)+N.limit(M)then
_.legalCase=nil
az(af,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if t()<M.dueDay then return end
if M.prisonDays>60 and not M.asked and not a.noEvents then
M.asked=1
if u.push('law_day',{c=M.cid,m=M.charge})then return end
end
N.verdict(h,af)end
function N.limit(M)return K(M.prisonDays,3*ac,15*ac)end
u.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,as,u,a,G end)local function bx(i,k)T.kind,T.kill=nil,nil
T.total=T.served+i;_.prisonDays=s(1,i)a.log(b(false,'Court'),k);a.err=k
end
function N.appeal(...)return(c.F[7054]or c.cold(7054,function()return c,N,b,_,as,T,a,ac,bx,r,s,t,y end))(...)end
function N.appealFee(bV)return y((60+G(T.total,25*ac)*0.15)/5)*5*(bV and 4 or 1)end
function N.appealOdds(bV)return K(14+_.countryLaw(T.co).courtIndep*3+(bV and 22 or 0)+as.s(4)*2,5,80)end
function N.begOdds()local h,C=a.person,T.served/ac
return K(y(6+C*3+as.fame(n.S(a.hero))/8+(T.guard-50)/5+(h.vet and 8 or 0)-(T.kills or 0)*8+((h.mood or 50)>60 and 2 or 0)),2,70)
end
function N.beg(...)return(c.F[7055]or c.cold(7055,function()return c,N,b,_,as,T,a,ac,bx,R,s,t end))(...)end
function N.board()if T.kind=='death'then return bZ end
if T.kind=='life'then return N.law(T.co).board*ac end
return y(T.total*(T.total>8*ac and 0.66 or 0.5))end
function N.day(...)return(c.F[7056]or c.cold(7056,function()return bZ,b,_,T,u,a,ac,bx,r,s,t,y,az end))(...)end
function N.left()if T.kill then return b(false,'execution in days: ')..s(0,T.kill-t())end
if T.kind=='life'then return b(false,'for life · served ')..N.span(T.served)end
return b(false,'left ')..N.span(_.prisonDays)..b(false,' of ')..N.span(s(T.total,_.prisonDays+T.served))
end
local function ds()a.screen=a.jailed()and'prison'or'law'end
local function fT(...)return(c.F[7057]or c.cold(7057,function()return N,b,T,a,ds,t end))(...)end
local function e6(...)return(c.F[7058]or c.cold(7058,function()return N,b,D,a,n,ac,ds,s,G,y end))(...)end
function N.card(...)return(c.F[7059]or c.cold(7059,function()return c,N,b,_,as,a,t end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(w)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=w.k,w.n,w.c,w.o,w.d,w.x,w.a,w.b,w.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=fT,law_code=e6},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ap=a.L,a.roll
local n,aj,ag,u,br,bD,aI,aK,au=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local function aO(d)return n.title(n.Cities()[d])end
local function bB(h,a5,f9)h.mood=K((h.mood or 60)+a5,0,100);h.stress=K((h.stress or 0)+f9,0,100)end
local function bz(d,i)if a.Politics then a.Politics.addFame(d,i)end end
local an
local function cw()return{hits={},plan=nil,met={}}end
an=cw()local v={}a.Doom=v
function v.hits()return an.hits end
local function bj(dH,Z,W)local bk,l={[dH]=0},{dH};local e=1
while l[e]do local o=l[e];e=e+1
if Z(o)then return o end
if bk[o]<(W or 1)then for H=1,6 do local S=n.near(o,H);if S and not bk[S]then bk[S]=bk[o]+1;l[#l+1]=S end end end
end
end
local am={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(x)return bj(x,function(o)return n.W(o)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(x)return bj(x,function(o)return n.T(o)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(x)return bj(x,function(o)return n.T(o)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(J,A)return A.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(x)return bj(x,function(o)return n.W(o)and n.W(o)~=0 or n.T(o)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(x)return ap(x,771,4)==1 end},
}local ew={'tsunami','quake','volcano','storm','blaze','dam','stone'}v.KIND=am
local function dY(h,i)if h.energy<i+4 then a.err=b(false,'No strength left.');return false end;h.energy=h.energy-i;return true end
local eA={{{false,'Pull people out of the rubble (30 energy)'},function(h,aa)
if not dY(h,30)then return false end
local i=1+r(4);bz(aa.cid,14);bB(h,12,8);ag.gainCraft(h,12,3)if au then au.add(b(false,'Disaster in ')..aO(aa.cid)..b(false,'. People you pulled from the rubble: ')..i..'.')end
a.err=b(false,'People you pulled out: ')..i..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(h)an.keep=t();bB(h,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(h)h.satiety=s(10,(h.satiety or 50)-15);bB(h,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for e,H in pairs(am)do bD.KINDS[e]={weeks=4,care=-1,econ=-4,t=H[1],x=H[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=eA}end
function v.strike(aA,d)local H,A,h=am[aA],n.Cities()[d],a.person
if not H or not A or A.ghost then return false end
local dG=n.S(a.hero)==d and not(a.jailed and a.jailed())for o=#br.mods,1,-1 do local ad=br.mods[o];if ad.cid==d and ad.ruin then table.remove(br.mods,o)end end
an.hits[d]={k=aA,d=t(),y=a.year,n=A.live or A.pop}br.mods[#br.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=H[3],total=H[3],ruin=1}A.basePop=A.basePop or A.pop;A.live=s(40,R((A.live or A.pop)*H[4]));A.pop=A.live;A.children,A.seniors=nil,nil
local bA=aI.ownedHome[d];local b8
if bA then bA.cond=s(1,(bA.cond or 5)-3-r(4));bA.tenant=false;b8=b(false,'Your house is damaged.')end
for J,F in ipairs(a.Biz.firms)do if F.cid==d then F.cond=s(1,F.cond-4);F.stock=R(F.stock/3);F.idle=2;b8=b(false,'Your business has suffered.')end end
for J,p in ipairs(a.Know.contacts)do if p.cid==d then p.trust=K((p.trust or 20)+(dG and 8 or 0),0,100)end end
bD.spawn(aA,d)a.layerKey=nil
if b8 then a.log(b(false,'Losses'),aO(d)..': '..b8)end
if dG then
if aI.lease and aI.lease.cid==d and r(2)==1 then aI.lease=nil;aI.syncHousing()end
local f4=a.Goods and a.Goods.has('safe')and 8 or 0
if r(100)<=H[5]-f4 then h.health=s(4,h.health-14-r(16));a.Body.hurt(h,({'ribs','arm','leg','head'})[r(4)],D(H[1])..'.')end
if h.alive and r(100)<=2 then a.Body.die('luck',D(H[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if au then au.add(D(H[1])..': '..aO(d)..b(false,'. You were there.'),true)end
end
return true
end
function v.text(d)local x=an.hits[d]if not x or au.ruinLevel(d)<=0 then return nil end
return D(am[x.k][1])..', '..x.y,u.say(am[x.k][2],{c=d})..b(false,' Before that ')..a.num(x.n)..b(false,' people lived here.')
end
local fL=au.ruinText
function au.ruinText(d)local m,L=v.text(d);if m then return m,L end;return fL(d)end
u.later('dm_omen:thing dm_come',123,function()return b,an,u,br,a,n,r,bz,s,G,t,dY,bB end)local fK=aI.onHexEnter
function aI.onHexEnter(x)fK(x)
local p=n.S(x);local l=p and an.hits[p]if l and au.ruinLevel(p)>25 and an.met[p]~=l.d and l.d<t()then an.met[p]=l.d;if u.push('dm_come',{c=p})then an.door=true end end
end
function v.door()if an.door then an.door=nil;return u.q[1]~=nil end end
local function e8(h)
local j=an.plan
if j then
if t()<j.d then return end
an.plan=nil
if j.c==n.S(a.hero)and an.warn then an.warn=nil;bz(j.c,15)end
local e2=h.cash
v.strike(j.k,j.c)if h.alive and j.c==n.S(a.hero)and not(an.keep and t()-an.keep<15)then local i=G(R(e2*0.2),150);if i>0 then h.cash=h.cash-i;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(i))end end
return
end
if t()<60 or r(64)>1 or bD.pending then return end
local al=n.Cities()local d=r(7)==1 and n.S(a.hero)or r(#al)local A=al[d]if A.ghost or au.ruinLevel(d)>0 then return end
local Z={}for J,e in ipairs(ew)do if am[e][6](A.cells[1],A)then Z[#Z+1]=e end end
if#Z==0 then return end
an.plan={k=Z[r(#Z)],c=d,d=t()+7+r(7)}if d==n.S(a.hero)and r(3)>1 then u.push('dm_omen',{c=d})end
end
local P={list={},next=90}local g={}a.Great=g
local aJ={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local cn={'rail','road','dam','light','mast','air','stat','park','star'}g.WORK=aJ
local ek={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function g.mast()for J,z in ipairs(P.list)do if z.k=='mast'and z.e then return true end end end
local function b3(d,e)for J,z in ipairs(P.list)do if z.c==d and(not e or z.k==e)then return z end end end
g.of=b3
local function c_(d,e)local x=n.cityHex(d)if e=='rail'or e=='road'then return x end
local d_={};for J,z in ipairs(P.list)do d_[z.h]=true end
local function a3(o)if n.S(o)or n.W(o)~=nil or d_[o]then return false end;for H=1,6 do local S=n.near(o,H);if S and n.road(o,S)then return false end end;return true end
local d4={light=function(o)return bj(o,function(S)return n.W(S)==0 end)end,star=function(o)return n.T(o)>=2 end,dam=function(o)return n.T(o)>=2 or bj(o,function(S)return n.W(S)end)end,park=function(o)return n.B(o)==1 or n.T(o)==3 end,air=function(o)return n.T(o)==1 end}
return bj(x,function(o)return a3(o)and(not d4[e]or d4[e](o))end,2)end
local function b9(d,e)return n.roadPath(n.cityHex(d),e=='rail'and function(o)local p=n.S(o);return p and p~=d and n.Cities()[p].station end or function(o)local p=n.S(o);return p and p~=d and n.Cities()[p].class>=G(3,n.Cities()[d].class+1)end)end
function g.fits(d,e)local A,z=n.Cities()[d],aJ[e]if A.ghost or a.year<z[4]or b3(d,e)then return false end
if e=='rail'then return not A.station and b9(d,e)~=nil end
if e=='air'then return not A.air and A.class>=2 and c_(d,e)~=nil end
if e=='road'then return b9(d,e)~=nil end
return c_(d,e)~=nil
end
local function aM(z)return aJ[z.k][2]end
function g.start(d,e,fC)local z={k=e,c=d,h=c_(d,e),p=0,y=a.year,me=0,st=0,my=fC or nil}P.list[#P.list+1]=z;a.layerKey=nil
a.log(b(false,'Great works'),D(aJ[e][1])..': '..aO(d)..b(false,'. The work has begun.'))
bD.news=D(aJ[e][1])..': '..aO(d)return z
end
local function dr(z)local A=n.Cities()[z.c]if z.k=='rail'then local l=b9(z.c,'rail');if z.r then l=z.r elseif l then z.r=l end;if l then n.layRail(l)end
elseif z.k=='air'then A.air,A.futureAir=true,nil
elseif z.k=='road'and not z.r then z.r=b9(z.c,'road');if z.r then n.paveRoad(z.r,4)end end
end
function g.name(z)return D(aJ[z.k][1])..(z.nm and' «'..z.nm..'»'or'')end
local function aZ(...)return(c.F[7060]or c.cold(7060,function()return aj,bD,b,g,au,u,D,a,n,aJ,dr,bz,aO,bB end))(...)end
local function ar(z,i)z.p=z.p+i;if z.p>=aM(z)and not z.e then aZ(z)end end
function g.give(z,i)local h=a.person
if h.cash<i then a.err=b(false,'Not enough money.');return false end
return c.tx(function()h.cash=h.cash-i;z.me=z.me+R(i/40);a.Purse.note(z.c,i);a.err=b(false,'The money went into concrete. You are in the book of donors.');ar(z,i/g.point(z.c));return true end)
end
function g.point(d)return a.Politics.big(d,100)end
function g.total(d,e)return aJ[e][2]*g.point(d)end
function g.work(...)return(c.F[7061]or c.cold(7061,function()return c,ag,b,u,D,a,n,aJ,aK,r,t,ar,aO end))(...)end
g.COST=600
function g.propose(...)return(c.F[7062]or c.cold(7062,function()return c,P,b,g,a,bz,ar end))(...)end
local function cy()for J,z in ipairs(P.list)do if z.c==n.S(a.hero)and not z.e then return z end end end
local function gp(i)return function()local z=cy();if z then ar(z,i)end end end
u.later('gw_open gw_find gw_risk gw_song',124,function()return b,u,a,n,r,bz,s,bB,gp end)local dk={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dl={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local c5={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local eU={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function g.sign(e,w,C,bm)for J,l in ipairs(dk[e]or c5)do bm(w,C,l)end
for J,l in ipairs(dl[e]or dl.crane)do a.ink(w+l[1],C+l[2],l[3],l[4])end
end
function g.busy(o)for J,z in ipairs(P.list)do if z.h==o then return true end end end
local function fS(w,C,l)for e=1,#l-3,2 do a.line(w+l[e],C+l[e+1],w+l[e+2],C+l[e+3])end end
function g.mark(o,w,C,bm)for J,z in ipairs(P.list)do if z.h==o then
local k=not z.e and c5 or dk[z.k]if k then
local dA,dB=0,0
if z.k=='rail'or z.k=='road'then dA,dB=-30,12 else a.cut(w-24,C-20,48,38)end
g.sign(not z.e and'crane'or z.k,w+dA,C+dB,bm)end
end end
local p=n.S(o)if p and au.ruinLevel(p)>10 then
for J,l in ipairs(eU)do bm(w,C,l)end
a.cut(w+4,C-14,13,15);bm(w,C,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bm(w,C,{6,2,15,-9});bm(w,C,{8,-8,14,2})end
end
function g.note(o)for J,z in ipairs(P.list)do if z.h==o and not n.S(o)then return g.name(z)..', '..aO(z.c)..'. '..(z.e and b(false,'Opened in ')..z.e..b(false,'. Gives: ')..D(aJ[z.k][3])or b(false,'Under construction, ready: ')..G(99,R(z.p/aM(z)*100))..'%')..'.'end end
end
local function ax(h)if not a.noEvents and h.alive then e8(h)end
for J,z in ipairs(P.list)do if not z.e then ar(z,(0.5+n.Cities()[z.c].class*0.22)*(au.ruinLevel(z.c)>30 and 0.3 or 1))end end
if a.noEvents or t()<P.next then return end
P.next=t()+420+r(420)
local cU=0;for J,z in ipairs(P.list)do if not z.e then cU=cU+1 end end
if cU>=3 or#P.list>=24 then return end
for J=1,12 do
local d=r(5)<=2 and n.S(a.hero)or r(#n.Cities());local e=cn[r(#cn)]if g.fits(d,e)and not(b3(d)and not b3(d).e)then g.start(d,e);return end
end
end
local function e5(A)for J,z in ipairs(P.list)do if z.c==A.id then
local ab=z.e and ek[z.k]or{econ=7}A.econMod=(A.econMod or 0)+ab.econ
for J,w in ipairs({'clean','care','safe'})do if ab[w]and A.d[w]then A.d[w]=K(A.d[w]+ab[w],1,10)end end
end end
end
local function aq(...)return(c.F[7063]or c.cold(7063,function()return P,b,g,cn,D,a,n,aJ,R,G,aM,t,fS,aO end))(...)end
c.reg('great',{reset=function()an=cw();P={list={},next=90};g.sel,g.c=nil,nil end,week_end=ax,city_mod=e5,extra=function()return{q=an,g=P}end,setExtra=function(w)an=cw();for e,I in pairs(w.q or{})do an[e]=I end
P=w.g or{list={},next=t()+90};P.list=P.list or{};g.sel,g.c=nil,nil
if#n.Cities()>0 then for J,z in ipairs(P.list)do if z.e then dr(z)end end end
end,deal_cards=function(ao)ao[#ao+1]={b(false,'Great works of the land'),function()g.sel=nil;a.open('great',1)end}end,screens={great=aq},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,ag,u=a.World,a.Hero,a.Scene
local r=u.dice
local function D(I)return b(I[1],I[2])end
local ci={{false,'An octopus has three hearts and blue blood.'},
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
{false,'Smells bring back memories more strongly than pictures do.'},}local ac={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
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
}local B={n=0}local g={}a.Facts=g
local function fI(...)return(c.F[7064]or c.cold(7064,function()return b,a,n,r end))(...)end
function g.take()B.n=B.n%#ci+1;return B.n%4==0 and fI()or D(ci[(B.n*17+(a.seed or 1))%#ci+1])end
function g.line()local z=R((a.elapsed or 0)/7);if B.w~=z or not B.s then B.w,B.s=z,g.take()end;return B.s end
local q={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(h)if r(3)==1 then h.cash=h.cash+22;return b(false,'A tin and $22. And one more map.')end;h.energy=s(0,h.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(h)if h.cash<2 then a.err=b(false,'You have no $2.');return false end;h.cash=h.cash-2;local W=r(10);if W==1 then h.cash=h.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif W<5 then h.rations=(h.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(h)if r(12)<=h.stats[4]then h.mood=K((h.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;h.mood=K((h.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(h)local i=r(12);h.cash=h.cash+i;return b(false,'In the morning an old coat gave up ')..a.dollars(i)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for e,H in ipairs(q)do u.add({['fc_'..e]={thing=true,t=H[1],x=H[2],o={H[4],H[5]}}})end
local function ax(h)if not h.alive then return end
if a.noEvents or u.q[1]or not n.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(B.next or 20)or a.Trip and a.Trip.away()then return end
B.next=(a.elapsed or 0)+28+r(30)B.seen=B.seen or{}for J=1,8 do
local e=r(#q);local z=q[e][3];local ad=a.current()if not B.seen[e]and(z~='winter'or(ad==12 or ad<=2)and a.heat(a.hero)<=2)and(z~='august'or ad==8)then
local i=0;B.seen[e]=true;for J in pairs(B.seen)do i=i+1 end;if i>=#q-2 then B.seen={[e]=true}end
u.push('fc_'..e,{n=z==true and g.take()or nil});return
end
end
end
local function cA()if B.y==a.year then return end
if not B.y then B.y=a.year;return end
if a.current()<3 then return end
B.y=a.year
for J,C in ipairs(ac)do if C[1]==a.year then a.log(b(false,'The world'),b(C[2],C[3]));if a.Events then a.Events.news=b(C[2],C[3])end end end
end
c.reg('facts',{reset=function()B={n=0}end,week_end=ax,day_step=cA,extra=function()return B end,setExtra=function(w)B=w or{};B.n=B.n or 0 end})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ap=a.L,a.roll
local n,aj,ag,u,aK=a.World,a.Civic,a.Hero,a.Scene,a.Week
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local q
local function aL()return{own={},ipo={}}end
q=aL()local g={}a.Stock=g
function g.get()return q end
local d8={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local dg={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function dv(i)return'$'..R(i/100)..'.'..string.format('%02d',i%100)end
function g.name(m)
if m.k=='co'then return'«'..D(d8[m.b])..'»'end
if m.k=='fx'then return D(dg[(m.c-1)%#dg+1])..' · '..n.title(n.Countries()[m.c])end
return m.k=='bond'and b(false,'State loan')or m.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function dn(m)if m.k=='co'then return n.product(n.Cities()[m.c],m.u)..', '..n.title(n.Cities()[m.c])end
return m.k=='fx'and b(false,'currency')or m.k=='bond'and b(false,'4% a year, a steady price')or m.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function cE()if not q.a then
q.a={{k='bond',p=2500,v=2500,h={2500}}}local bk,i={},#n.Cities()for l=1,i do local p=(ap(l,901,i)+l*7)%i+1;local A=n.Cities()[p]if#q.a<11 and not bk[p]and not A.ghost and A.items and A.items[1]then
bk[p]=true;local I=800+ap(p,902,40)*100
q.a[#q.a+1]={k='co',c=p,u=1,b=#q.a,p=y(I*(70+ap(p,903,70))/100),v=I,h={}}end end
if#q.a>4 then q.a[4].x=t()+250+r(300)end
end
local function cJ(e)for J,m in ipairs(q.a)do if m.k==e then return true end end end
local function a2(e,p,I)q.a[#q.a+1]={k=e,c=p,p=I,v=I,h={}}end
if a.year>=1971 and not cJ('fx')then for p=1,G(6,#n.Countries())do a2('fx',p,40+ap(p,905,30)*12)end end
if a.year>=1976 and not cJ('fund')then a2('fund',nil,5000)end
if a.year>=2010 and not cJ('coin')then a2('coin',nil,900)end
end
function g.fee()local A=n.city(a.hero)
if a.year>=1998 then return 3 elseif A and not A.ghost and A.class>=3 then return 10 elseif a.year>=1905 and A and not A.ghost then return 25 end end
local el={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local d6={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function f8(h)cE()local dx=r(420)==1
local ah,bv=0,0
for J,m in ipairs(q.a)do
local bX=m.p
if m.k=='co'then
local A=n.Cities()[m.c];local bf=aj.econState(A).id
m.v=s(60,y(m.v*(10000+({boom=m.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[bf]+r(131)-66)/10000))
if a.Doom and a.Doom.hits()[m.c]and t()-a.Doom.hits()[m.c].d<7 then m.v=y(m.v*0.5);m.p=y(m.p*0.6)end
if r(60)==1 then local c1=r(2)==1;m.v=y(m.v*(c1 and 1.2 or 0.8));m.p=y(m.p*(c1 and 1.1 or 0.88));q.news={d=t(),s=g.name(m)..': '..D((c1 and el or d6)[r(4)])}end
if m.x then m.p=y(m.p*1.008)+1
if t()>m.x then m.p,m.v,m.x,m.dead=4,60,nil,true;q.news={d=t(),s=g.name(m)..b(false,': there was no plant. Only a gate and a sign.')}end
else m.p=m.p+y((m.v-m.p)*0.05)end
m.p=s(4,y(m.p*(970+r(59))/1000));ah=ah+m.p;bv=bv+1
elseif m.k=='fx'then m.v=K(y(m.v*(995+r(9))/1000),10,4000);if r(220)==1 then m.v=y(m.v*0.6);q.news={d=t(),s=g.name(m)..b(false,': devalued by decree, on a Friday evening.')}end;m.p=s(5,m.p+y((m.v-m.p)*0.3)+r(5)-3)
elseif m.k=='coin'then m.p=K(y(m.p*(860+r(287))/1000),20,900000)end
if dx and m.k~='bond'and m.k~='fx'then m.p=s(4,y(m.p*0.62))end
m.h[#m.h+1]=bX;if#m.h>24 then table.remove(m.h,1)end
end
for J,m in ipairs(q.a)do if m.k=='fund'and bv>0 then local ad=ah/bv;if q.mean then m.p=s(50,y(m.p*K(ad/q.mean,0.5,1.5)))end end end
q.mean=bv>0 and y(ah/bv)or nil
if dx then q.news={d=t(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if q.news and q.news.d==t()and next(q.own)then a.log(b(false,'Exchange'),q.news.s)end
q.q=(q.q or 0)+1
if q.q>=13 then q.q=0;local aD=0
for o,f in pairs(q.own)do local m=q.a[o];if m and f.n>0 then if m.k=='bond'then aD=aD+f.n*25 elseif m.k=='co'and not m.dead and not m.x then aD=aD+f.n*m.v*0.009 elseif m.k=='fund'then aD=aD+f.n*m.p*0.007 end end end
aD=y(aD/100);if aD>0 then h.cash=h.cash+aD;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(aD)..'.')end
end
end
function g.buy(...)return(c.F[7065]or c.cold(7065,function()return c,ag,b,g,q,a,r,R,G end))(...)end
function g.sell(...)return(c.F[7066]or c.cold(7066,function()return c,b,g,q,a,R,s,y end))(...)end
function g.look(o)local m,h=q.a[o],a.person
if n.S(a.hero)~=m.c then a.err=b(false,'The plant is in ')..n.title(n.Cities()[m.c])..'.';return false end
if not aK.spend(120)then return false end
return c.tx(function()m.s=t();m.r=m.x and 0 or y(m.v*100/m.p);h.energy=s(0,h.energy-8);return true end)
end
function g.seen(...)return(c.F[7067]or c.cold(7067,function()return b,t end))(...)end
function g.expose(o)local m,h=q.a[o],a.person
if not(m.x and m.s and t()-m.s<=120)then return false end
return c.tx(function()m.p,m.v,m.x,m.dead=4,60,nil,true;h.cash=h.cash+60;a.Politics.addFame(n.S(a.hero)or m.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..g.name(m)..'.')end;return true end)
end
function g.worth(F)return s(0,a.Biz.liquidationValue(F))+s(0,y((q.avg and q.avg[F.id]or F.lastProfit or 0)*45))end
function g.issue(...)return(c.F[7068]or c.cold(7068,function()return c,b,g,q,a,y end))(...)end
function g.buyback(F)local l,h=q.ipo[F.id],a.person;local p=y(g.worth(F)*l.s/100*1.1)if h.cash<p then a.err=b(false,'You need ')..a.dollars(p)..'.';return false end
return c.tx(function()h.cash=h.cash-p;q.ipo[F.id]=nil;return true end)end
local f2=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dJ)local F=a.Biz.firms[dJ];local l=F and q.ipo[F.id];local z=l and a.Biz.liquidationValue(F)local Z,aD=f2(dJ)if Z and l then a.person.cash=s(0,a.person.cash-y(z*l.s/100));q.ipo[F.id]=nil end
return Z,aD
end
local function fv(h,af)q.avg=q.avg or{}for e=#a.Biz.firms,1,-1 do local F=a.Biz.firms[e]q.avg[F.id]=y((q.avg[F.id]or F.lastProfit or 0)*0.85+(F.lastProfit or 0)*0.15)local l=q.ipo[F.id]if l then
local b4=y(s(0,F.lastProfit or 0)*l.s/100);local m=G(b4,s(0,F.cash));F.cash=F.cash-m;h.cash=s(0,h.cash-(b4-m))
l.m=K(l.m+((F.lastProfit or 0)>0 and 1 or-3),0,100)if l.s>50 and l.m<15 then
local k=F.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(e);a.log(b(false,'Exchange'),k);if af then af.stopReason=k end
elseif not a.noEvents and not u.q[1]and r(40)==1 and n.S(a.hero)then u.push('sx_meet',{f=F.id,n=F.name})end
end
end
end
local function a5(m,i)local l=q.ipo[m.f];if l then l.m=K(l.m+i,0,100)end end
u.later('sx_meet sx_tip',125,function()return b,q,u,a,r,cE,R,s,G,a5,y end)local function dw(m,w,C,z,x)local i=#m.h+1;local bi,by=m.p,m.p
for J,l in ipairs(m.h)do bi,by=G(bi,l),s(by,l)end
if by-bi<m.p*0.06 then bi,by=bi-m.p*0.05,by+m.p*0.05 end
local cc,cY
for e=1,i do local l=m.h[e]or m.p;local cr,cs=w+y((e-1)*z/s(1,i-1)),C+x-y((l-bi)*x/s(1,by-bi));if cc then a.line(cc,cY,cr,cs);a.line(cc,cY+1,cr,cs+1)end;cc,cY=cr,cs end
end
local function cb(m)local f=m.h[s(1,#m.h-3)]or m.p;local i=y((m.p-f)*100/s(1,f));return(i>0 and'+'or'')..i..'%'end
local function fg(...)return(c.F[7069]or c.cold(7069,function()return b,g,q,a,n,dn,dv,dw,R,t,cb end))(...)end
local function aq(...)return(c.F[7070]or c.cold(7070,function()return b,g,q,a,dn,dv,dw,fg,cE,R,t,cb,y end))(...)end
c.reg('stock',{reset=function()q=aL()end,week_end=function(h,af)
if not h.alive then return end
f8(h);fv(h,af)if next(q.own)and not a.noEvents and not u.q[1]and r(30)==1 and g.fee()and n.S(a.hero)then local o=1+r(G(9,#q.a-1));if q.a[o].k=='co'and not q.a[o].dead then u.push('sx_tip',{i=o,n=g.name(q.a[o])})end end
end,extra=function()return q end,setExtra=function(w)q=aL();for e,I in pairs(w)do q[e]=I end end,deal_cards=function(ao)ao[#ao+1]={b(false,'The exchange: shares, loans, currencies'),function()q.i=nil;a.open('stock',1)end}end,
screens={stock=aq},})
end
do
local a=c.V
local G,s,K=c.math.min,c.math.max,c.math.clamp
local b,ap=a.L,a.roll
local n,aj,Q,bt,u=a.World,a.Civic,a.Town,a.Works,a.Scene
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local Y={log={}}local g={}a.Alive=g
local cm={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function g.monument(i)return D(cm[(i-1)%#cm+1])end
local di={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local b1={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function bT(d)local W=Q.own[d];if not W then W={};Q.own[d]=W end;return W end
local function aT(d,cG)local aN=Q.plan(d);local ai={}for o=1,aN.n do if cG(aN[o],o)then ai[#ai+1]=o end end
if#ai>0 then local o=ai[r(#ai)];return o,aN[o]end
end
local function az(d,k)table.insert(Y.log,1,{c=d,d=t(),s=k});Y.log[13]=nil
if d==n.S(a.hero)then a.log(b(false,'The town'),k)end
end
local function cx(d,o,X)local cR=X=='9'and r(#cm)or nil
bT(d)[o]={k='m',s=X,w=({['9']=6,sq=5,flat=14,bc=20})[X]or 16,ci=1,mn=cR}
return cR and g.monument(cR)or D(di[X])end
local function dE(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function cu(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function d5(d)local p=n.Cities()[d].class
local ay={'flat'}if p>=2 then ay[2]='13'end
if p>=3 and a.year>=1925 then ay[#ay+1]='bc';ay[#ay+1]='bc'end
return ay[r(#ay)]end
function g.replace(d,o,X)local f=Q.plan(d)[o]if not f or not dE(f)then return end
local bX=a.lower(Q.nameOf(d,o))bt.drop(d,f);local k=cx(d,o,X)az(d,b(false,'Pulled down: ')..bX..b(false,'. In its place comes ')..k..'.')Q.touch();aj.refresh()end
local aQ={}function aQ.fix(d)
local o,f=aT(d,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not o then return end
bT(d)[o]={k='alt',tt='house',cc=G(10,(f.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function aQ.new(d)local o=aT(d,cu);if o then return b(false,'Work began: ')..cx(d,o,d5(d))..'.'end end
function aQ.mon(d)local o=aT(d,cu);if o then return b(false,'Soon to open: ')..cx(d,o,r(2)==1 and'9'or'sq')..'.'end end
function aQ.open(d)for e,H in pairs(bt.gone[d]or{})do local i=tonumber(e:match('^(%d+):'))if H~='x'and b1[i]then bt.gone[d][e]=nil;return b(false,'Open again: ')..D(b1[i])..'.'end end
end
function aQ.green(d)local o,f=aT(d,dE);if not o then return end
local X=d5(d)if d==n.S(a.hero)and not a.noEvents and not u.q[1]and not(a.jailed and a.jailed())then u.push('al_green',{c=d,i=o,k=X,m=D(di[X]),n=Q.nameOf(d,o)});return end
g.replace(d,o,X)end
function aQ.void(d)local o=aT(d,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not o then return end
bT(d)[o]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aQ.worn(d)local o,f=aT(d,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not o then return end
bT(d)[o]={k='alt',tt='house',cc=s(1,(f.c or 5)-2)}end
function aQ.shut(d)local o,f=aT(d,function(f)return f.t=='obj'and f.open and b1[f.k]and f.u>1 end);if not o then return end
bt.gone[d]=bt.gone[d]or{};bt.gone[d][f.k..':'..f.u]=t()
return b(false,'Abandoned: ')..D(b1[f.k])..b(false,'. The watchman stayed, out of habit.')end
function aQ.lose(d)local o,f=aT(d,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not o then return end
local k=a.lower(Q.nameOf(d,o));bT(d)[o]={k='clear'}return b(false,'Taken apart for stone: ')..k..'.'end
local da,c4={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function g.change(d,aG)
local A=n.Cities()[d]if not A or A.ghost then return end
local bf=aj.econState(A).id
local i=0;for J,f in pairs(Q.own[d]or{})do if f.k=='alt'or f.ci then i=i+1 end end
local b6=bf=='boom'or bf=='stable'and r(3)>1 or bf=='stagnant'and r(4)==1
aG=aG or b6 and da[r(#da)]or not b6 and c4[r(#c4)]
if i>=16 and aG~='green'and aG~='lose'and aG~='open'then return end
if aG=='new'or aG=='mon'then
local a3,aN=0,Q.plan(d);for o=1,aN.n do if cu(aN[o])then a3=a3+1 end end
if a3<5 then return end
end
local k=aQ[aG](d)if k then az(d,k)end
Q.touch();if aG=='shut'or aG=='open'then aj.refresh()end
return k
end
function g.news()local j=Y.log[1];if j and t()-j.d<7 then return n.title(n.Cities()[j.c])..': '..j.s end end
function g.last(d)for J,j in ipairs(Y.log)do if j.c==d then return j.s end end end
local function fX(m)g.replace(m.c,m.i,m.k)end
u.later('al_green',126,function()return b,u,a,r,s,G,fX,az end)c.reg('alive',{reset=function()Y={log={}}end,week_end=function(h)
if not h.alive then return end
local d,i=n.S(a.hero),#n.Cities()if d and r(3)==1 then g.change(d)end
for J=1,2 do local p=r(i);if p~=d then g.change(p)end end
end,extra=function()return Y end,setExtra=function(w)Y=w or{};Y.log=Y.log or{}end,})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,Q,aI=a.World,a.Civic,a.Town,a.Items
local function D(I)return b(I[1],I[2])end
local g={}a.Block=g
local bI={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}g.USE=bI
local b_=9
local function cg(O)return O==b_ and b(false,'Your rooms')or D(bI[O][1])end
local cj={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aF(O)return{O,O,O}end
local dm={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local ef=5
local function cB(f)return f and f.k=='home'and 1.4 or ef end
function g.large(bg)if bg.a=='build'then return bg.key=='rent'or tostring(bg.key):sub(1,2)=='g:'end
local f=bg.a=='floor'and Q.own[bg.cid]and Q.own[bg.cid][bg.i]return f and f.k~='home'or false
end
local function fY(d)return(aI.weeklyRoomRent(n.Cities()[d])or 6)/5 end
function g.fit(d,O)return(n.Cities()[d].class or 1)>=bI[O][6]end
function g.grid(d,o)
local f=Q.own[d]and Q.own[d][o]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={aF(1),aF(1),aF(1)}elseif f.k=='home'then local x=a.Works.homeAt(d,o);local i=x and a.Home.shape and#a.Home.shape(x)or 1;f.g={};for F=1,s(1,G(5,i))do f.g[F]=aF(b_)end
else return nil end
end
return f.g,f
end
local function dO(X)if X=='rent'then return{aF(1),aF(1),aF(1)}end
local O=cj[X:sub(3)]or 1
local ab={aF(O),aF(O==2 and 1 or O==4 and 1 or O==6 and 5 or O)}if O==5 or O==7 then ab[3]=aF(O)end
return ab
end
function g.made(f)f.g=dO(f.k);if f.k~='rent'then f.k='block'end;f.oc,f.q,f.z,f.pr=20,10,nil,nil end
local function ch(d)return aI.homePrice(n.Cities()[d])or 400 end
function g.cost(d,ab,f)local i=0
for F,W in ipairs(ab)do for J,O in ipairs(W)do i=i+(1+(F-1)*0.12)*(dm[math.abs(O)]or 1)/3 end end
return y(ch(d)*1.1*cB(f)*i)end
function g.name(f)
if f.k~='block'then return b(false,'Building: ')..a.lower(cg(cj[f.k:sub(3)]or 1))end
local i,aB={},8
for J,W in ipairs(f.g)do for J,O in ipairs(W)do O=math.abs(O);i[O]=(i[O]or 0)+1;if O~=8 and i[O]>(i[aB]or 0)then aB=O end end end
return b(false,'Your building: ')..a.lower(cg(aB))
end
local function bc(ab)local i={};for J,W in ipairs(ab)do for J,O in ipairs(W)do O=math.abs(O);i[O]=(i[O]or 0)+1 end end return i end
g.count=bc
function g.where(d,f)for o,l in pairs(Q.own[d]or{})do if l==f then return o end end end
local cl={[-1]={{false,'low'},0.8,12},[0]={{false,'usual'},1,0},[1]={{false,'high'},1.25,-19}}
function g.level(f,O)return cl[f.pr and f.pr[O]or f.rl or 0]or cl[0]end
function g.busy(f,O)return f.z and f.z[O]or f.oc or 70 end
local function gh(d,O)local i=0
for J,l in pairs(Q.own[d]or{})do if l.g and not l.w then for J,W in ipairs(l.g)do for J,w in ipairs(W)do if math.abs(w)==O then i=i+1 end end end end end
return i
end
local ea={12,4,3,3,4,4,4}local ej={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bE={{{false,'Watchman with a notebook'},0.7,0,{false,'Keeps order while you are away. Sometimes mistakes your till for his own.'}},
{{false,'Seasoned manager'},1.2,5,{false,'Fuller rooms, and repairs are ordered without reminders, at your cost.'}},{{false,'Director from the capital'},2.2,10,{false,'Clearly more guests. Repairs the building and sets the best prices himself.'}},
}g.MGR=bE
local function gj(i)local e=0;for O=2,7 do e=e+(i[O]or 0)end return e end
function g.needsMan(f)return f.k~='home'and gj(bc(f.g))>3 end
function g.manPay(d,A)return s(5,y(a.Works.wage(d)*bE[A][2]))end
function g.fill(...)return(c.F[7071]or c.cold(7071,function()return ea,aj,b,g,bE,Q,a,n,K,bc,G,gh end))(...)end
function g.take1(d,f,O,cW,i)if not g.fit(d,O)then return 0 end
local H,ah=bI[O],0
for F,W in ipairs(f.g)do for J,w in ipairs(W)do if w==O then ah=ah+H[2]*(F==1 and H[3]or H[4])end end end
if ah==0 then return 0 end
local o=g.where(d,f)return ah*ej[O]*(1+G(8,(i[O]or 1)-1)*H[5])*fY(d)*(aj.econState(n.Cities()[d]).mult or 1)*(o and Q.address(d,o)or 1)*cW*(f.k=='home'and 0.5 or 1)end
function g.keep(d,f,i)i=i or bc(f.g)local al=0;for O=1,7 do if i[O]then al=al+g.take1(d,f,O,1,i)end end
return y(al*0.2),f.mg and f.mg.y or 0
end
function g.income(d,f)local i,ah=bc(f.g),0
for O=1,7 do if i[O]then ah=ah+g.take1(d,f,O,g.level(f,O)[2]*g.busy(f,O)/100,i)end end
local m,L=g.keep(d,f,i)return y(ah-m-L)end
function g.fixCost(d,f)return s(4,y(g.cost(d,f.g,f)*0.011*(10-(f.q or 8))))end
function g.fix(d,o)local ab,f=g.grid(d,o);local i,h=g.fixCost(d,f),a.person
if(f.q or 8)>=10 then return false end
if h.cash<i then a.err=b(false,'You need ')..a.dollars(i)..'.';return false end
return c.tx(function()h.cash=h.cash-i;f.q=10;Q.touch();return true end)
end
function g.value(d,o)local f=Q.own[d]and Q.own[d][o];if not f then return 0 end
local dM=y(Q.land(d,o))if not f.g then return s(6,y(s(f.c or 0,dM+(f.b=='bld'and ch(d)*0.3 or 0))*0.9))end
local j=aj.econState(n.Cities()[d]).id
local bJ=s(f.c or 0,dM+g.cost(d,f.g,f)*0.55)return y(bJ*(0.55+0.04*(f.q or 8))*(0.85+0.002*(f.oc or 70))*(j=='boom'and 1.1 or j=='decline'and 0.8 or 1))end
function g.live(...)return(c.F[7072]or c.cold(7072,function()return b,cl,g,a,K,bc,R,s,G,y end))(...)end
function g.hire(d,o,A)local J,f=g.grid(d,o);if not f then return false end
return c.tx(function()f.mg=A and{t=A,n=g.man(d,o,A),y=g.manPay(d,A)}or nil;Q.touch()if A then a.log(b(false,'Staff'),g.name(f)..': '..a.lower(D(bE[A][1]))..', '..f.mg.n..'.')end
return true
end)end
function g.man(d,o,A)return aj.mayor({originId=d*23+o*5+A})end
function g.week(h,af)local al=0
for d,bA in pairs(Q.own)do for J,f in pairs(bA)do if f.g and not f.w then
al=al+g.income(d,f)for J,W in ipairs(f.g)do for e,O in ipairs(W)do if O<0 then W[e]=-O end end end
g.live(d,f,h)local m=f.add
if m and a.Works.tick(d,m,af)then
f.g[#f.g+1]={8,8,8};f.c=(f.c or 0)+(m.c or 0);f.add=nil;Q.touch()local k=g.name(f)..b(false,': the floor is ready, the rooms are empty so far.')a.log(b(false,'Building'),k);if af and not af.stopReason then af.stopReason=k end
end
end end end
al=y(al-s(0,al-250)*0.4)if al<0 and h.cash+al<0 then al=-s(0,h.cash)end
h.cash=h.cash+al
if af and al>0 then af.earned=(af.earned or 0)+al end
end
function g.fitCost(d,O,f)return s(4,y(ch(d)*cB(f)*(0.02+0.3*s(0,dm[O]-0.5))))end
function g.set(...)return(c.F[7073]or c.cold(7073,function()return c,b,g,b_,Q,a,y end))(...)end
function g.floorCost(d,ab,f)return y(ch(d)*0.75*cB(f)*(1+#ab*0.12))end
function g.maxFloors(d)return G(5,2+(n.Cities()[d].class or 1))end
function g.addFloor(d,o)local ab,f=g.grid(d,o)
if not ab then return false end
if f.add and f.add.ct then a.err=b(false,'The floor is being built already.');return false end
if#ab>=g.maxFloors(d)then a.err=b(false,'Nothing higher is allowed here.');return false end
a.Works.tender(a.Works.plan(d,o,'floor',nil,'me'));return true
end
local function dX(d,L)local ab={};for F=1,G(g.maxFloors(d),L=='bld'and 3 or 2)do ab[F]={-8,-8,-8}end;return ab end
function g.takeCost(d,L)return y(g.cost(d,dX(d,L))*0.4)end
function g.take(d,o)local f,h=Q.own[d][o],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local aX=g.takeCost(d,f.b)if h.cash<aX then a.err=b(false,'You need ')..a.dollars(aX)..'.';return false end
return c.tx(function()
h.cash=h.cash-aX
Q.own[d][o]={k='block',g=dX(d,f.b),c=(f.c or 0)+aX,oc=10,q=7};Q.touch();g.open(d,o);return true
end)end
function g.has(d)for J,f in pairs(Q.own[d]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function g.open(d,o)g.at={d,o};g.f,g.k,g.all=1,1,true;a.screen='block'end
local function e3(...)return(c.F[7074]or c.cold(7074,function()return b_,a,cg end))(...)end
local function aq(...)return(c.F[7075]or c.cold(7075,function()return b,g,D,bI,a,n,e3,R,G end))(...)end
local c7={{4,{false,'tenants '}},{40,{false,'buyers a day '}},{30,{false,'dinners a day '}},{70,{false,'guests a day '}},{3,{false,'firms '}},{7,{false,'orders a week '}},{6,{false,'guests '}}}
function g.figure(O,i,fH)return D(c7[O][2])..y(c7[O][1]*i*fH/100)end
local function fe(...)return(c.F[7076]or c.cold(7076,function()return c,aj,b,g,D,Q,a,n,bc,s,G,y,cg end))(...)end
local function ff(...)return(c.F[7077]or c.cold(7077,function()return b,g,bE,D,a end))(...)end
local de={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function g.label(X)for J,H in ipairs(de)do if H[1]==X then return a.lower(D(H[2]))end end return X end
function g.price(d,X)return g.cost(d,dO(X))end
function g.raise(d,o)g.at={d,o};a.screen='raise'end
local function fi(...)return(c.F[7078]or c.cold(7078,function()return cj,b,de,g,D,Q,a end))(...)end
c.reg('block',{reset=function()g.at,g.want=nil,nil end,week_end=function(h,af)if h.alive then g.week(h,af)end end,screens={block=aq,raise=fi,lets=fe,letsman=ff}})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ap=a.L,a.roll
local n,aj,Q,u,aK,aW,a1,aE=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local g={}a.Owner=g
local function aL()return{o={},j={},v={},gone={}}end
local q=aL()function g.get()return q end
local eO={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local es={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local eh={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function cX(d,dW,ab)local x=ap(d*97+dW,951+ab,960)local aY=x%5<2
local bn=aj.mayor({originId=x}):match('%S+$')or''local aw=D((aY and eh or es)[x%8+1])..' '..a.Family.surname(bn,aY)return{cid=d,name=aw,trust=aW.findTrust(d,aw),role='',fem=aY,age=30+x%41,slot=6+dW%50,tr=x%6+1,tm=R(x/8)%4+1,craftId=9}
end
local function fw(f,o)return f.t=='obj'and f.k..':'..f.u or'h'..o end
local function fF(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function gn(d,o,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return aj.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return ap(d*31+o,955,2)==1 and'm'or'p'end
if Q.LAND[f.t]then return ap(d*31+o,955,3)==1 and'm'or'p'end
end
function g.vacant(d)return s(0,(q.v[d]or 0)-t())end
function g.gone(aw)return s(0,(q.gone[aw]or 0)-t())end
function g.bury(aw)q.gone[aw]=t()+7 end
local db={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function g.mayor(d)local A=n.Cities()[d]if not A or A.ghost or a.Politics.mayorCid==d then return nil end
local j=a.Power.epoch(d);local X=d..':mayor';local k=q.o[X]or{}local l=cX(d,4000,j)local aw=aj.mayor(A,true)l.name,l.fem,l.trust,l.craftId,l.slot=aw,false,aW.findTrust(d,aw),16,61
l.key,l.s,l.town,l.gone=X,k,true,g.vacant(d)l.role,l.place,l.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(d)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(d)and b(false,'takes bribes')or b(false,'takes no bribes')
return l
end
function g.of(d,o)local f=Q.plan(d)[o];local z=f and gn(d,o,f)if not z or n.Cities()[d].ghost then return nil end
local l
if z=='m'then
l=g.mayor(d);if not l then return nil end
local X=d..':t'..o;l.deal=q.o[X]or{};l.dealKey=X
else
local X=d..':'..fw(f,o);local k=q.o[X]or{}
l=cX(d,f.t=='obj'and f.k*40+f.u or 2000+o,k.g or 0)l.key,l.s,l.deal,l.dealKey,l.gone=X,k,k,X,s(0,(k.v or 0)-t())l.role=db[f.t]and D(db[f.t])or b(false,'owner: ')..a.lower(aj.placeName(f.k))l.place,l.trait=b(false,'At home'),D(eO[l.tm]);if f.t~='obj'then l.craftId=ap(d+o,952,8)end
end
l.i,l.o,l.never=o,f,fF(f)return l
end
local function bP(l)q.o[l.key]=l.s;if l.dealKey then q.o[l.dealKey]=l.deal end;return l.s end
local eZ=a.Market.homes
function g.notice(...)return(c.F[7079]or c.cold(7079,function()return aj,Q,eZ,R,t,ap end))(...)end
function a.Market.homes(d)local at={}for J,x in pairs(g.notice(d))do if x~=true then at[#at+1]=x end end
table.sort(at,function(m,L)return m.price<L.price or m.price==L.price and m.tp<L.tp end)return at
end
function g.ad(l)return l.o and not l.never and(l.o.t=='free'or l.o.t=='own'and l.o.o.k=='clear'or g.notice(l.cid)[l.i]~=nil)or false end
function g.sells(l)return l.o~=nil and l.gone==0 and(l.deal.a~=nil or g.ad(l))end
function g.worth(...)return(c.F[7080]or c.cold(7080,function()return g,Q,a,n,s,y end))(...)end
function g.price(l)return l.deal.a or g.worth(l)end
function g.least(l)local e=g.ad(l)and 1 or l.town and 1.5 or({1.35,1.8,1.1,1.15})[l.tm]e=e*(1-(a.Odds.s(5)-5)*0.03)*(1-K(a.Odds.fame(l.cid),-60,60)/600)*(1-aW.findTrust(l.cid,l.name)/450)*(1-(l.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return s(3,y(g.worth(l)*e*(({0.55,0.3})[l.deal.f or 0]or 1)))end
local function eY(l,i)bP(l);l.deal.a=i;l.s.no=nil end
local function cd(l,bK)if l.key then bP(l).no=t()+bK end end
local function bU(...)return(c.F[7081]or c.cold(7081,function()return b,g,a,t end))(...)end
function g.bid(...)return(c.F[7082]or c.cold(7082,function()return c,b,g,a,aK,eY,bP,cd,bU end))(...)end
function g.coaxOdds(l)return a.Odds.talk(l.cid,({35,18,55,45})[l.tm]-(l.town and 5 or 0),aW.findTrust(l.cid,l.name))end
function g.coax(...)return(c.F[7083]or c.cold(7083,function()return c,b,g,a,aK,r,bP,G,t,cd,bU end))(...)end
local function dy(l,aw,cF,bK,p)a.Politics.addFame(l.cid,-3)if a.Odds.hit((a.Odds.caught(l.cid,p)))then a1.openCase(l.cid,aw,cF,bK,4);return true end
end
local function dF(l,i)local k=a.Street.get();local ay=n.Cities()[l.cid].country;k.heat[ay]=K((k.heat[ay]or 0)+i,0,100)end
function g.pressOdds(l,ft)return a.Odds.scare(l.cid,22+(ft==2 and 25 or 0)+({0,-18,5,30})[l.tm]-(l.town and 12 or 0))end
function g.press(...)return(c.F[7084]or c.cold(7084,function()return c,b,g,aW,a,aK,dy,dF,bP,G,cd,bU end))(...)end
function g.kill(...)return(c.F[7085]or c.cold(7085,function()return c,aE,b,g,q,a,aK,K,dy,r,dF,s,G,t,cd,bU end))(...)end
function g.buy(...)return(c.F[7086]or c.cold(7086,function()return c,b,g,q,Q,a end))(...)end
function g.go(d,o)g.at,g.line,g.sum={d,o},nil,nil;a.screen='owner'end
local eo={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function du(ai)for e,L in ipairs(ai)do if L then a.btn(8+(e-1)%2*236,420+R((e-1)/2)*62,228,56,L[1],L[2])end end end
local function cK(l,ga,ge)a.header(l.name,ga)a.card(8,72,116,132);a.Face.who(11,79,1.1,l,l.s and l.s.f and 2 or nil)a.bold(136,80,l.age..b(false,' years old'),330,19);a.text(136,108,l.trait,330,17)
a.text(136,134,b(false,'Trust ')..(l.r or aW.findTrust(l.cid,l.name))..b(false,' of 100'),330,17)a.wrap(g.line or ge,220,444,26,5)end
local function dL(l,aG)return function()a.confirm(b(false,'Go for a killing?'),l.name..b(false,'. The police will search, and at night there will be dreams.'),function()g.kill(l,aG)end,b(false,'Go'))end end
local function dI(l)local m,L=a.Odds.guess(g.worth(l),l.cid*41+l.i)return m and b(false,'You would say it is worth ')..a.dollars(m)..b(false,' to ')..a.dollars(L)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function dz()local l=g.at and g.of(g.at[1],g.at[2])if not l or n.S(a.hero)~=l.cid then a.screen=n.S(a.hero)and'town'or'map';return end
return l
end
local function aq(...)return(c.F[7087]or c.cold(7087,function()return eo,b,g,aW,D,Q,a,du,dz,R,cK,dI,dL,s,G,bU end))(...)end
local function fb(...)return(c.F[7088]or c.cold(7088,function()return b,g,Q,a,K,dz,R,cK,dI,s end))(...)end
local function fa(...)return(c.F[7089]or c.cold(7089,function()return b,g,D,Q,a,n end))(...)end
function g.reporter(d)local A=n.Cities()[d]if not A or A.ghost or A.class<2 then return nil end
local S=q.j[d]or{g=0,r=0}if(S.v or 0)>t()then return nil end
local l=cX(d,3000,S.g or 0);l.s,l.j,l.craftId,l.slot={},S,15,60
l.r=K(50+R(S.r/2),0,100);l.honest=l.tm==2 or l.tm==3
l.role,l.place,l.trait=b(false,'journalist'),b(false,'The editors'),l.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return l
end
local eH={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local ec={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function ct(...)return(c.F[7090]or c.cold(7090,function()return ec,b,eH,q,D,a,n,K,r,G,t end))(...)end
local function fh(...)return(c.F[7091]or c.cold(7091,function()return c,b,g,q,aW,a,n,aK,ct,du,r,cK,dL,s,G,t end))(...)end
local function ax(h)for e,k in pairs(q.o)do if not k.g and not k.a and not k.f and not k.m and(k.no or 0)<t()then q.o[e]=nil end end
for e,H in pairs(q.gone)do if H<t()-1 then q.gone[e]=nil end end
for e,H in pairs(q.v)do if H<=t()then q.v[e]=nil;if e==n.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..aj.mayor(n.Cities()[e])..'.')end end end
local d=n.S(a.hero);local l=d and h.alive and g.reporter(d)
if not l then return end
local S=l.j
if aW.findTrust(d,l.name)>=55 and S.r<25 then S.r=25;q.j[d]=S end
if a.Street.get().rep>=25 and r(3)==1 then S.r=s(-100,S.r-3);q.j[d]=S end
if S.r~=0 and(S.hush or 0)<t()and r(6)==1 then
if(S.paid or 0)>t()or S.r>=25 then ct(d,S,true)elseif S.r<=-25 then ct(d,S,false)end end
end
function g.news()if q.last and t()-q.last.d<7 then return b(false,'The paper: ')..q.last.s end end
c.reg('owner',{reset=function()q=aL();g.at,g.sum,g.line=nil,nil,nil end,week_end=ax,extra=function()return q end,setExtra=function(w)q=aL();for e,I in pairs(w or{})do q[e]=I end end,
deal_cards=function(ao)local d=n.S(a.hero);local A=d and n.Cities()[d];if not A or A.ghost then return end
ao[#ao+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local l=g.reporter(d);if l then ao[#ao+1]={b(false,'Journalist: ')..l.name,function()g.line=nil;a.screen='press_man'end}end
end,screens={owner=aq,bid=fb,ads=fa,press_man=fh},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ap=a.L,a.roll
local n,aj,aI,Q,a0=a.World,a.Civic,a.Items,a.Town,a.Biz
local function D(I)return b(I[1],I[2])end
local b0=36
local v={pick=nil}a.Ward=v
local dd={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local eI={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local eG={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local eg={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function v.count(d)return Q.districts(n.Cities()[d])end
local function bS(d,H)local i=v.count(d)if i<2 then return 0 end
local W=ap(d*37,981,100)<=45 and 1 or 1+ap(d*41,982,i-1)local k=ap(d*43,983,i-1)local h=(W+k-1)%i+1
return H==W and 1 or H==h and-1 or 0
end
function v.name(d,H)local i=v.count(d)if i<2 then return b(false,'Village')end
if H==1 then return b(false,'Centre')end
local W=bS(d,H)local fU=W>0 and eI or W<0 and eG or eg
return D(fU[(ap(d*47,984,6)+H)%6+1])end
function v.kind(H)return D(dd[H]or dd[4])end
function v.of(o)return R((o-1)/b0)+1 end
function v.base(d,H)local A=n.Cities()[d]local fV=A.d and A.d.poor and A.d.poor/s(1,A.d.pop or 1)or 0.3
local I=4.2+(A.class or 1)*0.6-fV*3+bS(d,H)*3+ap(d*53+H,985,3)-2
return K(y(I),1,10)end
function v.shift(d,H)return bS(d,H)*3 end
local dR={}function v.info(...)return(c.F[7092]or c.cold(7092,function()return v,b0,Q,n,K,s,dR,G,y end))(...)end
function v.word(z)return z>=9 and b(false,'very rich')or z>=7 and b(false,'rich')or z>=5 and b(false,'of modest means')or z>=3 and b(false,'poor')or b(false,'destitute')end
function v.land(d,o)local H=v.of(o);return(0.7+0.06*v.base(d,H))*(H==1 and v.count(d)>1 and 1.1 or 1)end
local function b5(F)for o,f in pairs(Q.own[F.cid]or{})do if f.f==F.id and f.k=='firm'then return o end end
end
function v.firm(F)if not F.id then return F.d or 1 end
local o=b5(F)if not o then Q.settle(F.cid);o=b5(F)end
return K(o and v.of(o)or 1,1,v.count(F.cid))
end
function v.trade(F)local H=v.firm(F);local o=F.id and b5(F)return(0.8+0.04*v.info(F.cid,H).wealth)*(o and 1+(Q.address(F.cid,o)-1)/3 or 1)end
function v.raid(...)return(c.F[7093]or c.cold(7093,function()return v,a,n end))(...)end
function v.open(d,bM,H)local Z,F
if bM==6 and a.Under then Z,F=a.Under.openBookie(d,false,a0.start(6))else Z,F=a0.openNew(d,bM,a0.start(bM))end
if not Z then return false,F end
a.Power.settle(a0.firms[#a0.firms],{d=H})return true
end
function v.moveCost(F)return s(20,y(a0.FORMATS[F.fmt][4]*0.25))end
function v.move(...)return(c.F[7094]or c.cold(7094,function()return c,v,b,Q,a,b5 end))(...)end
local function be()for i,F in ipairs(a0.firms)do if v.pick and F.id==v.pick.id then return F,i end end end
local function fj(...)return(c.F[8001]or c.cold(8001,function()return a0,v,b,a,n,be end))(...)end
function v.choose(bM)v.pick={fmt=bM};a.screen='shady'end
function v.risk(F)v.pick={id=F.id};a.screen='shady'end
local function fN(f)if f.t=='own'then return f.o.k=='m'and 3 or(f.o.k=='lot'or f.o.k=='clear')and 99 or 1 end
if f.t=='obj'then return aj.private(f.k)and 4 or 2 end
if f.t=='house'then return 5 end
if f.t=='free'or f.t=='wood'or f.t=='field'or f.t=='ruin'then return 99 end
return 2
end
function v.list(d,H)local aN,ai=Q.plan(d),{}for o=(H-1)*b0+1,G(aN.n,H*b0)do
local k=fN(aN[o])if k<99 then ai[#ai+1]={i=o,s=k,c=aN[o].c or 0,k=aN[o].k or 0}end
end
table.sort(ai,function(m,L)if m.s~=L.s then return m.s<L.s end;if m.k~=L.k then return m.k<L.k end;if m.c~=L.c then return m.c>L.c end;return m.i<L.i end)return ai
end
local function a4(...)return(c.F[8002]or c.cold(8002,function()return b,Q,a end))(...)end
local function fk(...)return(c.F[8003]or c.cold(8003,function()return v,b,Q,a,n,a4 end))(...)end
function v.show(d,H)Q.cid=d;a.open('wards',H or 1)end
c.reg('ward',{reset=function()v.pick,dR=nil,{}end,screens={wards=fk,shady=fj}})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ap=a.L,a.roll
local n,ag,u,aK=a.World,a.Hero,a.Scene,a.Week
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local am={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local q={l={}}local g={}a.Serv=g
g.KIND=am
function g.list()return q.l end
local function bW(x,f)return(ap(x.c*13+x.k*7,861+a.year*12+a.current(),4)+f*(x.c%2==0 and 1 or 3))%4 end
local function dU(x)local i=0;for J,w in ipairs(q.l)do if w~=x and w.k==x.k and w.c~=x.c then i=i+1 end end;return i end
function g.cost(x)return y(am[x.k][2]*0.6*x.v)end
function g.week(...)return(c.F[8004]or c.cold(8004,function()return ag,am,a,n,r,G,dU,y,bW end))(...)end
function g.open(...)return(c.F[8005]or c.cold(8005,function()return c,am,b,q,D,a,n end))(...)end
function g.stand(...)return(c.F[8006]or c.cold(8006,function()return c,am,b,D,a,n,aK,G,t,bW end))(...)end
local function cy()return q.l[q.who or 1]end
local function fZ(i)local x=cy();if x then x.r=K(x.r+i,5,100)end end
u.ext.hrep=function(J,I)fZ(I);return b(false,'The good name of the house ')..(I>0 and'+'or'')..I..'.'end
u.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return u end)local dc={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function ax(h,af)if not h.alive then return end
local ah=0
for e=#q.l,1,-1 do local x=q.l[e]local m,L=g.week(x);x.last=m-L;ah=ah+m-L
x.same=(x.was==x.o)and G(5,(x.same or 0)+0.5)or 0;x.was=x.o
local cG=bW(x,x.o)x.r=K(x.r+({-2,0,1,2})[cG+1],5,(n.S(a.hero)==x.c or x.m)and 100 or s(45,x.r-2))if x.m and x.r<80 and r(3)==1 then local aB=1;for f=2,4 do if bW(x,f)>bW(x,aB)then aB=f end end;if r(3)>1 then x.o=aB end end
end
if ah>250 then ah=ah-y((ah-250)*0.35)end
q.sum=ah
if ah>=0 then h.cash=h.cash+ah;if af and ah>0 then af.earned=(af.earned or 0)+ah end
else
local aM=-ah
if h.cash>=aM then h.cash=h.cash-aM
else h.cash=0;local z=1;for e,x in ipairs(q.l)do if(x.last or 0)<(q.l[z].last or 0)then z=e end end
local x=table.remove(q.l,z);local k=D(am[x.k][1])..', '..n.title(n.Cities()[x.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),k);if af then af.stopReason=k end end
end
if a.noEvents or u.q[1]or t()<(q.next or 0)then return end
for e,x in ipairs(q.l)do if x.c==n.S(a.hero)and r(4)==1 then q.who=e;q.next=t()+28;u.push(dc[r(#dc)],{c=x.c});return end end
end
local function fc(...)return(c.F[8007]or c.cold(8007,function()return am,b,g,q,D,a,n end))(...)end
local function aq(...)return(c.F[8008]or c.cold(8008,function()return c,am,b,g,q,D,a,n,fc,dU,y end))(...)end
c.reg('serv',{reset=function()q={l={}}end,week_end=ax,extra=function()return q end,setExtra=function(w)q=w or{};q.l=q.l or{}end,deal_cards=function(ao)ao[#ao+1]={#q.l>0 and b(false,'Houses: ')..#q.l..b(false,' · week ')..a.dollars(q.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()q.i,q.far=nil,nil;a.open('serv',#q.l>0 and 1 or 2)end}end,
screens={serv=aq},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,as,ak,ag,aj,aE=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local B={next=120};a.Foe=B
local ey={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function q()return B.e or ey end
local eE={law={{false,'constable'},{false,'detective'},{false,'chief of police'},{false,'judge'}},
trade={{false,'shop assistant'},{false,'shopkeeper'},{false,'owner of three stores'},{false,'owner of factories'}},power={{false,'town hall clerk'},{false,'head of a town hall department'},{false,'deputy mayor'},{false,'deputy in the capital'}},
street={{false,'pickpocket'},{false,'bouncer'},{false,'gang leader'},{false,'night master of the town'}},}local et={{false,'Arkady'},{false,'Victor'},{false,'Herman'},{false,'Zakhar'},{false,'Mark'},{false,'Roman'},{false,'Simon'},{false,'Edward'}}
local eS={{false,'Alla'},{false,'Victoria'},{false,'Zinaida'},{false,'Inga'},{false,'Margaret'},{false,'Raisa'},{false,'Stella'},{false,'Eleonora'}}local function ce(bn,aY)if aY==nil then aY=r(3)==1 end
bn=bn or aj.mayor({originId=400+r(900)}):match('%S+$')or'Орлов'
return D((aY and eS or et)[r(8)])..' '..(aY and a.Family and a.Family.surname(bn,true)or bn),aY
end
B.somebody=ce
function B.title(j)j=j or q();return D(eE[j.p][j.r])end
function B.age(j)return a.year-(j or q()).by end
function B.alive()return B.e and not B.e.st end
local function e0(k)return(k:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function cT(k)local j=B.e;if not j then return end;j.hist[#j.hist+1]={a.year,k};if#j.hist>6 then table.remove(j.hist,1)end end
local function aS(i)local j=q();j.h=K(j.h+i,0,100);return i<0 and b(false,'The feud is cooling.')or b(false,'The feud grows.')end
u.ext.hate=function(J,I)return aS(I)end
local function aM(h,i)if h.cash<i then a.err=b(false,'Not enough money: ')..a.dollars(i);return true end end
local function cv(h,bl,bR)return s(bR,G(y(h.cash*bl),50000))end
local function aV(o,bJ)return r(100)<=K(bJ+((a.person.stats or{})[o]or 5)*6,8,92)end
local function be()for J,F in ipairs(a.Biz and a.Biz.firms or{})do if not F.illegal and not F.conserved then return F end end end
local function bL(i)local p=n.S(a.hero);if p then ak.addFame(p,i)end end
local eR={post={false,'You got the post {he|she} had waited years for.'},till={false,'You saw {him|her} take money from a till and did not keep silent.'},
share={false,'You demanded a share of the stolen money. {He|She} remembered that.'},cards={false,'You took everything {he|she} had at a card table.'},
truth={false,'Your evidence sent {him|her} behind bars.'},lie={false,'You lied in court, and nobody answered for the brother\'s death.'},shop={false,'Your business ruined {his|her} shop.'},
love={false,'You are with the person {he|she} loved.'},blood={false,'The feud was inherited.'},}local function cP(m,h,x,aP,bn,bS)local p=n.S(a.hero)or a.person.home
B.e={n=m.n,f=m.f and true or false,by=a.year-K(ag.age(a.person)-4+r(9),17,60),p=h,r=bS or 1,h=x,why=aP,b=t(),d=0,c=p,hist={}}B.next=t()+150+r(120)a.Past.add(b(false,'An enemy made: ')..m.n..'.',true)return b(false,'You have made an enemy who will grow along with you: Affairs, Enemy.')
end
B.make=cP
local function fo(m)local p=aE.addContact(m.n,b(false,'an old acquaintance'),n.S(a.hero)or 1,35);B.next=t()+300+r(200);return p.name..b(false,' is now among your contacts.')end
u.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return B,b,u,a,cv,r,bL,be,fo,cP,s,G,t,ce,aV end)local function fA(h,i)i=G(s(0,h.cash),i);h.cash=h.cash-i;return b(false,'You lost ')..a.dollars(i)..'.'end
u.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return B,ag,b,_,as,ak,q,u,a,n,cv,K,r,bL,be,R,aS,fA,s,G,aM,t,y,aV end)function B.burn()local F=be();if F then F.cond=s(1,F.cond-3);return end
local x=a.Items.ownedHome[n.S(a.hero)or 0];if x then x.cond=s(1,(x.cond or 8)-3)end
end
function B.gone(f7)local j=B.e;if not j then return end;j.st=f7;j.end_=t();B.next=t()+1500+r(1200)end
function B.peace(...)return(c.F[8009]or c.cold(8009,function()return B,aE,b,a,n,s,t end))(...)end
local function ar(e,m)local j=q();m=m or{};m.n,m.f,m.c=m.n or j.n,m.f==nil and j.f or m.f,n.S(a.hero);return u.push(e,m)end
local function cS(bl,bR)local i=cv(a.person,bl,bR);return{m=a.dollars(i),v=i}end
function B.meet()local ae={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ae[#ae+1]='fo_post';ae[#ae+1]='fo_post'end
if be()then ae[#ae+1]='fo_shop';ae[#ae+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ae[#ae+1]='fo_love'end
local i,F=ce()if u.push(ae[r(#ae)],{n=i,f=F,c=n.S(a.hero)})then B.next=t()+260+r(200)end
end
function B.options(...)return(c.F[8010]or c.cold(8010,function()return ak,q,a,n,be end))(...)end
function B.act()local j,h=B.e,a.person
B.next=t()+280+r(220)-j.h
local b7;for o,e in ipairs(a.Family and a.Family.kids or{})do if not j.kin and a.Family.kidAge(e)>=19 and not e.away then b7=o end end
if b7 and r(3)==1 then j.kin=1;return ar('fo_kin',{m=a.Family.kids[b7].n,k=b7})end
if j.h<=18 then return ar('fo_peace')end
if j.r==4 and j.h>=60 and t()-j.b>=4000 and not j.fin then j.fin=1;j.used={};return ar('fo_end')end
if j.weak then j.weak=nil;return ar('fo_down',cS(0.08,12))end
local ae,bo={},j.used or{};j.used=bo
for J,e in ipairs(B.options())do if(bo[e]or 0)<3 then ae[#ae+1]=e end end
if not ae[1]then j.used={};B.next=t()+700+r(400);return ar(j.h>=50 and'fo_end'or'fo_peace')end
local e=ae[r(#ae)]bo[e]=(bo[e]or 0)+1;j.last=e;cT(D(u.defs[e].t))
local w=(e=='fo_fine'or e=='fo_permit')and cS(0.03,8)or e=='fo_master'and cS(0.05,20)or nil
return ar(e,w)end
local function ax(h)local d=n.S(a.hero)if not h.alive or a.noEvents or not d or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local j=B.e
if B.heir and t()>=B.heir[3]and not B.alive()then
local x=B.heir;B.heir=nil;local i,F=ce(x[1]:match('%S+$'),false)cP({n=i,f=F},x[2],45,'blood',nil,2);B.e.by=a.year-26
ar('fo_news',{m=B.title()});return
end
if not j or j.st then
if j and(j.st=='peace'or j.st=='kin')and t()>=(B.ally or 0)and r(4)==1 then B.ally=t()+700+r(500);ar('fo_ally');return end
if t()>=B.next and ag.age(h)>=18 and ag.age(h)<68 then B.meet()end
return
end
if(j.away or 0)>t()or(j.quiet or 0)>t()then return end
local p=a.Mayor and a.Mayor.camp
if p and p.cid==d and j.p=='power'and j.voted~=p.day then j.voted=p.day;ar('fo_vote');return end
if j.news then j.news=nil;if ar('fo_news',{m=B.title()})then return end end
if t()>=B.next and n.C(a.hero)==(n.Cities()[j.c]or{}).country then B.act()end
end
local function gr()local j=B.e
if not j or j.st=='dead'or j.st=='shot'then return end
local m=B.age(j)if m>58 and r(100)<=(m-57)*1.3 then local fm=not j.st;B.gone('dead');a.Past.add(b(false,'The old enemy has died: ')..j.n..'.',true);if fm then ar('fo_dead',{m=B.title(j)})end;return end
if j.st or(j.away or 0)>t()then return end
if j.r<4 and r(100)<=30 then j.r=j.r+1;if j.r>(j.top or 1)then j.top=j.r;j.news=1 end;a.log(b(false,'Enemy'),j.n..b(false,': now ')..B.title(j)..'.');cT(b(false,'A new post: ')..B.title(j))
elseif r(100)<=12 then j.weak=1;j.r=s(1,j.r-1)end
j.h=s(0,j.h-1)end
local cQ=_.mercy
function _.mercy(M)local i,aP=cQ(M);local j=B.e
if j and j.p=='law'and j.r>=3 and j.st~='dead'and j.st~='shot'and(n.Cities()[j.c]or{}).country==M.country then i=j.st and i+12 or(j.away or 0)<=t()and y(i*0.6)or i end
return i,aP
end
local function aX()return s(12,y(a.person.cash*0.02))*q().r end
B.DO={{{false,'Invite to a talk'},function(j)return K(38+a.person.stats[5]*5-R(j.h/2),5,90)end,nil,function(h,j,Z)return Z and b(false,'You talked until closing time. Nobody shouted.')..' '..aS(-16)or b(false,'The first ten minutes went well.')..' '..aS(5)end},
{{false,'Dig for dirt'},function()return K(40+a.person.stats[4]*5,20,92)end,aX,function(h,j,Z)local i=Z and 18+r(14)or 4;j.d=G(100,j.d+i);return(Z and b(false,'A person with a memory and an account book was found.')or b(false,'Nothing but gossip.'))..b(false,' Dirt +')..i..'.'end},
{{false,'Give the dirt to the papers'},function()return 100 end,nil,function(h,j)j.d=j.d-40;j.r=s(1,j.r-1);bL(4);return b(false,'The whole town read it aloud. Your enemy lost the post.')..' '..aS(14)end,40},
{{false,'Show the dirt and demand quiet'},function(j)return K(50+j.d/3,20,90)end,nil,function(h,j,Z)if Z then j.quiet=t()+730;return b(false,'You will be left alone for two years.')end;j.d=j.d-20;return b(false,'The folder was torn from your hands.')..' '..aS(10)end,40},
{{false,'Take the folder to the prosecutor'},function(j)return K(30+R(j.d/2),20,85)end,nil,function(h,j,Z)j.d=0;if Z then j.away=t()+1095;j.r=s(1,j.r-2);a.Past.add(b(false,'The enemy got three years: ')..j.n..'.',true);return b(false,'Three years in prison, to come out angrier.')..' '..aS(20)end;return b(false,'The folder was lost between two desks.')..' '..aS(15)end,80},
{{false,'Hire some thugs'},function(j)return K((as.sneak(52))-j.r*4,10,85)end,aX,function(h,j,Z)if Z then j.r=s(1,j.r-1);return b(false,'Windows, teeth and reputation. Repairs will take long.')..' '..aS(20)end;_.openCase(n.S(a.hero)or 1,b(false,'Threats and extortion'),80,60,7);return b(false,'The thugs gave your name before they were asked. There will be a trial.')..' '..aS(12)end},
}function B.ready()return B.alive()and t()-(q().did or-99)>=28 end
function B.doit(...)return(c.F[8011]or c.cold(8011,function()return c,B,b,D,a,n,r,aM,cT,t end))(...)end
local function a5(j)return j.st=='dead'and b(false,'in the grave')or j.st=='shot'and b(false,'stayed on the bridge')or j.st=='kin'and b(false,'a relative now')or j.st and b(false,'a friend now')
or(j.away or 0)>t()and b(false,'in prison')or(j.quiet or 0)>t()and b(false,'lying low')or j.h>=75 and b(false,'hates you')or j.h>=45 and b(false,'has not forgiven')or j.h>=20 and b(false,'looks askance')or b(false,'has almost cooled')end
local function aq(...)return(c.F[8012]or c.cold(8012,function()return B,b,u,D,a,eR,e0,R,s,a5,t,y end))(...)end
c.reg('foe',{reset=function()B.e,B.next,B.heir,B.ally,B.say=nil,90+r(160),nil,nil,nil end,week_end=ax,year_end=gr,extra=function()return{e=B.e,n=B.next,h=B.heir,a=B.ally}end,
setExtra=function(w)B.e,B.next,B.heir,B.ally,B.say=w.e,w.n or t()+120,w.h,w.a,nil;if B.e then B.e.hist=B.e.hist or{}end end,deal_cards=function(ao)local j=B.e;if j then ao[#ao+1]={b(false,'Enemy: ')..j.n..' · '..a5(j),function()B.say=nil;a.screen='foe'end}end end,
screens={foe=aq},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ak,ag,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local r=u.dice
local function t()return a.elapsed or 0 end
local V={due={},next=150,sown={},n=0};a.Echo=V
local function aV(o,bJ)return r(100)<=K(bJ+((a.person.stats or{})[o]or 5)*6,8,92)end
local function aM(h,i)if h.cash<i then a.err=b(false,'Not enough money: ')..a.dollars(i);return true end end
local function bl(h,cW,bR)return s(bR,G(y(h.cash*cW),60000))end
local function fq(h,i)h.cash=h.cash+i;return a.dollars(i)end
local function bL(i)local p=n.S(a.hero);if p then ak.addFame(p,i)end end
local function fW(e)local S=a.Jobs.current;if not S then return''end
S.basePay=s(4,y((S.basePay or S.weeklyPay)*e));S.weeklyPay=s(4,a.Jobs.effectivePay(a.person,S.basePay,S.craftId or 3))return b(false,'Your pay is now ')..a.dollars(S.weeklyPay)..b(false,' a week.')end
local function fQ(m,cZ,cC,gl)aE.addContact(m.n,b(cZ,cC),n.S(a.hero)or 1,gl or 40);return m.n..b(false,' is now among your contacts.')end
local function e1(cZ,cC,cF,bK,b4)_.openCase(n.S(a.hero)or 1,b(cZ,cC),cF,bK,b4 or 14);return b(false,'There will be a trial.')end
local c3={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}V.BACK=c3
function V.remember(X,aw,F)local L=c3[X]if not L or#V.due>=24 then return false end
for J,j in ipairs(V.due)do if j.k==L[1]then return false end end
if V.sown[L[1]]then return false end
if L[4]~=nil then F=L[4]end
if not aw or F==nil or L[4]~=nil then aw,F=a.Foe.somebody(nil,F)end
local C=L[2]+r(L[3]-L[2]+1)-1
V.due[#V.due+1]={k=L[1],d=t()+C*365+r(300),y=a.year,n=aw,f=F and true or false,j=L.job and 1 or nil}return true
end
local e4=u.choose
function u.choose(o)local j=u.q[1]local Z=e4(o)if Z and j then
j.i=o;V.remember(j.k..o,type(j.a.n)=='string'and j.a.n~=''and j.a.f~=nil and j.a.n or nil,j.a.f)
if a.Habit then a.Habit.scene(j,o)end
end
return Z
end
u.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',201,function()return V,ag,b,_,u,a,e1,r,bL,fq,s,G,aM,fQ,fW,y,bl,aV end)local eK={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function ax(h)local d=n.S(a.hero)if not h.alive or a.noEvents or not d or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local p=a.Mayor and a.Mayor.camp
if p and V.voted~=p.day then
V.voted=p.day
local q=a.Street and a.Street.get and a.Street.get()local ae={}if(a.Mayor.took or 0)>0 then ae[#ae+1]='ec_ledger'end
if q and(q.rep or 0)>=6 or h.traits and h.traits.record then ae[#ae+1]='ec_theft'end
if ae[1]then local i,F=a.Foe.somebody();if u.push(ae[r(#ae)],{n=i,f=F,c=d})then return end end
end
for o,j in ipairs(V.due)do
if t()>=j.d then
if j.j and not a.Jobs.current then j.d=t()+180;j.w=(j.w or 0)+1;if j.w>12 then table.remove(V.due,o)end;return end
V.f=j.f
if u.push(j.k,{n=j.n,f=j.f,c=d,m=tostring(j.y)})then
table.remove(V.due,o);V.sown[j.k]=1;V.n=V.n+1
a.Past.add(u.say(u.defs[j.k].t,{})..b(false,': back came the year ')..j.y..b(false,'.'),true)end
return
end
end
if V.doc and t()>=(V.docDay or 0)then
V.docDay=t()+365
if h.health<85 or(h.illness or 0)>0 then h.illness=0;ag.heal(h,20);a.log(b(false,'Health'),V.doc..b(false,' called you in, examined and cured you. Free of charge.'))end
end
if t()>=V.next then
V.next=t()+260+r(300)local dq,ae=ag.age(h),{}for J,k in ipairs(eK)do if not V.sown[k[1]]and dq>=k[2]and dq<=k[3]then ae[#ae+1]=k[1]end end
local e=ae[1]and ae[r(#ae)]if e then local i,F=a.Foe.somebody();if u.push(e,{n=i,f=F,c=d})then V.sown[e]=1 end end
end
end
c.reg('echo',{reset=function()V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted={},80+r(200),{},0,nil,nil,nil end,week_end=ax,extra=function()return{d=V.due,n=V.next,s=V.sown,k=V.n,o=V.doc,p=V.docDay,v=V.voted}end,setExtra=function(w)V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted=w.d or{},w.n or t()+100,w.s or{},w.k or 0,w.o,w.p,w.v end,
})
end
do
local a=c.V
local G,s,y,K=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,u,ag,a7=a.World,a.Scene,a.Hero,a.Jobs
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local E={on={},seen={},no={},lines={}};a.Habit=E
local eQ=3
local ba={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for e=2,13 do ba['fc_'..e]=2 end
for J,e in ipairs(u.names())do if e:match('^q_')or e:match('^d_')then ba[e]=ba[e]or 2 end end
E.ROUTINE=ba
local eT={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function X(j)return j.k=='trip_offer'and'trip_offer:'..j.a.k or j.k=='trip_end'and'trip_end:'..(j.a.g or 1)or j.k end
local function az(k)E.lines[#E.lines+1]={t(),k};if#E.lines>8 then table.remove(E.lines,1)end end
local function bx(k)return(k:gsub(' · .*$',''))end
function E.did(e,o,aO,bh,gf)if E.off or E.no[e]or E.on[e]then return false end
local k=E.seen[e]if k and k[1]==o then k[2]=k[2]+1 else k={o,1};E.seen[e]=k end
if k[2]<(gf or eQ)then return false end
E.on[e]={o,aO,bx(bh)};E.seen[e]=nil;a.dirty=true
return true
end
local dj={false,'From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}local function d3(j,o)return ba[j.k]and not(j.k=='hand_call'and o==1)and not(j.k:match('^care_')and o==#u.options(j))end
function E.scene(j,o)if E.busy or not d3(j,o)then return end
local f=u.options(j)[o]if E.did(X(j),o,u.say(u.defs[j.k].t,j.a),f and u.say(f[1],j.a)or'',ba[j.k])then j.r=j.r..'\n'..D(dj)end
end
function E.button(j,C)if E.off or not j.i or not d3(j,j.i)or E.on[X(j)]then return end
local e,k=X(j),u.options(j)[j.i]if not k then return end
a.btn(8,G(C,640),464,54,b(false,'Always decide this way, do not ask'),function()c.tx(function()E.no[e]=nil;E.on[e]={j.i,u.say(u.defs[j.k].t,j.a),bx(u.say(k[1],j.a))};E.seen[e]=nil;j.r=j.r..'\n'..D(dj);return true end)
end)end
function E.trip(...)return(c.F[8013]or c.cold(8013,function()return ag,a7,b,a,n,K,r,s,y end))(...)end
local ar=u.push
local function f3(...)return(c.F[8014]or c.cold(8014,function()return E,u,a,az end))(...)end
function u.push(e,m)local x=not E.off and ba[e]and E.on[X({k=e,a=m or{}})]if not x or E.busy then return ar(e,m)end
local i=#u.q
if not ar(e,m)then return false end
local j=u.q[i+1]if not j then return true end
if e=='trip_offer'and x[1]<=2 then local k=E.trip(j.a,x[1]==2);if k then table.remove(u.q,i+1);az(k);a.log(b(false,'Business trip'),k)end
else table.remove(u.q,i+1);if not f3(j,x)then table.insert(u.q,i+1,j)end end
return true
end
local f5=a7.workShift
function a7.workShift(gd)local m,L=f5(gd)local aa=a7.pendingEvent
if aa then
aa.key='shift:'..(a7.lastEventIdx or 0)local x=not E.off and E.on[aa.key];local f=x and aa.opts[x[1]]if f then
local cD=a.err
if f[2]then f[2]()end
a7.pendingEvent=nil;a.err=cD;az(aa.title..': '..a.lower(x[3]))end
end
return m,L
end
local f_=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bN)local aa=a7.pendingEvent
if aa and aa.key then for o,f in ipairs(aa.opts)do if f[2]==bN and bN then
if E.did(aa.key,o,aa.title,f[1]:gsub(' %(.*$',''))then az(aa.title..b(false,': settles itself from now on'))end
end end end
return f_(bN)end
local f6=a.Events.spawn
function a.Events.spawn(aA,d)local aa=f6(aA,d)local x=not E.off and E.on['world:'..aA]
if x and a.Events.pending==aa and aa then
local e=a.Events.KINDS[aA];local f=e.o[x[1]];local cD=a.err
if f and f[2]and f[2](a.person,{cid=aa.cid or aa.seen or n.S(a.hero)or 1,left=aa.left})==false then f=e.o[#e.o];if f[2]then f=nil end;x={0,'',f and D(f[1])or''}elseif f then f={f[1]}end
if f and(not f[2]or f[2](a.person,{cid=aa.cid or aa.seen or n.S(a.hero)or 1,left=aa.left})~=false)then a.Events.pending=nil;az(D(e.t)..': '..a.lower(x[3]))end
a.err=cD
end
return aa
end
function E.world(aA,o)if not eT[aA]then return end
local e=a.Events.KINDS[aA]
if E.did('world:'..aA,o,D(e.t),(D(e.o[o][1]):gsub(' %(.*$','')))then az(D(e.t)..b(false,': settles itself from now on'))end
end
function E.friend(d1,o,bh)local k=b(false,'A friend asks')..': '..D(a.Social.ASKS[d1])
if E.did('friend:'..d1,o,k,(bh:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then az(k..b(false,': settles itself from now on'))end
end
function E.settleFriend()local W=a.Social.pendingReq;local x=not E.off and W and E.on['friend:'..W.tpl]
if not x then return false end
local aw=W.name
if not a.Social.settle(x[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
az(aw..', '..D(a.Social.ASKS[W.tpl])..': '..a.lower(x[3]));return true
end
function E.line()local k={}for J,w in ipairs(E.lines)do if t()-w[1]<=8 then k[#k+1]=w[2]end end
E.lines={}return k[1]and b(false,'As usual. ')..table.concat(k,'; ')..'.'or nil
end
local function ai()local at={};for e,x in pairs(E.on)do at[#at+1]={e,x}end;table.sort(at,function(m,L)return m[1]<L[1]end);return at end
local function aq(...)return(c.F[8015]or c.cold(8015,function()return c,E,b,a,ai end))(...)end
c.reg('habit',{reset=function()E.on,E.seen,E.no,E.lines,E.busy,E.off={},{},{},{},nil,nil end,extra=function()return{o=E.on,s=E.seen,n=E.no,x=E.off and 1 or nil}end,setExtra=function(w)E.on,E.seen,E.no,E.lines=w.o or{},w.s or{},w.n or{},{};E.off=w.x==1 or nil end,
deal_cards=function(ao)local i=#ai();if i>0 or E.off then ao[#ao+1]={E.off and b(false,'Habits are off')or b(false,'Habits: settled for you · ')..i,a.go('habits')}end end,screens={habits=aq},})
end
do
local a=c.V
local R,G,s,y,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ak,ag,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local r=u.dice
local function D(I)return b(I[1],I[2])end
local function t()return a.elapsed or 0 end
local v={past={}};a.Dream=v
local function q()return v.s end
function v.on()local k=v.s;return k and not k.st and k or nil end
local function aB(h)local L=0;for J,I in pairs(h.crafts or{})do L=s(L,I)end;return L end
local function fR()local i=0;for J,p in ipairs(aE.contacts)do if(p.trust or 0)>=35 then i=i+1 end end;return i end
function v.towns()local i=0;for J,A in ipairs(n.Cities())do if not A.ghost then i=i+1 end end;return i end
local ed={fund=function(k,i)return b(false,'Saved for the dream'),k.fund,i,true end,fame=function(k,i)return b(false,'Fame in ')..n.title(n.Cities()[k.home]),s(0,ak.getFame(k.home)),i end,
pals=function(J,i)return b(false,'Contacts with trust 35+'),fR(),i end,craft=function(J,i)return b(false,'Your best craft'),aB(a.person),i end,fight=function(J,i)return b(false,'Fighting skill'),ag.craftLevel(a.person,24),i end,
wins=function(J,i)return b(false,'Wins in the ring'),a.Ring.get().w,i end,seen=function(J,i)return b(false,'Settlements seen'),#aE.visitedCityIds(),G(i,s(2,R(v.towns()*i/18)))end,here=function(k)return b(false,'Be in ')..n.title(n.Cities()[k.c]),n.S(a.hero)==k.c and 1 or 0,1 end,
home=function(k)return b(false,'Be in ')..n.title(n.Cities()[k.home]),n.S(a.hero)==k.home and 1 or 0,1 end,fit=function(J,i)return b(false,'Health'),y(a.person.health),i end,days=function(k,i)return b(false,'Days gone by'),G(i,t()-k.since),i end,
}local bY={{id='th',t={false,'A theatre of my own'},x={false,'Two hundred seats, a red curtain and a town that is no longer bored. It takes money, people and a name.'},cost=2500,
w={false,'Rehearse with the company'},b={{false,'Play right in the square'},5},ch={{{false,'A barn with a curtain'},{false,'The company rehearses in a barn. {n} plays the king, the goat and the weather.'},{{'pals',3},{'fund',80}}},
{{false,'Permission'},{false,'The town hall asks why a town needs a theatre when it has a bath house. People must know you.'},{{'fame',25},{'fund',220}}},{{false,'Walls'},{false,'The foundation is laid. Now every week eats bricks and money.'},{{'fund',1600}}},
{{false,'Opening night'},{false,'The hall is ready, the tickets are printed. For three days {n} has failed to remember the name of the hero {he|she} plays.'},{{'fund',600},{'home',1}}}}},
{id='br',t={false,'Find my brother'},x={false,'You were parted at a station when you were seven. You have half a photograph and a name. It takes travel and patience.'},cost=190,
w={false,'Write to archives and orphanages'},b={{false,'Ask around at stations'},5},ch={{{false,'Half a photograph'},{false,'There is a photographer\'s stamp on the back. The town can be read, the year cannot. Your brother\'s name is {n}.'},{{'here',1}}},
{{false,'The orphanage book'},{false,'A page is torn out of the orphanage book. The watchman remembers where the boys were taken.'},{{'fund',40},{'here',1}}},{{false,'Another surname'},{false,'Your brother was adopted and renamed. You are now looking not for a name but for a scar over an eyebrow.'},{{'pals',4},{'fund',60}}},
{{false,'The last address'},{false,'You have a street and a house. For three weeks you have not dared to buy the ticket.'},{{'fund',90},{'here',1}}}}},{id='ch',t={false,'Become champion'},x={false,'The belt you saw in a window as a child. The body will not wait: after forty-two it is too late.'},cost=330,last=42,
w={false,'Run in the mornings and hit the bag'},b={{false,'Spar with someone stronger'},2},ch={{{false,'A cellar with a bag'},{false,'The coach is called {n}. {He|She} looked at your hands and sighed.'},{{'fight',25},{'fund',20}}},
{{false,'First wins'},{false,'Your name is at the bottom of the posters, in small print. It should be at the top.'},{{'wins',5},{'fight',40}}},{{false,'The big hall'},{false,'A man in an expensive coat has come for you. The opponents are real now.'},{{'wins',14},{'fund',110}}},
{{false,'The belt'},{false,'The fight is set. Twelve rounds, a full house and the belt in a glass case.'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={false,'Win back grandfather\'s house'},x={false,'The house with a turret was taken for a debt that never existed. It takes papers, money and stubbornness.'},cost=1350,
w={false,'Dig through old papers'},b={{false,'Go to the owner and ask outright'},5},ch={{{false,'A key without a door'},{false,'You have your grandfather\'s key. The lock was changed; the owner is called {n}.'},{{'fund',50},{'home',1}}},
{{false,'The receipt'},{false,'The debt was paid. Two people remember it, and neither likes courts.'},{{'pals',4},{'fund',150}}},{{false,'The buyout'},{false,'{n} agrees to sell, at a price as if the turret were gold.'},{{'fund',900}}},
{{false,'Roof and stove'},{false,'The house is yours, and it leaks. The pigeons refuse to leave.'},{{'fund',250},{'home',1}}}}},{id='ex',t={false,'A name on the map'},x={false,'There is a blank spot on the map. A mountain stands there that nobody has reached. It takes legs, health and equipment.'},cost=1250,
w={false,'Study maps and walk in the hills'},b={{false,'A winter march travelling light'},2},ch={{{false,'A blank spot'},{false,'The guide is called {n}. {He|She} has been there and speaks of it unwillingly.'},{{'seen',5},{'fund',60}}},
{{false,'Equipment'},{false,'Tents, ropes, rusks and two violins. Nobody admits to the second violin.'},{{'fund',390},{'fit',60}}},{{false,'The first attempt'},{false,'The weather will stop you, everybody knows that. The point is to see where.'},{{'seen',12},{'craft',35}}},
{{false,'The summit'},{false,'Six hundred metres are left that are on no map.'},{{'fund',800},{'fit',75}}}}},{id='fo',t={false,'Plant a forest'},x={false,'Outside the town lies a waste where nothing has grown for forty years. It takes hardly any money, but it takes years.'},cost=90,
w={false,'Plant and water'},b={{false,'Call the whole town to plant'},5},ch={{{false,'A hundred saplings'},{false,'The forester, {n}, gave you saplings and advice: "Do not talk to them in front of goats."'},{{'fund',10},{'home',1}}},
{{false,'The first winter'},{false,'Half of them froze. The other half pretend to have frozen.'},{{'days',300},{'fund',30}}},{{false,'Taller than a man'},{false,'The first woodpecker came. It inspected the work, knocked and stayed.'},{{'days',900},{'pals',3}}},
{{false,'Shade'},{false,'People walk in the forest and call it "ours". At the edge stands a peg with a plot number.'},{{'fame',15},{'days',900},{'fund',50}}}}},}v.LIST=bY
local function aC(k)k=k or q();return k and bY[k.k]end
function v.title(k)local H=aC(k);return H and D(H.t)end
function v.conds()local k,at,al=v.on(),{},true
if not k then return at,false end
for J,p in ipairs(aC(k).ch[k.ch][3])do local ay,m,L,ad=ed[p[1]](k,p[2]);at[#at+1]={ay,m,L,ad};if m<L then al=false end end
return at,al
end
local function fp(h,j,m)local k=q();local at=''if j.fund then k.fund=s(0,k.fund+j.fund);at=at..(j.fund>0 and'+'or'-')..a.dollars(math.abs(j.fund))..b(false,' in the dream fund. ')end
if j.cut then k.cut=j.cut end
local W={};for e,I in pairs(j)do if e~='fund'and e~='cut'then W[e]=I end end
return at..u.fx(h,W,m)end
local dT
local function d2(X,A,w,fM)local f={}for o,l in ipairs(fM)do
local W=l[2]f[o]={l[1],function(h,m)local k=q();if not k then return''end
local Z=W[1]==0 or r(100)<=K(W[2]+(h.stats[W[1]]or 5)*6,8,92)k.q=K(k.q+(Z and W[3]or W[4]),0,100)
local f1=u.say((Z or not l[4])and l[3]or l[4],m)local j=Z and W[5]or W[6]return f1..(j and' '..fp(h,j,m)or'')..' '..dT()end}end
u.add({[X]={must=true,t=A,x=w,o=f}})end
u.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:?',202,function()return d2 end)
u.later('dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:? dr_fo4:?',203,function()return d2 end)local c8={
th={{false,'The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'},{false,'The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'},{false,'There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'}},
br={{false,'Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'},{false,'You write to each other once a month. You are learning to be family slowly, like a foreign language.'},{false,'He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'}},
ch={{false,'The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'},{false,'The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'},{false,'The belt is yours. Your photograph is in that very window now, and a boy stands before it.'}},
ho={{false,'The turret came down in the first autumn. You live in what is left, and the key fits nothing.'},{false,'The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'},{false,'A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'}},
ex={{false,'The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'},{false,'A brook with your name appeared on the map. It is small, but it flows into a real river.'},{false,'On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'}},
fo={{false,'The warehouse was built. One tree was left at the gate, and the lorries go round it without knowing why.'},{false,'It is a small forest, ten minutes to walk through. Everybody takes an hour.'},{false,'The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'}},
}local c6={{false,'Not as it was dreamed'},{false,'Almost as it was dreamed'},{false,'The dream came true'}}for bf,j in pairs(c8)do for ab=1,3 do
u.add({['dr_'..bf..'_'..ab]={must=true,quiet=true,t=c6[ab],x=j[ab],o=ab==1 and{
{{false,'It was worth trying all the same'},{stress=-10,mood=4},{false,'You said it aloud, and it began to sound true.'}},{{false,'Dream of nothing more'},{mood=-15,stress=-15},{false,'That night you dreamed that it was not so.'}}}or{
{{false,'Celebrate with everybody'},{mood=20,stress=-20,trust=8,satiety=20},{false,'They left towards morning. You stayed and looked for a long time.'}},{{false,'Be alone with it'},{mood=14,stress=-30},{false,'Quiet. So that is how it sounds.'}}}}})
end end
function v.another()if v.s and v.s.st and t()-(v.s.end_ or 0)>=365 then v.past[#v.past+1]={v.s.k,v.s.st};v.s=nil;return true end end
local function dD(...)return(c.F[8016]or c.cold(8016,function()return v,aE,b,ak,q,u,a,aC,t end))(...)end
function dT()local k=q()local fP=k.need or 0
k.fund=s(0,k.fund-fP);k.need=nil
if k.ch>=4 then dD();return b(false,'The last chapter is closed.')end
k.ch,k.pr,k.rest,k.since=k.ch+1,0,t()+(aC(k).last and 200+r(250)or 450+r(600)),t()
if aC(k).id=='br'then k.c=v.far(k.c)end
return b(false,'The chapter is closed. Next: "')..D(aC(k).ch[k.ch][1])..b(false,'".')end
function v.far(cH)local ai,gb={},n.Cities()[cH]for d,A in ipairs(n.Cities())do if d~=cH and not A.ghost and A.country==gb.country then ai[#ai+1]=d end end
return ai[1]and ai[r(#ai)]or cH
end
function v.start(e)local cL=n.S(a.hero)or a.person.home
local i,F=a.Foe.somebody(nil,(e~=2)and r(2)==1);if e==2 then i=i:match('^%S+')end
v.s={k=e,ch=1,pr=0,fund=0,q=50,n=i,f=F and true or false,home=cL,c=cL,since=t(),rest=0,did=-99}
if e==2 then v.s.c=v.far(cL)end
v.say=nil
a.Past.add(b(false,'A dream was born: ')..v.title()..'.',true)a.log(b(false,'The dream'),v.title()..'.')end
function v.work(...)return(c.F[8017]or c.cold(8017,function()return c,v,b,a,aC,r,s,G,t end))(...)end
function v.odds()local H=aC();return K(28+(a.person.stats[H.b[2]]or 5)*6,10,90)end
function v.save(i)local k,h=v.on(),a.person
i=G(i,h.cash);if not k or i<=0 then return false end
return c.tx(function()h.cash=h.cash-i;k.fund=k.fund+i;return true end)
end
function v.drop()local k,h=v.on(),a.person;if not k then return end
c.tx(function()h.cash=h.cash+k.fund;k.fund=0;h.mood=s(0,(h.mood or 60)-10);a.Past.add(b(false,'A dream was given up: ')..v.title()..'.',true);v.s=nil;v.free=t()+365;return true end)
a.screen='deals'end
u.later('dr_ask dr_dust:must',204,function()return v,b,u,a,s,G,t end)local function ax(h)local k=v.on()
if not h.alive then return end
if v.s and(v.s.st or 0)>1 then h.stress=s(0,(h.stress or 0)-(v.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not k then
if not v.s and not v.asked and not a.noEvents and ag.age(h)>=17 and t()>=60 and not u.q[1]and n.S(a.hero)then v.asked=1;u.push('dr_ask',{})end
return
end
if k.auto and h.energy>=40 then v.work(1,true)end
if u.q[1]or not n.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local dN=aC(k).last
if dN and ag.age(h)>dN then k.q=s(0,k.q-40);k.ch=4;a.log(b(false,'The dream'),b(false,'The time has passed.'));dD();return end
if t()-k.since>1825+(k.ch==1 and 365 or 0)then u.push('dr_dust',{m=v.title()});return end
if k.pr>=100 and t()>=k.rest then v.ripe()end
end
function v.ripe()local k=v.on();if not k or k.pr<100 then return false end
local J,al=v.conds();if not al then return false end
local i=0;for J,p in ipairs(aC(k).ch[k.ch][3])do if p[1]=='fund'then i=p[2]end end
k.need=i
return u.push('dr_'..aC(k).id..k.ch,{n=k.n,f=k.f,c=aC(k).id=='br'and k.c or k.home})end
function v.heir()if v.s and(v.s.st or v.s.k==2)then v.s=nil;v.asked=nil end;v.past,v.free={},nil;if v.s then v.s.did=-99;v.s.since=t()end end
local function aT(...)return(c.F[8018]or c.cold(8018,function()return c,v,bY,ag,b,D,a,t end))(...)end
local function aq(...)return(c.F[8019]or c.cold(8019,function()return c,v,c6,c8,b,u,D,a,n,aC,R,s,t,aT end))(...)end
c.reg('dream',{reset=function()v.s,v.asked,v.free,v.say,v.past=nil,nil,nil,nil,{}end,week_end=ax,extra=function()return{s=v.s,a=v.asked,f=v.free,p=v.past}end,setExtra=function(w)v.s,v.asked,v.free,v.past,v.say=w.s,w.a,w.f,w.p or{},nil end,
deal_cards=function(ao)local k=v.s
table.insert(ao,G(#ao+1,3),{k and b(false,'Dream: ')..v.title()..(k.st and''or b(false,' · chapter ')..k.ch)or b(false,'The big dream: choose'),function()v.say=nil;a.screen='dream'end})end,
screens={dream=aq},})local a4=a.Story.epitaphLine
function a.Story.epitaphLine()local m,k=a4(),v.s
for J,l in ipairs(v.past)do m=(m and m..' 'or'')..b(false,'The dream "')..D(bY[l[1]].t)..(l[2]==3 and b(false,'" came true.')or l[2]==2 and b(false,'" half came true.')or b(false,'" did not come true.'))end
if not k then return m end
local L=b(false,'The dream "')..v.title()..(k.st==3 and b(false,'" came true.')or k.st==2 and b(false,'" half came true.')or k.st and b(false,'" did not come true.')or b(false,'" stopped at chapter ')..k.ch..'.')
return m and m..' '..L or L
end
end

end