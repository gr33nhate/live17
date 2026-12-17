return function()
local c=L17
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,ay,aK,T,R,aQ=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local L={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=L
local m=R.dice
local function C(n)return e(n[1],n[2])end
local function b9(g)return tostring(g or''):match('^%S+')or''end
local function I()return b.elapsed or 0 end
local bZ={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return T.trait(f.p,'record')end,elder=function(f)return T.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local cD={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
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
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local bb={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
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
},}local bE={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local cF={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local cG={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local cP={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local cH={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local a3={0,18,32,46,60}local aY={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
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
}local cI={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}L.LIKE=cI
local ec={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local dY={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function as(ae)return ae.cid..':'..ae.name end
function L.temper(ae)return ae.tr or 1 end
function L.moodOf(ae)local w=ao(ae.cid*31+#ae.name*7+ae.slot,I()+77,10);return w<=3 and 1 or w<=7 and 2 or w<=8 and 3 or 4 end
local function b4(ae)local q=o.Cities()[ae.cid]
local A=ay.econState and ay.econState(q)return{npc=ae,p=b.person,t=q,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=A and A.mult or 1}end
local function bA(q)local cW,P=nil,1e9
local f,z=o.xy(q.cells[1])for M,aG in ipairs(o.Cities())do
if aG~=q and not aG.ghost and aG.cells[1]then local t,v=o.xy(aG.cells[1]);local S=math.abs(t-f)+math.abs(v-z)+ao(M,I()+3,4);if S<P then cW,P=aG,S end end
end
return cW
end
function L.fill(...)return(c.F[5049]or c.cold(5049,function()return ay,T,e,R,aQ,C,L,b,o,m,b9,bA end))(...)end
local function cn(...)return(c.F[5050]or c.cold(5050,function()return bZ,L,b4,m end))(...)end
L.pick=cn
function L.advice(...)return(c.F[5051]or c.cold(5051,function()return ay,bZ,aK,e,L,b,o,b4,bA,I,ao,B end))(...)end
function L.open(ae)ae.tr=ae.tr or 1
aQ.selectedNpc=ae
L.ask,L.said,L.list=nil,nil,nil
L.line=cn(cD,ae,ae.tr)b.err=nil;b.screen='talk_npc'end
aQ.openTalk=L.open
c.mods.social.openTalk=L.open
local function eC(h,cj,fn)h.mood=N((h.mood or 60)+cj,0,100);h.stress=N((h.stress or 0)+fn,0,100)end
local function eT(ae,g)local a=aK.addContact(ae.name,ae.role,ae.cid,0);a.trust=N((a.trust or 14)-g,0,100)end
function L.say(...)return(c.F[5052]or c.cold(5052,function()return bE,cF,aK,e,cG,cH,cI,bb,cP,a3,aQ,L,b,m,eC,b9,as,eT,y,I,cn,ao,B end))(...)end
function L.question(ae,g)local f,V=b4(ae),{}for M,S in ipairs(aY)do
if not S[3]or bZ[S[3]](f)then local cm;for U,s in ipairs(L.seen)do cm=cm or s==100000+M end;if not cm then V[#V+1]=M end end
end
if g==nil and#V==0 then return end
local M=g or V[m(#V)]L.seen[#L.seen+1]=100000+M
if#L.seen>60 then table.remove(L.seen,1)end
L.ask=M;L.askText=L.fill(aY[M][1],ae)end
L.questions=#aY
function L.answer(...)return(c.F[5053]or c.cold(5053,function()return aY,c,aK,e,R,L,b,N end))(...)end
local function bw(...)return(c.F[5054]or c.cold(5054,function()return T,e,aQ,L,b,y,I end))(...)end
local function eU(...)return(c.F[5055]or c.cold(5055,function()return aK,e,aQ,L,b,o,N,I end))(...)end
local function eN(...)return(c.F[5056]or c.cold(5056,function()return c,e,aQ,L,b,I end))(...)end
function L.give(...)return(c.F[5057]or c.cold(5057,function()return c,aK,e,L,b,N,G,as,O,I,B end))(...)end
local function az(...)return(c.F[5058]or c.cold(5058,function()return aY,e,dY,aQ,C,ec,L,b,N,G,eN,as,bw,eU,y,O end))(...)end
local cN={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function L.request(co,c2)
local V=cN[co.tpl or 0]if not V or#V==0 then return c2 end
local d=(#co.name+(aQ.lastReqDay or 0))%(#V+1)if d==0 then return c2 end
local s=C(V[d]):gsub('{h}',b9(b.person.name)):gsub('{a}',tostring(co.amt))return R.say({s,s},{})end
L.pools={HELLO=cD,SAY=bb,BAD=bE,JOKE=cF,LAUGH=cG,SILENCE=cP,LIFE=cH,ASK=aY,REQ=cN}
local function bB()L.askDay={};L.seen,L.known,L.gift,L.last,L.ask,L.line,L.said,L.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bB,week_end=function()for d,P in pairs(L.gift)do if I()-P>30 then L.gift[d]=nil end end;L.askDay={}end,
extra=function()return{s=L.seen,k=L.known,g=L.gift}end,setExtra=function(f)bB();L.seen,L.known,L.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=az},})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,ay,aK,T,R,aa,bd=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local Q={w={},sold={},line=nil}
b.Goods=Q
local m=R.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local function ci()return b.year*12+b.current()end
local am=aa.catalog()local bm=#am+1
local b2={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
{{false,'Smoked fish'},0.7,0.8,2,0,1,1,55,{false,'Food +38, then thirst: energy -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{false,'Oranges'},1.0,1.4,4,1870,1,2,45,{false,'Health +2, mood +4. Dear in the north'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{false,'Coffee beans'},0.2,0.3,3,0,1,2,70,{false,'Energy +16, stress +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{false,'Herbal tea'},0.1,0.2,2,0,1,1,70,{false,'Stress -9, makes you sleepy: energy -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{false,'Box of sweets'},0.4,0.8,4,1860,1,2,75,{false,'A present. Or for yourself: mood +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{false,'A tooth made itself known.'}}}},
{{false,'Pot of honey'},0.9,0.7,4,0,1,1,50,{false,'Health +3, food +10. A good present'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{false,'Bottle of wine'},1.2,1.0,5,0,1,2,65,{false,'Stress -12, mood +8, health -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{false,'Strong bitters'},0.8,0.7,3,0,1,1,70,{false,'Stress -20, health -4. Shame in the morning'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{false,'In the morning a hat and $3 were missing.'}}}},
{{false,'Tobacco and pipe'},0.2,0.3,3,0,1,1,80,{false,'Stress -10, health -3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{false,'Sturdy boots'},1.6,3.0,14,0,2,1,70,{false,'Walking 15% easier. They pinch at first'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{false,'Warm underwear'},0.5,1.2,6,0,2,1,60,{false,'Fewer winter colds. Idle in summer'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{false,'Fashionable hat'},0.3,4.0,9,0,2,2,55,{false,'Charm +10%. The wind takes it away'},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{false,'The wind tried on your hat and left in it.'}},made={9}}},
{{false,'Silk scarf'},0.1,0.2,8,0,2,2,45,{false,'Charm +6%, a welcome present'},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{false,'Umbrella'},0.6,1.5,4,0,2,1,75,{false,'Stress -1 a week. Likes to stay behind'},{k='keep',n=50,wk={stress=-1},lose={8,{false,'The umbrella stayed in somebody\'s hall. It is happier there.'}}}},
{{false,'White sun hat'},0.1,0.8,3,0,2,1,55,{false,'In the heat energy +4 a week'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{false,'Scent or cologne'},0.2,0.2,7,1860,2,2,60,{false,'Charm +12%, 10 weeks. Not everybody sneezes'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{false,'Shaving set'},0.3,0.4,5,0,2,1,65,{false,'Job interviews +2. Cuts at times'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{false,'You cut yourself hurrying to look better.'}}}},
{{false,'Guitar'},1.8,8.0,16,0,3,2,45,{false,'Mood +3 a week, good for a musician. The neighbours disagree'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{false,'The neighbours knocked in time. Then out of time.'}},made={24}}},
{{false,'Gramophone'},7.0,20.0,34,1898,3,2,45,{false,'At home: mood +4, records $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{false,'Radio set'},5.0,14.0,30,1926,3,1,55,{false,'At home: mood +3. The news: stress +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{false,'Television'},14.0,60.0,85,1951,3,2,60,{false,'At home: mood +5, energy -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{false,'Sewing machine'},9.0,25.0,38,1870,3,1,50,{false,'At home: $2.5 a week, energy -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{false,'Chess set'},0.8,1.5,6,0,3,1,55,{false,'Stress -2 a week. Losing hurts'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{false,'Mated in seven moves by the neighbour\'s child.'}},made={24}}},
{{false,'Camera'},1.1,1.6,32,1895,3,2,40,{false,'Photos: mood +2, $1 a week, film'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{false,'The camera was stolen. The thief was in the picture, but he had the picture.'}}}},
{{false,'Paraffin stove'},2.0,5.0,8,1893,3,1,65,{false,'At home: $1 a week off food. It may flare'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{false,'The stove flared up. The eyebrow will grow back.'}},made={16,15}},1975},
{{false,'Potted fig'},3.0,10.0,4,0,3,1,55,{false,'At home: mood +1. Dries up without you'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{false,'The fig shed its leaves. A draught, they say. Or you.'}}}},
{{false,'Cat in a basket'},3.2,9.0,2,0,3,1,40,{false,'Stress -3, mood +3. Eats $0.7 a week'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{false,'At three in the morning the cat remembered something important.'}},lose={1,{false,'The cat left on business and did not say when he would be back.'}}}},
{{false,'Wrist watch'},0.1,0.1,24,1905,3,2,50,{false,'Interviews +3, stress -1. Thieves like them'},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{false,'In the crowd somebody asked the time. The watch was gone.'},city=2},made={14}}},
{{false,'Fishing rod'},1.0,3.0,5,0,3,1,65,{false,'By water: food +12 a week, stress -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{false,'You caught a boot. A left one. So was the last.'}}}},
{{false,'Novel in three volumes'},1.5,2.0,5,0,4,1,70,{false,'Mood +5 for three weeks, too little sleep'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{false,'Book of jokes'},0.3,0.3,3,0,4,1,60,{false,'Jokes work more often: +20%. Stale in 12 weeks'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{false,'Accounting self-taught'},0.6,0.8,7,0,4,1,55,{false,'Accounting +1 a week, 12 weeks. Energy -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{false,'Home doctor'},0.9,1.0,8,0,4,1,55,{false,'Medicine +1, 12 weeks. You find everything in yourself'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{false,'Code of laws'},1.4,1.5,12,0,4,2,45,{false,'Law +1 a week, 14 weeks. Sends you to sleep'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{false,'Cookery book'},0.7,0.9,5,0,4,1,60,{false,'Cooking +1, food +4 a week. Experiments happen'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{false,'The soup from the new recipe had to be buried.'}}}},
{{false,'Electrician\'s manual'},0.8,1.0,9,1895,4,2,45,{false,'Electrics +1 a week, 12 weeks. Gives shocks'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{false,'You checked the chapter on voltage in person.'}},made={23}}},
{{false,'Guidebook'},0.3,0.4,3,1850,4,1,65,{false,'Tells about two towns nearby'},{k='now',fx={mood=2},guide=true}},{{false,'Dr Flock\'s mixture'},0.3,0.3,4,0,5,1,70,{false,'Health +8 or -6. The doctor has not tried it'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{false,'The mixture turned out to be paint. Good, lasting paint.'}}},1962},
{{false,'Vitamins'},0.1,0.1,6,1936,5,1,70,{false,'Health +1 a week, 6 weeks'},{k='keep',n=6,wk={health=1}}},{{false,'Cod-liver oil'},0.4,0.4,3,1840,5,1,65,{false,'Health +1, mood -2, 5 weeks'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{false,'Calming drops'},0.1,0.1,5,1860,5,1,70,{false,'Stress -25, energy -12'},{k='now',fx={stress=-25,energy=-12}}},{{false,'Pep powder'},0.1,0.1,6,1890,5,2,45,{false,'Energy +35, then health -5, stress +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{false,'Bandages and iodine'},0.3,0.6,4,1865,5,1,80,{false,'Health +5. Stings: mood -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{false,'Work gloves'},0.2,0.3,2,0,6,1,80,{false,'Manual work: stress -2 a week, 12 weeks'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{false,'Pocket torch'},0.4,0.4,6,1900,6,1,60,{false,'Fewer robberies at night'},{k='keep',n=60,safe=true,made={7}}},{{false,'Vacuum flask'},0.8,1.3,7,1907,6,1,60,{false,'In frost energy +5 a week. It breaks'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{false,'The flask tinkled inside. Those were its last words.'}},made={22,16}}},
{{false,'Bunch of flowers'},0.3,2.0,2,0,7,1,70,{false,'A present. Withers in a week'},{k='gift',n=1,g=1,like='1356',warm=true}},{{false,'Toy'},0.5,1.2,4,0,7,1,60,{false,'Children at home: closeness +6. Others may like it too'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{false,'Porcelain cup'},0.3,0.6,7,0,7,2,45,{false,'A present for friends. Fragile'},{k='gift',n=150,g=1,like='146',lose={2,{false,'The cup broke for good luck. Whose, is not clear.'}},made={17,25,16}}},
{{false,'Silver brooch'},0.1,0.1,30,0,7,2,40,{false,'A dear present. Charm +8%. Thieves notice'},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{false,'The brooch came undone. Or was undone.'},city=2},made={5}}},
{{false,'Lottery ticket'},0.0,0.0,2,1860,7,1,80,{false,'One in seven wins. Usually a neighbour'},{k='now',lottery=true,fx={}}},{{false,'Stamped gingerbread'},0.5,0.6,3,0,7,1,100,{false,'Local pride. Dearer elsewhere'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{false,'Clay whistle'},0.2,0.3,2,0,7,1,100,{false,'Local pride. The neighbours hate it'},{k='gift',n=200,g=1,like='35',here=1}},{{false,'Wheel of cheese'},1.5,1.6,5,0,7,1,100,{false,'Local pride. Food +45, and the smell'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{false,'Lace collar'},0.1,0.2,9,0,7,1,100,{false,'Local pride. Charm +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{false,'Carved box'},0.6,1.0,8,0,7,1,100,{false,'Local pride. Masters like it'},{k='gift',n=300,g=1,like='246',here=4}},
{{false,'Mountain balm'},0.4,0.4,6,0,7,1,100,{false,'Local pride. Health +4, stress -8, tipsy'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{false,'Knitted shawl'},0.5,1.2,10,0,7,1,100,{false,'Local pride. Warm in winter, charm +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{false,'Clasp knife'},0.2,0.2,7,0,7,1,100,{false,'Local pride. Commands respect'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{false,'Cloudberry jam'},0.8,0.8,4,0,7,1,100,{false,'Local pride. Mood +8, food +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{false,'Crystal ball'},1.1,1.0,12,0,7,1,100,{false,'Local pride. The future is hazy'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{false,'Your face appeared in the ball. A tired one.'}}}},
}local i,a1={},{}for U,g in ipairs(b2)do
local D=#am+1
am[D]={D,g[1][1],g[1][2],g[2],g[3],g[4],g[5],g[6]==1 and 1 or g[6]==5 and 7 or 3,nil,g[11]}g[10].dep,g[10].class,g[10].seen=g[6],g[7],g[8]i[D]=g[10];a1[D]=g[9];aa.SLOT[D]=g[10].on
end
Q.G,Q.first=i,bm
local d_={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local dL=#b2
b2=nil
local dM={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function Q.dep(D)return i[D]and i[D].dep or d_[D]end
local eZ=aa.note
function aa.note(D)return a1[D]and C(a1[D])or eZ(D)end
local function dh(q,k)if k.made and q.now>0 then for U,S in ipairs(q.items)do for U,x in ipairs(k.made)do if S==x then return true end end end end
end
local function cs(q)local da=q.cells[1]
for P=1,6 do local ab=o.near and o.near(da,P)or nil;if ab and o.W(ab)~=nil then return true,o.W(ab)==0 end;if ab and o.stream and o.stream(da,ab)then return true end end
end
Q.wet=cs
function Q.stock(u,P,aT)local q,k=o.Cities()[u],i[P[1]]if not q or q.ghost or b.year<P[7]or(P[10]and b.year>P[10])then return 0 end
if k.here then return u%10==k.here and 4 or 0 end
if dh(q,k)then return 6+u%4 end
if q.class<k.class then return 0 end
if q.class==1 then
if k.dep==4 or k.dep==5 and not ay.has(q,3)then return 0 end
if not ay.has(q,19)and k.dep~=1 then return 0 end
end
local cw=o.Z(q.cells[1])
local aR=k.seen-(q.class==1 and 22 or q.class==2 and 6 or 0)if k.south then aR=aR+(cw==3 and 45 or cw==1 and-22 or 0)end
if k.zone and cw~=k.zone then aR=aR-40 end
if k.sea then local J,s=cs(q);aR=aR+(s and 45 or J and 10 or-35)end
if k.warm then local x=aT%12;aR=aR+((x>=4 and x<=9)and 25 or-35)end
if(ao(u*97+P[1]*13,5,100)+ao(u*89+P[1]*7,aT,100))/2>aR then return 0 end
return 1+ao(u+P[1],aT+9,4)+(q.class>=3 and 2 or 0)end
local db,fA=aa.initTownState,aa.unpackTownState
function Q.restock(ac)local aT=ci()if ac.stock[0]==aT then return ac end
local c5=db(ac.cid)for U,P in ipairs(am)do
local D=P[1]if i[D]then ac.stock[D]=Q.stock(ac.cid,P,aT)else ac.stock[D]=y(ac.stock[D]or 0,c5.stock[D]or 0)end
end
ac.cash=y(ac.cash or 0,c5.cash);ac.stock[0]=aT;ac.dirty=true
return ac
end
function aa.initTownState(u)local ac=db(u);ac.stock[0]=nil;Q.restock(ac);ac.dirty=false;return ac end
c.mods.items_housing.initTownState=aa.initTownState
local e7=aa.localPrice
function aa.localPrice(...)return(c.F[5059]or c.cold(5059,function()return i,b,o,dh,y,e7,ao,B end))(...)end
function Q.payout(q,D)local P,k=am[D],i[D]local h=aa.localPrice(q,P)if not k then return y(1,G(h*0.55))end
if k.here then return y(1,G(h*0.8))end
local a6=k.n and Q.w[D]and N(Q.w[D]/k.n,0.2,1)or 1
return y(1,G(h*(k.keepPrice and 0.75 or 0.5)*(k.keepPrice and 1 or a6)))end
function aa.sell(...)return(c.F[5060]or c.cold(5060,function()return c,am,Q,aa,e,bd,b,o end))(...)end
local em=aa.buy
function aa.buy(u,D,bf)local e8=not bf and aa.canWear(D)local aL,eX=em(u,D,bf)if aL and e8 then aa.tidy();b.err=e(am[D][2],am[D][3])..e(false,': bought and put on at once, the bag stays free.')end
local k=i[D]if aL and k and not bf and k.n and(aa.bag[D]or 0)==1 then
Q.w[D]=k.n
if k.start then R.fx(b.person,k.start,{})end
end
return aL,eX
end
function Q.take(D)local g=aa.bag[D]or 0
if g<=0 then return false end
aa.bag[D]=g>1 and g-1 or nil
Q.w[D]=g>1 and i[D]and i[D].n or nil
return true
end
function Q.use(...)return(c.F[5061]or c.cold(5061,function()return c,am,ay,i,Q,aa,aK,e,R,C,b,o,N,m,O,B end))(...)end
local function fx(D,by)if(aa.bag[D]or 0)>0 then return'bag'end
if i[D].home and by and(by[D]or 0)>0 then return'home'end
end
local function eS()local a,h=o.S(b.hero),b.person
if not a or h.housing=='none'or h.homeCid~=a then return nil end
local ac=bd.activeTownId==a and bd.activeTownData or bd.swapActiveTown(a)return ac and ac.locker
end
function Q.bonus(au)local g=0
for D,S in pairs(aa.bag)do if S>0 and i[D]then g=g+(i[D][au]or 0)end end
return O(g,30)end
function Q.has(au)for D,S in pairs(aa.bag)do if S>0 and i[D]and i[D][au]then return true end end return false end
function Q.liking(D,dz)local k=i[D]return k.like and k.like:find(tostring(dz),1,true)and 2 or(D+dz)%5==0 and 0 or 1,am[D][6]
end
function Q.gifts()local V={};for D,S in pairs(aa.bag)do if S>0 and i[D]and i[D].g then V[#V+1]=D end end;table.sort(V,function(t,v)return am[t][6]==am[v][6]and t<v or am[t][6]>am[v][6]end);return V end
function Q.tip(u)local q=o.Cities()[u]
for U,P in ipairs(am)do
local k=i[P[1]]if k and k.here==u%10 then return e(false,'"Take our own: '..b.lower(P[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local fz={}function Q.week(h,bi)local by,ai,bs=eS(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local q=o.city(b.hero)local aS,x=b.heat(b.hero),b.current()local ab=b.Jobs and b.Jobs.current
for D=bm,#am do
local k=i[D]
local ax=k.k~='now'and fx(D,by)if ax then
local e_=not(k.hot and aS<24)and not(k.cold and aS>0)and not(k.hands and not(ab and(ab.load or 1)>=2))and not(k.water and not(q and cs(q)))and not(k.home and not by)if e_ then
for d,n in pairs(k.wk or{})do ai[d]=ai[d]+n end
if k.craft and(k.craft[2]<=2 or I()%(k.craft[2]*7)<7)then bs[#bs+1]=k.craft[1]end
if k.bad and m(100)<=k.bad[1]then R.fx(h,k.bad[2],{});b.log(e(false,'Things'),C(k.bad[3]))end
end
if ax=='bag'then
local eK=k.lose and m(100)<=k.lose[1]and not(k.lose.city and(not q or q.class<k.lose.city))and not(b.jailed and b.jailed())
if eK then Q.take(D);b.log(e(false,'Things'),C(k.lose[2]));if bi then bi.note=C(k.lose[2])end
else
Q.w[D]=(Q.w[D]or k.n or 50)-1
if Q.w[D]<=0 then
Q.take(D)b.log(e(false,'Things'),e(am[D][2],am[D][3])..(k.dep==4 and e(false,': read and given to the neighbours.')or D and k.warm and e(false,': withered.')or k.dep==5 and e(false,': used up.')or e(false,': has served its time.')))
end
end
end
end
end
h.mood=N((h.mood or 60)+N(ai.mood,-5,7),0,100);h.stress=N((h.stress or 0)+N(ai.stress,-7,5),0,100)if ai.health>0 then T.heal(h,O(2,ai.health))end
h.energy=N(h.energy+N(ai.energy,-8,8),0,100);h.satiety=N((h.satiety or 50)+N(ai.satiety,0,14),0,100)
local a=ai.cash+(Q.cents or 0)local dD=a>=0 and G(a)or-G(-a)Q.cents=a-dD;h.cash=y(0,h.cash+dD)for d=1,O(2,#bs)do if T.craftLevel(h,bs[d])<45 then T.gainCraft(h,bs[d],1)end end
local aT=ci()for d in pairs(Q.sold)do if tonumber(d:match('^%d+:(%d+)'))~=aT then Q.sold[d]=nil end end
end
local fm,fb=T.stepEnergy,T.illnessRisk
function T.stepEnergy(h,a)local A=fm(h,a);if(aa.bag[bm+10]or 0)>0 then A=math.ceil(A*0.85)end;return A end
function T.illnessRisk(h,au)local w,aX=fb(h,au)local x=b.current()if(x==12 or x<=2)and((aa.bag[bm+11]or 0)>0 or Q.has('warmth'))then w=y(1,w-2)end
return w,aX
end
function Q.used(...)return(c.F[5062]or c.cold(5062,function()return am,dL,bm,i,Q,b,o,y,ci,ao,B end))(...)end
function Q.buyUsed(...)return(c.F[5063]or c.cold(5063,function()return c,am,i,Q,T,aa,e,bd,b,G,y end))(...)end
local function fg(...)return(c.F[5064]or c.cold(5064,function()return am,ay,dM,i,Q,T,aa,e,bd,C,b,o,G end))(...)end
local function bB()Q.w,Q.sold,Q.cents,Q.d,Q.line={},{},0,1,nil end
c.reg('goods',{reset=bB,week_end=Q.week,extra=function()local s={};for d in pairs(Q.sold)do s[#s+1]=d end;return{w=Q.w,s=s,c=B((Q.cents or 0)*100)}end,setExtra=function(f)bB();Q.w=f.w or{};for U,d in ipairs(f.s or{})do Q.sold[d]=1 end;Q.cents=(f.c or 0)/100 end,
screens={shop=fg},})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,aK,T,R,aC,b0,ap=b.World,b.Know,b.Hero,b.Scene,b.Week,b.Jobs,b.Transit
local m=R.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local aZ=25
local E
local function aD()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
E=aD()local j={}b.Band=j
function j.get()return E end
local cQ={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local cE={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local aP={{false,'fast'},{false,'slow'},{false,'funny'}}local dZ={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local d9={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local ea={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local a_={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}j.HALL=a_
function j.fame()local t,v=0,0
for d,q in ipairs(o.Cities())do if not q.ghost then t=t+(E.pop[d]or 0)*q.class;v=v+100*q.class end end
return v>0 and B(t/v*100)or 0
end
function j.rank(F)F=F or j.fame()return F>=60 and e(false,'a legend')or F>=35 and e(false,'stars')or F>=15 and e(false,'known in the region')or F>=4 and e(false,'local favourites')or e(false,'nobody knows you yet')
end
local function br(h,g)return N(B(h),0,g or 100)end
local function bp(u,g)if not u or not o.Cities()[u]then return end
E.pop[u]=br((E.pop[u]or 0)+g)if E.pop[u]==0 then E.pop[u]=nil end
end
j.addPop=bp
local function fj(u,g)local f,z=o.xy(o.cityHex(u))
for d,q in ipairs(o.Cities())do if d~=u and not q.ghost then
local t,v=o.xy(o.cityHex(d))local bt=(t-f)^2+(v-z)^2>(b.year>=1925 and 144 or 64)if not bt or b.Great and b.Great.mast()then bp(d,g*(bt and 0.15 or 0.3))end
end end
end
local function bz(g)for U,x in ipairs(E.m)do x.h=br(x.h+g)end end
local function aO()return T.craftLevel(b.person,aZ)end
local function bx()local s=aO()*0.5;local g=0
for U,x in ipairs(E.m)do g=g+x.s end
if#E.m>0 then s=s+g/#E.m*0.3+E.tie*0.2 else s=s+aO()*0.15 end
if b.Goods and b.Goods.has('music')then s=s+4 end
return N(s/10,0,10)end
j.level=bx
local function cc()local v;for U,s in ipairs(E.songs)do if not v or s.q*10+s.h>v.q*10+v.h then v=s end end;return v end
j.hit=cc
local function aV(g)local h=b.person;if h.energy<g+5 then b.err=e(false,'No strength left. Rest first.');return true end end
function j.start(aA,ac)return c.tx(function()E.on=true;E.name=aA;E.st=ac;E.day=I()if aO()<8 then T.gainCraft(b.person,aZ,8)end
b.log(e(false,'Music'),e(false,'You go on stage as '..aA..'.'))
if b.Past then b.Past.add(e(false,'On stage for the first time: '..aA..'.'))end
return true
end)end
function j.rehearse(...)return(c.F[5065]or c.cold(5065,function()return c,E,aZ,T,e,b,aC,br,m,bz,I,aO,aV end))(...)end
function j.compose(...)return(c.F[5066]or c.cold(5066,function()return c,E,aZ,T,e,C,d9,ea,b,aC,N,m,I,B,aO,aV end))(...)end
function j.people(...)return(c.F[5067]or c.cold(5067,function()return E,cE,C,b,ao end))(...)end
function j.hire(x)if#E.m>=4 then b.err=e(false,'There are five of you. A sixth will not fit on the poster.');return false end
if x.s>35+j.fame()and x.s>aO()+25 then b.err=e(false,'"With you? Some day. When people have heard of you."');return false end
return c.tx(function()E.m[#E.m+1]=x;E.tie=y(5,E.tie-12);b.err=x.n..e(false,' is with you now.');b.log(e(false,'Music'),b.err);return true end)
end
local function ch(d,aX)local x=table.remove(E.m,d);E.tie=y(5,E.tie-10);b.log(e(false,'Music'),x.n..': '..aX);return x end
function j.fire(d)return c.tx(function()ch(d,e(false,'you parted.'));bz(-6);return true end)end
local bk={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local dN={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local dQ={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local bE={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function j.halls(u)local q=o.Cities()[u];local af={}for d,r in ipairs(a_)do if q.class>=r[5]then af[#af+1]=d end end
return af
end
function j.crowd(u,d)local r,h=a_[d],E.pop[u]or 0
local cq=d==1 and 0.5 or N(0.3+h/100*0.8-(d-2)*0.07,0.06,1)if E.last[u]and I()-E.last[u]<28 then cq=cq*0.45 end
local q=o.Cities()[u]return y(3,O(r[2],B(r[2]*cq),B((q.live or q.pop)*0.25)))end
function j.play(...)return(c.F[5068]or c.cold(5068,function()return c,E,bk,a_,e,j,b,o,m,G,bx,I,B,aV end))(...)end
function j.effect(t)local k,h=E.gig,b.person
if not k.hall then k.hall,k.air=N(20+k.p*5,5,70),60 end
local dC=bk[k.q[k.i]][2]==t
local r=({22,14,10+B(bx()),9+B(h.stats[5]*0.7),k.hall>=60 and 34 or 20})[t]local cU=({-28,16,-14,8,-26})[t]if not dC then r=B(r/3)-2 end
if t==1 and k.prev==2 then r=r+9 end
if t==k.prev then r=B(r/2)-2 end
if k.air+cU<0 then r=-8 end
return r,cU,dC
end
function j.number(...)return(c.F[5069]or c.cold(5069,function()return c,E,bE,aZ,dQ,a_,T,e,j,C,b,o,aC,bp,br,N,m,G,y,bz,I,B,fj end))(...)end
function j.record(...)return(c.F[5070]or c.cold(5070,function()return c,E,e,b,o,cc,bx,I,B end))(...)end
local function ct()return E.m[1]and E.m[m(#E.m)]end
R.ext.pop=function(U,n)local a=o.S(b.hero);for d in pairs(E.pop)do bp(d,n)end;if a then bp(a,n)end;return e(false,'The group\'s fame ')..(n>0 and'+'or'')..n..'.'end
R.ext.band=function(U,n)bz(n);E.tie=br(E.tie+G(n/2));return e(false,'The group\'s spirits ')..(n>0 and'+'or'')..n..'.'end
R.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return E,e,R,m,ch,bx end)R.ext.muz=function(h,n)T.gainCraft(h,aZ,n);return T.craftName(aZ)..' +'..n..'.'end
local function a9(h)if not E.on or not h.alive then return end
for a,n in pairs(E.pop)do local g=n>5 and n*0.985 or n-0.2;E.pop[a]=g>0.5 and g or nil end
local F,ai=j.fame(),0
for d=#E.recs,1,-1 do local w=E.recs[d];ai=ai+w.q/100*(2+F*0.9)*w.w/40;w.w=w.w-1;if w.w<=0 then table.remove(E.recs,d)end end
ai=B(ai);E.roy=ai;if ai>0 then h.cash=h.cash+ai end
for U,s in ipairs(E.songs)do s.h=y(0,s.h-1)end
if#E.m>0 and I()-(E.gigDay or 0)>0 then
local cd=999;for U,P in pairs(E.last)do cd=O(cd,I()-P)end
if cd>35 then bz(-4)end
for d=#E.m,1,-1 do if E.m[d].h<=10 then local x=ch(d,e(false,'bored without concerts, left the group.'));b.err=x.n..e(false,' is no longer with you: no concerts for too long.')end end
end
if E.n>0 and I()>=E.next and not b.noEvents and not R.q[1]and not(b.jailed and b.jailed())and o.S(b.hero)then
local V={}for U,d in ipairs(R.names())do local P=d:sub(1,3)=='bd_'and R.mark(d);if P and(not P.group or#E.m>0)and(not P.big or F>=8)and(not P.year or b.year>=P.year)and d~=E.sc then V[#V+1]=d end end
table.sort(V)local d=V[m(#V)];local x=ct()if d and R.push(d,R.mark(d).group and{n=x.n,f=x.f,c=x.c}or{})then E.sc=d end
E.next=I()+21+m(21)end
end
b.Rules.add('gig',{false,'A concert'},{false,'Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
{false,'The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
{false,'The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})local function eO(...)return(c.F[5071]or c.cold(5071,function()return b end))(...)end
local function dw(...)return(c.F[5072]or c.cold(5072,function()return E,b,N,G,eO,O,B end))(...)end
local function ew(...)return(c.F[5073]or c.cold(5073,function()return c,E,bk,dN,a_,e,j,C,b,o,cc,B,dw end))(...)end
local function fl(...)return(c.F[5074]or c.cold(5074,function()return E,e,j,dZ,cQ,C,b,dw end))(...)end
local function ds(...)return(c.F[5075]or c.cold(5075,function()return E,a_,j,ap,o,I,B end))(...)end
j.routes=ds
function j.go(w)local h=b.person
if h.cash<w.cost then b.err=e(false,'The tickets cost ')..b.dollars(w.cost)..'.';return false end
b0.guardLeaveTown(o.cityHex(w.c),function()local aL,x=c.tx(function()h.cash=h.cash-(w.cost-w.tk.fare);return true end)aL,x=ap.buyTicket(w.tk)if aL then if b.person.alive and o.S(b.hero)==w.c and b.screen=='place'then b.screen='band';b.filter=1 end else b.err=x or b.err end
end)end
local function az(...)return(c.F[5076]or c.cold(5076,function()return E,aZ,a_,cE,aP,e,j,cQ,C,b,o,y,I,B,ds,aO,fl end))(...)end
c.reg('band',{reset=function()E=aD()end,week_end=a9,extra=function()return E end,setExtra=function(f)E=aD();for d,n in pairs(f)do E[d]=n end end,
deal_cards=function(aE)aE[#aE+1]={E.on and'«'..E.name..'»: '..j.rank()or e(false,'Music: form a group and tour'),function()b.open('band',1)end}end,screens={band=az,gig=ew},})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,aK,T,R,aC,aB,ay=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local m=R.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local l
local function aD()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
l=aD()local j={}b.Street=j
function j.get()return l end
local function cg(u)local q=o.Cities()[u or 0];return q and q.country or o.C(b.hero)end
local function aS(u)return l.heat[cg(u)]or 0 end
j.heat=aS
local function a8(u,g)local a=cg(u);l.heat[a]=N(aS(u)+(l.cop[u]and g>0 and B(g/2)or g),0,100)end
local function aA(g)l.rep=N(l.rep+g,0,100);if g>0 then b.Odds.xp(O(12,g*2))end end
j.name=aA
local function a7(h)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(h.inj and-12 or 0)+G(T.craftLevel(h,24)/4)+G(l.rep/8)end
local function be()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function bL()local g=0;for U,x in ipairs(l.gang)do g=g+x.s end;return g end
local function eP()local g=0;for U,n in pairs(l.turf)do if n>=100 then g=g+1 end end;return g end
function j.title()local d=eP()return d>=3 and e(false,'king of the streets')or d>0 and e(false,'boss of a town')or l.rep>=50 and e(false,'people step aside')or l.rep>=20 and e(false,'a known name')or l.rep>0 and e(false,'small fry')or e(false,'clean hands')
end
function j.boss(...)return(c.F[5077]or c.cold(5077,function()return l,C,o,ao end))(...)end
local function a0(u,en,eF,es,eg)local a=b.Odds.caught(u,14+(eg or 0))if m(100)>a then return false end
aB.openCase(u,en,eF,es,3);b.Politics.addFame(u,-5);return true
end
local function bh(A,eV)local h=b.person
if b.jailed and b.jailed()then return false end
if h.energy<A+8 then b.err=e(false,'No strength for such a job.');return false end
if l.last==I()then b.err=e(false,'Enough for today. The greedy are caught first.');return false end
return aC.spend(eV)end
local function bC(h,g)h.cash=h.cash+g;l.got=(l.got or 0)+g end
local function dg(Z,g)return y(1,B(g*({0,0.7,1,1.5})[Z+1]))end
function j.pocket()local u,h=o.S(b.hero),b.person
if not bh(8,60)then return false end
return c.tx(function()
l.last=I();l.jobs=l.jobs+1;h.energy=h.energy-8;a8(u,3)return b.Hands.gig('purse',{id='purse',c=u,lv=O(3,o.Cities()[u].class),dark=1,back='street'})end)end
function j.shoplift()local u,h=o.S(b.hero),b.person
if not bh(10,60)then return false end
return c.tx(function()l.last=I();l.jobs=l.jobs+1;h.energy=h.energy-10;a8(u,4)return b.Hands.gig('shelf',{id='shelf',c=u,lv=1,dark=1,back='street'})end)end
local function eA()local an,aw=b.Gigs.ENDS,b.Gigs.NAMES
aw.purse,aw.shelf,aw.burgle,aw.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom'}
an.purse=function(a,Z,k)if Z>0 then local g=dg(Z,3+m(5)+o.Cities()[k.c].class*4);bC(b.person,g);aA(1);return e(false,'The purse held ')..b.dollars(g)..e(false,' and a stranger\'s comb.')end
if a.quit then return e(false,'At least your conscience will sleep.')end
return a0(k.c,e(false,'Pickpocketing'),12,7,22)and e(false,'You were taken to the station, there will be a trial.')or e(false,'You broke free and did not look back for two blocks.')
end
an.shelf=function(a,Z,k)if Z>0 then
local g=dg(Z,5+m(5)+o.Cities()[k.c].class*5);bC(b.person,g);aA(1);b.person.rations=(b.person.rations or 0)+1
return e(false,'The things went for ')..b.dollars(g)..e(false,', and the sausage stayed with you.')..(Z==1 and a0(k.c,e(false,'Shoplifting'),16,8,-6)and e(false,' The owner remembered your face. There will be a trial.')or'')
end
if a.quit then return e(false,'The change was right.')end
return a0(k.c,e(false,'Shoplifting'),16,8,24)and e(false,'The station is across the road. There will be a trial.')or e(false,'You were chased out with a broom. A new one, from the same shop.')
end
an.burgle=function(a,Z,k)if Z>0 then j.enter(k.k,k.c,Z,k.n);k.back='burgle';return e(false,'The door opened. The house sleeps.')end
if a.quit then return''end
return a0(k.c,e(false,'Attempted burglary'),25,9,4)and e(false,'A neighbour with a lantern heard the creak. There will be a trial.')or e(false,'The dog behind the fence kept a tactful silence.')
end
an.big=function(a,Z,k)return j.raid(k.k,k.p,Z,a)end
end
function j.mug()local u,h=o.S(b.hero),b.person
if not bh(16,90)then return false end
l.last=I();l.jobs=l.jobs+1;h.energy=h.energy-16
local s=m(5)l.mark={k=s,n=6+m(8)+o.Cities()[u].class*5+(s==2 and 14 or 0)}
R.push('st_mug'..s,{m=l.mark.n});b.screen='scene'return true
end
local bH={{{false,'A clerk with a case. He holds it like a child.'},20,'bowler'},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'},10,'top'},
{{false,'A docker after his shift. His shoulders do not fit the lane.'},45,'cap'},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'},15,'scarf'},
{{false,'A retired soldier, marching in step with himself.'},60,'helm'},}for d,x in ipairs(bH)do
R.add({['st_mug'..d]={must=true,t={false,'The lane'},x=x[1],o={{{false,'Block the way'},function()j.meet(d);return e(false,'You stepped out of the shadow.')end,{'',''}},
d==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
b.Rules.add('mug',{false,'A robbery'},{false,'Fill the stranger\'s fear before his anger.'},{false,'Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
{false,'Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})local bk={{{false,'His hands are shaking.'},{false,'He swallowed and stepped back.'}},
{{false,'He looks around for somebody to call.'},{false,'He glances at the lit street.'}},{{false,'He clenched his fists.'},{false,'He took a step towards you.'}},
{{false,'He slowly reaches into his coat.'},{false,'His hand disappeared in a pocket.'}},}local dH={{false,'Demand the purse'},{false,'Block the way'},{false,'Lower your tone'},{false,'Hold his arm'}}
function j.meet(d)l.mark=l.mark or{k=d,n=15};l.mark.k=d
l.m={k=d,n=l.mark.n,fear=0,rage=bH[d][2]//4,left=7,cue=m(4),v=m(2)}b.screen='mug'end
local a2={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for J in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do a2[#a2+1]={J..'([ %.])',(J=='нашёл'and'нашла'or J..'а')..'%1'}end
a2[#a2+1]={'Он ','Она '};a2[#a2+1]={' он ',' она '}local function c9(s)if b.ru and l.m and l.m.k==4 then for U,h in ipairs(a2)do s=s:gsub(h[1],h[2])end elseif l.m and l.m.k==4 then s=s:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return s end
function j.mugOdds()local x=l.m;return N(62+B(a7(b.person)/2)+be()-bH[x.k][2],15,92)end
local function eY(x,fv,bQ)bQ=c9(bQ);x.over,x.win,x.say=true,fv,bQ;b.log(e(false,'Night'),bQ);return true end
function j.answer(...)return(c.F[5078]or c.cold(5078,function()return c,e,j,bH,l,b,o,be,a0,N,m,G,y,O,eY,aA,a7,I,B,bC,a8 end))(...)end
local function e0(p,f,z,A)p.lines(f-15,z+34,30,22,3);p.box(f-15,z+34,30,22)p.path({f-A*9,z+4,f-A*2,z+14,f-A*3,z+26});p.path({f+A*12,z+6,f+A*2,z+10})p.limb(f+A*12,z+16,6,f+A*26,z-6,5,2)
p.shape(p.soft({f-18,z-4,f+18,z-4,f+15,z+36,f-15,z+36},2),2)for d=0,3 do local t=f-13+d*9;p.limb(t,z+2,4.6,t+(d-1.5)*2.4,z-28-({2,7,8,1})[A>0 and d+1 or 4-d],4,2)end
end
local function eG(...)return(c.F[5079]or c.cold(5079,function()return  end))(...)end
function j.hands(...)return(c.F[5080]or c.cold(5080,function()return eG,e0 end))(...)end
local function ey(...)return(c.F[5081]or c.cold(5081,function()return dH,c,bk,e,j,l,C,b,G,c9 end))(...)end
j.kit={can=bh,take=bC,warm=a8,caught=a0,name=aA,nerve=a7,armed=be}local cC={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}
function j.recruits(u)local af,di={},b.year*12+b.current()for d=1,3 do local M=ao(u*19+d,di,#cC);local g=C(cC[M]);local cb
for U,x in ipairs(l.gang)do if x.n==g then cb=true end end;for U,x in ipairs(af)do if x.n==g then cb=true end end
if not cb then af[#af+1]={n=g,f=M==4 or M==6 or M==9,s=8+ao(u+d*5,di+1,22),l=60,c=u}end end
return af
end
function j.hire(x)local h=b.person;local b7=x.s*2
if#l.gang>=5 then b.err=e(false,'Five is plenty: the table is full.');return false end
if l.rep<5 then b.err=e(false,'"And who are you?" First make a name by deeds.');return false end
if h.cash<b7 then b.err=e(false,'An advance: ')..b.dollars(b7)..'.';return false end
return c.tx(function()h.cash=h.cash-b7;l.gang[#l.gang+1]=x;b.err=x.n..e(false,' is with you now.');return true end)end
local bU={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local b3={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function j.big(...)return(c.F[5082]or c.cold(5082,function()return c,bU,e,b3,l,b,o,bh,I end))(...)end
function j.raid(...)return(c.F[5083]or c.cold(5083,function()return c,bU,e,b3,l,C,b,o,a0,N,bL,m,G,aS,y,O,aA,a7,B,bC,a8 end))(...)end
function j.fight(...)return(c.F[5084]or c.cold(5084,function()return c,aB,e,j,l,b,o,be,bh,a0,N,bL,m,G,y,O,aA,a7,I,a8 end))(...)end
function j.bribe()b.Power.go({k='chief',back='street'})end
function j.income(u)local q=o.Cities()[u];local n=l.turf[u]or 0;return B(n/100*(6+q.class*11)*(n>=100 and 1.4 or 1))end
local function eI(h,t)if b.Odds.hit((b.Odds.run(62)))then return e(false,'You ran until the town ended. Then you came back.')end;h.cash=y(0,h.cash-t.m);h.health=y(6,h.health-12);return e(false,'They caught you at the second corner. You lost ')..b.dollars(t.m)..'.'end
local function ek(...)return(c.F[5085]or c.cold(5085,function()return e,b,be,m,y,aA,a7 end))(...)end
R.later('st_hit st_home st_ghost st_vend st_kid',115,function()return aB,e,l,R,b,o,ek,N,bL,m,eI,y,O,aA,I end)local function b8(h)if not h.alive or b.noEvents or R.q[1]or b.jailed and b.jailed()then return end
local u,q=o.S(b.hero),o.city(b.hero)if l.ghost and I()>=l.ghost then l.ghost=nil;R.push('st_ghost',{});return end
if l.vend and I()>=l.vend then l.vend=nil;if u then R.push('st_vend',{})end;return end
if not u or q.ghost or not q.d or I()<(l.hit or 12)then return end
local bg=7-q.d.safe
if bg<=0 then return end
if h.cash>=4 and m(1000)<=B(bg*1.5*((l.turf[u]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
l.hit=I()+25;R.push('st_hit',{m=O(120,y(3,B(h.cash*(15+m(20))/100)))})
elseif(h.housing=='own'or h.housing=='rent')and h.cash>=10 and I()>(l.lock or 0)and m(1000)<=bg then
l.hit=I()+25;R.push('st_home',{m=O(90,y(3,B(h.cash*0.2)))})end
end
local function a9(h,bi)for a,n in pairs(l.heat)do local g=n-(cg(o.S(b.hero))==a and 3 or 8);l.heat[a]=g>0 and g or nil end
if not h.alive then return end
local ai=0
local ce=b.jailed and b.jailed()for u,n in pairs(l.turf)do
ai=ai+j.income(u)if ce or#l.gang==0 or o.S(b.hero)~=u then n=n-(#l.gang>0 and I()%14<7 and 0 or 1)elseif n>=100 then n=101 end
l.turf[u]=n>0 and O(100,n)or nil
end
for u in pairs(l.cop)do local a=b.Power.chiefFee(u);if h.cash>=a then h.cash=h.cash-a else l.cop[u]=nil end end
local bj=0;for U,x in ipairs(l.gang)do bj=bj+3+G(x.s/8)end
if ce then bj=0;for U,x in ipairs(l.gang)do x.l=x.l-1 end end
l.inc=ai-bj
if h.cash+ai>=bj then h.cash=h.cash+ai-bj else h.cash=0;for U,x in ipairs(l.gang)do x.l=x.l-20 end end
for d=#l.gang,1,-1 do local x=l.gang[d];x.l=O(100,x.l+(l.inc>0 and 1 or-2))if x.l<=15 then table.remove(l.gang,d);local dp=m(3)==1;if dp then aB.openCase(o.S(b.hero)or x.c,e(false,'A tip from a former partner'),60,30,5)end
b.log(e(false,'Gang'),x.n..(dp and e(false,' went to the detective and told everything.')or e(false,' left without a word.')))end end
local u=o.S(b.hero)if u and not ce and not b.noEvents and aS(u)>=55 and m(100)<=aS(u)-45 then
aB.openCase(u,e(false,'Robbery and extortion'),80,25,3);a8(u,-30)local s=e(false,'A raid. You were dragged out of bed and given three days until the trial.');b.log(e(false,'Police'),s);if bi then bi.stopReason=s end
elseif l.rep>=10 and u and m(18)==1 and not R.q[1]then R.push('st_kid',{})end
end
local function az(...)return(c.F[5086]or c.cold(5086,function()return c,bU,e,j,b3,l,C,b,o,be,bL,G,aS,a7,B end))(...)end
c.reg('street',{wire=eA,reset=function()l=aD()end,day_step=b8,week_end=a9,
extra=function()return l end,setExtra=function(f)l=aD();for d,n in pairs(f)do l[d]=n end end,deal_cards=function(aE)aE[#aE+1]={e(false,'The street: ')..j.title(),function()if l.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=az,mug=ey},
})
end
do
local b=c.V
local G,O,y,B,N,ak=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,ao=b.L,b.roll
local o,ay,T,R,aC,Y,H=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local i,ad,X,m=H.G,H.act,H.finish,R.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local j={}b.Gigs=j
local l={day=-1,n=0}function j.get()return l end
local function eB(g)return Y.has('eye')or Y.s(6)>=g end
local ed={{false,'straight'},{false,'joint'},{false,'curve'},{false,'stop'}}
local cy={0,14,40,22}local a3={{false,'Undo the coat'},{false,'Two fingers in'},{false,'Draw the purse'},{false,'Into your sleeve'}}local dW={36,24,58,26}i.purse={name={false,'Someone else\'s pocket'}}
function i.purse.new(a,W)a.lv,a.st,a.al,a.pos,a.ds,a.dz,a.who,a.tr=W,0,0,1,2,0,m(9999),{}a.stop=13-W
for d=1,a.stop+1 do local w=m(100);a.tr[d]=w<=44 and 1 or w<=74+W*2 and 2 or w<=92-W*3 and 3 or 4 end
a.tr[a.stop]=4
local c0=false;for d=2,a.stop-1 do if a.tr[d]==3 then c0=true end end
if not c0 then a.tr[4+m(a.stop-6)]=3 end
end
local function cp(a)return 9-a.lv*2+(eB(7)and 2 or 0)end
function i.purse.noise(a)local g=B(dW[a.st+1]*(0.9+a.lv*0.15))-cy[a.tr[a.pos]]-Y.s(3)-(Y.has('soft')and 4 or 0)if a.dz>0 then g=B(g/2)end
return y(2,g)
end
local function dq(...)return(c.F[6001]or c.cold(6001,function()return e,N,m,X,y end))(...)end
function i.purse.work(a)a.msg=nil;local g=i.purse.noise(a);a.st=a.st+1
if a.st>=4 then a.al=a.al+g;X(a.al<30 and 3 or a.al<65 and 2 or 1,e(false,'The purse is in your sleeve. You got off at the next stop and even thanked the driver.'));return end
dq(a,g)end
function i.purse.wait(a)a.msg=nil;dq(a,-3)end
function i.purse.talk(a)if a.ds<=0 then return end
a.ds,a.dz,a.al=a.ds-1,2,a.al+4;a.msg=e(false,'"Could you tell me the time?" He reached for his watch.')
end
local function e9(f,z,q)b.ink(f,z+22,56,2);b.ink(f,z+40,56,2)if q==2 then b.cut(f+26,z+18,4,28);b.ink(f+24,z+18,2,28);b.ink(f+30,z+18,2,28)elseif q==3 then b.cut(f,z+20,56,24);for P=0,1 do for w=0,1 do local v=z+22+w*18+P;b.line(f,v,f+20,v-2);b.line(f+20,v-2,f+38,v-8);b.line(f+38,v-8,f+56,v-18)end end
elseif q==4 then b.ink(f+27,z-4,3,24);b.box(f+18,z-12,21,14);b.bold(f+18,z-13,e(false,'S'),21,13,true)end
end
function i.purse.draw(...)return(c.F[6002]or c.cold(6002,function()return cy,i,e,a3,C,ed,b,ad,O,e9,cp end))(...)end
i.load={name={false,'Loading'}}local b_={{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},
{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},
{'cart',{false,'Load a trailer'},{false,'The owner is in a hurry, the driver is at lunch.'},'load',150,22,0.9,21},{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},
{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},
{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},
{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},
{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the trailer is narrow.'},'load',180,22,1,10,{11,3}},{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}j.JOB=b_
local function b5(D)for U,ab in ipairs(b_)do if ab[1]==D then return ab end end end
function j.pay(u,ab)return y(2,B((ay.meanWeeklyWage(o.Cities()[u])or 20)/5*ab[7]))end
function j.offers(...)return(c.F[6003]or c.cold(6003,function()return b_,b,I,ao end))(...)end
function j.take(...)return(c.F[6004]or c.cold(6004,function()return c,H,T,e,l,b,o,aC,b5,y,I end))(...)end
j.ENDS,j.NAMES={},{}c.mods.street.wire()function j.title(a)local ab=b5(a.gig.id);return ab and C(ab[2])or j.NAMES[a.gig.id]and C(j.NAMES[a.gig.id])or nil end
function j.done(...)return(c.F[6005]or c.cold(6005,function()return T,e,j,Y,l,C,b,b5,O,B end))(...)end
function j.leave(k)if H.kept then H.cur=H.kept;H.kept=nil end;b.screen=k.back or(o.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local cB={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in papers'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
j.GAME=cB
local function az(...)return(c.F[6006]or c.cold(6006,function()return cB,e,j,Y,l,C,b,o,G,I,B end))(...)end
local function b8()local a=H.cur;if a and a.gig and not a.stars and I()>=(a.day or 0)+1 then a.quit=1;H.finish(0,e(false,'Time ran out and the job fell apart by itself.'));H.cur=nil end end
local function a9(h,bi)local u=o.S(b.hero);local q=u and o.Cities()[u]if not h.alive or not q or q.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and h.cash<6 and h.health>15 then
local g=y(5,B((ay.meanWeeklyWage(q)or 20)*(0.3+Y.s(1)*0.02)))
h.cash=h.cash+g;h.energy=y(10,h.energy-12)if I()>=(l.poor or 0)then l.poor=I()+28;b.log(e(false,'Day labour'),e(false,'No money left. You unloaded wagons for ')..b.dollars(g)..e(false,' a week. Enough for bread, not for dreams.'))end
end
if h.cash<12 and h.health<45 and I()>=(l.bed or 0)then
l.bed=I()+35;h.illness=y(0,(h.illness or 0)-2);T.heal(h,22)b.log(e(false,'The charity ward'),e(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
c.reg('gigs',{week_end=a9,reset=function()l={day=-1,n=0}end,day_step=b8,extra=function()return l end,setExtra=function(f)l={day=-1,n=0};for d,n in pairs(f or{})do l[d]=n end end,deal_cards=function(aE)local u=o.S(b.hero);if u and not o.Cities()[u].ghost then aE[#aE+1]={e(false,'Odd jobs: today\'s board'),b.go('gigs')}end end,
screens={gigs=az},})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,T,R,aC,Y=b.World,b.Hero,b.Scene,b.Week,b.Odds
local m=R.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local j={}b.Ring=j
local l
local function aD()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
l=aD()function j.get()return l end
local aP={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}j.KIND=aP
local bW={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local cJ={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local eb={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function dj(F)return F.k==2 and cJ[2]or cJ[1]end
function j.foe(au)local g=O(9,l.r[au]+1);return g,bW[g],2+g*1.05+(au==3 and 0.5 or 0)end
function j.prize(u,au)local g=j.foe(au);local fs=b.Civic.meanWeeklyWage(o.Cities()[u])or 20;return y(3,B(fs/5*(0.8+g*0.45)*aP[au][6]*(0.8+Y.s(5)*0.04)))end
function j.can(...)return(c.F[6007]or c.cold(6007,function()return aP,e,l,b,o,I end))(...)end
function j.start(...)return(c.F[6008]or c.cold(6008,function()return c,T,e,j,Y,l,C,b,o,aC,I,B end))(...)end
function j.think()local F=l.f
local aV=F.ebr<25
F.m=aV and({3,3,1,4})[m(4)]or({1,1,2,2,2,3,4,F.ehp<F.meh*0.4 and 3 or 1})[m(8)]
F.tl=m(100)<=N(44+Y.s(6)*5+(Y.has('eye')and 12 or 0)-F.n*2,60,96)and F.m or m(4)end
local dX={{{0.7,0.7},{0.5,0.9},{0.1,0},{0.8,0.1}},{{0.9,0.5},{1.1,1.1},{0.7,0},{0.1,0.8}},{{0,0.1},{0,0.7},{0,0},{0,0}},{{0.1,0.8},{1,0.1},{0.1,0},{0,0}},
}local dK={7,13,-9,5}function j.act(...)return(c.F[6009]or c.cold(6009,function()return c,dK,aP,e,j,dX,Y,l,C,b,N,m,y,O,dj,B end))(...)end
function j.yield()if not l.f or l.f.over then return false end;return c.tx(function()l.f.quit=l.f.rd==1;return j.over(false,false)end)end
function j.over(...)return(c.F[6010]or c.cold(6010,function()return bW,T,aP,e,Y,l,C,b,m,G,y,O,B end))(...)end
R.later('ring_fix',116,function()return e,Y,l,R,b,o,m,y,I end)
local function a9(h)if not h.alive or b.noEvents or R.q[1]or l.w<3 or I()-l.last>40 or not o.S(b.hero)then return end
if m(9)==1 then local g=15+l.w*4;R.push('ring_fix',{n=b.dollars(g),m=g})end
end
local dI={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bN={}local function eE(...)return(c.F[6011]or c.cold(6011,function()return dI,c,b,G,y,O,B end))(...)end
local function ei(f,z,P,dm,cX)
local as=dm+(cX and 10 or 0)+(P>0 and 100 or 0)local h=bN[as]if not h then
h={};local g=0
eE(f,z,P,dm,cX,function(t,v,J,r,a)h[g+1],h[g+2],h[g+3],h[g+4],h[g+5]=t,v,J,r,a;g=g+5 end)bN[as]=h
end
if b.dry then return end
for d=1,#h,5 do if h[d+4]==1 then b.ink(h[d],h[d+1],h[d+2],h[d+3])else b.cut(h[d],h[d+1],h[d+2],h[d+3])end end
end
local function eD(...)return(c.F[6012]or c.cold(6012,function()return c,bW,aP,e,j,l,C,eb,b,ei,G,y,dj,B end))(...)end
local function az()if l.f then b.screen='fight';return end
if next(bN)then bN={}end
local u=o.S(b.hero);local q=u and o.Cities()[u]if not q or q.ghost then b.screen='map';return end
b.header(e(false,'Fights'),e(false,'wins ')..l.w..e(false,' · losses ')..l.l..(l.won>0 and e(false,' · earned ')..b.dollars(l.won)or''))b.text(16,68,e(false,'Strength ')..Y.s(1)..e(false,' · endurance ')..Y.s(2)..e(false,' · dexterity ')..Y.s(3)..e(false,' · drill ')..T.craftLevel(b.person,24),448,17)
local z=94
for d,S in ipairs(aP)do
local g,ct,W=j.foe(d);local aL,x=j.can(d)b.card(8,z,464,172);b.Face.who(14,z+8,0.72,{name='foe'..g..d,cid=1,fem=false,age=22+g*2,craftId=3})b.bold(104,z+8,C(S[1])..(l.ch[d]and e(false,' · champion')or e(false,' · rung ')..g..e(false,' of 9')),360,19)
b.wrapAt(C(S[2]),104,z+34,356,19,2)b.text(104,z+76,C(ct[1])..e(false,', power ')..B(W)..e(false,' · prize ')..b.dollars(j.prize(u,d)),360,16)if aL then
b.btn(14,z+106,222,58,e(false,'Step in'),function()j.start(d,0)end)local ac=y(2,G(O(b.person.cash,j.prize(u,d)*2)))
if b.person.cash>=2 then b.btn(244,z+106,222,58,e(false,'With a stake ')..b.dollars(ac),function()j.start(d,ac)end)end
else b.wrapAt(x,20,z+112,436,22,2)end
z=z+180
end
b.text(16,z+4,e(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
b.bottom(b.back)end
c.reg('ring',{reset=function()l=aD()end,week_end=a9,extra=function()return l end,setExtra=function(f)l=aD();for d,n in pairs(f or{})do l[d]=n end;for d=1,3 do l.r[d]=l.r[d]or 0 end end,deal_cards=function(aE)local u=o.S(b.hero);if u and not o.Cities()[u].ghost then aE[#aE+1]={e(false,'Boxing, wrestling, cellar fights'),b.go('ring')}end end,
screens={ring=az,fight=eD},})
end
do
local b=c.V
local G,O,y,B,N,ak=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local o,R,b0,Y,H,p,at,_=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local i,ad,X,m=H.G,H.act,H.finish,R.dice
local function C(n)return e(n[1],n[2])end
local aJ,aF,aM=math.sin,math.cos,math.pi
i.cut={name={false,'An operation'},at={438,412}}_.add('cut',i.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'Each step opens vessels; the drops show how much strength is lost each move. A clamp goes on at once, but there are only two. Tying a clamped vessel costs a move while the rest bleed. After three moves a clamp slips.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and lose 8 more strength each move. The more strength is left, the better.'})
local ag={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local a3={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local bc={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function i.cut.new(a,W)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost,a.ct=W,m(#ag),100,0,{},2,2,15-W,0,{}for d=1,#bc do a.v[d]=0;a.ct[d]=0 end
a.s={}
end
local function b6(a)local g=2;for d=1,#bc do if a.v[d]==2 then g=g-1 end end;return g end
i.cut.clamps=b6
local function dd(a)local g=0;for d=1,#bc do if a.v[d]==1 then g=g+a.s[d]*2 end end;return g+(a.sleep<=0 and 8 or 0)end
local function ck(...)return(c.F[6013]or c.cold(6013,function()return e,bc,b,o,m,X,dd end))(...)end
function i.cut.step(...)return(c.F[6014]or c.cold(6014,function()return e,bc,b,m,X,ck end))(...)end
function i.cut.tap(a,d)a.ct=a.ct or{}
if a.v[d]==1 then
if b6(a)==0 then b.err=e(false,'Both clamps are in use. Tie a vessel and one is free.');return end
a.v[d],a.ct[d]=2,0;a.msg=e(false,'The clamp holds.');return
else a.v[d]=3;a.msg=e(false,'Tied.')end
ck(a)end
local function e2(...)return(c.F[6015]or c.cold(6015,function()return at,p,ak,aF,aM,aJ end))(...)end
function i.cut.draw(...)return(c.F[6016]or c.cold(6016,function()return ag,i,e,p,bc,a3,C,b,ad,b6,aF,G,dd,O,ck,e2,aM,B,aJ end))(...)end
i.tune={name={false,'A melody'},at={440,67}}_.add('tune',i.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local a1={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function i.tune.new(a,W)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[W],0,0,{},1
local d=m(5);for M=1,a.last do a.q[M]=d;local s=m(4)==1 and 2 or 1;d=d+(m(2)==1 and s or-s);if d<1 then d=1+s elseif d>5 then d=5-s end end
end
local function e3()
for A=-1,1,2 do local f=240+A*222
p.shape({f-3,128,f,118,f+3,128,f,133},1,1);p.solid(f-3,135,6,20);p.shape({f-9,151,f+9,151,f+5,158,f-5,158},3);p.path({f,158,f,168,f-A*6,172})end
for d=0,4 do local f=54+d*93;p.path({f,136,f,356})end
p.box(22,130,436,228);p.box(17,126,446,237)
p.lines(8,120,464,6,2);p.box(8,116,464,11)p.lines(8,364,464,12,2);p.box(8,363,464,14)end
function i.tune.draw(...)return(c.F[6017]or c.cold(6017,function()return e,a1,p,C,b,ad,X,G,y,e3,B end))(...)end
i.quiz={name={false,'The seating'},at={440,67}}
_.add('quiz',i.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the eleventh patience runs out.'})local dS={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function cV(t,v)local f,z,av,n=(t-1)%3,G((t-1)/3),(v-1)%3,G((v-1)/3);return ak(f-av)+ak(z-n)==1 end
local function aH(ax,h)for d=1,6 do if ax[d]==h then return d end end end
local function ca(ax,J)local s=aH(ax,J[1])if J[2]==1 then return cV(s,aH(ax,J[3]))elseif J[2]==2 then return not cV(s,aH(ax,J[3]))elseif J[2]==3 then return s<=3 elseif J[2]==4 then return s>3 elseif J[2]==5 then return s%3==1 else return s%3==0 end
end
local function bK(ax,V)local g=0;for U,J in ipairs(V)do if ca(ax,J)then g=g+1 end end;return g end
i.quiz.content=bK
local function bM()local V,aG={1,2,3,4,5,6},{};for d=1,6 do aG[d]=table.remove(V,m(#V))end;return aG end
function i.quiz.new(...)return(c.F[6018]or c.cold(6018,function()return bK,bM,m,ca end))(...)end
function i.quiz.swap(...)return(c.F[6019]or c.cold(6019,function()return e,bK,X end))(...)end
function i.quiz.draw(...)return(c.F[6020]or c.cold(6020,function()return i,dS,e,C,b,ad,bK,X,G,ca,y end))(...)end
i.lock={name={false,'A lock'},at={440,67}}_.add('lock',i.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function i.lock.new(a,W)local g=2+W;a.a,a.s,a.on={},{},1
for d=1,g do a.a[d]=3+m(6);a.s[d]=0 end
a.left=g*3+4-W+(Y.s(3)>=7 and 1 or 0)+(Y.has('pick')and 2 or 0)end
function i.lock.push(...)return(c.F[6021]or c.cold(6021,function()return e,b,X end))(...)end
function i.lock.word(a,d)local P=a.a[d]-a.s[d];return P==0 and e(false,'set')or P<=2 and e(false,'tight')or P<=4 and e(false,'springy')or e(false,'easy')end
local function ej(g)
local J=G(400/g)for d=1,g do local f=40+(d-0.5)*J;p.box(f-21,138,42,226)end
for A=-1,1,2 do p.ball(240+A*208,134,6,2);p.ball(240+A*208,366,6,2)end
p.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);p.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
p.slope(20,122,440,252,7);p.box(20,122,440,252);p.box(14,116,452,264)end
function i.lock.draw(...)return(c.F[6022]or c.cold(6022,function()return i,e,Y,p,C,b,ad,ej,X,G,y,B end))(...)end
i.safe={name={false,'A safe'},at={440,67}}_.add('safe',i.safe.name,{false,'Find three numbers on the dial quickly and carry out as many bags as you can.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
{false,'The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})local bn,bT=16,6
function i.safe.new(a,W)a.left,a.i,a.t,a.bags=16-W+(Y.has('pick')and 2 or 0),1,{},0;a.a=m(bn)end
local function bf(t,v)local P=ak(t-v);return O(P,bn-P)end
i.safe.away=bf
function i.safe.listen(...)return(c.F[6023]or c.cold(6023,function()return e,bn,bf,m,X,y end))(...)end
function i.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=bT or a.left<=0 then X(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=bT and e(false,'You carried out everything, even the sign "Till closed".')or e(false,'The watchman was jingling his keys as the last bag went out of the window.'))end
end
local function fr(...)return(c.F[6024]or c.cold(6024,function()return p,bn,aF,G,aM,aJ end))(...)end
function i.safe.draw(...)return(c.F[6025]or c.cold(6025,function()return bT,i,e,p,bn,b,ad,aF,X,aM,B,aJ,fr end))(...)end
i.shelf={name={false,'The shop'},at={440,67}}_.add('shelf',i.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. After 32 moves the shop closes and it all goes back. The dearer the loot, the better.'})
local b1={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}local cR={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}
local function bS(a,f,z)local w=b1[a.m][z];return not w or f<1 or f>6 or w:sub(f,f)=='#'or z==6 and w:sub(f,f)~='D'end
local function dB(M)M=(M-1)%18+1;if M<=5 then return M,1 elseif M<=9 then return 6,M-5 elseif M<=14 then return 6-(M-10),5 else return 1,5-(M-15)end end
local function bP(a)local f,z=dB(a.o);local av,n=dB(a.o+a.d);local c3,c4=av-f,n-z;local af={}if a.blind==0 then for d=1,3+a.seen do local t,v=f+c3*d,z+c4*d;if bS(a,t,v)or v>5 then break end;af[t*10+v]=true end end
return af,f,z,c3,c4
end
local function dx(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local w=m(100);a.nx=w<=6+a.lv*4 and 3 or w<=16+a.lv*6 and 2 or 1
end
i.shelf.sees,i.shelf.wall,i.shelf.THING=bP,bS,cR
function i.shelf.new(a,W)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=W,m(2),5+m(3),1,1,0,{},0,0,0,2+(Y.has('soft')and 1 or 0),0
a.x,a.y=b1[a.m][6]:find('D'),6
local bA,bt={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(bA,m(#bA))]=d end
for d=3,4 do a.g[table.remove(bt,m(#bt))]=d end
end
local cO=32
local function dv(...)return(c.F[6026]or c.cold(6026,function()return e,Y,cO,b,N,X,bP end))(...)end
function i.shelf.go(...)return(c.F[6027]or c.cold(6027,function()return e,C,cR,b,ak,X,bP,dv,dx,bS end))(...)end
local function fp(...)return(c.F[6028]or c.cold(6028,function()return at,p end))(...)end
local function fe(av,n)for d=1,5 do local q=d/6;at.line({av+q,n+0.08,0,av+q,n+0.92,0})end
end
function p.board(J,r,ah)for d=0,J do at.line({d,0,0,d,r,0})end;for d=0,r do at.line({0,d,0,J,d,0})end
local t,v={at.P(0,0,0)},{at.P(J,0,0)};local A={at.P(0,r,0)}
p.path({A[1],A[2],A[1],A[2]-ah,t[1],t[2]-ah,v[1],v[2]-ah,v[1],v[2]});p.path({t[1],t[2],t[1],t[2]-ah})at.hatch(t[1],t[2]-ah,v[1],v[2]-ah,v[1],v[2]-ah+6,t[1],t[2]-ah+6,5)end
function i.shelf.draw(...)return(c.F[6029]or c.cold(6029,function()return i,at,e,b1,p,cO,b,ak,ad,X,G,y,bP,fe,dv,dx,fp,bS end))(...)end
_.add('till',i.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
i.till.at={440,67}local cz={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function ep(...)return(c.F[6030]or c.cold(6030,function()return cz,b,aF,aM,B,aJ end))(...)end
local function eq()for d=0,3 do for S=0,2 do p.box(384+d*17,168+S*13,11,8)end end
p.box(388,132,60,18);p.box(380,126,76,28);p.shape({374,220,380,158,456,158,464,220},2);p.lines(364,222,104,12,3);p.box(364,220,104,16)p.shape({182,236,190,222,226,218,234,236},3);p.path({196,221,200,208,216,206,220,219})p.lines(8,238,464,10,2);p.box(8,236,464,13)
for d=0,5 do p.box(16+d*76,340,68,14)end;p.box(8,334,464,26)end
function i.till.draw(...)return(c.F[6031]or c.cold(6031,function()return cz,H,e,p,C,b,ad,ep,eq,G end))(...)end
local function eM(...)return(c.F[6032]or c.cold(6032,function()return p,G,B end))(...)end
_.add('seek',i.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A board with 1 means the next square. Beyond three steps a board only says "4+", so the corners tell little.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})i.seek.at={440,67}function i.seek.draw(...)return(c.F[6033]or c.cold(6033,function()return H,b0,e,p,b,ad,m,G,eM end))(...)end
_.add('pipes',i.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
_.add('lathe',i.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
_.add('order',i.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
_.add('truth',i.truth.name,{false,'Find the guilty one.'},{false,'The top line says how many of the four told the truth. Try the blame on each: the guilty one is the one with whom exactly that many statements come true. Tap them.'},{false,'Two tries. The second one earns a single star; after two mistakes the guilty one walks away.'})
_.add('purse',i.purse.name,{false,'Get the purse out in four moves of the hand on a tram, before its owner gets off.'},{false,'You see the track ahead. Each move of the hand makes noise and the shaking of the car hides it: a joint a little, a stop more, a curve best. The third move is the loudest; keep it for a curve. Waiting calms him. Distracting halves the noise for two moves.'},{false,'Suspicion full: you are caught. A worried man pats his pocket: he buttons up, and with the purse in your hand you are caught. His stop: he is gone.'})
_.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local an={}b.Escape=an
local aw=7
an.N=aw
local function bR(t,v,q)local g=v-t;q=q%(2*g);return q<=g and t+q or v-(q-g),q<g and 1 or-1 end
function an.light(A,d,q)q=q+A.o[d]if d==1 then q=q%12;if q<3 then return 2+q,2 elseif q<6 then return 5,2+q-3 elseif q<9 then return 5-(q-6),5 else return 2,5-(q-9)end end
return(bR(2,6,q)),A.row
end
function an.guard(A,q)local f,P=bR(1,aw,q+A.o[3]);return f,A.gr,P end
function an.seen(A,f,z,q)if not A.box[f*10+z]then for d=1,2 do local t,v=an.light(A,d,q);if ak(t-f)+ak(v-z)<=1 then return d end end end
local t,v,P=an.guard(A,q)return v==z and(t==f or t+P==f)and 3 or nil
end
function an.solve(...)return(c.F[6034]or c.cold(6034,function()return an,aw end))(...)end
function an.new()local A
for d=1,40 do
A={x=1+m(2),y=aw,t=0,gx=2+m(4),o={m(12),m(8),m(12)},row=2+m(3),gr=3+m(2),box={},left=0+(Y.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if A.row==A.gr then A.row=A.row==3 and 5 or 3 end
for U=1,7-d//10 do local t,v=m(aw),1+m(aw-2);A.box[t*10+v]=1 end
if not an.seen(A,A.x,A.y,0)then local g=an.solve(A);if g and g>=9 then break end end
b.pause(1)end
return A
end
function an.go(...)return(c.F[6035]or c.cold(6035,function()return c,an,e,aw,b,ak end))(...)end
local bX,bY,d0,d1=32,19,240,198
local function fy(...)return(c.F[6036]or c.cold(6036,function()return an,at,aw,p,ak end))(...)end
local function eu(...)return(c.F[6037]or c.cold(6037,function()return an,bX,bY,e,aw,d0,d1,p,_,b,fy end))(...)end
c.reg('play',{screens={escape=eu}})_.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. A dodge punishes a heavy blow, a quick one catches a dodger, a guard stops a quick one and a heavy one breaks a guard. No single move wins a fight. Heavy blows use up breath, a guard gives it back.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function p.hall(...)return(c.F[6038]or c.cold(6038,function()return p end))(...)end
end
do
local b=c.V
local G,O,y,B,N,ak=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,H,p,at,_=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local i,X,ad,m=H.G,H.finish,H.act,b.Scene.dice
local function C(n)return e(n[1],n[2])end
local bV={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
{3,{false,'It was out the same evening, by six.'}},{4,{false,'The benches, the brooms and the well of water burned.'}},{5,{false,'The stove is of wood and was lit every day.'}}},
{{false,'A jubilee, a note for the paper'},{{false,'Born in 1890, a miller\'s child.'},{false,'Went to school at seven.'},{false,'Left to study in 1908, aged eighteen.'},{false,'Married a teacher in 1914.'},{false,'Their daughter was born in 1920.'},{false,'Turned forty in 1930.'}},
{2,{false,'Took a university degree at seven.'}},{5,{false,'Their daughter got married in 1920.'}},{6,{false,'Turned a hundred in 1930.'}}},{{false,'Delivery note for fish'},{{false,'The fish is fresh, caught this morning.'},{false,'Carried on ice, the ice did not melt.'},{false,'Twelve barrels, all sound.'},{false,'Pike on top, carp below.'},{false,'Received by Fomin the storekeeper, sober.'},{false,'The smell is decent.'}},
{1,{false,'The fish is fresh, caught last summer.'}},{2,{false,'Carried on ice, the ice was boiling.'}},{3,{false,'Twelve barrels, all thirteen sound.'}}},
{{false,'Minutes of the meeting about the fence'},{{false,'Opened at noon, nine people came.'},{false,'For the new fence: seven.'},{false,'Against: two, they live by the fence.'},{false,'Nobody abstained.'},{false,'It was decided to paint it green.'},{false,'Closed at one in the afternoon, all alive.'}},
{2,{false,'For the new fence: fifteen.'}},{4,{false,'All nine abstained.'}},{6,{false,'Closed the same day, at ten in the morning.'}}},{{false,'A horse\'s papers'},{{false,'A mare, five years old.'},{false,'Black, without a spot.'},{false,'Four legs, all shod.'},{false,'Had a foal last year.'},{false,'Afraid of geese and music.'},{false,'Carries milk and knows the way herself.'}},
{2,{false,'Black, white all over.'}},{3,{false,'Four legs, all six shod.'}},{4,{false,'Carried the mail twenty years ago.'}}},{{false,'Timetable of a steamer'},{{false,'Leaves at eight in the morning.'},{false,'First stop at ten, half an hour.'},{false,'Second at noon, dinner.'},{false,'Third at three in the afternoon.'},{false,'Last stop at six in the evening.'},{false,'At night the steamer sleeps at the pier.'}},
{2,{false,'First stop at seven in the morning, half an hour.'}},{4,{false,'Third at eleven in the morning.'}},{6,{false,'At night the steamer stands in a forest.'}}},
{{false,'Cabbage soup for the canteen'},{{false,'Cut up cabbage and onion.'},{false,'Cover with water and put on the fire.'},{false,'Add salt when it boils.'},{false,'Cook for an hour on a low fire.'},{false,'Take it off and let it stand.'},{false,'Serve hot, with sour cream.'}},
{2,{false,'Cover with water, do not light the stove.'}},{3,{false,'Add salt when it freezes.'}},{6,{false,'Serve an hour before cooking.'}}},{{false,'Report of the night watchman'},{{false,'Came on at ten in the evening.'},{false,'Heard an owl at midnight, wrote it down.'},{false,'Walked round the store at two, the locks are whole.'},{false,'Drank tea at four, alone.'},{false,'It grew light at six.'},{false,'Went off at seven in the morning.'}},
{3,{false,'Walked round the store at two without leaving the chair.'}},{4,{false,'Drank tea at four, alone, the three of us.'}},{5,{false,'The sun set at three in the night.'}}},
{{false,'A last will'},{{false,'I, Matthew Ellis, of sound mind.'},{false,'I leave the house to my elder daughter.'},{false,'The garden to the younger: she planted it.'},{false,'The watch to my grandson, it still goes.'},{false,'The dog to nobody: she will decide herself.'},{false,'Signed before two witnesses.'}},
{1,{false,'I, the late Matthew Ellis, write this myself.'}},{3,{false,'The garden to the younger: I never had one.'}},{6,{false,'Signed before two witnesses, all alone.'}}},
{{false,'An application for a patent'},{{false,'A bicycle for two.'},{false,'Two wheels, and two saddles.'},{false,'The front one steers, the back one pedals.'},{false,'One brake, but a good one.'},{false,'Tested on a hill with a neighbour.'},{false,'The neighbour is well and asks for more.'}},
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}H.DOC=bV
local dR={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}i.ledger={name={false,'Find the mistake'},at={440,67}}_.add('ledger',i.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function du(...)return(c.F[6039]or c.cold(6039,function()return bV,m end))(...)end
function i.ledger.new(a,W)local t={1,2,3};a.kind={}
for d=1,3 do a.kind[d]=table.remove(t,m(#t))end
a.lv,a.i,a.miss,a.z=W,1,0,a.z;du(a)end
local function eh(...)return(c.F[6040]or c.cold(6040,function()return e,b,ad,X,du end))(...)end
local function c7(...)return(c.F[6041]or c.cold(6041,function()return p end))(...)end
local function fk(...)return(c.F[6042]or c.cold(6042,function()return p end))(...)end
function i.ledger.draw(...)return(c.F[6043]or c.cold(6043,function()return bV,dR,e,p,C,b,eh,G,c7,fk end))(...)end
i.scale.at={440,67}_.add('scale',i.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local cT,cS={22,27,33,40},{24,31,39,48}local function ft(f,k,d,s)local J,r=cT[d]*s/2,cS[d]*s;local g=J*0.4
p.box(f-J*0.62,k-r*0.5,J*1.24,r*0.36)p.shape({f-J,k,f-J,k-r*0.58,f-g,k-r*0.68,f-g*0.7,k-r*0.8,f+g*0.7,k-r*0.8,f+g,k-r*0.68,f+J,k-r*0.58,f+J,k},1)p.ball(f,k-r*0.9,g,1,r*0.12)end
function i.scale.draw(...)return(c.F[6044]or c.cold(6044,function()return H,e,p,C,b,cS,cT,ak,ad,N,X,G,O,ft end))(...)end
_.add('field',i.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. You must finish on the square with the flag: it takes the last step only. Trees, ponds and houses are passed by, and some stand in the middle. Tapping the previous square takes a step back.'},
{false,'Everything covered, ending on the flag: done. Up to two steps back is brilliant. At a dead end go back, or leave it at that.'})
local bX,bY=46,32
function i.field.draw(...)return(c.F[6045]or c.cold(6045,function()return H,bX,bY,at,e,p,b,ak,ad,X,G end))(...)end
i.load.at={440,67}_.add('load',i.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the trailer. Tap it on the trailer and it comes back to the yard. The trailer takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: two stars, one in an easy load. What is left after that somebody else will take.'})
function i.load.new(a,W)a.trips,a.trip,a.w,a.on,a.lv=W==1 and 2 or 3,1,{},{},W
a.cap=70+m(6)*5;local fi=({4,2,1})[W]or 2
local a4={}for U=1,a.trips do
local g=2+m(2);local a6=a.cap-m(fi)+1
for d=g,2,-1 do local t=y(8,O(a6-8*(d-1),B(a6/d*(60+m(80))/100)));a4[#a4+1]=t;a6=a6-t end
a4[#a4+1]=a6
end
while#a4>0 do a.w[#a.w+1]=table.remove(a4,m(#a4));a.on[#a.w]=0 end
end
local function er(f,k,s)local x=s/2;local A=y(4,B(s*0.12))p.box(f-s*0.3,k-s*0.66,s*0.6,s*0.32)p.path({f-x+A,k-A,f+x-A,k-s+A});p.path({f-x+A+5,k-A,f+x-A,k-s+A+5})
for d=1,3 do p.path({f-x+A+(s-2*A)*d/4,k-A,f-x+A+(s-2*A)*d/4,k-s+A})end
p.path({f-x+A,k-A,f+x-A,k-A,f+x-A,k-s+A,f-x+A,k-s+A,f-x+A,k-A})p.box(f-x,k-s,s,s)end
local function fu(f,z,w)p.ball(f,z,5);for d=0,5 do local t=d*math.pi/3;p.ball(f+math.cos(t)*11,z+math.sin(t)*11,2)end
p.ball(f,z,w*0.5,2);p.ball(f,z,w*0.6,2);p.ball(f,z,w,1)end
function i.load.draw(...)return(c.F[6046]or c.cold(6046,function()return e,p,b,ad,er,X,G,y,O,fu end))(...)end
i.dx.at={440,67}_.add('dx',i.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local aY={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local bb={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local a1={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local d4={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local d6={1,1,1,2,2,3,2,3,3,1}function i.dx.draw(...)return(c.F[6047]or c.cold(6047,function()return aY,H,e,a1,d4,p,bb,d6,C,b,ad,m,X,G,c7,y end))(...)end
end
do
local b=c.V
local G,O,y,B,N,ak=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local o,T,R,ap,Y,_,aC=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local m,bo=R.dice,b.Sky
local function C(n)return e(n[1],n[2])end
local K={cur=nil,film=nil}b.Way=K
local bl={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
{{false,'The footbridge has fallen in. One plank is left and a note: "it holds".'},{{false,'Across the plank'},{},{false,'It holds. Whoever wrote it knew.'},{3,62},{h=-4,st=5,t=20},{false,'It did hold. Until you. You are drying and thinking of the author.'}},{{false,'Look for a ford'},{t=40,e=-5},{false,'A cow found the ford. You followed her.'}}},
{{false,'Two men come towards you. They walk too much in step and look at your bag.'},{{false,'Walk straight and look them in the eye'},{m=6},{false,'They remembered they were going the other way.'},{5,50},{rob=30,st=12},{false,'They liked your eyes. They liked the purse better.'}},{{false,'Run across the field'},{e=-10,t=15},{false,'They did not follow over ploughed land: their boots were new.'},{2,68},{rob=30,h=-5,e=-10},{false,'They caught you at the second furrow. They gave the hat back.'}}},
{{false,'An apple tree by the road. Nobody\'s, apart from a sign "mine".'},{{false,'Fill your pockets'},{s=12,r=1},{false,'Sour. But plenty.'},{3,70},{s=6,h=-3,m=-3},{false,'The sign did not lie. The owner has a dog, too.'}},{{false,'Pass by'},{m=3},{false,'Somebody behind the tree praised you.'}}},
{{false,'A cloud lay down on the road, and the first drop went right down your collar.'},{{false,'Wait under a tree'},{t=45,e=4},{false,'A hare and a postman were there already. They moved over.'}},{{false,'Walk on, you are not sugar'},{h=-4,st=3},{false,'Not sugar. Yet you got soft.'}}},
{{false,'An old woman carries two baskets and pretends they are light.'},{{false,'Carry them'},{t=25,e=-6,s=25,m=8},{false,'There were bricks in the baskets. She gave you a pie, just as weighty.'}},{{false,'Say hello'},{},{false,'"Good health to you," she said with reproach.'}}},
{{false,'Fresh tracks on the road, with claws. The bushes ahead went quiet.'},{{false,'Sing loudly'},{m=5},{false,'The bushes left. Their ear was good.'},{5,64},{h=-10,st=12,hurt=1},{false,'The song was not liked. You fought it off with a stick.'}},{{false,'Go round by the field'},{t=35,e=-6},{false,'The field was calm, and had more tracks.'}}},
{{false,'A man sits on a stone mending his shoe. "I am walking round the world, three years so far to this county."'},{{false,'Share your food'},{r=-1,m=12,st=-8},{false,'He gave you a map. It shows every well and one bakery.'}},{{false,'Wish him luck'},{m=3},{false,'He wrote the wish down. He has a whole book of them.'}}},
{{false,'A purse lies in the ditch. A fine one. Suspiciously dry.'},{{false,'Pick it up'},{c=4,m=4},{false,'Four dollars inside and a note: "do not waste it".'},{6,60},{c=-3,st=6},{false,'A string, laughter in the bushes. You paid the boys for the lesson.'}},{{false,'Leave it'},{m=2},{false,'The bushes sighed, disappointed.'}}},
{{false,'A fork. The signpost has been turned, and not long ago.'},{{false,'Go by the sun'},{m=4},{false,'The sun did not let you down. You set the sign straight.'},{4,66},{t=50,e=-8},{false,'The sun went behind a cloud and you went into a bog.'}},{{false,'Wait for somebody'},{t=35,e=3},{false,'A passer-by showed the way and asked who had turned the sign.'}}},
},wheels={{{false,'A nail. One on the whole road, and you found it.'},{{false,'Stop and change the wheel'},{t=5,fix='wheel'},{false,'You kept the nail so nobody else would get it.'}},{{false,'Go on as it is'},{k=-2},{false,'You got there. The wheel now has a character.'}}},
{{false,'A herd is crossing. The herdsman sleeps on the last cow.'},{{false,'Wait'},{t=25,m=2},{false,'Sixty-two went by. One came back for another look.'}},{{false,'Squeeze through'},{t=5},{false,'You got through. A cow licked the glass.'},{3,58},{k=-1,t=15,m=-3},{false,'Horns left an autograph on the side.'}}},
{{false,'A man with a cello thumbs a lift. The cello is taller than he is.'},{{false,'Take him'},{c=2,m=8,t=8},{false,'He played all the way. It came out better on the bumps.'},{6,78},{rob=25,st=10},{false,'There was a gun in the case. And a very polite request.'}},{{false,'Drive past'},{m=-2},{false,'The cello watched you go.'}}},
{{false,'A knocking under the seat. Even, as if somebody wants to get out.'},{{false,'Stop and look'},{t=25,e=-4},{false,'The last owner\'s screwdriver. He must have looked for it.'}},{{false,'Sing louder than the knock'},{m=3},{false,'At the second verse the knock gave up.'},{6,50},{k=-2,t=20},{false,'At the second verse it fell off.'}}},
{{false,'The road is washed out. Some men with a horse are waiting and do not even hide it.'},{{false,'Pay and pass · $2'},{c=-2,t=10},{false,'They pulled you through. The horse got its share.'}},{{false,'At full speed'},{m=6},{false,'You flew over. The men clapped, the horse did not.'},{3,48},{k=-2,c=-3,t=40},{false,'You stuck halfway. The price went up.'}}},
{{false,'Someone comes out of the mist. He drives in the middle and seems to be reading.'},{{false,'Sound the horn and keep to the side'},{st=3},{false,'You passed each other. He waved the book.'},{3,74},{k=-2,h=-8,hurt=1},{false,'The book was more interesting. You are in the ditch.'}},{{false,'Stop and let him by'},{t=10},{false,'He stopped beside you and finished the chapter.'}}},
{{false,'Some boys sell water at a well that is free.'},{{false,'Buy · $1'},{c=-1,m=6,st=-4},{false,'Advice came with it: a pit beyond the hill. They did not lie.'}},{{false,'Draw it yourself'},{t=5},{false,'The bucket was theirs, too. You came to terms.'}}},
{{false,'A man in a cap takes a toll at the bridge. The cap belongs to another uniform.'},{{false,'Pay · $2'},{c=-2},{false,'He wrote a receipt. On the back was somebody\'s school test.'}},{{false,'Ask for his papers'},{m=8},{false,'He had none. The bridge opened by itself.'},{5,60},{c=-4,st=5},{false,'He had them. With the fine it cost more.'}}},
},}K.EV=bl
K.EV=bl
local function bJ(...)return(c.F[6048]or c.cold(6048,function()return e,ap,b,N,m,G,y,O end))(...)end
local function fo(f,a)local s={}local function J(n,fc,ez)if n and n~=0 then s[#s+1]=e(fc,ez)..' '..(n>0 and'+'or'')..n end end
J(f.t,'минут','minutes');J(f.e,'бодрость','energy');J(f.h,'здоровье','health');J(f.s,'сытость','food');J(f.c,'$','$');J(f.r,'пайки','rations');J(f.k,'состояние машины','vehicle')return s[1]and' ('..table.concat(s,', ')..')'or''end
function K.locked()return K.cur~=nil end
function K.start(...)return(c.F[6049]or c.cold(6049,function()return c,e,bo,ap,b,o,K,m,y,B end))(...)end
local function bD(a,M)if not a.sky then a.sky=bo.make(a.path)end;return a.sky[M or a.i+1]or 1 end
local function aW(a)return a.v and ap.getVehicle(a.v)or nil end
function K.plan(...)return(c.F[6050]or c.cold(6050,function()return T,bo,ap,b,o,G,y,B,aW,bD end))(...)end
function K.town(a)local s=o.S(b.hero);local q=s and o.Cities()[s];return q and not q.ghost and s or nil end
local cL={{false,'a jar with something alive'},{false,'a letter with three seals'},{false,'a cake that must not be tilted'},{false,'spectacles for somebody\'s granny'},{false,'a violin without a case'}}
local function X(...)return(c.F[6051]or c.cold(6051,function()return e,cL,C,ap,b,o,K,G,B end))(...)end
function K.stop()local a=K.cur;if not a then return false end;return c.tx(function()X(a,a.msg);return true end)end
local function c1(h)if not h.alive and(h.deathCause==nil or h.deathCause=='exhaustion')then h.deathCause='road'end;if not h.alive then K.cur=nil end;return not h.alive end
function K.limit(a)return(a.m=='ride'and aW(a)and aW(a).kind=='car'and 24 or 22)*60 end
function K.go(...)return(c.F[6052]or c.cold(6052,function()return c,bl,e,ap,b,o,K,bJ,m,X,G,y,aW end))(...)end
function K.answer(...)return(c.F[6053]or c.cold(6053,function()return c,bl,e,Y,C,b,K,bJ,N,c1,m,fo,aW end))(...)end
function K.rest(...)return(c.F[6054]or c.cold(6054,function()return c,e,b,K,bJ end))(...)end
local function ff(a)if K.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and aW(a)and aW(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function K.night(...)return(c.F[6055]or c.cold(6055,function()return c,e,b,aC,K,N,c1,O,ff end))(...)end
function K.fuel(...)return(c.F[6056]or c.cold(6056,function()return e,ap,b,K,aW end))(...)end
function K.onward()local a=K.cur
if not a then return false end
local cp=a.seen
for U=1,90 do
if not K.go(a.sp or 1)then break end
if K.cur~=a or a.broken or a.ev or a.msg or a.seen~=cp or bD(a)~=bD(a,a.i)then break end
b.pause(3)end
return true
end
local function fa(...)return(c.F[6057]or c.cold(6057,function()return o end))(...)end
local function fh(t,v)local cu,cv=o.xy(t);local dF,dG=o.xy(v);local P=y(ak(cu-dF),ak(cv-dG));local h={}
for d=0,P do h[d+1]=1+B(cu+(dF-cu)*d/P)+B(cv+(dG-cv)*d/P)*b.cols end
return h
end
local d3={rail='train',air='plane',bus='bus',lift='lorry'}function K.roll(...)return(c.F[6058]or c.cold(6058,function()return b,o,K,fa,fh end))(...)end
function K.tick()local F=K.film
if not F then return false end
F.wait=nil
local c8=G(#F.path/2)if F.ev and F.at+F.step>c8 then F.ev=nil;F.at=y(1,c8);b.screen='scene';return true end
F.at=F.at+F.step
if F.at>=#F.path then return K.land()end
return true
end
function K.land()
local F=K.film;if not F then return false end
K.film=nil;b.err=F.err
local s=F.back or(o.S(b.hero)and'place'or'map')b.screen=F.ev and'scene'or s~='way'and s or o.S(b.hero)and'place'or'map'return true
end
function K.force(s)local F=K.film
if F then
if s=='way'then return nil end
if s=='scene'and not F.ev and b.Scene.q[1]then return nil end
if s~='scene'then F.back=s end
return'way'end
if K.cur and s~='way'and not(s=='hands'and K.cur.broken)then return'way'end
end
local function bR(F)if F.wait then return end
F.wait=true
local aL,w=pcall(function()return ctx:after(F.m=='air'and 500 or 420,function()
if K.film~=F or not F.wait or b.task then F.wait=nil;return end
b.run(function()return b.ready(b.act(K.tick))end,false)end)end)F.hand=not aL or w==false
end
local function dA(...)return(c.F[6059]or c.cold(6059,function()return bo,b,o,y,O end))(...)end
local function eJ(f,z,eQ,n,x)b.text(f,z,eQ,130,15);b.box(f+120,z+2,98,12);local g=G(94*N(n,0,x)/x);if g>0 then b.ink(f+122,z+4,g,8)end
end
_.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function ev(...)return(c.F[6060]or c.cold(6060,function()return e,d3,C,b,o,K,G,y,O,bR,dA end))(...)end
local function az(...)return(c.F[6061]or c.cold(6061,function()return c,bl,e,cL,_,bo,C,ap,b,o,K,ev,G,eJ,B,aW,dA,bD end))(...)end
K.wx,K.apply=bD,bJ
c.reg('way',{
reset=function()K.cur,K.film=nil,nil end,extra=function()return{c=K.cur}end,setExtra=function(f)K.cur,K.film=f.c,nil end,screens={way=az},})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ao=b.L,b.roll
local o,T,bG,dU,p,at,Y=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local j,aB=b.Street,b.EduLaw
local ba,m=j.kit,b.Scene.dice
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
local bF={{{false,'A cottage on the outskirts'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{false,'A flat above a shop'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{false,'The doctor\'s house'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{false,'The factory owner\'s mansion'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}j.DWELL=bF
local dV={hall={3,{false,'an umbrella and change in a coat'},{false,'gloves, both for one hand'}},
kitchen={8,{false,'silver spoons, one bent'},{false,'a jar of grain with notes in it'}},living={12,{false,'a mantel clock'},{false,'a portrait in a frame: the frame is good'}},
bed={24,{false,'a box of rings'},{false,'a watch on the night table, next to an ear'}},books={14,{false,'an old atlas with gilt edges'},{false,'money between the pages, at the word "honesty"'}},
office={30,{false,'an envelope under the bills'},{false,'a signet ring and a wad of bonds'}},nursery={3,{false,'a piggy bank. You felt awkward'},{false,'a plush hare with a coin sewn in'}},
work={10,{false,'a set of chisels in velvet'},{false,'a micrometer, dear and exact'}},shop={18,{false,'the takings in a tea tin'},{false,'a box of the best gloves'}},
gym={6,{false,'a cup for the second place'},{false,'signed boxing gloves'}},bath={4,{false,'a bottle of scent, nearly full'},{false,'a silver soap dish'}},
garage={11,{false,'tools and a can of petrol'},{false,'a headlamp in its box, new'}},empty={9,{false,'a box of old letters, coins beneath'},{false,'a painting with its face to the wall'}},
}local function dr(d)return d=='hall'and e(false,'Hall')or dU.roomName(d)end
function j.plan(...)return(c.F[6062]or c.cold(6062,function()return bF,b,G,I,ao end))(...)end
local function c_(w)local g=0;for U,aU in ipairs(w)do g=g+#aU end;return g end
local function aH(r,M)for F,aU in ipairs(r.b.r)do if M<=#aU then return F,M end;M=M-#aU end end
local function cl(r,F,a)local g=a;for d=1,F-1 do g=g+#r.b.r[d]end;return g end
function j.near(r,M)local F,a=aH(r,M);local af,aU={},r.b.r[F]if a>1 then af[#af+1]=M-1 end;if a<#aU then af[#af+1]=M+1 end
for U,f in ipairs(r.b.st[F]or{})do if f==a then af[#af+1]=cl(r,F+1,a)end end
for U,f in ipairs(r.b.st[F-1]or{})do if f==a then af[#af+1]=cl(r,F-1,a)end end
return af
end
local function bO(r,t,v)for U,d in ipairs(j.near(r,t))do if d==v then return true end end end
function j.onward(t,v,r)r=r or j.get().h
if t==v then return t end
local bu,S={[t]=t},{t}for U,w in ipairs(S)do for U,d in ipairs(j.near(r,w))do if not bu[d]then bu[d]=w;S[#S+1]=d end end end
if not bu[v]then return t end
while bu[v]~=t do v=bu[v]end
return v
end
local function cf(r,M)local F,a=aH(r,M);return r.b.r[F][a]end
b.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},{false,'Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})
function j.scout(d)local u=o.S(b.hero)if not u or d>o.Cities()[u].class+1 then b.err=e(false,'There are no such houses here.');return false end
j.look=d;b.screen='houses';return true
end
function j.burgle(...)return(c.F[6063]or c.cold(6063,function()return c,ba,e,j,b,o,I end))(...)end
local function ex(...)return(c.F[6064]or c.cold(6064,function()return bF,bG,e,j,C,b,o,c_ end))(...)end
function j.enter(...)return(c.F[6065]or c.cold(6065,function()return c,e,j,b,c_,m,cf,B end))(...)end
local function de(r,aX)local h=b.person
r.over=true;ba.warm(r.c,aX and 14 or 7);ba.take(h,r.got)if r.got>0 then ba.name(aX and 1 or 3)end
r.case=ba.caught(r.c,e(false,'Burglary'),40+r.got,12+r.k*4,aX and 35 or-12)b.log(e(false,'Night'),e(false,'A stranger\'s house. Taken: ')..b.dollars(r.got)..'.')
end
local function cr(...)return(c.F[6066]or c.cold(6066,function()return e,j,y,O end))(...)end
local function dn()return B(Y.s(3)*0.8+T.craftLevel(b.person,24)/16+(Y.has('soft')and 4 or 0))end
local function bq(r)return not r or r.over or r.met end
function j.step(...)return(c.F[6067]or c.cold(6067,function()return c,e,j,b,bq,m,bO,cf,y,aH,dn,dr,cr end))(...)end
function j.search(...)return(c.F[6068]or c.cold(6068,function()return c,e,dV,j,C,b,bq,m,cf,y,dn,B,cr end))(...)end
function j.still()local r=j.get().h;if bq(r)then return false end;return c.tx(function()r.note,r.say=e(false,'You keep still and count someone\'s breaths.'),nil;cr(r,0);return true end)end
function j.out(...)return(c.F[6069]or c.cold(6069,function()return c,e,j,Y,b,bq,de,y,aH end))(...)end
function j.awake(...)return(c.F[6070]or c.cold(6070,function()return c,aB,ba,e,j,Y,b,N,m,G,de,y,I,aH end))(...)end
local bv
local function e4(r)
local df=r.up==2 and not r.over and r.own
local as=r.k..':'..r.b.n..':'..r.c..':'..r.at..':'..r.own..':'..r.up..(r.over and 1 or 0)..(r.got>0 and 1 or 0)..(r.dog or 0)if bv and bv.k==as then return bv.out end
local cx=bG.BASE
local af=bG.build(r.b,r.c,function(w,al,aN,dE)
local function ax(M)local F,a=aH(r,M);return dE+(a-1)*al,cx-(F-1)*aN end
local dy=O(56,aN-10)if not r.over then
local f,k=ax(r.at)p.man(f+al/2-(r.at==r.own and al*0.24 or 0),k-4,dy,{coat=1,hat='cap',arms={16,48,-15,40},hold=r.got>0 and function(ar,K)p.ball(ar(-18),K(44),7,3)end or nil})
end
local f,k=ax(r.own)if df then p.man(f+al/2+(r.at==r.own and al*0.2 or 4),k-4,dy,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(ar,K)for d=0,7 do local t=d*0.785;p.path({ar(26)+math.cos(t)*8,K(60)+math.sin(t)*8,ar(26)+math.cos(t)*16,K(60)+math.sin(t)*16})end;p.ball(ar(26),K(60),5,2)end})
elseif not r.over then
p.ball(f+17,k-22,4,2)if r.up==1 then for d=0,2 do p.path({f+24+d*8,k-32-d*4,f+28+d*8,k-37-d*4,f+32+d*8,k-32-d*4})end
else for d=0,2 do local t,v=f+26+d*9,k-36-d*8;p.path({t,v,t+6,v,t,v+6,t+6,v+6})end end
end
if r.dog then local av,n=ax(r.dog);p.shape({av+al-34,n-4,av+al-34,n-13,av+al-16,n-14,av+al-14,n-21,av+al-6,n-19,av+al-6,n-13,av+al-11,n-11,av+al-11,n-4},1)end
b.pause(3)for F,aU in ipairs(w)do for a=1,#aU do
local t,v=dE+(a-1)*al,cx-(F-1)*aN
if a<#aU then p.shape({t+al-4,v-42,t+al+4,v-42,t+al+4,v-3,t+al-4,v-3},2)end
for U,S in ipairs(r.b.st[F]or{})do if S==a then
local g=7;local J,q=O(34,al*0.42),aN/g;local s=t+al*0.5
p.shape({s+J-12,v-aN-2,s+J+8,v-aN-2,s+J+8,v-aN+3,s+J-12,v-aN+3},2)local h={s,v-3};for d=1,g do h[#h+1]=s+(d-1)*J/g;h[#h+1]=v-d*q;h[#h+1]=s+d*J/g;h[#h+1]=v-d*q end
for d=g,1,-1 do h[#h+1]=s+d*J/g;h[#h+1]=v-d*q+q*1.7>v-3 and v-3 or v-d*q+q*1.7 end
p.shape(h,4)
end end
end end
end,function(f,z,al,aN,F,a)local M=cl(r,F,a)if not r.over and M~=df and M~=r.at then p.slope(f+3,z+3,al-6,aN-6,8)end
end)bv={k=as,out=af}return af
end
local function az(...)return(c.F[6071]or c.cold(6071,function()return c,bF,bG,at,e,j,C,b,bq,O,e4,aH,dr,B end))(...)end
c.reg('night',{reset=function()bv,j.look=nil,nil end,screens={burgle=az,houses=ex}})
end
do
local b=c.V
local G,O,y,B,N,ak=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,H,p,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,X,ad,m=H.G,H.finish,H.act,b.Scene.dice
local o,T,ap,aj=b.World,b.Hero,b.Transit,b.Gigs
local aJ,aF,aM=math.sin,math.cos,math.pi
local function C(n)return e(n[1],n[2])end
local function I()return b.elapsed or 0 end
i.wire={name={false,'The circuit'},at={438,64}}_.add('wire',i.wire.name,{false,'Join every device to the fuse with the same number.'},
{false,'Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
{false,'The wire on the reel is counted. The less you relay, the higher the mark.'})local dO,dP={0,1,0,-1},{-1,0,1,0}function i.wire.new(...)return(c.F[6072]or c.cold(6072,function()return dO,dP,b,ak,m,G end))(...)end
local function dl(a,M)for d,h in ipairs(a.p)do if h[1]==M or h[2]==M then return d,true end;for U,ab in ipairs(a.l[d])do if ab==M then return d,false end end end
for U,ab in ipairs(a.b)do if ab==M then return 0,true end end
end
function i.wire.left(a)local g=a.m-a.cut;for U,V in ipairs(a.l)do g=g-y(0,#V-1)end;return g end
local function bO(a,d)local V,h=a.l[d],a.p[d];return#V>1 and(V[#V]==h[1]or V[#V]==h[2])end
i.wire.joined=bO
function i.wire.tap(...)return(c.F[6073]or c.cold(6073,function()return i,e,b,ak,X,G,bO,y,dl end))(...)end
local function et(...)return(c.F[6074]or c.cold(6074,function()return p,aF,aJ end))(...)end
local function eL(a)local s=G(O(438/a.w,400/a.h));return s,G(240-s*a.w/2),130 end
local function fw(...)return(c.F[6075]or c.cold(6075,function()return b,ak,y,O end))(...)end
function i.wire.draw(...)return(c.F[6076]or c.cold(6076,function()return i,e,p,b,ad,et,X,G,eL,dl,fw end))(...)end
i.wheel={name={false,'Change the wheel'},at={438,64}}
_.add('wheel',i.wheel.name,{false,'Take off the flat wheel and put on the spare. Make fewer than four mistakes.'},{false,'First decide whether the car needs a support. Then undo the nuts: the number on a nut is how many turns it still needs. After each turn take the next nut but one, not a neighbour and not the same one: the good ones are ringed. Think ahead so as not to get stuck.'},
{false,'There is one drop of oil: after it any nut may be taken. No mistakes is three stars, each mistake costs.'})local a3={{false,'Support'},{false,'Undo'},{false,'Lift'},{false,'Tighten'}}
local cM={{{false,'A bottle from the boot rolled off down the road by itself and vanished round the bend.'},{false,'The car went after the bottle. You caught it by the ditch.'}},
{{false,'It rained at night. Your heel sank into the roadside up to the lace.'},{false,'The jack went down, the car stayed where it was. You dug it out.'}},
{{false,'A dry level road, fit for dancing. The grasshoppers have begun.'},{false,'You put it there, stood a while and took it away. All was steady anyway.'}}}
function i.wheel.new(a,W)a.st,a.where,a.n,a.err,a.oil,a.last=1,m(3),{0,0,0,0,0},0,1,nil
local d=m(5)local function c6(P)d=(d-1+P)%5+1;a.n[d]=a.n[d]+1 end
for U=1,5 do c6(2)end
for U=1,1+W*2 do c6(m(2)==1 and 2 or 3)end
end
local function bg(a,aX)a.err=a.err+1;a.msg=aX
if a.err>=4 then X(0,e(false,'The wheel is jammed askew. The nuts lie in the grass, and two of them are grasshoppers.'));return true end
end
function i.wheel.prop(a,d)a.put=d~=3 and a.where==d and d or nil
if a.where==d then a.msg=d==3 and e(false,'Right: it is level here.')or d==1 and e(false,'Stones under the wheels. The car thought better of leaving.')or e(false,'A board under the jack. It will not sink now.')
else if bg(a,C(cM[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function i.wheel.across(a,d)return not a.last or(d-a.last)%5==2 or(d-a.last)%5==3 end
function i.wheel.nut(...)return(c.F[6077]or c.cold(6077,function()return i,e,b,bg,X end))(...)end
function i.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for S=1,5 do a.n[S]=1 end end
local function fq(f,z,w,eH)if eH then p.ball(f,z,5,1);p.ball(f,z,w*0.5,2);p.ball(f,z+3,w+5,1,w-5);return end
p.ball(f,z,5,1);for d=0,4 do local t=d*2*aM/5;p.ball(f+aF(t)*w*0.36,z+aJ(t)*w*0.36,2.5,1)end
p.ball(f,z,w*0.58,2);p.ball(f,z,w,1)end
local function fd(...)return(c.F[6078]or c.cold(6078,function()return p,b,aF,aM,aJ,fq end))(...)end
local ar,ee,d5=240,280,140
local function eo(...)return(c.F[6079]or c.cold(6079,function()return i,p,d5,b,ar,ee,ad,aF,aM,B,aJ end))(...)end
function i.wheel.draw(...)return(c.F[6080]or c.cold(6080,function()return i,e,cM,p,a3,C,b,ad,eo,fd end))(...)end
i.motor={name={false,'The engine is silent'},at={438,64}}_.add('motor',i.motor.name,{false,'Find what broke, replace it and start the engine.'},{false,'The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
{false,'A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})local d2={{{false,'Tank'},{false,'Tap'},{false,'Pump'},{false,'Filter'},{false,'Carburettor'}},{{false,'Battery'},{false,'Cable'},{false,'Coil'},{false,'Distributor'},{false,'Plugs'}}}
function i.motor.new(a,W)local g=W==1 and 1 or W==2 and m(2)or 2
a.f,a.s={},{};while#a.f<g do local t,v=m(2),m(5);if not a.f[1]or a.f[1][1]~=t or a.f[1][2]~=v then a.f[#a.f+1]={t,v}end end
a.all,a.t,a.wrong,a.looks=g,14+g*16,0,0
end
local function cZ(a,w,d)for M,F in ipairs(a.f)do if F[1]==w and F[2]==d then return M end end end
function i.motor.flows(a,w,d)for S=1,d do if cZ(a,w,S)then return false end end;return true end
local function as(w,d)return w*10+d end
local function aV(a,g)a.t=a.t-g;if a.t<=0 and not a.stars then X(0,e(false,'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.'));return true end end
function i.motor.look(a,w,d)if a.s[as(w,d)]then return end;a.looks=a.looks+1;a.s[as(w,d)]=i.motor.flows(a,w,d)and 1 or 2;a.msg=a.s[as(w,d)]==1 and e(false,'It comes through. All is sound up to here.')or e(false,'Dry and dark. The fault is somewhere before.');aV(a,3)end
function i.motor.swap(a)local w,d=a.pr,a.pk;if not w then return end
local M=cZ(a,w,d);a.pr,a.pk=nil,nil
if M then
table.remove(a.f,M);for S=1,5 do if a.s[as(w,S)]==2 then a.s[as(w,S)]=nil end end
a.msg=e(false,'The old part fell to pieces in your hands. It was the one.')
else a.wrong=a.wrong+1;a.msg=e(false,'You took it off and held it to the light: sound. You put in a new one, a pity.')end
aV(a,8)end
function i.motor.start(a)if#a.f==0 then X(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,e(false,'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.'));return end
a.msg=i.motor.sign(a);aV(a,2)end
function i.motor.sign(a)local t,v=not i.motor.flows(a,1,5),not i.motor.flows(a,2,5)return t and v and e(false,'It does not catch, the plugs are dry and dark: neither petrol nor spark.')or t and e(false,'There is a spark but the plugs are dry: no petrol comes.')or e(false,'It smells of petrol, but there is no spark.')
end
local function e1(...)return(c.F[6081]or c.cold(6081,function()return p,ak end))(...)end
function i.motor.draw(...)return(c.F[6082]or c.cold(6082,function()return i,e,d2,p,C,b,ad,aF,as,e1,aM,aJ end))(...)end
local aq={}b.Fix=aq
local bb={wheel={{false,'A bang, and the car began to limp. A flat tyre.'},{false,'A wheel quietly left the game. It says "everlasting" on it.'}},motor={{false,'The engine coughed and fell silent as if it remembered an insult.'},{false,'Something sighed under the bonnet, and one could hear the grasshoppers.'}}}
function aq.breakdown(a,au)a.broken=au or(m(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..C(bb[a.broken][m(2)])end
local function aO()local h=b.person;local g=y(T.craftLevel(h,6),T.craftLevel(h,19));return g>=35 and 1 or g>=12 and 2 or 3 end
aq.level=aO
function aq.begin(au,D,ah,eW)if H.cur and not H.cur.stars then H.kept=H.cur end
H.cur=nil
local k={id=D,lv=aO(),back=ah,hard=1};for d,n in pairs(eW or{})do k[d]=n end
return H.gig(au,k)end
function aq.price(a,ah)local ab=b.Jobs.current;local n=ah=='way'and ap.getVehicle(a.v);return n and ap.fixCost(n)or y(2,B((ab and ab.weeklyPay or 30)*0.12))end
local function dc(a,ah,q)if ah=='run'then b.Runs.lose(a,q)else b.Way.apply(a,{t=q})end end
function aq.self(a,ah)if a.tried then return false end;return c.tx(function()a.msg=nil;return aq.begin(a.broken,'fix_'..ah,ah)end)end
function aq.hire(a,ah)
local g=aq.price(a,ah)if b.person.cash<g then b.err=e(false,'The mechanic asks for ')..b.dollars(g)..e(false,'. You do not have that much.');return false end
return c.tx(function()b.person.cash=b.person.cash-g;dc(a,ah,50);a.broken,a.tried=nil,nil;a.msg=e(false,'The mechanic came, hummed and struck once. He took the money for knowing where.');return true end)
end
function aq.wait(a,ah)return c.tx(function()if ah=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else dc(a,ah,150)end
a.broken,a.tried=nil,nil;a.msg=e(false,'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.');return true
end)end
function aq.panel(...)return(c.F[6083]or c.cold(6083,function()return aq,e,b end))(...)end
function aq.service(n)local h,g=b.person,ap.fixCost(n)if n.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if h.cash<g then b.err=e(false,'You need ')..b.dollars(g)..'.';return false end
return c.tx(function()h.cash=h.cash-g;n.cond=O(10,n.cond+4);ap.syncHere();b.err=e(false,'Mended. The bill is longer than the list of faults.');return true end)
end
function aq.garage(...)return(c.F[6084]or c.cold(6084,function()return c,aq,e,b,m,I end))(...)end
aj.NAMES.fix_run,aj.NAMES.fix_way,aj.NAMES.fix_home={false,'By the roadside'},{false,'By the roadside'},{false,'With your own hands'}
local function bw(Z)if Z>0 then T.gainCraft(b.person,6,Z);return T.craftName(6)..' +'..Z..'. 'end;return''end
local bI={40,35,25,15}function aj.ENDS.fix_run(a,Z)local w=b.Runs.cur;if not w then return''end
b.Runs.lose(w,bI[Z+1]);w.msg=nil
if Z>0 then w.broken,w.tried=nil,nil;return bw(Z)..e(false,'It took minutes: ')..bI[Z+1]..'.'end
w.tried=1;return e(false,'A mechanic is needed, and he takes money.')end
function aj.ENDS.fix_way(a,Z)
local w=b.Way.cur;if not w then return''end
b.Way.apply(w,{t=bI[Z+1],e=-5});w.msg=nil
if Z>0 then w.broken,w.tried=nil,nil;return bw(Z)..e(false,'It took minutes: ')..bI[Z+1]..'.'end
w.tried=1;return e(false,'A mechanic is needed, and he takes money.')
end
function aj.ENDS.fix_home(a,Z,k)local n=ap.getVehicle(k.v);if not n then return''end
local g=({-1,2,4,6})[Z+1];n.cond=N(n.cond+g,1,10);ap.syncHere()return Z==0 and e(false,'It got worse. Now only the garage can help.')or bw(Z)..e(false,'Condition: ')..n.cond..'/10.'
end
H.ROLE[34],H.ROLE[31],H.ROLE[110],H.ROLE[32],H.ROLE[33],H.ROLE[85]='motor','load','load','wheel','wheel','wheel'H.BY[17]='wire'H.CALL.wire={false,'The new house is dark, and the tenants have moved in with bulbs in their hands.'}
H.CALL.wheel={false,'The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}H.CALL.motor={false,'The director\'s car is silent. The director is not.'}
H.THANKS.wire={false,'In the house you wired nothing has blown yet. The neighbours come to look.'}H.THANKS.wheel={false,'The driver you changed a wheel for came to say it is still round.'}
H.THANKS.motor={false,'The engine you revived now starts at a glance. They send you greetings and a can of oil.'}aj.GAME.wire,aj.GAME.wheel,aj.GAME.motor={false,'a circuit'},{false,'a wheel'},{false,'an engine'}
aj.JOB[#aj.JOB+1]={'shed',{false,'Put light in a shed'},{false,'The owner fears the dark, the cow fears electricity.'},'wire',150,12,1.1,17,nil,nil,nil,1895}aj.JOB[#aj.JOB+1]={'flat',{false,'A wheel by the road'},{false,'The wedding car has stopped and the bride holds the lantern.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
aj.JOB[#aj.JOB+1]={'tractor',{false,'Revive a tractor'},{false,'It has stood since spring. There is a nest in the cab; please keep quiet.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()aq.day=nil end})
end
do
local b=c.V
local G,O,y,B,N=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,H,p,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,X,ad,m=H.G,H.finish,H.act,b.Scene.dice
local aj,aB=b.Gigs,b.EduLaw
local function C(n)return e(n[1],n[2])end
local ag={{{false,'Fedor Kryazh'},false,52,1,{false,'Made off with a bronze donkey from the square. It weighs as much as a real one.'},{{{false,'Kryazh\'s barrow'},{false,'The wheel was greased yesterday, there is bronze dust on the rim.'}},{{false,'The moon calendar'},{false,'A new moon that night: pitch dark.'}},
{{false,'A cap'},{false,'Caps like this are sold by the hundred at the market.'}},{{false,'Wheel tracks'},{false,'Leads from the square to the river and stops.'}}},{{false,'The sweeper'},{{false,'I was sweeping the square around midnight.'},{false,'The donkey left on a barrow, which creaked.'},{false,'By the full moon I clearly saw Kryazh\'s face.'},{false,'By morning the donkey was gone.'}},3,2,{false,'I did not see a face, only a cap like Kryazh\'s.'}},
{{false,'Kryazh\'s wife'},{{false,'My husband mended the roof all evening.'},{false,'He never touched the barrow: it has been broken since spring.'},{false,'At ten we had tea with the neighbour.'},{false,'At night he snored as usual.'}},2,1,{false,'The neighbour borrowed the barrow and brought it back in the morning.'}}},
{{false,'Clara Muller'},true,44,2,{false,'Sold tickets to the end of the world. It did not come, and the money was not returned.'},{{{false,'A printer\'s receipt'},{false,'Posters ordered on 3 May, signed by Clara, in town.'}},{{false,'The kiosk sign'},{false,'"Closed on Wednesdays".'}},
{{false,'A ticket'},{false,'On the back, a stamp: "Society of Astronomers".'}},{{false,'The poster'},{false,'"End of the world, 12 May. Entry $1".'}}},{{false,'A buyer'},{{false,'I saw the poster at the station.'},{false,'I bought the ticket from her in person, on Wednesday, at the kiosk.'},{false,'On the twelfth I waited till night. Nothing.'},{false,'I did not get my money back.'}},2,2,{false,'I bought the ticket at the kiosk; I did not see the seller.'}},
{{false,'Clara\'s sister'},{{false,'Clara is kind, she feeds the pigeons.'},{false,'All spring she lived with me by the sea and never left.'},{false,'She knows nothing about astronomers.'},{false,'She has no money even now.'}},2,1,{false,'She went to town once, to the dentist.'}}},
{{false,'Roman Strigun'},false,33,4,{false,'Robbed a bank and shot the watchman. Took just enough for a new hat.'},{{{false,'Roman\'s revolver'},{false,'Rusted through, not fired in twenty years.'}},{{false,'The bank clock'},{false,'Stopped by a bullet at 22:40.'}},
{{false,'The timetable'},{false,'The last train from Zarechye arrives at 23:30.'}},{{false,'A hat'},{false,'Size 62, found by the bank.'}}},{{false,'The cashier'},{{false,'The robber came in before closing.'},{false,'He shot the watchman with this very rusty revolver.'},{false,'Running away, he lost his hat.'},{false,'His voice was low.'}},2,1,{false,'He fired something new and shiny.'}},
{{false,'Roman\'s sister'},{{false,'Roman went to Zarechye to see our aunt.'},{false,'He came back on the last train at nine in the evening.'},{false,'Went straight to bed and did not go out.'},{false,'He never wears hats, they do not suit him.'}},2,3,{false,'He came back on the last train, near midnight, covered in soot.'}}},
{{false,'Agatha Veresk'},true,61,2,{false,'Put salt in her rivals\' jam at the fair. Three judges are in hospital.'},{{{false,'The record'},{false,'The jars were sealed at 11. All seals are intact.'}},{{false,'A photograph of the fair'},{false,'Agatha in a headscarf by the tables. Black and white.'}},
{{false,'The grocer'},{false,'On Friday a woman in a blue scarf bought salt.'}},{{false,'The winner\'s recipe'},{false,'Raspberries, sugar and a pinch of salt.'}}},
{{false,'The jam judge'},{{false,'We tasted a spoonful from every jar.'},{false,'At three o\'clock we felt ill.'},{false,'At one o\'clock I saw Agatha open somebody else\'s jar.'},{false,'Hers was the only sweet jar.'}},3,1,{false,'In the morning Agatha hung about other jars, before the seals.'}},
{{false,'Agatha\'s friend'},{{false,'Agatha has made jam for forty years.'},{false,'She never wears scarves, wool makes her sneeze.'},{false,'She feels sorry for her rivals.'},{false,'She does not need the prize, only the glory.'}},2,2,{false,'She has five scarves, all blue, like everybody\'s.'}}},
{{false,'Tikhon Grach'},false,27,1,{false,'Stole the mayor\'s favourite goose. It vanished on Tuesday.'},{{{false,'A feather'},{false,'Grey, a goose feather, from Grach\'s pocket.'}},{{false,'The vet'},{false,'The mayor\'s goose is white, without a spot.'}},
{{false,'The bridge'},{false,'Closed for repairs since Monday.'}},{{false,'A tavern bill'},{false,'Grach, Tuesday: soup and pie, 14:10.'}}},{{false,'The mayor\'s watchman'},{{false,'The goose walked by the pond until lunch.'},{false,'On Tuesday Grach carried a white goose over the bridge.'},{false,'The goose cried "honk", I knew the voice.'},{false,'Then I went to the mayor.'}},2,3,{false,'On Tuesday Grach was hanging about the pond with a sack.'}},
{{false,'The innkeeper'},{{false,'Grach is my regular.'},{false,'On Tuesday he sat from morning to night and ordered nothing.'},{false,'I saw no goose with him.'},{false,'A sack? He always has a sack.'}},2,4,{false,'On Tuesday he came at lunch, had soup and left at three.'}}},
{{false,'Nina Lastochkina'},true,38,3,{false,'Set fire to a rival\'s hat shop. Forty hats burned.'},{{{false,'The firemen'},{false,'The fire started in the cellar. The cellar has no windows.'}},{{false,'The cellar key'},{false,'There is one, it hangs on the owner\'s neck.'}},
{{false,'The weather report'},{false,'It rained all night.'}},{{false,'A cinema ticket'},{false,'For 21:00, in Nina\'s name, torn.'}}},{{false,'The shop owner'},{{false,'Nina and I have quarrelled for years.'},{false,'She threw a torch through the cellar window, I saw it.'},{false,'They were the best hats in town.'},{false,'The key is always on me.'}},2,1,{false,'In the evening I saw her by the shop, smiling.'}},
{{false,'Nina\'s brother'},{{false,'Nina would not hurt a fly.'},{false,'All evening we walked under the stars.'},{false,'She makes the best hats.'},{false,'She forgave the owner long ago.'}},2,3,{false,'All evening she was at the cinema and came back soaked.'}}},
}for U,S in ipairs(ag)do S[8]=table.remove(S,6)end
H.CASES=ag
local cA={{false,'Let off with a warning'},{false,'A fine'},{false,'Corrective labour'},{false,'Prison'},{false,'The highest measure'}}
local d7={{false,'Three children at home and a granny with a temper. Nobody in the family has been in court before.'},{false,'The damage has been paid for, and a pie was added.'},{false,'The whole town asks for mercy. One signature is a paw.'}}
local dT={{false,'It is the third time. The other two files are in a thicker folder.'},{false,'The victim was left without firewood or faith in people.'},{false,'There was laughter at the questioning. Loud, according to the record.'}}
local dJ={{false,'Answers calmly and looks straight at you.'},{false,'Repeats it word for word.'},{false,'Shrugs: that is how it was.'}}local d8={{false,'Wipes the forehead and asks for water.'},{false,'Starts talking about the weather.'},{false,'Looks at the accused, then at the floor.'}}
local cK={{false,'Objection sustained: that is beside the point. The judge frowns.'},{false,'The witness only shrugged. The jurors yawn.'},{false,'A good piece of evidence, but not about this. The room giggles.'}}
local function ef(S,z,cj)b.box(8,z,104,118);b.Face.who(10,z+2,1,{name=C(S[1]),fem=S[2],age=S[3]},cj)b.bold(122,z+2,C(S[1]),300,21)end
local function bM(a,W)a.ev={{a.n,1},{a.n,2},{a.n,3},{a.n,4}}if W>=2 then local aG=a.n%#ag+1;a.ev[5],a.ev[6]={aG,m(4)},{aG%#ag+1,m(4)}end
for M=#a.ev,2,-1 do local ab=m(M);a.ev[M],a.ev[ab]=a.ev[ab],a.ev[M]end
end
local function dk(a)a.n=m(#ag);if H.lastCase==a.n then a.n=a.n%#ag+1 end;H.lastCase=a.n end
local function dt(a,aI,d)local J=ag[a.n][aI];if d==J[3]and a.lies==aI then return J[2][d]end;return d==J[3]and J[5]or J[2][d]end
local function el(a,aI,d,A)local J,S=ag[a.n][aI],a.ev[A];return a.lies==aI and d==J[3]and S and S[1]==a.n and S[2]==J[4]end
local ar={};H.X=ar
function ar.pick(a,d)a.at=a.at~=d and d or nil end
function ar.ev(a,A)a.e=a.e~=A and A or nil end
function ar.press(a)local aI,d=a.side,a.at;if not d then return end
a.pr=a.pr or{};local D=aI*10+d
if a.pr[D]then return end
if(a.left or 0)<=0 then b.err=e(false,'You cannot press any more: the judge is giving you looks.');return end
a.left=a.left-1
local eR=a.lies==aI and d==ag[a.n][aI][3]
a.pr[D]=m(100)<=(eR and 75 or 25)and 2 or 1
end
local function e6(a,aI,d)local n=a.pr and a.pr[aI*10+d];return n and C((n==2 and d8 or dJ)[(d+a.n)%3+1])end
function ar.show(a)if not a.at or not a.e then b.err=e(false,'Choose the witness\'s words and a piece of evidence.');return end
if el(a,a.side,a.at,a.e)then a.won=a.side;a.msg=e(false,'Caught! ')..C(ag[a.n][a.side][1])..e(false,' blushes, goes pale and confesses.');return true end
a.miss=(a.miss or 0)+1;a.msg=C(cK[m(#cK)]);a.at,a.e=nil,nil
end
local function cY(...)return(c.F[6085]or c.cold(6085,function()return ag,e,C,b,ar,ad,G,e6,dt end))(...)end
i.plead={name={false,'For the defence'},at={438,64}}_.add('plead',i.plead.name,{false,'Your client is innocent, and the prosecution\'s witness is lying somewhere. Catch them.'},
{false,'Choose one of the witness\'s statements, then the evidence that contradicts it, and press Present. For example, the witness saw a face by moonlight, but the evidence says there was no moon.'},
{false,'A mistake costs the court\'s trust: after three (two in a hard case) you lose. Pressing hints: a liar is nervous more often, but an honest witness sometimes is too. The fewer mistakes, the more stars.'})
function i.plead.new(a,W)dk(a);a.lies,a.side,a.lv,a.left,a.max=6,6,W,2,W==3 and 2 or 3;bM(a,W)end
local function e5(a)local x=a.miss or 0
if a.won then X(x==0 and 3 or x==1 and 2 or 1,a.msg..' '..e(false,'Not guilty! The room applauds and your client looks for the hat.'))
else X(0,e(false,'The court no longer believes you. Guilty. The truth was here: ')..'«'..C(dt(a,6,ag[a.n][6][3]))..'» '..e(false,'against the evidence ')..'«'..C(ag[a.n][8][ag[a.n][6][4]][1])..'».')end
end
function i.plead.show(a)ar.show(a);if a.won or(a.miss or 0)>=a.max then e5(a)end end
function i.plead.draw(a)if not a.ev then i.plead.new(a,a.lv or 1)end
local S,J=ag[a.n],ag[a.n][6]b.bold(16,72,C(S[1])..': '..C(J[1]),330,19);b.text(340,74,e(false,'mistakes ')..(a.miss or 0)..'/'..a.max,126,16,true)
b.wrapAt(a.msg or C(S[5]),16,98,448,19,2)cY(a,6,142,630,i.plead.show)end
i.judge={name={false,'In court'},at={438,64}}_.add('judge',i.judge.name,{false,'One of two witnesses is lying. Find the lie and it will be clear whether the person is guilty. Then choose the sentence.'},
{false,'At the top you switch between the witness for the prosecution and the one for the defence. Choose a statement, then the evidence that contradicts it, and press Present. The prosecution lied: innocent. The defence lied: guilty. After three mistakes you must decide blind.'},
{false,'The law suggests the usual sentence. Mitigating circumstances make it a step lighter, aggravating ones a step harsher, but no further than prison unless the law itself suggests the highest measure. Every wrong piece of evidence costs a star.'})
function i.judge.new(a,W)dk(a);a.g=m(100)<=55 and 1 or 0;a.lies=a.g==1 and 7 or 6;a.side,a.lv,a.left,a.max=6,W,2,3;bM(a,W)a.cir=m(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=m(3)end
function i.judge.right(a)return N(1+ag[a.n][4]+a.cir,1,ag[a.n][4]==4 and 5 or 4)end
function i.judge.top()local V=b.Code.law(b.World.C(b.hero));return V.death and e(false,'The death penalty')or V.life and e(false,'Prison for life')or e(false,'The longest term: ')..b.Code.span(V.top*365)end
function i.judge.show(a)if ar.show(a)or(a.miss or 0)>=a.max then a.vote=1 end end
function i.judge.rule(...)return(c.F[6086]or c.cold(6086,function()return ag,cA,i,e,C,b,X,y end))(...)end
function i.judge.draw(...)return(c.F[6087]or c.cold(6087,function()return ag,cA,i,dT,e,d7,C,b,ef,ad,cY end))(...)end
H.ROLE[18],H.ROLE[114],H.ROLE[115],H.ROLE[19]='plead','plead','judge','judge'H.CALL.judge={false,'Today\'s case: two witnesses, and one of them will lie. The courtroom is full, and so is the buffet.'}
H.CALL.plead={false,'Your client is innocent, but the prosecution\'s witness swears otherwise. Somewhere they are lying.'}H.THANKS.judge={false,'Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
H.THANKS.plead={false,'Your former client opened a shop and named a pie after you. A cabbage pie.'}aj.GAME.judge,aj.GAME.plead={false,'a trial'},{false,'a defence'}
aj.JOB[#aj.JOB+1]={'jury',{false,'Juror for a day'},{false,'Eleven people already agree. You are the twelfth, and they want their lunch.'},'judge',180,8,0.7,14}
aj.NAMES.own_case={false,'Your own case'}function aj.ENDS.own_case(a,Z)local a5=aB.legalCase;if not a5 then return''end
a5.speech=({-6,6,16,26})[Z+1]return Z==0 and e(false,'The judge wrote "persists" and underlined it.')or e(false,'The speech was added to the file. It will help on the day of the hearing.')
end
function aB.defend()local a5=aB.legalCase
if not a5 or a5.speech then return false end
if b.person.energy<20 then b.err=e(false,'You need 20 energy.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()b.person.energy=b.person.energy-10;return H.gig('plead',{id='own_case',lv=a5.prisonDays>1500 and 3 or a5.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()H.lastCase=nil end})
end

end