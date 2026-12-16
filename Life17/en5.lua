local G=L17
do
local b=G.V
local Z,aE,S,C,_,O=G.math.fl,G.math.abs,G.math.min,G.math.max,G.math.round,G.math.clamp
local d=b.L
local n,ah,aq,x,ad=b.World,b.Civic,b.Know,b.Hero,b.Items
local i={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local w={list={},pending=nil,next=25,news=nil}b.Story,b.Events=i,w
local Y
local function v(y)return y and d(y[1],y[2])or''end
local function bZ(m)return(m.d and(m.d.care+m.d.clean+m.d.safe)or 10)+(m.class or 1)*6+(m.now or 0)*2 end
local function bq(ag,dg)local aL,bE
for D,M in ipairs(ag)do
local c=dg(n.Cities()[M],M)if c and(not bE or c>bE)then aL,bE=M,c end
end
return aL
end
local function cm(ag)return bq(ag,function(m)return m.class==1 and 100-bZ(m)-(m.now or 0)*10 or nil end)end
local function bR(ag)return bq(ag,function(m)return bZ(m)end)end
local function db(ag)return bq(ag,function(m)return m.class>=2 and 100-bZ(m)or nil end)end
local function c5(ag)return bq(ag,function(m)return(m.now or 0)*10-(m.d and m.d.clean or 5)end)end
local function ay(e,da,ch)local s=n.Cities()[e]local dp,dr=n.xy(s.cells[1])local F={}for M,m in ipairs(n.Cities())do
if M~=e and not m.ghost and(not m.roadNet or m.roadNet==s.roadNet)and(not ch or ch(m))then
local dq,ds=n.xy(m.cells[1])F[#F+1]={M,aE(dp-dq)+aE(dr-ds)}
end
end
table.sort(F,function(l,J)if l[2]==J[2]then return l[1]<J[1]end;return l[2]<J[2]end)local k=F[S(da or 1,#F)]return k and k[1]or e
end
local function aJ(e,z)z.cid=e;i.mods[#i.mods+1]=z;return z end
local function R(bS,bF,dd,e,bW)local s=aq.addContact(d(bS,bF),dd,e,0);s.trust=bW;return s end
local function ci(di,bS,bF)b.log(di,d(bS,bF))end
local aC={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=cm,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
x.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=db,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
aJ(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);ah.economy()end
ad.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}x.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bR,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;ad.bag[15]=1;a.stats[6]=S(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bR,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=S(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c5,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,e)a.cash=40;a.traits.deaf=true;x.gainCraft(a,7,26)
R('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),e,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=S(10,a.stats[1]+1);a.tent=true;a.rations=3
R('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),e,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,e)a.cash,a.noKin=20,true
ad.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=S(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=S(10,a.stats[1]+1),S(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
x.gainCraft(a,6,16);x.gainCraft(a,4,8)R('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),e,42)end},{id='outcast',story='will',native=true,pick=bR,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,C(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=S(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=S(10,a.stats[6]+2);a.mood=60;x.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=C(3,a.edu or 1);x.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cm,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
x.gainCraft(a,8,24)ad.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aC
function i.originTitle(t)return v(aC[t or i.origin].t)end
local bf={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}i.TRAITS=bf
function i.traitLines(a)local F={}for D,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bf[f]then F[#F+1]={v(bf[f][1]),v(bf[f][2])}end
end
return F
end
function i.trustGain(a,g)if a.traits and((a.traits.deaf and not ad.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return C(1,Z(g*0.6))end
return g
end
local function aa(e)return n.S(b.hero)==e end
local function ac(a,g)
if a.cash<g then b.err=d(false,'Not enough money: ')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function bO(e)return ad.ownedHome[e]end
local function aB(a,c,dn)return(a.weeksExp or 0)-(c.wk or 0)>=dn end
local function E(a,g)a.stress=O((a.stress or 0)-g,0,100);a.mood=O((a.mood or 60)+g,0,100)end
local function L(e,g)if b.Politics then b.Politics.addFame(e,g)end end
local function bl()local bU=0
for D,aw in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aw.kind=='family'then bU=bU+aw.principal+aw.accruedInt end end
return bU
end
local au={{{false,'Go on'}}}local a1={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(c,e)c.cid=ay(e,2)end,done=function(a,c)return aa(c.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,c)R('Савва','Savva',d(false,'baker'),c.cid,62);a.hasRec=true;E(a,10);c.n=1 end},{{false,'Ask to be taught a trade'},function(a,c)R('Савва','Savva',d(false,'baker'),c.cid,45);x.gainCraft(a,9,10);x.gainCraft(a,8,6);c.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);E(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=au,aim={false,'Save $25: farm work or odd jobs'},start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,c)if not ac(a,20)then return false end
aJ(c.home,{clean=3,care=1,left=1,total=0});ah.refresh();L(c.home,20);a.energy=C(5,a.energy-20);c.n=1;E(a,10)ci(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,c)return aa(c.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=au,aim={false,'Rent a place and work four weeks'},done=function(a,c)return ad.lease~=nil and aB(a,c,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,c)R('Земляк Тихон','Tikhon from home',d(false,'followed you'),c.cid,58);E(a,12)end},{{false,'Send $15 home'},function(a,c)if not ac(a,15)then return false end;L(c.home,15);E(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,c)a.energy=C(5,a.energy-25);L(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,c)local K=bO(c.home);return aB(a,c,3)or(K and K.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{clean=4,econ=6,left=1,total=0});ah.refresh();L(c.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{care=4,econ=6,left=1,total=0});ah.refresh();L(c.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,c)if not ac(a,5)then return false end;aJ(c.home,{safe=4,econ=6,left=1,total=0});ah.refresh();L(c.home,12);a.stress=O(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,c)return b.elapsed-c.day>=150 and aa(c.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,c)L(c.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)E(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(c,e)c.cid=ay(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return aa(c.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)x.gainCraft(a,7,14);x.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not ac(a,10)then return false end
local M=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ad.bag[M]=1
ci(d(false,'Workshop'),'Вам сделали: '..ad.def(M)[2]..'.','They made you: '..ad.def(M)[3]..'.')
end},{{false,'People'},function(a,c)R('Вера из артели','Vera of the workshop',d(false,'elder'),c.cid,64);a.hasRec=true;E(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,c)return aB(a,c,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local s=n.S(b.hero)or a.startCid;R('Ученик Мишка','Misha the pupil',d(false,'your pupil'),s,60);L(s,12);E(a,20)end},{{false,'Give him the address'},function(a)E(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=au,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(c,e)c.cid=e end,done=function()return bl()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,c)for D,aw in ipairs(b.EduLaw.loans)do if aw.kind=='family'then aw.principal,aw.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)E(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return bl()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,c)E(a,30);R('Лазарь','Lazar',d(false,'former creditor'),c.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,c)c.n=1;a.stress=O(a.stress+8,0,100)end}},start=function(c,e)c.cid=ay(e,2)end,aim={false,'Travel to {c}'},done=function(a,c)return aa(c.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,c)R('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,58);E(a,12);c.n=2 end},{{false,'Say he died a hero'},function(a,c)R('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,48);a.stress=O(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,c)if not ac(a,15)then return false end;R('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,52);E(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,c)return aB(a,c,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;E(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not ac(a,8)then return false end;a.traits.shell=nil;E(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=au,start=function(c,e)c.cid=ay(e,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,c)return ad.lease~=nil and aB(a,c,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=O(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,c)return aa(c.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;E(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,c)R('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),c.cid,72);L(c.cid,25);a.cash=a.cash+20;E(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=au,start=function(c,e)c.cid=e end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,c)return aB(a,c,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,c)c.n=1;E(a,6)end},{{false,'Write a letter'},function(a,c)c.n=2 end},{{false,'Stay away'},function(a,c)c.n=3;a.stress=O(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;E(a,10)end},{{false,'Give the money to the hospital'},function(a,c)aJ(c.cid,{care=3,left=1,total=0});ah.refresh();L(c.cid,35);a.hasRec=true;E(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(c,e)c.cid=ay(e,2,function(m)return m.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,c)return aa(c.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,c)a.cash=a.cash+28;a.energy=C(5,a.energy-20);L(c.cid,8);c.n=1 end},
{{false,'Teach children to draw'},function(a,c)x.gainCraft(a,13,15);a.hasRec=true;c.n=2;E(a,8)end},{{false,'Buy the picture back · $30'},function(a,c)if not ac(a,30)then return false end;c.n=3;E(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;L(n.S(b.hero)or a.startCid,20);E(a,10)end},
{{false,'Hang it in the local hospital'},function(a)L(n.S(b.hero)or a.startCid,35);E(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)E(a,6)end}},start=function(c,e)c.cid=e end,
aim={false,'Work 12 weeks'},done=function(a,c)return aB(a,c,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,c)c.n=1;L(c.cid,25);a.traits.record=nil;x.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=C(0,a.mood-25)end},{{false,'Keep silent'},function(a,c)c.n=3;a.stress=O(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;R('Пристав Ганс','Officer Hans',d(false,'plays chess'),c.cid,60);E(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;E(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=au,start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return bl()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,c)a.cash=a.cash+60;c.n=1;L(c.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,c)c.n=2;a.energy=C(5,a.energy-15);L(c.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,c)c.n=3;E(a,6)end}},aim={false,'Pay the debt off'},done=function()return bl()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,c)R('Сашка с межи','Sasha from next door',d(false,'your pupil'),c.home,60);x.gainCraft(a,8,10);E(a,22)end},{{false,'Start a cooperative'},function(a,c)aJ(c.home,{econ=8,care=1,left=1,total=0});ah.refresh();L(c.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)E(a,8)end},{{false,'Put the notebook back'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,c)return aB(a,c,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)E(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,c)L(c.cid,12);E(a,25)end},{{false,'Only mine'},function(a)E(a,14);x.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)E(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(c,e)c.cid=e end,aim={false,'Work 4 weeks'},done=function(a,c)return aB(a,c,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=O(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,c)local s=R('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),c.cid,70);s.role=d(false,'works honestly');a.energy=C(5,a.energy-15);c.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,c)a.traits.record=nil;E(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=au,start=function(c,e)c.home=e;c.cid=e end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,c)local K=bO(c.home);return not K or K.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,c)c.n=1;E(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,c)local K=bO(c.home);return not K or K.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,c)E(a,25);if c.n==1 then R('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,75);a.cash=a.cash+60 else R('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=au,start=function(c,e)c.cid=e end,aim={false,'Rent a place and find a job'},done=function(a)return ad.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,c)if not ac(a,10)then return false end;R('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,66);E(a,12)end},
{{false,'Show her the way'},function(a,c)R('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,35)end},{{false,'Walk past'},function(a)a.mood=C(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;E(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=au,start=function(c,e)c.cid=ay(e,2);c.cid2=ay(c.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,c)return aa(c.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,c)if not ac(a,10)then return false end;c.cid=c.cid2 end},
{{false,'Sort his files for a day'},function(a,c)a.energy=C(5,a.energy-35);x.gainCraft(a,11,4);c.cid=c.cid2 end},{{false,'Tell him about the postcard'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=O(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,c)return aa(c.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,c)R('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,90);E(a,35)
a.noKin=nil;a.home=c.cid;ad.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,c)R('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,85);E(a,25);a.cash=a.cash+25 end}}}},
}local function aT(y)local c=i.s or{}local m=n.Cities()[c.cid or 0]return(v(y):gsub('{c}',m and n.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and a1[i.s.id]end
function i.chapter()local A=i.def();return A and A[i.s.ch]end
function i.whyTown(e,as)local F=''for D,z in ipairs(i.mods)do
if z.cid==e and(z[as]or 0)~=0 then
F=F..(z[as]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for D,o in ipairs(w.here(e))do
if(Y[o.k][as]or 0)~=0 then F=F..' '..v(Y[o.k].t)..'.'end
end
return F
end
function i.start(M,e)if not a1[M]then i.s=nil;return end
i.s={id=M,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if a1[M][1].start then a1[M][1].start(i.s,e)end
i.pending=true
end
function i.check()local c,a=i.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local s=i.chapter()
if not s or not s.done or not s.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;i.pending=true
b.dirty=true
return true
end
function i.choose(f)local c,a,s=i.s,b.person,i.chapter()if not c or not c.pend or not s then i.pending=false;return end
local I=s.o[f]
return G.tx(function()if I[2]and I[2](a,c)==false then return false end
c.pend=false;i.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(v(i.def().t),v(I[1])..'.')if not s.done then
c.ended=true
b.log(v(i.def().t),d(false,'The story is over.'))
end
return true
end)end
function i.aimText()local c,s=i.s,i.chapter()if not c or not s then return nil end
if c.ended then return d(false,'The story is over.')end
if c.pend then return d(false,'Waits for your decision')end
return aT(s.aim)
end
local function cW()local g=0;for D,s in ipairs(aq.contacts)do if(s.trust or 0)>=55 then g=g+1 end end;return g end
local be={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local J=0;for D,k in ipairs(ad.allProps())do J=C(J,k[2].cond)end;return J,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return C(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local J=0;for D,y in pairs(a.crafts or{})do J=C(J,y)end;return J,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return cW(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#aq.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local J=0;for D,V in ipairs(b.Biz and b.Biz.firms or{})do if not V.illegal then J=C(J,V.level or 1)end end;return J,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=be
function i.goalTitle()local ar=be[i.goal];return ar and v(ar[1])or nil end
function i.goalProgress(t)local ar=be[t or i.goal];if not ar then return 0,1 end;return ar[3](b.person)end
local function cB(a,ai)if i.goal==0 or i.goalDone then return end
local l,J=i.goalProgress()if l>=J then
i.goalDone=true
E(a,25)local ce=d(false,'Life goal reached: ')..i.goalTitle()..'!'b.log(d(false,'Goal'),ce)if ai then ai.stopReason=ce end
end
end
function i.epitaphLine()
local F={}if i.goal>0 then F[#F+1]=d(false,'Goal "')..i.goalTitle()..(i.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if i.s and i.s.ended then F[#F+1]=d(false,'story "')..v(i.def().t)..d(false,'" lived to the end')end
return#F>0 and(table.concat(F,', ')..'.')or nil
end
local function b9(e)local N=b.Jobs and b.Jobs.current;return N and N.cid==e and N or nil end
local function aY(e,g)for D,s in ipairs(aq.contacts)do if s.cid==e then s.trust=O((s.trust or 20)+g,0,100)end end end
local b0={{false,'I see'}}Y={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not ac(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,o)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;x.gainCraft(a,12,6);aY(o.cid,8);L(o.cid,10);if b.rollHero(100)<=30 then a.illness=C(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not ac(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,o)local N=b9(o.cid);aY(o.cid,10)if N then N.shiftsDone=0;if b.rollHero(100)<=60 and(N.raises or 0)<3 then N.basePay=(N.basePay or N.weeklyPay)+3;N.raises=(N.raises or 0)+1;N.weeklyPay=b.Jobs.effectivePay(a,N.basePay,N.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,o)a.cash=a.cash+8;a.energy=C(0,a.energy-15);aY(o.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=O((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;x.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,o)if not ac(a,4)then return false end;E(a,18);aY(o.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;x.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,o)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;aY(o.cid,8);L(o.cid,12);o.left=C(1,o.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={b0}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={b0}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if x.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if x.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,o)if not ac(a,5)then return false end;aY(o.cid,6);L(o.cid,6)end}}},
}w.KINDS=Y
local function aK(o,e)if o.cid==e then return true end
local m=n.Cities()[e or 0]return o.co~=nil and m~=nil and m.country==o.co
end
local function ck(e,as,af)local u=af or 0
for D,o in ipairs(w.list)do
local f=Y[o.k]
if f and f[as]and aK(o,e)then u=u+f[as]end
end
return u
end
function w.illnessRisk(e)return e and ck(e,'ill')or 0 end
function w.foodExtra()local e=n.S(b.hero);return e and S(2,ck(e,'food'))or 0 end
function w.priceMult(m,c2)
local z=1
for D,o in ipairs(w.list)do
if aK(o,m.id or 0)then
local f=Y[o.k]if f.price then z=z*f.price end
if f.food and c2==1 then z=z*1.5 end
end
end
return z
end
function w.bizMult(V)local z=1
for D,o in ipairs(w.list)do if Y[o.k].biz and aK(o,V.cid)then z=z*Y[o.k].biz end end
return z
end
function w.here(e)local F={}for D,o in ipairs(w.list)do if aK(o,e)then F[#F+1]=o end end
return F
end
function w.title(o)return v(Y[o.k].t)end
function w.effect(o)return v(Y[o.k].e)end
local function cC(m,A)
local e,aS=m.id or 0,0
local l={care=0,clean=0,safe=0}for D,z in ipairs(i.mods)do
if z.cid==e then
local f=(z.total or 0)==0 and 1 or C(0,z.left)/z.total
for u in pairs(l)do l[u]=l[u]+(z[u]or 0)*f end
aS=aS+(z.econ or 0)*f
end
end
for D,o in ipairs(w.list)do
if aK(o,e)then
local f=Y[o.k]for u in pairs(l)do l[u]=l[u]+(f[u]or 0)end
aS=aS+(f.econ or 0)end
end
for u,y in pairs(l)do if y~=0 then A[u]=O(_((A[u]or 5)+y),1,10)end end
m.econMod=aS~=0 and _(aS)or nil
end
function w.spawn(ab,e)
local f=Y[ab]local m=n.Cities()[e]local o={k=ab,cid=not f.land and e or nil,co=f.land and m.country or nil,left=f.weeks}w.list[#w.list+1]=o
if ab=='war'and b.Past then b.Past.warStart(o)end
local c8=not(b.jailed and b.jailed())and(n.S(b.hero)==e or(f.land and n.C(b.hero)==m.country))
local bb=f.land and n.title(n.Countries()[m.country])or n.title(m)b.log(d(false,'Event'),v(f.t)..' · '..bb..'.')w.news=v(f.t)..': '..bb
if c8 then w.pending=o;o.seen=e end
ah.refresh()return o
end
local function de()
local e=n.S(b.hero)local bj=n.Cities()if not e or bj[e].ghost or b.rollHero(100)<=30 then
for D=1,12 do local u=b.rollHero(#bj);if not bj[u].ghost then e=u;break end end
end
if not e then return end
local m=bj[e]local aj={'epidemic','building','fair','fair','harvest'}
if b9(e)and m.class>=2 then aj[#aj+1]='strike'end
local cn=false
for A=1,6 do local cf=n.near(m.cells[1],A);if cf and n.W(cf)~=nil then cn=true end end
if cn then aj[#aj+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(m.country,12)then aj={'war'}end
if#aj>1 and b.rollHero(4)==1 then aj[#aj+1]='crisis';aj[#aj+1]='boom'end
for D=1,4 do
local ab=aj[b.rollHero(#aj)]local b4=ab==w.last
for D,o in ipairs(w.list)do if aK(o,e)and(o.k==ab or(Y[ab].land and Y[o.k].land))then b4=true end end
if not b4 then w.last=ab;w.spawn(ab,e);return end
end
end
local function b_(a,ai)local bi=false
for t=#w.list,1,-1 do
local o=w.list[t]o.left=o.left-1
if o.left<=0 then
table.remove(w.list,t);bi=true
if o.k=='war'and b.Past then b.Past.warEnd(o)end
if aK(o,n.S(b.hero))then b.log(d(false,'Event'),v(Y[o.k].t)..d(false,': it is over.'))end
end
end
for t=#i.mods,1,-1 do
local z=i.mods[t]if(z.total or 0)>0 then
z.left=z.left-1
if z.left%8==0 then bi=true end
if z.left<=0 then table.remove(i.mods,t);bi=true end
end
end
if bi then ah.refresh()end
if a.alive and(b.elapsed or 0)>=w.next and not w.pending and not b.noEvents then
w.next=(b.elapsed or 0)+18+b.rollHero(24)de()if w.pending and ai then ai.stopReason=v(Y[w.pending.k].t)..'.'end
end
cB(a,ai)end
function i.pickTown(ag)local I=aC[b.originPick or 1]if not I then return nil end
if I.native and not I.pick then return ag[b.rollHero(#ag)],true end
if I.foreign then
local b8=b.person and b.person.home
for D=1,20 do
local s=ag[b.rollHero(#ag)]
if not b8 or n.Cities()[s].country~=(n.Cities()[b8]or{}).country then return s,false end
end
end
return I.pick and I.pick(ag)or nil,I.native
end
function i.begin(a,e)local I=aC[b.originPick or 1]or aC[1]i.origin=b.originPick or 1
if I.foreign and a.home==e then
for M,m in ipairs(n.Cities())do if not m.ghost and m.country~=n.Cities()[e].country then a.home=M;break end end
end
if b.Past then b.Past.compose(a,e,I.id)end
if I.go then I.go(a,e)end
if b.Past and b.Past.noDad(I.id)then a.noDad=true end
ad.syncHousing()if#i.mods>0 then ah.refresh()end
local ak=x.age(a)local dh=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[I.id]and a.startCid==a.home
if dh then b.Jobs.begin(a,e,(ak<20 and 45 or ak<25 and 70 or ak<62 and 90 or 45)-(I.id~='plain'and 25 or 0))end
if not b.noStory then i.start(I.story,e)end
end
local function cL()b.header(d(false,'Fate'))b.text(16,66,d(false,'How does this life begin? Tap a line.'),448,18)local l,J=b.pager(662,#aC,7)for f=l,J do
local I=aC[f]local h=96+(f-l)*80
local aV=(b.originPick or 1)==f
b.card(8,h,464,74,function()b.originPick=f end)if aV then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(aV and'● 'or'')..v(I.t),440,21)b.text(20,h+42,v(I.d),440,17)end
b.btn(8,722,148,66,d(false,'Back'),b.back)
b.btn(164,722,308,66,d(false,'Start this life'),function()G.mods.ui_shell.startLife()end)end
local function cP()local c,s=i.s,i.chapter()if not c or not c.pend or not s then i.pending=false;b.screen=n.S(b.hero)and'place'or'map';return end
b.header(v(i.def().t),d(false,'chapter ')..c.ch..d(false,' of ')..#i.def())local h=92
if c.ch==1 and b.Past then
local D,al=b.Past.ruinText(c.home or c.cid)if al then h=b.wrap(al,h,444,28)+14 end
end
h=b.wrap(aT(s.x),h,444,30)+24
for f,I in ipairs(s.o)do
b.btn(8,h,464,68,v(I[1]),function()if i.choose(f)then b.screen=n.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#s.o==1)and s.done then
b.btn(8,h+10,464,54,d(false,'Put the story aside'),function()c.off=true;i.pending=false;b.screen=n.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d(false,'Live without a story'),function()c.off=true;i.pending=false;c.pend=false;b.screen=n.S(b.hero)and'place'or'map'end)end
end
local function cJ()local a=b.person
local c,s=i.s,i.chapter()
b.header(d(false,'Story and goal'),i.originTitle())local h=76
if c and s then
b.bold(16,h,v(i.def().t),448,22)h=b.wrap(aT(s.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d(false,'Now: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d(false,'Return to the story'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bB=c.cid and not aa(c.cid)and s.aim and v(s.aim):find('{c}',1,true)
if bB then
b.btn(8,h,228,56,d(false,'Show on the map'),function()b.sel=n.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bB and 244 or 8,h,bB and 228 or 464,56,d(false,'Put it aside'),function()c.off=true end)
h=h+64
end
end
for D,cl in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,cl[1],448,19)h=b.wrap(cl[2],h+30,444,22)+6
end
end
if i.goal>0 then
local l,J=i.goalProgress()b.bold(16,h+8,d(false,'Life goal: ')..i.goalTitle()..(i.goalDone and d(false,' · reached')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*O(l/J,0,1)),14)b.text(354,h+38,b.num(Z(l))..' / '..b.num(J),110,18)h=h+68
end
b.btn(8,S(620,h+6),464,56,i.goal>0 and d(false,'Change the goal')or d(false,'Choose a life goal'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cK()b.header(d(false,'Life goal'),d(false,'It is remembered at the end'))for t,ar in ipairs(be)do
local h=70+(t-1)*61
local l,J=i.goalProgress(t)b.card(8,h,464,57,function()i.goal,i.goalDone=t,false;b.dirty=true;b.screen='fate'end)
if i.goal==t then b.box(11,h+3,458,51)end
b.bold(20,h+7,v(ar[1]),320,20)b.text(20,h+32,v(ar[2]),320,17)b.text(346,h+18,b.num(Z(l))..' / '..b.num(J),118,18,true)end
b.bottom(b.go('fate'))end
local function cS()local o=w.pending
if not o then b.screen=n.S(b.hero)and'place'or'map';return end
local f=Y[o.k]local e=o.cid or o.seen or n.S(b.hero)or 1
local m=n.Cities()[e]b.header(v(f.t),o.co and n.title(n.Countries()[o.co])or n.title(m))local h=b.wrap((v(f.x):gsub('{c}',n.title(m))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(v(f.e),h+12,444,26)+20
for t,I in ipairs(f.o)do
b.btn(8,h,464,68,v(I[1]),function()local cH=G.tx(function()if I[2]and I[2](b.person,{cid=e,left=o.left})==false then return false end
w.pending=nil
if b.Habit then b.Habit.world(o.k,t)end
return true
end)if cH then
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')end
end)h=h+78
end
end
local function aH()i.s,i.pending,i.goal,i.goalDone,i.mods,i.origin=nil,false,0,false,{},1
w.list,w.pending,w.next,w.news,w.last={},nil,25,nil,nil
end
G.reg('story',{pickTown=i.pickTown,begin=i.begin,city_mod=cC,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=O((a.stress or 0)+2,0,100)end
i.check()end,week_end=b_,reset=aH,extra=function()return{o=i.origin,s=i.s,g=i.goal,gd=i.goalDone,m=i.mods,e=w.list,n=w.next,w=w.news,l=w.last,p=w.pending and w.pending.k,ps=w.pending and w.pending.seen}
end,setExtra=function(u)aH()i.origin,i.s,i.goal,i.goalDone=u.o or 1,u.s,u.g or 0,u.gd or false
i.mods,w.list,w.next,w.news,w.last=u.m or{},u.e or{},u.n or(b.elapsed or 0)+25,u.w,u.l
if not aC[i.origin]then i.origin=1 end
if i.s and not a1[i.s.id]then i.s=nil end
for t=#w.list,1,-1 do if not Y[w.list[t].k]then table.remove(w.list,t)end end
for D,o in ipairs(w.list)do if o.k==u.p then w.pending=o;o.seen=u.ps end end
i.pending=(i.s and i.s.pend and not i.s.off)or false
end,deal_cards=function(an)local c=i.s
if c and not c.ended and not c.off then
an[#an+1]={v(i.def().t)..': '..i.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if i.goal>0 then
local l,J=i.goalProgress()an[#an+1]={d(false,'Goal: ')..i.goalTitle()..' · '..(i.goalDone and d(false,'reached')or(b.num(Z(l))..' / '..b.num(J))),b.go('fate')}
else
an[#an+1]={d(false,'No life goal chosen'),b.go('goals')}end
for D,o in ipairs(w.here(n.S(b.hero)or 0))do
an[#an+1]={v(Y[o.k].t)..d(false,': ')..o.left..d(false,' wk left'),function()b.err=v(Y[o.k].e)end}
end
end,screens={origin=cL,story=cP,fate=cJ,goals=cK,world_event=cS},})
end
do
local b=G.V
local Z,S,C,_,O=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local d,ba=b.L,b.roll
local n,ah,aq,x=b.World,b.Civic,b.Know,b.Hero
local p={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cq=6
local function U(g)p.rng=(p.rng*16807+11)%100003
return 1+Z(p.rng/7)%g
end
local function v(y)return y and d(y[1],y[2])or''end
local function cc(cF)local D,z,h=b.future(cF or 0);return h*12+z end
local cr={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function a5(g)return v(cr[(g-1)%12+1])..' '..Z((g-1)/12)end
local b1={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function cg()return v(b1[ba((n.C(b.hero)or 1)*13,5,#b1)])end
local cx={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
{{false,'Trade treaty signed'},{false,'{l} and {k} cut duties on grain and nails. The ministers shook hands and swapped briefcases by mistake.'}},
{{false,'Bridge at {a} opened'},{false,'It took {n} years to build. The ribbon was cut twice: the first scissors were blunt.'}},{{false,'Floods in the south'},{false,'{k}: the water is gone, but {n} villages have lost their mills. Clothes and dishes are being collected.'}},
{{false,'Expedition returns'},{false,'Scholars from {a} sought an ancient temple and found {n} wells and a hermit.'}},{{false,'Flight over the mountains'},{false,'A pilot took off at {a} and landed at {b}. She says that from above it all fits in a palm.'},1910,1960},
{{false,'Radio reaches the outskirts'},{false,'{l}: the weather is now known at once and not a week later. The old trust neither.'},1922,1950},
{{false,'A television in every club'},{false,'{l}: for the first show in {a} people brought chairs, pillows and grandmothers.'},1950,1970},{{false,'A satellite overhead'},{false,'A bright dot was seen over {a} and {b}. The astronomer asks people to stop calling at night.'},1957,1985},
{{false,'Machines count faster than people'},{false,'An office in {a} installed a computer. The accountant beat it, but only until lunch.'},1965,1999},
{{false,'The world in one network'},{false,'{l} connects schools to the internet. The first message from pupils asked to cancel lessons.'},1995,2100},
{{false,'A harvest without records'},{false,'{k} brings in the grain. They call it "all right", which is high praise from a farmer.'}},{{false,'Old ship found'},{false,'A boat {n} centuries old was raised near the shore. A lock without a key lay in it.'}},
{{false,'Refugees pass through {a}'},{false,'{k}: trouble in the north. Locals opened the school as a shelter and take turns cooking soup.'}},{{false,'A medicine is proven'},{false,'Doctors in {a} cure coughs twice as fast. Chemists ask people not to buy it all at once.'}},
{{false,'Warehouse fire'},{false,'{b}: {n} wool barns burned down. Everyone got out, the watchman carried the cat and the cash box.'}},{{false,'Eclipse'},{false,'{l}: dark for {n} minutes. The roosters of {a} crowed twice and took offence.'}},
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local cv={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local a0={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local by={cx,{},cv,a0}local aZ={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function bH(e)local aL
for D,s in ipairs(aq.contacts)do if(not e or s.cid==e)and(not aL or(s.trust or 0)>(aL.trust or 0))then aL=s end end
return aL
end
local bw={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function bA(a,B,e)local F={}local function aQ(c)F[#F+1]=c end
if not B then return''end
if B.cash then
local A=C(-(a.cash or 0),B.cash);a.cash=a.cash+A
if A~=0 then aQ((A>0 and'+$'or'-$')..math.abs(A))end
end
for D,g in ipairs(bw)do
local f=g[1]if B[f]then
local T=a[f]or 0
local aA=f=='health'and x.healthCap(a)or 100
a[f]=B[f]>0 and C(T,S(aA,T+B[f]))or S(T,C((f=='health'or f=='satiety')and 15 or 0,T+B[f]))
local A=_(a[f]-T)if A~=0 then aQ(d(g[2],g[3])..(A>0 and' +'or' ')..A)end
end
end
if B.rations then a.rations=(a.rations or 0)+B.rations;aQ(d(false,'ration +')..B.rations)end
if B.meds then a.meds=(a.meds or 0)+B.meds;aQ(d(false,'medicine +')..B.meds)end
if B.craft then x.gainCraft(a,B.craft[1],B.craft[2]);aQ(x.craftName(B.craft[1])..' +'..B.craft[2])end
if B.trust then
local s=bH(e)if s then s.trust=O((s.trust or 0)+B.trust,0,100);aQ(s.name..d(false,': trust ')..(B.trust>0 and'+'or'')..B.trust)end
end
return#F>0 and' ('..table.concat(F,', ')..')'or''end
local function bk()local m=n.city(b.hero)return cc(m and(m.class>=3 and 0 or m.class==2 and-1 or-4)or-4)end
local function bI(g)for D,P in ipairs(p.issues)do if P.n==g then return P end end end
local function bK(bT,g,c9)local av=n.Cities()for t=0,30 do
local u=ba(bT+t*7,g,#av)if not av[u].ghost and u~=c9 then return u end
end
return n.S(b.hero)or 1
end
local function bP(aW,g,cD,F)local aj,W=by[aW],{}local h=Z((g-1)/12)for t,l in ipairs(aj)do if h>=(l[3]or 0)and h<=(l[4]or 9999)then W[#W+1]=t end end
for N=1,cD do
local t=W[(ba(aW*91,17,#W)+g*3+N*1)%#W+1]local l=bK(g*11+aW*5+N,3)F[#F+1]={aW,'T',t,l,bK(g*13+aW*7+N,9,l),1+ba(g*5+N,aW,8)}end
end
local function b5(g)local e=n.S(b.hero)or 1
local l={}local ap=b.Events
local aN=0
if ap then
for D,o in ipairs(ap.list)do
if aN<2 then l[#l+1]={1,'E',o.k,o.cid or 0,o.co or 0,o.left};aN=aN+1 end
end
local am=p.plan
if am and am.day>(b.elapsed or 0)and aN<2 then l[#l+1]={1,'F',am.k,am.cid};aN=aN+1 end
end
bP(1,g,3-aN,l)local aD=b.Politics
local ax=3
if aD then
if aD.mayorCid>0 then l[#l+1]={3,'H',1,aD.mayorCid,_(aD.approval[aD.mayorCid]or 55)};ax=ax-1
elseif aD.getFame(e)>=40 then l[#l+1]={3,'H',2,e,aD.getFame(e)};ax=ax-1
else l[#l+1]={3,'M',e,_(aD.approval[e]or(n.Cities()[e].support)or 56)};ax=ax-1 end
end
bP(3,g,ax,l)bP(4,g,2,l)return l
end
local function cz(l,e,b6)local cj=d(false,'newspaper')local cb=b.Jobs and b.Jobs.findRegionalLeads(e,nil)or{}for t=1,S(5,#cb)do
local aF=cb[t]l[#l+1]={2,'J',aF.cid,aF.sample.title,aF.sample.weeklyPay,aF.count,aF.distKm}
aq.record(aF.cid,'jobs',aF.sample.title..' $'..aF.sample.weeklyPay..d(false,'/wk'),cj,true,b6)end
local c0,c1=n.xy(b.hero)local bC,bD
for M,m in ipairs(n.Cities())do
if not m.ghost and ah.econState(m).id=='decline'then
local u,h=n.xy(m.cells[1]);local A=math.abs(u-c0)+math.abs(h-c1)
if not bD or A<bD then bC,bD=M,A end
end
end
if bC then l[#l+1]={2,'D',bC}end
local bX=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bX[1]then aq.record(bX[1].cid,'edu',d(false,'University open ($')..bX[1].crs.fee..')',cj,true,b6)end
end
function p.buy()local e,m,a=n.S(b.hero),n.city(b.hero),b.person
if not e or not m or m.ghost then return false,d(false,'There is no stand here.')end
local g=bk()if bI(g)then p.view=g;return true end
if a.cash<1 then return false,d(false,'You need $1.')end
return G.tx(function()a.cash=a.cash-1
local P={n=g,a=b5(g),ad=(ba(7,3,#aZ)+g)%#aZ+1,c=e}cz(P.a,e,b.elapsed or 0)p.issues[#p.issues+1]=P
table.sort(p.issues,function(u,h)return u.n<h.n end)while#p.issues>cq do table.remove(p.issues,1)end
p.view=g
return true
end)end
local function bg(k)local av=n.Cities()local function aG(M)return av[M]and n.title(av[M])or'?'end
local function bJ(M)return n.title(n.Countries()[M])end
local ab=k[2]if ab=='T'then
local P=by[k[1]][k[3]]if not P then return'?',''end
local bs=av[k[4]]local bp=bs and bs.country or 1
local bN=av[k[5]]and av[k[5]].country or bp
if bN==bp and#n.Countries()>1 then bN=bp%#n.Countries()+1 end
local dc={a=aG(k[4]),b=aG(k[5]),m=bs and ah.mayor(bs)or'?',n=tostring(k[6]),l=bJ(bp),k=bJ(bN)}
local function aT(y)return(v(y):gsub('{(%a)}',dc))end
return aT(P[1]),aT(P[2])elseif ab=='E'or ab=='F'then
local f=b.Events.KINDS[k[3]]if not f then return'?',''end
local bb=(k[4]or 0)>0 and aG(k[4])or(k[5]or 0)>0 and bJ(k[5])or'?'if ab=='E'then return v(f.t)..' · '..bb,v(f.e)..d(false,' Weeks to go: ')..k[6]..'.',(k[4]or 0)>0 and k[4]or nil end
return d(false,'Expected: ')..v(f.t)..' · '..bb,d(false,'Our man on the spot is sure it starts within weeks. ')..v(f.e),k[4]elseif ab=='J'then
return aG(k[3])..' · $'..k[5]..d(false,'/wk'),k[4]..d(false,'. Openings: ')..k[6]..d(false,', about ')..k[7]..d(false,' km away.'),k[3]
elseif ab=='D'then
return aG(k[3])..d(false,' is losing jobs'),d(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif ab=='M'then
local m=av[k[3]]local c=k[4]return d(false,'Mayor: ')..(m and ah.mayor(m)or'?'),aG(k[3])..d(false,': about ')..O(_(c/10),1,9)..d(false,' in 10 are satisfied. ')..(c>=60 and d(false,'Hard to unseat.')or c>=45 and d(false,'An election could go either way.')or d(false,'People are waiting for a challenger.'))
elseif ab=='H'then
local a=b.person
if k[3]==1 then
return d(false,'What they say of the mayor'),a.name..', '..aG(k[4])..d(false,': support ')..k[5]..d(false,' of 100. ')..(k[5]>=55 and d(false,'The editors offer careful praise.')or d(false,'The editors print angry letters.'))
end
return d(false,'The person everyone talks about'),a.name..d(false,' is on everyone\'s lips. ')..aG(k[4])..d(false,': will this be the next candidate for mayor?')
end
return'?',''end
local bu={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
{'town',{false,'A neighbour brought a plate of pies: she had baked too many.'},{satiety=14,stress=-3}},{'town',{false,'Cats howled all night. In the morning everyone had the same face.'},{energy=-8}},
{'town',{false,'An old man on a bench told of his days as a ship\'s boy. Hard to leave.'},{stress=-8}},{'town',{false,'Mistaken for someone else and hugged hard. Awkward and nice.'},{stress=-5}},
{'town',{false,'Scolded in a queue for nothing. The right reply took all day to find.'},{stress=7}},{'town',{false,'An hour\'s work turned up: moving someone\'s wardrobe.'},{cash=3,energy=-7}},
{'town',{false,'A stray dog walked you to the door and left, as if on duty.'},{stress=-6}},{'town',{false,'Tasted the cheese at the market, then more cheese. Forgot to buy.'},{satiety=8}},
{'town',{false,'A street musician played that very song. He earned a coin.'},{cash=-1,stress=-10}},{'town',{false,'A bad cutlet. The diary would not survive the details.'},{health=-4,satiety=-12}},
{'town',{false,'A fortune teller promised a journey and money. She took the money at once.'},{cash=-1,stress=-3}},{'city',{false,'A wallet was lifted in the crowd. Luckily half empty.'},{cash=-4,stress=6}},
{'city',{false,'Got lost in the lanes and found a tiny garden with a fountain.'},{stress=-9,energy=-4}},{'city',{false,'They gave out a trial magazine and soup. The magazine was so-so.'},{satiety=10}},
{'small',{false,'{c}: a cow took the road. Traffic stopped till evening.'},{stress=-4}},{'small',{false,'Asked to dig potatoes. Paid in potatoes.'},{energy=-9,rations=1}},
{'small',{false,'So many stars over the roofs that bedtime was forgotten.'},{stress=-9,energy=-5}},{'job',{false,'{w}: sudden praise from the boss in front of everyone. Ears burned till lunch.'},{stress=-8}},
{'job',{false,'{w}: someone ate your lunch and left a note saying "thanks".'},{satiety=-10,stress=3}},{'job',{false,'{w}: you helped a newcomer, who repaid you with a pie.'},{satiety=9,energy=-3}},
{'job',{false,'{w}: a broken tool was paid for from the common box.'},{cash=-2}},{'job',{false,'{w}: laughed all day at one joke. By morning it was no longer funny.'},{stress=-7}},
{'street',{false,'A night watchman let you in to warm up and poured some tea.'},{health=2,energy=10}},{'street',{false,'A passer-by quietly left a parcel of bread.'},{rations=1}},
{'street',{false,'A downpour before dawn. Nothing is dry.'},{health=-4,stress=5}},{'home',{false,'A tin under the floorboard held coins and somebody\'s tooth.'},{cash=4}},
{'home',{false,'The roof leaked straight into a pot. It was oddly calming.'},{cash=-2,stress=-2}},{'home',{false,'Furniture moved: the bed is by the window now. Sleep is better.'},{energy=9}},
{'friend',{false,'{f} drops in for no reason. You sat till dark.'},{stress=-9,trust=3}},{'friend',{false,'You and {f} argued over nothing. By evening both were right.'},{stress=5,trust=-3}},
{'friend',{false,'{f} brings a jar of jam: "Nowhere to put it."'},{satiety=8,trust=2}},{'friend ill',{false,'{f} hears you are ill and leaves medicine at the door.'},{meds=1}},
{'firm',{false,'The first customer bought without looking and left whistling.'},{cash=3,stress=-4}},{'firm',{false,'Someone added a letter to your sign. The meaning changed a lot.'},{stress=4}},
{'mayor',{false,'Petitioners filled the porch from dawn. One came just to say hello.'},{energy=-5,stress=2}},{'poor',{false,'The baker looked at the empty purse and wrapped up yesterday\'s bread.'},{satiety=15}},
{'rich',{false,'A distant relative appeared. Very distant and deep in debt.'},{cash=-6,stress=3}},{'rich',{false,'The tailor knew your face and opened the door. A pleasant trifle.'},{stress=-5}},
{'winter old',{false,'Frost drew a whole forest on the glass. A pity to light the stove.'},{stress=-5}},{'winter town',{false,'Slipped by the well. Passers-by gave it eight out of ten.'},{health=-3}},
{'spring town',{false,'The ice broke and the whole town stood silent on the bank.'},{stress=-8}},{'summer',{false,'Swam till dark. A goat took the clothes and later returned them.'},{stress=-10,energy=-4}},
{'autumn',{false,'Gathered mushrooms. All edible, as tested.'},{satiety=12}},{'road',{false,'A fellow traveller shared bread and silence. The best talk of the year.'},{satiety=12,stress=-4}},
{'road',{false,'A foot rubbed raw. The rest was walked like a duck.'},{health=-2,energy=-6}},{'road',{false,'An oak by the road was carved with names. Yours is there now.'},{stress=-6}},
{'prison',{false,'A cellmate made chessmen of bread. The queen was lost to the mice.'},{stress=-6}},{'prison',{false,'A plane crossed the sky at exercise time. It was discussed until lights out.'},{stress=-4}},
{'prison',{false,'A button turned up in the porridge. The whole block looked for its owner.'},{satiety=-5,stress=-2}},{'prison',{false,'The water was cut off. Everyone washed with rain, in turn, at the window.'},{health=-2}},
{'prison',{false,'A cellmate snored so loudly he was given a far corner as a present.'},{energy=-8}},{'prison',{false,'The notches of a former tenant were on the wall. He lost count at forty.'},{stress=4}},
{'prison',{false,'The cook oversalted the soup and apologised. Nobody here remembers such a thing.'},{stress=-5}},{'prison',{false,'A sparrow flew into the workshop and did half a shift.'},{stress=-7}},
{'modern home',{false,'The hot water was cut off in the house. The kettle worked overtime.'},{stress=4}},{'modern home',{false,'The lift stuck between the third and fourth floors. All five got acquainted.'},{stress=-2,energy=-4}},
{'modern home',{false,'The fridge hummed something like an anthem all night.'},{energy=-5}},{'modern home',{false,'The neighbours upstairs bought a piano. Scales began at seven.'},{stress=6}},
{'modern home winter',{false,'The radiators were so hot that the window stayed open in the frost.'},{stress=-4}},{'modern town',{false,'The bus left right under your nose. The next one came empty and warm.'},{stress=-2}},
{'modern city',{false,'The film tore at the cinema. The audience made up the ending aloud.'},{stress=-9}},{'modern city',{false,'The traffic light blinked yellow all day. Drivers greeted each other for once.'},{stress=-3}},
{'tv home',{false,'The whole block watched the match on one TV. They shouted in unison.'},{stress=-8,energy=-3}},{'tv home',{false,'The repairman came for the TV and stayed for two films.'},{cash=-2,stress=-6}},
{'net town',{false,'The office computer froze. For half an hour everyone talked.'},{stress=-5}},{'net home',{false,'An e-mail came from a prince asking for a transfer. It went unanswered.'},{stress=-3}},
{'old home',{false,'The stove smoked until a pigeon was chased out of the chimney.'},{stress=3}},{'old town',{false,'The milkman\'s horse knew every address. The milkman slept.'},{stress=-5}},
{'prison',{false,'An unsigned letter came: "Hold on."'},{stress=-9}},{'prison',{false,'They sang behind the wall all night. The guards joined in.'},{energy=-4,stress=-4}},
}local function c3(a)local e,m=n.S(b.hero),n.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
c[({'winter','spring','summer','autumn'})[Z(b.current()%12/3)+1]]=true
if not m or m.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(e)then c.modern=true elseif m.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[m.class>=3 and'city'or'small']=true
local N=b.Jobs and b.Jobs.current
if N and N.cid==e and b.weekday()<=5 then c.job=true end
local a_=b.Items
if a_ and(a_.lease and(a_.lease.cid==nil or a_.lease.cid==e)or a_.ownedHome[e])then c.home=true elseif not a.tent then c.street=true end
local V=bH(e)if V and(V.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then c.firm=true end
if b.Politics and b.Politics.mayorCid==e then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,e
end
function p.happen(a,ai,cV)
local dj,e=c3(a)local t=cV
if not t then
local aO={}for f,K in ipairs(bu)do
local W=not(K[3].cash and K[3].cash<0 and a.cash<-K[3].cash)if(a.illness or 0)>=2 and(K[3].energy or 0)<0 then W=false end
for H in K[1]:gmatch('%a+')do if not dj[H]then W=false end end
for D,Q in ipairs(p.recent)do if Q==f then W=false end end
if W then
aO[#aO+1]=f
if K[1]~='town'then aO[#aO+1]=f end
end
end
if#aO==0 then return end
t=aO[U(#aO)]end
local K=bu[t]p.recent[#p.recent+1]=t
if#p.recent>16 then table.remove(p.recent,1)end
local V=bH(e)local N=b.Jobs and b.Jobs.current
local m=n.Cities()[e or 0]local aI=v(K[2]):gsub('{(%a)}',{f=V and V.name or'?',c=m and n.title(m)or'?',w=N and N.employer or d(false,'Work')})aI=aI..bA(a,K[3],e)b.log(d(false,'Incident'),aI)
if ai then ai.diary=aI end
return aI
end
local function cE(a,ai)if not a.alive then return end
local g=cc(0)if g~=p.mon then
if p.mon==0 then p.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
p.mon=g
if not p.plan and not b.noEvents and U(2)==1 then
local ca={'fair','building','fair','flood','epidemic'}local s=U(3)>1 and n.S(b.hero)or bK(g,21)if n.Cities()[s]and not n.Cities()[s].ghost then p.plan={k=ca[U(#ca)],cid=s,day=(b.elapsed or 0)+12+U(14)}end
end
end
p.gap=p.gap-1
if p.gap<=0 and U(4)==1 then p.gap=3;p.happen(a,ai)end
end
local function b_(a,ai)local am,ap=p.plan,b.Events
if not am or not ap or not a.alive or(b.elapsed or 0)<am.day or ap.pending then return end
p.plan=nil
if b.noEvents or n.Cities()[am.cid].ghost then return end
for D,o in ipairs(ap.list)do if o.k==am.k and o.cid==am.cid then return end end
ap.spawn(am.k,am.cid)if ap.pending and ai then ai.stopReason=ap.title(ap.pending)..'.'end
end
local function cN()local e=n.S(b.hero)local g=bk()local P=bI(p.view or g)
local b3=b.go(e and'place'or'map')if not P then
p.view=nil
b.header(cg(),d(false,'Comes out once a month'))b.tabCount=nil
b.bold(16,166,a5(g),448,26)local h=210
if e then
h=b.wrap(d(false,'On the front page: ')..'«'..bg(b5(g)[1])..'».',h,444,26)+10
h=b.wrap(d(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),h,444,26)+16
b.btn(8,h,464,66,d(false,'Buy this issue for $1'),function()local W,z=p.buy();b.err=not W and z or nil;b.filter=1
end)h=h+80
else h=b.wrap(d(false,'No papers are sold out here.'),h,444,26)+10 end
if#p.issues>0 then
b.btn(8,h,464,58,d(false,'Reread the last issue'),function()p.view=p.issues[#p.issues].n;b.filter=1 end)end
b.bottom(b3)return
end
b.header(cg(),a5(P.n))b.tabs({d(false,'World'),d(false,'Jobs'),d(false,'Politics'),d(false,'Oddities')})
local h=214
for D,k in ipairs(P.a)do
if k[1]==b.filter then
local dk,cA,aU=bg(k)b.bold(16,h,dk,448,20)h=b.wrap(cA,h+28,aU and aU~=e and 310 or 444,23,4)if aU and aU~=e and n.Cities()[aU]then
b.btn(340,h-48,132,46,d(false,'Route'),function()b.sel=n.Cities()[aU].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local ae=aZ[P.ad]b.bold(16,h,d(false,'Small ad'),448,18)h=b.wrap(v(ae[1]),h+26,444,23)+6
if P.done then b.text(16,h,d(false,'You have already answered.'),448,18)elseif P.n~=g or not e then b.text(16,h,d(false,'This ad is out of date.'),448,18)
else
b.btn(8,h,464,58,v(ae[2]),function()local a=b.person
if a.energy<ae[4]+5 then b.err=d(false,'Not enough energy.');return end
if(ae[5].cash or 0)<0 and a.cash<-ae[5].cash then b.err=d(false,'Not enough money.');return end
G.tx(function()
if not b.Week.spend(ae[3])then return false end
a.energy=a.energy-ae[4];P.done=true
local a3=not ae[7]or U(100)<=60
local B=a3 and ae[5]or{cash=(ae[5].cash or 0)<0 and ae[5].cash or nil}local c=(ae[6]and v(a3 and ae[6]or ae[7])or d(false,'Done.'))..bA(a,B,e)
b.log(d(false,'Small ad'),v(ae[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d(false,'Nobody is hiring now.'),h,444,26)end
local aa
for t,u in ipairs(p.issues)do if u==P then aa=t end end
if aa>1 then b.btn(8,704,228,46,'‹ '..a5(p.issues[aa-1].n),function()p.view=p.issues[aa-1].n end)end
if aa<#p.issues then b.btn(244,704,228,46,a5(p.issues[aa+1].n)..' ›',function()p.view=p.issues[aa+1].n end)elseif P.n<g and e then b.btn(244,704,228,46,d(false,'New issue ›'),function()p.view=g end)end
b.bottom(b3)
end
function p.fresh()return n.S(b.hero)~=nil and not bI(bk())end
p.monthName,p.headline=a5,function(P)return(bg(P.a[1]))end
p.DAILY,p.POOLS,p.ADS,p.article,p.current=bu,by,aZ,bg,bk
b.Press=p
local function aH()p.issues,p.view,p.mon,p.plan,p.gap,p.recent={},nil,0,nil,3,{}end
p.fx=bA
G.reg('press',{reset=aH,day_step=cE,week_end=b_,extra=function()return{i=p.issues,m=p.mon,p=p.plan,g=p.gap,r=p.recent,s=p.rng}end,
setExtra=function(u)aH()p.issues,p.mon,p.plan,p.gap,p.recent=u.i or{},u.m or 0,u.p,u.g or 3,u.r or{}p.rng=u.s or p.rng
for t=#p.issues,1,-1 do local P=p.issues[t];if type(P)~='table'or not P.a or not aZ[P.ad or 0]then table.remove(p.issues,t)end end
end,screens={press=cN},})
end
do
local b=G.V
local Z,S,C,_,O=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local d=b.L
local n,aq,x=b.World,b.Know,b.Hero
local j={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=j
function j.dice(g)j.rng=(j.rng*16807+13)%100019
return 1+Z(j.rng/7)%g
end
local U=j.dice
local function v(y)return y and d(y[1],y[2])or''end
local a0={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function j.cases(a6,cU)
local g=a6:match('^%S+')or a6
if not b.ru or a0[g]then return a0[g]or g,a0[g]or g end
local c=g:match('^(.*)а$')if c then
local cY=not(c:match('г$')or c:match('к$')or c:match('х$')or c:match('ж$')or c:match('ш$')or c:match('ч$')or c:match('щ$'))return c..(cY and'ы'or'и'),c..'у'
end
c=g:match('^(.*)я$')if c then return c..'и',c..'ю'end
if cU then return g,g end
c=g:match('^(.*)й$')or g:match('^(.*)ь$')if c then return c..'я',c..'я'end
return g..'а',g..'а'end
function j.say(y,l)l=l or{}local m=n.Cities()[l.c or n.S(b.hero)or 0]local cX,cy=j.cases(tostring(l.n or''),l.f)
local function a9(u)u=tostring(u or''):gsub('%%','%%%%');return u end
local c=v(y):gsub('{n}',a9(l.n)):gsub('{g}',a9(cX)):gsub('{v}',a9(cy)):gsub('{c}',m and a9(n.title(m))or'?'):gsub('{m}',a9(l.m)):gsub('{%$(%d+)}',function(g)return b.dollars(b.Politics.big(l.c or n.S(b.hero)or 1,tonumber(g)))end)
for D,f in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do c=c:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(J)return J..b.lower(f)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
function j.add(cG)for f,A in pairs(cG)do j.defs[f]=A end end
function j.push(f,l)local A=j.defs[f]if not A or(b.noEvents and not A.must)then return false end
if b.jailed and b.jailed()and not A.jail and not A.must then return false end
for D,k in ipairs(j.q)do if k.k==f then return false end end
j.q[#j.q+1]={k=f,a=l or{}}b.dirty=true
return true
end
function j.fx(a,B,l)local F=b.Press and b.Press.fx(a,B,n.S(b.hero))or''for f,bm in pairs(j.ext)do
if B[f]then local c=bm(a,B[f],l);if c then F=F..' '..c end end
end
return F
end
j.ext.tr=function(D,y,l)
for D,s in ipairs(aq.contacts)do
if s.name==l.n then
s.trust=O((s.trust or 14)+y,0,100)return s.name..d(false,': trust ')..(y>0 and'+'or'')..y..'.'end
end
end
j.ext.fame=function(D,y)local s=n.S(b.hero);if s and b.Politics then b.Politics.addFame(s,y);return d(false,'Fame ')..(y>0 and'+'or'')..y..'.'end end
j.ext.rec=function(a)a.hasRec=true;return d(false,'You have a recommendation.')end
function j.options(k)local A=j.defs[k.k]return type(A.o)=='function'and A.o(b.person,k.a)or A.o
end
function j.choose(t)local k,a=j.q[1],b.person
if not k or k.r then return false end
local I=j.options(k)[t]if not I then return false end
local B=I[2]if type(B)=='table'and(B.cash or 0)<0 and a.cash<-B.cash then
b.err=d(false,'Not enough money: ')..b.dollars(-B.cash);return false
end
return G.tx(function()local bt=''if type(B)=='function'then
local Q=B(a,k.a)if Q==false then return false end
bt=type(Q)=='string'and Q or''elseif B then bt=j.fx(a,B,k.a)end
local A=j.defs[k.k]local br=I[3]and j.say(I[3],k.a)or''if b.Odds then b.Odds.xp(1)end
k.r=br..(br~=''and bt~=''and'\n'or'')..bt
if k.r==''then k.r=d(false,'So it was done.')end
if not A.quiet then b.log(j.say(A.t,k.a),j.say(I[1],k.a)..(br~=''and'. '..br or'.'))end
return true
end)end
function j.close()G.tx(function()table.remove(j.q,1)end)
if j.q[1]then b.screen='scene';return end
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')local bm=j.after;j.after=nil;if bm then bm()end
end
local function cO()local k=j.q[1]if not k or not j.defs[k.k]then j.q={};b.screen=n.S(b.hero)and'place'or'map';return end
local A=j.defs[k.k]b.header(j.say(A.t,k.a))local bc=k.a.n and k.a.n~=''and not A.thing and type(k.a.n)=='string'and k.a.f~=nil
local bo=bc and k.a.k and b.Family and b.Family.kids[k.a.k]local function b7(cd)b.card(8,68,116,124)if type(bo)=='table'and bo.n==k.a.n then b.Face.draw(13,74,1.06,b.Face.kid(bo),b.Family.kidAge(bo),cd)else b.Face.who(13,74,1.06,{name=k.a.n,cid=k.a.c,fem=k.a.f and true or false},cd)end
end
if k.r then
local h=bc and C(204,b.wrapAt(k.r,136,76,332,27))+24 or b.wrap(k.r,100,444,30)+24
if bc then b7(1)end
b.btn(8,C(h,300),464,70,d(false,'Go on'),j.close)if b.Habit then b.Habit.button(k,C(h,300)+84)end
return
end
local h=bc and C(200,b.wrapAt(j.say(A.x,k.a),136,76,332,27))or b.wrap(j.say(A.x,k.a),92,444,29)
if bc then b7()end
if A.more then local z=A.more[(b.year+#k.k)%#A.more+1];h=b.wrap(j.say(z,k.a),h+8,444,27)end
h=h+20
for t,I in ipairs(j.options(k))do
b.btn(8,h,464,66,j.say(I[1],k.a),function()j.choose(t)end)h=h+75
end
end
local bv={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}j.add({newyear={t={false,'New Year'},x={false,'{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
more={{false,'The town hall clock struck thirteen. Nobody objected.'},{false,'The snow came exactly at midnight, as if ordered.'},{false,'The children wished for a holiday until spring. So did the adults.'}},
o={{{false,'Set a table for the neighbours · $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{false,'There were not enough chairs, so people sat on crates. They left by noon.'}},
{{false,'Keep it quiet and look back'},{stress=-14,mood=5},{false,'You wrote down three things that went well. There were four.'}},{{false,'Deliver presents for pay'},{cash=7,energy=-18,mood=4},{false,'Twenty-six doors and twenty-six glasses of fruit punch.'}}}},
thaw={t={false,'Farewell to winter'},x={false,'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
more={{false,'The straw figure looks like the mayor. By chance, they say.'},{false,'The river ice cracked like a cannon and everyone cheered.'}},
o={{{false,'Climb the pole for the boots'},function(a,l)local W=U(10)<=(a.stats[1]+a.stats[5]+1)/2
return j.fx(a,W and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},l)..(W and d(false,' The boots are yours! Too big, so you sold them at once.')or d(false,' You were a hand short of the boots. At least everyone saw.'))end},
{{false,'Eat pancakes while they last'},{satiety=40,mood=8},{false,'You lost count after seven.'}},{{false,'Make peace with people'},{trust=10,stress=-8},{false,'On this day people hurry to apologise first. You were in time.'}}}},
labour={t={false,'Labour Day'},x={false,'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
more={{false,'An old worker tells how they won the free Sunday. There used to be none.'},{false,'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'}},
o={{{false,'March in the front row'},{fame=6,mood=8,energy=-8},{false,'A photographer took your picture. You blinked.'}},{{false,'Plant trees with the neighbours'},{trust=8,energy=-12,mood=8,craft={8,2}},{false,'Ten lime trees. There will be shade for the grandchildren.'}},
{{false,'Sleep through it'},{energy=25,stress=-8},{false,'The best tribute to labour there is.'}}}},fires={t={false,'Night of bonfires'},x={false,'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
more={{false,'They say a fern flower brings riches. People mostly find nettles.'},{false,'Mist lies on the water, and voices from the other bank sound like yours.'}},
o={{{false,'Jump over the fire'},{mood=16,stress=-10,trust=5,energy=-6},{false,'Your sole smoked a little, but the flight was beautiful.'}},{{false,'Gather healing herbs'},{meds=1,health=3,energy=-8},{false,'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'}},
{{false,'Look for the fern flower'},function(a,l)local a3=U(12)==1
return j.fx(a,a3 and{cash=25,mood=10}or{mood=5,energy=-8},l)..(a3 and d(false,' There was a purse under the fern. Nobody knows whose.')or d(false,' No flower. But you saw the sun come up.'))end}}},
fair={t={false,'Harvest fair'},x={false,'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
more={{false,'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'},{false,'A strongman lifts an anvil and asks people not to tell his mother.'}},
o={{{false,'Stock up for winter · $8'},{cash=-8,rations=5,mood=4},{false,'Flour, bacon, dried apples. The seller added a handful of nuts.'}},{{false,'Sell your own craft'},function(a,l)
local aA=0
for D,y in pairs(a.crafts or{})do aA=C(aA,y)end
local g=3+Z(aA/5)+U(4)return j.fx(a,{cash=g,energy=-16,fame=3},l)..d(false,' By evening the stall was empty.')end},{{false,'Bet $5 on the piglet race'},function(a,l)
if a.cash<5 then b.err=d(false,'You need $5.');return false end
local co=U(5)<=2
return j.fx(a,{cash=co and 8 or-5,mood=8},l)..(co and d(false,' Yours came first. The others stopped to eat.')or d(false,' Yours ran to the trough and considered the job done.'))end}}},
memory={t={false,'Remembrance Day'},x={false,'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
more={{false,'One name was read twice: the grandson came late and had not heard.'},{false,'The wind put out all the candles but one. They lit the rest from it.'}},
o={{{false,'Read names with the others'},{trust=6,stress=-6,fame=3},{false,'The last name was the same as yours. You read it louder.'}},{{false,'Remember your own'},{stress=-10,mood=4},{false,'You stood in silence for a long time. It did not get easier, but steadier.'}},
{{false,'Give $5 to the widows'},{cash=-5,fame=8,mood=8},{false,'The box was made by a carpenter to whom nobody came back.'}}}},})function j.nextHoliday()local z,A=b.current(),b.day
for D,K in ipairs(bv)do if K[1]>z or(K[1]==z and K[2]>A)then return v(K[4])..', '..string.format('%02d.%02d',K[2],K[1])end end
return v(bv[1][4])..', 01.01'end
local a2={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}j.WORK=a2
function j.workNow(z)local F={}
z=z or b.current()local e=b.World.S(b.hero)local c6=e and b.modernTown(e)for t,H in ipairs(a2)do
if c6 and(H[3][2]=='Cutting river ice'or H[3][2]=='Wood and coal round the yards')then
elseif(H[1]<=H[2]and z>=H[1]and z<=H[2])or(H[1]>H[2]and(z>=H[1]or z<=H[2]))then F[#F+1]=t end
end
return F
end
local ct={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function j.playWork(t)local H,a,f=a2[t],b.person,ct[t]if not f or not b.Gigs then return j.doWork(t)end
if j.workDay==b.elapsed or a.energy<H[5]+5 then return j.doWork(t)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=H[3],function(s,az,ar)j.doWork(ar.w,az);return j.workMsg end
return b.Hands.gig(f,{id='season',w=t,lv=1+t%2,back='season_work'})end)end
function j.doWork(t,az)local H,a=a2[t],b.person
if not az and j.workDay==b.elapsed then b.err=d(false,'Enough seasonal work for today.');return false end
if not az and a.energy<H[5]+5 then b.err=d(false,'Not enough energy. Get some sleep.');return false end
if not az and not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
a.energy=C(0,a.energy-H[5])
local B,aI=H[6],H[7]if B=='fish'then
local g=az or U(4)-1
B={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}aI=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[g]end
if az and az~=1 and B.cash then local X={};for l,J in pairs(B)do X[l]=J end;X.cash=C(1,_(B.cash*({0.5,1,1.3,1.7})[az+1]));B=X end
local c=v(aI)..' '..j.fx(a,B,{})if H[8]and U(100)<=H[8]then c=c..d(false,' You got hurt: ')..j.fx(a,{health=-7},{})end
a.satiety=C(0,a.satiety-H[4]*2)j.workMsg=c
return true
end)end
local b2={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function cR()if not n.S(b.hero)then b.screen='map';return end
local ax=b.Week.minutesLeft()b.header(d(false,'Seasonal work'),v(b2[b.season]or b2[1])..d(false,' · free ')..C(0,Z(ax/60))..d(false,' h'))local h=b.wrap(j.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for D,t in ipairs(j.workNow())do
local H=a2[t]b.card(8,h,464,62,function()j.playWork(t)end)b.bold(18,h+7,v(H[3]),440,20)local ac=type(H[6])=='table'and((H[6].cash and' · $'..H[6].cash or'')..(H[6].rations and d(false,' · rations +')..H[6].rations or''))or d(false,' · a catch')
b.text(18,h+34,H[4]..d(false,' h · energy -')..H[5]..ac..(H[8]and d(false,' · risky')or''),440,17)h=h+69
end
b.text(16,h+6,d(false,'Next holiday: ')..j.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local bz={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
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
}j.VIL=bz
local function bY(ao)return(b.seed%97+ao.cid*5+ao.slot)%#bz+1 end
j.vilOf=bY
for t,y in ipairs(bz)do
j.defs['v'..t..'a']={t=y[1],x=y[2],o=y[3]}j.defs['v'..t..'b']={t=y[1],x=y[4],o=y[5]}end
j.add({quarrel={t={false,'A quarrel'},x={false,'{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
more={{false,'It seems to be about a shovel you supposedly never returned.'},{false,'They say you laughed at {his|her} hat. The hat is indeed funny.'},{false,'The root of it is a birthday that you forgot.'}},
o={{{false,'Explain at once'},function(a,l)local W=U(10)<=4+Z((a.stats[5]or 5)/2);if not W then j.cold(l)end;return j.fx(a,W and{tr=4,stress=2}or{tr=-12,stress=5},l)..(W and d(false,' You laughed and shook hands.')or d(false,' It only got worse, one word after another.'))end},
{{false,'Pay back in kind'},function(a,l)j.cold(l);return j.fx(a,{tr=-20,stress=-3,mood=-4},l)end,{false,'A lot was said, and said well. Now it is quiet.'}},{{false,'Let it cool down'},function(a,l)j.cold(l);return j.fx(a,{tr=-7},l)end,{false,'Sometimes time is a friend too, though a slow one.'}}}},
peace={t={false,'Making up'},x={false,'{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
o={{{false,'Sit down and take an apple'},{tr=20,mood=10,stress=-10,satiety=5},{false,'The apples were sour. You ate them all.'}},{{false,'Accept, but remember'},{tr=8,stress=-3},{false,'A thin peace, but without splinters.'}}}},
})function j.cold(l)local c=l.key and j.vil[l.key];if c then c.q=b.elapsed or 0 end end
local function dl()local e,at=n.S(b.hero),b.elapsed or 0
if not e or not b.Social or at<j.vnext or b.noEvents then return end
local a8=b.Social.townPeople(e)
if#a8==0 then return end
local bn=U(#a8)for t=1,#a8 do
local ao=a8[(bn+t)%#a8+1]local as=e..':'..ao.slot
local c=j.vil[as]or{s=0}local l={n=ao.name,f=ao.fem,c=e,key=as}local aP
if c.q then aP=at-c.q>=21 and'peace'or nil;if aP then c.q=nil end
elseif c.s==0 and ao.trust>=30 then aP='v'..bY(ao)..'a';c.s=1
elseif c.s==1 and ao.trust>=60 then aP='v'..bY(ao)..'b';c.s=2
elseif c.s>=1 and ao.trust>=45 and U(60)==1 then aP='quarrel'end
if aP and j.push(aP,l)then j.vil[as]=c;j.vnext=at+14+U(14);return end
end
end
local function aH()j.q,j.done,j.vil,j.vnext,j.workDay,j.workMsg={},{},{},20,-1,nil
j.rng=1+(b.seed or 1)%99991
end
G.reg('scenes',{reset=aH,day_step=function(a)j.workMsg=nil
if not n.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local A,z=b.future(1)for D,K in ipairs(bv)do if K[1]==z and K[2]==A then j.push(K[3],{c=n.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then dl()end end,extra=function()return{q=j.q,v=j.vil,n=j.vnext,w=j.workDay,r=j.rng}end,
setExtra=function(u)aH()j.q,j.vil,j.vnext,j.workDay,j.rng=u.q or{},u.v or{},u.n or(b.elapsed or 0)+7,u.w or-1,u.r or j.rng
for t=#j.q,1,-1 do local k=j.q[t];if type(k)~='table'or not j.defs[k.k or'']then table.remove(j.q,t)elseif not k.a then k.a={}end end
end,screens={scene=cO,season_work=cR},})
end
do
local b=G.V
local Z,S,C,_,O,aE=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local d=b.L
local n,x,j=b.World,b.Hero,b.Scene
local U=j.dice
local function v(y)return d(y[1],y[2])end
local function at()return b.elapsed or 0 end
local q={}b.Odds=q
local r
local function bh()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
r=bh()function q.get()return r end
local function aR()local a=b.person;if a and a.name then local H=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if r.w and r.w~=H then r=bh()end;r.w=H end;if not r.b and a and a.stats then r.b={};for f=1,6 do r.b[f]=a.stats[f]or 5 end end;return r.b or{5,5,5,5,5,5}end
function q.s(f)local a=b.person
local g=a and a.stats and a.stats[f]or 5
if not a then return g end
if f~=5 and(a.energy or 50)<20 then g=g-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and f<=2 then g=g-1 end
if f<=2 and(a.satiety or 50)<15 then g=g-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then g=g-1 end
return O(g,1,10)end
local bx={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}q.PERK=bx
function q.has(M)return r.k[M]==true end
function q.level()aR();return r.l,r.x,40+r.l*30,r.f end
function q.xp(g)if not b.person or not b.person.alive then return end
aR();r.x=r.x+C(0,_(g))while r.l<18 and r.x>=40+r.l*30 do
r.x=r.x-(40+r.l*30);r.l=r.l+1;r.f=r.f+1
local c=d(false,'Level ')..r.l..d(false,'! You may learn a new skill: Affairs, Development.')b.log(d(false,'Experience'),c);q.said=c;r.up=1
end
end
function q.canLearn(X)if r.k[X[1]]then return false,d(false,'Already learned.')end
if(b.person.stats[X[2]]or 0)<X[3]then return false,d(false,'Needed: ')..b.lower(x.statNames()[X[2]])..' '..X[3]..'.'end
if r.f<1 then return false,d(false,'No skill points. A new level gives one.')end
return true
end
function q.learn(X)local W,z=q.canLearn(X);if not W then b.err=z;return false end
return G.tx(function()r.k[X[1]]=true;r.f=r.f-1;r.up=nil;b.log(d(false,'Experience'),d(false,'A new skill: ')..v(X[4])..'.');return true end)end
local cs={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function q.nick()local a,aA=b.person,1
for f=2,6 do if a.stats[f]>a.stats[aA]then aA=f end end
local aX=b.Street and b.Street.get()or{};local cu=b.Ring and b.Ring.get()or{}if(cu.w or 0)>=8 then return d(false,'The fighter')elseif(aX.rep or 0)>=50 then return d(false,'Terror of the streets')elseif(aX.jobs or 0)>=12 then return d(false,'The shadow')end
return v(cs[aA])end
local bw={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function aM(af,df,c4,cZ)local g,al=af,{}for D,Q in ipairs(df)do
local y,a6=Q[1],Q[2]if Q.k then y,a6=(q.s(Q.k)-5)*Q.w,bw[Q.k]end
y=_(y);g=g+y
if y~=0 then al[#al+1]={y,a6,#al}end
end
table.sort(al,function(l,J)if aE(l[1])==aE(J[1])then return l[3]<J[3]end;return aE(l[1])>aE(J[1])end)return _(O(g,c4 or 3,cZ or 92)),al
end
q.calc=aM
function q.why(al,g)local m={}for f=1,S(g or 3,#al)do m[#m+1]=v(al[f][2])..(al[f][1]>0 and' +'or' -')..aE(al[f][1])end
return table.concat(m,', ')end
local function L(e)return b.Politics and b.Politics.getFame(e)or 0 end
q.fame=L
function q.fameWord(e)local g=L(e)return g>=50 and d(false,'you are loved here')or g>=15 and d(false,'people speak well of you')or g>-15 and d(false,'hardly anybody knows you')or g>-50 and d(false,'people speak ill of you')or d(false,'you are feared here')
end
function q.caught(e,af)local a,m=b.person,n.Cities()[e or 0]local aX=b.Street and b.Street.get()or{cop={},heat={},rep=0}local c_=b.Street and b.Street.heat(e)or 0
local V=L(e)return aM(af,{{((m and m.d and m.d.safe or 5)-5)*4,{false,'order in the town'}},
{c_/4,{false,'you are wanted'}},{aX.cop[e or 0]and-18 or 0,{false,'the station is bought'}},{V<0 and-V/6 or-V/10,V<0 and{false,'a bad name'}or{false,'a good name'}},{-x.craftLevel(a,24)/8,{false,'drill'}},{-(aX.jobs or 0)/4>-8 and-(aX.jobs or 0)/4 or-8,{false,'experience'}},
{q.has('trace')and-10 or 0,{false,'no traces'}},{(x.trait(a,'scar')and 5 or 0)+(x.trait(a,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function q.talk(e,af,bW)local a=b.person;local V=L(e)
return aM(af,{{k=5,w=5},{k=4,w=1},{V/4,V<0 and{false,'a bad name'}or{false,'a good name'}},{q.has('charm')and 10 or 0,{false,'life of the party'}},{(bW or 0)/3,{false,'trust'}},{b.Items and b.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{x.trait(a,'scar')and-4 or 0,{false,'the scar'}},{x.trait(a,'record')and-4 or 0,{false,'a record'}},},3,95)end
function q.scare(e,af)local a=b.person;local V=L(e)return aM(af,{{k=1,w=4},{k=5,w=2},{-V/3,V<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(b.Street and b.Street.get().rep or 0)/3,{false,'a street name'}},{x.craftLevel(a,24)/8,{false,'drill'}},{x.trait(a,'scar')and 6 or 0,{false,'the scar'}},{q.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function q.fight(af,c7)
local a=b.person
return aM(af,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{x.craftLevel(a,24)/4,{false,'drill'}},{a.inj and-15 or 0,{false,'an injury'}},c7},4,94)end
function q.run(af)return aM(af,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{false,'a lasting injury'}},{x.trait(b.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function q.sneak(af)return aM(af,{{k=3,w=5},{k=6,w=3},{q.has('soft')and 12 or 0,{false,'a soft step'}},{x.trait(b.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function q.prey()local a=b.person
return _(O(100-(q.s(5)-5)*9-(q.s(1)-5)*6-(q.s(6)-5)*4-x.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(x.age(a)>=60 and 20 or 0),20,190)*(q.has('sense')and 0.6 or 1))
end
function q.hit(g)return U(100)<=g end
local cp=3
function q.cap(f)local ak=x.age(b.person)local g=S(10,aR()[f]+cp)if f<=3 then g=g-C(0,Z((ak-42)/8))elseif f==6 then g=g-C(0,Z((ak-55)/10))end
return C(2,g)end
local function bV(f,T,g)b.log(g>T and d(false,'Growth')or d(false,'The years'),x.statNames()[f]..': '..T..' → '..g..'.')end
function q.grow(f,bQ)local a=b.person
if not a or not a.stats then return false end
local T=a.stats[f];r.d[f]=at()if T>=q.cap(f)then r.p[f]=S(r.p[f],60);return false end
r.p[f]=r.p[f]+C(1,_(bQ))if r.p[f]>=100 then r.p[f]=0;a.stats[f]=T+1;bV(f,T,T+1);return true end
return false
end
function q.sink(f,bQ)local a=b.person
local T=a.stats[f]r.p[f]=r.p[f]-bQ
if r.p[f]<0 then
if T>2 then r.p[f]=70;a.stats[f]=T-1;bV(f,T,T-1);return true end
r.p[f]=0
end
return false
end
function q.step(f)local a=b.person
local ak=x.age(a)
local g=(12-a.stats[f])*0.9
if f<=3 then g=g*(ak<30 and 1.2 or ak<45 and 1 or ak<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then g=g*0.4 end
return C(1,_(g))end
local bd={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function q.train(f)local a=b.person
if r.t==at()then b.err=d(false,'Enough for today: one grows while asleep.');return false end
if a.inj and f<=3 then b.err=d(false,'Heal the injury first.');return false end
if a.energy<bd[f][3]+10 then b.err=d(false,'No strength. Get some sleep.');return false end
if a.stats[f]>=q.cap(f)then b.err=d(false,'This is your ceiling. From here one only keeps in shape.');r.d[f]=at()end
if not b.Week.spend(60)then return false end
return G.tx(function()r.t=at();a.energy=a.energy-bd[f][3]local g=q.step(f)if f==4 then r.bk=r.bk+1 end
if f<=2 then a.satiety=C(0,a.satiety-5)end
q.xp(3);q.said=v(bd[f][2])..(q.grow(f,g)and' '..x.statNames()[f]..d(false,' is up!')or'')
return true
end)end
function q.read(g)r.bk=r.bk+(g or 1)end
function q.knows()local a=b.person
local g=C(q.s(4)*10+(q.has('trade')and 15 or 0),q.s(4)*6+S(40,r.bk*2),x.craftLevel(a,9)*2+30,x.craftLevel(a,11)*2+30)return g>=70 and C(5,45-_((g-70)*0.8))or nil
end
function q.guess(g,bT)local k=q.knows()if not k then return nil end
local a4=g*(100+(b.roll(bT or 1,977,2*k+1)-k-1)/2)/100
local Q=a4>=400 and 50 or a4>=80 and 10 or a4>=20 and 5 or 1
return C(1,_(a4*(100-k/2)/100/Q)*Q),C(2,_(a4*(100+k/2)/100/Q)*Q)
end
function q.birthday(a)local ak=a.age or x.age(a);aR()local function a7(f,bn,cT)if ak>=bn and(ak-bn)%cT==0 then
if at()-(r.d[f]or 0)<60 and U(2)==1 then b.log(d(false,'The years'),x.statNames()[f]..d(false,': the years gave way to exercise.'));return end
if a.stats[f]>2 then local T=a.stats[f];a.stats[f]=T-1;bV(f,T,T-1)end
end
end
a7(1,46,4);a7(2,48,4);a7(3,50,5);a7(6,58,6);a7(4,74,6)end
local function dm(a)if not a.alive or not a.stats then return end
aR()if(a.illness or 0)>=2 then q.sink(1,12);q.sink(2,18)end
for D,k in ipairs(a.ail or{})do if(k.s or 1)>=2 then q.sink(2,6);q.sink(1,4);break end end
if a.satiety<12 then q.sink(1,8)end
for f=1,6 do if a.stats[f]>aR()[f]and at()-(r.d[f]or 0)>(f<=3 and 70 or 180)then q.sink(f,f<=3 and 5 or 2)end end
end
local cw={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function cQ(h)local a=b.person
local bL=x.statNames()for f=1,6 do
b.card(8,h,464,70)b.bold(18,h+5,bL[f]..' '..a.stats[f],190,19)b.text(206,h+7,a.stats[f]>=q.cap(f)and d(false,'the ceiling')or d(false,'ceiling ')..q.cap(f),90,16)b.text(300,h+7,v(bd[f][1]),166,15,true)
b.box(18,h+32,270,12);b.ink(20,h+34,Z(266*O(r.p[f],0,100)/100),8)b.text(18,h+48,v(cw[f]),272,14)b.btn(300,h+28,166,39,a.stats[f]>=q.cap(f)and d(false,'Keep fit')or'+'..q.step(f)..'%',function()q.train(f)end)h=h+72
end
b.wrap(q.said or d(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),h+2,444,20,2)
end
local function cM(h)local a,bL=b.person,x.statNames()local l,J=b.pager(610,#bx,6)for f=l,J do
local X=bx[f];local aV=r.k[X[1]]b.card(8,h,464,62,function()q.learn(X)end)if aV then b.box(11,h+3,458,56);b.box(12,h+4,456,54)end
b.bold(20,h+7,(aV and'● 'or'○ ')..v(X[4]),270,20)
b.text(296,h+9,aV and d(false,'learned')or bL[X[2]]..' '..a.stats[X[2]]..'/'..X[3],168,16)b.text(20,h+35,v(X[5]),440,16)h=h+66
end
end
local function cI()local a=b.person;local aw,u,bM,bG=q.level()b.header(d(false,'Development'),q.nick()..d(false,' · level ')..aw..d(false,' · experience ')..u..d(false,' of ')..bM)
b.box(16,72,448,14);b.ink(18,74,Z(444*S(u,bM)/bM),10)b.wrap(d(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..bG..'.',94,444,21,2)
b.tabs({d(false,'Training'),bG>0 and d(false,'Skills: ')..'+'..bG or d(false,'Skills')})if b.filter==1 then cQ(208)else cM(208)end
b.bottom(b.back)end
G.reg('odds',{reset=function()r=bh();q.said=nil end,week_end=dm,
extra=function()return r end,setExtra=function(u)r=bh();for f,y in pairs(u or{})do r[f]=y end end,deal_cards=function(an)an[#an+1]={d(false,'Development: level ')..q.level()..(r.f>0 and d(false,' · a new skill!')or''),function()q.said=nil;b.open('train',r.f>0 and 2 or 1)end}end,
screens={train=cI},})
end
