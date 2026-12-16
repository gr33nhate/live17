local z=L17
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,al,ad,J,P,aa=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Social
local j={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
a.Talk=j
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function aU(m)return tostring(m or''):match('^%S+')or''end
local function C()return a.elapsed or 0 end
local a0={winter=function(h)return h.m==12 or h.m<=2 end,summer=function(h)return h.m>=6 and h.m<=8 end,autumn=function(h)return h.m>=9 and h.m<=11 end,spring=function(h)return h.m>=3 and h.m<=5 end,
cold=function(h)return h.heat<=-8 end,hot=function(h)return h.heat>=30 end,evening=function(h)return(a.hour or 8)>=18 end,morning=function(h)return(a.hour or 8)<11 end,job=function(h)return h.job end,idle=function(h)return not h.job end,boss=function(h)return a.Biz and a.Biz.firms and#a.Biz.firms>0 end,mayor=function(h)return a.Politics and a.Politics.mayorCid==h.npc.cid end,
ill=function(h)return(h.p.illness or 0)>0 end,tired=function(h)return h.p.energy<30 end,rich=function(h)return h.p.cash>=800 end,poor=function(h)return h.p.cash<12 end,family=function()return a.Family and a.Family.p end,kids=function()return a.Family and#a.Family.kids>0 end,alone=function()return not(a.Family and a.Family.p)end,
plant=function(h)return h.t.now>0 end,small=function(h)return h.t.class==1 end,large=function(h)return h.t.class>=3 end,crisis=function(h)return h.eco<0.95 end,boom=function(h)return h.eco>1.05 end,old=function(h)return h.npc.age>=50 end,young=function(h)return h.npc.age<32 end,friend=function(h)return h.npc.trust>=55 end,new=function(h)return h.npc.trust<15 end,warm=function(h)return h.npc.trust>=30 end,
jail=function(h)return J.trait(h.p,'record')end,elder=function(h)return J.age(h.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(h)return h.npc.slot<=2 and h.job end,}local bs={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
{{false,'"On business or just so? If just so, sit down. Standing we only quarrel."'},'new'},{{false,'Nods, but the handshake takes a while: the hand is wiped first.'},'new'},
{{false,'"Not from here, the shoes tell. Ours would be soaked by now."'},'new'},{{false,'"Ah, {h}! We were just talking of you. Do not worry, good things."'},'warm'},
{{false,'"{h}, come in! The kettle has just changed its mind about cooling."'},'friend'},{{false,'Waves from afar and nearly knocks off a hat.'},'friend'},
{{false,'"Sit down, {h}. We can be silent too. Silence with you is never dull."'},'friend'},{{false,'"You again! I mean, I am glad. It just slipped out."'},'warm'},
{{false,'"Good day. Unless somebody proves otherwise."'}},{{false,'"You are just in time. A minute ago I was busy, and in a minute I will be."'}},
{{false,'"Have a seat. This chair hardly rocks."'}},{{false,'"Hello, hello. How is life? Briefly, it is my lunch."'}},{{false,'"Shut the door, the warmth will escape! Firewood knows its worth these days."'},'cold'},
{{false,'"Hot. The shade on the square has been taken since six."'},'hot'},{{false,'"You are early. The town still pretends to sleep."'},'morning'},{{false,'"Good evening. It was a long day, let us not stretch it with business."'},'evening'},
{{false,'"You are pale. Go to bed, and I will wipe the chair later, no offence."'},'ill'},{{false,'"You look worn out. When did you sleep? Yesterday does not count."'},'tired'},
{{false,'"The mayor in person. Shall I stand up or will this do?"'},'mayor'},{{false,'"Oh, the boss! Your people say you count everything. Have you counted us?"'},'boss'},
{{false,'"No luck with work? It will come. Every town has a hole a person fits."'},'idle'},{{false,'"The shift is over and we are still here. This must be friendship."'},'colleague'},
{{false,'"How are the little ones? Mine ate soap at that age. They grew up clean."'},'kids'},{{false,'"It has been snowing for three days. Soon it will start going back."'},'winter'},
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local bz={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
{{false,'"A good tool is half the master. People look for the other half all their lives."'},nil,2},{{false,'"The boss said: do it as for yourself. I did. Now he wants it as for people."'}},
{{false,'"The main thing is not to hurry. Only lunch hurries here."'},nil,2},{{false,'"Work is not a wolf, true. A wolf rests sometimes."'}},
{{false,'"They say the plant ("{p}") is hiring. Go in the morning: by night the manager is kind but forgets why."'},'plant'},{{false,'"A recommendation weighs more than two diplomas. I put them on the scales."'},'idle'},
{{false,'"Without a job mornings are the worst: everybody goes somewhere and you are merely dressed."'},'idle'},{{false,'"Do not drive the crew. A tired man does the job twice: badly and again."'},'boss'},
{{false,'"The foreman walks about with an abacus again. Something will be cut by Friday."'},'colleague'},{{false,'"The other shift argued who was less tired. The winner fell asleep standing."'},'colleague'},
{{false,'"In a slump you hold on to a job like a handrail. All are shaken, those on one leg fall."'},'crisis'},{{false,'"There are so many orders that refusing is a pleasure. A pity it never lasts."'},'boom'},
{{false,'"Learn while you are paid. Later learning costs more, and those who can are paid anyway."'},'old'},{{false,'"I would go to {w}, they pay more. But they ask more as well."'},'young'},
{{false,'"Thirty years in the trade. The hands remember all, the head only the main thing: where the glasses are."'},'old'},{{false,'Shows a callus and tells its biography.'},nil,3},
{{false,'"I do it. It works. What is there to tell."'},nil,4},},town={{{false,'"Mayor {m} promises to pave the streets. They are waiting politely, without hope."'}},
{{false,'"{c} is small: sneeze at the market and they bless you at the station."'},'small'},{{false,'"In a big city everybody hurries. I once walked slowly and was taken for a monument."'},'large'},
{{false,'"The plant hoots at six. The roosters took offence and moved to seven."'},'plant'},{{false,'"We have everything: a school, a bathhouse and an argument which matters more."'}},
{{false,'"The shop on the square gives short weight fairly: the same to everybody."'}},{{false,'"There used to be a bog here. Now it is Bog Street. Progress is plain."'},'old'},
{{false,'"The town hall has a new door. The old one creaked and you could hear who left unhappy."'},nil,6},{{false,'"To understand {c}, stand in the morning bread queue. But do not argue."'}},
{{false,'"{w}? We have been there. Good food, bad pavement, and people the other way round."'}},{{false,'"The shops get new goods every month. The good things go by the tenth, the rest lie with dignity."'}},
{{false,'"Everything is getting dearer. Even free advice has grown longer."'},'crisis'},{{false,'"The town is growing. Yesterday I got lost on my way home and felt proud."'},'boom'},
{{false,'"No offence to the mayor, but the lamp by my house shines for its own people only."'},'mayor'},{{false,'"It is good here in summer. In winter too, but that takes skill."'},'summer'},
{{false,'"In autumn we have two roads: the washed-out one and the detour."'},'autumn'},{{false,'"Not a bad town. Quiet." That was a long speech.'},nil,4},
{{false,'Draws a town plan on a napkin, and half the houses are "where my aunt lived".'},nil,3},},gossip={{{false,'"They say {o} is saving for something big. A house or an escape."'}},
{{false,'"{o} mentioned you yesterday. With respect. I was surprised and remembered it."'},'warm'},{{false,'"Mayor {m} has a new hat. It is awkward to ask who paid, so everybody asks."'}},
{{false,'"The chemist and the baker are not speaking. Since then the syrups are bitter and the buns dry."'}},{{false,'"{o} gets letters from {w}. Thick ones. Love or bills, the weight is the same."'}},
{{false,'"The watchman saw a ghost. It asked for a light. Now they argue whose ghost it is."'}},{{false,'"The music teacher sold her piano. The neighbours would have chipped in earlier had they known."'}},
{{false,'"I do not like gossip. So listen once and carefully."'},nil,6},{{false,'"The postman knows everything and is silent. I know less, but I share."'},nil,3},
{{false,'"They say you have money. I said it was a lie. You are welcome."'},'rich'},{{false,'"They say you have been inside. I said: whoever sat has sat enough and walks."'},'jail'},
{{false,'"Elections soon. You can tell candidates by clean shoes and a sudden love of children."'}},{{false,'"{o} sold a cow and the cow came back. Now it is for the lawyers."'},'small'},
{{false,'"Two buckets of paint are missing at the plant. But the director has a green fence now."'},'plant'},},complain={{{false,'"I understand. I wish I had your troubles. No, wait, at least I know my own."'}},
{{false,'Listens without a word and at the end silently moves the sugar towards you.'},nil,4},{{false,'"It is nothing. The year before last was worse, and we had dinner even then."'},'old'},
{{false,'"Hold on. Nothing worse than Monday has been invented, and look how many we have survived."'}},{{false,'"Do you know what helps? Sleep, and prove nothing to anybody for three days."'},'tired'},
{{false,'"Money will come. It likes those who do not cry over it in public."'},'poor'},{{false,'"Now you are one of us. Visitors praise the place, locals complain."'}},
{{false,'You complained for twenty minutes. Then you were complained to for twenty. A draw.'},nil,3},{{false,'"It will get easier. Not at once, but by the way, when you forget to check."'}},
{{false,'"You need treatment, not talk. Talk when you are well."'},'ill'},},praise={{{false,'"Oh, come on", and straightens the collar.'}},
{{false,'"Really? Say it again in front of my boss."'}},{{false,'"Thank you. Nobody has said such a thing since I had a tooth out without a sound."'}},
{{false,'Blushes, drops a spoon, picks it up and drops it again.'}},{{false,'"Do you say it to everybody or am I the first today?" But the pleasure shows.'}},
{{false,'"Hands like hands." But now shows them from both sides.'},nil,2},{{false,'"At last a person with eyes!"'},nil,5},{{false,'"I will remember. I have about six such words, enough for the winter."'}},
},}local aH={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local bt={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local bv={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local bA={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local bw={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local b4={0,18,32,46,60}local az={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
{{false,'"{o} wants me as a partner: breeding ducks. Shall I agree?"'},{{{false,'Agree, ducks never let you down'},4,{false,'A week later two ducks live in the hall. You are given an egg.'},{satiety=4,mood=3},'15'},{{false,'Count the feed first'},5,{false,'Counts. Turns pale. Thanks you.'},{craft={11,1}},'24'},{{false,'Never take partners'},1,{false,'"You live sadly. But perhaps well fed."'},nil,'4','15'}}},
{{false,'"Lend me an umbrella? I will return it when the rain is over. Or the umbrella."'},{{{false,'Take it'},7,{false,'The umbrella came back three days later, drier than before.'},nil,'12'},{{false,'Let me walk you home'},6,{false,'You both got soaked but finished the talk.'},{energy=-4,mood=5},'35'},{{false,'I need it myself'},-2,{false,'"Fair." Walks off into the rain beautifully and with reproach.'},nil,'4'}}},
{{false,'"What do you think, is {m} an honest mayor?"'},{{{false,'As honest as the budget allows'},5,{false,'Laughs and looks around.'},nil,'56'},{{false,'Steals like everybody'},2,{false,'"Hush! Our walls are thin and the ears are thick."'},{stress=2},'3','4'},{{false,'I do not discuss politics'},2,{false,'"Wise. Dull, but wise."'},nil,'24'}}},
{{false,'"I have a spare theatre ticket. A sad play, but a good buffet."'},{{{false,'I am coming!'},7,{false,'You both wept: you over the play, your friend over the prices.'},{mood=8,energy=-6,stress=-5},'15'},{{false,'I would go to the buffet and straight home'},5,{false,'So you did. The barmaid knows the ending.'},{satiety=12,mood=5},'35'},{{false,'I do not like theatre'},0,{false,'"And it seems to feel the same."'}}}},
{{false,'"My son wants to leave school for the factory. What shall I tell him?"'},{{{false,'Let him finish, the factory will wait'},6,{false,'A month later the son solves problems aloud and the whole house knows fractions.'},nil,'14'},{{false,'Let him try, hands are wiser'},4,{false,'Your friend ponders: "My father said so too. He was wrong, though."'},nil,'2'},{{false,'None of my business'},-3,{false,'"True. I was not asking about business."'}}}},
{{false,'"I have written a poem. Four lines. Shall I read it?"'},{{{false,'Do read it!'},6,{false,'There was only one rhyme, but a sincere one.'},{mood=4},'1345'},{{false,'Let me read it myself'},4,{false,'The handwriting saved the poem: unreadable but pretty.'},nil,'4'},{{false,'Anything but poems'},-4,{false,'The sheet is folded in four and vanishes for ever.'},nil,'2','15'}}},
{{false,'"I have lost my purse. Have you seen it? Brown, with a hole."'},{{{false,'Help to look'},8,{false,'The purse was in the bread bin. Why is not discussed.'},{energy=-6},'126'},{{false,'Give $2 for bread'},8,{false,'Takes it, blushes and writes the debt on the wall.'},{cash=-2},'1'},{{false,'No, I have not'},1,{false,'"With a hole, I say. Perhaps it left by itself."'}}}},
{{false,'"Tell me, why do you do it all? Get up, run, count."'},{{{false,'I want something to remain'},6,{false,'A long silence. "A good answer. I will steal it."'},{mood=3},'124'},{{false,'A habit'},4,{false,'"There! The heart does the same."'},nil,'26'},{{false,'I wonder myself'},5,{false,'You go on wondering together. Not easier, but merrier.'},{stress=-6},'35'}}},
{{false,'"Will you help me carry a wardrobe? It is small. On the second floor it will be big."'},{{{false,'Let us carry it'},9,{false,'The wardrobe arrived. The stairs suffered morally.'},{energy=-14,mood=3},'25'},{{false,'Let us hire a porter for $3'},6,{false,'The porter lifted it with one hand and looked at you both.'},{cash=-3},'6'},{{false,'My back aches'},-2,{false,'"So does the wardrobe\'s." Carries it alone.'}}}},
{{false,'"Is it true you are after a rich match? The town is arguing."'},{{{false,'I am looking for a wise heart'},5,{false,'By tomorrow the street knows. Three hearts are already offended.'},{mood=2},'16'},{{false,'I am fine as I am'},4,{false,'"They all say so. And then buy a second cup."'},nil,'4'},{{false,'Is that an offer?'},3,{false,'Coughs, laughs, coughs again.'},{mood=5},'35','4'}},'alone'},
{{false,'"You are a boss. What is the price of a conscience now?"'},{{{false,'Not for sale'},6,{false,'"We will remember." And indeed remembers.'},nil,'124'},{{false,'Low demand, I keep it for myself'},5,{false,'Laughs, and half the street repeats it.'},{mood=3},'356'},{{false,'You mean wages? Let us talk'},7,{false,'It was a useful talk. You learned where it hurts.'},{stress=3},'26'}},'boss'},
{{false,'"If you became mayor, what would you start with?"'},{{{false,'With street lamps'},5,{false,'"It is dark here, right. You have my vote."'},{fame=1},'126'},{{false,'With myself: a pay rise'},4,{false,'"At last an honest one!"'},{mood=3},'35'},{{false,'God forbid'},3,{false,'"Those are the ones we need. A pity they never agree."'},nil,'4'}}},
{{false,'"Doctors say quit smoking, the wife says quit doctors. Whom shall I obey?"'},{{{false,'The doctors'},4,{false,'"I was afraid you would say that." Puts out the cigarette.'},{craft={12,1}},'2'},{{false,'The wife: she is closer'},5,{false,'"And louder", your friend agrees.'},nil,'135'},{{false,'Both, in turn'},4,{false,'Health on even days, family on odd ones. A system.'},nil,'6'}}},
{{false,'"A game of draughts? For interest. The interest is half a dollar."'},{{{false,'Play to win'},3,{false,'The game took an hour. Both sides declared victory.'},{mood=5,energy=-3},'246'},{{false,'Let them win'},6,{false,'The victory is so sweet that you are given tea.'},{satiety=5},'135'},{{false,'I do not gamble'},1,{false,'"Draughts? Gambling?" Even the draughts take offence.'}}}},
{{false,'"They say the winter will be cold. Have you stocked firewood?"'},{{{false,'I have, I can share'},8,{false,'By evening you have less wood and more friends.'},{cash=-2},'12'},{{false,'I hope I will not freeze'},2,{false,'"Hope burns worse than birch." Gives you two logs.'},{mood=3},'35'},{{false,'I will go where it is warm'},2,{false,'"Send us a lemon."'}}},'autumn'},
{{false,'"I have decided to quit. Tomorrow. Or to take up running. Which is scarier?"'},{{{false,'Do not quit without savings'},5,{false,'Counts the savings. The savings look back. Running it is.'},nil,'24'},{{false,'Quit, you live once'},4,{false,'A week later at the same place, but with a proud look.'},nil,'15'},{{false,'Shall we run together?'},7,{false,'You ran as far as the bakery. And walked back.'},{energy=-8,health=1,satiety=6},'35'}}},
{{false,'"Guess how old I am."'},{{{false,'Take off ten years'},6,{false,'"You are a terrible liar. Come more often."'},nil,'1356'},{{false,'Say it as it is'},2,{false,'"Right." The room gets a degree colder.'},nil,'24'},{{false,'I am no judge'},3,{false,'"A wise answer. So you are married."'}}}},
{{false,'"What would you save from a burning house?"'},{{{false,'People, then papers'},5,{false,'"Right. I would save the jam and regret it all my life."'},nil,'126'},{{false,'The fire'},5,{false,'Thinks all evening. Says goodbye thoughtfully.'},{mood=2},'45'},{{false,'Money'},2,{false,'"And here is an honest man."'},nil,'6','1'}}},
{{false,'"I dreamt of you. You were selling me my own cat."'},{{{false,'And for how much?'},5,{false,'"Dear. I bargained till morning and got no sleep."'},{mood=4},'356'},{{false,'I am sorry'},4,{false,'"Never mind. The cat was pleased."'},nil,'14'},{{false,'Dreams mean money'},3,{false,'"Whose?"'},nil,'2'}}},
{{false,'"I hear it is hard for you. Take a couple of dollars, pay back some day."'},{{{false,'Take it with thanks'},2,{false,'"Just do not tell my mother."'},{cash=3,mood=2}},{{false,'Refuse'},6,{false,'"Proud. Then at least eat." And puts down a plate.'},{satiety=25},'24'},{{false,'I will work it off'},7,{false,'You chopped the wood. The dollars are honest.'},{cash=3,energy=-12},'2'}},'poor'},
{{false,'"Children ask where money comes from. What do you tell yours?"'},{{{false,'From work'},4,{false,'"So do I. They do not believe it: daddy works, but there is no money."'},nil,'2'},{{false,'From patience'},5,{false,'"I will write it down. I have patience but no interest on it."'},nil,'14'},{{false,'From Father Christmas'},5,{false,'"And who are the taxes from?"'},{mood=4},'35'}},'kids'},
}local bx={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}j.LIKE=bx
local b5={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local b2={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function at(i)return i.cid..':'..i.name end
function j.temper(i)return i.tr or 1 end
function j.moodOf(i)local F=V(i.cid*31+#i.name*7+i.slot,C()+77,10);return F<=3 and 1 or F<=7 and 2 or F<=8 and 3 or 4 end
local function a6(i)local l=u.Cities()[i.cid]
local aF=al.econState and al.econState(l)return{npc=i,p=a.person,t=l,m=a.current(),heat=a.heat(a.hero),job=a.Jobs and a.Jobs.current,eco=aF and aF.mult or 1}end
local function bQ(l)local bG,o=nil,1e9
local h,g=u.xy(l.cells[1])for T,U in ipairs(u.Cities())do
if U~=l and not U.ghost and U.cells[1]then local v,y=u.xy(U.cells[1]);local p=math.abs(v-h)+math.abs(y-g)+V(T,C()+3,4);if p<o then bG,o=U,p end end
end
return bG
end
function j.fill(B,i)local t,l=G(B),u.Cities()[i.cid]if t:find('{o}',1,true)then
local U
for H,p in ipairs(aa.townPeople(i.cid))do if p.name~=i.name and(not U or N(2)==1)then U=p end end
j.other=U and U.name
t=t:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(v,y)return'{o} '..(U and U.fem and y or v)end):gsub('{o}',(U and aU(U.name)or b(false,'A neighbour')))
end
if t:find('{w}',1,true)then local U=bQ(l);t=t:gsub('{w}',U and u.title(U)or b(false,'Faraway'))end
t=t:gsub('{h}',aU(a.person.name)):gsub('{m}',(al.mayor(l):gsub('%%',''))):gsub('{r}',J.craftName(i.craftId)):gsub('{p}',l.items and l.items[1]and u.product(l,1)or'')
return P.say({t,t},{f=i.fem,c=i.cid})end
local function ax(cl,i,cx)local h,an,a5=a6(i),{},{}for H,p in ipairs(cl)do
local B=type(p[1])=='table'and p[1]or p
local w=B~=p and p[2]if not(w and not a0[w](h))and not(B~=p and p[3]and p[3]~=cx)then
local E=B[1]or B[2]local M=#E*131+(E:byte(8)or 0)*7+(E:byte(-9)or 0)+(E:byte(14)or 0)local ar=false
for H,t in ipairs(j.seen)do if t==M then ar=true;break end end
a5[#a5+1]={B,M}if not ar then an[#an+1]={B,M};if w or(B~=p and p[3])then an[#an+1]=an[#an]end end
end
end
local s=#an>0 and an or a5
if#s==0 then return''end
local c=s[N(#s)]j.seen[#j.seen+1]=c[2]if#j.seen>60 then table.remove(j.seen,1)end
return j.fill(c[1],i)end
j.pick=ax
function j.advice(i)local d,h,l=a.person,a6(i),u.Cities()[i.cid]
local s={}local function ag(cn,b8)s[#s+1]={cn,b8}end
if(d.illness or 0)>0 then ag('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(d.stress or 0)>60 then ag('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if d.energy<30 then ag('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not h.job then ag('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if h.m>=9 and a.Items and not a.Items.hasItem(17)and h.heat<12 then ag('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if d.housing=='none'then ag('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if d.cash>600 and not a0.boss(h)then ag('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if h.job and(d.tenure or 0)>=0 and not d.hasRec then ag('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local c=a.Goods.tip(i.cid);if c then ag(c,c)end end
local E=bQ(l)if E then
local aw=I((al.meanWeeklyWage(E)or 20)*(al.econState(E).mult or 1))ag('«В городе '..E.ru..' платят около $'..aw..' в неделю. '..(E.now>0 and'Делают там: '..a.lower(u.product(E,1))..'».'or'Заводов нет, зато тихо».'),'"In '..E.en..' they pay about $'..aw..' a week."')
if V(i.slot,C(),2)==1 then ad.record(E.id,'jobs',b(false,'about $')..aw..b(false,' a week'),i.name,false)end
end
local p=s[(C()+i.slot+#j.seen)%#s+1]j.seen[#j.seen+1]=-C()if#j.seen>60 then table.remove(j.seen,1)end
return b(p[1],p[2])end
function j.open(i)i.tr=i.tr or 1
aa.selectedNpc=i
j.ask,j.said,j.list=nil,nil,nil
j.line=ax(bs,i,i.tr)a.err=nil;a.screen='talk_npc'end
aa.openTalk=j.open
z.mods.social.openTalk=j.open
local function aG(d,ci,cu)d.mood=K((d.mood or 60)+ci,0,100);d.stress=K((d.stress or 0)+cu,0,100)end
local function cf(i,m)local w=ad.addContact(i.name,i.role,i.cid,0);w.trust=K((w.trust or 14)-m,0,100)end
function j.say(i,ac)
local d=a.person
if d.energy<4 then a.err=b(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
d.energy=O(0,d.energy-3)local as,aq=i.tr,j.moodOf(i)local R=bx[ac][as]
local f=at(i)if j.last[f]==ac and R>0 then R=R-1 end
j.last[f]=ac
if ac=='complain'and aq==4 then R=3 elseif aq==4 and R>1 then R=R-1 elseif aq==1 and R==1 then R=2 end
local am=({[0]=-2,4,7,10})[R]j.said=nil
if ac=='joke'then
local S=N(100)<=30+(d.stats[5]or 5)*4+R*9+(a.Goods and a.Goods.bonus('joke')or 0)j.said=ax(bt,i)j.line=ax(S and bv or bA,i)am=S and 6+R*2 or(aq==4 or R==1)and-2 or 1
aG(d,S and 7 or-2,S and-6 or 2)elseif ac=='life'then
local m=j.known[f]or 0
if m<5 and i.trust>=b4[m+1]and(R>0 or i.trust>=25)then
local bW=bw[m+1]j.known[f]=m+1
j.line=j.fill(bW[(V(i.cid*7+i.slot,40+m,#bW))],i)am=9
elseif m>=5 then j.line=b(false,'You know this life almost by heart. It is still pleasant to listen.');am=4
else j.line=ax(aH.life,i);am=m==0 and 1 or 2 end
aG(d,3,-3)elseif ac=='advice'then j.line=j.advice(i);aG(d,2,-2)elseif R==0 then j.line=ax(aH[ac],i);aG(d,-1,1)else
local bR=ac=='gossip'and a.Events and a.Events.news
if bR and N(4)==1 then j.line=b(false,'"Heard? ')..bR..b(false,'"')else j.line=ax(bz[ac],i,as)end
if ac=='complain'then aG(d,2,-9)else aG(d,4,-3)end
end
if am<0 then cf(i,-am)else
local H,ao=aa.bond(i,I(am*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not ao then a.err=b(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if ac=='gossip'and R>0 and j.other and N(8)==1 then
for H,w in ipairs(ad.contacts)do if w.name==j.other and w.cid==i.cid then w.trust=O(0,(w.trust or 14)-3);j.said=b(false,'Word reached the person you discussed: ')..aU(w.name)..b(false,' -3 trust.')end end
end
j.other=nil
if N(5)<=2 and j.askDay[f]~=C()then j.askDay[f]=C();j.question(i)end
return am
end
function j.question(i,m)local h,s=a6(i),{}for T,p in ipairs(az)do
if not p[3]or a0[p[3]](h)then local ar;for H,t in ipairs(j.seen)do ar=ar or t==100000+T end;if not ar then s[#s+1]=T end end
end
if m==nil and#s==0 then return end
local T=m or s[N(#s)]j.seen[#j.seen+1]=100000+T
if#j.seen>60 then table.remove(j.seen,1)end
j.ask=T;j.askText=j.fill(az[T][1],i)end
j.questions=#az
function j.answer(i,f)local p=az[j.ask or 0];local v=p and p[2][f]
if not v then return false end
local d,aK=a.person,v[4]if aK and(aK.cash or 0)<0 and d.cash<-aK.cash then a.err=b(false,'Not enough money.');return false end
return z.tx(function()local m,as=v[2],tostring(i.tr)if v[5]and v[5]:find(as,1,true)then m=m+3 end
if v[6]and v[6]:find(as,1,true)then m=m-4 end
local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)local cw=aK and P.fx(d,aK,{n=i.name,f=i.fem,c=i.cid})or''j.said=nil
j.line=j.fill(v[3],i)..' '..b(false,'Trust ')..(m>0 and'+'or'')..m..'. '..cw
j.ask=nil
return true
end)end
local function cd(i)local d=a.person
if d.energy<10 then a.err=b(false,'You need at least 10 energy.');return end
if d.learnDay==a.elapsed then a.err=b(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
d.learnDay=a.elapsed;d.energy=O(0,d.energy-7)local ch=J.gainCraft(d,i.craftId,i.trust>=55 and 3 or 2)local Z=a.Jobs and a.Jobs.current
if Z and Z.craftId==i.craftId then Z.weeklyPay=a.Jobs.effectivePay(d,Z.basePay,i.craftId)end
aa.bond(i,5)j.said=nil
j.line=J.craftName(i.craftId)..': '..(ch or J.craftLevel(d,i.craftId))..'/100. '..({b(false,'"Remember it with your hands, not your head."'),b(false,'"Again. And again. Now it is almost not a shame."'),b(false,'"Who taught you that? Oh, I did, yesterday."'),b(false,'"Spoiled it? Good. It is educational damage."')})[C()%4+1]
end
local function cg(i)local d=a.person
if d.cash<4 then a.err=b(false,'You need $4.');return end
if not a.Week.spend(60)then return end
d.cash=d.cash-4;d.satiety=K((d.satiety or 50)+32,0,100);d.mood=K((d.mood or 60)+7,0,100)local H,ao=aa.bond(i,13)
local bU=a.Items and a.Items.weeklyRoomRent(u.Cities()[i.cid])if bU then ad.record(i.cid,'rent','$'..bU..b(false,'/wk'),i.name,false)end
j.said=nil
j.line=not ao and b(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({b(false,'You ate the soup in silence and argued about the compote.'),b(false,'You shared lunch and talked about how the town lives.'),b(false,'The cutlets were of different sizes. You got the bigger one.'),b(false,'"You pay? Then a pie as well."')})[C()%3+1]
end
local function cb(i)local d=a.person
if C()-(aa.helpedDay[i.name]or-99)<14 then a.err=b(false,'This friend helped you recently. Wait a couple of weeks.');return end
z.tx(function()aa.helpedDay[i.name]=C();d.hasRec=true
if d.cash<15 then d.cash=d.cash+12 end
a.log(b(false,'Friends'),i.name..b(false,' gave a recommendation.'))j.said=nil;j.line=b(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
function j.give(i,k)local L,d=a.Goods,a.person
local f=at(i)if C()-(j.gift[f]or-99)<7 then a.err=b(false,'One present a week, or it looks like a bribe.');return false end
local R,bi=L.liking(k,i.tr)
return z.tx(function()if not L.take(k)then return false end
j.gift[f]=C()local m=R==0 and-2 or ah(18,I((5+bi^0.5*2)*(R==2 and 1.4 or 0.8)))local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)j.list,j.said=nil,nil
j.line=j.fill(R==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or R==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},i)..' '..b(false,'Trust ')..(m>0 and'+'or'')..m..'.'if a.Family and a.Family.p and a.Family.p.n==i.name and m>0 then a.Family.p.love=K(a.Family.p.love+X(m/2),0,100)end
return true
end)end
local function a8()local i,d=aa.selectedNpc,a.person
if not i or not d then a.screen='place';return end
i.trust=aa.findTrust(i.cid,i.name);i.tr=i.tr or 1
local aq=j.moodOf(i)a.header(i.name,i.age..b(false,' y · ')..i.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,i,aq==1 and 1 or aq==4 and 2 or nil)a.bold(134,72,aa.friendTier(i.trust),220,20);a.text(360,75,i.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,X(328*K(i.trust,0,100)/100),8)a.text(134,120,i.trait,332,18);a.text(134,145,b(false,'Today ')..G(b2[aq]),332,17)
a.text(134,170,i.place..b(false,' · known of their life: ')..(j.known[at(i)]or 0)..'/5',332,16)local g=210
if j.said then g=a.wrap(j.said,g,448,22,3)+4 end
if j.line then g=a.wrap(j.line,g,448,25,j.said and 4 or 6)+4 end
if j.ask then
g=a.wrap(j.askText,O(g+4,300),448,26,5)+10
for f,v in ipairs(az[j.ask][2])do a.btn(8,g,464,58,G(v[1]),function()j.answer(i,f)end);g=g+64 end
a.bottom(function()j.ask=nil end);return
end
if j.list then
local s=a.Goods.gifts()
a.bold(16,366,b(false,'What to give?'),448,20)if#s==0 then a.wrap(b(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for f=1,ah(8,#s)do local o=a.Items.def(s[f]);a.btn(8+(f-1)%2*236,396+X((f-1)/2)*58,228,52,b(o[2],o[3]),function()j.give(i,s[f])end)end
a.bottom(function()j.list=nil end);return
end
g=366
a.text(16,g-2,b(false,'Talk, half an hour:'),448,16)
for f,p in ipairs(b5)do a.btn(8+(f-1)%2*236,g+19+X((f-1)/2)*49,228,44,G(p[2]),function()j.say(i,p[1])end)end
g=g+219
local ae={{b(false,'Learn the trade'),cd},{b(false,'Lunch · $4, 1 h'),cg}}if a.Goods then ae[#ae+1]={b(false,'Give a present...'),function()j.list=true end}end
if i.trust>=55 then ae[#ae+1]={b(false,'Ask for help'),cb}end
local aA=a.Family
if aA and aA.p and aA.p.n==i.name then ae[#ae+1]={b(false,'Family'),a.go('family')}elseif aA and aA.canCourt(i)then ae[#ae+1]={b(false,'Date · 2 h, $4'),function()aA.court(i)end}end
local E=#ae>4 and 152 or 228
local bg=#ae>4 and 3 or 2
for f,v in ipairs(ae)do a.btn(8+(f-1)%bg*(E+4+(bg==2 and 4 or 0)),g+X((f-1)/bg)*49,E,44,v[1],function()v[2](i)end)end
a.bottom(function()a.open('place',3)end)end
local by={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function j.request(bj,bI)
local s=by[bj.tpl or 0]if not s or#s==0 then return bI end
local f=(#bj.name+(aa.lastReqDay or 0))%(#s+1)if f==0 then return bI end
local t=G(s[f]):gsub('{h}',aU(a.person.name)):gsub('{a}',tostring(bj.amt))return P.say({t,t},{})end
j.pools={HELLO=bs,SAY=bz,BAD=aH,JOKE=bt,LAUGH=bv,SILENCE=bA,LIFE=bw,ASK=az,REQ=by}
local function aR()j.askDay={};j.seen,j.known,j.gift,j.last,j.ask,j.line,j.said,j.list={},{},{},{},nil,nil,nil,nil end
z.reg('talk',{reset=aR,week_end=function()for f,o in pairs(j.gift)do if C()-o>30 then j.gift[f]=nil end end;j.askDay={}end,
extra=function()return{s=j.seen,k=j.known,g=j.gift}end,setExtra=function(h)aR();j.seen,j.known,j.gift=h.s or{},h.k or{},h.g or{}end,screens={talk_npc=a8},})
end
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,al,ad,J,P,D,aC=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local q={w={},sold={},line=nil}
a.Goods=q
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function C()return a.elapsed or 0 end
local function be()return a.year*12+a.current()end
local Q=D.catalog()local aB=#Q+1
local a2={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
{{false,'Smoked fish'},0.7,0.8,2,0,1,1,55,{false,'Food +38, then thirst: energy -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{false,'Oranges'},1.0,1.4,4,1870,1,2,45,{false,'Health +2, mood +4. Dear in the north'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{false,'Coffee beans'},0.2,0.3,3,0,1,2,70,{false,'Energy +16, stress +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{false,'Herbal tea'},0.1,0.2,2,0,1,1,70,{false,'Stress -9, makes you sleepy: energy -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{false,'Box of sweets'},0.4,0.8,4,1860,1,2,75,{false,'A present. Or for yourself: mood +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{false,'A tooth made itself known.'}}}},
{{false,'Pot of honey'},0.9,0.7,4,0,1,1,50,{false,'Health +3, food +10. A good present'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{false,'Bottle of wine'},1.2,1.0,5,0,1,2,65,{false,'Stress -12, mood +8, health -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{false,'Strong bitters'},0.8,0.7,3,0,1,1,70,{false,'Stress -20, health -4. Shame in the morning'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{false,'In the morning a hat and $3 were missing.'}}}},
{{false,'Tobacco and pipe'},0.2,0.3,3,0,1,1,80,{false,'Stress -10, health -3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{false,'Sturdy boots'},1.6,3.0,14,0,2,1,70,{false,'Walking 15% easier. They pinch at first'},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{false,'Warm underwear'},0.5,1.2,6,0,2,1,60,{false,'Fewer winter colds. Idle in summer'},{k='keep',n=30,made={8,9,28,29}}},{{false,'Fashionable hat'},0.3,4.0,9,0,2,2,55,{false,'Charm +10%. The wind takes it away'},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{false,'The wind tried on your hat and left in it.'}},made={9}}},
{{false,'Silk scarf'},0.1,0.2,8,0,2,2,45,{false,'Charm +6%, a welcome present'},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{false,'Umbrella'},0.6,1.5,4,0,2,1,75,{false,'Stress -1 a week. Likes to stay behind'},{k='keep',n=50,wk={stress=-1},lose={8,{false,'The umbrella stayed in somebody\'s hall. It is happier there.'}}}},
{{false,'White sun hat'},0.1,0.8,3,0,2,1,55,{false,'In the heat energy +4 a week'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{false,'Scent or cologne'},0.2,0.2,7,1860,2,2,60,{false,'Charm +12%, 10 weeks. Not everybody sneezes'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{false,'Shaving set'},0.3,0.4,5,0,2,1,65,{false,'Job interviews +2. Cuts at times'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{false,'You cut yourself hurrying to look better.'}}}},
{{false,'Guitar'},1.8,8.0,16,0,3,2,45,{false,'Mood +3 a week, good for a musician. The neighbours disagree'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{false,'The neighbours knocked in time. Then out of time.'}},made={24}}},
{{false,'Gramophone'},7.0,20.0,34,1898,3,2,45,{false,'At home: mood +4, records $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{false,'Radio set'},5.0,14.0,30,1926,3,1,55,{false,'At home: mood +3. The news: stress +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{false,'Television'},14.0,60.0,85,1951,3,2,60,{false,'At home: mood +5, energy -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{false,'Sewing machine'},9.0,25.0,38,1870,3,1,50,{false,'At home: $2.5 a week, energy -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{false,'Chess set'},0.8,1.5,6,0,3,1,55,{false,'Stress -2 a week. Losing hurts'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{false,'Mated in seven moves by the neighbour\'s child.'}},made={24}}},
{{false,'Camera'},1.1,1.6,32,1895,3,2,40,{false,'Photos: mood +2, $1 a week, film'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{false,'The camera was stolen. The thief was in the picture, but he had the picture.'}}}},
{{false,'Paraffin stove'},2.0,5.0,8,1893,3,1,65,{false,'At home: $1 a week off food. It may flare'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{false,'The stove flared up. The eyebrow will grow back.'}},made={16,15}},1975},
{{false,'Potted fig'},3.0,10.0,4,0,3,1,55,{false,'At home: mood +1. Dries up without you'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{false,'The fig shed its leaves. A draught, they say. Or you.'}}}},
{{false,'Cat in a basket'},3.2,9.0,2,0,3,1,40,{false,'Stress -3, mood +3. Eats $0.7 a week'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{false,'At three in the morning the cat remembered something important.'}},lose={1,{false,'The cat left on business and did not say when he would be back.'}}}},
{{false,'Wrist watch'},0.1,0.1,24,1905,3,2,50,{false,'Interviews +3, stress -1. Thieves like them'},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{false,'In the crowd somebody asked the time. The watch was gone.'},city=2},made={14}}},
{{false,'Fishing rod'},1.0,3.0,5,0,3,1,65,{false,'By water: food +12 a week, stress -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{false,'You caught a boot. A left one. So was the last.'}}}},
{{false,'Novel in three volumes'},1.5,2.0,5,0,4,1,70,{false,'Mood +5 for three weeks, too little sleep'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{false,'Book of jokes'},0.3,0.3,3,0,4,1,60,{false,'Jokes work more often: +20%. Stale in 12 weeks'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{false,'Accounting self-taught'},0.6,0.8,7,0,4,1,55,{false,'Accounting +1 a week, 12 weeks. Energy -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{false,'Home doctor'},0.9,1.0,8,0,4,1,55,{false,'Medicine +1, 12 weeks. You find everything in yourself'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{false,'Code of laws'},1.4,1.5,12,0,4,2,45,{false,'Law +1 a week, 14 weeks. Sends you to sleep'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{false,'Cookery book'},0.7,0.9,5,0,4,1,60,{false,'Cooking +1, food +4 a week. Experiments happen'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{false,'The soup from the new recipe had to be buried.'}}}},
{{false,'Electrician\'s manual'},0.8,1.0,9,1895,4,2,45,{false,'Electrics +1 a week, 12 weeks. Gives shocks'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{false,'You checked the chapter on voltage in person.'}},made={23}}},
{{false,'Guidebook'},0.3,0.4,3,1850,4,1,65,{false,'Tells about two towns nearby'},{k='now',fx={mood=2},guide=true}},{{false,'Dr Flock\'s mixture'},0.3,0.3,4,0,5,1,70,{false,'Health +8 or -6. The doctor has not tried it'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{false,'The mixture turned out to be paint. Good, lasting paint.'}}},1962},
{{false,'Vitamins'},0.1,0.1,6,1936,5,1,70,{false,'Health +1 a week, 6 weeks'},{k='keep',n=6,wk={health=1}}},{{false,'Cod-liver oil'},0.4,0.4,3,1840,5,1,65,{false,'Health +1, mood -2, 5 weeks'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{false,'Calming drops'},0.1,0.1,5,1860,5,1,70,{false,'Stress -25, energy -12'},{k='now',fx={stress=-25,energy=-12}}},{{false,'Pep powder'},0.1,0.1,6,1890,5,2,45,{false,'Energy +35, then health -5, stress +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{false,'Bandages and iodine'},0.3,0.6,4,1865,5,1,80,{false,'Health +5. Stings: mood -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{false,'Work gloves'},0.2,0.3,2,0,6,1,80,{false,'Manual work: stress -2 a week, 12 weeks'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{false,'Pocket torch'},0.4,0.4,6,1900,6,1,60,{false,'Fewer robberies at night'},{k='keep',n=60,safe=true,made={7}}},{{false,'Vacuum flask'},0.8,1.3,7,1907,6,1,60,{false,'In frost energy +5 a week. It breaks'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{false,'The flask tinkled inside. Those were its last words.'}},made={22,16}}},
{{false,'Bunch of flowers'},0.3,2.0,2,0,7,1,70,{false,'A present. Withers in a week'},{k='gift',n=1,g=1,like='1356',warm=true}},{{false,'Toy'},0.5,1.2,4,0,7,1,60,{false,'Children at home: closeness +6. Others may like it too'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{false,'Porcelain cup'},0.3,0.6,7,0,7,2,45,{false,'A present for friends. Fragile'},{k='gift',n=150,g=1,like='146',lose={2,{false,'The cup broke for good luck. Whose, is not clear.'}},made={17,25,16}}},
{{false,'Silver brooch'},0.1,0.1,30,0,7,2,40,{false,'A dear present. Charm +8%. Thieves notice'},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{false,'The brooch came undone. Or was undone.'},city=2},made={5}}},
{{false,'Lottery ticket'},0.0,0.0,2,1860,7,1,80,{false,'One in seven wins. Usually a neighbour'},{k='now',lottery=true,fx={}}},{{false,'Stamped gingerbread'},0.5,0.6,3,0,7,1,100,{false,'Local pride. Dearer elsewhere'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{false,'Clay whistle'},0.2,0.3,2,0,7,1,100,{false,'Local pride. The neighbours hate it'},{k='gift',n=200,g=1,like='35',here=1}},{{false,'Wheel of cheese'},1.5,1.6,5,0,7,1,100,{false,'Local pride. Food +45, and the smell'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{false,'Lace collar'},0.1,0.2,9,0,7,1,100,{false,'Local pride. Charm +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{false,'Carved box'},0.6,1.0,8,0,7,1,100,{false,'Local pride. Masters like it'},{k='gift',n=300,g=1,like='246',here=4}},
{{false,'Mountain balm'},0.4,0.4,6,0,7,1,100,{false,'Local pride. Health +4, stress -8, tipsy'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{false,'Knitted shawl'},0.5,1.2,10,0,7,1,100,{false,'Local pride. Warm in winter, charm +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{false,'Clasp knife'},0.2,0.2,7,0,7,1,100,{false,'Local pride. Commands respect'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{false,'Cloudberry jam'},0.8,0.8,4,0,7,1,100,{false,'Local pride. Mood +8, food +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{false,'Crystal ball'},1.1,1.0,12,0,7,1,100,{false,'Local pride. The future is hazy'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{false,'Your face appeared in the ball. A tired one.'}}}},
}local L,a3={},{}for H,m in ipairs(a2)do
local k=#Q+1
Q[k]={k,m[1][1],m[1][2],m[2],m[3],m[4],m[5],m[6]==1 and 1 or m[6]==5 and 7 or 3,nil,m[11]}m[10].dep,m[10].class,m[10].seen=m[6],m[7],m[8]L[k]=m[10];a3[k]=m[9]end
q.G,q.first=L,aB
local b3={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local br=#a2
a2=nil
local bZ={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function q.dep(k)return L[k]and L[k].dep or b3[k]end
local cj=D.note
function D.note(k)return a3[k]and G(a3[k])or cj(k)end
local function bc(l,c)if c.made and l.now>0 then for H,p in ipairs(l.items)do for H,r in ipairs(c.made)do if p==r then return true end end end end
end
local function bn(l)local bM=l.cells[1]
for o=1,6 do local Z=u.near and u.near(bM,o)or nil;if Z and u.W(Z)~=nil then return true,u.W(Z)==0 end;if Z and u.stream and u.stream(bM,Z)then return true end end
end
q.wet=bn
function q.stock(n,o,_)local l,c=u.Cities()[n],L[o[1]]if not l or l.ghost or a.year<o[7]or(o[10]and a.year>o[10])then return 0 end
if c.here then return n%10==c.here and 4 or 0 end
if bc(l,c)then return 6+n%4 end
if l.class<c.class then return 0 end
local bq=u.Z(l.cells[1])local aj=c.seen-(l.class==1 and 22 or l.class==2 and 6 or 0)if c.south then aj=aj+(bq==3 and 45 or bq==1 and-22 or 0)end
if c.zone and bq~=c.zone then aj=aj-40 end
if c.sea then local E,t=bn(l);aj=aj+(t and 45 or E and 10 or-35)end
if c.warm then local r=_%12;aj=aj+((r>=4 and r<=9)and 25 or-35)end
if(V(n*97+o[1]*13,5,100)+V(n*89+o[1]*7,_,100))/2>aj then return 0 end
return 1+V(n+o[1],_+9,4)+(l.class>=3 and 2 or 0)
end
local bN,cD=D.initTownState,D.unpackTownState
function q.restock(A)local _=be()if A.stock[0]==_ then return A end
local ao=bN(A.cid)for H,o in ipairs(Q)do
local k=o[1]if L[k]then A.stock[k]=q.stock(A.cid,o,_)else A.stock[k]=O(A.stock[k]or 0,ao.stock[k]or 0)end
end
A.cash=O(A.cash or 0,ao.cash);A.stock[0]=_;A.dirty=true
return A
end
function D.initTownState(n)local A=bN(n);A.stock[0]=nil;q.restock(A);A.dirty=false;return A end
z.mods.items_housing.initTownState=D.initTownState
local bi=D.localPrice
function D.localPrice(l,o)local c=L[o[1]]if not c or not l then return bi(l,o)end
local r=1
if c.here then r=l.id and l.id%10==c.here and 0.8 or 1.45
else
r=bc(l,c)and 0.65 or 1+(V((l.id or 1)*53+o[1],8,31)-16)/100
if l.class==1 and not bc(l,c)then r=r*1.12 end
if c.south then r=r*(u.Z(l.cells[1])==3 and 0.6 or u.Z(l.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then r=r*a.Events.priceMult(l,o[1])end
return O(1,I(o[6]*r))end
function q.payout(l,k)local o,c=Q[k],L[k]local d=D.localPrice(l,o)
if not c then return O(1,X(d*0.55))end
if c.here then return O(1,X(d*0.8))end
local aX=c.n and q.w[k]and K(q.w[k]/c.n,0.2,1)or 1
return O(1,X(d*(c.keepPrice and 0.75 or 0.5)*(c.keepPrice and 1 or aX)))end
function D.sell(n,k)local d,o,l=a.person,Q[k],u.Cities()[n]
if not d or not o or not l or l.ghost or not D.hasItem(k)then return false end
local A=aC.swapActiveTown(n)local aw=q.payout(l,k)if(A.cash or 0)<aw then return false,b(false,'Shop out of cash')end
return z.tx(function()if k==1 then d.rations=d.rations-1 elseif k==2 then d.meds=d.meds-1 elseif k==7 then d.tent=false
else q.take(k)end
d.cash=d.cash+aw;A.cash=A.cash-aw;A.stock[k]=(A.stock[k]or 0)+1;A.dirty=true
return true
end)end
local b6=D.buy
function D.buy(n,k,bF)local S,au=b6(n,k,bF)local c=L[k]if S and c and not bF and c.n and(D.bag[k]or 0)==1 then
q.w[k]=c.n
if c.start then P.fx(a.person,c.start,{})end
end
return S,au
end
function q.take(k)local m=D.bag[k]or 0
if m<=0 then return false end
D.bag[k]=m>1 and m-1 or nil
q.w[k]=m>1 and L[k]and L[k].n or nil
return true
end
function q.use(k)
local d,c,o=a.person,L[k],Q[k]if not c or c.k~='now'or(D.bag[k]or 0)<=0 then return false end
if c.fx.satiety and d.satiety>=96 and not c.fx.mood then a.err=b(false,'You are full.');return false end
return z.tx(function()q.take(k)local l=''if c.lottery then
local F=N(1000)local bp=F<=2 and 250 or F<=12 and 40 or F<=50 and 10 or F<=143 and 3 or 0
l=bp>0 and P.fx(d,{cash=bp,mood=bp>=10 and 12 or 5},{})..b(false,' The number matched!')or P.fx(d,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[N(3)]
else
l=P.fx(d,c.fx,{})if c.risk and N(100)<=c.risk[1]then l=l..' '..P.fx(d,c.risk[2],{})..' '..G(c.risk[3])end
if c.kids and a.Family then local m=0;for H,f in ipairs(a.Family.atHome())do f.bond=K(f.bond+c.kids,0,100);m=m+1 end;if m>0 then l=l..b(false,' The children are delighted.')end end
if c.guide then
local s,h,g={},u.xy(a.hero)for T,w in ipairs(u.Cities())do if not w.ghost and w.cells[1]and w.cells[1]~=a.hero and not ad.visited[T]then local v,y=u.xy(w.cells[1]);s[#s+1]={math.abs(v-h)+math.abs(y-g),T}end end
table.sort(s,function(v,y)return v[1]==y[1]and v[2]<y[2]or v[1]<y[1]end)
for f=1,ah(2,#s)do
local w=u.Cities()[s[f][2]]ad.record(s[f][2],'jobs',b(false,'about $')..I((al.meanWeeklyWage(w)or 20)*(al.econState(w).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)ad.record(s[f][2],'rent','$'..D.weeklyRoomRent(w)..b(false,'/wk'),b(false,'guidebook'),false)
l=l..(f==1 and b(false,' Noted: ')or', ')..u.title(w)end
if#s>0 then l=l..'.'end
end
end
q.line=b(o[2],o[3])..'. '..l
a.err=q.line
return true
end)end
local function cB(k,aO)if(D.bag[k]or 0)>0 then return'bag'end
if L[k].home and aO and(aO[k]or 0)>0 then return'home'end
end
local function ce()local w,d=u.S(a.hero),a.person
if not w or d.housing=='none'or d.homeCid~=w then return nil end
local A=aC.activeTownId==w and aC.activeTownData or aC.swapActiveTown(w)return A and A.locker
end
function q.bonus(aM)local m=0
for k,p in pairs(D.bag)do if p>0 and L[k]then m=m+(L[k][aM]or 0)end end
return ah(m,30)end
function q.has(aM)for k,p in pairs(D.bag)do if p>0 and L[k]and L[k][aM]then return true end end return false end
function q.liking(k,as)local c=L[k]return c.like and c.like:find(tostring(as),1,true)and 2 or(k+as)%5==0 and 0 or 1,Q[k][6]
end
function q.gifts()local s={};for k,p in pairs(D.bag)do if p>0 and L[k]and L[k].g then s[#s+1]=k end end;table.sort(s,function(v,y)return Q[v][6]==Q[y][6]and v<y or Q[v][6]>Q[y][6]end);return s end
function q.tip(n)local l=u.Cities()[n]
for H,o in ipairs(Q)do
local c=L[o[1]]if c and c.here==n%10 then return b(false,'"Take our own: '..a.lower(o[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local cC={}function q.week(d,bO)local aO,Y,aJ=ce(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local l=u.city(a.hero)local bL,r=a.heat(a.hero),a.current()local Z=a.Jobs and a.Jobs.current
for k=aB,#Q do
local c=L[k]
local bE=c.k~='now'and cB(k,aO)if bE then
local ck=not(c.hot and bL<24)and not(c.cold and bL>0)and not(c.hands and not(Z and(Z.load or 1)>=2))and not(c.water and not(l and bn(l)))and not(c.home and not aO)if ck then
for f,B in pairs(c.wk or{})do Y[f]=Y[f]+B end
if c.craft and(c.craft[2]<=2 or C()%(c.craft[2]*7)<7)then aJ[#aJ+1]=c.craft[1]end
if c.bad and N(100)<=c.bad[1]then P.fx(d,c.bad[2],{});a.log(b(false,'Things'),G(c.bad[3]))end
end
if bE=='bag'then
local b9=c.lose and N(100)<=c.lose[1]and not(c.lose.city and(not l or l.class<c.lose.city))and not(a.jailed and a.jailed())
if b9 then q.take(k);a.log(b(false,'Things'),G(c.lose[2]));if bO then bO.note=G(c.lose[2])end
else
q.w[k]=(q.w[k]or c.n or 50)-1
if q.w[k]<=0 then
q.take(k)a.log(b(false,'Things'),b(Q[k][2],Q[k][3])..(c.dep==4 and b(false,': read and given to the neighbours.')or k and c.warm and b(false,': withered.')or c.dep==5 and b(false,': used up.')or b(false,': has served its time.')))
end
end
end
end
end
d.mood=K((d.mood or 60)+K(Y.mood,-5,7),0,100);d.stress=K((d.stress or 0)+K(Y.stress,-7,5),0,100)if Y.health>0 then J.heal(d,ah(2,Y.health))end
d.energy=K(d.energy+K(Y.energy,-8,8),0,100);d.satiety=K((d.satiety or 50)+K(Y.satiety,0,14),0,100)
local w=Y.cash+(q.cents or 0)local bY=w>=0 and X(w)or-X(-w)q.cents=w-bY;d.cash=O(0,d.cash+bY)for f=1,ah(2,#aJ)do if J.craftLevel(d,aJ[f])<45 then J.gainCraft(d,aJ[f],1)end end
local _=be()for f in pairs(q.sold)do if tonumber(f:match('^%d+:(%d+)'))~=_ then q.sold[f]=nil end end
end
local ct,cm=J.stepEnergy,J.illnessRisk
function J.stepEnergy(d,w)local aF=ct(d,w);if(D.bag[aB+10]or 0)>0 then aF=math.ceil(aF*0.85)end;return aF end
function J.illnessRisk(d,aM)local F,bo=cm(d,aM)local r=a.current()if(r==12 or r<=2)and((D.bag[aB+11]or 0)>0 or q.has('warmth'))then F=O(1,F-2)end
return F,bo
end
function q.used(n)local s,l,_={},u.Cities()[n],be()if not l or l.ghost then return s end
for f=1,l.class+1 do
local k=aB-1+V(n*41+f*17,_+3,br)for H=1,br do local c,o=L[k],Q[k];if c.k=='keep'and c.n>=30 and not c.here and o[6]>=5 and a.year>=o[7]and not(o[10]and a.year>o[10]+25)then break end;k=k>=#Q and aB or k+1 end
local at=n..':'.._..':'..k
if not q.sold[at]then q.sold[at]=nil;local a9;for H,U in ipairs(s)do a9=a9 or U.id==k end;if not a9 then s[#s+1]={id=k,key=at,pr=O(1,I(Q[k][6]*(0.3+V(k+n,_,20)/100))),dud=V(k*3+n,_+1,100)<=22}end end
end
return s
end
function q.buyUsed(n,W)local d,o,c=a.person,Q[W.id],L[W.id]if d.cash<W.pr then return false,b(false,'Not enough money')end
if(D.bag[W.id]or 0)>0 then return false,b(false,'You already have one.')end
if not c.home and(J.curWeight(d)+o[4]>J.maxWeight(d)or J.curVolume(d)+o[5]>J.maxVolume(d))then return false,b(false,'Does not fit in your bag.')end
return z.tx(function()d.cash=d.cash-W.pr;q.sold[W.key]=1
if c.home then local A=aC.swapActiveTown(n);A.locker[W.id]=(A.locker[W.id]or 0)+(W.dud and 0 or 1);A.dirty=true
elseif not W.dud then D.bag[W.id]=1;q.w[W.id]=O(4,X(c.n/2))end
a.err=W.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or c.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
local function cp()local n,l,d=u.S(a.hero),u.city(a.hero),a.person
if not n or not l then a.screen='place';return end
local A=q.restock(aC.swapActiveTown(n))a.header(b(false,'Shops'),b(false,'Bag ')..J.curWeight(d)..'/'..J.maxWeight(d)..b(false,' kg, ')..J.curVolume(d)..'/'..J.maxVolume(d)..b(false,' L · till $')..(A.cash or 0))
local aT={{},{},{},{},{},{},{},{}}for H,o in ipairs(Q)do
if a.year>=o[7]and((A.stock[o[1]]or 0)>0 or D.hasItem(o[1]))then local s=aT[q.dep(o[1])];s[#s+1]=o end
end
local co=q.used(n)aT[8]=co
q.d=q.d or 1
for f=1,8 do
local h,g=8+(f-1)%4*117,68+X((f-1)/4)*45
a.btn(h,g,113,41,G(bZ[f])..' '..#aT[f],function()q.d=f;a.page=1 end)if f==q.d then a.ink(h+5,g+35,103,4)end
end
local aY=aT[q.d]if#aY==0 then
a.wrap(l.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local v,y=a.pager(634,#aY,5)for f=v,y do
local g=162+(f-v)*93
a.card(8,g,464,88)if q.d==8 then
local W=aY[f];local o=Q[W.id]a.bold(16,g+5,b(o[2],o[3]),300,19);a.text(318,g+7,b(false,'new $')..D.localPrice(l,o),146,16,true)a.text(16,g+28,D.note(W.id),446,16)
a.text(16,g+58,b(false,'used, no promises'),320,16)a.btn(344,g+46,126,40,b(false,'Buy $')..W.pr,function()local S,r=q.buyUsed(n,W);if not S then a.err=r end end)else
local o=aY[f];local k=o[1]local bh,aZ,aV,c=D.localPrice(l,o),A.stock[k]or 0,D.hasItem(k),L[k]
local cv=c and(bh<=o[6]*0.8 and b(false,' · cheap')or bh>=o[6]*1.25 and b(false,' · dear'))or''a.bold(16,g+5,b(o[2],o[3]),270,19)a.text(288,g+7,o[4]..b(false,' kg · ')..o[5]..b(false,' L')..cv,178,16,true)a.text(16,g+28,D.note(k),446,16)
local aX=aV and c and c.n and q.w[k]a.text(16,g+58,(aZ>0 and aZ..b(false,' left')or'')..(aX and b(false,' wk ')..aX or aV and b(false,' owned')or''),120,16)local bS=c and c.k=='now'if aV and bS then a.btn(138,g+46,100,40,b(false,'Use'),function()q.use(k)end)
elseif aZ>0 and not o[9]and not bS then
a.btn(138,g+46,100,40,b(false,'Store it'),function()local S,au=D.buy(n,k,true);a.err=S and b(false,'Bought and put in storage (Housing).')or au
end)end
if aV and not o[9]then a.btn(241,g+46,114,40,b(false,'Sell $')..q.payout(l,k),function()local S,au=D.sell(n,k);a.err=not S and(au or b(false,'Not bought here.'))or nil end)end
if aZ>0 then a.btn(358,g+46,112,40,b(false,'Buy $')..bh,function()local S,au=D.buy(n,k,false);a.err=not S and au or nil end)end
end
end
a.bottom(a.go('place'))end
local function aR()q.w,q.sold,q.cents,q.d,q.line={},{},0,1,nil end
z.reg('goods',{reset=aR,week_end=q.week,extra=function()local t={};for f in pairs(q.sold)do t[#t+1]=f end;return{w=q.w,s=t,c=I((q.cents or 0)*100)}end,setExtra=function(h)aR();q.w=h.w or{};for H,f in ipairs(h.s or{})do q.sold[f]=1 end;q.cents=(h.c or 0)/100 end,
screens={shop=cp},})
end
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,ad,J,P,a4,b1,bD=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function C()return a.elapsed or 0 end
local ai=25
local e
local function a7()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
e=a7()local x={}a.Band=x
function x.get()return e end
local aI={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local a_={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local bu={{false,'fast'},{false,'slow'},{false,'funny'}}local a1={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local bB={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local bC={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local af={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}x.HALL=af
function x.fame()local v,y=0,0
for f,l in ipairs(u.Cities())do if not l.ghost then v=v+(e.pop[f]or 0)*l.class;y=y+100*l.class end end
return y>0 and I(v/y*100)or 0
end
function x.rank(ab)ab=ab or x.fame()return ab>=60 and b(false,'a legend')or ab>=35 and b(false,'stars')or ab>=15 and b(false,'known in the region')or ab>=4 and b(false,'local favourites')or b(false,'nobody knows you yet')
end
local function aE(d,m)return K(I(d),0,m or 100)end
local function aD(n,m)if not n or not u.Cities()[n]then return end
e.pop[n]=aE((e.pop[n]or 0)+m)if e.pop[n]==0 then e.pop[n]=nil end
end
x.addPop=aD
local function cr(n,m)local h,g=u.xy(u.cityHex(n))
for f,l in ipairs(u.Cities())do if f~=n and not l.ghost then
local v,y=u.xy(u.cityHex(f))local bJ=(v-h)^2+(y-g)^2>(a.year>=1925 and 144 or 64)if not bJ or a.Great and a.Great.mast()then aD(f,m*(bJ and 0.15 or 0.3))end
end end
end
local function aQ(m)for H,r in ipairs(e.m)do r.h=aE(r.h+m)end end
local function ay()return J.craftLevel(a.person,ai)end
local function aN()local t=ay()*0.5;local m=0
for H,r in ipairs(e.m)do m=m+r.s end
if#e.m>0 then t=t+m/#e.m*0.3+e.tie*0.2 else t=t+ay()*0.15 end
if a.Goods and a.Goods.has('music')then t=t+4 end
return K(t/10,0,10)end
x.level=aN
local function aL()local y;for H,t in ipairs(e.songs)do if not y or t.q*10+t.h>y.q*10+y.h then y=t end end;return y end
x.hit=aL
local function bl(m)local d=a.person;if d.energy<m+5 then a.err=b(false,'No strength left. Rest first.');return true end end
function x.start(bf,A)return z.tx(function()e.on=true;e.name=bf;e.st=A;e.day=C()if ay()<8 then J.gainCraft(a.person,ai,8)end
a.log(b(false,'Music'),b(false,'You go on stage as '..bf..'.'))
if a.Past then a.Past.add(b(false,'On stage for the first time: '..bf..'.'))end
return true
end)end
function x.rehearse()if e.reh==C()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bl(14)then return false end
if not a4.spend(120)then return false end
return z.tx(function()local d=a.person
e.reh=C();d.energy=d.energy-14
J.gainCraft(d,ai,ay()<50 and 2 or 1)e.tie=aE(e.tie+5+N(4));aQ(1)for H,r in ipairs(e.m)do if N(3)==1 then r.s=aE(r.s+1)end end
a.err=#e.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..e.tie..'.'return true
end)end
function x.compose(f)if bl(18)then return false end
if e.wr and C()-e.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(C()-e.wr)..'.';return false end
if not a4.spend(180)then return false end
return z.tx(function()local d=a.person
d.energy=d.energy-18;e.wr=C()local l=G(bB[N(#bB)])..' '..G(bC[N(#bC)])local cq=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local p=K(I(1+ay()/16+(d.stats[4]+d.stats[6])/6+cq+N(4)-3),1,10)
if#e.songs>=8 then local E=1;for T,t in ipairs(e.songs)do if t.q<e.songs[E].q then E=T end end;table.remove(e.songs,E)end
e.songs[#e.songs+1]={t=l,k=f,q=p,h=0}J.gainCraft(d,ai,1)a.err='«'..l..'»: '..(p>=9 and b(false,'everyone fell silent, then asked to hear it again.')or p>=6 and b(false,'a good song.')or p>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..l..'».')return true
end)end
function x.people(n)local av,aP={},a.year*12+a.current()for f=1,3 do
local t=n*71+f*13
local ab=V(t,aP,2)==1
local m=G((ab and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[V(t,aP+3,4)])..' '..G(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[V(t,aP+4,6)])
local bK;for H,r in ipairs(e.m)do if r.n==m then bK=true end end
if not bK then av[#av+1]={n=m,f=ab,i=V(t,aP+1,#a_),s=15+V(t,aP+2,60),h=70,c=n}end
end
return av
end
function x.hire(r)if#e.m>=4 then a.err=b(false,'There are five of you. A sixth will not fit on the poster.');return false end
if r.s>35+x.fame()and r.s>ay()+25 then a.err=b(false,'"With you? Some day. When people have heard of you."');return false end
return z.tx(function()e.m[#e.m+1]=r;e.tie=O(5,e.tie-12);a.err=r.n..b(false,' is with you now.');a.log(b(false,'Music'),a.err);return true end)
end
local function bb(f,bo)local r=table.remove(e.m,f);e.tie=O(5,e.tie-10);a.log(b(false,'Music'),r.n..': '..bo);return r end
function x.fire(f)return z.tx(function()bb(f,b(false,'you parted.'));aQ(-6);return true end)end
local aS={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local b_={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local b0={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local aH={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function x.halls(n)local l=u.Cities()[n];local av={}for f,M in ipairs(af)do if l.class>=M[5]then av[#av+1]=f end end
return av
end
function x.crowd(n,f)local M,d=af[f],e.pop[n]or 0
local bk=f==1 and 0.5 or K(0.3+d/100*0.8-(f-2)*0.07,0.06,1)if e.last[n]and C()-e.last[n]<28 then bk=bk*0.45 end
local l=u.Cities()[n]return O(3,ah(M[2],I(M[2]*bk),I((l.live or l.pop)*0.25)))end
function x.play(f)local d,n=a.person,u.S(a.hero)if not n or u.Cities()[n].ghost then return false end
local M=af[f]if#e.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if e.last[n]and C()-e.last[n]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(e.pop[n]or 0)<M[6]then a.err=b(false,'This hall wants a name people know: you need ')..M[6]..b(false,', you have ')..(e.pop[n]or 0)..'.';return false end
if d.cash<M[3]then a.err=b(false,'The rent is ')..a.dollars(M[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bl(26)then return false end
return z.tx(function()
d.cash=d.cash-M[3]local p={};for T=1,5 do p[T]=N(#aS);for Z=1,T-1 do if p[Z]==p[T]then p[T]=p[T]%#aS+1 end end end
e.gig={c=n,k=f,i=1,q=p,p=0,n=x.crowd(n,f)}a.screen='gig';return true
end)end
function x.number(v)local c,d=e.gig,a.person
if not c or c.done then return end
z.tx(function()local cy=aS[c.q[c.i]][2]if v==5 then if c.big then a.err=b(false,'The big song has been played tonight.');return false end;c.big=true end
local bP=N(10)<=aN()+(v==4 and d.stats[5]/2-2 or v==5 and(aL().q-5)/2 or 0)
if v==cy then c.p=c.p+(bP and 3 or 2);c.say=G(b0[v])elseif v==5 or bP then c.p=c.p+1;c.say=b(false,'Polite applause.')else c.p=c.p-1;c.say=G(aH[v])end
c.i=c.i+1
if c.i>5 then
local M=af[c.k]local ap=K((c.p+aN())/23,0,1)local ar=e.last[c.c]and C()-e.last[c.c]<28
local ca=I(c.n*M[4]/100*(c.k==1 and ap*1.6 or 1))local bd=I(ca/(1+#e.m*0.2))local ak=I(ap*(6+c.k*4)*(ar and 0.3 or 1)*(1-(e.pop[c.c]or 0)/160)-(ap<0.3 and 4 or 0))d.cash=d.cash+bd;d.energy=O(3,d.energy-26);d.mood=K((d.mood or 60)+I(ap*16-4),0,100);d.stress=K((d.stress or 0)+I(6-ap*14),0,100)
aD(c.c,ak);if ak>0 then cr(c.c,ak)end
e.last[c.c]=C();e.n=e.n+1;e.best=O(e.best,c.n);aQ(ap>0.5 and 6 or-4)J.gainCraft(d,ai,2);for H,t in ipairs(e.songs)do t.h=aE(t.h+I(t.q*ap*M[2]^0.3/2))end
if a.Politics and ak>2 then a.Politics.addFame(c.c,X(ak/3))end
c.done,c.got,c.up,c.gr=true,bd,ak,ap
e.tour[c.c]=C()local m=0;for w,o in pairs(e.tour)do if C()-o>70 then e.tour[w]=nil else m=m+1 end end
if m>=5 then
e.tour={};e.tours=(e.tours or 0)+1
local bT=20+x.fame()*4;d.cash=d.cash+bT;c.tour=bT
for w in pairs(e.pop)do aD(w,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),u.title(u.Cities()[c.c])..', '..a.lower(G(M[1]))..b(false,': public ')..c.n..', +'..a.dollars(bd)..'.')
a4.spend(180)end
return true
end)end
function x.record()local t,d=aL(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#e.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if e.rd and C()-e.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(C()-e.rd)..'.';return false end
if d.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if u.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return z.tx(function()d.cash=d.cash-60;e.rd=C()local p=0;for H,h in ipairs(e.songs)do p=p+h.q end;p=p/#e.songs*0.5+aN()*0.5
e.recs[#e.recs+1]={t=t.t,q=I(p*10),w=40}
if#e.recs>4 then table.remove(e.recs,1)end
a.err=b(false,'The record ')..t.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
local function cA()return e.m[1]and e.m[N(#e.m)]end
P.ext.pop=function(H,B)local w=u.S(a.hero);for f in pairs(e.pop)do aD(f,B)end;if w then aD(w,B)end;return b(false,'The group\'s fame ')..(B>0 and'+'or'')..B..'.'end
P.ext.band=function(H,B)aQ(B);e.tie=aE(e.tie+X(B/2));return b(false,'The group\'s spirits ')..(B>0 and'+'or'')..B..'.'end
P.add({bd_fight={group=true,t={false,'A quarrel about the name'},x={false,'{n} thinks the names on the poster should go by the alphabet. The name of {n}, naturally, starts with the right letter.'},o={
{{false,'By the alphabet then'},{band=10,mood=-3},{false,'The poster got longer and the group got closer.'}},{{false,'Only the group\'s name'},{band=-8,pop=2},{false,'Everyone was equally hurt. That is unity too.'}}}},
bd_fan={t={false,'An admirer'},x={false,'He has followed you through three towns, knows every word and corrects you when you slip.'},o={{{false,'Let him carry the instruments'},{pop=3,energy=8},{false,'He carries them with care and tells every station about you.'}},
{{false,'Sign a photograph'},{pop=1,mood=8},{false,'He asked you to write: "The words of line two are correct."'}}}},bd_crit={t={false,'The critic'},x={false,'The paper says: "The musicians bravely did without talent." The signature cannot be read.'},o={
{{false,'Print it on the poster'},{pop=4,mood=10},{false,'People came to check in person.'}},{{false,'Rehearse out of spite'},{energy=-18,stress=5,muz=4},{false,'The critic came again and forgot his pencil.'}}}},
bd_lost={t={false,'The lost case'},x={false,'An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'},o={
{{false,'Play what is at hand'},{pop=3,energy=-12},{false,'The saucepan sounded honest. They asked for an encore with the saucepan.'}},{{false,'Hire another · $9'},{cash=-9,stress=-3},{false,'Somebody had scratched on it: "Cheer up."'}}}},
bd_radio={year=1924,t={false,'The radio calls'},x={false,'They give you six minutes live, between the weather and the price of grain.'},o={{{false,'Play something new'},function(d)local S=N(10)<=aN()+2;return P.fx(d,S and{pop=9,mood=10}or{pop=1,stress=6})..' '..(S and b(false,'You were heard in every kitchen.')or b(false,'The grain was liked better.'))end},
{{false,'Play the sure thing'},{pop=5},{false,'The speaker forgot the prices and nobody noticed.'}}}},bd_twin={big=true,t={false,'The doubles'},x={false,'In the next town a group performs under your name. Out of tune, they say, but with soul.'},o={
{{false,'Come and join them on stage'},{pop=7,energy=-15,mood=12},{false,'The public guessed who was real and got it wrong. But it was fun.'}},{{false,'Go to court · $20'},{cash=-12,pop=2},{false,'The judge asked for a song. You won by ear.'}}}},
bd_offer={group=true,big=true,t={false,'Poached'},x={false,'{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'},o={
{{false,'Pay $30 and put up a peg'},{cash=-30,band=14},{false,'It was the peg that settled it.'}},{{false,'Let the bird fly'},function(H,v)for f,r in ipairs(e.m)do if r.n==v.n then bb(f,b(false,'left for the big orchestra.'));break end end;return b(false,'You played a farewell duet. Then a place on the stage stood empty.')end}}},
bd_yard={t={false,'A song in the yard'},x={false,'Children are singing your song. Their words are different, about a goat, and it must be said: better.'},o={
{{false,'Take the goat verse'},{pop=4,mood=10},{false,'The authors were paid in ice cream. The next day there were twenty of them.'}},{{false,'Sing it the right way'},{mood=6,pop=1},{false,'They heard you out. "The goat is better."'}}}},
})P.ext.muz=function(d,B)J.gainCraft(d,ai,B);return J.craftName(ai)..' +'..B..'.'end
local function cz(d)if not e.on or not d.alive then return end
for w,B in pairs(e.pop)do local m=B>5 and B*0.985 or B-0.2;e.pop[w]=m>0.5 and m or nil end
local ab,Y=x.fame(),0
for f=#e.recs,1,-1 do local F=e.recs[f];Y=Y+F.q/100*(2+ab*0.9)*F.w/40;F.w=F.w-1;if F.w<=0 then table.remove(e.recs,f)end end
Y=I(Y);e.roy=Y;if Y>0 then d.cash=d.cash+Y end
for H,t in ipairs(e.songs)do t.h=O(0,t.h-1)end
if#e.m>0 and C()-(e.gigDay or 0)>0 then
local ba=999;for H,o in pairs(e.last)do ba=ah(ba,C()-o)end
if ba>35 then aQ(-4)end
for f=#e.m,1,-1 do if e.m[f].h<=10 then local r=bb(f,b(false,'bored without concerts, left the group.'));a.err=r.n..b(false,' is no longer with you: no concerts for too long.')end end
end
if e.n>0 and C()>=e.next and not a.noEvents and not P.q[1]and not(a.jailed and a.jailed())and u.S(a.hero)then
local s={}for f,o in pairs(P.defs)do if f:sub(1,3)=='bd_'and(not o.group or#e.m>0)and(not o.big or ab>=8)and(not o.year or a.year>=o.year)and f~=e.sc then s[#s+1]=f end end
table.sort(s)local f=s[N(#s)];local r=cA()if f and P.push(f,P.defs[f].group and{n=r.n,f=r.f,c=r.c}or{})then e.sc=f end
e.next=C()+21+N(21)end
end
local function bX(g,c)a.box(8,g,464,132);a.ink(8,g,464,5)for f=0,8 do a.line(8+f*7,g+5,8+f*3,g+92);a.line(472-f*7,g+5,472-f*3,g+92)end
a.ink(34,g+92,412,3)local m=1+#e.m
for f=1,m do local h=240+(f-(m+1)/2)*70
for p=-7,7 do local E=I((1-(p/7.6)^2)^0.5*6);a.ink(h-E,g+33+p,E*2,1)end
for p=0,32 do local E=p<5 and 5+p or 10-X(p/12);a.ink(h-E,g+41+p,E*2,1)end
a.ink(h-8,g+74,6,18);a.ink(h+2,g+74,6,18)
if f%2==0 then a.box(h-34,g+64,22,28);a.line(h-34,g+70,h-13,g+70);a.line(h-34,g+86,h-13,g+86);a.line(h-38,g+56,h-18,g+63);a.line(h-10,g+50,h-22,g+62)else for p=-7,7 do local E=I((1-(p/7.6)^2)^0.5*11);a.cut(h-4-E,g+64+p,E*2,1);a.ink(h-4-E,g+64+p,2,1);a.ink(h-6+E,g+64+p,2,1)end;a.line(h-2,g+62,h+30,g+46);a.line(h-2,g+63,h+30,g+47);a.line(h-2,g+64,h+30,g+48)end
end
local t=K(I((c and c.n or 8)^0.5*1.2),3,24)for f=1,t do local h=240+(f-(t+1)/2)*18;local ak=c and c.i>1 and c.p>=c.i and f%3==0;for p=-5,5 do local E=I((1-(p/5.6)^2)^0.5*5);a.ink(h-E,g+115+p-(ak and 6 or 0),E*2,1)end;a.ink(h-8,g+122,16,9);if ak then a.ink(h-8,g+103,2,18);a.ink(h+7,g+103,2,18)end end
end
local function b7()local c=e.gig
if not c then a.screen='band';return end
a.header(u.title(u.Cities()[c.c])..', '..a.lower(G(af[c.k][1])),b(false,'public ')..c.n..(c.done and''or b(false,' · number ')..c.i..b(false,' of 5')))bX(72,c)
if c.done then
a.bold(16,222,c.gr>0.75 and b(false,'They would not let you go')or c.gr>0.5 and b(false,'A good night')or c.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local g=a.wrap((c.say or'')..' '..b(false,'Your share is ')..a.dollars(c.got)..b(false,'. Fame in town ')..(c.up>=0 and'+'or'')..c.up..b(false,', now ')..I(e.pop[c.c]or 0)..'.',272,444,28)
if c.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(c.tour)..b(false,', people talk of you everywhere.'),g+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()z.tx(function()e.gig=nil end);a.screen='band'end)
return
end
local g=218
if c.say then g=a.wrap(c.say,g,444,24,3)+6 end
g=a.wrap(G(aS[c.q[c.i]][1]),g,444,28,3)+10
g=O(g,350)for f,o in ipairs(b_)do local cc=f==5 and aL()and'«'..aL().t..'»'or G(o);a.btn(8,g+(f-1)*66,464,60,cc,function()x.number(f)end)end
end
local function cs()a.header(b(false,'Music'),b(false,'your name on the poster'))e.pick=e.pick or{n=1,s=1}bX(72)local g=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),220,444,25)+8
local A=aI[e.pick.s]a.btn(8,g,464,60,b(false,'Name: ')..G(a1[e.pick.n])..' ›',function()e.pick.n=e.pick.n%#a1+1 end)a.btn(8,g+68,464,60,b(false,'Play: ')..a.lower(G(A[1]))..' ›',function()repeat e.pick.s=e.pick.s%#aI+1 until a.year>=aI[e.pick.s][2]and a.year<=aI[e.pick.s][3]end)
a.btn(8,g+136,464,70,b(false,'Face the public'),function()x.start(G(a1[e.pick.n]),e.pick.s);e.pick=nil end)a.bottom(a.back)end
local function bV(n)local s={}for f,l in ipairs(u.Cities())do if f~=n and not l.ghost then
local y;for H,bm in ipairs(bD.listTickets(n,f))do if bm.seats>0 and(not y or bm.fare<y.fare)then y=bm end end
if y then
local ao=not e.last[f]or C()-e.last[f]>=28
local aW=1;for H,M in ipairs(x.halls(f))do if(e.pop[f]or 0)>=af[M][6]then aW=M end end
s[#s+1]={c=f,tk=y,cost=I(y.fare*(1+#e.m*0.2)),fresh=ao,gain=I(x.crowd(f,aW)*af[aW][4]/100/(1+#e.m*0.2))-af[aW][3]}
end
end end
table.sort(s,function(v,y)if v.fresh~=y.fresh then return v.fresh end;local h,g=v.gain-v.cost,y.gain-y.cost;if h~=g then return h>g end;return v.c<y.c end)return s
end
x.routes=bV
function x.go(F)local d=a.person
if d.cash<F.cost then a.err=b(false,'The tickets cost ')..a.dollars(F.cost)..'.';return false end
b1.guardLeaveTown(u.cityHex(F.c),function()local S,r=z.tx(function()d.cash=d.cash-(F.cost-F.tk.fare);return true end)S,r=bD.buyTicket(F.tk)if S then if a.person.alive and u.S(a.hero)==F.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=r or a.err end
end)end
local function a8()if not e.on then return cs()end
if e.gig then a.screen='gig';return end
local n,d=u.S(a.hero),a.person
if n and u.Cities()[n].ghost then n=nil end
a.header('«'..e.name..'»',x.rank()..b(false,' · concerts ')..e.n)
a.text(16,78,G(aI[e.st][1])..b(false,' · mastery ')..ay()..(#e.m>0 and b(false,' · harmony ')..e.tie or''),448,18)a.bar(106,b(false,'Fame'),x.fame(),100)a.text(16,132,(e.roy or 0)>0 and b(false,'Records bring ')..a.dollars(e.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not n then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local g=a.wrap(b(false,'In this town you are known at ')..I(e.pop[n]or 0)..b(false,' of 100. ')..(e.last[n]and C()-e.last[n]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for H,f in ipairs(x.halls(n))do local M=af[f]a.btn(8,g,464,62,G(M[1])..((e.pop[n]or 0)<M[6]and b(false,' · fame needed ')..M[6]or b(false,' · public ')..x.crowd(n,f)..(M[3]>0 and b(false,' · rent ')..a.dollars(M[3])or'')),function()x.play(f)end);g=g+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),x.rehearse)end
elseif a.filter==2 then
local s=n and bV(n)or{}if#s==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local v,y=a.pager(618,#s,5)for f=v,y do local F=s[f];local g=208+(f-v)*80
a.card(8,g,464,74,function()x.go(F)end)a.bold(20,g+11,u.title(u.Cities()[F.c]),250,20)a.text(20,g+42,b(false,'fame ')..I(e.pop[F.c]or 0)..(F.fresh and b(false,' · takings about ')..a.dollars(O(1,F.gain))or b(false,' · played lately')),300,17)
a.bold(330,g+25,b(false,'Go · ')..a.dollars(F.cost),130,18)end
elseif a.filter==3 then
for f,t in ipairs(e.songs)do local g=206+(f-1)*37
a.text(16,g+6,'«'..t.t..'», '..G(bu[t.k]),290,18)for p=1,10 do if p<=t.q then a.ink(316+p*14,g+9,10,12)else a.box(316+p*14,g+9,10,12)end end end
if#e.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for f=1,3 do a.btn(8+(f-1)*157,512,150,60,b(false,'New ')..a.lower(G(bu[f])),function()x.compose(f)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),x.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local g=206
for f,r in ipairs(e.m)do
a.card(8,g,464,66);a.Face.who(13,g+3,0.54,{name=r.n,cid=r.c or 1,fem=r.f,craftId=ai},r.h>70 and 1 or r.h<30 and 2 or nil)a.bold(80,g+8,r.n,240,19);a.text(80,g+36,G(a_[r.i])..' '..r.s..b(false,' · spirits ')..r.h,260,17)a.btn(352,g+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),r.n..b(false,' will leave and the others will not like it.'),function()x.fire(f)end)end)
g=g+71
end
if n and#e.m<4 then
local s=x.people(n)a.bold(16,g+2,#s>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);g=g+28
for H,r in ipairs(s)do if g<620 then
a.card(8,g,464,60);a.Face.who(13,g+2,0.48,{name=r.n,cid=r.c,fem=r.f,craftId=ai})a.bold(80,g+7,r.n,240,19);a.text(80,g+33,G(a_[r.i])..b(false,', plays at ')..r.s..b(false,' of 100'),260,17)a.btn(352,g+8,112,44,b(false,'Invite'),function()x.hire(r)end);g=g+65 end end
elseif not n then a.text(16,g+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
z.reg('band',{reset=function()e=a7()end,week_end=cz,extra=function()return e end,setExtra=function(h)e=a7();for f,B in pairs(h)do e[f]=B end end,
deal_cards=function(bH)bH[#bH+1]={e.on and'«'..e.name..'»: '..x.rank()or b(false,'Music: form a group and tour'),function()a.open('band',1)end}end,screens={band=a8,gig=b7},})
end
