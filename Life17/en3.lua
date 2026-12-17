return function()
local n=L17
do
local b=n.V
local T,bb,R,D,ad,V=n.math.fl,n.math.abs,n.math.min,n.math.max,n.math.round,n.math.clamp
local f=b.L
local v,ab,aL,L,ac=b.World,b.Civic,b.Know,b.Hero,b.Items
local y={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local O={list={},pending=nil,next=25,news=nil}b.Story,b.Events=y,O
local ax
local function G(s)return s and f(s[1],s[2])or''end
local function ds(h)return(h.d and(h.d.care+h.d.clean+h.d.safe)or 10)+(h.class or 1)*6+(h.now or 0)*2 end
local function cx(aK,fP)local bn,cS
for x,aj in ipairs(aK)do
local d=fP(v.Cities()[aj],aj)if d and(not cS or d>cS)then bn,cS=aj,d end
end
return bn
end
local function ei(aK)return cx(aK,function(h)return h.class==1 and 100-ds(h)-(h.now or 0)*10 or nil end)end
local function dh(aK)return cx(aK,function(h)return ds(h)end)end
local function fI(aK)return cx(aK,function(h)return h.class>=2 and 100-ds(h)or nil end)end
local function ft(aK)return cx(aK,function(h)return(h.now or 0)*10-(h.d and h.d.clean or 5)end)end
local function a4(e,fB,ea)local o=v.Cities()[e]local f7,f8=v.xy(o.cells[1])local B={}for aj,h in ipairs(v.Cities())do
if aj~=e and not h.ghost and(not h.roadNet or h.roadNet==o.roadNet)and(not ea or ea(h))then
local cB,cC=v.xy(h.cells[1])B[#B+1]={aj,bb(f7-cB)+bb(f8-cC)}
end
end
table.sort(B,function(p,z)if p[2]==z[2]then return p[1]<z[1]end;return p[2]<z[2]end)local E=B[R(fB or 1,#B)]return E and E[1]or e
end
local function bl(e,A)A.cid=e;y.mods[#y.mods+1]=A;return A end
local function aw(di,cX,fL,e,dn)local o=aL.addContact(f(di,cX),fL,e,0);o.trust=dn;return o end
local function b7(fU,di,cX)b.log(fU,f(di,cX))end
local bk={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=ei,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
L.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=fI,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
bl(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);ab.economy()end
ac.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}L.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=dh,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;ac.bag[15]=1;a.stats[6]=R(10,a.stats[6]+1)end},{id='face',story='own_way',pick=dh,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=R(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=ft,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,e)a.cash=40;a.traits.deaf=true;L.gainCraft(a,7,26)
aw('Мастер Аким','Master Akim',f(false,'watchmaker, knows signs'),e,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=v.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=R(10,a.stats[1]+1);a.tent=true;a.rations=3
aw('Гриша Сиплый','Hoarse Gregory',f(false,'former cellmate'),e,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,e)a.cash,a.noKin=20,true
ac.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=R(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=R(10,a.stats[1]+1),R(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
L.gainCraft(a,6,16);L.gainCraft(a,4,8)aw('Боцман Рябой','Pockmarked Boatswain',f(false,'from your ship'),e,42)end},{id='outcast',story='will',native=true,pick=dh,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,D(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=R(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=R(10,a.stats[6]+2);a.mood=60;L.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=D(3,a.edu or 1);L.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=ei,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
L.gainCraft(a,8,24)ac.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=v.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}y.ORIGINS=bk
function y.originTitle(j)return G(bk[j or y.origin].t)end
local ci={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}y.TRAITS=ci
function y.traitLines(a)local B={}for x,c in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[c]and ci[c]then B[#B+1]={G(ci[c][1]),G(ci[c][2])}end
end
return B
end
function y.trustGain(a,g)if a.traits and((a.traits.deaf and not ac.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return D(1,T(g*0.6))end
return g
end
local function am(e)return v.S(b.hero)==e end
local function aF(a,g)
if a.cash<g then b.err=f(false,'Not enough money: ')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function dc(e)return ac.ownedHome[e]end
local function ba(a,d,f3)return(a.weeksExp or 0)-(d.wk or 0)>=f3 end
local function S(a,g)a.stress=V((a.stress or 0)-g,0,100);a.mood=V((a.mood or 60)+g,0,100)end
local function an(e,g)if b.Politics then b.Politics.addFame(e,g)end end
local function cq()local bv=0
for x,aN in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aN.kind=='family'then bv=bv+aN.principal+aN.accruedInt end end
return bv
end
local a3={{{false,'Go on'}}}local bU={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(d,e)d.cid=a4(e,2)end,done=function(a,d)return am(d.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,d)aw('Савва','Savva',f(false,'baker'),d.cid,62);a.hasRec=true;S(a,10);d.n=1 end},{{false,'Ask to be taught a trade'},function(a,d)aw('Савва','Savva',f(false,'baker'),d.cid,45);L.gainCraft(a,9,10);L.gainCraft(a,8,6);d.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,d)return b.elapsed-d.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,d)a.cash=a.cash+(d.n==1 and 70 or d.n==2 and 45 or 12);S(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=a3,aim={false,'Save $25: farm work or odd jobs'},start=function(d,e)d.home=e;d.cid=a4(e,1,function(h)return h.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,d)if not aF(a,20)then return false end
bl(d.home,{clean=3,care=1,left=1,total=0});ab.refresh();an(d.home,20);a.energy=D(5,a.energy-20);d.n=1;S(a,10)b7(f(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,d)return am(d.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=a3,aim={false,'Rent a place and work four weeks'},done=function(a,d)return ac.lease~=nil and ba(a,d,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,d)aw('Земляк Тихон','Tikhon from home',f(false,'followed you'),d.cid,58);S(a,12)end},{{false,'Send $15 home'},function(a,d)if not aF(a,15)then return false end;an(d.home,15);S(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,d)a.energy=D(5,a.energy-25);an(d.home,8)end}},start=function(d,e)d.home=e;d.cid=e end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,d)local r=dc(d.home);return ba(a,d,3)or(r and r.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,d)if not aF(a,15)then return false end;bl(d.home,{clean=4,econ=6,left=1,total=0});ab.refresh();an(d.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,d)if not aF(a,15)then return false end;bl(d.home,{care=4,econ=6,left=1,total=0});ab.refresh();an(d.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,d)if not aF(a,5)then return false end;bl(d.home,{safe=4,econ=6,left=1,total=0});ab.refresh();an(d.home,12);a.stress=V(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,d)return b.elapsed-d.day>=150 and am(d.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,d)an(d.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)S(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(d,e)d.cid=a4(e,1,function(h)return h.class>=2 or(h.now or 0)>0 end)end,done=function(a,d)return am(d.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)L.gainCraft(a,7,14);L.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not aF(a,10)then return false end
local aj=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ac.bag[aj]=1
b7(f(false,'Workshop'),'Вам сделали: '..ac.def(aj)[2]..'.','They made you: '..ac.def(aj)[3]..'.')
end},{{false,'People'},function(a,d)aw('Вера из артели','Vera of the workshop',f(false,'elder'),d.cid,64);a.hasRec=true;S(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,d)return ba(a,d,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local o=v.S(b.hero)or a.startCid;aw('Ученик Мишка','Misha the pupil',f(false,'your pupil'),o,60);an(o,12);S(a,20)end},{{false,'Give him the address'},function(a)S(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=a3,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(d,e)d.cid=e end,done=function()return cq()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,d)for x,aN in ipairs(b.EduLaw.loans)do if aN.kind=='family'then aN.principal,aN.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(d.cid,f(false,'Carrying stolen goods'),70,14,3);b.err=f(false,'A patrol stopped you at the station. A trial is set.')else b.err=f(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)S(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return cq()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,d)S(a,30);aw('Лазарь','Lazar',f(false,'former creditor'),d.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,d)d.n=1;a.stress=V(a.stress+8,0,100)end}},start=function(d,e)d.cid=a4(e,2)end,aim={false,'Travel to {c}'},done=function(a,d)return am(d.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,d)aw('Марфа, вдова Андрея','Martha, Andrew\'s widow',f(false,'bakes bread'),d.cid,58);S(a,12);d.n=2 end},{{false,'Say he died a hero'},function(a,d)aw('Марфа, вдова Андрея','Martha, Andrew\'s widow',f(false,'bakes bread'),d.cid,48);a.stress=V(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,d)if not aF(a,15)then return false end;aw('Марфа, вдова Андрея','Martha, Andrew\'s widow',f(false,'bakes bread'),d.cid,52);S(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,d)return ba(a,d,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;S(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not aF(a,8)then return false end;a.traits.shell=nil;S(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=a3,start=function(d,e)d.cid=a4(e,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,d)return ac.lease~=nil and ba(a,d,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=V(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,d)return am(d.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;S(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,d)aw('Боцман Рябой','Pockmarked Boatswain',f(false,'cook at the Seagull'),d.cid,72);an(d.cid,25);a.cash=a.cash+20;S(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=a3,start=function(d,e)d.cid=e end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,d)return ba(a,d,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,d)d.n=1;S(a,6)end},{{false,'Write a letter'},function(a,d)d.n=2 end},{{false,'Stay away'},function(a,d)d.n=3;a.stress=V(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,d)return b.elapsed-d.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;S(a,10)end},{{false,'Give the money to the hospital'},function(a,d)bl(d.cid,{care=3,left=1,total=0});ab.refresh();an(d.cid,35);a.hasRec=true;S(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(d,e)d.cid=a4(e,2,function(h)return h.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,d)return am(d.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,d)a.cash=a.cash+28;a.energy=D(5,a.energy-20);an(d.cid,8);d.n=1 end},
{{false,'Teach children to draw'},function(a,d)L.gainCraft(a,13,15);a.hasRec=true;d.n=2;S(a,8)end},{{false,'Buy the picture back · $30'},function(a,d)if not aF(a,30)then return false end;d.n=3;S(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,d)return b.elapsed-d.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;an(v.S(b.hero)or a.startCid,20);S(a,10)end},
{{false,'Hang it in the local hospital'},function(a)an(v.S(b.hero)or a.startCid,35);S(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)S(a,6)end}},start=function(d,e)d.cid=e end,
aim={false,'Work 12 weeks'},done=function(a,d)return ba(a,d,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,d)d.n=1;an(d.cid,25);a.traits.record=nil;L.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,d)d.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=D(0,a.mood-25)end},{{false,'Keep silent'},function(a,d)d.n=3;a.stress=V(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,d)return b.elapsed-d.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,d)a.traits.foreign,a.traits.record=nil,nil;a.home=d.cid;aw('Пристав Ганс','Officer Hans',f(false,'plays chess'),d.cid,60);S(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;S(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=a3,start=function(d,e)d.home=e;d.cid=a4(e,1,function(h)return h.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return cq()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,d)a.cash=a.cash+60;d.n=1;an(d.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,d)d.n=2;a.energy=D(5,a.energy-15);an(d.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,d)d.n=3;S(a,6)end}},aim={false,'Pay the debt off'},done=function()return cq()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,d)aw('Сашка с межи','Sasha from next door',f(false,'your pupil'),d.home,60);L.gainCraft(a,8,10);S(a,22)end},{{false,'Start a cooperative'},function(a,d)bl(d.home,{econ=8,care=1,left=1,total=0});ab.refresh();an(d.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)S(a,8)end},{{false,'Put the notebook back'},function(a,d)d.n=1 end}},start=function(d,e)d.cid=e end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,d)return ba(a,d,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)S(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,d)return b.elapsed-d.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,d)an(d.cid,12);S(a,25)end},{{false,'Only mine'},function(a)S(a,14);L.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)S(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(d,e)d.cid=e end,aim={false,'Work 4 weeks'},done=function(a,d)return ba(a,d,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,d)a.cash=a.cash+30;d.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(d.cid,f(false,'Keeping stolen goods'),60,21,3);b.err=f(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=V(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,d)local o=aw('Гриша Сиплый','Hoarse Gregory',f(false,'works honestly'),d.cid,70);o.role=f(false,'works honestly');a.energy=D(5,a.energy-15);d.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,d)a.traits.record=nil;S(a,d.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=a3,start=function(d,e)d.home=e;d.cid=e end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,d)local r=dc(d.home);return not r or r.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,d)d.n=1;S(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,d)local r=dc(d.home);return not r or r.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,d)S(a,25);if d.n==1 then aw('Господин Н.','Mr N.',f(false,"your aunt's friend"),d.home,75);a.cash=a.cash+60 else aw('Господин Н.','Mr N.',f(false,"your aunt's friend"),d.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=a3,start=function(d,e)d.cid=e end,aim={false,'Rent a place and find a job'},done=function(a)return ac.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,d)if not aF(a,10)then return false end;aw('Мария с рынка','Maria from the market',f(false,'from home'),d.cid,66);S(a,12)end},
{{false,'Show her the way'},function(a,d)aw('Мария с рынка','Maria from the market',f(false,'from home'),d.cid,35)end},{{false,'Walk past'},function(a)a.mood=D(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;S(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=a3,start=function(d,e)d.cid=a4(e,2);d.cid2=a4(d.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,d)return am(d.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,d)if not aF(a,10)then return false end;d.cid=d.cid2 end},
{{false,'Sort his files for a day'},function(a,d)a.energy=D(5,a.energy-35);L.gainCraft(a,11,4);d.cid=d.cid2 end},{{false,'Tell him about the postcard'},function(a,d)d.cid=d.cid2
if(a.stats[5]or 5)<6 then a.stress=V(a.stress+12,0,100);b.err=f(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,d)return am(d.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,d)aw('Сестра Нина','Sister Nina',f(false,'your sister'),d.cid,90);S(a,35)
a.noKin=nil;a.home=d.cid;ac.syncHousing()b.err=f(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,d)aw('Сестра Нина','Sister Nina',f(false,'your sister'),d.cid,85);S(a,25);a.cash=a.cash+25 end}}}},
}local function cZ(s)local d=y.s or{}local h=v.Cities()[d.cid or 0]return(G(s):gsub('{c}',h and v.title(h)or'?'):gsub('{n}',tostring(d.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function y.def()return y.s and bU[y.s.id]end
function y.chapter()local K=y.def();return K and K[y.s.ch]end
function y.whyTown(e,ar)local B=''for x,A in ipairs(y.mods)do
if A.cid==e and(A[ar]or 0)~=0 then
B=B..(A[ar]<0 and f(false,' The town has not recovered from the disaster yet.')or f(false,' What you did helped too.'))
end
end
for x,C in ipairs(O.here(e))do
if(ax[C.k][ar]or 0)~=0 then B=B..' '..G(ax[C.k].t)..'.'end
end
return B
end
function y.start(aj,e)if not bU[aj]then y.s=nil;return end
y.s={id=aj,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bU[aj][1].start then bU[aj][1].start(y.s,e)end
y.pending=true
end
function y.check()local d,a=y.s,b.person
if b.jailed and b.jailed()then return false end
if not d or d.ended or d.off or d.pend or not a or not a.alive then return false end
local o=y.chapter()
if not o or not o.done or not o.done(a,d)then return false end
d.ch=d.ch+1;d.pend=true;y.pending=true
b.dirty=true
return true
end
function y.choose(c)local d,a,o=y.s,b.person,y.chapter()if not d or not d.pend or not o then y.pending=false;return end
local k=o.o[c]
return n.tx(function()if k[2]and k[2](a,d)==false then return false end
d.pend=false;y.pending=false
d.day,d.wk=b.elapsed or 0,a.weeksExp or 0
b.log(G(y.def().t),G(k[1])..'.')if not o.done then
d.ended=true
b.log(G(y.def().t),f(false,'The story is over.'))
end
return true
end)end
function y.aimText()local d,o=y.s,y.chapter()if not d or not o then return nil end
if d.ended then return f(false,'The story is over.')end
if d.pend then return f(false,'Waits for your decision')end
return cZ(o.aim)
end
local function fh()local g=0;for x,o in ipairs(aL.contacts)do if(o.trust or 0)>=55 then g=g+1 end end;return g end
local ch={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local z=0;for x,E in ipairs(ac.allProps())do z=D(z,E[2].cond)end;return z,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return D(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local z=0;for x,s in pairs(a.crafts or{})do z=D(z,s)end;return z,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return fh(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#aL.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local z=0;for x,w in ipairs(b.Biz and b.Biz.firms or{})do if not w.illegal then z=D(z,w.level or 1)end end;return z,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}y.GOALS=ch
function y.goalTitle()local _=ch[y.goal];return _ and G(_[1])or nil end
function y.goalProgress(j)local _=ch[j or y.goal];if not _ then return 0,1 end;return _[3](b.person)end
local function eN(a,ah)if y.goal==0 or y.goalDone then return end
local p,z=y.goalProgress()if p>=z then
y.goalDone=true
S(a,25)local d5=f(false,'Life goal reached: ')..y.goalTitle()..'!'b.log(f(false,'Goal'),d5)if ah then ah.stopReason=d5 end
end
end
function y.epitaphLine()
local B={}if y.goal>0 then B[#B+1]=f(false,'Goal "')..y.goalTitle()..(y.goalDone and f(false,'" reached')or f(false,'" remained a dream'))end
for x,_ in ipairs(b.Goal and b.Goal.gifts()or{})do B[#B+1]=f(false,'goal "')..G(_.t)..f(false,'" reached')end
if y.s and y.s.ended then B[#B+1]=f(false,'story "')..G(y.def().t)..f(false,'" lived to the end')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function dY(e)local X=b.Jobs and b.Jobs.current;return X and X.cid==e and X or nil end
local function bO(e,g)for x,o in ipairs(aL.contacts)do if o.cid==e then o.trust=V((o.trust or 20)+g,0,100)end end end
local dA={{false,'I see'}}ax={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not aF(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,C)if a.energy<30 then b.err=f(false,'Not enough energy.');return false end;a.energy=a.energy-25;L.gainCraft(a,12,6);bO(C.cid,8);an(C.cid,10);if b.rollHero(100)<=30 then a.illness=D(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not aF(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,C)local X=dY(C.cid);bO(C.cid,10)if X then X.shiftsDone=0;if b.rollHero(100)<=60 and(X.raises or 0)<3 then X.basePay=(X.basePay or X.weeklyPay)+3;X.raises=(X.raises or 0)+1;X.weeklyPay=b.Jobs.effectivePay(a,X.basePay,X.craftId);b.err=f(false,'The boss gave in: +$3 a week.')else b.err=f(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,C)a.cash=a.cash+8;a.energy=D(0,a.energy-15);bO(C.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=V((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=f(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;L.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,C)if not aF(a,4)then return false end;S(a,18);bO(C.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=f(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;L.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,C)if a.energy<26 then b.err=f(false,'Not enough energy.');return false end;a.energy=a.energy-22;bO(C.cid,8);an(C.cid,12);C.left=D(1,C.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={dA}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={dA}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if L.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if L.age(a)>50 then b.err=f(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,C)if not aF(a,5)then return false end;bO(C.cid,6);an(C.cid,6)end}}},
}O.KINDS=ax
local function bm(C,e)if C.cid==e then return true end
local h=v.Cities()[e or 0]return C.co~=nil and h~=nil and h.country==C.co
end
local function ef(e,ar,av)local i=av or 0
for x,C in ipairs(O.list)do
local c=ax[C.k]
if c and c[ar]and bm(C,e)then i=i+c[ar]end
end
return i
end
function O.illnessRisk(e)return e and ef(e,'ill')or 0 end
function O.foodExtra()local e=v.S(b.hero);return e and R(2,ef(e,'food'))or 0 end
function O.priceMult(h,fn)
local A=1
for x,C in ipairs(O.list)do
if bm(C,h.id or 0)then
local c=ax[C.k]if c.price then A=A*c.price end
if c.food and fn==1 then A=A*1.5 end
end
end
return A
end
function O.bizMult(w)local A=1
for x,C in ipairs(O.list)do if ax[C.k].biz and bm(C,w.cid)then A=A*ax[C.k].biz end end
return A
end
function O.here(e)local B={}for x,C in ipairs(O.list)do if bm(C,e)then B[#B+1]=C end end
return B
end
function O.title(C)return G(ax[C.k].t)end
function O.effect(C)return G(ax[C.k].e)end
local function eO(h,K)
local e,bE=h.id or 0,0
local p={care=0,clean=0,safe=0}for x,A in ipairs(y.mods)do
if A.cid==e then
local c=(A.total or 0)==0 and 1 or D(0,A.left)/A.total
for i in pairs(p)do p[i]=p[i]+(A[i]or 0)*c end
bE=bE+(A.econ or 0)*c
end
end
for x,C in ipairs(O.list)do
if bm(C,e)then
local c=ax[C.k]for i in pairs(p)do p[i]=p[i]+(c[i]or 0)end
bE=bE+(c.econ or 0)end
end
for i,s in pairs(p)do if s~=0 then K[i]=V(ad((K[i]or 5)+s),1,10)end end
h.econMod=bE~=0 and ad(bE)or nil
end
function O.spawn(aM,e)
local c=ax[aM]local h=v.Cities()[e]local C={k=aM,cid=not c.land and e or nil,co=c.land and h.country or nil,left=c.weeks}O.list[#O.list+1]=C
if aM=='war'and b.Past then b.Past.warStart(C)end
local fz=not(b.jailed and b.jailed())and(v.S(b.hero)==e or(c.land and v.C(b.hero)==h.country))
local by=c.land and v.title(v.Countries()[h.country])or v.title(h)b.log(f(false,'Event'),G(c.t)..' · '..by..'.')O.news=G(c.t)..': '..by
if fz then O.pending=C;C.seen=e end
ab.refresh()return C
end
local function fM()
local e=v.S(b.hero)local co=v.Cities()if not e or co[e].ghost or b.rollHero(100)<=30 then
for x=1,12 do local i=b.rollHero(#co);if not co[i].ghost then e=i;break end end
end
if not e then return end
local h=co[e]local aP={'epidemic','building','fair','fair','harvest'}
if dY(e)and h.class>=2 then aP[#aP+1]='strike'end
local ek=false
for K=1,6 do local d7=v.near(h.cells[1],K);if d7 and v.W(d7)~=nil then ek=true end end
if ek then aP[#aP+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(h.country,12)then aP={'war'}end
if#aP>1 and b.rollHero(4)==1 then aP[#aP+1]='crisis';aP[#aP+1]='boom'end
for x=1,4 do
local aM=aP[b.rollHero(#aP)]local dJ=aM==O.last
for x,C in ipairs(O.list)do if bm(C,e)and(C.k==aM or(ax[aM].land and ax[C.k].land))then dJ=true end end
if not dJ then O.last=aM;O.spawn(aM,e);return end
end
end
local function dt(a,ah)local cn=false
for j=#O.list,1,-1 do
local C=O.list[j]C.left=C.left-1
if C.left<=0 then
table.remove(O.list,j);cn=true
if C.k=='war'and b.Past then b.Past.warEnd(C)end
if bm(C,v.S(b.hero))then b.log(f(false,'Event'),G(ax[C.k].t)..f(false,': it is over.'))end
end
end
for j=#y.mods,1,-1 do
local A=y.mods[j]if(A.total or 0)>0 then
A.left=A.left-1
if A.left%8==0 then cn=true end
if A.left<=0 then table.remove(y.mods,j);cn=true end
end
end
if cn then ab.refresh()end
if a.alive and(b.elapsed or 0)>=O.next and not O.pending and not b.noEvents then
O.next=(b.elapsed or 0)+18+b.rollHero(24)fM()if O.pending and ah then ah.stopReason=G(ax[O.pending.k].t)..'.'end
end
eN(a,ah)end
function y.pickTown(aK)local k=bk[b.originPick or 1]if not k then return nil end
if k.native and not k.pick then return aK[b.rollHero(#aK)],true end
if k.foreign then
local bZ=b.person and b.person.home
for x=1,20 do
local o=aK[b.rollHero(#aK)]
if not bZ or v.Cities()[o].country~=(v.Cities()[bZ]or{}).country then return o,false end
end
end
return k.pick and k.pick(aK)or nil,k.native
end
function y.begin(a,e)local k=bk[b.originPick or 1]or bk[1]y.origin=b.originPick or 1
if k.foreign and a.home==e then
for aj,h in ipairs(v.Cities())do if not h.ghost and h.country~=v.Cities()[e].country then a.home=aj;break end end
end
if b.Past then b.Past.compose(a,e,k.id)end
if k.go then k.go(a,e)end
if b.Past and b.Past.noDad(k.id)then a.noDad=true end
ac.syncHousing()if#y.mods>0 then ab.refresh()end
local aI=L.age(a)local fQ=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[k.id]and a.startCid==a.home
if fQ then b.Jobs.begin(a,e,(aI<20 and 45 or aI<25 and 70 or aI<62 and 90 or 45)-(k.id~='plain'and 25 or 0))end
if not b.noStory then y.start(k.story,e)end
end
local function e0(...)return(n.F[4005]or n.cold(4005,function()return n,f,bk,G,b end))(...)end
local function e5(...)return(n.F[4006]or n.cold(4006,function()return f,y,G,b,v,cZ end))(...)end
local function eY(...)return(n.F[4007]or n.cold(4007,function()return f,y,G,b,v,am,V,cZ,T,R end))(...)end
local function eZ(...)return(n.F[4008]or n.cold(4008,function()return ch,f,y,G,b,T end))(...)end
local function fb()local C=O.pending
if not C then b.screen=v.S(b.hero)and'place'or'map';return end
local c=ax[C.k]local e=C.cid or C.seen or v.S(b.hero)or 1
local h=v.Cities()[e]b.header(G(c.t),C.co and v.title(v.Countries()[C.co])or v.title(h))local l=b.wrap((G(c.x):gsub('{c}',v.title(h))),92,444,30)+14
b.line(14,l,466,l)l=b.wrap(G(c.e),l+12,444,26)+20
for j,k in ipairs(c.o)do
b.btn(8,l,464,68,G(k[1]),function()local eV=n.tx(function()if k[2]and k[2](b.person,{cid=e,left=C.left})==false then return false end
O.pending=nil
if b.Habit then b.Habit.world(C.k,j)end
return true
end)if eV then
local P=b.Week and b.Week.lastReport
b.screen=P and not P.seen and'week_report'or(v.S(b.hero)and'place'or'map')end
end)l=l+78
end
end
local function aA()y.s,y.pending,y.goal,y.goalDone,y.mods,y.origin=nil,false,0,false,{},1
O.list,O.pending,O.next,O.news,O.last={},nil,25,nil,nil
end
n.reg('story',{pickTown=y.pickTown,begin=y.begin,city_mod=eO,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=V((a.stress or 0)+2,0,100)end
y.check()end,week_end=dt,reset=aA,extra=function()return{o=y.origin,s=y.s,g=y.goal,gd=y.goalDone,m=y.mods,e=O.list,n=O.next,w=O.news,l=O.last,p=O.pending and O.pending.k,ps=O.pending and O.pending.seen}
end,setExtra=function(i)aA()y.origin,y.s,y.goal,y.goalDone=i.o or 1,i.s,i.g or 0,i.gd or false
y.mods,O.list,O.next,O.news,O.last=i.m or{},i.e or{},i.n or(b.elapsed or 0)+25,i.w,i.l
if not bk[y.origin]then y.origin=1 end
if y.s and not bU[y.s.id]then y.s=nil end
for j=#O.list,1,-1 do if not ax[O.list[j].k]then table.remove(O.list,j)end end
for x,C in ipairs(O.list)do if C.k==i.p then O.pending=C;C.seen=i.ps end end
y.pending=(y.s and y.s.pend and not y.s.off)or false
end,deal_cards=function(aR)local d=y.s
if d and not d.ended and not d.off then
aR[#aR+1]={G(y.def().t)..': '..y.aimText(),function()b.screen=d.pend and'story'or'fate'end}end
if y.goal>0 and not y.goalDone then
local p,z=y.goalProgress()
aR[#aR+1]={f(false,'Goal: ')..y.goalTitle()..' · '..b.num(T(p))..' / '..b.num(z),b.go('fate')}end
for x,C in ipairs(O.here(v.S(b.hero)or 0))do
aR[#aR+1]={G(ax[C.k].t)..f(false,': ')..C.left..f(false,' wk left'),function()b.err=G(ax[C.k].e)end}
end
end,screens={origin=e0,story=e5,fate=eY,goals=eZ,world_event=fb},})
end
do
local b=n.V
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local f,aB=b.L,b.roll
local v,ab,aL,L=b.World,b.Civic,b.Know,b.Hero
local N={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local eo=6
local function Z(g)N.rng=(N.rng*16807+11)%100003
return 1+T(N.rng/7)%g
end
local function G(s)return s and f(s[1],s[2])or''end
local function d3(eT)local x,A,l=b.future(eT or 0);return l*12+A end
local es={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function d2(g)return G(es[(g-1)%12+1])..' '..T((g-1)/12)end
local dB={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function fD()return G(dB[aB((v.C(b.hero)or 1)*13,5,#dB)])end
local eE={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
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
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local eB={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local bR={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local cL={eE,{},eB,bR}local ce={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function c1(e)local bn
for x,o in ipairs(aL.contacts)do if(not e or o.cid==e)and(not bn or(o.trust or 0)>(bn.trust or 0))then bn=o end end
return bn
end
local cJ={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function cO(a,W,e)local B={}local function U(d)B[#B+1]=d end
if not W then return''end
if W.cash then
local K=D(-(a.cash or 0),W.cash);a.cash=a.cash+K
if K~=0 then U((K>0 and'+$'or'-$')..math.abs(K))end
end
for x,g in ipairs(cJ)do
local c=g[1]if W[c]then
local aq=a[c]or 0
local bf=c=='health'and L.healthCap(a)or 100
a[c]=W[c]>0 and D(aq,R(bf,aq+W[c]))or R(aq,D((c=='health'or c=='satiety')and 15 or 0,aq+W[c]))
local K=ad(a[c]-aq)if K~=0 then U(f(g[2],g[3])..(K>0 and' +'or' ')..K)end
end
end
if W.rations then a.rations=(a.rations or 0)+W.rations;U(f(false,'ration +')..W.rations)end
if W.meds then a.meds=(a.meds or 0)+W.meds;U(f(false,'medicine +')..W.meds)end
if W.craft then L.gainCraft(a,W.craft[1],W.craft[2]);U(L.craftName(W.craft[1])..' +'..W.craft[2])end
if W.trust then
local o=c1(e)if o then o.trust=V((o.trust or 0)+W.trust,0,100);U(o.name..f(false,': trust ')..(W.trust>0 and'+'or'')..W.trust)end
end
return#B>0 and' ('..table.concat(B,', ')..')'or''end
local function cp()local h=v.city(b.hero)return d3(h and(h.class>=3 and 0 or h.class==2 and-1 or-4)or-4)end
local function c5(g)for x,be in ipairs(N.issues)do if be.n==g then return be end end end
local function c7(dj,g,fA)local dO=v.Cities()for j=0,30 do
local i=aB(dj+j*7,g,#dO)if not dO[i].ghost and i~=fA then return i end
end
return v.S(b.hero)or 1
end
local function fG(bL,g,eQ,B)local aP,as=cL[bL],{}local l=T((g-1)/12)for j,p in ipairs(aP)do if l>=(p[3]or 0)and l<=(p[4]or 9999)then as[#as+1]=j end end
for X=1,eQ do
local j=as[(aB(bL*91,17,#as)+g*3+X*1)%#as+1]local p=c7(g*11+bL*5+X,3)B[#B+1]={bL,'T',j,p,c7(g*13+bL*7+X,9,p),1+aB(g*5+X,bL,8)}end
end
local function dM(...)return(n.F[4009]or n.cold(4009,function()return N,b,v,fG,ad end))(...)end
local function eG(...)return(n.F[4010]or n.cold(4010,function()return ab,aL,f,b,v,R end))(...)end
function N.buy(...)return(n.F[4011]or n.cold(4011,function()return ce,n,eo,f,N,b,v,eG,dM,cp,c5,aB end))(...)end
local function cP(...)return(n.F[4012]or n.cold(4012,function()return ab,f,cL,G,b,v,V,ad end))(...)end
local cF={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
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
}local function fq(a)local e,h=v.S(b.hero),v.city(b.hero)local d={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
d[({'winter','spring','summer','autumn'})[T(b.current()%12/3)+1]]=true
if not h or h.ghost then d.road=true;return d,nil end
d.town=true
if b.modernTown(e)then d.modern=true elseif h.class<=2 and b.year<1985 then d.old=true end
if b.year>=1958 and(d.modern or b.year>=1975)then d.tv=true end
if b.year>=1996 then d.net=true end
d[h.class>=3 and'city'or'small']=true
local X=b.Jobs and b.Jobs.current
if X and X.cid==e and b.weekday()<=5 then d.job=true end
local bP=b.Items
if bP and(bP.lease and(bP.lease.cid==nil or bP.lease.cid==e)or bP.ownedHome[e])then d.home=true elseif not a.tent then d.street=true end
local w=c1(e)if w and(w.trust or 0)>=35 then d.friend=true end
if(a.illness or 0)>0 then d.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then d.firm=true end
if b.Politics and b.Politics.mayorCid==e then d.mayor=true end
if a.cash<5 then d.poor=true elseif a.cash>=400 then d.rich=true end
return d,e
end
function N.happen(a,ah,fg)
local fV,e=fq(a)local j=fg
if not j then
local bq={}for c,r in ipairs(cF)do
local as=not(r[3].cash and r[3].cash<0 and a.cash<-r[3].cash)if(a.illness or 0)>=2 and(r[3].energy or 0)<0 then as=false end
for H in r[1]:gmatch('%a+')do if not fV[H]then as=false end end
for x,P in ipairs(N.recent)do if P==c then as=false end end
if as then
bq[#bq+1]=c
if r[1]~='town'then bq[#bq+1]=c end
end
end
if#bq==0 then return end
j=bq[Z(#bq)]end
local r=cF[j]N.recent[#N.recent+1]=j
if#N.recent>16 then table.remove(N.recent,1)end
local w=c1(e)local X=b.Jobs and b.Jobs.current
local h=v.Cities()[e or 0]local al=G(r[2]):gsub('{(%a)}',{f=w and w.name or'?',c=h and v.title(h)or'?',w=X and X.employer or f(false,'Work')})al=al..cO(a,r[3],e)b.log(f(false,'Incident'),al)
if ah then ah.diary=al end
return al
end
local function eS(a,ah)if not a.alive then return end
local g=d3(0)if g~=N.mon then
if N.mon==0 then N.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
N.mon=g
if not N.plan and not b.noEvents and Z(2)==1 then
local dZ={'fair','building','fair','flood','epidemic'}local o=Z(3)>1 and v.S(b.hero)or c7(g,21)if v.Cities()[o]and not v.Cities()[o].ghost then N.plan={k=dZ[Z(#dZ)],cid=o,day=(b.elapsed or 0)+12+Z(14)}end
end
end
N.gap=N.gap-1
if N.gap<=0 and Z(4)==1 then N.gap=3;N.happen(a,ah)end
end
local function dt(a,ah)local bu,bh=N.plan,b.Events
if not bu or not bh or not a.alive or(b.elapsed or 0)<bu.day or bh.pending then return end
N.plan=nil
if b.noEvents or v.Cities()[bu.cid].ghost then return end
for x,C in ipairs(bh.list)do if C.k==bu.k and C.cid==bu.cid then return end end
bh.spawn(bu.k,bu.cid)if bh.pending and ah then ah.stopReason=bh.title(bh.pending)..'.'end
end
local function e2(...)return(n.F[4013]or n.cold(4013,function()return ce,n,f,N,G,b,v,cO,cP,dM,cp,Z,c5,d2,fD end))(...)end
function N.fresh()return v.S(b.hero)~=nil and not c5(cp())end
N.monthName,N.headline=d2,function(be)return(cP(be.a[1]))end
N.DAILY,N.POOLS,N.ADS,N.article,N.current=cF,cL,ce,cP,cp
b.Press=N
local function aA()N.issues,N.view,N.mon,N.plan,N.gap,N.recent={},nil,0,nil,3,{}end
N.fx=cO
n.reg('press',{reset=aA,day_step=eS,week_end=dt,extra=function()return{i=N.issues,m=N.mon,p=N.plan,g=N.gap,r=N.recent,s=N.rng}end,
setExtra=function(i)aA()N.issues,N.mon,N.plan,N.gap,N.recent=i.i or{},i.m or 0,i.p,i.g or 3,i.r or{}N.rng=i.s or N.rng
for j=#N.issues,1,-1 do local be=N.issues[j];if type(be)~='table'or not be.a or not ce[be.ad or 0]then table.remove(N.issues,j)end end
end,screens={press=e2},})
end
do
local b=n.V
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local f=b.L
local v,aL,L=b.World,b.Know,b.Hero
local q={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=q
function q.dice(g)q.rng=(q.rng*16807+13)%100019
return 1+T(q.rng/7)%g
end
local Z=q.dice
local function G(s)return s and f(s[1],s[2])or''end
local bR={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function q.cases(ai,aU)
local g=ai:match('^%S+')or ai
if not b.ru or bR[g]then return bR[g]or g,bR[g]or g end
local d=g:match('^(.*)а$')if d then
local fl=not(d:match('г$')or d:match('к$')or d:match('х$')or d:match('ж$')or d:match('ш$')or d:match('ч$')or d:match('щ$'))return d..(fl and'ы'or'и'),d..'у'
end
d=g:match('^(.*)я$')if d then return d..'и',d..'ю'end
if aU then return g,g end
d=g:match('^(.*)й$')or g:match('^(.*)ь$')if d then return d..'я',d..'я'end
return g..'а',g..'а'end
function q.say(s,p)p=p or{}local h=v.Cities()[p.c or v.S(b.hero)or 0]local fi,eF=q.cases(tostring(p.n or''),p.f)
local function bK(i)i=tostring(i or''):gsub('%%','%%%%');return i end
local d=G(s):gsub('{n}',bK(p.n)):gsub('{g}',bK(fi)):gsub('{v}',bK(eF)):gsub('{c}',h and bK(v.title(h))or'?'):gsub('{m}',bK(p.m)):gsub('{s}',bK(p.s2)):gsub('{%$(%d+)}',function(g)return b.dollars(b.Politics.big(p.c or v.S(b.hero)or 1,tonumber(g)))end)
for x,c in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do d=d:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(z)return z..b.lower(c)end)end
d=d:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1')return(d:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local by,dU,d1,cl,cm,b_={},{},{},nil,nil,nil
function q.add(eU)local fX=b_ or q.defs;for c,K in pairs(eU)do fX[c]=K end end
function q.later(fo,aj,fZ)dU[aj]=fZ;for c,A in fo:gmatch('([^%s:]+)(%S*)')do by[c]=aj;if A~=''then d1[c]=A end end end
function q.mark(c)local A=by[c]and(d1[c]or'')if not A or A==':?'then return q.defs[c]end
local h={}for g,s in A:gmatch(':(%w+)=?([%d%-]*)')do h[g]=s==''or tonumber(s)end
return h
end
function q.shut()cl,cm=nil,nil end
setmetatable(q.defs,{__index=function(x,c)
local aj=by[c]if not aj or not n.shelf then return end
if cm~=aj then
cl,cm=nil,nil
if b.tidy then b.tidy(true)end
local as,dk=n.shelf(T(aj/100))n.reads=(n.reads or 0)+1
if not as or type(dk)~='table'then b.lost=tostring(dk);return end
local a6=b_
b_={}local dS,E=pcall(dk[aj%100],dU[aj]())if dS then cl,cm=b_,aj else b.lost=tostring(E)end
b_=a6
if not dS then return end
end
return cl[c]end})function q.names()local aN={};for c in pairs(q.defs)do aN[#aN+1]=c end;for c in pairs(by)do aN[#aN+1]=c end;table.sort(aN);return aN end
function q.push(c,p)local K=q.mark(c)if not K or(b.noEvents and not K.must)then return false end
if b.jailed and b.jailed()and not K.jail and not K.must then return false end
for x,E in ipairs(q.q)do if E.k==c then return false end end
q.q[#q.q+1]={k=c,a=p or{}}
b.dirty=true
return true
end
function q.fx(a,W,p)local B=b.Press and b.Press.fx(a,W,v.S(b.hero))or''for c,aX in pairs(q.ext)do
if W[c]then local d=aX(a,W[c],p);if d then B=B..' '..d end end
end
return B
end
q.ext.tr=function(x,s,p)for x,o in ipairs(aL.contacts)do
if o.name==p.n then
o.trust=V((o.trust or 14)+s,0,100)return o.name..f(false,': trust ')..(s>0 and'+'or'')..s..'.'end
end
end
q.ext.fame=function(x,s)local o=v.S(b.hero);if o and b.Politics then b.Politics.addFame(o,s);return f(false,'Fame ')..(s>0 and'+'or'')..s..'.'end end
q.ext.rec=function(a)a.hasRec=true;return f(false,'You have a recommendation.')end
function q.options(E)local K=q.defs[E.k]return type(K.o)=='function'and K.o(b.person,E.a)or K.o
end
function q.choose(j)local E,a=q.q[1],b.person
if not E or E.r then return false end
local k=q.options(E)[j]if not k then return false end
local W=k[2]if type(W)=='table'and(W.cash or 0)<0 and a.cash<-W.cash then
b.err=f(false,'Not enough money: ')..b.dollars(-W.cash);return false
end
return n.tx(function()local cz=''if type(W)=='function'then
local P=W(a,E.a)if P==false then return false end
cz=type(P)=='string'and P or''elseif W then cz=q.fx(a,W,E.a)end
local K=q.defs[E.k]local cy=k[3]and q.say(k[3],E.a)or''if b.Odds then b.Odds.xp(1)end
E.r=cy..(cy~=''and cz~=''and'\n'or'')..cz
if E.r==''then E.r=f(false,'So it was done.')end
if not K.quiet then b.log(q.say(K.t,E.a),q.say(k[1],E.a)..(cy~=''and'. '..cy or'.'))end
return true
end)end
function q.close()n.tx(function()table.remove(q.q,1)end)
if q.q[1]then b.screen='scene';return end
local P=b.Week and b.Week.lastReport
b.screen=P and not P.seen and'week_report'or(v.S(b.hero)and'place'or'map')local aX=q.after;q.after=nil;if aX then aX()end
end
local function e3()local E=q.q[1]if not E or not q.defs[E.k]then q.q={};b.screen=v.S(b.hero)and'place'or'map';return end
local K=q.defs[E.k]b.header(q.say(K.t,E.a))local cd=E.a.n and E.a.n~=''and not K.thing and type(E.a.n)=='string'and E.a.f~=nil
local cu=cd and E.a.k and b.Family and b.Family.kids[E.a.k]local function dR(d4)b.card(8,68,116,124)if type(cu)=='table'and cu.n==E.a.n then b.Face.draw(13,74,1.06,b.Face.kid(cu),b.Family.kidAge(cu),d4)else b.Face.who(13,74,1.06,{name=E.a.n,cid=E.a.c,fem=E.a.f and true or false},d4)end
end
if E.r then
local l=cd and D(204,b.wrapAt(E.r,136,76,332,27))+24 or b.wrap(E.r,100,444,30)+24
if cd then dR(1)end
b.btn(8,D(l,300),464,70,f(false,'Go on'),q.close)if b.Habit then b.Habit.button(E,D(l,300)+84)end
return
end
local l=cd and D(200,b.wrapAt(q.say(K.x,E.a),136,76,332,27))or b.wrap(q.say(K.x,E.a),92,444,29)
if cd then dR()end
if K.more then local A=K.more[(b.year+#E.k)%#K.more+1];l=b.wrap(q.say(A,E.a),l+8,444,27)end
l=l+20
for j,k in ipairs(q.options(E))do
b.btn(8,l,464,66,q.say(k[1],E.a),function()q.choose(j)end)l=l+75
end
end
local cG={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}q.later('newyear thaw labour fires fair memory',101,function()return f,q,b,Z,T,D end)function q.nextHoliday()local A,K=b.current(),b.day
for x,r in ipairs(cG)do if r[1]>A or(r[1]==A and r[2]>K)then return G(r[4])..', '..string.format('%02d.%02d',r[2],r[1])end end
return G(cG[1][4])..', 01.01'end
local bV={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}q.WORK=bV
function q.workNow(A)local B={}
A=A or b.current()local e=b.World.S(b.hero)local fv=e and b.modernTown(e)for j,H in ipairs(bV)do
if fv and(H[3][2]=='Cutting river ice'or H[3][2]=='Wood and coal round the yards')then
elseif(H[1]<=H[2]and A>=H[1]and A<=H[2])or(H[1]>H[2]and(A>=H[1]or A<=H[2]))then B[#B+1]=j end
end
return B
end
local ex={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function q.playWork(j)local H,a,c=bV[j],b.person,ex[j]if not c or not b.Gigs then return q.doWork(j)end
if q.workDay==b.elapsed or a.energy<H[5]+5 then return q.doWork(j)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(H[4]*60)then return false end
return n.tx(function()q.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=H[3],function(o,a9,_)q.doWork(_.w,a9);return q.workMsg end
return b.Hands.gig(c,{id='season',w=j,lv=1+j%2,back='season_work'})end)end
function q.doWork(j,a9)local H,a=bV[j],b.person
if not a9 and q.workDay==b.elapsed then b.err=f(false,'Enough seasonal work for today.');return false end
if not a9 and a.energy<H[5]+5 then b.err=f(false,'Not enough energy. Get some sleep.');return false end
if not a9 and not b.Week.spend(H[4]*60)then return false end
return n.tx(function()q.workDay=b.elapsed
a.energy=D(0,a.energy-H[5])
local W,al=H[6],H[7]if W=='fish'then
local g=a9 or Z(4)-1
W={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}al=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[g]end
if a9 and a9~=1 and W.cash then local m={};for p,z in pairs(W)do m[p]=z end;m.cash=D(1,ad(W.cash*({0.5,1,1.3,1.7})[a9+1]));W=m end
local d=G(al)..' '..q.fx(a,W,{})if H[8]and Z(100)<=H[8]then d=d..f(false,' You got hurt: ')..q.fx(a,{health=-7},{})end
a.satiety=D(0,a.satiety-H[4]*2)q.workMsg=d
return true
end)end
local dE={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function fa()if not v.S(b.hero)then b.screen='map';return end
local bG=b.Week.minutesLeft()b.header(f(false,'Seasonal work'),G(dE[b.season]or dE[1])..f(false,' · free ')..D(0,T(bG/60))..f(false,' h'))local l=b.wrap(q.workMsg or f(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for x,j in ipairs(q.workNow())do
local H=bV[j]b.card(8,l,464,62,function()q.playWork(j)end)b.bold(18,l+7,G(H[3]),440,20)local aF=type(H[6])=='table'and((H[6].cash and' · $'..H[6].cash or'')..(H[6].rations and f(false,' · rations +')..H[6].rations or''))or f(false,' · a catch')
b.text(18,l+34,H[4]..f(false,' h · energy -')..H[5]..aF..(H[8]and f(false,' · risky')or''),440,17)l=l+69
end
b.text(16,l+6,f(false,'Next holiday: ')..q.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local cN={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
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
}q.VIL=cN
local function dq(aO)return(b.seed%97+aO.cid*5+aO.slot)%#cN+1 end
q.vilOf=dq
for j,s in ipairs(cN)do
q.defs['v'..j..'a']={t=s[1],x=s[2],o=s[3]}q.defs['v'..j..'b']={t=s[1],x=s[4],o=s[5]}end
q.later('quarrel peace',102,function()return f,q,Z,T end)function q.cold(p)local d=p.key and q.vil[p.key];if d then d.q=b.elapsed or 0 end end
local function f_()local e,af=v.S(b.hero),b.elapsed or 0
if not e or not b.Social or af<q.vnext or b.noEvents then return end
local b4=b.Social.townPeople(e)
if#b4==0 then return end
local br=Z(#b4)for j=1,#b4 do
local aO=b4[(br+j)%#b4+1]local ar=e..':'..aO.slot
local d=q.vil[ar]or{s=0}local p={n=aO.name,f=aO.fem,c=e,key=ar}local bt
if d.q then bt=af-d.q>=21 and'peace'or nil;if bt then d.q=nil end
elseif d.s==0 and aO.trust>=30 then bt='v'..dq(aO)..'a';d.s=1
elseif d.s==1 and aO.trust>=60 then bt='v'..dq(aO)..'b';d.s=2
elseif d.s>=1 and aO.trust>=45 and Z(60)==1 then bt='quarrel'end
if bt and q.push(bt,p)then q.vil[ar]=d;q.vnext=af+14+Z(14);return end
end
end
local function aA()q.q,q.done,q.vil,q.vnext,q.workDay,q.workMsg={},{},{},20,-1,nil
q.rng=1+(b.seed or 1)%99991
end
n.reg('scenes',{reset=aA,day_step=function(a)q.workMsg=nil
if not v.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local K,A=b.future(1)for x,r in ipairs(cG)do if r[1]==A and r[2]==K then q.push(r[3],{c=v.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then f_()end end,extra=function()return{q=q.q,v=q.vil,n=q.vnext,w=q.workDay,r=q.rng}end,
setExtra=function(i)aA()q.q,q.vil,q.vnext,q.workDay,q.rng=i.q or{},i.v or{},i.n or(b.elapsed or 0)+7,i.w or-1,i.r or q.rng
for j=#q.q,1,-1 do local E=q.q[j];if type(E)~='table'or not q.mark(E.k or'')then table.remove(q.q,j)elseif not E.a then E.a={}end end
end,screens={scene=e3,season_work=fa},})
end
do
local b=n.V
local T,R,D,ad,V,bb=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp,n.math.abs
local f=b.L
local v,L,q=b.World,b.Hero,b.Scene
local Z=q.dice
local function G(s)return f(s[1],s[2])end
local function af()return b.elapsed or 0 end
local F={}b.Odds=F
local M
local function ck()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
M=ck()function F.get()return M end
local function bB()local a=b.person;if a and a.name then local H=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if M.w and M.w~=H then M=ck()end;M.w=H end;if not M.b and a and a.stats then M.b={};for c=1,6 do M.b[c]=a.stats[c]or 5 end end;return M.b or{5,5,5,5,5,5}end
function F.s(c)local a=b.person
local g=a and a.stats and a.stats[c]or 5
if not a then return g end
if c~=5 and(a.energy or 50)<20 then g=g-1 end
if c<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and c<=2 then g=g-1 end
if c<=2 and(a.satiety or 50)<15 then g=g-1 end
if(c==4 or c==6)and(a.stress or 0)>=80 then g=g-1 end
return V(g,1,10)end
local cK={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}F.PERK=cK
function F.has(aj)return M.k[aj]==true end
function F.level()bB();return M.l,M.x,40+M.l*30,M.f end
function F.xp(g)if not b.person or not b.person.alive then return end
bB();M.x=M.x+D(0,ad(g))while M.l<18 and M.x>=40+M.l*30 do
M.x=M.x-(40+M.l*30);M.l=M.l+1;M.f=M.f+1
local d=f(false,'Level ')..M.l..f(false,'! You may learn a new skill: Affairs, Development.')b.log(f(false,'Experience'),d);F.said=d;M.up=1
end
end
function F.canLearn(m)if M.k[m[1]]then return false,f(false,'Already learned.')end
if(b.person.stats[m[2]]or 0)<m[3]then return false,f(false,'Needed: ')..b.lower(L.statNames()[m[2]])..' '..m[3]..'.'end
if M.f<1 then return false,f(false,'No skill points. A new level gives one.')end
return true
end
function F.learn(m)local as,A=F.canLearn(m);if not as then b.err=A;return false end
return n.tx(function()M.k[m[1]]=true;M.f=M.f-1;M.up=nil;b.log(f(false,'Experience'),f(false,'A new skill: ')..G(m[4])..'.');return true end)end
local eu={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function F.nick()local a,bf=b.person,1
for c=2,6 do if a.stats[c]>a.stats[bf]then bf=c end end
local a_=b.Street and b.Street.get()or{};local ey=b.Ring and b.Ring.get()or{}if(ey.w or 0)>=8 then return f(false,'The fighter')elseif(a_.rep or 0)>=50 then return f(false,'Terror of the streets')elseif(a_.jobs or 0)>=12 then return f(false,'The shadow')end
return G(eu[bf])end
local cJ={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function bo(av,fN,fr,fm)local g,a1=av,{}for x,P in ipairs(fN)do
local s,ai=P[1],P[2]if P.k then s,ai=(F.s(P.k)-5)*P.w,cJ[P.k]end
s=ad(s);g=g+s
if s~=0 then a1[#a1+1]={s,ai,#a1}end
end
table.sort(a1,function(p,z)if bb(p[1])==bb(z[1])then return p[3]<z[3]end;return bb(p[1])>bb(z[1])end)return ad(V(g,fr or 3,fm or 92)),a1
end
F.calc=bo
function F.why(a1,g)local h={}for c=1,R(g or 3,#a1)do h[#h+1]=G(a1[c][2])..(a1[c][1]>0 and' +'or' -')..bb(a1[c][1])end
return table.concat(h,', ')end
local function an(e)return b.Politics and b.Politics.getFame(e)or 0 end
F.fame=an
function F.fameWord(e)local g=an(e)return g>=50 and f(false,'you are loved here')or g>=15 and f(false,'people speak well of you')or g>-15 and f(false,'hardly anybody knows you')or g>-50 and f(false,'people speak ill of you')or f(false,'you are feared here')
end
function F.caught(...)return(n.F[4014]or n.cold(4014,function()return L,F,b,v,bo,an end))(...)end
function F.talk(e,av,dn)local a=b.person;local w=an(e)
return bo(av,{{k=5,w=5},{k=4,w=1},{w/4,w<0 and{false,'a bad name'}or{false,'a good name'}},{F.has('charm')and 10 or 0,{false,'life of the party'}},{(dn or 0)/3,{false,'trust'}},{b.Items and b.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{L.trait(a,'scar')and-4 or 0,{false,'the scar'}},{L.trait(a,'record')and-4 or 0,{false,'a record'}},},3,95)end
function F.scare(e,av)local a=b.person;local w=an(e)return bo(av,{{k=1,w=4},{k=5,w=2},{-w/3,w<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(b.Street and b.Street.get().rep or 0)/3,{false,'a street name'}},{L.craftLevel(a,24)/8,{false,'drill'}},{L.trait(a,'scar')and 6 or 0,{false,'the scar'}},{F.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function F.fight(av,fx)
local a=b.person
return bo(av,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{L.craftLevel(a,24)/4,{false,'drill'}},{a.inj and-15 or 0,{false,'an injury'}},fx},4,94)end
function F.run(av)return bo(av,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{false,'a lasting injury'}},{L.trait(b.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function F.sneak(av)return bo(av,{{k=3,w=5},{k=6,w=3},{F.has('soft')and 12 or 0,{false,'a soft step'}},{L.trait(b.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function F.prey()local a=b.person
return ad(V(100-(F.s(5)-5)*9-(F.s(1)-5)*6-(F.s(6)-5)*4-L.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(L.age(a)>=60 and 20 or 0),20,190)*(F.has('sense')and 0.6 or 1))
end
function F.hit(g)return Z(100)<=g end
local en=3
function F.cap(c)local aI=L.age(b.person)local g=R(10,bB()[c]+en)if c<=3 then g=g-D(0,T((aI-42)/8))elseif c==6 then g=g-D(0,T((aI-55)/10))end
return D(2,g)end
local function dl(c,aq,g)b.log(g>aq and f(false,'Growth')or f(false,'The years'),L.statNames()[c]..': '..aq..' → '..g..'.')end
function F.grow(c,df)local a=b.person
if not a or not a.stats then return false end
local aq=a.stats[c];M.d[c]=af()if aq>=F.cap(c)then M.p[c]=R(M.p[c],60);return false end
M.p[c]=M.p[c]+D(1,ad(df))if M.p[c]>=100 then M.p[c]=0;a.stats[c]=aq+1;dl(c,aq,aq+1);return true end
return false
end
function F.sink(c,df)local a=b.person
local aq=a.stats[c]M.p[c]=M.p[c]-df
if M.p[c]<0 then
if aq>2 then M.p[c]=70;a.stats[c]=aq-1;dl(c,aq,aq-1);return true end
M.p[c]=0
end
return false
end
function F.step(c)local a=b.person
local aI=L.age(a)
local g=(12-a.stats[c])*0.9
if c<=3 then g=g*(aI<30 and 1.2 or aI<45 and 1 or aI<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then g=g*0.4 end
return D(1,ad(g))end
local cg={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function F.train(c)local a=b.person
if M.t==af()then b.err=f(false,'Enough for today: one grows while asleep.');return false end
if a.inj and c<=3 then b.err=f(false,'Heal the injury first.');return false end
if a.energy<cg[c][3]+10 then b.err=f(false,'No strength. Get some sleep.');return false end
if a.stats[c]>=F.cap(c)then b.err=f(false,'This is your ceiling. From here one only keeps in shape.');M.d[c]=af()end
if not b.Week.spend(60)then return false end
return n.tx(function()M.t=af();a.energy=a.energy-cg[c][3]local g=F.step(c)if c==4 then M.bk=M.bk+1 end
if c<=2 then a.satiety=D(0,a.satiety-5)end
F.xp(3);F.said=G(cg[c][2])..(F.grow(c,g)and' '..L.statNames()[c]..f(false,' is up!')or'')
return true
end)end
function F.read(g)M.bk=M.bk+(g or 1)end
function F.knows()local a=b.person
local g=D(F.s(4)*10+(F.has('trade')and 15 or 0),F.s(4)*6+R(40,M.bk*2),L.craftLevel(a,9)*2+30,L.craftLevel(a,11)*2+30)return g>=70 and D(5,45-ad((g-70)*0.8))or nil
end
function F.guess(g,dj)local E=F.knows()if not E then return nil end
local b3=g*(100+(b.roll(dj or 1,977,2*E+1)-E-1)/2)/100
local P=b3>=400 and 50 or b3>=80 and 10 or b3>=20 and 5 or 1
return D(1,ad(b3*(100-E/2)/100/P)*P),D(2,ad(b3*(100+E/2)/100/P)*P)
end
function F.birthday(a)local aI=a.age or L.age(a);bB()local function a6(c,br,fd)if aI>=br and(aI-br)%fd==0 then
if af()-(M.d[c]or 0)<60 and Z(2)==1 then b.log(f(false,'The years'),L.statNames()[c]..f(false,': the years gave way to exercise.'));return end
if a.stats[c]>2 then local aq=a.stats[c];a.stats[c]=aq-1;dl(c,aq,aq-1)end
end
end
a6(1,46,4);a6(2,48,4);a6(3,50,5);a6(6,58,6);a6(4,74,6)end
local function bg(a)if not a.alive or not a.stats then return end
bB()if(a.illness or 0)>=2 then F.sink(1,12);F.sink(2,18)end
for x,E in ipairs(a.ail or{})do if(E.s or 1)>=2 then F.sink(2,6);F.sink(1,4);break end end
if a.satiety<12 then F.sink(1,8)end
for c=1,6 do if a.stats[c]>bB()[c]and af()-(M.d[c]or 0)>(c<=3 and 70 or 180)then F.sink(c,c<=3 and 5 or 2)end end
end
local eD={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function e9(l)local a=b.person
local c8=L.statNames()for c=1,6 do
b.card(8,l,464,70)b.bold(18,l+5,c8[c]..' '..a.stats[c],190,19)b.text(206,l+7,a.stats[c]>=F.cap(c)and f(false,'the ceiling')or f(false,'ceiling ')..F.cap(c),90,16)b.text(300,l+7,G(cg[c][1]),166,15,true)
b.box(18,l+32,270,12);b.ink(20,l+34,T(266*V(M.p[c],0,100)/100),8)b.text(18,l+48,G(eD[c]),272,14)b.btn(300,l+28,166,39,a.stats[c]>=F.cap(c)and f(false,'Keep fit')or'+'..F.step(c)..'%',function()F.train(c)end)l=l+72
end
b.wrap(F.said or f(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),l+2,444,20,2)
end
local function e1(l)local a,c8=b.person,L.statNames()local p,z=b.pager(610,#cK,6)for c=p,z do
local m=cK[c];local db=M.k[m[1]]b.card(8,l,464,62,function()F.learn(m)end)if db then b.box(11,l+3,458,56);b.box(12,l+4,456,54)end
b.bold(20,l+7,(db and'● 'or'○ ')..G(m[4]),270,20)
b.text(296,l+9,db and f(false,'learned')or c8[m[2]]..' '..a.stats[m[2]]..'/'..m[3],168,16)b.text(20,l+35,G(m[5]),440,16)l=l+66
end
end
local function eW(...)return(n.F[4015]or n.cold(4015,function()return f,F,b,e1,e9,T,R end))(...)end
n.reg('odds',{reset=function()M=ck();F.said=nil end,week_end=bg,
extra=function()return M end,setExtra=function(i)M=ck();for c,s in pairs(i or{})do M[c]=s end end,deal_cards=function(aR)aR[#aR+1]={f(false,'Development: level ')..F.level()..(M.f>0 and f(false,' · a new skill!')or''),function()F.said=nil;b.open('train',M.f>0 and 2 or 1)end}end,
screens={train=eW},})
end
do
local b=n.V
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local f=b.L
local v,ab,aL,L,ac,q=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not q then return end
local Z,b7=q.dice,q.say
local u={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=u
local eq={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local em={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function G(s)return f(s[1],s[2])end
local function af()return b.elapsed or 0 end
function u.kidAge(c)return T((af()-c.b)/365)end
local function cj(i)return b.year-i.by end
local function fT(ai,aU)local d=ai:match('%S+$')or''if b.ru then
local av=d:gsub('а$','')
if av:match('ов$')or av:match('ев$')or av:match('ёв$')or av:match('ин$')then d=aU and av..'а'or av end
local dG=d:match('^(.*)ский$')or d:match('^(.*)ская$')if dG then d=dG..(aU and'ская'or'ский')end
end
return d
end
u.surname=fT
local function bZ()local a=b.person;return a.housing~='none'and a.homeCid==v.S(b.hero)and v.S(b.hero)or nil end
function u.together()return u.p and u.p.st>=2 and u.p.cid==v.S(b.hero)end
local function b9()local B={};for x,c in ipairs(u.kids)do if not c.away then B[#B+1]=c end end;return B end
u.atHome=b9
q.ext.love=function(x,s)if u.p then u.p.love=V(u.p.love+s,0,100);return f(false,'Closeness ')..(s>0 and'+'or'')..s..'.'end end
q.ext.bond=function(x,s,p)local c=u.kids[p.k or 0];if c then c.bond=V(c.bond+s,0,100);return c.n..f(false,': closeness ')..(s>0 and'+'or'')..s..'.'end end
q.ext.kidcraft=function(x,s,p)local c=u.kids[p.k or 0];if c then c.craft=s end end
q.ext.kidedu=function(x,s,p)local c=u.kids[p.k or 0];if c then c.edu=D(c.edu or 1,s)end end
q.ext.away=function(x,x,p)local c=u.kids[p.k or 0];if c then c.away=true end end
function u.canCourt(aO)local a=b.person
return not u.p and aO.trust>=45 and L.age(a)>=18 and math.abs(aO.age-L.age(a))<=20
end
function u.court(...)return(n.F[4016]or n.cold(4016,function()return n,u,L,f,q,b,V,Z,af,b7 end))(...)end
local function d_(fK)local m=u.p
if not m then return end
local g=m.n
u.p,u.due,u.want=nil,nil,false
for x,o in ipairs(aL.contacts)do if o.name==g then o.trust=R(o.trust or 14,25)end end
b.log(f(false,'Family'),g..': '..fK)
end
local function eH(aU,cD,ai)local K,A=b.day,b.current()local c={n=ai,f=aU,b=af()-cD*365,by=b.year-cD,m=A,d=R(K,28),bond=cD>0 and 35 or 60,done=cD,edu=1}u.kids[#u.kids+1]=c
u.due,u.want=nil,false
b.log(f(false,'Family'),f(false,'The family now has ')..ai..'.')
return#u.kids
end
local function d6(aU,j)return G((aU and em or eq)[(j-1)%8+1])end
local function c0(aU,br)for j=0,7 do
local g,dp=d6(aU,br+j),false
for x,c in ipairs(u.kids)do dp=dp or c.n==g end
if not dp then return g end
end
return d6(aU,br)
end
u.freeName=c0
local function f2(...)return(n.F[4017]or n.cold(4017,function()return u,aL,f,q,b,v,V end))(...)end
q.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return u,ac,f,q,b,eH,V,Z,T,c0,d_,D,af,b7,f2 end)function u.cure(g,eM)for x,c in ipairs(u.kin)do if c.n==g then c.sick=Z(100)>eM and af()+20+Z(30)or nil end end
end
function u.weekCost()local o=0
for x,c in ipairs(b9())do local p=u.kidAge(c);o=o+(p<7 and 2 or p<16 and 3 or 1)end
return o
end
function u.weekIncome()
local m=u.p
if not m or m.st<2 then return 0 end
local cQ=false
for x,c in ipairs(b9())do if u.kidAge(c)<3 then cQ=true end end
local f0=ab.meanWeeklyWage(v.Cities()[m.cid])or 20
if b.Kin.s.nan then cQ=false end
return cQ and 0 or D(1,ad(f0*0.2))end
local ev={1,3,5,7,9,11,13,15,18}
local ew={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bg(a,ah)if not a.alive then return end
local m=u.p
local dN,dW=u.weekCost(),u.weekIncome()a.cash=a.cash+dW
local dd=R(a.cash,dN);a.cash=a.cash-dd
if ah then ah.family=(ah.family or 0)+dW-dd end
if dd<dN then
for x,c in ipairs(b9())do c.bond=D(0,c.bond-3)end
if m then m.love=D(0,m.love-3)end
a.stress=V((a.stress or 0)+6,0,100)if ah then ah.note=f(false,'There was not enough for the children\'s food and shoes.')end
end
if m then
local dV=af()-(m.seen or 0)local dH=m.cid~=v.S(b.hero)if dV>21 or(dH and dV>10)then m.love=D(0,m.love-(dH and 3 or 2))elseif m.st>=2 and m.love<90 then m.love=m.love+1 end
if m.love<=12 and q.push('leaving',{n=m.n:match('^%S+')or m.n,f=m.f,c=m.cid})then return end
if m.st==2 and m.love>=75 and not m.asked and u.together()and q.push('wedding',{n=m.n:match('^%S+')or m.n,f=m.f})then m.asked=af();return end
if m.asked and af()-m.asked>120 then m.asked=nil end
end
if u.due and af()>=u.due and(not m or u.together())then
u.due=nil
if q.push('born',{f=Z(2)==1,i=Z(8)})then return end
u.due=af()end
for j,c in ipairs(u.kids)do
local p=u.kidAge(c)for x,am in ipairs(ev)do
if p>=am and c.done<am and not c.away then
c.done=am
if p<=am+1 and q.push('k'..am,{n=c.n,f=c.f,k=j})then return end
end
end
end
if af()<u.gap then return end
local ap={}if u.together()then for x,d in ipairs(ew)do ap[#ap+1]={d,{n=m.n:match('^%S+')or m.n,f=m.f}}end end
for j,c in ipairs(u.kids)do
if c.away and u.kidAge(c)>=18 then ap[#ap+1]={(c.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=j}}end
end
for x,c in ipairs(u.kin)do
if not c.sick then
local a6=cj(c)>=62
ap[#ap+1]={a6 and Z(2)==1 and'kin_ill'or Z(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=a.home}}end
end
if#ap>0 and Z(3)==1 then
local E=ap[Z(#ap)]if E[1]~=u.last and q.push(E[1],E[2])then u.last=E[1];u.gap=af()+26+Z(24)end
end
end
local function fw(a)local m=u.p
if m and u.want and not u.due and u.together()and m.love>=50 and(m.f and true or false)~=(a.sex==2)then
if D(m.f and cj(m)or 0,a.sex==2 and L.age(a)or 0)<45 and Z(4)==1 then
u.due=af()+250+Z(25);u.want=false
q.push('expecting',{n=m.n:match('^%S+')or m.n,f=m.f})end
end
for j=#u.kin,1,-1 do
local c=u.kin[j]local p=cj(c)if(c.sick and af()>=c.sick)or(p>=70 and Z(1000)<=(p-66)*2)then
if not q.push('kin_dead',{n=c.n,f=c.f,c=a.home})then break end
table.remove(u.kin,j)
if#u.kin==0 then
a.noKin=true
q.push('kin_house',{c=a.home})ac.syncHousing()end
break
end
end
end
function u.heirs()local B={}for j,c in ipairs(u.kids)do if u.kidAge(c)>=1 then B[#B+1]=j end end
table.sort(B,function(p,z)return u.kids[p].b<u.kids[z].b end)
return B
end
local eA={{false,'dating'},{false,'living together'},{false,'married'}}local function fE(...)return(n.F[4018]or n.cold(4018,function()return n,u,ac,f,b,v,V,T,bZ,d_,D,af end))(...)end
local function eX(...)return(n.F[4019]or n.cold(4019,function()return n,u,f,eA,q,G,b,v,cj,V,Z,T,c0,bZ,D,R,af,fE end))(...)end
local function aA()u.p,u.kids,u.kin,u.want,u.due,u.gap,u.gen,u.sel,u.last,u.adoptDay,u.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function u.begin(a)
aA()q.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local aI=L.age(a)for j,w in ipairs({true,false})do
local p=aI+19+Z(14)if p<78 and not(a.noDad and not w)then u.kin[#u.kin+1]={n=w and f(false,'Mother')or f(false,'Father'),f=w,by=b.year-p}end
end
end
n.reg('family',{reset=aA,week_end=bg,day_step=function(a)local A=b.current()if u.mon~=A then if u.mon then fw(a)end;u.mon=A end
end,extra=function()return{p=u.p,k=u.kids,o=u.kin,w=u.want,d=u.due,g=u.gap,n=u.gen,l=u.last,a=u.adoptDay,m=u.mon}end,
setExtra=function(i)aA()u.p,u.kids,u.kin,u.want,u.due=i.p,i.k or{},i.o or{},i.w or false,i.d
u.gap,u.gen,u.last,u.adoptDay,u.mon=i.g or(b.elapsed or 0)+20,i.n or 1,i.l,i.a,i.m
if not i.o and b.person and(b.elapsed or 0)>0 then u.begin(b.person)end
end,deal_cards=function(aR)local m,g=u.p,#b9()aR[#aR+1]={f(false,'Family: ')..(m and m.n..(g>0 and f(false,', children at home: ')..g or'')or g>0 and f(false,'children at home: ')..g or#u.kin>0 and f(false,'parents')or f(false,'nobody yet')),b.go('family')}
end,screens={family=eX},})
end
do
local b=n.V
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local f=b.L
local v,L,ac,eC,q=b.World,b.Hero,b.Items,b.Store,b.Scene
if not q then return end
local Z=q.dice
local function G(s)return f(s[1],s[2])end
local I={gap=30,mon=nil,workDay=-1,free=300}b.Home=I
local cM={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}I.UP=cM
local cH,dz,er=12,6,4
I.MAX_ROOMS=cH
local dC={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}I.ROOMS=dC
local bT={}for x,P in ipairs(dC)do bT[P[1]]=P end
function I.roomName(c)return c=='empty'and f(false,'Empty room')or G(bT[c][2])end
function I.total(r)local g=0;for x,w in ipairs(I.rooms(r))do g=g+#w end;return g end
function I.count(r,aM)local g=0;for x,w in ipairs(I.rooms(r))do for x,c in ipairs(w)do if c==aM then g=g+1 end end end;return g end
function I.shape(r)local h={};for c,w in ipairs(I.rooms(r))do h[c]=#w end;return h end
local function fR(...)return(n.F[4020]or n.cold(4020,function()return cH,dz end))(...)end
function I.rooms(...)return(n.F[4021]or n.cold(4021,function()return b,fR end))(...)end
local bS={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function I.ownRooms(r)local g=0;for x,w in ipairs(I.rooms(r))do for x,c in ipairs(w)do if not bS[c]then g=g+1 end end end;return g end
function I.roomIncome(...)return(n.F[4022]or n.cold(4022,function()return I,ac,bS,D,ad end))(...)end
local function dg(r,aZ)
local a=b.person
if r.cond<4 then b.err=f(false,'Repair first: the house is below 4.');return false end
if a.cash<aZ then b.err=f(false,'You are short of ')..b.dollars(aZ-a.cash)..'.';return false end
return true
end
function I.setRoom(...)return(n.F[4023]or n.cold(4023,function()return n,I,f,bS,bT,b,V,dg end))(...)end
function I.allLet(r,aM)local g=0
for x,w in ipairs(I.rooms(r))do for x,c in ipairs(w)do if not bS[c]then g=g+1 end end end
local aZ=g*bT[aM][3]return g,aZ,function()
if not dg(r,aZ)then return false end
return n.tx(function()b.person.cash=b.person.cash-aZ
for x,w in ipairs(r.r)do for o,c in ipairs(w)do if not bS[c]then w[o]=aM end end end
return true
end)end
end
function I.canAdd(r,w)local P=I.rooms(r)if not b.Market.hasYard(r)or I.total(r)>=cH then return false end
if w==#P+1 then return w<=er end
return P[w]~=nil and#P[w]<(w==1 and dz or#P[w-1])end
function I.addCost(e,w)return D(16,ad((ac.homePrice(v.Cities()[e])or 300)*(w>1 and 0.19 or 0.22)))end
function I.addRoom(...)return(n.F[4024]or n.cold(4024,function()return n,I,f,b,dg end))(...)end
function I.upName(Q,e)if Q[1]=='stove'then return b.modernTown(e)and f(false,'Radiators')or f(false,'A new stove')end
if Q[1]=='garden'and b.modernTown(e)then return f(false,'Garden and greenhouse')end
if Q[1]=='power'and b.year>=1945 then return f(false,'New wiring')end
return G(Q[2])end
function I.target()local e=v.S(b.hero)if not e then return nil end
for x,r in ipairs(ac.props(e))do if r==b.estate then return r,e end end
return I.here()
end
function I.here()local a,e=b.person,v.S(b.hero)local r=e and ac.ownedHome[e]if r and not r.tenant and a.housing=='own'then return r,e end
end
function I.has(r,c)return r~=nil and I.count(r,c)>0 end
local function ay(r,c)return r and(r.up and r.up[c]or bT[c]and I.count(r,c)>0)end
local function eg(a)local bf,b0=4,0
for o,s in pairs(a.crafts or{})do if s>b0 then bf,b0=o,s end end
return bf,b0
end
function I.buildKey(c)for j,Q in ipairs(cM)do if Q[1]==c then return I.build(j)end end end
function I.build(...)return(n.F[4025]or n.cold(4025,function()return n,I,f,cM,b,V,ay end))(...)end
function I.evening(...)return(n.F[4026]or n.cold(4026,function()return n,L,I,f,b,Z,T,ay,eg end))(...)end
q.ext.cond=function(x,s)local r=I.here();if r then r.cond=V(r.cond+s,1,10);return f(false,'House ')..(s>0 and'+'or'')..s..'.'end end
q.later('leak mice wall lodger orchard guests',104,function()return f,q,b,Z end)local function bg(a,ah)for x,E in ipairs(ac.allProps())do
local e,r=E[1],E[2]local h=v.Cities()[e]if not r.tenant and r.cond>=3 then
local g=I.roomIncome(r,h)if g>0 then
a.cash=a.cash+g;r.wear=(r.wear or 0)+1
if ah then ah.earned=ah.earned+g end
end
end
if ay(r,'garden')and b.current()>=5 and b.current()<=10 and e==v.S(b.hero)then
local a_=eC.swapActiveTown(e)if(a_.locker[1]or 0)<12 then a_.locker[1]=(a_.locker[1]or 0)+2;a_.dirty=true end
end
end
local r=I.here()if r then
local ed=I.count(r,'books')
if ed>0 then local o,b0=eg(a);if b0>0 then L.gainCraft(a,o,R(2,ed))end end
if ay(r,'gym')then L.heal(a,1)end
if ay(r,'office')then L.gainCraft(a,16,1)end
if ay(r,'stove')and(b.current()>=11 or b.current()<=3)then L.heal(a,1)end
if ay(r,'pipes')then L.heal(a,2)end
if ay(r,'nursery')and b.Family then for x,c in ipairs(b.Family.atHome())do c.bond=R(100,c.bond+1)end end
end
if(b.elapsed or 0)<I.gap then return end
local ap={}if r then
ap={'mice','wall'}if r.cond<=7 then ap[#ap+1]='leak';ap[#ap+1]='leak'end
if ay(r,'rent')then ap[#ap+1]='lodger'end
if ay(r,'garden')and(b.current()==9 or b.current()==8)then ap[#ap+1]='orchard';ap[#ap+1]='orchard'end
end
if a.cash>=600 and v.S(b.hero)then ap[#ap+1]='guests'end
if#ap>0 and Z(3)==1 then
local c=ap[Z(#ap)]
if c~=I.last and q.push(c,{})then I.last=c;I.gap=(b.elapsed or 0)+35+Z(30)end
end
end
function I.monthTax(a)local cY=-1
cY=cY+#ac.allProps()return D(0,ad((a.cash-I.free)*0.015))+D(0,cY)*4
end
local function bD(a,ah)
local r=I.here()if r then
if ay(r,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=R(100,a.energy+5)end
if ay(r,'bed')then a.energy=R(100,a.energy+4)end
if ay(r,'kitchen')then a.satiety=R(100,a.satiety+5)end
if ay(r,'living')then a.mood=R(100,(a.mood or 60)+2)end
if ay(r,'gym')then a.stress=D(0,(a.stress or 0)-1)end
if ay(r,'plant')then a.mood=D(0,(a.mood or 60)-2)end
if ay(r,'power')then a.mood=R(100,(a.mood or 60)+2)end
if ay(r,'pipes')then a.stress=D(0,(a.stress or 0)-1)end
if ay(r,'bath')then a.stress=D(0,(a.stress or 0)-3)end
end
local A=b.current()if I.mon~=A then
if I.mon then
local ca=R(a.cash,I.monthTax(a))if ca>0 then a.cash=a.cash-ca;if ah then ah.tax=(ah.tax or 0)+ca end end
end
I.mon=A
end
end
local function e_()local r,e=I.target()if not r then b.screen=v.S(b.hero)and'housing'or'map';return end
b.House.screen(r,e)end
local function aA()I.gap,I.mon,I.workDay,I.last=30,nil,-1,nil end
n.reg('home',{reset=aA,day_step=bD,week_end=bg,extra=function()local bw={}for e,r in pairs(ac.ownedHome)do if r.up then bw[e]=r.up end end
return{u=bw,g=I.gap,m=I.mon,w=I.workDay,l=I.last}end,setExtra=function(i)aA()for e,bw in pairs(i.u or{})do if ac.ownedHome[e]then ac.ownedHome[e].up=bw end end
I.gap,I.mon,I.workDay,I.last=i.g or(b.elapsed or 0)+30,i.m,i.w or-1,i.l
end,screens={home_up=e_},})
end
do
local b=n.V
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local f,aB=b.L,b.roll
local v,ab,aL,L,ac=b.World,b.Civic,b.Know,b.Hero,b.Items
local function G(s)return f(s[1],s[2])end
local a2,dD=6,6
local aQ=a2*dD
local t={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=t
local bc={}local function af()return b.elapsed or 0 end
local function bN()bc={};b.dirty=true end
t.touch=bN
local cf={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local cI={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad'}},{'homes',{false,'Housing'},24,5,{false,'new flats'}},{21,{false,'Market hall'},18,4,{false,'trade under a roof'}},
{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},
{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},{12,{false,'Museum'},-4,4,{false,'a place to go'}},
{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'new flats'}},{'bc',{false,'Business centre'},40,2,{false,'offices and an exchange'},1925},
{13,{false,'Plant'},34,1,{false,'jobs and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}t.MUN=cI
local bj={}
for x,A in ipairs(cI)do bj[tostring(A[1])]=A end
t.MKEY=bj
function t.effect(e,A)local g=b.Politics.big(e,A[3])return G(A[5])..' · '..(g>0 and'+'or'')..b.Purse.short(g)..f(false,'/wk')end
local bQ={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function t.districts(h)return h.ghost and 1 or V(h.class or 1,1,4)end
t.LAND=bQ
local function a8(e)local P=t.own[e];if not P then P={};t.own[e]=P end;return P end
local function d8(j)local B,au={},j-1
local av,o,P=T(au/aQ)*aQ,au%aQ%a2,T(au%aQ/a2)
for dQ=-1,1 do for bp=-1,1 do
local p,z=o+bp,P+dQ
if(bp~=0 or dQ~=0)and p>=0 and p<a2 and z>=0 and z<dD then B[#B+1]=av+z*a2+p+1 end
end end
return B
end
function t.plan(e)local o=bc[e]local b6=b.Past and T(b.Past.ruinLevel(e)/10)*10 or 0
if o and o.y==b.year and o.z==b6 then return o end
local h=v.Cities()[e]local g=t.districts(h)*aQ
o={y=b.year,n=g,z=b6,shown={},at={}}bc[e]=o
local aE=a8(e)local c3=b.Works and b.Works.gone[e]or{}local function bJ(k,c_,ar)local bs=c_ and aQ or g
local d=aB(e*131+ar,811,bs)
for X=0,bs-1 do
local j=(d+X*7-1)%bs+1
if bs%7==0 then j=(d+X-1)%bs+1 end
if not o[j]and not aE[j]then o[j]=k;if k.k then o.at[k.k..':'..k.u]=j end;return j end
end
end
if not h.ghost then
bJ({t='hall'},true,1);if not c3['church:1']then bJ({t='church'},true,2)end
if h.class>=2 then bJ({t='bank'},true,3);if not c3['park:1']then bJ({t='park'},true,4)end;bJ({t='club'},true,5)end
end
local eL=T(g*(h.class==1 and 0.42 or 0.5))local de=0
local bG={}for c=1,23 do local _=h.services and h.services[c]or h.business and h.business[c];if _ then bG[c]=_.open-(b.Works and not ab.private(c)and select(2,b.Works.gains(e,c))or 0)end end
for Q=1,24 do
for c=1,23 do
local _=h.services and h.services[c]or h.business and h.business[c]local bs=c==19 and 24 or c==20 and 12 or 5
if _ and not _.built and Q<=_.count and Q<=bs and(Q==1 or de<eL)then
local aS=false
local a_=c3[c..':'..Q]local d9=not a_ and bG[c]>0
if d9 then bG[c]=bG[c]-1 end
for x,w in ipairs(b.Biz and b.Biz.firms or{})do if w.cid==e and w.acqK==c and w.acqU==Q then aS=true end end
if not aS and(Q==1 and c<=12 or aB(e*17+c*100+Q,816,100)>b6*0.7)then
o.shown[c]=(o.shown[c]or 0)+1
if a_~='x'then bJ({t='obj',k=c,u=Q,open=d9},Q==1 and c~=13,c*100+Q)end
de=de+1
end
end
end
end
local fH=h.d and h.d.poor and h.d.pop and h.d.poor/D(1,h.d.pop)or 0.3
local bw={};for K=1,g/aQ do bw[K]=b.Ward and b.Ward.shift(e,K)or 0 end
for j=1,g do
if not o[j]then
local m=aB(e*977+j,812,100)local r=h.class==1 and 46 or 62
if h.ghost then o[j]={t=m<50 and'ruin'or'wood'}
elseif b6>0 and aB(e*29+j,817,100)<=b6*0.8 then o[j]={t='ruin'}elseif m<=r then o[j]={t='house',c=V(10-aB(e*13+j,813,6)-ad(fH*4)+aB(e+j*3,814,3)+bw[T((j-1)/aQ)+1],1,10)}elseif m<=r+12 then o[j]={t='wood'}elseif m<=r+24 then o[j]={t='free'}
elseif m<=r+34 then o[j]={t='field'}else o[j]={t='ruin'}end
end
end
for j,k in pairs(aE)do if j<=g then o[j]=k.k=='alt'and{t=k.tt,c=k.cc}or{t='own',o=k}end end
return o
end
local function fS(e,w)if(w.acqK or 0)<=0 then return nil end
local aE,c,am=a8(e),w.acqK,nil
for j,k in pairs(aE)do if k.f==w.id then if k.k~='firm'then return nil end;am=j end end
local aq=am and aE[am]if am then aE[am]=nil end
w.acqK=0;bc[e]=nil
local a7=t.plan(e)w.acqK=c;if am then aE[am]=aq end
bc[e]=nil
for j=1,a7.n do local k=a7[j];if k.t=='obj'and k.k==c and k.u==w.acqU then return j,am end end
end
function t.settle(...)return(n.F[4027]or n.cold(4027,function()return ac,t,b,v,d8,a8,aB,fS,bN end))(...)end
function t.rank(e,c,Q)local g=Q
for ar,s in pairs(b.Works and b.Works.gone[e]or{})do local p,z=ar:match('^(%d+):(%d+)$');if s and tonumber(p)==c and tonumber(z)<Q then g=g-1 end end
return g
end
function t.grade(e,c,Q)local h=v.Cities()[e]
local bM=b.Works and b.Works.gone[e]and b.Works.gone[e][c..':'..Q]if bM then return D(1,7-aB(e*7+c*31+Q,821,3)-T((af()-(tonumber(bM)or 0))/130)),b.year end
local aE=Q
if not ab.private(c)then Q=t.rank(e,c,Q)end
local x,_,bC=ab.condition(h,c,Q)
_=_ or 5
if not bC and not ab.private(c)and not h.ghost then
_=_-aB(e*7+c*31+Q,821,4)+1
if b.Mayor then for x,d0 in ipairs(b.Mayor.LINES)do for x,m in ipairs(d0[4]or{})do if m==c then _=_-T(D(0,100-b.Mayor.level(e,d0[1]))/40)end end end end
local j=b.Ward and t.plan(e).at[c..':'..aE]
if j then _=_+ad(b.Ward.shift(e,b.Ward.of(j))*0.7)end
_=V(_,1,10)end
local bD=t.fix[e]and t.fix[e][c..':'..Q]if bD and not bC then _=R(10,_+D(0,4-T((af()-bD)/180)))end
return _,bC
end
local function du(_)return _>=9 and f(false,'excellent')or _>=7 and f(false,'good')or _>=5 and f(false,'fair')or _>=3 and f(false,'poor')or f(false,'dangerous')
end
t.word=du
local function b2(e)return b.Politics and b.Politics.mayorCid==e end
function t.fixCost(e,c,_)return b.Politics.big(e,8+(10-_)*b.Works.wage(e)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function t.repair(...)return(n.F[4028]or n.cold(4028,function()return n,ab,f,t,b,b2,af,bN end))(...)end
function t.revenue(e)local g=0
for x,k in pairs(t.own[e]or{})do if k.k=='m'and not k.w then g=g+b.Politics.big(e,bj[k.s][3])end end
return g
end
function t.store(w)for x,k in pairs(t.own[w.cid]or{})do if k.k=='store'and k.f==w.id and not k.w then return true end end
return false
end
local function dv(e)return ac.homePrice(v.Cities()[e])or 400 end
function t.far(e,j)if j>aQ then return nil end
local o=t.plan(e)if not o.hall then for X=1,aQ do if o[X]and o[X].t=='hall'then o.hall=X;break end end;o.hall=o.hall or 15 end
local p,z=j-1,o.hall-1
return D(math.abs(p%a2-z%a2),math.abs(T(p/a2)-T(z/a2)))end
local et,ez={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function t.near(e,j)local g=t.far(e,j);return g and et[V(g,1,5)]or 1 end
function t.land(e,j)return dv(e)*0.045*b.Ward.land(e,j)*t.near(e,j)*(ez[v.Cities()[e].class or 1]or 1)end
function t.address(e,j)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[t.near(e,j)]or 0)end
function t.landPrice(e,j)local k=t.plan(e)[j]local d=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[k.t]return d and D(8,ad(t.land(e,j)*d+(k.t=='house'and dv(e)*b.Ward.land(e,j)*(0.12+0.04*(k.c or 5))or 0)))
end
local ct
function t.firmNear(e,j)local aE=t.own[e]or{}for x,X in ipairs(d8(j))do
local k=aE[X]if k and k.f and(k.k=='firm'or k.k=='shop'or k.k=='store')then
for g,w in ipairs(b.Biz.firms)do if w.id==k.f and not b.Biz.retail(w)and not w.illegal and w.cond>0 then return w,g end end
end
end
end
ct=t.firmNear
function t.buyLand(...)return(n.F[4029]or n.cold(4029,function()return n,f,t,b,v,a8,bN end))(...)end
local function c2(dX,a5)return b.Works.start(dX,a5 or b.Works.offers(dX)[2])end
function t.clearLand(e,j,a5)local k=a8(e)[j]if not k or k.w or k.k=='lot'and not k.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[k.k]then return false end
return c2(b.Works.plan(e,j,'raze',nil,'me'),a5)
end
function t.buildCost(e,aT,w)if aT=='shop'then return b.Biz.upgradeCost(w)elseif aT=='store'then return 220*(w and b.Biz.size(w)or 1)elseif aT:sub(1,2)=='g:'then return b.Block.price(e,aT)elseif aT=='home'then return ad(dv(e)*0.75)else return b.Block.price(e,'rent')end
end
function t.shopsPlanned(w)local g=0
for x,k in pairs(t.own[w.cid]or{})do if k.k=='shop'and k.f==w.id and k.w then g=g+1 end end
return g
end
function t.canBuild(...)return(n.F[4030]or n.cold(4030,function()return f,t,b,ct,a8 end))(...)end
function t.build(e,j,aT,a5)local as,A=t.canBuild(e,j,aT)if not as then return false,A end
return c2(b.Works.plan(e,j,'build',aT,'me'),a5)end
function t.sellLot(e,j)local k=a8(e)[j]if not k or k.w or k.add or(k.k~='lot'and k.k~='rent'and k.k~='block')then return false end
return n.tx(function()local dT=b.Block.value(e,j)b.person.cash=b.person.cash+dT
a8(e)[j]=(k.k=='rent'or k.k=='block')and nil or(not k.b and{k='clear'}or nil)bN()b.err=f(false,'Sold for ')..b.dollars(dT)..'.'return true
end)end
function t.askSell(...)return(n.F[4031]or n.cold(4031,function()return f,t,b,a8 end))(...)end
function t.canCity(e,j)local k=t.plan(e)[j]if not b2(e)or not(bQ[k.t]or k.t=='own'and k.o.k=='clear')then return false end
if k.t=='house'and(k.c or 5)>2 then return false,f(false,'A sound house stands here. Pull it down first.')end
return true
end
function t.cityBuild(e,j,ar,a5)local as,A=t.canCity(e,j)if not as or not bj[ar]then return false,A end
return c2(b.Works.plan(e,j,'build',ar,'city'),a5)end
function t.site(e)t.settle(e)local a7=t.plan(e)for x,dr in ipairs({'clear','free','ruin','field','wood','house'})do
for j=1,a7.n do
local k=a7[j]if k.t==dr and(dr~='house'or(k.c or 5)<=2)or dr=='clear'and k.t=='own'and k.o.k=='clear'then return j end
end
end
end
function t.autoBuild(e,ar,a5)local j=t.site(e)if not j then return false,f(false,'There is no free land left in the town.')end
return t.cityBuild(e,j,ar,a5)end
function t.menu(e,l,fF,am)
local bH={}for x,A in ipairs(cI)do if not A[6]or b.year>=A[6]then bH[#bH+1]=A end end
local p,z=b.pager(am,#bH,fF)return bH,p,z
end
function t.ownName(k)if k.k=='m'then return k.mn and b.Alive.monument(k.mn)or G(bj[k.s][2])end
if k.k=='block'or k.k:sub(1,2)=='g:'then return b.Block.name(k)end
local aV={floor={false,'A new floor'},firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return G(aV[k.k]or aV.clear)end
local function bg(a,ah)local bA={}for e,aE in pairs(t.own)do
local h=v.Cities()[e]for j,k in pairs(aE)do
if k.w then
if b.Works.tick(e,k,ah)then
k.w,k.mw,k.ct,k.cw,k.st=nil,nil,nil,nil,nil;bc={}local ai=t.ownName(k)
if k.k=='raze'then bA[#bA+1]=function()b.Works.cleared(e,j,k)end
elseif k.k=='shop'then
for x,w in ipairs(b.Biz.firms)do
if w.id==k.f then
local fJ=b.Biz.nextWorkshopProduct(w)b.Plant.rooms(w);w.ext=(w.ext or 0)+1;b.Plant.grow(w);w.cond=R(10,(w.cond or 8)+1)
ai=f(false,'workshop #')..w.level..(w.level<=3 and' ('..fJ..')'or'')..f(false,'. It needs workers')w.lastEvent=f(false,'Opened ')..ai..'.'end
end
elseif k.k:sub(1,2)=='g:'or k.k=='rent'then b.Block.made(k)elseif k.k=='home'then
local ec=ad((ab.monthlyRoomRent(h)or 40)*t.address(e,j))ac.addProp(e,{cond=10,upkeep=D(4,ad(ec*0.18)),tenant=false,rentRate=ec,tp=4,f=1})elseif k.k=='m'then
if k.mv then bA[#bA+1]=function()b.Works.moved(e,k)end
elseif k.s=='social'then local p,z=b.Works.social(e,j);b.Politics.changeApproval(e,p-z);ai=ai..f(false,'. The poor +')..p..f(false,'%, the well-off -')..z..'%'
elseif not k.ci then b.Politics.changeApproval(e,bj[k.s][4])end
local d=tonumber(k.s)if d==1 and h.services and not h.services[1]then ai=ai..f(false,'. It opens with the new year')end
ab.refresh()end
if not k.ci or e==v.S(b.hero)then b.log(f(false,'Building'),f(false,'Finished: ')..ai..'.')end
if ah and not k.ci and not ah.stopReason then ah.stopReason=f(false,'Building finished: ')..ai..'.'end
end
elseif k.k=='rent'and not k.g and h and not h.ghost then b.Block.grid(e,j)end
end
end
for x,aX in ipairs(bA)do aX()end
if#bA>0 then bN();ab.refresh()end
end
t.week=bg
local function fp(...)return(n.F[4032]or n.cold(4032,function()return cf,f,aQ,G,b,v end))(...)end
local function cV(e,j,aJ)
local h,k=v.Cities()[e],t.plan(e)[j]local a,b1=b.person,b2(e)local az={}local function U(c6,aX)if#az<4 then az[#az+1]={c6,aX}end end
local function cc(aX)return function()local as,A=aX();if A or not as then b.err=b.err or not as and(A or f(false,'Not now.'))or nil end end end
local function b5(fu,cT,W)return function()if a.cash<cT then b.err=f(false,'You need ')..b.dollars(cT)..'.';return end
if not b.Week.spend(fu)then return end
n.tx(function()a.cash=a.cash-cT;b.err=W()end)end
end
local function S(g,A)a.stress=D(0,(a.stress or 0)-g);a.mood=R(100,(a.mood or 60)+A)end
local function dL()if b1 then U(f(false,'Build for the town'),function()t.mode='city';b.page=1 end)end
end
local function cw()if b1 then U(f(false,'Decide its fate'),b.go('orders'))end end
local function b8(m)U(m.town and f(false,'Ask the mayor to sell')or f(false,'See the owner'),function()b.Owner.go(e,j)end)end
local function cb(p,ar)return function()b.Works.tender(b.Works.plan(e,j,p,ar,'me'))end end
local function bW(p,ar)return' · '..f(false,'about ')..b.dollars(b.Works.usual(e,b.Works.plan(e,j,p,ar,'me')))end
if k.t=='obj'then
local _,bC=t.grade(e,k.k,k.u)
local ai=k.k==19 and select(2,ab.shopProfile(h,k.u))or k.k>=15 and k.k<=18 and ab.utility(h,k.k)or k.k==13 and(ab.placeName(13):gsub('ы$','')..': '..(h.items[k.u]and v.product(h,k.u)or''))or ab.placeName(k.k)local al=f(false,'Built in ')..ab.yearBuilt(h,k.k,k.u)..f(false,', condition ')..du(_)..', '.._..'/10. '
if not k.open then al=al..f(false,'Closed.')else
local fk=h.services and h.services[k.k]or h.business and h.business[k.k]local g=ab.staff(fk,ab.private(k.k)and k.u or t.rank(e,k.k,k.u))if(g or 0)>0 then al=al..f(false,'Staff ')..g..f(false,'. ')end
if ab.private(k.k)then local d,ca=ab.company(h,k.k,k.u);al=al..f(false,'Turnover ')..b.dollars(ad(d))..f(false,' a year, tax ')..b.dollars(ad(ca))..'.'end
end
if aJ and k.open then
local c=k.k
if c==1 or c==2 then U(f(false,'Study'),function()b.open('edu_law',1)end)
elseif c==3 or c==22 then U(f(false,'See a doctor'),b.go('clinic'))elseif c==5 or c==6 or c==14 then U(f(false,'Tickets'),function()b.open('transit',1)end)elseif c==19 or c==21 then U(f(false,'Go in'),b.go('shop'))elseif c==13 then U(f(false,'Jobs here'),function()b.open('jobs',1)end)
elseif c==20 then U(f(false,'Vacancies'),function()b.open('jobs',2)end)elseif c==9 then U(f(false,'Have a look · 30 min'),b5(30,0,function()S(5,5);return f(false,'You stood and read the plaque. Stress -5.')end))
elseif c==12 then U(f(false,'Visit · 1 h, $1'),b5(60,1,function()S(8,8);if a.museumDay~=af()then a.museumDay=af();L.gainCraft(a,13,1)end;return f(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local m=b.Owner.of(e,j)if m then al=al..(m.town and f(false,' Town property: talk to the mayor.')or f(false,' Owner: ')..m.name..(b.Owner.sells(m)and f(false,', sells.')or'.'));if aJ then b8(m)end end
if b.Works.can(e,j)then cw()end
return ai,al,az
elseif k.t=='own'then
local m=k.o
local ai=t.ownName(m)if m.w then
local aS=m.py~='c'if m.st then
if aS or b1 then U(f(false,'Hire somebody else'),function()b.Works.tender(b.Works.plan(e,j,'go',nil,aS and'me'or'city'))end)end
return ai,f(false,'The contractor vanished with the advance, the work has stopped.'),az
end
if m.cw then
local c4=b.Works.firm(m.cw.f);local au=c4 and(c4.workers>=100 and 20 or c4.workers>=20 and 5)or 1
U(f(false,'Send more: ')..au,cc(function()return b.Works.crew(e,j,au)end))
if m.cw.n>0 then U(f(false,'Recall: ')..R(au,m.cw.n),cc(function()return b.Works.crew(e,j,-R(au,m.cw.n))end))end
return ai,f(false,'Your own people at work: ')..m.cw.n..(m.cw.n>0 and f(false,'. Weeks left: ')..m.w or f(false,'. The work has stopped'))..'.',az
end
return ai,(m.ct and m.ct.n..f(false,', people ')..m.ct.p..'. 'or'')..f(false,'Weeks left: ')..m.w..'.'..(m.ct and m.ct.r>0 and f(false,' Still to pay ')..b.dollars(m.ct.r)..'.'or'')..(m.ct and m.ct.w and f(false,' Stopped: no money.')or'')..(m.mv and f(false,' Then the old building goes.')or''),az
end
if m.k=='m'then
if m.s=='bc'and aJ then U(f(false,'The exchange'),function()b.open('stock',1)end);U(f(false,'Vacancies'),function()b.open('jobs',2)end)end
if(m.s=='park'or m.s=='sq')and aJ then U(f(false,'Take a walk · 1 h'),b5(60,0,function()S(10,6);return f(false,'An hour without hurry. Stress -10.')end))end
cw();local H=b.Owner.of(e,j);if aJ and H then b8(H)end
return ai,(m.mn and f(false,'Bronze, flowers and a pigeon on the head.')or f(false,'Built by the town: ')..t.effect(e,bj[m.s])..'.'),az
elseif m.k=='firm'or m.k=='shop'or m.k=='store'then
local w,g
for X,E in ipairs(b.Biz.firms)do if E.id==m.f then w,g=E,X end end
if not w then return ai,'',az end
U(f(false,'Run the business'),function()b.Biz.selIdx=g;b.open('business',1)end)if b.Plant.has(w)and m.k=='firm'then U(f(false,'The building'),function()b.Plant.open(w)end)end
local fj=not b.Biz.retail(w)and not w.illegal
if m.k=='firm'and aJ then U(f(false,'Close and clear'),function()b.confirm(f(false,'Close it to pull it down?'),w.name..f(false,': you will get ')..b.dollars(b.Biz.liquidationValue(w))..f(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),cc(function()return b.Power.shut(e,j)end),f(false,'Close'))
end)end
if m.k~='firm'and aJ then U(f(false,'Pull down')..bW('raze'),cb('raze'))end
return m.k=='firm'and w.name or ai,f(false,'Cash ')..b.dollars(w.cash)..f(false,', workshops ')..(w.level or 1)..f(false,', gear ')..w.cond..'/10. '
..(not fj and f(false,'Departments are added inside the building.')or b.Plant.total(w)>=b.Plant.limit(w)and f(false,'The plant is complete.')or f(false,'A workshop can be added to the building or put on a neighbouring plot.')),az
elseif m.k=='home'then
local aS=b.Works.homeAt(e,j)if not aS then return ai,'',az end
if aJ then U(f(false,'Manage'),function()b.estate=aS;b.screen='estate'end);U(f(false,'Rooms'),function()b.estate=aS;b.screen='home_up'end);U(f(false,'Floors'),function()b.Block.open(e,j)end);U(f(false,'Pull down')..bW('raze'),cb('raze'))end
return b.Market.homeName(aS),f(false,'Condition ')..aS.cond..'/10. '..(aS.tenant and f(false,'Let to tenants.')or''),az
elseif m.k=='rent'or m.k=='block'then
if aJ then U(f(false,'Floors and rooms'),function()b.Block.open(e,j)end);if not m.add then U(f(false,'Sell'),function()t.askSell(e,j)end)end;U(f(false,'Pull down')..bW('raze'),cb('raze'))end
return ai,f(false,'Tenants pay ')..b.dollars((function()b.Block.grid(e,j);return b.Block.income(e,m)end)())..f(false,' a week, let: ')..(m.oc or 70)..'%.'..(m.add and f(false,' A floor is being built above.')or''),az
elseif m.k=='lot'then
if aJ then
if m.b then U((m.b=='house'and f(false,'Pull down')or m.b=='bld'and f(false,'Pull down')or m.b=='wood'and f(false,'Fell it')or f(false,'Clear'))..bW('raze'),cb('raze'))if m.b=='house'or m.b=='bld'then U(f(false,'Convert it · ')..b.dollars(b.Block.takeCost(e,m.b)),function()b.Block.take(e,j)end)end
else
local w=ct(e,j)local function z(c6,aT)U(c6..bW('build',aT),function()local as,A=t.canBuild(e,j,aT);if as then cb('build',aT)()else b.err=A end end)end
if w and b.Plant.total(w)+t.shopsPlanned(w)<b.Plant.limit(w)then z(f(false,'Workshop'),'shop')end
if w and not t.store(w)then z(f(false,'Warehouse'),'store')end
U(f(false,'Build...'),function()b.Block.raise(e,j)end)end
if#az<4 then U(f(false,'Sell'),function()t.askSell(e,j)end)end
end
return ai,m.b and(f(false,'On it: ')..b.lower(m.bk and ab.placeName(m.bk)~=''and ab.placeName(m.bk)or G(cf[m.bk]or bQ[m.b]))..f(false,'. It must be cleared before building.'))or f(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),az
end
dL();local H=b.Owner.of(e,j);if aJ and H then b8(H)end
return ai,f(false,'Town land.'),az
elseif cf[k.t]then
local c=k.t
local fY=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[c]
if aJ then
if c=='hall'then U(b1 and f(false,'To your office')or f(false,'Go in'),b.go('politics'))elseif c=='bank'then U(f(false,'Go in'),function()b.open('bank',1)end)elseif c=='club'then U(f(false,'Go in'),function()b.open('underworld',1)end)
elseif c=='park'then U(f(false,'Take a walk · 1 h'),b5(60,0,function()S(10,6);return f(false,'An hour without hurry. Stress -10.')end))else U(f(false,'Sit in silence · 30 min'),b5(30,0,function()S(6,3);return f(false,'Candles and silence. Stress -6.')end))end
end
if c=='park'or c=='church'then cw()end
local H=b.Owner.of(e,j);if aJ and H then b8(H)end
return G(cf[c]),G(fY),az
end
local aZ=t.landPrice(e,j)local al=k.t=='house'and(f(false,'Condition ')..du(k.c or 5)..', '..(k.c or 5)..'/10. ')or''
if aZ then
local cr=t.far(e,j)if cr and cr<=3 then al=al..(cr==1 and f(false,'Next to the Town Hall, the dearest land. ')or f(false,'Blocks to the Town Hall: ')..cr..'. ')end
al=al..(b.Works.razeMan(k)>0 and(f(false,'Clearing about ')..b.dollars(b.Works.usual(e,b.Works.plan(e,j,'raze',nil,'me')))..'. ')or'')
local w=ct(e,j)if w then al=al..f(false,'Your plant is next door: a workshop fits here.')end
local m=b.Owner.of(e,j)if m then
local aW=b.Owner.notice(e)[j]al=al..(aW and k.t=='house'and f(false,'For sale: ')..b.lower(G(aW.h[1]))..f(false,', condition ')..aW.cond..f(false,'/10, rooms ')..aW.rooms..'. '
or b.Owner.sells(m)and f(false,'For sale for ')..b.dollars(b.Owner.price(m))..'. 'or f(false,'Not for sale, but you may ask. '))..(m.town and f(false,'Town land.')or f(false,'Owner: ')..m.name..'.')
if aJ then
if aW and k.t=='house'then U(f(false,'Buy · ')..b.dollars(aW.price),function()b.confirm(f(false,'Buy: ')..G(aW.h[1])..'?',f(false,'Condition ')..aW.cond..f(false,'/10, rooms ')..aW.rooms..'.',cc(function()return b.Market.buyHome(e,aW)end),f(false,'Buy'))end)end
b8(m)end
elseif aJ then
U(f(false,'Buy · ')..b.dollars(aZ),function()b.confirm(f(false,'Buy the plot?'),G(bQ[k.t])..'. '..f(false,'Price ')..b.dollars(aZ)..f(false,', you have ')..b.dollars(a.cash)..'.',cc(function()return t.buyLand(e,j)end),f(false,'Buy'))
end)end
if k.t~='house'or(k.c or 5)<=2 then dL()end
if b1 and k.t~='free'then cw()end
end
return G(bQ[k.t]),al,az
end
t.describe=cV
function t.nameOf(e,j)return(cV(e,j,false))end
local function eh()local e=t.cid or v.S(b.hero)
local h=e and v.Cities()[e]if not h then return nil end
return e,h,e==v.S(b.hero)end
function t.show(e,j)t.cid=e;t.mode=nil;t.back=nil
t.settle(e)if j then t.sel=j;t.d=T((j-1)/aQ)+1 end
b.screen='town'end
function t.showFirm(w)
t.settle(w.cid)for j,k in pairs(t.own[w.cid]or{})do if k.k=='firm'and k.f==w.id then return t.show(w.cid,j)end end
t.show(w.cid)end
local function e8(...)return(n.F[4033]or n.cold(4033,function()return f,aQ,G,t,b,v,V,cV,T,fp,b2,eh end))(...)end
local function e6(...)return(n.F[4034]or n.cold(4034,function()return ab,f,t,b,v,b2,R,ad,eh end))(...)end
function t.tags(e)local B,h={},v.Cities()[e]local a=b.person
local da=#ac.props(e)if da>0 then B[#B+1]=da==1 and f(false,'your home')or f(false,'your homes: ')..da elseif ac.lease and ac.lease.cid==e then B[#B+1]=f(false,'rented room')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==e then B[#B+1]=f(false,'job')end
if b.Politics and b.Politics.mayorCid==e then B[#B+1]=f(false,'you are the mayor')end
local bX=0
for x,w in ipairs(b.Biz and b.Biz.firms or{})do if w.cid==e then bX=bX+1;if bX==1 then B[#B+1]=w.name end end end
if bX>1 then B[#B+1]=f(false,'more firms: ')..(bX-1)end
local dK={}for x,o in ipairs(h.cells)do dK[o]=true end
for x,s in ipairs(b.Transit and b.Transit.vehicles or{})do if dK[s.hex]then B[#B+1]=b.Transit.name(s)end end
for x,k in pairs(t.own[e]or{})do if k.k=='lot'or k.k=='rent'then B[#B+1]=f(false,'land');break end end
local m=b.Family and b.Family.p
if m and m.cid==e then B[#B+1]=m.n end
if a and a.home==e and not a.noKin then B[#B+1]=f(false,'family')end
return B
end
local function eI(bD)local g=af()-bD
return g<=0 and f(false,'today')or g<60 and g..f(false,' days ago')or g<720 and T(g/30)..f(false,' months ago')or T(g/365)..f(false,' years ago')
end
local function e4(...)return(n.F[4035]or n.cold(4035,function()return aL,f,t,b,v,eI end))(...)end
local function aA()t.own,t.fix,t.cid,t.sel,t.d,t.mode={},{},nil,nil,1,nil;bc={}end
n.reg('town',{reset=aA,week_end=bg,year_end=function()bc={}end,extra=function()return{o=t.own,f=t.fix}end,
setExtra=function(i)aA()t.own,t.fix=i.o or{},i.f or{}if(next(t.own)or next(t.fix))and#v.Cities()>0 then ab.refresh()end
end,screens={town=e8,town_sum=e6,spots=e4},})
end
do
local b=n.V
local J=b.Iso
local T,R,D,ad,V=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local aB=b.roll
local v=b.World
local at,bF,bY,aY,aH,ae,ak,cU,ao=J.walls,J.flat,J.gable,J.hip,J.round,J.tree,J.line,J.cover,J.P
local aV=6
local bi,bz,dx,dF,cE,dy=40,30,240,130,526,165
local aD={tall={},cache=nil}b.TownArt=aD
local function bd(Q,s,H,K,r,P,eJ,c9)bY(Q,s,Q+H,s+K,r,P,eJ);at(Q,s,Q+H,s+K,0,r,{nl=c9 or 2,wh=4})end
local function aC(Y,a0,aa,aG,r,ff,c9,H)bF(Y,a0,aa,aG,r);at(Y,a0,aa,aG,0,r,{nl=c9,fl=ff,w=H or 2})end
local function eP(Y,aG,aa,el,dw,g)local h={}for c=0,g-1 do
local Q=Y+(aa-Y)*(c+0.5)/g
local i,l=ao(Q,aG,0)for m=0,2 do local p,z=l-el,l-dw;if m%2==1 then p,z=z,p end;h[#h+1]=i-1+m;h[#h+1]=p;h[#h+1]=i-1+m;h[#h+1]=z end
if c<g-1 then local cB,cC=ao(Y+(aa-Y)*(c+1.5)/g,aG,0);h[#h+1]=i+1;h[#h+1]=l-dw;h[#h+1]=cB-1;h[#h+1]=cC-dw;h[#h+1]=cB-1;h[#h+1]=cC-el end
end
J.path(h)end
local function dm(Y,a0,aa,aG,r,P,g)bY(Y,a0,aa,aG,r,P,'v',3)eP(Y+0.02,aG,aa-0.02,1,r-1,g)at(Y,a0,aa,aG,0,r,{})ak({Y-0.04,aG+0.05,0,aa+0.04,aG+0.05,0,aa+0.04,a0,0})end
local function cs(Y,a0,aa,aG)local h={}
local function ee(p,z,o,K,g)for c=0,g do local m=c/g;local Q,s=p+(o-p)*m,z+(K-z)*m;for x,au in ipairs({3,5,0,3})do h[#h+1]=Q;h[#h+1]=s;h[#h+1]=au end end end
ee(Y,aG,aa,aG,7);ee(aa,aG,aa,a0,7)ak(h)end
local function cR(Y,a0,aa,aG,g)local h={}for c=0,g do local Q=Y+(aa-Y)*c/g;local p,z=a0,aG;if c%2==1 then p,z=z,p end;for x,H in ipairs({Q,p,0,Q,z,0})do h[#h+1]=H end end
ak(h)end
local function eb(s)local h={}for c=0,10 do local Q=c/10;for x,H in ipairs({Q,s-0.03,0,Q,s+0.07,0,Q,s+0.04,0,R(1,Q+0.1),s+0.04,0,R(1,Q+0.1),s,0,Q,s,0,Q,s-0.03,0})do h[#h+1]=H end end
ak(h)end
local function bx(Y,aa,s,r,f4)bF(Y,s-0.05,aa,s+0.05,r,0);at(Y,s-0.05,aa,s+0.05,1,r,{nl=f4,wh=3,dark=2})end
local function dI(Y,aa,s,au)local h={}for c=0,6 do local Q=Y+(aa-Y)*c/6;for x,H in ipairs(c%2==0 and{Q,s,au,Q,s+0.1,au-4}or{Q,s+0.1,au-4,Q,s,au})do h[#h+1]=H end end
for x,H in ipairs({aa,s+0.1,au-4,Y,s+0.1,au-4,Y,s,au,aa,s,au})do h[#h+1]=H end
ak(h);cU({Y,s,au,aa,s,au,aa,s+0.1,au-4,Y,s+0.1,au-4})
end
local function cW(Q,s,r)local i,l=ao(Q,s,0)local h={}for m=0,3 do local p,z=l+m*0.6,l+m*0.6-r;if m%2==1 then p,z=z,p end;h[#h+1]=i+m;h[#h+1]=p;h[#h+1]=i+m;h[#h+1]=z end
J.path(h)end
local function bC()local p,z={ao(0.1,0.9,4)},{ao(0.9,0.9,20)}for m=0,1 do J.path({p[1],p[2]-m,z[1],z[2]-m});local o,K={ao(0.1,0.9,22)},{ao(0.9,0.9,2)};J.path({o[1],o[2]-m,K[1],K[2]-m})end
end
local ag={}ag[1]=function(d)ae(0.86,0.86,13);ae(0.62,0.92,12)J.flag(0.5,0.4,24,14);aY(0.14,0.2,0.86,0.58,17,8);cW(0.5,0.58,7);at(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ag[2]=function()J.flag(0.42,0.42,40,10);aH(0.42,0.42,9,9,20,29,'dome')
dm(0.3,0.5,0.56,0.8,15,7,4)aC(0.1,0.16,0.88,0.6,18,2,8);ae(0.85,0.85,13);ae(0.1,0.9,12);return 46
end
ag[3]=function()J.redcross(0.42,0.34,46,13)aC(0.52,0.54,0.88,0.84,13,1,3);aC(0.14,0.16,0.74,0.54,36,4,6);J.car(0.3,0.8,true);ae(0.12,0.78,11);return 56
end
ag[22]=function()J.redcross(0.4,0.4,30,11);aC(0.16,0.2,0.7,0.62,21,2,5);ae(0.84,0.7,15);ae(0.8,0.88,12);ae(0.4,0.86,10);return 40 end
ag[23]=function()bd(0.12,0.18,0.6,0.36,15,10,'u',5);ae(0.84,0.36,15);ae(0.86,0.66,14);ak({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});cs(0.08,0.1,0.94,0.92);return 34 end
ag[4]=function()J.car(0.5,0.88,true);J.flag(0.36,0.36,24,13)bF(0.16,0.18,0.76,0.66,22);cW(0.46,0.66,8)at(0.16,0.18,0.76,0.66,18,22,{dark=1});at(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ag[5]=function()bF(0.14,0.56,0.86,0.8,11,0);bx(0.2,0.5,0.7,7,5);bx(0.55,0.85,0.7,7,5)
ak({0.16,0.8,0,0.16,0.8,11});ak({0.5,0.8,0,0.5,0.8,11});ak({0.84,0.8,0,0.84,0.8,11})aC(0.14,0.16,0.6,0.4,14,1,5,3);ae(0.8,0.28,14);return 24
end
ag[6]=function()bx(0.02,0.3,0.84,9,4);bx(0.34,0.62,0.84,9,4);bx(0.66,0.9,0.84,10,2);eb(0.84)
local i,l=ao(0.5,0.56,33)aY(0.4,0.36,0.6,0.56,40,12);J.path({i-6,l-6,i-2,l-5,i-2,l,i-6,l-1,i-6,l-6,i-4,l-3,i-3,l-4});at(0.4,0.36,0.6,0.56,14,40,{})aY(0.08,0.28,0.92,0.58,14,8);at(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ag[7]=function()bx(0.3,0.62,0.8,8,0);bx(0.64,0.86,0.8,12,1);eb(0.8);bd(0.12,0.14,0.34,0.46,13,8,'v',1);bd(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
ag[8]=function()for c=2,0,-1 do aC(0.12+c*0.26,0.7,0.34+c*0.26,0.84,8+(c%2)*8,1+c%2,0)end
ak({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});ak({0.55,0.6,34,0.55,0.6,18})
bd(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
ag[9]=function(d)for c=0,5 do local p=c*1.05+0.5;if math.sin(p)+math.cos(p)>0 then ae(0.5+0.38*math.cos(p),0.5+0.38*math.sin(p),8)end end
if d%2==0 then
local i,l=ao(0.5,0.5,34);J.path({i,l-13,i-2,l-11,i-2,l-8,i+2,l-8,i+2,l-11,i,l-13,i,l-8,i-4,l-5,i+6,l-9,i-4,l-5,i-2,l,i+2,l,i+3,l-7});aH(0.5,0.5,3,3,8,34)
else aH(0.5,0.5,4,1,8,44)end
aC(0.4,0.4,0.6,0.6,8,1,0);J.disc(0.5,0.5,17);J.disc(0.5,0.5,24)for c=0,5 do local p=c*1.05+0.5;if math.sin(p)+math.cos(p)<=0 then ae(0.5+0.38*math.cos(p),0.5+0.38*math.sin(p),8)end end
return 46
end
ag[10]=function()
local i,l=ao(0.44,0.68,13);J.path({i-7,l-4,i+5,l+3,i+5,l-5,i-7,l-12,i-7,l-4,i-7,l-12,i-1,l-3,i+5,l-5})aY(0.16,0.22,0.74,0.66,20,9);at(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});ae(0.86,0.56,14);ae(0.6,0.88,11);return 36
end
ag[20]=function(d,f9)local r=f9>=1950 and 52 or 34;aC(0.24,0.22,0.68,0.64,r,T(r/7),5);aC(0.16,0.2,0.86,0.8,8,1,7);return r+6 end
ag[11]=function()aY(0.66,0.24,0.84,0.42,42,9);at(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bF(0.12,0.26,0.64,0.68,17);for c=0,2 do local Y,aa=0.16+c*0.16,0.27+c*0.16;ak({Y,0.68,0,Y,0.68,11,aa,0.68,11,aa,0.68,0,Y,0.68,4,aa,0.68,4,aa,0.68,8,Y,0.68,8})end
at(0.12,0.26,0.64,0.68,0,17,{});J.car(0.46,0.88,true);return 54
end
ag[12]=function()dm(0.2,0.14,0.8,0.7,19,12,6);ae(0.12,0.88,11);ae(0.9,0.82,12);return 38 end
ag[13]=function(d,x,x,bM)if not bM then J.smoke(0.2,0.2,60,8);J.smoke(0.4,0.2,50,7)end
aH(0.86,0.72,6,6,0,12,'dome')for c=3,0,-1 do
local Y,aa=0.08+c*0.17,0.25+c*0.17
ak({Y,0.84,14,Y,0.84,23,aa,0.84,14,aa,0.38,14,Y,0.38,23,Y,0.84,23})local p,z={ao(Y,0.84,23)},{ao(Y,0.38,23)};local o,K={ao(aa,0.38,14)},{ao(aa,0.84,14)}J.hatch(p[1],p[2],z[1],z[2],o[1],o[2],K[1],K[2],4);cU({Y,0.84,14,Y,0.84,23,Y,0.38,23,aa,0.38,14,aa,0.84,14})
end
at(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aH(0.2,0.2,4,3,0,60);aH(0.4,0.2,4,3,0,50);cs(0.04,0.04,0.96,0.95);return 62
end
ag[14]=function()local i,l=ao(0.56,0.7,0)J.path({i-20,l-12,i-22,l-20,i-18,l-19,i-13,l-12,i+12,l+3,i+16,l+7,i+10,l+7,i-18,l-9,i-20,l-12})
J.path({i-2,l-5,i+12,l-15,i+17,l-14,i+6,l-1});J.path({i-5,l-2,i-16,l+8,i-11,l+9,i+4,l+3,i-6,l-2,i-15,l+8})J.mark({i-22,l-20,i-18,l-19,i-13,l-12,i+16,l+7,i+10,l+7,i-18,l-9});J.mark({i-2,l-5,i+12,l-15,i+17,l-14,i+6,l-1});J.mark({i-5,l-2,i-16,l+8,i-11,l+9,i+4,l+3})
ak({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for c=0,4 do ak({0.05+c*0.2,0.73,0,0.15+c*0.2,0.73,0})end
bd(0.14,0.1,0.42,0.34,10,10,'v',0);aH(0.78,0.26,3,3,0,22);return 30
end
ag[15]=function(x,x,x,bM)if not bM then J.smoke(0.74,0.6,38,9)end
aH(0.74,0.64,14,9,0,36);aH(0.3,0.72,14,9,0,34)aC(0.16,0.14,0.7,0.4,20,2,6);aH(0.84,0.2,3,2,0,54);return 56
end
ag[16]=function()aH(0.48,0.48,11,13,26,40,'cone')ak({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aH(0.48,0.48,3,3,0,26)
bd(0.1,0.16,0.26,0.24,8,6,'u',1);ae(0.84,0.82,12);ae(0.14,0.82,13);return 68
end
ag[17]=function()for x,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local i,l=ao(o[1],o[2],5);J.path({i-13,l,i+13,l,i,l-8,i,l+8});aH(o[1],o[2],15,15,0,5)end;bd(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
ag[18]=function(d)for x,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local i,l=ao(o[1],o[2],0);local P=o[3]local h={i-P,l,i-P*0.6,l-P*0.5,i-P*0.3,l-P*0.45,i,l-P*0.8,i+P*0.3,l-P*0.55,i+P*0.7,l-P*0.4,i+P,l,i-P,l}J.path(h);for c=0,4 do local p=i-P*0.6+c*P*0.3;J.path({p,l-2-c%3*2,p+4,l-4-c%2*2,p+3,l-1})end
J.mark(h)end
return 18
end
ag[19]=function(d)local r=d%3==0 and 24 or 15
dI(0.18,0.68,0.64,11)if r>20 then bF(0.16,0.22,0.7,0.64,r)else aY(0.16,0.22,0.7,0.64,r,8)end
if r>20 then at(0.16,0.22,0.7,0.64,12,r,{nl=5,wh=5})end
at(0.16,0.22,0.7,0.64,0,R(r,12),{nl=3,w=5,wh=4});if r<=20 then at(0.16,0.22,0.7,0.64,12,r,{})end
ae(0.86,0.5,12);ae(0.5,0.9,10);return r+10
end
ag[21]=function()for x,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do bY(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);ak({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});ak({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});aC(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
ag.hall=function(d)J.flag(0.46,0.5,70,12);aY(0.37,0.42,0.57,0.62,46,24,2)local i,l=ao(0.47,0.62,38);J.path({i-3,l-3,i+3,l,i+3,l+5,i-3,l+2,i-3,l-3,i,l+1,i+1,l-2})at(0.37,0.42,0.57,0.62,10,46,{});aY(0.1,0.2,0.88,0.6,20,9)at(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});ae(0.14,0.86,11);ae(0.86,0.84,12);return 82
end
ag.flat=function(d)aC(0.18,0.22,0.82,0.54,60,9,7);ae(0.3,0.8,12);ae(0.7,0.82,13);J.car(0.5,0.94,d%2==0);return 62 end
ag.bc=function(d)aC(0.3,0.24,0.66,0.58,76,12,6,3);aC(0.16,0.18,0.86,0.76,9,1,8);ak({0.48,0.4,76,0.48,0.4,92});J.car(0.5,0.94,d%2==0);return 92 end
ag.sq=function()for c=0,3 do local p=0.8+c*1.57;ae(0.5+0.36*math.cos(p),0.5+0.36*math.sin(p),12)end;J.disc(0.5,0.5,9);J.disc(0.5,0.5,19);return 24 end
ag.bank=function()dm(0.22,0.2,0.78,0.72,22,10,5);J.car(0.5,0.92,true);return 40 end
ag.club=function(d)local p,z={ao(0.2,0.62,22)},{ao(0.66,0.62,22)}J.path({p[1],p[2],z[1],z[2],z[1],z[2]-9,p[1],p[2]-9,p[1],p[2],p[1]+3,p[2]-3,p[1]+6,p[2]-4,z[1]-5,z[2]-7,z[1]-3,z[2]-3});J.mark({p[1],p[2],z[1],z[2],z[1],z[2]-9,p[1],p[2]-9})
aC(0.14,0.2,0.74,0.64,18,1,0);cW(0.42,0.64,9);ae(0.88,0.7,13);return 34
end
ag.church=function(d)ae(0.86,0.86,14);ae(0.9,0.5,13)if d%2==0 then J.cross(0.3,0.66,56,11);aH(0.3,0.66,8,8,34,46,'dome')else J.cross(0.3,0.66,66,10);aY(0.2,0.56,0.4,0.76,38,28,2)end
at(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});bY(0.34,0.2,0.7,0.72,17,14,'v',3);at(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ag.park=function(d)for x,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do ae(o[1],o[2],o[3])end
local i,l=ao(0.52,0.56,0);J.path({i-6,l-2,i-1,l-2,i+4,l,i+9,l});J.path({i-10,l+2,i-4,l+3})J.disc(0.52,0.56,15,true);J.disc(0.52,0.56,18)for x,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do ae(o[1],o[2],o[3])end
return 26
end
local function fc(...)return(n.F[4036]or n.cold(4036,function()return J,cR,bd,cs,aC,ae end))(...)end
local function f5(d,fW)
local bH={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for c,o in ipairs(bH)do if not(fW and(c+d)%2==0 or J.lod>0 and c%3==2)then ae(o[1],o[2],15+(d*7+c*5)%7,(d+c*3)%5<3)end end
return 26
end
local function fe(d)local r=d%3
if r==0 then cR(0.1,0.1,0.9,0.9,9)elseif r==1 then local h={};for c=0,9 do local s=0.1+c*0.09;local p,z=0.1,0.9;if c%2==1 then p,z=z,p end;for x,H in ipairs({p,s,0,z,s,0})do h[#h+1]=H end end;ak(h)else for c=0,2 do for m=0,2 do if(c+m)%2==0 then aH(0.22+c*0.28,0.22+m*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function fO(...)return(n.F[4037]or n.cold(4037,function()return J,ao,cU,ak end))(...)end
local function ej(d)for c=0,3 do local i,l=ao(0.25+(c*37+d*13)%50/100,0.25+(c*23+d*29)%55/100,0);J.path({i-4,l-4,i-1,l,i-1,l-6,i,l,i+3,l-5})end;return 6 end
local function f1(d)for c=0,2 do local i,l=ao(0.3+c*0.2,0.7-c*0.22+(d+c)%3*0.1,0);J.path({i-12,l,i-7,l-2,i-2,l,i+3,l-2,i+8,l})end;return 2 end
local function f6()ak({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ak({0.3,0.3,55,0.3,0.3,34})
at(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for c=0,4 do ak({0.2+c*0.12,0.66,16,0.2+c*0.12,0.66,30})end
ak({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ak({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local i,l=ao(0.46,0.86,0);J.path({i-9,l,i-3,l-5,i+3,l-5,i+9,l,i-9,l});return 60
end
local function fy(...)return(n.F[4038]or n.cold(4038,function()return b,cR,aY,D,R,aC,ae,at end))(...)end
aD.KIND=ag
local function e7(...)return(n.F[4039]or n.cold(4039,function()return J,ag,ao,b,dI,bC,aH,fc,cs,fe,bY,ak,D,fy,aB,fO,aC,ae,at,ej,f5,f6 end))(...)end
local function fC(e,h,K,j,X)local d=aB(e*53+K*400+(j+9)*20+X+9,843,1000)if K==3 and X-j>=6 or K~=3 and(h.class or 1)<=2 and h.river and X-j>=8 then return f1(d)end
if d%3==0 then ej(d)end
end
local ep={[3]=1,[6]=1,hall=1}local function eK(...)return(n.F[4040]or n.cold(4040,function()return cE,dx,dy,bi,bz,J,aV,dF,e7,ak,D,R,fC end))(...)end
function aD.draw(e,K,a7)local o=aD.cache
if not o or o.plan~=a7 or o.d~=K or o.cid~=e then
local h=v.Cities()[e]
local B,cA
aD.cache=nil
for fs=0,3 do J.lod=fs;B,cA=eK(e,h,K,a7);if#B<=800 then break end;B=nil;J.out={};b.tidy(true)end
J.lod=0
o={plan=a7,d=K,cid=e,out=B,tall=cA}aD.cache=o
end
J.show(o.out)return o
end
function aD.spot(g)local j,X=(g-1)%aV,T((g-1)/aV);return dx+(j-X)*bi,dy+(j+X+1)*bz end
function aD.touch(i,l)local cA=aD.cache and aD.cache.tall or{}for bv=2*aV-2,0,-1 do
for j=D(0,bv-aV+1),R(aV-1,bv)do
local g=(bv-j)*aV+j+1
local eR,dP=aD.spot(g)local bp=math.abs(i-eR)if bp<=bi and l<=dP+bz*(1-bp/bi)and l>=dP-D((cA[g]or 0)*(bp<bi*0.62 and 1 or 0),bz*(1-bp/bi))then return g end
end
end
end
function aD.pick(...)return(n.F[4041]or n.cold(4041,function()return aD,bi,bz,dF,b,T,D end))(...)end
function aD.label(g,d,aE)
local i,l=aD.spot(g)local H=15+T(utf8.len(d)*9.6)local cv,bI=V(i-T(H/2),2,478-H),l+bz-15
if bI+20>cE then bI=cE-20 end
b.cut(cv,bI,H,19);b.box(cv,bI,H,19)if aE then b.ink(cv,bI,4,19)end
b.text(cv+(aE and 5 or 2),bI,d,H-(aE and 6 or 4),16,true)end
function aD.named(k,c_)return ep[k.t=='obj'and k.k or k.t]and c_ end
n.reg('townart',{reset=function()aD.cache=nil end})
end

end