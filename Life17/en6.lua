local F=L17
do
local b=F.V
local Z,bE,V,E,ao,P=F.math.fl,F.math.abs,F.math.min,F.math.max,F.math.round,F.math.clamp
local d=b.L
local k,aa,ag,I,X=b.World,b.Civic,b.Know,b.Hero,b.Items
local f={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local s={list={},pending=nil,next=25,news=nil}b.Story,b.Events=f,s
local O
local function u(B)return B and d(B[1],B[2])or''end
local function by(m)return(m.d and(m.d.care+m.d.clean+m.d.safe)or 10)+(m.class or 1)*6+(m.now or 0)*2 end
local function a5(_,cN)local aA,bi
for z,L in ipairs(_)do
local c=cN(k.Cities()[L],L)if c and(not bi or c>bi)then aA,bi=L,c end
end
return aA
end
local function b_(_)return a5(_,function(m)return m.class==1 and 100-by(m)-(m.now or 0)*10 or nil end)end
local function bt(_)return a5(_,function(m)return by(m)end)end
local function cI(_)return a5(_,function(m)return m.class>=2 and 100-by(m)or nil end)end
local function cD(_)return a5(_,function(m)return(m.now or 0)*10-(m.d and m.d.clean or 5)end)end
local function an(e,cH,bV)local q=k.Cities()[e]local cV,cX=k.xy(q.cells[1])local A={}for L,m in ipairs(k.Cities())do
if L~=e and not m.ghost and(not m.roadNet or m.roadNet==q.roadNet)and(not bV or bV(m))then
local cW,cY=k.xy(m.cells[1])A[#A+1]={L,bE(cV-cW)+bE(cX-cY)}
end
end
table.sort(A,function(i,G)if i[2]==G[2]then return i[1]<G[1]end;return i[2]<G[2]end)local j=A[V(cH or 1,#A)]return j and j[1]or e
end
local function ay(e,v)v.cid=e;f.mods[#f.mods+1]=v;return v end
local function M(bu,bj,cK,e,cR)local q=ag.addContact(d(bu,bj),cK,e,0);q.trust=cR;return q end
local function bW(cP,bu,bj)b.log(cP,d(bu,bj))end
local ar={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=b_,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
I.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=cI,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
ay(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);aa.economy()end
X.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}I.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bt,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;X.bag[15]=1;a.stats[6]=V(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bt,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=V(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=cD,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,e)a.cash=40;a.traits.deaf=true;I.gainCraft(a,7,26)
M('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),e,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=V(10,a.stats[1]+1);a.tent=true;a.rations=3
M('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),e,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,e)a.cash,a.noKin=20,true
X.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=V(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=V(10,a.stats[1]+1),V(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
I.gainCraft(a,6,16);I.gainCraft(a,4,8)M('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),e,42)end},{id='outcast',story='will',native=true,pick=bt,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,E(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=V(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=V(10,a.stats[6]+2);a.mood=60;I.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=E(3,a.edu or 1);I.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=b_,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
I.gainCraft(a,8,24)X.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}f.ORIGINS=ar
function f.originTitle(r)return u(ar[r or f.origin].t)end
local bD={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}function f.traitLines(a)local A={}for z,p in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[p]then A[#A+1]={u(bD[p][1]),u(bD[p][2])}end
end
return A
end
function f.trustGain(a,n)if a.traits and((a.traits.deaf and not X.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return E(1,Z(n*0.6))end
return n
end
local function R(e)return k.S(b.hero)==e end
local function U(a,n)if a.cash<n then b.err=d(false,'Not enough money: ')..b.dollars(n);return false end
a.cash=a.cash-n;return true
end
local function bq(e)return X.ownedHome[e]end
local function aq(a,c,cU)return(a.weeksExp or 0)-(c.wk or 0)>=cU end
local function y(a,n)a.stress=P((a.stress or 0)-n,0,100);a.mood=P((a.mood or 60)+n,0,100)end
local function N(e,n)if b.Politics then b.Politics.addFame(e,n)end end
local function a2()
local bv=0
for z,aD in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aD.kind=='family'then bv=bv+aD.principal+aD.accruedInt end end
return bv
end
local ak={{{false,'Go on'}}}local aO={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(c,e)c.cid=an(e,2)end,done=function(a,c)return R(c.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,c)M('Савва','Savva',d(false,'baker'),c.cid,62);a.hasRec=true;y(a,10);c.n=1 end},{{false,'Ask to be taught a trade'},function(a,c)M('Савва','Savva',d(false,'baker'),c.cid,45);I.gainCraft(a,9,10);I.gainCraft(a,8,6);c.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);y(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=ak,aim={false,'Save $25: farm work or odd jobs'},start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,c)if not U(a,20)then return false end
ay(c.home,{clean=3,care=1,left=1,total=0});aa.refresh();N(c.home,20);a.energy=E(5,a.energy-20);c.n=1;y(a,10)bW(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,c)return R(c.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=ak,aim={false,'Rent a place and work four weeks'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,c)M('Земляк Тихон','Tikhon from home',d(false,'followed you'),c.cid,58);y(a,12)end},{{false,'Send $15 home'},function(a,c)if not U(a,15)then return false end;N(c.home,15);y(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,c)a.energy=E(5,a.energy-25);N(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,c)local H=bq(c.home);return aq(a,c,3)or(H and H.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,c)if not U(a,15)then return false end;ay(c.home,{clean=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,c)if not U(a,15)then return false end;ay(c.home,{care=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,c)if not U(a,5)then return false end;ay(c.home,{safe=4,econ=6,left=1,total=0});aa.refresh();N(c.home,12);a.stress=P(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,c)return b.elapsed-c.day>=150 and R(c.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,c)N(c.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)y(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(c,e)c.cid=an(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return R(c.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)I.gainCraft(a,7,14);I.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not U(a,10)then return false end
local L=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
X.bag[L]=1
bW(d(false,'Workshop'),'Вам сделали: '..X.def(L)[2]..'.','They made you: '..X.def(L)[3]..'.')
end},{{false,'People'},function(a,c)M('Вера из артели','Vera of the workshop',d(false,'elder'),c.cid,64);a.hasRec=true;y(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,c)return aq(a,c,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local q=k.S(b.hero)or a.startCid;M('Ученик Мишка','Misha the pupil',d(false,'your pupil'),q,60);N(q,12);y(a,20)end},{{false,'Give him the address'},function(a)y(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=ak,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(c,e)c.cid=e end,done=function()return a2()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,c)for z,aD in ipairs(b.EduLaw.loans)do if aD.kind=='family'then aD.principal,aD.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)y(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return a2()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,c)y(a,30);M('Лазарь','Lazar',d(false,'former creditor'),c.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,c)c.n=1;a.stress=P(a.stress+8,0,100)end}},start=function(c,e)c.cid=an(e,2)end,aim={false,'Travel to {c}'},done=function(a,c)return R(c.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,c)M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,58);y(a,12);c.n=2 end},{{false,'Say he died a hero'},function(a,c)M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,48);a.stress=P(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,c)if not U(a,15)then return false end;M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,52);y(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,c)return aq(a,c,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;y(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not U(a,8)then return false end;a.traits.shell=nil;y(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=ak,start=function(c,e)c.cid=an(e,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=P(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,c)return R(c.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;y(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,c)M('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;y(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=ak,start=function(c,e)c.cid=e end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,c)return aq(a,c,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,c)c.n=1;y(a,6)end},{{false,'Write a letter'},function(a,c)c.n=2 end},{{false,'Stay away'},function(a,c)c.n=3;a.stress=P(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;y(a,10)end},{{false,'Give the money to the hospital'},function(a,c)ay(c.cid,{care=3,left=1,total=0});aa.refresh();N(c.cid,35);a.hasRec=true;y(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(c,e)c.cid=an(e,2,function(m)return m.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,c)return R(c.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,c)a.cash=a.cash+28;a.energy=E(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{false,'Teach children to draw'},function(a,c)I.gainCraft(a,13,15);a.hasRec=true;c.n=2;y(a,8)end},{{false,'Buy the picture back · $30'},function(a,c)if not U(a,30)then return false end;c.n=3;y(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;N(k.S(b.hero)or a.startCid,20);y(a,10)end},
{{false,'Hang it in the local hospital'},function(a)N(k.S(b.hero)or a.startCid,35);y(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)y(a,6)end}},start=function(c,e)c.cid=e end,
aim={false,'Work 12 weeks'},done=function(a,c)return aq(a,c,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;I.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=E(0,a.mood-25)end},{{false,'Keep silent'},function(a,c)c.n=3;a.stress=P(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;M('Пристав Ганс','Officer Hans',d(false,'plays chess'),c.cid,60);y(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;y(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=ak,start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return a2()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,c)c.n=2;a.energy=E(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,c)c.n=3;y(a,6)end}},aim={false,'Pay the debt off'},done=function()return a2()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,c)M('Сашка с межи','Sasha from next door',d(false,'your pupil'),c.home,60);I.gainCraft(a,8,10);y(a,22)end},{{false,'Start a cooperative'},function(a,c)ay(c.home,{econ=8,care=1,left=1,total=0});aa.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)y(a,8)end},{{false,'Put the notebook back'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,c)return aq(a,c,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)y(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,c)N(c.cid,12);y(a,25)end},{{false,'Only mine'},function(a)y(a,14);I.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)y(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(c,e)c.cid=e end,aim={false,'Work 4 weeks'},done=function(a,c)return aq(a,c,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=P(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,c)local q=M('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),c.cid,70);q.role=d(false,'works honestly');a.energy=E(5,a.energy-15);c.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,c)a.traits.record=nil;y(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=ak,start=function(c,e)c.home=e;c.cid=e end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,c)c.n=1;y(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,c)y(a,25);if c.n==1 then M('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,75);a.cash=a.cash+60 else M('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=ak,start=function(c,e)c.cid=e end,aim={false,'Rent a place and find a job'},done=function(a)return X.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,c)if not U(a,10)then return false end;M('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,66);y(a,12)end},
{{false,'Show her the way'},function(a,c)M('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,35)end},{{false,'Walk past'},function(a)a.mood=E(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;y(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=ak,start=function(c,e)c.cid=an(e,2);c.cid2=an(c.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,c)return R(c.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,c)if not U(a,10)then return false end;c.cid=c.cid2 end},
{{false,'Sort his files for a day'},function(a,c)a.energy=E(5,a.energy-35);I.gainCraft(a,11,4);c.cid=c.cid2 end},{{false,'Tell him about the postcard'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=P(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,c)return R(c.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,c)M('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,90);y(a,35)
a.noKin=nil;a.home=c.cid;X.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,c)M('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,85);y(a,25);a.cash=a.cash+25 end}}}},
}local function aH(B)local c=f.s or{}local m=k.Cities()[c.cid or 0]return(u(B):gsub('{c}',m and k.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function f.def()return f.s and aO[f.s.id]end
function f.chapter()local w=f.def();return w and w[f.s.ch]end
function f.whyTown(e,aj)local A=''for z,v in ipairs(f.mods)do
if v.cid==e and(v[aj]or 0)~=0 then
A=A..(v[aj]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for z,l in ipairs(s.here(e))do
if(O[l.k][aj]or 0)~=0 then A=A..' '..u(O[l.k].t)..'.'end
end
return A
end
function f.start(L,e)if not aO[L]then f.s=nil;return end
f.s={id=L,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aO[L][1].start then aO[L][1].start(f.s,e)end
f.pending=true
end
function f.check()local c,a=f.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local q=f.chapter()
if not q or not q.done or not q.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;f.pending=true
b.dirty=true
return true
end
function f.choose(p)local c,a,q=f.s,b.person,f.chapter()if not c or not c.pend or not q then f.pending=false;return end
local C=q.o[p]
return F.tx(function()if C[2]and C[2](a,c)==false then return false end
c.pend=false;f.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(u(f.def().t),u(C[1])..'.')if not q.done then
c.ended=true
b.log(u(f.def().t),d(false,'The story is over.'))
end
return true
end)end
function f.aimText()local c,q=f.s,f.chapter()if not c or not q then return nil end
if c.ended then return d(false,'The story is over.')end
if c.pend then return d(false,'Waits for your decision')end
return aH(q.aim)
end
local function cv()local n=0;for z,q in ipairs(ag.contacts)do if(q.trust or 0)>=55 then n=n+1 end end;return n end
local aY={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local G=0;for z,j in ipairs(X.allProps())do G=E(G,j[2].cond)end;return G,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return E(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local G=0;for z,B in pairs(a.crafts or{})do G=E(G,B)end;return G,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return cv(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#ag.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local G=0;for z,ah in ipairs(b.Biz and b.Biz.firms or{})do if not ah.illegal then G=E(G,ah.level or 1)end end;return G,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}f.GOALS=aY
function f.goalTitle()local ai=aY[f.goal];return ai and u(ai[1])or nil end
function f.goalProgress(r)local ai=aY[r or f.goal];if not ai then return 0,1 end;return ai[3](b.person)end
local function cd(a,ab)if f.goal==0 or f.goalDone then return end
local i,G=f.goalProgress()if i>=G then
f.goalDone=true
y(a,25)local bQ=d(false,'Life goal reached: ')..f.goalTitle()..'!'b.log(d(false,'Goal'),bQ)if ab then ab.stopReason=bQ end
end
end
function f.epitaphLine()
local A={}if f.goal>0 then A[#A+1]=d(false,'Goal "')..f.goalTitle()..(f.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if f.s and f.s.ended then A[#A+1]=d(false,'story "')..u(f.def().t)..d(false,'" lived to the end')end
return#A>0 and(table.concat(A,', ')..'.')or nil
end
local function bL(e)local J=b.Jobs and b.Jobs.current;return J and J.cid==e and J or nil end
local function aK(e,n)for z,q in ipairs(ag.contacts)do if q.cid==e then q.trust=P((q.trust or 20)+n,0,100)end end end
local bA={{false,'I see'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not U(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,l)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;I.gainCraft(a,12,6);aK(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=E(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not U(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,l)local J=bL(l.cid);aK(l.cid,10)if J then J.shiftsDone=0;if b.rollHero(100)<=60 and(J.raises or 0)<3 then J.basePay=(J.basePay or J.weeklyPay)+3;J.raises=(J.raises or 0)+1;J.weeklyPay=b.Jobs.effectivePay(a,J.basePay,J.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=E(0,a.energy-15);aK(l.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=P((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;I.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,l)if not U(a,4)then return false end;y(a,18);aK(l.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;I.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,l)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;aK(l.cid,8);N(l.cid,12);l.left=E(1,l.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={bA}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={bA}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if I.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if I.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,l)if not U(a,5)then return false end;aK(l.cid,6);N(l.cid,6)end}}},
}s.KINDS=O
local function az(l,e)if l.cid==e then return true end
local m=k.Cities()[e or 0]return l.co~=nil and m~=nil and m.country==l.co
end
local function bY(e,aj,cb)local t=cb or 0
for z,l in ipairs(s.list)do
local p=O[l.k]
if p and p[aj]and az(l,e)then t=t+p[aj]end
end
return t
end
function s.illnessRisk(e)return e and bY(e,'ill')or 0 end
function s.foodExtra()local e=k.S(b.hero);return e and V(2,bY(e,'food'))or 0 end
function s.priceMult(m,cB)
local v=1
for z,l in ipairs(s.list)do
if az(l,m.id or 0)then
local p=O[l.k]if p.price then v=v*p.price end
if p.food and cB==1 then v=v*1.5 end
end
end
return v
end
function s.bizMult(ah)local v=1
for z,l in ipairs(s.list)do if O[l.k].biz and az(l,ah.cid)then v=v*O[l.k].biz end end
return v
end
function s.here(e)local A={}for z,l in ipairs(s.list)do if az(l,e)then A[#A+1]=l end end
return A
end
function s.title(l)return u(O[l.k].t)end
function s.effect(l)return u(O[l.k].e)end
local function ce(m,w)
local e,aG=m.id or 0,0
local i={care=0,clean=0,safe=0}for z,v in ipairs(f.mods)do
if v.cid==e then
local p=(v.total or 0)==0 and 1 or E(0,v.left)/v.total
for t in pairs(i)do i[t]=i[t]+(v[t]or 0)*p end
aG=aG+(v.econ or 0)*p
end
end
for z,l in ipairs(s.list)do
if az(l,e)then
local p=O[l.k]for t in pairs(i)do i[t]=i[t]+(p[t]or 0)end
aG=aG+(p.econ or 0)end
end
for t,B in pairs(i)do if B~=0 then w[t]=P(ao((w[t]or 5)+B),1,10)end end
m.econMod=aG~=0 and ao(aG)or nil
end
function s.spawn(T,e)
local p=O[T]local m=k.Cities()[e]local l={k=T,cid=not p.land and e or nil,co=p.land and m.country or nil,left=p.weeks}s.list[#s.list+1]=l
if T=='war'and b.Past then b.Past.warStart(l)end
local cF=not(b.jailed and b.jailed())and(k.S(b.hero)==e or(p.land and k.C(b.hero)==m.country))
local aW=p.land and k.title(k.Countries()[m.country])or k.title(m)b.log(d(false,'Event'),u(p.t)..' · '..aW..'.')s.news=u(p.t)..': '..aW
if cF then s.pending=l;l.seen=e end
aa.refresh()return l
end
local function cL()
local e=k.S(b.hero)local a0=k.Cities()if not e or a0[e].ghost or b.rollHero(100)<=30 then
for z=1,12 do local t=b.rollHero(#a0);if not a0[t].ghost then e=t;break end end
end
if not e then return end
local m=a0[e]local W={'epidemic','building','fair','fair','harvest'}
if bL(e)and m.class>=2 then W[#W+1]='strike';W[#W+1]='strike'end
local b0=false
for w=1,6 do local bS=k.near(m.cells[1],w);if bS and k.W(bS)~=nil then b0=true end end
if b0 then W[#W+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(m.country,12)then W={'war'}end
if#W>1 and b.rollHero(4)==1 then W[#W+1]='crisis';W[#W+1]='boom'end
for z=1,4 do
local T=W[b.rollHero(#W)]local bG=T==s.last
for z,l in ipairs(s.list)do if az(l,e)and(l.k==T or(O[T].land and O[l.k].land))then bG=true end end
if not bG then s.last=T;s.spawn(T,e);return end
end
end
local function bz(a,ab)local a_=false
for r=#s.list,1,-1 do
local l=s.list[r]l.left=l.left-1
if l.left<=0 then
table.remove(s.list,r);a_=true
if l.k=='war'and b.Past then b.Past.warEnd(l)end
if az(l,k.S(b.hero))then b.log(d(false,'Event'),u(O[l.k].t)..d(false,': it is over.'))end
end
end
for r=#f.mods,1,-1 do
local v=f.mods[r]if(v.total or 0)>0 then
v.left=v.left-1
if v.left%8==0 then a_=true end
if v.left<=0 then table.remove(f.mods,r);a_=true end
end
end
if a_ then aa.refresh()end
if a.alive and(b.elapsed or 0)>=s.next and not s.pending and not b.noEvents then
s.next=(b.elapsed or 0)+18+b.rollHero(24)cL()if s.pending and ab then ab.stopReason=u(O[s.pending.k].t)..'.'end
end
cd(a,ab)end
function f.pickTown(_)local C=ar[b.originPick or 1]if not C then return nil end
if C.native and not C.pick then return _[b.rollHero(#_)],true end
if C.foreign then
local bK=b.person and b.person.home
for z=1,20 do
local q=_[b.rollHero(#_)]
if not bK or k.Cities()[q].country~=(k.Cities()[bK]or{}).country then return q,false end
end
end
return C.pick and C.pick(_)or nil,C.native
end
function f.begin(a,e)local C=ar[b.originPick or 1]or ar[1]f.origin=b.originPick or 1
if C.foreign and a.home==e then
for L,m in ipairs(k.Cities())do if not m.ghost and m.country~=k.Cities()[e].country then a.home=L;break end end
end
if b.Past then b.Past.compose(a,e,C.id)end
if C.go then C.go(a,e)end
if b.Past and b.Past.noDad(C.id)then a.noDad=true end
X.syncHousing()if#f.mods>0 then aa.refresh()end
local bd=I.age(a)local cO=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[C.id]and a.startCid==a.home
if cO then b.Jobs.begin(a,e,(bd<20 and 45 or bd<25 and 70 or bd<62 and 90 or 45)-(C.id~='plain'and 25 or 0))end
if not b.noStory then f.start(C.story,e)end
end
local function cm()b.header(d(false,'Fate'))b.text(16,66,d(false,'How does this life begin? Tap a line.'),448,18)local i,G=b.pager(662,#ar,7)for p=i,G do
local C=ar[p]local h=96+(p-i)*80
local bT=(b.originPick or 1)==p
b.card(8,h,464,74,function()b.originPick=p end)if bT then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(bT and'● 'or'')..u(C.t),440,21)b.text(20,h+42,u(C.d),440,17)end
b.btn(8,722,148,66,d(false,'Back'),b.back)
b.btn(164,722,308,66,d(false,'Start this life'),function()F.mods.ui_shell.startLife()end)end
local function cp()local c,q=f.s,f.chapter()if not c or not c.pend or not q then f.pending=false;b.screen=k.S(b.hero)and'place'or'map';return end
b.header(u(f.def().t),d(false,'chapter ')..c.ch..d(false,' of ')..#f.def())local h=92
if c.ch==1 and b.Past then
local z,b1=b.Past.ruinText(c.home or c.cid)if b1 then h=b.wrap(b1,h,444,28)+14 end
end
h=b.wrap(aH(q.x),h,444,30)+24
for p,C in ipairs(q.o)do
b.btn(8,h,464,68,u(C[1]),function()if f.choose(p)then b.screen=k.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#q.o==1)and q.done then
b.btn(8,h+10,464,54,d(false,'Put the story aside'),function()c.off=true;f.pending=false;b.screen=k.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d(false,'Live without a story'),function()c.off=true;f.pending=false;c.pend=false;b.screen=k.S(b.hero)and'place'or'map'end)end
end
local function ck()local a=b.person
local c,q=f.s,f.chapter()
b.header(d(false,'Story and goal'),f.originTitle())local h=76
if c and q then
b.bold(16,h,u(f.def().t),448,22)h=b.wrap(aH(q.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d(false,'Now: ')..f.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d(false,'Return to the story'),function()c.off=false;if c.pend then f.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bf=c.cid and not R(c.cid)and q.aim and u(q.aim):find('{c}',1,true)
if bf then
b.btn(8,h,228,56,d(false,'Show on the map'),function()b.sel=k.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bf and 244 or 8,h,bf and 228 or 464,56,d(false,'Put it aside'),function()c.off=true end)
h=h+64
end
end
for z,bZ in ipairs(f.traitLines(a))do
if h<520 then
b.bold(16,h+4,bZ[1],448,19)h=b.wrap(bZ[2],h+30,444,22)+6
end
end
if f.goal>0 then
local i,G=f.goalProgress()b.bold(16,h+8,d(false,'Life goal: ')..f.goalTitle()..(f.goalDone and d(false,' · reached')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*P(i/G,0,1)),14)b.text(354,h+38,b.num(Z(i))..' / '..b.num(G),110,18)h=h+68
end
b.btn(8,V(620,h+6),464,56,f.goal>0 and d(false,'Change the goal')or d(false,'Choose a life goal'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cl()b.header(d(false,'Life goal'),d(false,'It is remembered at the end'))for r,ai in ipairs(aY)do
local h=70+(r-1)*61
local i,G=f.goalProgress(r)b.card(8,h,464,57,function()f.goal,f.goalDone=r,false;b.dirty=true;b.screen='fate'end)
if f.goal==r then b.box(11,h+3,458,51)end
b.bold(20,h+7,u(ai[1]),320,20)b.text(20,h+32,u(ai[2]),320,17)b.text(346,h+18,b.num(Z(i))..' / '..b.num(G),118,18,true)end
b.bottom(b.go('fate'))end
local function cr()local l=s.pending
if not l then b.screen=k.S(b.hero)and'place'or'map';return end
local p=O[l.k]local e=l.cid or l.seen or k.S(b.hero)or 1
local m=k.Cities()[e]b.header(u(p.t),l.co and k.title(k.Countries()[l.co])or k.title(m))local h=b.wrap((u(p.x):gsub('{c}',k.title(m))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(u(p.e),h+12,444,26)+20
for z,C in ipairs(p.o)do
b.btn(8,h,464,68,u(C[1]),function()local cj=F.tx(function()if C[2]and C[2](b.person,{cid=e,left=l.left})==false then return false end
s.pending=nil
return true
end)if cj then
local ae=b.Week and b.Week.lastReport
b.screen=ae and not ae.seen and'week_report'or(k.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aw()f.s,f.pending,f.goal,f.goalDone,f.mods,f.origin=nil,false,0,false,{},1
s.list,s.pending,s.next,s.news,s.last={},nil,25,nil,nil
end
F.reg('story',{pickTown=f.pickTown,
begin=f.begin,city_mod=ce,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=P((a.stress or 0)+2,0,100)end
f.check()end,week_end=bz,reset=aw,extra=function()return{o=f.origin,s=f.s,g=f.goal,gd=f.goalDone,m=f.mods,e=s.list,n=s.next,w=s.news,l=s.last,p=s.pending and s.pending.k,ps=s.pending and s.pending.seen}
end,setExtra=function(t)aw()f.origin,f.s,f.goal,f.goalDone=t.o or 1,t.s,t.g or 0,t.gd or false
f.mods,s.list,s.next,s.news,s.last=t.m or{},t.e or{},t.n or(b.elapsed or 0)+25,t.w,t.l
if not ar[f.origin]then f.origin=1 end
if f.s and not aO[f.s.id]then f.s=nil end
for r=#s.list,1,-1 do if not O[s.list[r].k]then table.remove(s.list,r)end end
for z,l in ipairs(s.list)do if l.k==t.p then s.pending=l;l.seen=t.ps end end
f.pending=(f.s and f.s.pend and not f.s.off)or false
end,deal_cards=function(at)local c=f.s
if c and not c.ended and not c.off then
at[#at+1]={u(f.def().t)..': '..f.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if f.goal>0 then
local i,G=f.goalProgress()at[#at+1]={d(false,'Goal: ')..f.goalTitle()..' · '..(f.goalDone and d(false,'reached')or(b.num(Z(i))..' / '..b.num(G))),b.go('fate')}
else
at[#at+1]={d(false,'No life goal chosen'),b.go('goals')}end
for z,l in ipairs(s.here(k.S(b.hero)or 0))do
at[#at+1]={u(O[l.k].t)..d(false,': ')..l.left..d(false,' wk left'),function()b.err=u(O[l.k].e)end}
end
end,screens={origin=cm,story=cp,fate=ck,goals=cl,world_event=cr},})
end
do
local b=F.V
local Z,V,E,ao,P=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local d,aT=b.L,b.roll
local k,aa,ag,I=b.World,b.Civic,b.Know,b.Hero
local o={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local b3=6
local function S(n)o.rng=(o.rng*16807+11)%100003
return 1+Z(o.rng/7)%n
end
local function u(B)return B and d(B[1],B[2])or''end
local function bO(ch)local z,v,h=b.future(ch or 0);return h*12+v end
local b4={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function aR(n)return u(b4[(n-1)%12+1])..' '..Z((n-1)/12)end
local bB={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function bU()return u(bB[aT((k.C(b.hero)or 1)*13,5,#bB)])end
local b8={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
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
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local b7={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local aN={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local bb={b8,{},b7,aN}local aL={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function bk(e)local aA
for z,q in ipairs(ag.contacts)do if(not e or q.cid==e)and(not aA or(q.trust or 0)>(aA.trust or 0))then aA=q end end
return aA
end
local b5={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function be(a,x,e)local A={}local function aF(c)A[#A+1]=c end
if not x then return''end
if x.cash then
local w=E(-(a.cash or 0),x.cash);a.cash=a.cash+w
if w~=0 then aF((w>0 and'+$'or'-$')..math.abs(w))end
end
for z,n in ipairs(b5)do
local p=n[1]if x[p]then
local aV=a[p]or 0
local aU=p=='health'and I.healthCap(a)or 100
a[p]=x[p]>0 and E(aV,V(aU,aV+x[p]))or V(aV,E((p=='health'or p=='satiety')and 15 or 0,aV+x[p]))
local w=ao(a[p]-aV)if w~=0 then aF(d(n[2],n[3])..(w>0 and' +'or' ')..w)end
end
end
if x.rations then a.rations=(a.rations or 0)+x.rations;aF(d(false,'ration +')..x.rations)end
if x.meds then a.meds=(a.meds or 0)+x.meds;aF(d(false,'medicine +')..x.meds)end
if x.craft then I.gainCraft(a,x.craft[1],x.craft[2]);aF(I.craftName(x.craft[1])..' +'..x.craft[2])end
if x.trust then
local q=bk(e)if q then q.trust=P((q.trust or 0)+x.trust,0,100);aF(q.name..d(false,': trust ')..(x.trust>0 and'+'or'')..x.trust)end
end
return#A>0 and' ('..table.concat(A,', ')..')'or''end
local function a1()local m=k.city(b.hero)return bO(m and(m.class>=3 and 0 or m.class==2 and-1 or-4)or-4)end
local function bl(n)for z,K in ipairs(o.issues)do if K.n==n then return K end end end
local function bn(cM,n,cG)local al=k.Cities()for r=0,30 do
local t=aT(cM+r*7,n,#al)if not al[t].ghost and t~=cG then return t end
end
return k.S(b.hero)or 1
end
local function br(aJ,n,cf,A)local W,Q=bb[aJ],{}local h=Z((n-1)/12)for r,i in ipairs(W)do if h>=(i[3]or 0)and h<=(i[4]or 9999)then Q[#Q+1]=r end end
for J=1,cf do
local r=Q[(aT(aJ*91,17,#Q)+n*3+J*1)%#Q+1]local i=bn(n*11+aJ*5+J,3)A[#A+1]={aJ,'T',r,i,bn(n*13+aJ*7+J,9,i),1+aT(n*5+J,aJ,8)}end
end
local function bH(n)local e=k.S(b.hero)or 1
local i={}local af=b.Events
local aB=0
if af then
for z,l in ipairs(af.list)do
if aB<2 then i[#i+1]={1,'E',l.k,l.cid or 0,l.co or 0,l.left};aB=aB+1 end
end
local ac=o.plan
if ac and ac.day>(b.elapsed or 0)and aB<2 then i[#i+1]={1,'F',ac.k,ac.cid};aB=aB+1 end
end
br(1,n,3-aB,i)local as=b.Politics
local am=3
if as then
if as.mayorCid>0 then i[#i+1]={3,'H',1,as.mayorCid,ao(as.approval[as.mayorCid]or 55)};am=am-1
elseif as.getFame(e)>=40 then i[#i+1]={3,'H',2,e,as.getFame(e)};am=am-1
else i[#i+1]={3,'M',e,ao(as.approval[e]or(k.Cities()[e].support)or 56)};am=am-1 end
end
br(3,n,am,i)br(4,n,2,i)return i
end
local function ca(i,e,bI)local bX=d(false,'newspaper')local bN=b.Jobs and b.Jobs.findRegionalLeads(e,nil)or{}for r=1,V(5,#bN)do
local au=bN[r]i[#i+1]={2,'J',au.cid,au.sample.title,au.sample.weeklyPay,au.count,au.distKm}
ag.record(au.cid,'jobs',au.sample.title..' $'..au.sample.weeklyPay..d(false,'/wk'),bX,true,bI)end
local cz,cA=k.xy(b.hero)local bg,bh
for L,m in ipairs(k.Cities())do
if not m.ghost and aa.econState(m).id=='decline'then
local t,h=k.xy(m.cells[1]);local w=math.abs(t-cz)+math.abs(h-cA)
if not bh or w<bh then bg,bh=L,w end
end
end
if bg then i[#i+1]={2,'D',bg}end
local bw=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bw[1]then ag.record(bw[1].cid,'edu',d(false,'University open ($')..bw[1].crs.fee..')',bX,true,bI)end
end
function o.buy()local e,m,a=k.S(b.hero),k.city(b.hero),b.person
if not e or not m or m.ghost then return false,d(false,'There is no stand here.')end
local n=a1()if bl(n)then o.view=n;return true end
if a.cash<1 then return false,d(false,'You need $1.')end
return F.tx(function()a.cash=a.cash-1
local K={n=n,a=bH(n),ad=(aT(7,3,#aL)+n)%#aL+1,c=e}ca(K.a,e,b.elapsed or 0)o.issues[#o.issues+1]=K
table.sort(o.issues,function(t,h)return t.n<h.n end)while#o.issues>b3 do table.remove(o.issues,1)end
o.view=n
return true
end)end
local function aZ(j)local al=k.Cities()local function av(L)return al[L]and k.title(al[L])or'?'end
local function bm(L)return k.title(k.Countries()[L])end
local T=j[2]if T=='T'then
local K=bb[j[1]][j[3]]if not K then return'?',''end
local a7=al[j[4]]local a4=a7 and a7.country or 1
local bp=al[j[5]]and al[j[5]].country or a4
if bp==a4 and#k.Countries()>1 then bp=a4%#k.Countries()+1 end
local cJ={a=av(j[4]),b=av(j[5]),m=a7 and aa.mayor(a7)or'?',n=tostring(j[6]),l=bm(a4),k=bm(bp)}
local function aH(B)return(u(B):gsub('{(%a)}',cJ))end
return aH(K[1]),aH(K[2])elseif T=='E'or T=='F'then
local p=b.Events.KINDS[j[3]]if not p then return'?',''end
local aW=(j[4]or 0)>0 and av(j[4])or(j[5]or 0)>0 and bm(j[5])or'?'if T=='E'then return u(p.t)..' · '..aW,u(p.e)..d(false,' Weeks to go: ')..j[6]..'.',(j[4]or 0)>0 and j[4]or nil end
return d(false,'Expected: ')..u(p.t)..' · '..aW,d(false,'Our man on the spot is sure it starts within weeks. ')..u(p.e),j[4]elseif T=='J'then
return av(j[3])..' · $'..j[5]..d(false,'/wk'),j[4]..d(false,'. Openings: ')..j[6]..d(false,', about ')..j[7]..d(false,' km away.'),j[3]
elseif T=='D'then
return av(j[3])..d(false,' is losing jobs'),d(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif T=='M'then
local m=al[j[3]]local c=j[4]return d(false,'Mayor: ')..(m and aa.mayor(m)or'?'),av(j[3])..d(false,': about ')..P(ao(c/10),1,9)..d(false,' in 10 are satisfied. ')..(c>=60 and d(false,'Hard to unseat.')or c>=45 and d(false,'An election could go either way.')or d(false,'People are waiting for a challenger.'))
elseif T=='H'then
local a=b.person
if j[3]==1 then
return d(false,'What they say of the mayor'),a.name..', '..av(j[4])..d(false,': support ')..j[5]..d(false,' of 100. ')..(j[5]>=55 and d(false,'The editors offer careful praise.')or d(false,'The editors print angry letters.'))
end
return d(false,'The person everyone talks about'),a.name..d(false,' is on everyone\'s lips. ')..av(j[4])..d(false,': will this be the next candidate for mayor?')
end
return'?',''end
local a9={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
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
}local function cC(a)local e,m=k.S(b.hero),k.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
c[({'winter','spring','summer','autumn'})[Z(b.current()%12/3)+1]]=true
if not m or m.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(e)then c.modern=true elseif m.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[m.class>=3 and'city'or'small']=true
local J=b.Jobs and b.Jobs.current
if J and J.cid==e and b.weekday()<=5 then c.job=true end
local aM=b.Items
if aM and(aM.lease and(aM.lease.cid==nil or aM.lease.cid==e)or aM.ownedHome[e])then c.home=true elseif not a.tent then c.street=true end
local ah=bk(e)if ah and(ah.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then c.firm=true end
if b.Politics and b.Politics.mayorCid==e then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,e
end
function o.happen(a,ab,cu)
local cQ,e=cC(a)local r=cu
if not r then
local aC={}for p,H in ipairs(a9)do
local Q=not(H[3].cash and H[3].cash<0 and a.cash<-H[3].cash)if(a.illness or 0)>=2 and(H[3].energy or 0)<0 then Q=false end
for D in H[1]:gmatch('%a+')do if not cQ[D]then Q=false end end
for z,ae in ipairs(o.recent)do if ae==p then Q=false end end
if Q then
aC[#aC+1]=p
if H[1]~='town'then aC[#aC+1]=p end
end
end
if#aC==0 then return end
r=aC[S(#aC)]end
local H=a9[r]o.recent[#o.recent+1]=r
if#o.recent>16 then table.remove(o.recent,1)end
local ah=bk(e)local J=b.Jobs and b.Jobs.current
local m=k.Cities()[e or 0]local ax=u(H[2]):gsub('{(%a)}',{f=ah and ah.name or'?',c=m and k.title(m)or'?',w=J and J.employer or d(false,'Work')})ax=ax..be(a,H[3],e)b.log(d(false,'Incident'),ax)
if ab then ab.diary=ax end
return ax
end
local function cg(a,ab)if not a.alive then return end
local n=bO(0)if n~=o.mon then
if o.mon==0 then o.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
o.mon=n
if not o.plan and not b.noEvents and S(2)==1 then
local bM={'fair','building','fair','flood','epidemic'}local q=S(3)>1 and k.S(b.hero)or bn(n,21)if k.Cities()[q]and not k.Cities()[q].ghost then o.plan={k=bM[S(#bM)],cid=q,day=(b.elapsed or 0)+12+S(14)}end
end
end
o.gap=o.gap-1
if o.gap<=0 and S(4)==1 then o.gap=3;o.happen(a,ab)end
end
local function bz(a,ab)local ac,af=o.plan,b.Events
if not ac or not af or not a.alive or(b.elapsed or 0)<ac.day or af.pending then return end
o.plan=nil
if b.noEvents or k.Cities()[ac.cid].ghost then return end
for z,l in ipairs(af.list)do if l.k==ac.k and l.cid==ac.cid then return end end
af.spawn(ac.k,ac.cid)if af.pending and ab then ab.stopReason=af.title(af.pending)..'.'end
end
local function cn()local e=k.S(b.hero)local n=a1()local K=bl(o.view or n)
local bF=b.go(e and'place'or'map')if not K then
o.view=nil
b.header(bU(),d(false,'Comes out once a month'))b.tabCount=nil
b.bold(16,166,aR(n),448,26)local h=210
if e then
h=b.wrap(d(false,'On the front page: ')..'«'..aZ(bH(n)[1])..'».',h,444,26)+10
h=b.wrap(d(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),h,444,26)+16
b.btn(8,h,464,66,d(false,'Buy this issue for $1'),function()local Q,v=o.buy();b.err=not Q and v or nil;b.filter=1
end)h=h+80
else h=b.wrap(d(false,'No papers are sold out here.'),h,444,26)+10 end
if#o.issues>0 then
b.btn(8,h,464,58,d(false,'Reread the last issue'),function()o.view=o.issues[#o.issues].n;b.filter=1 end)end
b.bottom(bF)return
end
b.header(bU(),aR(K.n))b.tabs({d(false,'World'),d(false,'Jobs'),d(false,'Politics'),d(false,'Oddities')})
local h=214
for z,j in ipairs(K.a)do
if j[1]==b.filter then
local cS,cc,aI=aZ(j)b.bold(16,h,cS,448,20)h=b.wrap(cc,h+28,aI and aI~=e and 310 or 444,23,4)if aI and aI~=e and k.Cities()[aI]then
b.btn(340,h-48,132,46,d(false,'Route'),function()b.sel=k.Cities()[aI].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local Y=aL[K.ad]b.bold(16,h,d(false,'Small ad'),448,18)h=b.wrap(u(Y[1]),h+26,444,23)+6
if K.done then b.text(16,h,d(false,'You have already answered.'),448,18)elseif K.n~=n or not e then b.text(16,h,d(false,'This ad is out of date.'),448,18)
else
b.btn(8,h,464,58,u(Y[2]),function()local a=b.person
if a.energy<Y[4]+5 then b.err=d(false,'Not enough energy.');return end
if(Y[5].cash or 0)<0 and a.cash<-Y[5].cash then b.err=d(false,'Not enough money.');return end
F.tx(function()
if not b.Week.spend(Y[3])then return false end
a.energy=a.energy-Y[4];K.done=true
local aQ=not Y[7]or S(100)<=60
local x=aQ and Y[5]or{cash=(Y[5].cash or 0)<0 and Y[5].cash or nil}local c=(Y[6]and u(aQ and Y[6]or Y[7])or d(false,'Done.'))..be(a,x,e)
b.log(d(false,'Small ad'),u(Y[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d(false,'Nobody is hiring now.'),h,444,26)end
local R
for r,t in ipairs(o.issues)do if t==K then R=r end end
if R>1 then b.btn(8,704,228,46,'‹ '..aR(o.issues[R-1].n),function()o.view=o.issues[R-1].n end)end
if R<#o.issues then b.btn(244,704,228,46,aR(o.issues[R+1].n)..' ›',function()o.view=o.issues[R+1].n end)elseif K.n<n and e then b.btn(244,704,228,46,d(false,'New issue ›'),function()o.view=n end)end
b.bottom(bF)
end
function o.fresh()return k.S(b.hero)~=nil and not bl(a1())end
o.monthName,o.headline=aR,function(K)return(aZ(K.a[1]))end
o.DAILY,o.POOLS,o.ADS,o.article,o.current=a9,bb,aL,aZ,a1
b.Press=o
local function aw()o.issues,o.view,o.mon,o.plan,o.gap,o.recent={},nil,0,nil,3,{}end
o.fx=be
F.reg('press',{reset=aw,day_step=cg,week_end=bz,extra=function()return{i=o.issues,m=o.mon,p=o.plan,g=o.gap,r=o.recent,s=o.rng}end,
setExtra=function(t)aw()o.issues,o.mon,o.plan,o.gap,o.recent=t.i or{},t.m or 0,t.p,t.g or 3,t.r or{}o.rng=t.s or o.rng
for r=#o.issues,1,-1 do local K=o.issues[r];if type(K)~='table'or not K.a or not aL[K.ad or 0]then table.remove(o.issues,r)end end
end,screens={press=cn},})
end
do
local b=F.V
local Z,V,E,ao,P=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local d=b.L
local k,ag,I=b.World,b.Know,b.Hero
local g={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=g
function g.dice(n)g.rng=(g.rng*16807+13)%100019
return 1+Z(g.rng/7)%n
end
local S=g.dice
local function u(B)return B and d(B[1],B[2])or''end
local aN={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function g.cases(bR,cs)
local n=bR:match('^%S+')or bR
if not b.ru or aN[n]then return aN[n]or n,aN[n]or n end
local c=n:match('^(.*)а$')if c then
local cy=not(c:match('г$')or c:match('к$')or c:match('х$')or c:match('ж$')or c:match('ш$')or c:match('ч$')or c:match('щ$'))return c..(cy and'ы'or'и'),c..'у'
end
c=n:match('^(.*)я$')if c then return c..'и',c..'ю'end
if cs then return n,n end
c=n:match('^(.*)й$')or n:match('^(.*)ь$')if c then return c..'я',c..'я'end
return n..'а',n..'а'end
function g.say(B,i)i=i or{}local m=k.Cities()[i.c or k.S(b.hero)or 0]local cx,b9=g.cases(tostring(i.n or''),i.f)
local c=u(B):gsub('{n}',tostring(i.n or'')):gsub('{g}',cx):gsub('{v}',b9):gsub('{c}',m and k.title(m)or'?'):gsub('{m}',tostring(i.m or''))for z,p in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do c=c:gsub('([%a\128-\255,] )'..p..'%f[^%w\128-\255]',function(G)return G..b.lower(p)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function g.add(ci)for p,w in pairs(ci)do g.defs[p]=w end end
function g.push(p,i)local w=g.defs[p]if not w or(b.noEvents and not w.must)then return false end
if b.jailed and b.jailed()and not w.jail and not w.must then return false end
for z,j in ipairs(g.q)do if j.k==p then return false end end
g.q[#g.q+1]={k=p,a=i or{}}b.dirty=true
return true
end
function g.fx(a,x,i)local A=b.Press and b.Press.fx(a,x,k.S(b.hero))or''
for p,ct in pairs(g.ext)do
if x[p]then local c=ct(a,x[p],i);if c then A=A..' '..c end end
end
return A
end
g.ext.tr=function(z,B,i)for z,q in ipairs(ag.contacts)do
if q.name==i.n then
q.trust=P((q.trust or 14)+B,0,100)return q.name..d(false,': trust ')..(B>0 and'+'or'')..B..'.'
end
end
end
g.ext.fame=function(z,B)local q=k.S(b.hero);if q and b.Politics then b.Politics.addFame(q,B);return d(false,'Fame ')..(B>0 and'+'or'')..B..'.'end end
g.ext.rec=function(a)a.hasRec=true;return d(false,'You have a recommendation.')end
function g.options(j)local w=g.defs[j.k]return type(w.o)=='function'and w.o(b.person,j.a)or w.o
end
function g.choose(r)local j,a=g.q[1],b.person
if not j or j.r then return false end
local C=g.options(j)[r]if not C then return false end
local x=C[2]
if type(x)=='table'and(x.cash or 0)<0 and a.cash<-x.cash then
b.err=d(false,'Not enough money: ')..b.dollars(-x.cash);return false
end
return F.tx(function()local a8=''if type(x)=='function'then
local ae=x(a,j.a)if ae==false then return false end
a8=type(ae)=='string'and ae or''elseif x then a8=g.fx(a,x,j.a)end
local w=g.defs[j.k]local a6=C[3]and g.say(C[3],j.a)or''if b.Odds then b.Odds.xp(1)end
j.r=a6..(a6~=''and a8~=''and'\n'or'')..a8
if j.r==''then j.r=d(false,'So it was done.')end
if not w.quiet then b.log(g.say(w.t,j.a),g.say(C[1],j.a)..(a6~=''and'. '..a6 or'.'))end
return true
end)end
function g.close()F.tx(function()table.remove(g.q,1)end)if g.q[1]then b.screen='scene';return end
local ae=b.Week and b.Week.lastReport
b.screen=ae and not ae.seen and'week_report'or(k.S(b.hero)and'place'or'map')end
local function co()local j=g.q[1]if not j or not g.defs[j.k]then g.q={};b.screen=k.S(b.hero)and'place'or'map';return end
local w=g.defs[j.k]b.header(g.say(w.t,j.a))
local aX=j.a.n and j.a.n~=''and not w.thing and type(j.a.n)=='string'and j.a.f~=nil
local a3=aX and j.a.k and b.Family and b.Family.kids[j.a.k]local function bJ(bP)b.card(8,68,116,124)if type(a3)=='table'and a3.n==j.a.n then b.Face.draw(13,74,1.06,b.Face.kid(a3),b.Family.kidAge(a3),bP)else b.Face.who(13,74,1.06,{name=j.a.n,cid=j.a.c,fem=j.a.f and true or false},bP)end
end
if j.r then
local h=aX and E(204,b.wrapAt(j.r,136,76,332,27))+24 or b.wrap(j.r,100,444,30)+24
if aX then bJ(1)end
b.btn(8,E(h,300),464,70,d(false,'Go on'),g.close)return
end
local h=aX and E(200,b.wrapAt(g.say(w.x,j.a),136,76,332,27))or b.wrap(g.say(w.x,j.a),92,444,29)
if aX then bJ()end
if w.more then local v=w.more[(b.year+#j.k)%#w.more+1];h=b.wrap(g.say(v,j.a),h+8,444,27)end
h=h+20
for r,C in ipairs(g.options(j))do
b.btn(8,h,464,66,g.say(C[1],j.a),function()g.choose(r)end)h=h+75
end
end
local ba={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}g.add({newyear={t={false,'New Year'},x={false,'{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
more={{false,'The town hall clock struck thirteen. Nobody objected.'},{false,'The snow came exactly at midnight, as if ordered.'},{false,'The children wished for a holiday until spring. So did the adults.'}},
o={{{false,'Set a table for the neighbours · $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{false,'There were not enough chairs, so people sat on crates. They left by noon.'}},
{{false,'Keep it quiet and look back'},{stress=-14,mood=5},{false,'You wrote down three things that went well. There were four.'}},{{false,'Deliver presents for pay'},{cash=7,energy=-18,mood=4},{false,'Twenty-six doors and twenty-six glasses of fruit punch.'}}}},
thaw={t={false,'Farewell to winter'},x={false,'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
more={{false,'The straw figure looks like the mayor. By chance, they say.'},{false,'The river ice cracked like a cannon and everyone cheered.'}},
o={{{false,'Climb the pole for the boots'},function(a,i)local Q=S(10)<=(a.stats[1]+a.stats[5]+1)/2
return g.fx(a,Q and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},i)..(Q and d(false,' The boots are yours! Too big, so you sold them at once.')or d(false,' You were a hand short of the boots. At least everyone saw.'))end},
{{false,'Eat pancakes while they last'},{satiety=40,mood=8},{false,'You lost count after seven.'}},{{false,'Make peace with people'},{trust=10,stress=-8},{false,'On this day people hurry to apologise first. You were in time.'}}}},
labour={t={false,'Labour Day'},x={false,'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
more={{false,'An old worker tells how they won the free Sunday. There used to be none.'},{false,'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'}},
o={{{false,'March in the front row'},{fame=6,mood=8,energy=-8},{false,'A photographer took your picture. You blinked.'}},{{false,'Plant trees with the neighbours'},{trust=8,energy=-12,mood=8,craft={8,2}},{false,'Ten lime trees. There will be shade for the grandchildren.'}},
{{false,'Sleep through it'},{energy=25,stress=-8},{false,'The best tribute to labour there is.'}}}},fires={t={false,'Night of bonfires'},x={false,'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
more={{false,'They say a fern flower brings riches. People mostly find nettles.'},{false,'Mist lies on the water, and voices from the other bank sound like yours.'}},
o={{{false,'Jump over the fire'},{mood=16,stress=-10,trust=5,energy=-6},{false,'Your sole smoked a little, but the flight was beautiful.'}},{{false,'Gather healing herbs'},{meds=1,health=3,energy=-8},{false,'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'}},
{{false,'Look for the fern flower'},function(a,i)local aQ=S(12)==1
return g.fx(a,aQ and{cash=25,mood=10}or{mood=5,energy=-8},i)..(aQ and d(false,' There was a purse under the fern. Nobody knows whose.')or d(false,' No flower. But you saw the sun come up.'))end}}},
fair={t={false,'Harvest fair'},x={false,'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
more={{false,'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'},{false,'A strongman lifts an anvil and asks people not to tell his mother.'}},
o={{{false,'Stock up for winter · $8'},{cash=-8,rations=5,mood=4},{false,'Flour, bacon, dried apples. The seller added a handful of nuts.'}},{{false,'Sell your own craft'},function(a,i)
local aU=0
for z,B in pairs(a.crafts or{})do aU=E(aU,B)end
local n=3+Z(aU/5)+S(4)return g.fx(a,{cash=n,energy=-16,fame=3},i)..d(false,' By evening the stall was empty.')end},{{false,'Bet $5 on the piglet race'},function(a,i)
if a.cash<5 then b.err=d(false,'You need $5.');return false end
local b2=S(5)<=2
return g.fx(a,{cash=b2 and 8 or-5,mood=8},i)..(b2 and d(false,' Yours came first. The others stopped to eat.')or d(false,' Yours ran to the trough and considered the job done.'))end}}},
memory={t={false,'Remembrance Day'},x={false,'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
more={{false,'One name was read twice: the grandson came late and had not heard.'},{false,'The wind put out all the candles but one. They lit the rest from it.'}},
o={{{false,'Read names with the others'},{trust=6,stress=-6,fame=3},{false,'The last name was the same as yours. You read it louder.'}},{{false,'Remember your own'},{stress=-10,mood=4},{false,'You stood in silence for a long time. It did not get easier, but steadier.'}},
{{false,'Give $5 to the widows'},{cash=-5,fame=8,mood=8},{false,'The box was made by a carpenter to whom nobody came back.'}}}},})function g.nextHoliday()local v,w=b.current(),b.day
for z,H in ipairs(ba)do if H[1]>v or(H[1]==v and H[2]>w)then return u(H[4])..', '..string.format('%02d.%02d',H[2],H[1])end end
return u(ba[1][4])..', 01.01'end
local aP={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}g.WORK=aP
function g.workNow(v)local A={}
v=v or b.current()local e=b.World.S(b.hero)local cE=e and b.modernTown(e)for r,D in ipairs(aP)do
if cE and(D[3][2]=='Cutting river ice'or D[3][2]=='Wood and coal round the yards')then
elseif(D[1]<=D[2]and v>=D[1]and v<=D[2])or(D[1]>D[2]and(v>=D[1]or v<=D[2]))then A[#A+1]=r end
end
return A
end
local b6={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function g.playWork(r)local D,a,p=aP[r],b.person,b6[r]if not p or not b.Gigs then return g.doWork(r)end
if g.workDay==b.elapsed or a.energy<D[5]+5 then return g.doWork(r)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(D[4]*60)then return false end
return F.tx(function()g.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=D[3],function(q,ap,ai)g.doWork(ai.w,ap);return g.workMsg end
return b.Hands.gig(p,{id='season',w=r,lv=1+r%2,back='season_work'})end)end
function g.doWork(r,ap)local D,a=aP[r],b.person
if not ap and g.workDay==b.elapsed then b.err=d(false,'Enough seasonal work for today.');return false end
if not ap and a.energy<D[5]+5 then b.err=d(false,'Not enough energy. Get some sleep.');return false end
if not ap and not b.Week.spend(D[4]*60)then return false end
return F.tx(function()g.workDay=b.elapsed
a.energy=E(0,a.energy-D[5])
local x,ax=D[6],D[7]if x=='fish'then
local n=ap or S(4)-1
x={rations=n>0 and n or nil,stress=-10,mood=n>0 and 5 or 2}ax=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[n]end
if ap and ap~=1 and x.cash then local bs={};for i,G in pairs(x)do bs[i]=G end;bs.cash=E(1,ao(x.cash*({0.5,1,1.3,1.7})[ap+1]));x=bs end
local c=u(ax)..' '..g.fx(a,x,{})if D[8]and S(100)<=D[8]then c=c..d(false,' You got hurt: ')..g.fx(a,{health=-7},{})end
a.satiety=E(0,a.satiety-D[4]*2)g.workMsg=c
return true
end)end
local bC={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function cq()if not k.S(b.hero)then b.screen='map';return end
local am=b.Week.minutesLeft()b.header(d(false,'Seasonal work'),u(bC[b.season]or bC[1])..d(false,' · free ')..E(0,Z(am/60))..d(false,' h'))local h=b.wrap(g.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for z,r in ipairs(g.workNow())do
local D=aP[r]b.card(8,h,464,62,function()g.playWork(r)end)b.bold(18,h+7,u(D[3]),440,20)local U=type(D[6])=='table'and((D[6].cash and' · $'..D[6].cash or'')..(D[6].rations and d(false,' · rations +')..D[6].rations or''))or d(false,' · a catch')
b.text(18,h+34,D[4]..d(false,' h · energy -')..D[5]..U..(D[8]and d(false,' · risky')or''),440,17)h=h+69
end
b.text(16,h+6,d(false,'Next holiday: ')..g.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local bc={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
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
}g.VIL=bc
local function bx(ad)return(b.seed%97+ad.cid*5+ad.slot)%#bc+1 end
g.vilOf=bx
for r,B in ipairs(bc)do
g.defs['v'..r..'a']={t=B[1],x=B[2],o=B[3]}g.defs['v'..r..'b']={t=B[1],x=B[4],o=B[5]}end
g.add({quarrel={t={false,'A quarrel'},x={false,'{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
more={{false,'It seems to be about a shovel you supposedly never returned.'},{false,'They say you laughed at {his|her} hat. The hat is indeed funny.'},{false,'The root of it is a birthday that you forgot.'}},
o={{{false,'Explain at once'},function(a,i)local Q=S(10)<=4+Z((a.stats[5]or 5)/2);if not Q then g.cold(i)end;return g.fx(a,Q and{tr=4,stress=2}or{tr=-12,stress=5},i)..(Q and d(false,' You laughed and shook hands.')or d(false,' It only got worse, one word after another.'))end},
{{false,'Pay back in kind'},function(a,i)g.cold(i);return g.fx(a,{tr=-20,stress=-3,mood=-4},i)end,{false,'A lot was said, and said well. Now it is quiet.'}},{{false,'Let it cool down'},function(a,i)g.cold(i);return g.fx(a,{tr=-7},i)end,{false,'Sometimes time is a friend too, though a slow one.'}}}},
peace={t={false,'Making up'},x={false,'{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
o={{{false,'Sit down and take an apple'},{tr=20,mood=10,stress=-10,satiety=5},{false,'The apples were sour. You ate them all.'}},{{false,'Accept, but remember'},{tr=8,stress=-3},{false,'A thin peace, but without splinters.'}}}},
})function g.cold(i)local c=i.key and g.vil[i.key];if c then c.q=b.elapsed or 0 end end
local function cT()local e,bo=k.S(b.hero),b.elapsed or 0
if not e or not b.Social or bo<g.vnext or b.noEvents then return end
local aS=b.Social.townPeople(e)
if#aS==0 then return end
local cw=S(#aS)for r=1,#aS do
local ad=aS[(cw+r)%#aS+1]local aj=e..':'..ad.slot
local c=g.vil[aj]or{s=0}local i={n=ad.name,f=ad.fem,c=e,key=aj}local aE
if c.q then aE=bo-c.q>=21 and'peace'or nil;if aE then c.q=nil end
elseif c.s==0 and ad.trust>=30 then aE='v'..bx(ad)..'a';c.s=1
elseif c.s==1 and ad.trust>=60 then aE='v'..bx(ad)..'b';c.s=2
elseif c.s>=1 and ad.trust>=45 and S(16)==1 then aE='quarrel'end
if aE and g.push(aE,i)then g.vil[aj]=c;g.vnext=bo+14+S(14);return end
end
end
local function aw()g.q,g.done,g.vil,g.vnext,g.workDay,g.workMsg={},{},{},20,-1,nil
g.rng=1+(b.seed or 1)%99991
end
F.reg('scenes',{reset=aw,day_step=function(a)g.workMsg=nil
if not k.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local w,v=b.future(1)for z,H in ipairs(ba)do if H[1]==v and H[2]==w then g.push(H[3],{c=k.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then cT()end end,extra=function()return{q=g.q,v=g.vil,n=g.vnext,w=g.workDay,r=g.rng}end,
setExtra=function(t)aw()g.q,g.vil,g.vnext,g.workDay,g.rng=t.q or{},t.v or{},t.n or(b.elapsed or 0)+7,t.w or-1,t.r or g.rng
for r=#g.q,1,-1 do local j=g.q[r];if type(j)~='table'or not g.defs[j.k or'']then table.remove(g.q,r)elseif not j.a then j.a={}end end
end,screens={scene=co,season_work=cq},})
end
