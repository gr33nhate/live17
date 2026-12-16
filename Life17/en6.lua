local D=L17
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b=a.L
local B,ad,aS,av,Z,R=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not R then return end
local ac,c8=R.dice,R.say
local n={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=n
local dq={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local dn={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function am(s)return b(s[1],s[2])end
local function P()return a.elapsed or 0 end
function n.kidAge(c)return M((P()-c.b)/365)end
local function bl(j)return a.year-j.by end
local function cu(ab,aU)local t=ab:match('%S+$')or''if a.ru then
local a_=t:gsub('а$','')
if a_:match('ов$')or a_:match('ев$')or a_:match('ёв$')or a_:match('ин$')then t=aU and a_..'а'or a_ end
local cH=t:match('^(.*)ский$')or t:match('^(.*)ская$')if cH then t=cH..(aU and'ская'or'ский')end
end
return t
end
n.surname=cu
local function bP()local f=a.person;return f.housing~='none'and f.homeCid==B.S(a.hero)and B.S(a.hero)or nil end
function n.together()return n.p and n.p.st>=2 and n.p.cid==B.S(a.hero)end
local function bH()local N={};for u,c in ipairs(n.kids)do if not c.away then N[#N+1]=c end end;return N end
n.atHome=bH
R.ext.love=function(u,s)if n.p then n.p.love=S(n.p.love+s,0,100);return b(false,'Closeness ')..(s>0 and'+'or'')..s..'.'end end
R.ext.bond=function(u,s,k)local c=n.kids[k.k or 0];if c then c.bond=S(c.bond+s,0,100);return c.n..b(false,': closeness ')..(s>0 and'+'or'')..s..'.'end end
R.ext.kidcraft=function(u,s,k)local c=n.kids[k.k or 0];if c then c.craft=s end end
R.ext.kidedu=function(u,s,k)local c=n.kids[k.k or 0];if c then c.edu=H(c.edu or 1,s)end end
R.ext.away=function(u,u,k)local c=n.kids[k.k or 0];if c then c.away=true end end
function n.canCourt(aw)local f=a.person
return not n.p and aw.trust>=45 and av.age(f)>=18 and math.abs(aw.age-av.age(f))<=20
end
function n.court(aw)local f=a.person
if not n.canCourt(aw)then return false end
if f.cash<4 then a.err=b(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return D.tx(function()f.cash=f.cash-4
local ax=ac(100)<=20+aw.trust/2+(f.stats[5]or 5)*4-(av.trait(f,'scar')and 8 or 0)if not ax then
R.ext.tr(f,-4,{n=aw.name})a.Social.lastLine=c8({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=aw.name})
f.mood=S((f.mood or 60)-6,0,100)return true
end
n.p={n=aw.name,f=aw.fem,cid=aw.cid,by=a.year-aw.age,role=aw.role,craft=aw.craftId,love=35,st=1,seen=P()}a.log(b(false,'Family'),aw.name..b(false,': first date.'))R.push('love_first',{n=aw.name:match('^%S+')or aw.name,f=aw.fem,c=aw.cid})
a.screen='scene'return true
end)end
local function ch(d7)local e=n.p
if not e then return end
local q=e.n
n.p,n.due,n.want=nil,nil,false
for u,r in ipairs(aS.contacts)do if r.name==q then r.trust=aa(r.trust or 14,25)end end
a.log(b(false,'Family'),q..': '..d7)
end
local function cG(aU,bj,ab)local z,G=a.day,a.current()local c={n=ab,f=aU,b=P()-bj*365,by=a.year-bj,m=G,d=aa(z,28),bond=bj>0 and 35 or 60,done=bj,edu=1}n.kids[#n.kids+1]=c
n.due,n.want=nil,false
a.log(b(false,'Family'),b(false,'The family now has ')..ab..'.')
return#n.kids
end
local function c3(aU,i)return am((aU and dn or dq)[(i-1)%8+1])end
local function cX(aU,cY)for i=0,7 do
local q,cx=c3(aU,cY+i),false
for u,c in ipairs(n.kids)do cx=cx or c.n==q end
if not cx then return q end
end
return c3(aU,cY)
end
local function eg()return{{{false,'A feast for the whole street · $40'},function(f,k)if f.cash<40 then a.err=b(false,'You need $40.');return false end
n.p.st=3
for u,r in ipairs(aS.contacts)do if r.cid==B.S(a.hero)then r.trust=S((r.trust or 14)+6,0,100)end end
return R.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},k)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(f,k)if f.cash<5 then a.err=b(false,'You need $5.');return false end
n.p.st=3
return R.fx(f,{cash=-5,mood=18,stress=-12,love=14},k)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
R.add({love_first={must=true,t={false,'An evening for two'},x={false,'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
o={{{false,'Walk to the door'},{love=8,mood=14,stress=-10},{false,'"See you tomorrow," you both said. It was tomorrow already.'}},{{false,'Tell everything about yourself'},{love=12,stress=-6},{false,'{n} listens without looking away. The hardest part turned out to be the easiest.'}},
{{false,'Make {him|her} laugh'},{love=10,mood=16},{false,'The watchman shook his stick at you. You ran like children.'}}}},wedding={must=true,t={false,'The wedding'},x={false,'{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'},o=eg},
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
o={{{false,'Ask {him|her} to stay'},function(f,k)if n.p and ac(100)<=40+(f.stats[5]or 5)*4 then n.p.love=32;n.p.seen=P();return b(false,'The suitcase went back on the wardrobe. It is the last time, and you both know it.')end
ch(b(false,'you are no longer together.'));f.mood=H(0,(f.mood or 50)-25);f.stress=S((f.stress or 0)+18,0,100)return b(false,'The door closed quietly. That is how it closes when the matter is settled.')end},
{{false,'Help to carry the suitcase'},function(f,k)ch(b(false,'you parted kindly.'));f.mood=H(0,(f.mood or 50)-15)return b(false,'At the station you talked about the weather. The train was on time.')end}}},
expecting={must=true,t={false,'There will be more of us'},x={false,'{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
o={{{false,'Hug and dance in the kitchen'},{love=14,mood=22,stress=-8},{false,'The neighbours below knocked. You knocked back.'}},{{false,'Start building a cradle'},{love=10,energy=-12,craft={4,4}},{false,'The cradle rocks slightly sideways. But it is solid.'}},
{{false,'Admit that you are scared'},{love=12,stress=-6},{false,'"Me too," says {n}. Being afraid is easier together.'}}}},born={must=true,t={false,'A name'},x={false,'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
o=function(u,k)local N={}for i=0,1 do
local q=cX(k.f,(k.i or 1)+i*3)N[#N+1]={{q,q},function(f)cG(k.f,0,q);f.mood=S((f.mood or 60)+25,0,100);if n.p then n.p.love=S(n.p.love+10,0,100)end;return b(false,'Now there is ')..q..b(false,' in the house. Nobody will sleep for a year.')end}
end
return N
end},adopt={must=true,t={false,'The orphanage'},quiet=true,x={false,'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
o={{{false,'Hand over a tool and wait'},function(f,k)if f.cash<25 then a.err=b(false,'You need $25 for papers and clothes.');return false end
f.cash=f.cash-25
local i=cG(k.f,k.m,k.n);n.kids[i].craft=6
f.mood=S((f.mood or 60)+18,0,100)return c8({false,'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'},k)end},
{{false,'Leave: you are not ready'},{stress=5},{false,'The engine hit the floor behind you. You did not look back.'}}}},k1={t={false,'The first step'},x={false,'{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
o={{{false,'Catch {him|her}'},{bond=8,mood=12},{false,'Four steps and your hands. Then twenty more times.'}},{{false,'Let {him|her} get there alone'},{bond=5,mood=12},{false,'{n} reached the window and slapped it: mine.'}}}},
k3={t={false,'A cough at night'},x={false,'{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
o={{{false,'Run for the doctor · $10'},{cash=-10,bond=8,energy=-14},{false,'The doctor came in a coat over pyjamas. In time.'}},{{false,'Give medicine from the bag'},function(f,k)if(f.meds or 0)<1 then a.err=b(false,'You have no medicine.');return false end;f.meds=f.meds-1;return R.fx(f,{bond=8,stress=6},k)end,{false,'By dawn {n} asked about breakfast. The best question in the world.'}},{{false,'Give tea and stay awake'},{energy=-30,stress=14,bond=10},{false,'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'}}}},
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
o={{{false,'Study further · $45'},{cash=-45,bond=10,kidedu=3},{false,'Letters from college come on Wednesdays. Each asks for jam.'}},{{false,'Teach your own craft'},function(f,k)
local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
local c=n.kids[k.k or 0];if c then c.craft,c.lv=aQ,H(12,M(aE*0.5))end
return R.fx(f,{bond=12,energy=-8},k)end,{false,'The first piece came out crooked. You put it where everyone can see it.'}},
{{false,'"Listen to yourself"'},{bond=8,kidcraft=15},{false,'{n} was silent for a week and then said: "I will write for a newspaper."'}}}},k18={t={false,'A suitcase by the door'},x={false,'{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
o={{{false,'Give $30 for the road'},{cash=-30,bond=14,away=1,mood=-4},{false,'The train left. You kept waving for a long time, by then only at the signal.'}},{{false,'Hug and let go'},{bond=8,away=1,mood=-6},{false,'At home you can hear the clock now.'}},{{false,'Ask {him|her} to stay near'},{bond=-2,mood=4},{false,'{n} stayed. The suitcase is under the bed, still packed.'}}}},
k_letter={t={false,'A letter from {n}'},x={false,'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
o={{{false,'Write a long answer'},{bond=8,stress=-8},{false,'You meant to write three lines. It came to six pages.'}},{{false,'Send $10'},{cash=-10,bond=7},{false,'A month later the money came back: "Buy yourself a coat."'}},{{false,'Invite {him|her}'},{bond=10,mood=14,energy=-5},{false,'{n} came for two days and mended everything that creaked.'}}}},
k_help={t={false,'Help from the children'},x={false,'{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},o={{{false,'Accept'},{cash=24,bond=4,mood=8},{false,'Accepting turned out harder than giving.'}},{{false,'Take just enough for tea'},{cash=4,bond=9,mood=10},{false,'You drank tea until midnight.'}}}},
kin_ill={t={false,'A telegram from home'},x={false,'"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},o={{{false,'Send $20 for a doctor'},function(f,k)if f.cash<20 then a.err=b(false,'You need $20.');return false end;f.cash=f.cash-20;n.cure(k.n,92);f.mood=S((f.mood or 60)+4,0,100)end,{false,'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}},
{{false,'Send medicine'},function(f,k)if(f.meds or 0)<1 then a.err=b(false,'You have no medicine.');return false end;f.meds=f.meds-1;n.cure(k.n,80)end,{false,'The parcel took four days. You counted each one.'}},
{{false,'Write that you will come later'},function(f,k)n.cure(k.n,55);f.stress=S((f.stress or 0)+10,0,100)end,{false,'"Later" is a good word. Only a long one.'}}}},kin_parcel={t={false,'A parcel from home'},x={false,'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
o={{{false,'Put the socks on at once'},{rations=2,mood=14,stress=-8},{false,'One is longer than the other. Nothing is warmer.'}},{{false,'Send back $8 and a letter'},{rations=2,cash=-8,mood=16,stress=-10},{false,'{n} hid the money and read the letter to the neighbours.'}}}},
kin_help={t={false,'The roof at home leaks'},x={false,'{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
o={{{false,'Send $12 for the roof'},{cash=-12,mood=10},{false,'The basin now holds flowers.'}},{{false,'Ask the neighbours to help'},{energy=-5,stress=3},{false,'They mended it for one evening and one dinner. You will hear about that dinner.'}}}},
kin_dead={must=true,t={false,'A black border'},x={false,'{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
o={{{false,'Go to say goodbye · $10'},{cash=-10,stress=6,mood=-14,energy=-10},{false,'More people stood at the grave than you expected. Each told a story.'}},{{false,'Light a candle here'},{mood=-16,stress=4},{false,'The candle burned steadily to the end.'}}}},
kin_house={must=true,t={false,'The key to the house'},quiet=true,x={false,'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
o={{{false,'Keep the house'},function(f,k)Z.addProp(k.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{false,'There are marks of your height on the door frame. The last is from age twelve.'}},{{false,'Sell it'},function(f)f.cash=f.cash+120;f.mood=H(0,(f.mood or 60)-8);return'+$120'end,{false,'The buyer promised not to cut down the apple tree.'}}}},
})function n.cure(q,dE)for u,c in ipairs(n.kin)do if c.n==q then c.sick=ac(100)>dE and P()+20+ac(30)or nil end end
end
function n.weekCost()local r=0
for u,c in ipairs(bH())do local k=n.kidAge(c);r=r+(k<7 and 2 or k<16 and 3 or 1)end
return r
end
function n.weekIncome()
local e=n.p
if not e or e.st<2 then return 0 end
local cM=false
for u,c in ipairs(bH())do if n.kidAge(c)<3 then cM=true end end
local ed=ad.meanWeeklyWage(B.Cities()[e.cid])or 20
return cM and 0 or H(1,as(ed*0.2))end
local dt={1,3,5,7,9,11,13,15,18}
local du={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bt(f,an)if not f.alive then return end
local e=n.p
local bm,c0=n.weekCost(),n.weekIncome()f.cash=f.cash+c0
local cn=aa(f.cash,bm);f.cash=f.cash-cn
if an then an.family=(an.family or 0)+c0-cn end
if cn<bm then
for u,c in ipairs(bH())do c.bond=H(0,c.bond-3)end
if e then e.love=H(0,e.love-3)end
f.stress=S((f.stress or 0)+6,0,100)if an then an.note=b(false,'There was not enough for the children\'s food and shoes.')end
end
if e then
local c_=P()-(e.seen or 0)local cK=e.cid~=B.S(a.hero)if c_>21 or(cK and c_>10)then e.love=H(0,e.love-(cK and 3 or 2))elseif e.st>=2 and e.love<90 then e.love=e.love+1 end
if e.love<=12 and R.push('leaving',{n=e.n:match('^%S+')or e.n,f=e.f,c=e.cid})then return end
if e.st==2 and e.love>=75 and not e.asked and n.together()and R.push('wedding',{n=e.n:match('^%S+')or e.n,f=e.f})then e.asked=P();return end
if e.asked and P()-e.asked>120 then e.asked=nil end
end
if n.due and P()>=n.due and(not e or n.together())then
n.due=nil
if R.push('born',{f=ac(2)==1,i=ac(8)})then return end
n.due=P()end
for i,c in ipairs(n.kids)do
local k=n.kidAge(c)for u,L in ipairs(dt)do
if k>=L and c.done<L and not c.away then
c.done=L
if k<=L+1 and R.push('k'..L,{n=c.n,f=c.f,k=i})then return end
end
end
end
if P()<n.gap then return end
local ae={}if n.together()then for u,t in ipairs(du)do ae[#ae+1]={t,{n=e.n:match('^%S+')or e.n,f=e.f}}end end
for i,c in ipairs(n.kids)do
if c.away and n.kidAge(c)>=18 then ae[#ae+1]={(c.bond>=60 and f.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=i}}end
end
for u,c in ipairs(n.kin)do
if not c.sick then
local aj=bl(c)>=62
ae[#ae+1]={aj and ac(2)==1 and'kin_ill'or ac(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=f.home}}end
end
if#ae>0 and ac(3)==1 then
local T=ae[ac(#ae)]if T[1]~=n.last and R.push(T[1],T[2])then n.last=T[1];n.gap=P()+26+ac(24)end
end
end
local function dZ(f)local e=n.p
if e and n.want and not n.due and n.together()and e.love>=50 and(e.f and true or false)~=(f.sex==2)then
if H(e.f and bl(e)or 0,f.sex==2 and av.age(f)or 0)<45 and ac(4)==1 then
n.due=P()+250+ac(25);n.want=false
R.push('expecting',{n=e.n:match('^%S+')or e.n,f=e.f})end
end
for i=#n.kin,1,-1 do
local c=n.kin[i]local k=bl(c)if(c.sick and P()>=c.sick)or(k>=70 and ac(1000)<=(k-66)*2)then
if not R.push('kin_dead',{n=c.n,f=c.f,c=f.home})then break end
table.remove(n.kin,i)
if#n.kin==0 then
f.noKin=true
R.push('kin_house',{c=f.home})Z.syncHousing()end
break
end
end
end
function n.heirs()local N={}for i,c in ipairs(n.kids)do if n.kidAge(c)>=1 then N[#N+1]=i end end
table.sort(N,function(k,v)return n.kids[k].b<n.kids[v].b end)
return N
end
function n.continueAs(i)local aj,c=a.person,n.kids[i]if not aj or aj.alive or not c then return false end
return D.tx(function()local bU=H(0,16*365+4-(P()-c.b))local bj=M(bU/365)if bU>0 then
local ej=a.year
local z,G,g=a.future(bU)
a.day=z;a.date(G);a.year=g;a.elapsed=P()+bU
for ek=ej+1,g do D.emit('year_end',ek)end
end
local bK=n.kidAge(c)local t={}for Q=1,6 do t[Q]=S(M(((aj.stats or{})[Q]or 5)/2+2.5)+ac(3)-2,2,9)end
local cQ={}if c.craft then cQ[c.craft]=c.lv or 14 end
local f={name=c.n..' '..cu(aj.name,c.f),sex=c.f and 2 or 1,age=bK,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=t,home=aj.homeCid and aj.homeCid>0 and aj.homeCid or aj.home,startCid=B.S(a.hero)or aj.home,familyTier=aj.cash>=400 and 3 or aj.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=H(6,M(aj.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=H(1,aj.bagType or 1),tent=aj.tent,skills={work=10,nav=10,drive=0,count=t[4]*4},crafts=cQ,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local a1,dQ,dB,cS=Z.ownedHome,Z.flats,Z.bag,a.Under and a.Under.deadNpcs
for u,q in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local G=D.mods[q]if G then
if G.reset then G.reset()elseif G.unpack then G.unpack(nil)end
if G.setExtra then G.setExtra({})end
end
end
Z.ownedHome,Z.flats,Z.bag=a1,dQ,dB
if cS then a.Under.deadNpcs=cS end
for u,r in ipairs(aS.contacts)do r.trust=H(12,M((r.trust or 14)*0.5))end
local a9,e={},n.p
if e and a.year-e.by<80 then a9[1]={n=e.n,f=e.f,by=e.by};f.noKin=false;f.home=e.cid end
for Q,h in ipairs(n.kids)do
if Q~=i then local r=aS.addContact(h.n..' '..cu(aj.name,h.f),h.f and b(false,'sister')or b(false,'brother'),f.home,0);r.trust=S(40+M(h.bond/3),40,80)end
end
local dT=n.gen+1
n.p,n.kids,n.kin,n.due,n.want,n.gap,n.gen=nil,{},a9,nil,false,P()+30,dT
R.q={}a.person=f
local L=f.home
if B.Cities()[L]and not B.Cities()[L].ghost then a.hero=B.cityHex(L)end
f.start=a.hero;f.startCid=B.S(a.hero)or L
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
B.updateRoutes()Z.syncHousing()if a.Past then
a.Past.before={{c.by,b(false,'Parent: ')..aj.name..b(false,'. Childhood was spent in this very house.')},{a.year,b(false,'Inheritance: ')..a.dollars(f.cash)..b(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b(false,'Independent life begins after a parent: ')..aj.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(f.startCid,6)end
a.log(b(false,'A new generation'),f.name..b(false,', ')..bK..b(false,' y. Life goes on.')..(bj>0 and b(false,' Years passed: ')..bj..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',f.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local dw={{false,'dating'},{false,'living together'},{false,'married'}}local function d3(f,e)local ai=B.S(a.hero)==e.cid
local cr={}local function F(m,aV)cr[#cr+1]={m,aV}end
F(b(false,'Evening together · 2 h, $3'),function()if not ai then a.err=e.n..b(false,' lives in ')..B.title(B.Cities()[e.cid])..'.';return end
if e.day==P()then a.err=b(false,'You have already spent this evening together.');return end
if f.cash<3 then a.err=b(false,'You need $3.');return end
if not a.Week.spend(120)then return end
D.tx(function()f.cash=f.cash-3;e.day,e.seen=P(),P();e.love=S(e.love+5,0,100);f.mood=S((f.mood or 60)+8,0,100);f.stress=H(0,(f.stress or 0)-10)end)
a.err=b(false,'A good evening. Closeness +5.')end)F(ai and b(false,'A present · $8, once a week')or b(false,'A letter and a present · $8'),function()if(e.gift or-9)>P()-7 then a.err=b(false,'There was a present this week already.');return end
if f.cash<8 then a.err=b(false,'You need $8.');return end
D.tx(function()f.cash=f.cash-8;e.gift,e.seen=P(),P();e.love=S(e.love+8,0,100)end)a.err=b(false,'Closeness +8.')end)if e.st==1 then
F(b(false,'Live together'),function()
if not ai or not bP()then a.err=b(false,'You need a home in the same town.');return end
if f.housing=='rent'and Z.lease and Z.lease.kind=='dorm'then a.err=b(false,'A dormitory does not take couples.');return end
if e.love<60 then a.err=b(false,'Too early: closeness 60 is needed.');return end
D.tx(function()e.st=2;e.love=S(e.love+6,0,100);a.log(b(false,'Family'),e.n..b(false,': we live together now.'))end)end)
else
if not ai and bP()then
F(b(false,'Ask to move here'),function()if e.love<50 then a.err=b(false,'Closeness 50 is needed.');return end
if f.cash<15 then a.err=b(false,'Moving costs $15.');return end
D.tx(function()f.cash=f.cash-15;e.cid=B.S(a.hero);e.love=e.love-5;e.seen=P();a.log(b(false,'Family'),b(false,'The family moved to ')..B.title(B.Cities()[e.cid])..'.')end)end)end
if(e.f and true or false)~=(f.sex==2)then
F(n.due and b(false,'Expecting a child')or n.want and b(false,'Want a child: yes')or b(false,'Want a child: no'),function()if n.due then a.err=b(false,'Weeks left: ')..H(1,M((n.due-P())/7));return end
D.tx(function()n.want=not n.want end)end)end
end
F(b(false,'Part'),function()a.confirm(b(false,'Part?'),b(false,'This cannot be undone. The children stay with you.'),function()D.tx(function()ch(b(false,'you parted.'))end);a.screen='family'end,b(false,'Part'))
end)return cr
end
local function dI()local f=a.person
a.header(b(false,'Family'),n.gen>1 and b(false,'generation ')..n.gen or nil)local g,e=72,n.p
if e then
a.card(8,g,88,94);a.Face.who(11,g+5,0.8,{name=e.n,fem=e.f or false,age=bl(e),cid=e.cid},e.love>=70 and 1 or e.love<30 and 2 or nil)
a.bold(106,g+4,e.n..', '..bl(e),360,22)a.text(106,g+34,am(dw[e.st]),360,17)a.text(106,g+60,b(false,'Closeness ')..e.love,130,17);a.box(240,g+64,226,12);a.ink(242,g+66,M(222*S(e.love,0,100)/100),8)g=g+102
for u,A in ipairs(d3(f,e))do a.btn(8,g,464,48,A[1],A[2]);g=g+54 end
else
g=a.wrap(b(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),g,444,24)+8
end
a.line(14,g+2,466,g+2);g=g+10
local q=#n.kids
local co=H(1,M((570-g)/56))local k,v=a.pager(650,q,aa(co,5))for i=k,v do
local c=n.kids[i]a.card(8,g,464,50,function()n.sel=i;a.screen='kid'end)a.Face.draw(12,g+2,0.41,a.Face.kid(c),n.kidAge(c))a.bold(62,g+13,c.n..', '..n.kidAge(c),146,20)
a.text(210,g+15,c.away and b(false,'lives apart')or b(false,'at home'),130,16)a.box(346,g+18,90,12);a.ink(348,g+20,M(86*c.bond/100),8)a.bold(446,g+8,'›',22,28)g=g+56
end
local a9={}for u,c in ipairs(n.kin)do a9[#a9+1]=c.n..' ('..bl(c)..')'end
if q==0 then g=a.wrap(#a9>0 and b(false,'Parents: ')..table.concat(a9,', ')..'.'or b(false,'Your parents are gone.'),g,444,22)+4 end
local m=B.city(a.hero)if m and(m.class or 1)>=2 and q<5 and(bP()and(f.housing=='own'or(e and e.st>=2)))then
a.btn(8,aa(g,592),464,50,b(false,'Adopt a child'),function()if n.adoptDay and P()-n.adoptDay<30 then a.err=b(false,'The orphanage sees you once a month.');return end
local o=ac(2)==1
D.tx(function()n.adoptDay=P();R.push('adopt',{n=cX(o,ac(8)),f=o,m=3+ac(6)})end)
if R.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cC={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function dL()local f,c=a.person,n.kids[n.sel]
if not c then a.screen='family';return end
local k=n.kidAge(c)a.header(c.n..', '..k,(c.f and b(false,'born ')or b(false,'born '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),k,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,b(false,'Closeness ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,M(326*S(c.bond,0,100)/100),8)local g=a.wrapAt((k<7 and b(false,'For now the lessons are a spoon, stairs and words.')or b(false,'Education: ')..am(cC[c.edu or 1])..'.')
..(c.craft and' '..b(false,'Drawn to a trade: ')..av.craftName(c.craft)..'.'or'')..b(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
g=H(g,212)if c.away then
a.btn(8,g,464,62,b(false,'Write a letter · 30 min'),function()if(c.day or-9)>P()-7 then a.err=b(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
D.tx(function()c.day=P();c.bond=S(c.bond+4,0,100)end)
a.err=b(false,'Closeness +4.')end)else
local function di(cj,cV,aV)return function()if not bP()then a.err=b(false,'The children are at home and you are away.');return end
if c.day==P()then a.err=b(false,'Enough for today: bedtime.');return end
if f.energy<cV+5 then a.err=b(false,'Not enough energy.');return end
if not a.Week.spend(cj)then return end
D.tx(function()c.day=P();f.energy=f.energy-cV;aV()end)end
end
a.btn(8,g,464,62,k<10 and b(false,'Play · 1 h')or b(false,'Walk and talk · 1 h'),di(60,4,function()c.bond=S(c.bond+4,0,100);f.stress=H(0,(f.stress or 0)-8);f.mood=S((f.mood or 60)+6,0,100);a.err=b(false,'Closeness +4, stress -8.')end))
if k>=8 then
a.btn(8,g+70,464,62,b(false,'Teach your craft · 2 h'),di(120,10,function()local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
if c.craft~=aQ then c.craft,c.lv=aQ,0 end
c.lv=aa(H(5,M(aE*0.7)),(c.lv or 0)+1);c.bond=S(c.bond+2,0,100)
a.err=av.craftName(aQ)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function dJ()local f=a.person
if not f or f.alive then a.screen='place';return end
a.header(b(false,'Who goes on'))local g=a.wrap(b(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for q,i in ipairs(n.heirs())do
if q<=5 then
local c=n.kids[i]a.card(8,g,464,70,function()n.continueAs(i)end)a.bold(20,g+9,c.n..', '..n.kidAge(c),400,22)a.text(20,g+40,am(cC[c.edu or 1])..(c.craft and' · '..av.craftName(c.craft)or'')..b(false,' · closeness ')..c.bond,410,17)
a.bold(446,g+18,'›',22,28)g=g+78
end
end
a.btn(8,706,464,58,b(false,'Back'),a.go('bio_end'))end
local function aX()n.p,n.kids,n.kin,n.want,n.due,n.gap,n.gen,n.sel,n.last,n.adoptDay,n.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function n.begin(f)aX()R.rng=1+(a.seed*7+11)%99991
if f.noKin then return end
local bK=av.age(f)for i,o in ipairs({true,false})do
local k=bK+19+ac(14)if k<78 and not(f.noDad and not o)then n.kin[#n.kin+1]={n=o and b(false,'Mother')or b(false,'Father'),f=o,by=a.year-k}end
end
end
D.reg('family',{reset=aX,week_end=bt,day_step=function(f)local G=a.current()if n.mon~=G then if n.mon then dZ(f)end;n.mon=G end
end,extra=function()return{p=n.p,k=n.kids,o=n.kin,w=n.want,d=n.due,g=n.gap,n=n.gen,l=n.last,a=n.adoptDay,m=n.mon}end,
setExtra=function(j)aX()n.p,n.kids,n.kin,n.want,n.due=j.p,j.k or{},j.o or{},j.w or false,j.d
n.gap,n.gen,n.last,n.adoptDay,n.mon=j.g or(a.elapsed or 0)+20,j.n or 1,j.l,j.a,j.m
if not j.o and a.person and(a.elapsed or 0)>0 then n.begin(a.person)end
end,deal_cards=function(cN)local e,q=n.p,#bH()cN[#cN+1]={b(false,'Family: ')..(e and e.n..(q>0 and b(false,', children at home: ')..q or'')or q>0 and b(false,'children at home: ')..q or#n.kin>0 and b(false,'parents')or b(false,'nobody yet')),a.go('family')}
end,screens={family=dI,kid=dL,heir=dJ},})
end
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b=a.L
local B,av,Z,dx,R=a.World,a.Hero,a.Items,a.Store,a.Scene
if not R then return end
local ac=R.dice
local function am(s)return b(s[1],s[2])end
local x={gap=30,mon=nil,workDay=-1,free=300}a.Home=x
local b3={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}x.UP=b3
local b0,cD,dr=12,6,4
x.MAX_ROOMS=b0
local cE={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}x.ROOMS=cE
local bw={}for u,A in ipairs(cE)do bw[A[1]]=A end
function x.roomName(c)return c=='empty'and b(false,'Empty room')or am(bw[c][2])end
function x.total(l)local q=0;for u,o in ipairs(x.rooms(l))do q=q+#o end;return q end
function x.count(l,aJ)local q=0;for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if c==aJ then q=q+1 end end end;return q end
function x.shape(l)local m={};for c,o in ipairs(x.rooms(l))do m[c]=#o end;return m end
local function db(l)local A,ap=l.r,l.up
for u,c in ipairs({'bath','garage'})do
if ap[c]then
ap[c]=nil
local q,L=0,nil
for u,o in ipairs(A)do q=q+#o end
for r,s in ipairs(A[1])do if s=='empty'then L=r end end
if not L and q<b0 and#A[1]<cD then L=#A[1]+1 end
if not L then for u,d4 in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for r,s in ipairs(A[1])do if s==d4 then L=L or r end end end end
if L then A[1][L]=c end
end
end
end
function x.rooms(l,ct)if l.r then if l.up and(l.up.bath or l.up.garage)then db(l)end;return l.r end
local b_=a.Market
ct=ct or l.tp and b_ and b_.HOMES[l.tp]and b_.HOMES[l.tp][8][1]or{2,1}local aM,A={},{}for o,q in ipairs(ct)do A[o]={};for r=1,q do A[o][r]='empty';aM[#aM+1]={o,r}end end
local ap=l.up or{}local function a7(aJ)for u,de in ipairs({'empty','living','kitchen','bed'})do
if de=='bed'and aJ=='rent'then return end
for u,f in ipairs(aM)do if A[f[1]][f[2]]==de then A[f[1]][f[2]]=aJ;return end end
end
end
if#aM>1 then A[#A][#A[#A]]='bed';a7('kitchen');if#aM>2 then a7('living')end else A[1][1]='bed'end
for u,c in ipairs({'work','books','nursery','lodger'})do if ap[c]then a7(c=='lodger'and'rent'or c);ap[c]=nil end end
if ap.beds then for u,f in ipairs(aM)do A[f[1]][f[2]]='dorm'end;ap.beds=nil end
if l.mode=='beds'then l.mode='rooms'end
l.r=A
if l.up and(l.up.bath or l.up.garage)then db(l)end
return A
end
local a5={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function x.ownRooms(l)local q=0;for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if not a5[c]then q=q+1 end end end;return q end
function x.roomIncome(l,m)if not m or m.ghost then return 0 end
local ap,V=l.up or{},{}
for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do
if a5[c]then
local s=a5[c]if c=='shop'then s=s*(0.6+0.2*(m.class or 1))elseif c=='plant'then s=s*(ap.power and 1.2 or 0.8)else s=s*(ap.furn and 1.2 or 1)end
V[#V+1]=s
end
end end
table.sort(V,function(k,v)return k>v end)
local aC=0
for c,s in ipairs(V)do aC=aC+s*(c>6 and 0.7 or 1)end
if aC==0 then return 0 end
return H(1,as((Z.weeklyRoomRent(m)or 6)*aC*(0.5+0.06*l.cond)*(1+(ap.pipes and 0.12 or 0)+(ap.power and 0.08 or 0)+(ap.stove and 0.05 or 0))))end
local function cq(l,ar)
local f=a.person
if l.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if f.cash<ar then a.err=b(false,'You are short of ')..a.dollars(ar-f.cash)..'.';return false end
return true
end
function x.setRoom(l,o,r,aJ)local W,z=x.rooms(l)[o],bw[aJ]if not W or not W[r]or not z or W[r]==aJ then return false end
if z[7]and not a.Market.hasYard(l)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if z[6]and a.year<z[6]then a.err=b(false,'Not invented yet. Wait until ')..z[6]..b(false,'.');return false end
if z[5]and o>1 then a.err=b(false,'Only on the ground floor.');return false end
if a5[aJ]and not a5[W[r]]and not l.tenant and l==x.here()and x.ownRooms(l)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not cq(l,z[3])then return false end
return D.tx(function()
local f=a.person
f.cash=f.cash-z[3];W[r]=aJ
f.mood=S((f.mood or 60)+3,0,100)return true
end)end
function x.allLet(l,aJ)local q=0
for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if not a5[c]then q=q+1 end end end
local ar=q*bw[aJ][3]return q,ar,function()
if not cq(l,ar)then return false end
return D.tx(function()a.person.cash=a.person.cash-ar
for u,o in ipairs(l.r)do for r,c in ipairs(o)do if not a5[c]then o[r]=aJ end end end
return true
end)end
end
function x.canAdd(l,o)local A=x.rooms(l)if not a.Market.hasYard(l)or x.total(l)>=b0 then return false end
if o==#A+1 then return o<=dr end
return A[o]~=nil and#A[o]<(o==1 and cD or#A[o-1])end
function x.addCost(d,o)return H(16,as((Z.homePrice(B.Cities()[d])or 300)*(o>1 and 0.19 or 0.22)))end
function x.addRoom(l,d,o)local ar=x.addCost(d,o)
if not x.canAdd(l,o)or not cq(l,ar)then return false end
return D.tx(function()a.person.cash=a.person.cash-ar
local A=x.rooms(l)A[o]=A[o]or{}A[o][#A[o]+1]='empty'l.f=(l.f or 1)+0.18
l.upkeep=(l.upkeep or 4)+1
a.log(b(false,'Home'),(o>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..x.total(l)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function x.upName(y,d)if y[1]=='stove'then return a.modernTown(d)and b(false,'Radiators')or b(false,'A new stove')end
if y[1]=='garden'and a.modernTown(d)then return b(false,'Garden and greenhouse')end
if y[1]=='power'and a.year>=1945 then return b(false,'New wiring')end
return am(y[2])end
function x.target()local d=B.S(a.hero)if not d then return nil end
for u,l in ipairs(Z.props(d))do if l==a.estate then return l,d end end
return x.here()
end
function x.here()local f,d=a.person,B.S(a.hero)local l=d and Z.ownedHome[d]if l and not l.tenant and f.housing=='own'then return l,d end
end
function x.has(l,c)return l~=nil and x.count(l,c)>0 end
local function at(l,c)return l and(l.up and l.up[c]or bw[c]and x.count(l,c)>0)end
local function df(f)local aQ,aE=4,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
return aQ,aE
end
function x.buildKey(c)for i,y in ipairs(b3)do if y[1]==c then return x.build(i)end end end
function x.build(i)local y,f=b3[i],a.person
local l,d=x.target()
if not l or at(l,y[1])then return false end
if y[5]and a.year<y[5]then a.err=b(false,'Not invented yet. Wait until ')..y[5]..b(false,'.');return false end
if l.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if f.cash<y[3]then a.err=b(false,'You are short of ')..a.dollars(y[3]-f.cash);return false end
return D.tx(function()f.cash=f.cash-y[3]l.up=l.up or{};l.up[y[1]]=1
f.mood=S((f.mood or 60)+8,0,100)a.log(b(false,'Home'),x.upName(y,d)..b(false,': done.'))
return true
end)end
function x.evening()local f=a.person
local l=x.here()if not at(l,'work')then return false end
if x.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if f.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return D.tx(function()local r,aE=df(f)local c5=2+M(aE/12)+ac(2)x.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+c5
av.gainCraft(f,r,1)a.err=av.craftName(r)..': +$'..c5..b(false,', craft +1')
return true
end)end
R.ext.cond=function(u,s)local l=x.here();if l then l.cond=S(l.cond+s,1,10);return b(false,'House ')..(s>0 and'+'or'')..s..'.'end end
R.add({leak={t={false,'Dripping'},x={false,'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
o={{{false,'Hire a roofer · $14'},{cash=-14,cond=1},{false,'He found a nest in the roof and carefully worked around it.'}},{{false,'Climb up yourself'},function(f,k)local ax=ac(100)<=45+(f.crafts[4]or 0);return R.fx(f,ax and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},k)..(ax and b(false,' Dry! Almost.')or b(false,' You came down faster than you went up.'))end},{{false,'Put another basin'},{cond=-1,stress=4},{false,'At night the house plays the basins. The tune is dull.'}}}},
mice={t={false,'Mice'},x={false,'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
o={{{false,'Get a cat'},{mood=8,stress=-4,cash=-2},{false,'The cat looked at the mice, at you, and went to sleep. But the mice left.'}},{{false,'Block the holes'},{energy=-12,craft={4,1}},{false,'Nineteen holes. You left the twentieth out of respect.'}}}},
wall={t={false,'Behind the wallpaper'},x={false,'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
o={{{false,'Open the niche'},function(f,k)local A=ac(3);return R.fx(f,A==1 and{cash=18,mood=8}or A==2 and{mood=10}or{cond=-1},k)..(A==1 and b(false,' There was a jar of coins.')or A==2 and b(false,' There was a tin soldier. He had waited long enough.')or b(false,' There was a pipe. Now it is in the room.'))end},{{false,'Keep the drawing and paper over'},{mood=8,stress=-5},{false,'You framed the drawing. It shows this very house, with a flag.'}}}},
lodger={t={false,'The lodger'},x={false,'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},more={{false,'The instrument is already outside, in the rain.'},{false,'He plays, in his own words, "almost".'}},
o={{{false,'Yes'},{mood=12,stress=-8,fame=2},{false,'Passers-by now stop under your windows. Some with a slipper in hand.'}},{{false,'Yes, for $6'},{cash=6,mood=4},{false,'He paid at once and played something ironic.'}},{{false,'No'},{mood=-4},{false,'The piano was taken away. In the evenings he drums his fingers on the table.'}}}},
orchard={t={false,'Harvest'},x={false,'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
o={{{false,'Give to the neighbours'},{trust=8,fame=4,mood=8},{false,'For a month you were treated to your own apples in various pies.'}},{{false,'Take to the market'},{cash=11,energy=-14},{false,'Everything was sold. Even the wormy ones, "for honesty".'}},{{false,'Make jam'},{rations=4,energy=-10},{false,'Twenty jars. There were nineteen lids.'}}}},
guests={t={false,'Visitors asking'},x={false,'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
o={{{false,'Give the society $25'},{cash=-25,fame=14,mood=8},{false,'The shelter got new blankets. And your surname, misspelled.'}},{{false,'Give the inventor $30'},function(f,k)if f.cash<30 then a.err=b(false,'You need $30.');return false end;local ax=ac(5)<=2;return R.fx(f,{cash=ax and 45 or-30,mood=4},k)..(ax and b(false,' The potato peeler sells! Here is your share.')or b(false,' The machine took off. It was a potato peeler.'))end},{{false,'See nobody'},{fame=-4,stress=-2},{false,'They argued outside for a long time about whose fault it was.'}}}},
})local function bt(f,an)for u,T in ipairs(Z.allProps())do
local d,l=T[1],T[2]local m=B.Cities()[d]if not l.tenant and l.cond>=3 then
local q=x.roomIncome(l,m)if q>0 then
f.cash=f.cash+q;l.wear=(l.wear or 0)+1
if an then an.earned=an.earned+q end
end
end
if at(l,'garden')and a.current()>=5 and a.current()<=10 and d==B.S(a.hero)then
local bc=dx.swapActiveTown(d)if(bc.locker[1]or 0)<12 then bc.locker[1]=(bc.locker[1]or 0)+2;bc.dirty=true end
end
end
local l=x.here()if l then
local dc=x.count(l,'books')
if dc>0 then local r,aE=df(f);if aE>0 then av.gainCraft(f,r,aa(2,dc))end end
if at(l,'gym')then av.heal(f,1)end
if at(l,'office')then av.gainCraft(f,16,1)end
if at(l,'stove')and(a.current()>=11 or a.current()<=3)then av.heal(f,1)end
if at(l,'pipes')then av.heal(f,2)end
if at(l,'nursery')and a.Family then for u,c in ipairs(a.Family.atHome())do c.bond=aa(100,c.bond+1)end end
end
if(a.elapsed or 0)<x.gap then return end
local ae={}if l then
ae={'mice','wall'}if l.cond<=7 then ae[#ae+1]='leak';ae[#ae+1]='leak'end
if at(l,'rent')then ae[#ae+1]='lodger'end
if at(l,'garden')and(a.current()==9 or a.current()==8)then ae[#ae+1]='orchard';ae[#ae+1]='orchard'end
end
if f.cash>=600 and B.S(a.hero)then ae[#ae+1]='guests'end
if#ae>0 and ac(3)==1 then
local c=ae[ac(#ae)]
if c~=x.last and R.push(c,{})then x.last=c;x.gap=(a.elapsed or 0)+35+ac(30)end
end
end
function x.monthTax(f)local ca=-1
ca=ca+#Z.allProps()return H(0,as((f.cash-x.free)*0.015))+H(0,ca)*4
end
local function bn(f,an)
local l=x.here()if l then
if at(l,'stove')and(a.current()>=11 or a.current()<=3)then f.energy=aa(100,f.energy+5)end
if at(l,'bed')then f.energy=aa(100,f.energy+4)end
if at(l,'kitchen')then f.satiety=aa(100,f.satiety+5)end
if at(l,'living')then f.mood=aa(100,(f.mood or 60)+2)end
if at(l,'gym')then f.stress=H(0,(f.stress or 0)-1)end
if at(l,'plant')then f.mood=H(0,(f.mood or 60)-2)end
if at(l,'power')then f.mood=aa(100,(f.mood or 60)+2)end
if at(l,'pipes')then f.stress=H(0,(f.stress or 0)-1)end
if at(l,'bath')then f.stress=H(0,(f.stress or 0)-3)end
end
local G=a.current()if x.mon~=G then
if x.mon then
local be=aa(f.cash,x.monthTax(f))if be>0 then f.cash=f.cash-be;if an then an.tax=(an.tax or 0)+be end end
end
x.mon=G
end
end
local function dK()local l,d=x.target()if not l then a.screen=B.S(a.hero)and'housing'or'map';return end
a.House.screen(l,d)end
local function aX()x.gap,x.mon,x.workDay,x.last=30,nil,-1,nil end
D.reg('home',{reset=aX,day_step=bn,week_end=bt,extra=function()local ap={}for d,l in pairs(Z.ownedHome)do if l.up then ap[d]=l.up end end
return{u=ap,g=x.gap,m=x.mon,w=x.workDay,l=x.last}end,setExtra=function(j)aX()for d,ap in pairs(j.u or{})do if Z.ownedHome[d]then Z.ownedHome[d].up=ap end end
x.gap,x.mon,x.workDay,x.last=j.g or(a.elapsed or 0)+30,j.m,j.w or-1,j.l
end,screens={home_up=dK},})
end
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b,aL=a.L,a.roll
local B,ad,aS,av,Z=a.World,a.Civic,a.Know,a.Hero,a.Items
local function am(s)return b(s[1],s[2])end
local aR,cF=6,6
local aq=aR*cF
local p={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=p
local a0={}local function P()return a.elapsed or 0 end
local function bf()a0={};a.dirty=true end
p.touch=bf
local bu={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local b1={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad'}},{'homes',{false,'Housing'},24,5,{false,'new flats'}},{21,{false,'Market hall'},18,4,{false,'trade under a roof'}},
{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},
{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},{12,{false,'Museum'},-4,4,{false,'a place to go'}},
{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'new flats'}},{'bc',{false,'Business centre'},40,2,{false,'offices and an exchange'},1925},
{13,{false,'Plant'},34,1,{false,'jobs and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}p.MUN=b1
local a4={}
for u,G in ipairs(b1)do a4[tostring(G[1])]=G end
p.MKEY=a4
function p.effect(d,G)local q=a.Politics.big(d,G[3])return am(G[5])..' · '..(q>0 and'+'or'')..a.Purse.short(q)..b(false,'/wk')end
local bv={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function p.districts(m)return m.ghost and 1 or S(m.class or 1,1,4)end
p.LAND=bv
local function a2(d)local A=p.own[d];if not A then A={};p.own[d]=A end;return A end
local function ck(i)local N,ag={},i-1
local a_,r,A=M(ag/aq)*aq,ag%aq%aR,M(ag%aq/aR)
for cU=-1,1 do for a6=-1,1 do
local k,v=r+a6,A+cU
if(a6~=0 or cU~=0)and k>=0 and k<aR and v>=0 and v<cF then N[#N+1]=a_+v*aR+k+1 end
end end
return N
end
function p.plan(d)local r=a0[d]local bE=a.Past and M(a.Past.ruinLevel(d)/10)*10 or 0
if r and r.y==a.year and r.z==bE then return r end
local m=B.Cities()[d]local q=p.districts(m)*aq
r={y=a.year,n=q,z=bE,shown={},at={}}a0[d]=r
local X=a2(d)local cd=a.Works and a.Works.gone[d]or{}local function br(h,a7,aI)local ba=a7 and aq or q
local t=aL(d*131+aI,811,ba)
for Q=0,ba-1 do
local i=(t+Q*7-1)%ba+1
if ba%7==0 then i=(t+Q-1)%ba+1 end
if not r[i]and not X[i]then r[i]=h;if h.k then r.at[h.k..':'..h.u]=i end;return i end
end
end
if not m.ghost then
br({t='hall'},true,1);if not cd['church:1']then br({t='church'},true,2)end
if m.class>=2 then br({t='bank'},true,3);if not cd['park:1']then br({t='park'},true,4)end;br({t='club'},true,5)end
end
local bL=M(q*(m.class==1 and 0.42 or 0.5))local cp=0
local bQ={}for c=1,23 do local J=m.services and m.services[c]or m.business and m.business[c];if J then bQ[c]=J.open-(a.Works and not ad.private(c)and select(2,a.Works.gains(d,c))or 0)end end
for y=1,24 do
for c=1,23 do
local J=m.services and m.services[c]or m.business and m.business[c]local ba=c==19 and 24 or c==20 and 12 or 5
if J and not J.built and y<=J.count and y<=ba and(y==1 or cp<bL)then
local aK=false
local bc=cd[c..':'..y]local c4=not bc and bQ[c]>0
if c4 then bQ[c]=bQ[c]-1 end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==d and o.acqK==c and o.acqU==y then aK=true end end
if not aK and(y==1 and c<=12 or aL(d*17+c*100+y,816,100)>bE*0.7)then
r.shown[c]=(r.shown[c]or 0)+1
if bc~='x'then br({t='obj',k=c,u=y,open=c4},y==1 and c~=13,c*100+y)end
cp=cp+1
end
end
end
end
local d5=m.d and m.d.poor and m.d.pop and m.d.poor/H(1,m.d.pop)or 0.3
local ap={};for z=1,q/aq do ap[z]=a.Ward and a.Ward.shift(d,z)or 0 end
for i=1,q do
if not r[i]then
local e=aL(d*977+i,812,100)local l=m.class==1 and 46 or 62
if m.ghost then r[i]={t=e<50 and'ruin'or'wood'}
elseif bE>0 and aL(d*29+i,817,100)<=bE*0.8 then r[i]={t='ruin'}elseif e<=l then r[i]={t='house',c=S(10-aL(d*13+i,813,6)-as(d5*4)+aL(d+i*3,814,3)+ap[M((i-1)/aq)+1],1,10)}elseif e<=l+12 then r[i]={t='wood'}elseif e<=l+24 then r[i]={t='free'}
elseif e<=l+34 then r[i]={t='field'}else r[i]={t='ruin'}end
end
end
for i,h in pairs(X)do if i<=q then r[i]=h.k=='alt'and{t=h.tt,c=h.cc}or{t='own',o=h}end end
return r
end
local function ea(d,o)if(o.acqK or 0)<=0 then return nil end
local X,c,L=a2(d),o.acqK,nil
for i,h in pairs(X)do if h.f==o.id then if h.k~='firm'then return nil end;L=i end end
local ee=L and X[L]if L then X[L]=nil end
o.acqK=0;a0[d]=nil
local Y=p.plan(d)o.acqK=c;if L then X[L]=ee end
a0[d]=nil
for i=1,Y.n do local h=Y[i];if h.t=='obj'and h.k==c and h.u==o.acqU then return i,L end end
end
function p.settle(d)local X,cJ=a2(d),{}local m=B.Cities()[d]if not m or m.ghost then return end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==d and not o.at and(o.acqK or 0)>0 then
o.at=true
local i,aj=ea(d,o)if i and i~=aj then if aj then X[aj]=nil end;X[i]={k='firm',f=o.id};bf()end
end
end
local Y=p.plan(d)local bz=false
local function bV(V,h)for u,a3 in ipairs({'free','field','wood','ruin','house'})do
for u,i in ipairs(V)do
if Y[i]and Y[i].t==a3 and not X[i]then X[i]=h;bz=true;Y[i]={t='own',o=h};return i end
end
end
end
local aM
local function b4()if not aM then aM={};local t=aL(d,815,Y.n);for Q=0,Y.n-1 do aM[Q+1]=(t+Q*5-1)%Y.n+1 end end
return aM
end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==d then
cJ[o.id]=true
local L,bG=nil,0
for i,h in pairs(X)do if h.f==o.id then if h.k=='firm'then L=i elseif h.k=='shop'and not h.w then bG=bG+1 end end end
local e=not L and a.Block.want;if e and e[1]==d and X[e[2]]and X[e[2]].k=='lot'and not X[e[2]].b then L=e[2];X[L]={k='firm',f=o.id};a.Block.want=nil;bz=true end
if not L then L=bV(b4(),{k='firm',f=o.id})end
if L and not a.Biz.retail(o)and not o.illegal then
while bG<(o.ext or o.level or 1)-(o.ext and 0 or 1)do
local V=ck(L)for i,h in pairs(X)do if h.f==o.id and h.k=='shop'then for u,Q in ipairs(ck(i))do V[#V+1]=Q end end end
if not(bV(V,{k='shop',f=o.id})or bV(b4(),{k='shop',f=o.id}))then break end
bG=bG+1
end
end
end
end
local a1,a3=0,#Z.props(d)for i,h in pairs(X)do
if h.f and not cJ[h.f]then X[i]=nil;bz=true
elseif h.k=='home'and not h.w then
if a1<a3 then a1=a1+1 else X[i]=nil;bz=true end
end
end
while a1<a3 and bV(b4(),{k='home'})do a1=a1+1 end
if bz then bf()end
end
function p.rank(d,c,y)local q=y
for aI,s in pairs(a.Works and a.Works.gone[d]or{})do local k,v=aI:match('^(%d+):(%d+)$');if s and tonumber(k)==c and tonumber(v)<y then q=q-1 end end
return q
end
function p.grade(d,c,y)local m=B.Cities()[d]
local bs=a.Works and a.Works.gone[d]and a.Works.gone[d][c..':'..y]if bs then return H(1,7-aL(d*7+c*31+y,821,3)-M((P()-(tonumber(bs)or 0))/130)),a.year end
local X=y
if not ad.private(c)then y=p.rank(d,c,y)end
local u,J,aT=ad.condition(m,c,y)
J=J or 5
if not aT and not ad.private(c)and not m.ghost then
J=J-aL(d*7+c*31+y,821,4)+1
if a.Mayor then for u,c1 in ipairs(a.Mayor.LINES)do for u,e in ipairs(c1[4]or{})do if e==c then J=J-M(H(0,100-a.Mayor.level(d,c1[1]))/40)end end end end
local i=a.Ward and p.plan(d).at[c..':'..X]
if i then J=J+as(a.Ward.shift(d,a.Ward.of(i))*0.7)end
J=S(J,1,10)end
local bn=p.fix[d]and p.fix[d][c..':'..y]if bn and not aT then J=aa(10,J+H(0,4-M((P()-bn)/180)))end
return J,aT
end
local function cz(J)return J>=9 and b(false,'excellent')or J>=7 and b(false,'good')or J>=5 and b(false,'fair')or J>=3 and b(false,'poor')or b(false,'dangerous')
end
p.word=cz
local function bq(d)return a.Politics and a.Politics.mayorCid==d end
function p.fixCost(d,c,J)return a.Politics.big(d,8+(10-J)*a.Works.wage(d)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function p.repair(d,c,y)local aY=a.Politics
local J,aT=p.grade(d,c,y)if not bq(d)or aT or J>=9 then return false,b(false,'No repair needed.')end
local bm=p.fixCost(d,c,J)local u,bg=aY.ensureCityGov(d)if bg<bm then return false,b(false,'The treasury has ')..a.dollars(bg)..'.'end
return D.tx(function()aY.treasury[d]=bg-bm
p.fix[d]=p.fix[d]or{};p.fix[d][c..':'..y]=P()aY.changeApproval(d,2)ad.refresh();bf()a.log(b(false,'Mayor'),ad.placeName(c)..b(false,': repaired, -')..a.dollars(bm)..b(false,' of the treasury.'))
return true
end)end
function p.revenue(d)local q=0
for u,h in pairs(p.own[d]or{})do if h.k=='m'and not h.w then q=q+a.Politics.big(d,a4[h.s][3])end end
return q
end
function p.store(o)for u,h in pairs(p.own[o.cid]or{})do if h.k=='store'and h.f==o.id and not h.w then return true end end
return false
end
local function bX(d)return Z.homePrice(B.Cities()[d])or 400 end
function p.far(d,i)if i>aq then return nil end
local r=p.plan(d)if not r.hall then for Q=1,aq do if r[Q]and r[Q].t=='hall'then r.hall=Q;break end end;r.hall=r.hall or 15 end
local k,v=i-1,r.hall-1
return H(math.abs(k%aR-v%aR),math.abs(M(k/aR)-M(v/aR)))end
local ds,dv={16,8,4,2,1.5},{0.7,1,1.7,3,4.5,7}function p.near(d,i)local q=p.far(d,i);return q and ds[S(q,1,5)]or 1 end
function p.land(d,i)return bX(d)*0.045*a.Ward.land(d,i)*p.near(d,i)*(dv[B.Cities()[d].class or 1]or 1)end
function p.address(d,i)return 1+(({[16]=0.6,[8]=0.4,[4]=0.2,[2]=0.1})[p.near(d,i)]or 0)end
function p.landPrice(d,i)local h=p.plan(d)[i]local t=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[h.t]return t and H(8,as(p.land(d,i)*t+(h.t=='house'and bX(d)*a.Ward.land(d,i)*(0.12+0.04*(h.c or 5))or 0)))
end
local bO
function p.firmNear(d,i)local X=p.own[d]or{}for u,Q in ipairs(ck(i))do
local h=X[Q]if h and h.f and(h.k=='firm'or h.k=='shop'or h.k=='store')then
for q,o in ipairs(a.Biz.firms)do if o.id==h.f and not a.Biz.retail(o)and not o.illegal and o.cond>0 then return o,q end end
end
end
end
bO=p.firmNear
function p.buyLand(d,i)local f,h=a.person,p.plan(d)[i]local ar=p.landPrice(d,i)if not ar then return false,b(false,'This plot is not for sale.')end
if f.cash<ar then return false,b(false,'You are short of ')..a.dollars(ar-f.cash)..'.'end
return D.tx(function()f.cash=f.cash-ar
a2(d)[i]={k='lot',b=h.t~='free'and h.t or nil,c=ar}bf()a.log(b(false,'Land'),b(false,'Bought a plot in ')..B.title(B.Cities()[d])..', '..a.dollars(ar)..'.')return true
end)
end
local function cc(bB,aW)return a.Works.start(bB,aW or a.Works.offers(bB)[2])end
function p.clearLand(d,i,aW)local h=a2(d)[i]if not h or h.w or h.k=='lot'and not h.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[h.k]then return false end
return cc(a.Works.plan(d,i,'raze',nil,'me'),aW)
end
function p.buildCost(d,ay,o)if ay=='shop'then return a.Biz.upgradeCost(o)elseif ay=='store'then return 220*(o and a.Biz.size(o)or 1)elseif ay:sub(1,2)=='g:'then return a.Block.price(d,ay)elseif ay=='home'then return as(bX(d)*0.75)else return as(bX(d)*0.95)end
end
function p.shopsPlanned(o)local q=0
for u,h in pairs(p.own[o.cid]or{})do if h.k=='shop'and h.f==o.id and h.w then q=q+1 end end
return q
end
function p.canBuild(d,i,ay)local h=a2(d)[i]if not h or h.k~='lot'then return false end
if h.b then return false,b(false,'Clear the plot first.')end
local o=(ay=='shop'or ay=='store')and bO(d,i)if(ay=='shop'or ay=='store')and not o then return false,b(false,'Your plant is not next to this plot.')end
if ay=='shop'and a.Plant.total(o)+p.shopsPlanned(o)+(o.b and 1 or 0)>=a.Plant.limit(o)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
function p.build(d,i,ay,aW)local ax,G=p.canBuild(d,i,ay)if not ax then return false,G end
return cc(a.Works.plan(d,i,'build',ay,'me'),aW)end
function p.sellLot(d,i)local h=a2(d)[i]if not h or h.w or(h.k~='lot'and h.k~='rent'and h.k~='block')then return false end
return D.tx(function()local cZ=M((h.c or 20)*0.75)a.person.cash=a.person.cash+cZ
a2(d)[i]=(h.k=='rent'or h.k=='block')and nil or(not h.b and{k='clear'}or nil)bf()a.err=b(false,'Sold for ')..a.dollars(cZ)..'.'return true
end)end
function p.canCity(d,i)
local h=p.plan(d)[i]if not bq(d)or not(bv[h.t]or h.t=='own'and h.o.k=='clear')then return false end
if h.t=='house'and(h.c or 5)>2 then return false,b(false,'A sound house stands here. Pull it down first.')end
return true
end
function p.cityBuild(d,i,aI,aW)local ax,G=p.canCity(d,i)if not ax or not a4[aI]then return false,G end
return cc(a.Works.plan(d,i,'build',aI,'city'),aW)end
function p.site(d)p.settle(d)local Y=p.plan(d)for u,a3 in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,Y.n do
local h=Y[i]if h.t==a3 and(a3~='house'or(h.c or 5)<=2)or a3=='clear'and h.t=='own'and h.o.k=='clear'then return i end
end
end
end
function p.autoBuild(d,aI,aW)local i=p.site(d)if not i then return false,b(false,'There is no free land left in the town.')end
return p.cityBuild(d,i,aI,aW)end
function p.menu(d,g,co,L)local V={}for u,G in ipairs(b1)do if not G[6]or a.year>=G[6]then V[#V+1]=G end end
local k,v=a.pager(L,#V,co)return V,k,v
end
function p.ownName(h)if h.k=='m'then return h.mn and a.Alive.monument(h.mn)or am(a4[h.s][2])end
if h.k=='block'or h.k:sub(1,2)=='g:'then return a.Block.name(h)end
local aD={firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return am(aD[h.k]or aD.clear)end
local function bt(f,an)local bk={}for d,X in pairs(p.own)do
local m=B.Cities()[d]for i,h in pairs(X)do
if h.w then
if a.Works.tick(d,h,an)then
h.w,h.mw,h.ct,h.cw,h.st=nil,nil,nil,nil,nil;a0={}local ab=p.ownName(h)
if h.k=='raze'then bk[#bk+1]=function()a.Works.cleared(d,i,h)end
elseif h.k=='shop'then
for u,o in ipairs(a.Biz.firms)do
if o.id==h.f then
local d6=a.Biz.nextWorkshopProduct(o)a.Plant.rooms(o);o.ext=(o.ext or 0)+1;a.Plant.grow(o);o.cond=aa(10,(o.cond or 8)+1)
ab=b(false,'workshop #')..o.level..(o.level<=3 and' ('..d6..')'or'')..b(false,'. It needs workers')o.lastEvent=b(false,'Opened ')..ab..'.'end
end
elseif h.k:sub(1,2)=='g:'then a.Block.made(h)elseif h.k=='home'then
local c7=as((ad.monthlyRoomRent(m)or 40)*p.address(d,i))
Z.addProp(d,{cond=10,upkeep=H(4,as(c7*0.18)),tenant=false,rentRate=c7,tp=4,f=1})elseif h.k=='m'then
if h.mv then bk[#bk+1]=function()a.Works.moved(d,h)end
elseif h.s=='social'then local k,v=a.Works.social(d,i);a.Politics.changeApproval(d,k-v);ab=ab..b(false,'. The poor +')..k..b(false,'%, the well-off -')..v..'%'
elseif not h.ci then a.Politics.changeApproval(d,a4[h.s][4])end
local t=tonumber(h.s)if t==1 and m.services and not m.services[1]then ab=ab..b(false,'. It opens with the new year')end
ad.refresh()end
if not h.ci or d==B.S(a.hero)then a.log(b(false,'Building'),b(false,'Finished: ')..ab..'.')end
if an and not h.ci and not an.stopReason then an.stopReason=b(false,'Building finished: ')..ab..'.'end
end
elseif h.k=='rent'and not h.g and m and not m.ghost then
local q=as((Z.weeklyRoomRent(m)or 6)*1.5*p.address(d,i))f.cash=f.cash+q
if an then an.earned=(an.earned or 0)+q end
end
end
end
for u,aV in ipairs(bk)do aV()end
if#bk>0 then bf();ad.refresh()end
end
p.week=bt
local function dW(d,Y,z)local aZ,c9=a.TownArt,{}local cI,dC={},nil
if d==B.S(a.hero)and a.Owner then cI,dC=a.Owner.notice(d)end
for q=1,aq do
local h=Y[(z-1)*aq+q]if h.t=='own'then
local e=h.o
local t=tonumber(e.s)or e.s
local bL=e.w and(e.k=='raze'and b(false,'razing ')or b(false,'works '))..e.w or e.k=='m'and am(bu[t]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[e.k]
if bL then aZ.label(q,bL,e.k~='m'and e.k~='clear')end
else
local c=h.t=='obj'and h.k or h.t
if cI[(z-1)*aq+q]then aZ.label(q,b(false,'for sale'),true)elseif aZ.named(h,not c9[c])then c9[c]=true;aZ.label(q,am(bu[c]))end
end
end
end
local function b8(d,i,ai)
local m,h=B.Cities()[d],p.plan(d)[i]local f,bC=a.person,bq(d)local ah={}local function F(cg,aV)if#ah<4 then ah[#ah+1]={cg,aV}end end
local function bh(aV)return function()local ax,G=aV();if G or not ax then a.err=a.err or not ax and(G or b(false,'Not now.'))or nil end end end
local function bD(cj,b6,dS)return function()if f.cash<b6 then a.err=b(false,'You need ')..a.dollars(b6)..'.';return end
if not a.Week.spend(cj)then return end
D.tx(function()f.cash=f.cash-b6;a.err=dS()end)end
end
local function by(q,G)f.stress=H(0,(f.stress or 0)-q);f.mood=aa(100,(f.mood or 60)+G)end
local function cP()if bC then F(b(false,'Build for the town'),function()p.mode='city';a.page=1 end)end
end
local function bS()if bC then F(b(false,'Decide its fate'),a.go('orders'))end end
local function bF(e)F(e.town and b(false,'Ask the mayor to sell')or b(false,'See the owner'),function()a.Owner.go(d,i)end)end
local function bI(k,aI)return function()a.Works.tender(a.Works.plan(d,i,k,aI,'me'))end end
local function bx(k,aI)return' · '..b(false,'about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,k,aI,'me')))end
if h.t=='obj'then
local J,aT=p.grade(d,h.k,h.u)
local ab=h.k==19 and select(2,ad.shopProfile(m,h.u))or h.k>=15 and h.k<=18 and ad.utility(m,h.k)or h.k==13 and(ad.placeName(13):gsub('ы$','')..': '..(m.items[h.u]and B.product(m,h.u)or''))or ad.placeName(h.k)local ao=b(false,'Built in ')..ad.yearBuilt(m,h.k,h.u)..b(false,', condition ')..cz(J)..', '..J..'/10. '
if not h.open then ao=ao..b(false,'Closed.')else
local dV=m.services and m.services[h.k]or m.business and m.business[h.k]local q=ad.staff(dV,ad.private(h.k)and h.u or p.rank(d,h.k,h.u))if(q or 0)>0 then ao=ao..b(false,'Staff ')..q..b(false,'. ')end
if ad.private(h.k)then local t,be=ad.company(m,h.k,h.u);ao=ao..b(false,'Turnover ')..a.dollars(as(t))..b(false,' a year, tax ')..a.dollars(as(be))..'.'end
end
if ai and h.open then
local c=h.k
if c==1 or c==2 then F(b(false,'Study'),function()a.open('edu_law',1)end)
elseif c==3 or c==22 then F(b(false,'See a doctor'),a.go('clinic'))elseif c==5 or c==6 or c==14 then F(b(false,'Tickets'),function()a.open('transit',1)end)elseif c==19 or c==21 then F(b(false,'Go in'),a.go('shop'))elseif c==13 then F(b(false,'Jobs here'),function()a.open('jobs',1)end)
elseif c==20 then F(b(false,'Vacancies'),function()a.open('jobs',2)end)elseif c==9 then F(b(false,'Have a look · 30 min'),bD(30,0,function()by(5,5);return b(false,'You stood and read the plaque. Stress -5.')end))
elseif c==12 then F(b(false,'Visit · 1 h, $1'),bD(60,1,function()by(8,8);if f.museumDay~=P()then f.museumDay=P();av.gainCraft(f,13,1)end;return b(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local e=a.Owner.of(d,i)if e then ao=ao..(e.town and b(false,' Town property: talk to the mayor.')or b(false,' Owner: ')..e.name..(a.Owner.sells(e)and b(false,', sells.')or'.'));if ai then bF(e)end end
if a.Works.can(d,i)then bS()end
return ab,ao,ah
elseif h.t=='own'then
local e=h.o
local ab=p.ownName(e)if e.w then
local aK=e.py~='c'if e.st then
if aK or bC then F(b(false,'Hire somebody else'),function()a.Works.tender(a.Works.plan(d,i,'go',nil,aK and'me'or'city'))end)end
return ab,b(false,'The contractor vanished with the advance, the work has stopped.'),ah
end
if e.cw then
local ce=a.Works.firm(e.cw.f);local ag=ce and(ce.workers>=100 and 20 or ce.workers>=20 and 5)or 1
F(b(false,'Send more: ')..ag,bh(function()return a.Works.crew(d,i,ag)end))
if e.cw.n>0 then F(b(false,'Recall: ')..aa(ag,e.cw.n),bh(function()return a.Works.crew(d,i,-aa(ag,e.cw.n))end))end
return ab,b(false,'Your own people at work: ')..e.cw.n..(e.cw.n>0 and b(false,'. Weeks left: ')..e.w or b(false,'. The work has stopped'))..'.',ah
end
return ab,(e.ct and e.ct.n..b(false,', people ')..e.ct.p..'. 'or'')..b(false,'Weeks left: ')..e.w..'.'..(e.ct and e.ct.r>0 and b(false,' Still to pay ')..a.dollars(e.ct.r)..'.'or'')..(e.ct and e.ct.w and b(false,' Stopped: no money.')or'')..(e.mv and b(false,' Then the old building goes.')or''),ah
end
if e.k=='m'then
if e.s=='bc'and ai then F(b(false,'The exchange'),function()a.open('stock',1)end);F(b(false,'Vacancies'),function()a.open('jobs',2)end)end
if(e.s=='park'or e.s=='sq')and ai then F(b(false,'Take a walk · 1 h'),bD(60,0,function()by(10,6);return b(false,'An hour without hurry. Stress -10.')end))end
bS();local E=a.Owner.of(d,i);if ai and E then bF(E)end
return ab,(e.mn and b(false,'Bronze, flowers and a pigeon on the head.')or b(false,'Built by the town: ')..p.effect(d,a4[e.s])..'.'),ah
elseif e.k=='firm'or e.k=='shop'or e.k=='store'then
local o,q
for Q,T in ipairs(a.Biz.firms)do if T.id==e.f then o,q=T,Q end end
if not o then return ab,'',ah end
F(b(false,'Run the business'),function()a.Biz.selIdx=q;a.open('business',1)end)if a.Plant.has(o)and e.k=='firm'then F(b(false,'The building'),function()a.Plant.open(o)end)end
local dU=not a.Biz.retail(o)and not o.illegal
if e.k=='firm'and ai then F(b(false,'Close and clear'),function()a.confirm(b(false,'Close it to pull it down?'),o.name..b(false,': you will get ')..a.dollars(a.Biz.liquidationValue(o))..b(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),bh(function()return a.Power.shut(d,i)end),b(false,'Close'))
end)end
if e.k~='firm'and ai then F(b(false,'Pull down')..bx('raze'),bI('raze'))end
return e.k=='firm'and o.name or ab,b(false,'Cash ')..a.dollars(o.cash)..b(false,', workshops ')..(o.level or 1)..b(false,', gear ')..o.cond..'/10. '
..(not dU and b(false,'Departments are added inside the building.')or a.Plant.total(o)>=a.Plant.limit(o)and b(false,'The plant is complete.')or b(false,'A workshop can be added to the building or put on a neighbouring plot.')),ah
elseif e.k=='home'then
local aK=a.Works.homeAt(d,i)if not aK then return ab,'',ah end
if ai then F(b(false,'Manage'),function()a.estate=aK;a.screen='estate'end);F(b(false,'Rooms'),function()a.estate=aK;a.screen='home_up'end);F(b(false,'Floors'),function()a.Block.open(d,i)end);F(b(false,'Pull down')..bx('raze'),bI('raze'))end
return a.Market.homeName(aK),b(false,'Condition ')..aK.cond..'/10. '..(aK.tenant and b(false,'Let to tenants.')or''),ah
elseif e.k=='rent'or e.k=='block'then
if ai then F(b(false,'Floors and rooms'),function()a.Block.open(d,i)end);F(b(false,'Sell'),function()a.confirm(b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(M((e.c or 20)*0.75))..'.',bh(function()return p.sellLot(d,i)end),b(false,'Sell'))end);F(b(false,'Pull down')..bx('raze'),bI('raze'))end
return ab,b(false,'Tenants pay ')..a.dollars(e.g and a.Block.income(d,e)or as((Z.weeklyRoomRent(m)or 6)*1.5))..b(false,' a week.'),ah
elseif e.k=='lot'then
if ai then
if e.b then F((e.b=='house'and b(false,'Pull down')or e.b=='bld'and b(false,'Pull down')or e.b=='wood'and b(false,'Fell it')or b(false,'Clear'))..bx('raze'),bI('raze'))
if e.b=='house'or e.b=='bld'then F(b(false,'Convert it · ')..a.dollars(a.Block.takeCost(d)),function()a.Block.take(d,i)end)end
else
local o=bO(d,i)local function v(cg,ay)F(cg..bx('build',ay),function()local ax,G=p.canBuild(d,i,ay);if ax then bI('build',ay)()else a.err=G end end)end
if o and a.Plant.total(o)+p.shopsPlanned(o)<a.Plant.limit(o)then v(b(false,'Workshop'),'shop')end
if o and not p.store(o)then v(b(false,'Warehouse'),'store')end
F(b(false,'Build...'),function()a.Block.raise(d,i)end)end
if#ah<4 then F(b(false,'Sell'),function()a.confirm(b(false,'Sell the plot?'),b(false,'You will get ')..a.dollars(M((e.c or 20)*0.75))..'.',bh(function()return p.sellLot(d,i)end),b(false,'Sell'))end)end
end
return ab,e.b and(b(false,'On it: ')..a.lower(e.bk and ad.placeName(e.bk)~=''and ad.placeName(e.bk)or am(bu[e.bk]or bv[e.b]))..b(false,'. It must be cleared before building.'))or b(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),ah
end
cP();local E=a.Owner.of(d,i);if ai and E then bF(E)end
return ab,b(false,'Town land.'),ah
elseif bu[h.t]then
local c=h.t
local ec=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[c]
if ai then
if c=='hall'then F(bC and b(false,'To your office')or b(false,'Go in'),a.go('politics'))elseif c=='bank'then F(b(false,'Go in'),function()a.open('bank',1)end)elseif c=='club'then F(b(false,'Go in'),function()a.open('underworld',1)end)
elseif c=='park'then F(b(false,'Take a walk · 1 h'),bD(60,0,function()by(10,6);return b(false,'An hour without hurry. Stress -10.')end))else F(b(false,'Sit in silence · 30 min'),bD(30,0,function()by(6,3);return b(false,'Candles and silence. Stress -6.')end))end
end
if c=='park'or c=='church'then bS()end
local E=a.Owner.of(d,i);if ai and E then bF(E)end
return am(bu[c]),am(ec),ah
end
local ar=p.landPrice(d,i)local ao=h.t=='house'and(b(false,'Condition ')..cz(h.c or 5)..', '..(h.c or 5)..'/10. ')or''
if ar then
local bM=p.far(d,i)if bM and bM<=3 then ao=ao..(bM==1 and b(false,'Next to the Town Hall, the dearest land. ')or b(false,'Blocks to the Town Hall: ')..bM..'. ')end
ao=ao..(a.Works.razeMan(h)>0 and(b(false,'Clearing about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'raze',nil,'me')))..'. ')or'')
local o=bO(d,i)if o then ao=ao..b(false,'Your plant is next door: a workshop fits here.')end
local e=a.Owner.of(d,i)if e then
local aO=a.Owner.notice(d)[i]ao=ao..(aO and h.t=='house'and b(false,'For sale: ')..a.lower(am(aO.h[1]))..b(false,', condition ')..aO.cond..b(false,'/10, rooms ')..aO.rooms..'. '
or a.Owner.sells(e)and b(false,'For sale for ')..a.dollars(a.Owner.price(e))..'. 'or b(false,'Not for sale, but you may ask. '))..(e.town and b(false,'Town land.')or b(false,'Owner: ')..e.name..'.')
if ai then
if aO and h.t=='house'then F(b(false,'Buy · ')..a.dollars(aO.price),function()a.confirm(b(false,'Buy: ')..am(aO.h[1])..'?',b(false,'Condition ')..aO.cond..b(false,'/10, rooms ')..aO.rooms..'.',bh(function()return a.Market.buyHome(d,aO)end),b(false,'Buy'))end)end
bF(e)end
elseif ai then
F(b(false,'Buy · ')..a.dollars(ar),function()a.confirm(b(false,'Buy the plot?'),am(bv[h.t])..'. '..b(false,'Price ')..a.dollars(ar)..b(false,', you have ')..a.dollars(f.cash)..'.',bh(function()return p.buyLand(d,i)end),b(false,'Buy'))
end)end
if h.t~='house'or(h.c or 5)<=2 then cP()end
if bC and h.t~='free'then bS()end
end
return am(bv[h.t]),ao,ah
end
p.describe=b8
function p.nameOf(d,i)return(b8(d,i,false))end
local function dh()local d=p.cid or B.S(a.hero)
local m=d and B.Cities()[d]if not m then return nil end
return d,m,d==B.S(a.hero)end
function p.show(d,i)p.cid=d;p.mode=nil;p.back=nil
p.settle(d)if i then p.sel=i;p.d=M((i-1)/aq)+1 end
a.screen='town'end
function p.showFirm(o)
p.settle(o.cid)for i,h in pairs(p.own[o.cid]or{})do if h.k=='firm'and h.f==o.id then return p.show(o.cid,i)end end
p.show(o.cid)end
local function dP()local d,m,ai=dh()if not d then a.screen='map';return end
p.settle(d)local q=p.districts(m)
p.d=S(p.d or 1,1,q)local Y=p.plan(d)if not p.sel or M((p.sel-1)/aq)+1~=p.d or not Y[p.sel]then p.sel=(p.d-1)*aq+1;for i=(p.d-1)*aq+1,p.d*aq do if Y[i].t=='own'or Y[i].t=='hall'then p.sel=i;break end end end
a.header(B.title(m)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(d)and b(false,'After the disaster: ')..a.Past.ruinText(d)or b(false,'Tap a building or a plot'))..(ai and''or b(false,' · you are away, look only')))
local E=M(464/(q+1))for c=1,q do
a.btn(8+(c-1)*E,68,E-4,42,a.Ward.name(d,c),function()p.d=c;p.sel=nil;p.mode=nil end)if c==p.d then a.ink(12+(c-1)*E,103,E-12,4)end
end
a.btn(8+q*E,68,E,42,b(false,'A list'),function()a.Ward.show(d,p.d)end)
a.tabCount,a.tabActions=q,{}for c=1,q do a.tabActions[c]=function()p.d=c;p.sel=nil;p.mode=nil;a.filter=c end end
a.filter=p.d
local aZ,d2=a.TownArt,a.oy
a.oy=0
aZ.draw(d,p.d,Y)aZ.pick((p.sel-1)%aq+1)dW(d,Y,p.d)a.hit(0,130,480,396,function(j,g)
local c=j and aZ.touch(j,g)if c then p.sel=(p.d-1)*aq+c;p.mode=nil end
end,'plan')a.oy=d2
if p.mode=='city'and bq(d)then
local u,bg=a.Politics.ensureCityGov(d)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(bg),448,19)
local V,k,v=p.menu(d,0,6,635)for c=k,v do
local G=V[c]local bB=a.Works.plan(d,p.sel,'build',tostring(G[1]),'city')a.btn(8+(c-k)%2*234,532+M((c-k)/2)*34,230,32,am(G[2])..' '..a.Purse.short(a.Works.usual(d,bB)),function()local ax,T=p.canCity(d,p.sel)
if ax then a.Works.tender(bB)else a.err=T or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local ab,ao,ah=b8(d,p.sel,ai)a.bold(16,511,ab,448,21)a.wrap(ao,536,448,21,#ah>2 and 2 or 3)for c,k in ipairs(ah)do
local dg=#ah>2
local dX=#ah%2==1 and c==#ah
a.btn(8+(c-1)%2*234,(dg and 584 or 614)+M((c-1)/2)*50,dX and 464 or 230,dg and 46 or 60,k[1],k[2])end
a.bottom(a.go(p.back or'place'))end
local function dN()local d,m,ai=dh()if not d then a.screen='map';return end
local z,aY=m.d,a.Politics
a.header(b(false,'Figures: ')..B.title(m),bq(d)and b(false,'your town')or b(false,'mayor ')..ad.mayor(m))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local g=212
local function W(k,v)a.text(16,g,k,290,19);a.bold(300,g,tostring(v),168,19,true);g=g+31 end
local function az(q)q=as(q or 0);local t=tostring(q);while true do local c;t,c=t:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if c==0 then break end end;return t end
if m.ghost or not z then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
W(b(false,'People'),az(z.pop));W(b(false,'Children'),az(z.kids));W(b(false,'Adults'),az(z.adults));W(b(false,'Elderly'),az(z.old))a.line(16,g,464,g);g=g+8
W(b(false,'At work'),az(z.work));W(b(false,'Looking for work'),az(z.seek));W(b(false,'Public service'),az(z.public));W(b(false,'In private firms'),az(z.private))
a.line(16,g,464,g);g=g+8
W(b(false,'Poor'),az(z.poor));W(b(false,'Middle'),az(z.middle));W(b(false,'Rich'),az(z.rich))a.line(16,g,464,g);g=g+8
W(b(false,'Born and died in a year'),az(z.births)..' / '..az(z.deaths));W(b(false,'Doctors'),az(a.Purse.doctors(d)));W(b(false,'Crimes in a year'),az(z.crimes))
a.text(16,g+2,b(false,'Care ')..z.care..b(false,' · clean ')..z.clean..b(false,' · safety ')..z.safe..b(false,' · roads ')..z.road,448,18)elseif a.filter==2 then
local V={}for c=1,23 do
local J=m.services and m.services[c]or m.business and m.business[c]
if J and J.count>0 then
local ci,c2,aC,G=11,1,0,0
for y=1,aa(J.open,5)do local e=p.grade(d,c,y);aC=aC+e;G=G+1;if e<ci then ci,c2=e,y end end
V[#V+1]={k=c,n=J.count,o=J.open,low=ci,u=c2,avg=G>0 and as(aC/G)or 0}end
end
local k,v=a.pager(716,#V,8)
for e=k,v do
local T=V[e]a.card(8,g-4,464,58,function()local Y=p.plan(d)for i=1,Y.n do if Y[i].t=='obj'and Y[i].k==T.k and Y[i].u==T.u then p.show(d,i);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,g+2,ad.placeName(T.k),290,19)a.bold(316,g+2,T.o..(T.n>T.o and b(false,' of ')..T.n or''),120,19,true)a.text(18,g+28,T.avg>0 and(b(false,'average condition ')..T.avg..'/10'..(T.low<5 and b(false,' · worst ')..T.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,g+8,'›',22,26)g=g+62
end
else
local o=aY.flow(d)local bb=a.Purse.short
W(b(false,'At work'),az(o.work));W(b(false,'Average wage'),a.dollars(o.wage)..b(false,'/wk'));W(b(false,'All wages a week'),bb(o.pay))
W(b(false,'Firms'),az(m.firms));W(b(false,'Their sales a week'),bb(o.sales))for u,c in ipairs({19,20,21,13})do local J=m.business and m.business[c];if J then W('  '..ad.placeName(c)..' · '..J.open,bb(J.sales/aY.YEAR))end end
a.line(16,g,464,g);g=g+8
if bq(d)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16 then
local be,bg,dz=aY.ensureCityGov(d)local d8,d9,d0=aY.cityBudgetNumbers(d)W(b(false,'Town treasury'),bb(bg));W(b(false,'Local tax'),be..'%');W(b(false,'Weekly revenue'),bb(d8));W(b(false,'Weekly spending'),bb(d9))
W(b(false,'Weekly result'),bb(d0));W(b(false,'Approval'),dz..'%')a.btn(8,g+4,464,48,b(false,'Where the money comes from and goes'),function()a.Purse.go('flow')end)else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),g+4,444,24)end
end
a.bottom(a.go('town'))end
function p.tags(d)local N,m={},B.Cities()[d]local f=a.person
local cm=#Z.props(d)if cm>0 then N[#N+1]=cm==1 and b(false,'your home')or b(false,'your homes: ')..cm elseif Z.lease and Z.lease.cid==d then N[#N+1]=b(false,'rented room')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==d then N[#N+1]=b(false,'job')end
if a.Politics and a.Politics.mayorCid==d then N[#N+1]=b(false,'you are the mayor')end
local bA=0
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==d then bA=bA+1;if bA==1 then N[#N+1]=o.name end end end
if bA>1 then N[#N+1]=b(false,'more firms: ')..(bA-1)end
local cO={}for u,r in ipairs(m.cells)do cO[r]=true end
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do if cO[s.hex]then N[#N+1]=a.Transit.name(s)end end
for u,h in pairs(p.own[d]or{})do if h.k=='lot'or h.k=='rent'then N[#N+1]=b(false,'land');break end end
local e=a.Family and a.Family.p
if e and e.cid==d then N[#N+1]=e.n end
if f and f.home==d and not f.noKin then N[#N+1]=b(false,'family')end
return N
end
local function dy(bn)local q=P()-bn
return q<=0 and b(false,'today')or q<60 and q..b(false,' days ago')or q<720 and M(q/30)..b(false,' months ago')or M(q/365)..b(false,' years ago')
end
local function dM()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local V={}for d,m in ipairs(B.Cities())do
if a.filter==1 then
local cw=p.tags(d)if#cw>0 then V[#V+1]={hex=m.cells[1],cid=d,name=B.title(m),sub=table.concat(cw,', '),key=-#cw}end
elseif aS.seenDay[d]and aS.visited[d]then
V[#V+1]={hex=m.cells[1],cid=d,name=B.title(m),sub=b(false,'last time ')..dy(aS.seenDay[d]),key=-aS.seenDay[d]}
end
end
if a.filter==1 then
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do
if not B.S(s.hex)then V[#V+1]={hex=s.hex,name=a.Transit.name(s),sub=b(false,'left on the way: ')..B.name(s.hex),key=0}end
end
end
table.sort(V,function(k,v)if k.key==v.key then return k.hex<v.hex end;return k.key<v.key end)
if#V==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local k,v=a.pager(716,#V,6)for c=k,v do
local T=V[c]local g=208+(c-k)*83
local L=T.hex==a.hero or T.cid and T.cid==B.S(a.hero)a.card(8,g,464,77);a.hit(8,g,L and 464 or 334,77,function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil;a.screen='map'end)a.bold(18,g+7,T.name,310,21)a.wrap(T.sub,g+34,310,19,2)
if L then a.text(344,g+26,b(false,'you are here'),120,18,true)else a.btn(344,g+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil
if T.cid and B.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function aX()p.own,p.fix,p.cid,p.sel,p.d,p.mode={},{},nil,nil,1,nil;a0={}end
D.reg('town',{reset=aX,week_end=bt,year_end=function()a0={}end,extra=function()return{o=p.own,f=p.fix}end,
setExtra=function(j)aX()p.own,p.fix=j.o or{},j.f or{}if(next(p.own)or next(p.fix))and#B.Cities()>0 then ad.refresh()end
end,screens={town=dP,town_sum=dN,spots=dM},})
end
do
local a=D.V
local w=a.Iso
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local aL=a.roll
local B=a.World
local af,bo,a8,aP,aB,I,U,b7,_=w.walls,w.flat,w.gable,w.hip,w.round,w.tree,w.line,w.cover,w.P
local aD=6
local aF,aN,bY,b2,bJ,bZ=40,30,240,130,526,165
local au={tall={},cache=nil}a.TownArt=au
local function aH(y,s,E,z,l,A,dA,cl)a8(y,s,y+E,s+z,l,A,dA);af(y,s,y+E,s+z,0,l,{nl=cl or 2,wh=4})end
local function ak(C,aA,K,al,l,dR,cl,E)bo(C,aA,K,al,l);af(C,aA,K,al,0,l,{nl=cl,fl=dR,w=E or 2})end
local function dF(C,al,K,dm,cB,q)local m={}for c=0,q-1 do
local y=C+(K-C)*(c+0.5)/q
local j,g=_(y,al,0)for e=0,2 do local k,v=g-dm,g-cB;if e%2==1 then k,v=v,k end;m[#m+1]=j-1+e;m[#m+1]=k;m[#m+1]=j-1+e;m[#m+1]=v end
if c<q-1 then local dk,dl=_(C+(K-C)*(c+1.5)/q,al,0);m[#m+1]=j+1;m[#m+1]=g-cB;m[#m+1]=dk-1;m[#m+1]=dl-cB;m[#m+1]=dk-1;m[#m+1]=dl-dm end
end
w.path(m)end
local function cv(C,aA,K,al,l,A,q)a8(C,aA,K,al,l,A,'v',3)dF(C+0.02,al,K-0.02,1,l-1,q)af(C,aA,K,al,0,l,{})U({C-0.04,al+0.05,0,K+0.04,al+0.05,0,K+0.04,aA,0})end
local function bN(C,aA,K,al)local m={}
local function dd(k,v,r,z,q)for c=0,q do local e=c/q;local y,s=k+(r-k)*e,v+(z-v)*e;for u,ag in ipairs({3,5,0,3})do m[#m+1]=y;m[#m+1]=s;m[#m+1]=ag end end end
dd(C,al,K,al,7);dd(K,al,K,aA,7)U(m)end
local function b5(C,aA,K,al,q)local m={}for c=0,q do local y=C+(K-C)*c/q;local k,v=aA,al;if c%2==1 then k,v=v,k end;for u,E in ipairs({y,k,0,y,v,0})do m[#m+1]=E end end
U(m)end
local function c6(s)local m={}for c=0,10 do local y=c/10;for u,E in ipairs({y,s-0.03,0,y,s+0.07,0,y,s+0.04,0,aa(1,y+0.1),s+0.04,0,aa(1,y+0.1),s,0,y,s,0,y,s-0.03,0})do m[#m+1]=E end end
U(m)end
local function bi(C,K,s,l,eh)bo(C,s-0.05,K,s+0.05,l,0);af(C,s-0.05,K,s+0.05,1,l,{nl=eh,wh=3,dark=2})end
local function cL(C,K,s,ag)local m={}for c=0,6 do local y=C+(K-C)*c/6;for u,E in ipairs(c%2==0 and{y,s,ag,y,s+0.1,ag-4}or{y,s+0.1,ag-4,y,s,ag})do m[#m+1]=E end end
for u,E in ipairs({K,s+0.1,ag-4,C,s+0.1,ag-4,C,s,ag,K,s,ag})do m[#m+1]=E end
U(m);b7({C,s,ag,K,s,ag,K,s+0.1,ag-4,C,s+0.1,ag-4})
end
local function b9(y,s,l)local j,g=_(y,s,0)local m={}for e=0,3 do local k,v=g+e*0.6,g+e*0.6-l;if e%2==1 then k,v=v,k end;m[#m+1]=j+e;m[#m+1]=k;m[#m+1]=j+e;m[#m+1]=v end
w.path(m)end
local function aT()local k,v={_(0.1,0.9,4)},{_(0.9,0.9,20)}for e=0,1 do w.path({k[1],k[2]-e,v[1],v[2]-e});local r,z={_(0.1,0.9,22)},{_(0.9,0.9,2)};w.path({r[1],r[2]-e,z[1],z[2]-e})end
end
local O={}O[1]=function(t)I(0.86,0.86,13);I(0.62,0.92,12)w.flag(0.5,0.4,24,14);aP(0.14,0.2,0.86,0.58,17,8);b9(0.5,0.58,7);af(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
O[2]=function()w.flag(0.42,0.42,40,10);aB(0.42,0.42,9,9,20,29,'dome')
cv(0.3,0.5,0.56,0.8,15,7,4)ak(0.1,0.16,0.88,0.6,18,2,8);I(0.85,0.85,13);I(0.1,0.9,12);return 46
end
O[3]=function()w.redcross(0.42,0.34,46,13)ak(0.52,0.54,0.88,0.84,13,1,3);ak(0.14,0.16,0.74,0.54,36,4,6);w.car(0.3,0.8,true);I(0.12,0.78,11);return 56
end
O[22]=function()w.redcross(0.4,0.4,30,11);ak(0.16,0.2,0.7,0.62,21,2,5);I(0.84,0.7,15);I(0.8,0.88,12);I(0.4,0.86,10);return 40 end
O[23]=function()aH(0.12,0.18,0.6,0.36,15,10,'u',5);I(0.84,0.36,15);I(0.86,0.66,14);U({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});bN(0.08,0.1,0.94,0.92);return 34 end
O[4]=function()w.car(0.5,0.88,true);w.flag(0.36,0.36,24,13)bo(0.16,0.18,0.76,0.66,22);b9(0.46,0.66,8)af(0.16,0.18,0.76,0.66,18,22,{dark=1});af(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
O[5]=function()bo(0.14,0.56,0.86,0.8,11,0);bi(0.2,0.5,0.7,7,5);bi(0.55,0.85,0.7,7,5)
U({0.16,0.8,0,0.16,0.8,11});U({0.5,0.8,0,0.5,0.8,11});U({0.84,0.8,0,0.84,0.8,11})ak(0.14,0.16,0.6,0.4,14,1,5,3);I(0.8,0.28,14);return 24
end
O[6]=function()bi(0.02,0.3,0.84,9,4);bi(0.34,0.62,0.84,9,4);bi(0.66,0.9,0.84,10,2);c6(0.84)
local j,g=_(0.5,0.56,33)aP(0.4,0.36,0.6,0.56,40,12);w.path({j-6,g-6,j-2,g-5,j-2,g,j-6,g-1,j-6,g-6,j-4,g-3,j-3,g-4});af(0.4,0.36,0.6,0.56,14,40,{})aP(0.08,0.28,0.92,0.58,14,8);af(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
O[7]=function()bi(0.3,0.62,0.8,8,0);bi(0.64,0.86,0.8,12,1);c6(0.8);aH(0.12,0.14,0.34,0.46,13,8,'v',1);aH(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
O[8]=function()for c=2,0,-1 do ak(0.12+c*0.26,0.7,0.34+c*0.26,0.84,8+(c%2)*8,1+c%2,0)end
U({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});U({0.55,0.6,34,0.55,0.6,18})
aH(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
O[9]=function(t)for c=0,5 do local k=c*1.05+0.5;if math.sin(k)+math.cos(k)>0 then I(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
if t%2==0 then
local j,g=_(0.5,0.5,34);w.path({j,g-13,j-2,g-11,j-2,g-8,j+2,g-8,j+2,g-11,j,g-13,j,g-8,j-4,g-5,j+6,g-9,j-4,g-5,j-2,g,j+2,g,j+3,g-7});aB(0.5,0.5,3,3,8,34)
else aB(0.5,0.5,4,1,8,44)end
ak(0.4,0.4,0.6,0.6,8,1,0);w.disc(0.5,0.5,17);w.disc(0.5,0.5,24)for c=0,5 do local k=c*1.05+0.5;if math.sin(k)+math.cos(k)<=0 then I(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
return 46
end
O[10]=function()
local j,g=_(0.44,0.68,13);w.path({j-7,g-4,j+5,g+3,j+5,g-5,j-7,g-12,j-7,g-4,j-7,g-12,j-1,g-3,j+5,g-5})aP(0.16,0.22,0.74,0.66,20,9);af(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});I(0.86,0.56,14);I(0.6,0.88,11);return 36
end
O[20]=function(t,cA)local l=cA>=1950 and 52 or 34;ak(0.24,0.22,0.68,0.64,l,M(l/7),5);ak(0.16,0.2,0.86,0.8,8,1,7);return l+6 end
O[11]=function()aP(0.66,0.24,0.84,0.42,42,9);af(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bo(0.12,0.26,0.64,0.68,17);for c=0,2 do local C,K=0.16+c*0.16,0.27+c*0.16;U({C,0.68,0,C,0.68,11,K,0.68,11,K,0.68,0,C,0.68,4,K,0.68,4,K,0.68,8,C,0.68,8})end
af(0.12,0.26,0.64,0.68,0,17,{});w.car(0.46,0.88,true);return 54
end
O[12]=function()cv(0.2,0.14,0.8,0.7,19,12,6);I(0.12,0.88,11);I(0.9,0.82,12);return 38 end
O[13]=function(t,u,u,bs)if not bs then w.smoke(0.2,0.2,60,8);w.smoke(0.4,0.2,50,7)end
aB(0.86,0.72,6,6,0,12,'dome')for c=3,0,-1 do
local C,K=0.08+c*0.17,0.25+c*0.17
U({C,0.84,14,C,0.84,23,K,0.84,14,K,0.38,14,C,0.38,23,C,0.84,23})local k,v={_(C,0.84,23)},{_(C,0.38,23)};local r,z={_(K,0.38,14)},{_(K,0.84,14)}w.hatch(k[1],k[2],v[1],v[2],r[1],r[2],z[1],z[2],4);b7({C,0.84,14,C,0.84,23,C,0.38,23,K,0.38,14,K,0.84,14})
end
af(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aB(0.2,0.2,4,3,0,60);aB(0.4,0.2,4,3,0,50);bN(0.04,0.04,0.96,0.95);return 62
end
O[14]=function()local j,g=_(0.56,0.7,0)w.path({j-20,g-12,j-22,g-20,j-18,g-19,j-13,g-12,j+12,g+3,j+16,g+7,j+10,g+7,j-18,g-9,j-20,g-12})
w.path({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});w.path({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3,j-6,g-2,j-15,g+8})w.mark({j-22,g-20,j-18,g-19,j-13,g-12,j+16,g+7,j+10,g+7,j-18,g-9});w.mark({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});w.mark({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3})
U({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for c=0,4 do U({0.05+c*0.2,0.73,0,0.15+c*0.2,0.73,0})end
aH(0.14,0.1,0.42,0.34,10,10,'v',0);aB(0.78,0.26,3,3,0,22);return 30
end
O[15]=function(u,u,u,bs)if not bs then w.smoke(0.74,0.6,38,9)end
aB(0.74,0.64,14,9,0,36);aB(0.3,0.72,14,9,0,34)ak(0.16,0.14,0.7,0.4,20,2,6);aB(0.84,0.2,3,2,0,54);return 56
end
O[16]=function()aB(0.48,0.48,11,13,26,40,'cone')U({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aB(0.48,0.48,3,3,0,26)
aH(0.1,0.16,0.26,0.24,8,6,'u',1);I(0.84,0.82,12);I(0.14,0.82,13);return 68
end
O[17]=function()for u,r in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local j,g=_(r[1],r[2],5);w.path({j-13,g,j+13,g,j,g-8,j,g+8});aB(r[1],r[2],15,15,0,5)end;aH(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
O[18]=function(t)for u,r in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local j,g=_(r[1],r[2],0);local A=r[3]local m={j-A,g,j-A*0.6,g-A*0.5,j-A*0.3,g-A*0.45,j,g-A*0.8,j+A*0.3,g-A*0.55,j+A*0.7,g-A*0.4,j+A,g,j-A,g}w.path(m);for c=0,4 do local k=j-A*0.6+c*A*0.3;w.path({k,g-2-c%3*2,k+4,g-4-c%2*2,k+3,g-1})end
w.mark(m)end
return 18
end
O[19]=function(t)local l=t%3==0 and 24 or 15
cL(0.18,0.68,0.64,11)if l>20 then bo(0.16,0.22,0.7,0.64,l)else aP(0.16,0.22,0.7,0.64,l,8)end
if l>20 then af(0.16,0.22,0.7,0.64,12,l,{nl=5,wh=5})end
af(0.16,0.22,0.7,0.64,0,aa(l,12),{nl=3,w=5,wh=4});if l<=20 then af(0.16,0.22,0.7,0.64,12,l,{})end
I(0.86,0.5,12);I(0.5,0.9,10);return l+10
end
O[21]=function()for u,r in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do a8(r[1],r[2],r[1]+0.32,r[2]+0.24,8,6,'u',2);U({r[1],r[2]+0.24,0,r[1],r[2]+0.24,8});U({r[1]+0.32,r[2]+0.24,0,r[1]+0.32,r[2]+0.24,8});ak(r[1]+0.03,r[2]+0.05,r[1]+0.29,r[2]+0.2,4,1,0)end
return 22
end
O.hall=function(t)w.flag(0.46,0.5,70,12);aP(0.37,0.42,0.57,0.62,46,24,2)local j,g=_(0.47,0.62,38);w.path({j-3,g-3,j+3,g,j+3,g+5,j-3,g+2,j-3,g-3,j,g+1,j+1,g-2})af(0.37,0.42,0.57,0.62,10,46,{});aP(0.1,0.2,0.88,0.6,20,9)af(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});I(0.14,0.86,11);I(0.86,0.84,12);return 82
end
O.flat=function(t)ak(0.18,0.22,0.82,0.54,60,9,7);I(0.3,0.8,12);I(0.7,0.82,13);w.car(0.5,0.94,t%2==0);return 62 end
O.bc=function(t)ak(0.3,0.24,0.66,0.58,76,12,6,3);ak(0.16,0.18,0.86,0.76,9,1,8);U({0.48,0.4,76,0.48,0.4,92});w.car(0.5,0.94,t%2==0);return 92 end
O.sq=function()for c=0,3 do local k=0.8+c*1.57;I(0.5+0.36*math.cos(k),0.5+0.36*math.sin(k),12)end;w.disc(0.5,0.5,9);w.disc(0.5,0.5,19);return 24 end
O.bank=function()cv(0.22,0.2,0.78,0.72,22,10,5);w.car(0.5,0.92,true);return 40 end
O.club=function(t)local k,v={_(0.2,0.62,22)},{_(0.66,0.62,22)}w.path({k[1],k[2],v[1],v[2],v[1],v[2]-9,k[1],k[2]-9,k[1],k[2],k[1]+3,k[2]-3,k[1]+6,k[2]-4,v[1]-5,v[2]-7,v[1]-3,v[2]-3});w.mark({k[1],k[2],v[1],v[2],v[1],v[2]-9,k[1],k[2]-9})
ak(0.14,0.2,0.74,0.64,18,1,0);b9(0.42,0.64,9);I(0.88,0.7,13);return 34
end
O.church=function(t)I(0.86,0.86,14);I(0.9,0.5,13)if t%2==0 then w.cross(0.3,0.66,56,11);aB(0.3,0.66,8,8,34,46,'dome')else w.cross(0.3,0.66,66,10);aP(0.2,0.56,0.4,0.76,38,28,2)end
af(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});a8(0.34,0.2,0.7,0.72,17,14,'v',3);af(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
O.park=function(t)for u,r in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do I(r[1],r[2],r[3])end
local j,g=_(0.52,0.56,0);w.path({j-6,g-2,j-1,g-2,j+4,g,j+9,g});w.path({j-10,g+2,j-4,g+3})w.disc(0.52,0.56,15,true);w.disc(0.52,0.56,18)for u,r in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do I(r[1],r[2],r[3])end
return 26
end
local function cT(t,r,aG,cA)if aG>=3 and cA>=1958 and t%5==0 then ak(0.2,0.24,0.8,0.56,54,8,7);I(0.84,0.8,12);I(0.5,0.86,13);return 56
elseif aG>=3 and t%5<=1 or aG==2 and t%6==0 then
ak(0.14,0.2,0.84,0.5,32,4,8);I(0.3,0.76,13);I(0.62,0.8,14);w.car(0.5,0.95,true);return 36
elseif aG>=2 and t%5==2 then
for c=2,0,-1 do aH(0.12+c*0.25,0.22,0.23,0.4,16,10,'v',2)end
I(0.36,0.84,10);I(0.74,0.86,11);return 30
elseif t%5==3 then
I(0.84,0.72,15);aH(0.16,0.2,0.5,0.42,13,11,t%2==0 and'u'or'v',3);b5(0.14,0.72,0.56,0.9,7);return 30
elseif t%5==4 then
aH(0.52,0.5,0.34,0.32,9,9,'u',2);aH(0.14,0.16,0.34,0.34,10,9,'v',1);I(0.8,0.26,14);I(0.24,0.78,12);return 28
end
I(0.18,0.8,13);aH(0.28,0.24,0.5,0.4,12,11,'u',3);bN(0.1,0.12,0.92,0.92);return 28
end
local function dj(t,eb)
local V={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for c,r in ipairs(V)do if not(eb and(c+t)%2==0 or w.lod>0 and c%3==2)then I(r[1],r[2],15+(t*7+c*5)%7,(t+c*3)%5<3)end end
return 26
end
local function cW(t)local l=t%3
if l==0 then b5(0.1,0.1,0.9,0.9,9)elseif l==1 then local m={};for c=0,9 do local s=0.1+c*0.09;local k,v=0.1,0.9;if c%2==1 then k,v=v,k end;for u,E in ipairs({k,s,0,v,s,0})do m[#m+1]=E end end;U(m)else for c=0,2 do for e=0,2 do if(c+e)%2==0 then aB(0.22+c*0.28,0.22+e*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function cs(t)local function bW(C,aA,K,al,q,dH)local m,G={C,aA,0},{}for c=0,q do local e=c/q;local ag=c%2==0 and 15-(t+c)%3*3 or 5+(t+c)%4*2;for u,E in ipairs({C+(K-C)*e,aA+(al-aA)*e,ag})do m[#m+1]=E end end
for u,E in ipairs({K,al,0,C,aA,0})do m[#m+1]=E end
U(m)if dH then local k,v,r,z={_(C,aA,0)},{_(K,al,0)},{_(K,al,8)},{_(C,aA,8)};w.hatch(k[1],k[2],v[1],v[2],r[1],r[2],z[1],z[2],3)end
b7(m)end
for c=0,3 do local j,g=_(0.2+c*0.2,0.84+(c%2)*0.06,0);w.path({j-4,g,j-1,g-4,j+3,g-3,j+5,g,j-4,g})end
bW(0.2,0.66,0.72,0.66,4);bW(0.72,0.66,0.72,0.2,3,true)U({0.3,0.3,0,0.6,0.5,16});bW(0.2,0.2,0.2,0.62,3);bW(0.2,0.2,0.72,0.2,4)return 24
end
local function cy(t)for c=0,3 do local j,g=_(0.25+(c*37+t*13)%50/100,0.25+(c*23+t*29)%55/100,0);w.path({j-4,g-4,j-1,g,j-1,g-6,j,g,j+3,g-5})end;return 6 end
local function ef(t)for c=0,2 do local j,g=_(0.3+c*0.2,0.7-c*0.22+(t+c)%3*0.1,0);w.path({j-12,g,j-7,g-2,j-2,g,j+3,g-2,j+8,g})end;return 2 end
local function ei()U({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});U({0.3,0.3,55,0.3,0.3,34})
af(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for c=0,4 do U({0.2+c*0.12,0.66,16,0.2+c*0.12,0.66,30})end
U({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});U({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local j,g=_(0.46,0.86,0);w.path({j-9,g,j-3,g-5,j+3,g-5,j+9,g,j-9,g});return 60
end
local function d_(l)local da=l and a.Home and a.Home.shape and a.Home.shape(l)or{2}local o,E=#da,0
for u,q in ipairs(da)do E=H(E,q)end
local z=0.16+E*0.11
local cf=4+o*9
local C=0.5-z/2
if l and a.Market and not a.Market.hasYard(l)then ak(0.18,0.2,0.8,0.56,36,4,7);I(0.4,0.8,12)
return 40 end
I(0.88,0.78,14);aP(C,0.24,C+z,0.62,cf,10);af(C,0.24,C+z,0.62,0,cf,{nl=aa(8,E+1),fl=o,wh=5});b5(0.16,0.74,0.6,0.9,7)return cf+14
end
au.KIND=O
local function dO(d,m,i,h)local t=aL(d*43+i,841,1000)local aG=m.class or 1
if h.t=='obj'then local o=O[h.k];local l=20;if not h.open then aT()end;if o then l=o(t,a.year,aG,not h.open)end;return l end
if h.t=='own'then
local e=h.o
if e.w and e.k=='raze'then U({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});U({0.4,0.26,47,0.4,0.26,26});return H(52,cs(t))end
if e.w then return ei()end
if e.k=='m'then local c=tonumber(e.s)or e.s;if c=='homes'or c=='social'then ak(0.12,0.5,0.86,0.74,26,3,8);ak(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(O[c]or O[20])(t,a.year,aG)end
if e.k=='firm'then
for u,o in ipairs(a.Biz.firms)do if o.id==e.f then local c=not a.Biz.retail(o)and 13 or o.fmt==1 and 21 or 19;return O[c](t,a.year,aG,o.cond<=0 or o.conserved)end end
return cy(t)elseif e.k=='shop'then w.smoke(0.8,0.3,40,7);aB(0.8,0.3,3,2,0,40);a8(0.1,0.16,0.4,0.84,13,9,'v');af(0.1,0.16,0.4,0.84,0,13,{nl=2});a8(0.42,0.4,0.72,0.84,13,9,'v');af(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif e.k=='store'then a8(0.1,0.16,0.88,0.7,15,10,'u',4);U({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});af(0.1,0.16,0.88,0.7,0,15,{});w.car(0.5,0.88,true);return 30
elseif e.k=='block'then local q=#e.g;ak(0.14,0.2,0.84,0.6,q*10+4,q,7,3);if math.abs(e.g[1][1])>=2 and math.abs(e.g[1][1])<=4 then cL(0.2,0.78,0.6,9)end;w.car(0.5,0.92,true);return q*10+8
elseif e.k=='rent'then ak(0.14,0.2,0.84,0.6,38,4,8,3);I(0.4,0.86,12);return 42
elseif e.k=='home'then
return d_(a.Works.homeAt(d,i))end
local j,g=_(0.5,0.78,0);w.path({j,g,j,g-12,j-9,g-12,j-9,g-20,j+9,g-20,j+9,g-12,j,g-12});w.mark({j-9,g-20,j+9,g-20,j+9,g-12,j-9,g-12})bN(0.08,0.08,0.93,0.93)if e.b=='house'then return cT(t,4,aG,a.year)elseif e.b=='wood'then return dj(t)elseif e.b=='ruin'then return cs(t)elseif e.b=='field'then return cW(t)
elseif e.b=='bld'and O[e.bk]then aT();return O[e.bk](t,a.year,aG,true)or 20 end
return 20
end
if O[h.t]then return O[h.t](t,a.year,aG)end
if h.t=='wood'then return dj(t)elseif h.t=='field'then return cW(t)elseif h.t=='ruin'then return cs(t)elseif h.t=='house'then return cT(t,h.c or 5,aG,a.year)end
return cy(t)end
local function d1(d,m,z,i,Q)local t=aL(d*53+z*400+(i+9)*20+Q+9,843,1000)if z==3 and Q-i>=6 or z~=3 and(m.class or 1)<=2 and m.river and Q-i>=8 then return ef(t)end
if t%3==0 then cy(t)end
end
local dp={[3]=1,[6]=1,hall=1}local function dD(d,m,z,Y)
w.begin(0,b2,479,bJ,aF,aN,bY,bZ)local bd={}for aC=18,-8,-1 do
for i=H(-5,aC-11),aa(11,aC+5)do
local Q=aC-i
local j,g=bY+(i-Q)*aF,bZ+(i+Q+1)*aN
if j>-aF and j<480+aF and g>b2-aN and g<bJ+aN+30 then
w.at(i,Q)if i>=0 and i<aD and Q>=0 and Q<aD then
local q=(z-1)*aD*aD+Q*aD+i+1
bd[Q*aD+i+1]=dO(d,m,q,Y[q])or 10
U({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(w.lod>1 and(i+Q)%2==0)then d1(d,m,z,i,Q)end
end
end
end
w.at(0,0)if not m.ghost then
for c=0,3 do w.car(0.6+(d*7+c*31)%50/10,({3,1,5,2})[c+1],true)end
for u,k in ipairs({2.96,3.04})do U({k,6,0,k,11,0});U({k,0,0,k,-6,0});U({6,k,0,11,k,0});U({0,k,0,-6,k,0})end
end
return w.tidy(),bd
end
function au.draw(d,z,Y)local r=au.cache
if not r or r.plan~=Y or r.d~=z or r.cid~=d then
local m=B.Cities()[d]
local N,bd
for dY=0,3 do w.lod=dY;N,bd=dD(d,m,z,Y);if#N<=800 then break end end
w.lod=0
r={plan=Y,d=z,cid=d,out=N,tall=bd}au.cache=r
end
w.show(r.out)return r
end
function au.spot(q)local i,Q=(q-1)%aD,M((q-1)/aD);return bY+(i-Q)*aF,bZ+(i+Q+1)*aN end
function au.touch(j,g)local bd=au.cache and au.cache.tall or{}for aC=2*aD-2,0,-1 do
for i=H(0,aC-aD+1),aa(aD-1,aC)do
local q=(aC-i)*aD+i+1
local dG,cR=au.spot(q)local a6=math.abs(j-dG)if a6<=aF and g<=cR+aN*(1-a6/aF)and g>=cR-H((bd[q]or 0)*(a6<aF*0.62 and 1 or 0),aN*(1-a6/aF))then return q end
end
end
end
function au.pick(q)local j,g=au.spot(q)local l=au.cache and au.cache.tall[q]or 20
a.g:polyline({j-aF+3,g,j,g-aN+3,j+aF-3,g})for e=0,3 do a.g:polyline({j-aF+1+e,g,j,g+aN-1-e,j+aF-1-e,g})end
local bT=H(b2+24,g-l-4)local f,cb={},false
for c=0,16 do
local E=c<=7 and c or M((7.5*7.5-(c-9)*(c-9))^0.5+0.5)if c>7 then E=H(0,E)end
local k,v=j-E,j+E
if cb then k,v=v,k end;cb=not cb
f[#f+1]=k;f[#f+1]=bT-c;f[#f+1]=v;f[#f+1]=bT-c
end
a.cut(j-9,bT-18,19,13);a.g:polyline(f);a.cut(j-2,bT-12,5,5)end
function au.label(q,t,X)
local j,g=au.spot(q)local E=15+M(utf8.len(t)*9.6)local bR,bp=S(j-M(E/2),2,478-E),g+aN-15
if bp+20>bJ then bp=bJ-20 end
a.cut(bR,bp,E,19);a.box(bR,bp,E,19)if X then a.ink(bR,bp,4,19)end
a.text(bR+(X and 5 or 2),bp,t,E-(X and 6 or 4),16,true)end
function au.named(h,a7)return dp[h.t=='obj'and h.k or h.t]and a7 end
D.reg('townart',{reset=function()au.cache=nil end})
end
