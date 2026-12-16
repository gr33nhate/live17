local F=L17
do
local b=F.V
local M,U,J,ag=F.math.max,F.math.min,F.math.round,F.math.clamp
local d=b.L
local s,ai,Q=b.World,b.Hero,b.Scene
local m=Q.dice
local function I()return b.elapsed or 0 end
local S={next=12,seen={}}b.Days=S
local function W(n,cl,aQ,cm,ce)
return function(l,k)local h=b.Jobs and b.Jobs.current
local D=n==0 and 3+ai.craftLevel(l,h and h.craftId or 3)/12 or l.stats[n]local af=m(11)<=D+1
local A=af and cm or ce
return d(A[1],A[2])..' '..Q.fx(l,af and cl or aQ,k)end
end
Q.ext.skl=function(l,D)local h=b.Jobs and b.Jobs.current;if h then ai.gainCraft(l,h.craftId or 3,D);return d(false,'Skill +')..D..'.'end end
Q.ext.raise=function(l,D)local h=b.Jobs and b.Jobs.current
if h then h.basePay=(h.basePay or h.weeklyPay)+M(1,J(h.weeklyPay*D/100));h.weeklyPay=b.Jobs.effectivePay(l,h.basePay,h.craftId or 3);return d(false,'Pay is now ')..b.dollars(h.weeklyPay)..d(false,' a week.')end
end
Q.ext.fine=function(l,D)local h=b.Jobs and b.Jobs.current;local n=U(l.cash,M(2,J((h and h.weeklyPay or 20)*D/100)));l.cash=l.cash-n;return d(false,'Docked ')..b.dollars(n)..'.'end
Q.ext.bonus=function(l,D)local h=b.Jobs and b.Jobs.current;local n=M(2,J((h and h.weeklyPay or 20)*D/100));l.cash=l.cash+n;return d(false,'A bonus of ')..b.dollars(n)..'.'end
Q.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return d(false,'You are out of work. The days worked were paid.')end end
Q.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
o={{{false,'Catch her and lead her back'},W(3,{skl=3,bonus=10},{energy=-18,mood=-4},{false,'Daisy followed a crust of bread like a banner.'},{false,'Three laps round the post office. Daisy won.'})},
{{false,'Tell the owner'},{stress=5,fame=1},{false,'The owner sighed and showed his key to the post office. They gave it to him long ago.'}}}},d_hail={t={false,'A cloud at the edge'},x={false,'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
o={{{false,'Save the hay to the last'},W(2,{bonus=35,energy=-25},{energy=-30,health=-4},{false,'The last cart rolled under the roof together with the first drop.'},{false,'Everybody got wet, including the hay.'})},
{{false,'Cover what is near and run'},{energy=-8,skl=1},{false,'Half was saved. The other half now smells of river.'}}}},d_change={t={false,'Too much change'},x={false,'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
o={{{false,'Put up a notice'},{fame=5,skl=2,stress=-4},{false,'Four people came. The real one was an old lady: she knew the numbers of the notes.'}},{{false,'Keep it'},{cash=9,mood=-5},{false,'You bought an umbrella. You left it on the bus the same day.'}},
{{false,'Give it to the owner'},{rec=1,skl=1},{false,'The owner counted it twice and looked at you more closely.'}}}},d_queue={t={false,'The last pair'},x={false,'There is one pair of boots on the counter and two people hold one each.'},
o={{{false,'Make peace and sell galoshes to the second'},W(5,{bonus=20,skl=3},{stress=8},{false,'Both left happy: one in boots, the other sure that galoshes are better.'},{false,'Now each has one boot and one word about you.'})},
{{false,'Toss a coin'},{skl=1,mood=4},{false,'The coin landed on its edge. It was shown to customers for a week.'}}}},d_press={t={false,'The wrong sound'},x={false,'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
o={{{false,'Stop it and look'},W(0,{raise=4,skl=3},{fine=15,stress=5},{false,'A crack in the shaft. One more hour and it would have gone for a walk.'},{false,'Nothing was found. The foreman\'s button was floating in the oil.'})},
{{false,'Work on'},W(6,{bonus=20},{hurt='arm',stress=8},{false,'It passed. By evening the sound was right again, or you got used to it.'},{false,'The shaft did go for a walk.'})}}},
d_plan={t={false,'The night before the deadline'},x={false,'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
o={{{false,'Stay till morning'},{bonus=45,energy=-35,stress=8,skl=2},{false,'The three hundred and first piece came at five. Everybody signed it.'}},{{false,'Leave on time'},{mood=5,stress=3},{false,'The plan was met without you, and now the greetings are a little quieter.'}}}},
d_night={t={false,'A night call'},x={false,'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},o={{{false,'Go'},W(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{false,'A girl, seven pounds. They gave her your name, though it does not quite fit.'},{false,'It was hard and close. The mother said thank you, and you did not believe her.'})},
{{false,'Send the midwife'},{stress=4,fame=-2},{false,'The midwife came back with honey and no longer looks you in the eye.'}}}},d_hen={t={false,'A fee with feathers'},x={false,'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
o={{{false,'Take the hen'},{mood=10,satiety=15},{false,'She lives in your kitchen and pays again every morning.'}},{{false,'Let them both go'},{fame=6,stress=-5},{false,'People bow to you in the street. So does the hen.'}}}},
d_dunce={t={false,'The back row'},x={false,'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
o={{{false,'Teach him after classes'},{skl=4,energy=-14,fame=3},{false,'In spring he brought the right solution and asked for a thicker notebook.'}},{{false,'Give him a C and think'},{stress=3},{false,'He was used to C grades. You never got used to this one.'}}}},
d_mother={t={false,'A parent'},x={false,'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},o={{{false,'Offer a fair retake'},W(5,{skl=3,rec=1},{stress=10},{false,'The girl got an A. It turned out she had simply hated that Thursday.'},{false,'Now you are called to the headmaster together with that bag.'})},
{{false,'Change it and take the bag'},{cash=12,mood=-6},{false,'It was jars of pickles. The girl stopped saying hello.'}}}},d_case={t={false,'An awkward witness'},x={false,'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
o={{{false,'Hand the letter to the court'},{fame=8,skl=3,stress=8},{false,'The case was lost. Next week three people came asking for "the honest one".'}},
{{false,'Spill the tea on it'},{bonus=60,stress=14,mood=-8},{false,'You won. Tea has tasted bitter ever since.'}}}},d_rumor={t={false,'A hot story'},x={false,'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
o={{{false,'Check it in time and print'},W(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{false,'There was sand. The mill now has a new miller, and the sand sits in a jar.'},{false,'It was sugar. The miller brought you a cake and a lawyer.'})},
{{false,'Put it off'},{stress=4,skl=1},{false,'A week later a rival printed it. With a mistake in the word "sand".'}}}},d_penny={t={false,'It does not add up'},x={false,'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
o={{{false,'Search all night'},W(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{false,'Behind the eleven cents stood four hundred dollars and a deputy director.'},{false,'By morning everything added up except you.'})},
{{false,'Put in your own'},{cash=-1,stress=2},{false,'It added up. A month later it did not again, by the same eleven.'}}}},d_rider={t={false,'A rider without a ticket'},x={false,'An old man is riding his third round, looking out of the window. His ticket is for one.'},
o={{{false,'Let him ride'},{mood=8,stress=-6},{false,'On the fourth round he pointed at the house where he was born. It is your stop now.'}},{{false,'Put him off by the rules'},{skl=1,mood=-5},{false,'He thanked you and walked along your route.'}}}},
d_road={t={false,'A detour'},x={false,'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},o={{{false,'Take the ford'},W(3,{bonus=35,skl=3},{fine=30,energy=-15},{false,'Water to the hubs, the load dry, the boy fed.'},{false,'Halfway across the boy shouted that the ford was for horses.'})},
{{false,'Thirty miles round'},{energy=-12,skl=1},{false,'You came at nine. The load was in no hurry, unlike its owner.'}}}},d_salt={t={false,'Salt'},x={false,'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
o={{{false,'Save the soup'},W(0,{skl=5,bonus=25},{fine=20,stress=6},{false,'Potatoes, cream, a confident look. They asked for the recipe.'},{false,'The guests drank all the water and two jugs of juice. The soup stayed.'})},
{{false,'Call it seaman\'s soup'},W(5,{fame=5,mood=10},{fame=-3,mood=-4},{false,'A sailor at the third table wept and asked for more.'},{false,'A sailor at the third table objected.'})}}},
d_wall={t={false,'The wall has moved'},x={false,'The plumb line says the wall of the second floor is looking at the river. Inspection is tomorrow.'},o={{{false,'Take it down and build again'},{energy=-30,skl=5,rec=1},{false,'By morning the wall stood straight and you did not.'}},
{{false,'Prop a wardrobe against it'},W(5,{bonus=20},{fine=35,fame=-4},{false,'The committee praised the wardrobe.'},{false,'The committee opened the wardrobe.'})}}},d_wire={t={false,'While you are here'},x={false,'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
o={{{false,'Fix it all'},{energy=-18,skl=4,cash=10,satiety=15},{false,'By evening the house worked, hummed and fed you pies.'}},{{false,'Only what is on the order'},{skl=1,stress=-2},{false,'A week later they called again. The order had nine items and your name.'}}}},
d_bug={t={false,'Friday evening'},x={false,'The program has begun to count wages in degrees. Nobody changed anything, say all those who did.'},
o={{{false,'Stay and find it'},W(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{false,'One comma. You had it framed.'},{false,'By Monday wages were right, but holidays were counted per pound.'})},
{{false,'Restore yesterday\'s version'},{skl=2,stress=2},{false,'It helped. What it was nobody will ever know.'}}}},d_sweep={t={false,'A ring in the leaves'},x={false,'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
o={{{false,'Look for N. and P.'},W(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{false,'N. was found. So was P., but in another house. N. took the ring.'},{false,'The whole district searched and got acquainted. The ring is still with you.'})},
{{false,'Pawn it'},{cash=30,mood=-7},{false,'The pawnbroker read the letters aloud. He could have done it silently.'}}}},d_cut={t={false,'Layoffs'},x={false,'A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
o={{{false,'Work so that it is not you'},W(0,{energy=-15,skl=3},{sack=1,stress=15},{false,'They wrote in a post that nobody held. The accounts are happy.'},{false,'They wrote you in. A fine hand, a light touch.'})},
{{false,'Go and talk to the boss'},W(5,{raise=3,stress=4},{sack=1,stress=12},{false,'He feared that Friday himself. You tore up the list together.'},{false,'"How good that you came by yourself," he said.'})},
{{false,'Leave yourself, with a payoff'},{bonus=250,sack=1},{false,'You were seen off with a cake. Those who stayed looked at it with envy.'}}}},d_strike={t={false,'A strike'},x={false,'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
o={{{false,'Go out and speak for everybody'},W(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{false,'They gave eight per cent, hot water and a kettle.'},{false,'They gave hot water. No tea with it.'})},
{{false,'Stand with the rest in silence'},{fine=20,mood=4},{false,'A week of standing. Even those who had not spoken for years made friends.'}},{{false,'Go back to work'},{bonus=30,fame=-8,mood=-8},{false,'The shop was empty and echoing. For a long time your soup came without the thick part.'}}}},
d_invent={t={false,'On the back of a receipt'},x={false,'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
o={{{false,'Patent it · $25'},function(l,k)if l.cash<25 then b.err=d(false,'You need $25.');return false end;l.cash=l.cash-25;if m(12)<=l.stats[4]then l.cash=l.cash+160;return d(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..Q.fx(l,{fame=5},k)end;return d(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(l)l.cash=M(0,l.cash-2);local z=m(1000);local n=z<=2 and 1000 or z<=30 and 60 or z<=180 and 5 or 0;l.cash=l.cash+n;return n==0 and d(false,'Nothing. The cashier said she had known it.')or n>=1000 and d(false,'A thousand dollars! The cashier sat down.')or d(false,'You won ')..b.dollars(n)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(l,k)if b.Past then b.Past.add(d(false,'A photograph in the square.'))end;return Q.fx(l,{cash=-3,mood=12},k)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},W(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(l,k)local z=m(3);return Q.fx(l,{cash=-6,stress=-12,mood=z==1 and-2 or 14,rec=z==2 and 1 or nil},k)..' '..(z==1 and d(false,'Everybody has become a boss. You said so too.')or z==2 and d(false,'Dull Peters is a director now and remembers who let him copy.')or d(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local bx={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bx[a]={'d_press','d_plan'}end
local ca={'d_cut','d_strike','d_invent'}local b4={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function co(l,aI)local h=b.Jobs and b.Jobs.current
if not l.alive or b.noEvents or not h or(h.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local bD=b.Civic.econState(s.Cities()[h.cid])local bg=({decline=25,stagnant=12,stable=5,boom=2})[bD.id]or 5
if(h.tier or 1)>=3 then bg=bg*0.6 end
if m(10000)>bg*10 then return end
local n=h.weeklyPay
local g=d(false,'You were laid off: ')..(h.employer or'')..d(false,'. You got a week of pay, ')..b.dollars(n)..'.'b.Jobs.quit();l.cash=l.cash+n;l.stress=U(100,(l.stress or 0)+10);S.off={h.cid,I()+(({decline=42,stagnant=28})[bD.id]or 14)}
g=g..d(false,' Good posts in town are taken; for now there is only simple work.')b.log(d(false,'Job'),g)if aI and not aI.stopReason then aI.stopReason=g end
end
function S.shut(aq)return S.off and S.off[1]==aq and I()<S.off[2]and S.off[2]-I()or nil end
local function bp(l,aI)co(l,aI)local aq=s.S(b.hero)if not l.alive or I()<S.next or not aq or(b.EduLaw.prisonDays or 0)>0 or Q.q[1]or b.Trip and b.Trip.away()then return end
local h=b.Jobs and b.Jobs.current
local Z={}local function ae(cx,n,ck)for V,c in ipairs(cx or{})do if not S.seen[c]or I()-S.seen[c]>ck then for V=1,n do Z[#Z+1]=c end end end end
if h then ae(bx[h.craftId or 3],5,400);if(h.weeksWorked or 0)>=8 then ae(ca,1,900)end end
ae(b4,1,900)local c=Z[1]and Z[m(#Z)]if c and Q.push(c,{c=aq})then S.seen[c]=I()end
S.next=I()+17+m(22)end
F.reg('days',{reset=function()S.next,S.seen,S.off=12,{},nil end,week_end=bp,extra=function()return{n=S.next,s=S.seen,o=S.off}end,setExtra=function(f)S.next,S.seen,S.off=f.n or 0,f.s or{},f.o end})
end
do
local b=F.V
local y,U,M,J,ag,al=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp,F.math.abs
local d=b.L
local s,ai,Q,O,b8=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local m=Q.dice
local function C(D)return d(D[1],D[2])end
local function I()return b.elapsed or 0 end
local j={cur=nil,km=0,n=0,best=0}b.Runs=j
local bZ={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aM={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local b_={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aN={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local cb={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'}}function j.mode()local h=O.current;return h and(bZ[h.roleId]or aM[h.craftId]and(h.tier or 1)>=2 and'call')end
function j.away()return j.cur~=nil and j.cur.at~=nil and s.S(b.hero)==j.cur.to end
function j.grade()return 1+U(3,y(j.n/6))end
local function bQ(aq,B)local A,Z=s.Cities()[aq],{}if B=='plane'then
local bq,br=s.xy(A.cells[1])for bF,a in ipairs(s.Cities())do if bF~=aq and not a.ghost and(a.air or a.class>=3)then
local bR,bS=s.xy(a.cells[1]);local E=M(al(bq-bR),al(br-bS));local T={}
for c=0,E do T[c+1]=1+J(bq+(bR-bq)*c/E)+J(br+(bS-br)*c/E)*b.cols end
if E>=4 then Z[#Z+1]={bF,E,T}end
end end
else
local ae,r,c,aG={},{},1,{}for V,a in ipairs(A.cells)do ae[a]=0;aG[a]=0;r[#r+1]=a end
if A.stop and not ae[A.stop]then ae[A.stop]=0;aG[A.stop]=0;r[#r+1]=A.stop end
local bM={[aq]=true}while c<=#r do
local q=r[c];c=c+1
local g=s.S(q)if g and not bM[g]and not s.Cities()[g].ghost and(B~='train'or s.Cities()[g].station)then
bM[g]=true
local T,k={},q
while k and k~=0 do table.insert(T,1,k);k=ae[k]end
if#T>=3 then Z[#Z+1]={g,#T-1,T}end
end
if aG[q]<60 then for E=1,6 do
local h=s.near(q,E)if h and not ae[h]and(B=='train'and s.railed(q,h)or B~='train'and s.road(q,h))then ae[h]=q;aG[h]=aG[q]+1;r[#r+1]=h end
end end
end
end
table.sort(Z,function(k,t)if k[2]~=t[2]then return k[2]<t[2]end;return k[1]<t[1]end)
return Z
end
j.ways=bQ
local function ct(B)local av=b.year>=1955;return B=='plane'and 0.14 or B=='train'and(av and 0.3 or 0.42)or av and 0.42 or 0.65 end
function j.offers()local h,B=O.current,j.mode()if not B then return{}end
local bG=h.cid..':'..I()..':'..B..j.n
if j.day and j.day.k==bG then return j.day.l end
local ad,be=bQ(h.cid,B),{}local aU=B=='call'and 9 or({14,22,34,99})[j.grade()]*(B=='plane'and 2 or 1)while#ad>2 and ad[#ad][2]>aU do ad[#ad]=nil end
for c=1,U(3,#ad)do
local k,t=y((c-1)*#ad/U(3,#ad))+1,y(c*#ad/U(3,#ad))
local p=ad[k+b.roll(h.cid*7+c,I()+j.n,t-k+1)-1]local v=M(1,J(p[2]*ct(B)))be[c]={to=p[1],d=p[2],path=p[3],h=v,pay=M(3,J(h.weeklyPay*((B=='call'and 0.06 or 0.1)+v*0.016))),g=b.roll(h.cid+c,I()+5,#aN)}end
j.day={k=bG,l=be}return be
end
local function bl(a)local k,t=a.path,a.n
local ae,bP=y((a.i-1)*(#k-1)/t)+1,y(a.i*(#k-1)/t)+1
local g={a=ae,b=bP,hill=0,wood=0,water=0}for c=ae+1,bP do
local v=k[c]if v<=b.totalHex and v>=1 then
if s.W(v)then g.water=g.water+1 elseif s.T(v)==3 then g.hill=g.hill+1 elseif s.B(v)==1 then g.wood=g.wood+1 end
if c>1 and s.stream(k[c-1],v)then g.river=true end
local A=s.S(v);if A and c<#k and A~=a.h and A~=a.to and not s.Cities()[A].ghost then g.town=A end
end
end
g.night=(a.clock%24)>=21 or a.clock%24<5
return g
end
local function bo(a)local v=a.path[U(#a.path,y((a.i-0.5)*#a.path/a.n)+1)]
local z=m(10)a.wx=z<=5 and 1 or b.heat(v)<=0 and 4 or z<=8 and 2 or 3
if a.m=='plane'then a.wind={m(5)-3,m(5)-3,m(5)-3}end
end
function j.start(i)local h,l=O.current,b.person
if j.cur then return false end
if j.mode()=='call'and I()<(j.rest or 0)then b.err=d(false,'The next call comes in days: ')..j.rest-I()..'.';return false end
if s.S(b.hero)~=h.cid then b.err=d(false,'A run begins in the town of your job.');return false end
if l.energy<45 then b.err=d(false,'The tired are not let drive: you need 45 energy.');return false end
if(l.illness or 0)>0 or l.inj then b.err=d(false,'The doctor did not let you go.');return false end
if h.lastShiftDay==I()or(b.hour or 8)>12 then b.err=d(false,'Too late today. Runs leave in the morning.');return false end
return F.tx(function()local a={m=j.mode(),h=h.cid,to=i.to,path=i.path,d=i.d,hrs=i.h,pay=i.pay,g=i.g,n=j.mode()=='call'and ag(J(i.d/2),2,4)or ag(J(i.d/3),3,6),i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}if a.m=='call'then j.rest=I()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+m(14)elseif a.m=='plane'then a.pax=4+m(b.year<1950 and 8 or 40)end
j.cur=a;h.lastShiftDay=I();bo(a);b.screen='run'return true
end)end
local aW={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
{{false,'The whole village waits at the gate with an accordion. They seem to take you for someone else.'},{{false,'Make a speech'},{t=15,f=4,m=12},{false,'They clapped. The real inspector came an hour later and got no music.'}},{{false,'Own up'},{m=3},{false,'They were sorry but gave you the pie.'}}},
{{false,'Two signs at the fork, both point one way but name different villages.'},{{false,'Follow the poles'},{t=5},{false,'Poles do not lie, they have no reason to.'}},{{false,'Ask the shepherd'},{t=15,m=6},{false,'The shepherd told you the road, the weather and his first love.'}}},
{{false,'A woman with a basket asks for a lift. Somebody is breathing in the basket.'},{{false,'Give a lift'},{c=1,m=8},{false,'It was a goose. It was going to a wedding and did not yet know as what.'}},{{false,'No room'},{m=-3},{false,'The basket looked after you.'}}},
},lorry={{{false,'A man with a goat is thumbing a lift. The goat eyes your load with interest.'},{{false,'Take both'},{c=2,l=-6,m=8},{false,'He paid in milk and two dollars. The goat tried the invoice.'}},{{false,'Drive on'},{},{false,'The goat stood in the mirror for a long time.'}}},
{{false,'The canvas is flapping: a rope has snapped. Ten minutes to the rain.'},{{false,'Tie the load again'},{t=25,z=4},{false,'The knot was such that they sawed it off at the store.'}},{{false,'I will make it'},{l=-18},{false,'You did not. The upper row is washed now.'}}},
{{false,'The hairpin bend is ahead. An old driver advises the low way, through the meadow.'},{{false,'Through the meadow'},{t=-20,l=-8},{false,'A short cut. The meadow rattled the doors.'}},{{false,'The bend, carefully'},{t=15,z=5},{false,'You took it inch by inch, and a shepherd clapped.'}}},
{{false,'A lorry like yours has stalled. Its owner lies under it and sings.'},{{false,'Help'},{t=35,z=6,f=4,m=8,k=1},{false,'You got it going together. You know the song now too.'}},{{false,'Honk and pass'},{m=-4},{false,'He waved a spanner. Kindly or not is unclear.'}}},
},bus={{{false,'A man with a cake is running to the stop. The riders look at the clock.'},{{false,'Wait'},{t=8,l=8,m=5},{false,'He made it. The cake was shared by the whole bus.'}},{{false,'Close the doors'},{l=-6},{false,'He took the next one. The cake did not.'}}},
{{false,'Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'},{{false,'Move one to the front'},{l=8,z=2},{false,'Now he calls the stops. Louder than you.'}},{{false,'"I am driving, do not disturb"'},{l=-12},{false,'The window went up and down to the terminus.'}}},
{{false,'A woman at the back is unwell: the baby was due on Saturday and has begun now.'},{{false,'Off the route, to the nearest hospital'},{t=35,f=10,l=12,m=14},{false,'You made it. They named the boy after the route number, then thought better.'}},{{false,'Ask for a doctor on board'},{t=12,l=4,z=6},{false,'There was a vet. He said the principle is the same.'}}},
{{false,'A boy rides with no ticket and no grown-ups. "To my granny, she knows."'},{{false,'Take him and see to it'},{t=10,f=3,m=8},{false,'Granny did not know. But she fed you.'}},{{false,'Hand him to the stationmaster'},{m=-3},{false,'The stationmaster taught him dominoes.'}}},
},train={{{false,'A cow on the rails. The whistle did not convince her.'},{{false,'Brake'},{t=12,z=3},{false,'You stopped two yards away. The cow finished reading the sign and left.'}},{{false,'Another whistle and steam'},{l=-7,m=3},{false,'The cow left, offended. The soup fell in the dining car.'}}},
{{false,'The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'},{{false,'Wait'},{t=25},{false,'Twenty minutes later a train that was not in the timetable went by.'}},{{false,'Creep on sight'},{t=8,r=12,z=8},{false,'You passed. The signalman slept with a flag under his cheek.'}}},
{{false,'A hot axle box: smoke under the third carriage and a smell of fried eggs.'},{{false,'Stop and oil it'},{t=22,z=4,k=1},{false,'There really were eggs, the guard was frying them. But the box was hot too.'}},{{false,'Make it to the station'},{l=-20,r=5},{false,'You made it on three wheels and a word of honour.'}}},
{{false,'A girl waves at the crossing: her groom is on the train and he forgot the ring.'},{{false,'Slow down'},{t=6,m=12,f=3},{false,'The ring was handed over on the move, on a poker.'}},{{false,'Against the rules'},{m=-6},{false,'The groom got off at the next stop and walked back.'}}},
},plane={{{false,'The left engine sneezed and fell to thinking. The oil needle creeps down.'},{{false,'Throttle back and spare it'},{t=15,z=6},{false,'The engine got there on its honour and kind words.'}},{{false,'Keep going'},{r=10,fu=-8},{false,'The needle tired before the engine.'}}},
{{false,'A passenger asks to see his house from above. "That one, with the red roof." There are forty.'},{{false,'Circle once'},{t=8,l=10,fu=-6,m=8},{false,'A wife waved a tablecloth. Not his wife, but nice.'}},{{false,'Keep the course'},{l=-3},{false,'He waved at every roof in turn.'}}},
{{false,'A flock of geese at the same height and, it seems, on the same timetable.'},{{false,'Go above'},{fu=-7,z=3},{false,'The leader nodded. Or so it seemed.'}},{{false,'Slip under them'},{r=8,t=-4},{false,'You passed. One review was left on the windscreen.'}}},
{{false,'The radio says: fog is closing the airfield, in an hour only birds will land.'},{{false,'Speed up to be in time'},{t=-15,fu=-12,z=5},{false,'Ten minutes ahead of the birds.'}},{{false,'Fly on instruments'},{z=12,k=2},{false,'The instruments argued, you went by majority.'}}},
},}j.EV=aW
local b7={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function a6(a,ab)local l=b.person
a.late=a.late+(ab.t or 0);a.load=ag(a.load+(ab.l or 0),0,100);a.z=a.z+(ab.z or 0);a.fuel=ag(a.fuel+(ab.fu or 0),0,100)a.used=a.used+M(0,ab.t or 0);a.clock=a.clock+(ab.t or 0)/60
l.cash=l.cash+(ab.c or 0);l.mood=ag((l.mood or 60)+(ab.m or 0),0,100)
if ab.f and b.Politics then b.Politics.addFame(a.h,ab.f)end
if ab.k then ai.gainCraft(l,O.current and O.current.craftId or 19,ab.k)end
if ab.r and m(100)<=ab.r then j.crash(a)end
end
function j.crash(a)local l=b.person
a.load=M(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if m(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and d(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or d(false,'It was not far to the town. Others delivered the load.'))
j.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(l,({'ribs','arm','head','cut'})[m(4)],d(false,'An accident on the run.'))or'')end
function j.risk(a,c)local g,h=bl(a),O.current
local z
if a.m=='plane'then z=c==1 and 3+g.hill*5+(a.wx==3 and 10 or 0)or c==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
z=5+g.hill*4+(g.river and 2 or 0)+(g.night and 5 or 0)+({0,5,8,11})[a.wx]*(a.m=='train'and 0.5 or 1)z=z*({0.4,1,2.2})[c]end
z=z*(1+M(0,a.z-40)/50)*(1.15-ai.craftLevel(b.person,h and h.craftId or 19)/160)return ag(J(z),1,85)end
function j.minutes(a,c)
local bB=a.hrs*60/a.n
if a.m=='plane'then return J(bB*(1-a.wind[c]*0.1))end
return J(bB*({1.25,1,0.8})[c]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function j.go(c)local a=j.cur
if not a or a.ev or a.fin then return false end
return F.tx(function()local g,l=bl(a),b.person
local B,cv=j.minutes(a,c),j.risk(a,c)a.msg=nil
a.late=a.late+B-J(a.hrs*60/a.n*1.04);a.used=a.used+B;a.clock=a.clock+B/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[c])+(g.night and 5 or 0)if a.m=='plane'then a.fuel=a.fuel-J(86/a.n*(1-a.wind[c]*0.1)*(c==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[c]-U(12,g.hill*5)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=d(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else a.fuel=a.fuel-J(80/a.n*({0.85,1,1.4})[c])end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=M(0,a.load-40);a.used=a.used+90;a.msg=d(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else a.late=a.late+60;a.used=a.used+60;a.msg=d(false,'Out of petrol. An hour on foot with a can to a village and back.')end
end
if m(100)<=cv then
local cu=m(3)a.msg=(a.msg and a.msg..' 'or'')..C(b7[a.m][cu])
a.late=a.late+12+m(18);a.load=M(0,a.load-5-m(14))if m(100)<=7 then j.crash(a)end
end
if not l.alive then return true end
if a.m=='bus'and g.town then local n=m(9)-4;a.pax=ag(a.pax+n,2,40)end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=m(3),s=m(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=m(4),g=1}else j.arrive()end
return true
end
bo(a)if m(100)<=55 then
local x=m(4);if x==a.last then x=x%4+1 end
a.ev=x;a.last=x
end
return true
end)end
function j.answer(c)local a=j.cur
local x=a and a.ev and aW[a.m][a.ev]if not x then return false end
return F.tx(function()a.ev=nil;a.msg=C(x[c+1][3]);a6(a,x[c+1][2]);return true end)
end
function j.brake(c)local a=j.cur;local Y=a.fin
local X=ag(4-J((Y.w+Y.s+(Y.wx>1 and 2 or 0))/2.4),1,3)return F.tx(function()a.fin=nil
if c==X then a.load=U(100,a.load+6);a.msg=d(false,'You stopped door to door. The stationmaster saluted.')
elseif c<X then a.late=a.late+8;a.msg=d(false,'You braked early and crept to the platform before the band.')else a.load=M(0,a.load-22);a.msg=d(false,'You overshot the platform by two carriages. The suitcases went on foot.');if c-X>1 and m(12)==1 then j.crash(a)end end
if b.person.alive then j.arrive()end
return true
end)end
function j.land(c)local a=j.cur;local Y=a.fin
return F.tx(function()if c==5 then
if a.fuel<12 then b.err=d(false,'Not enough petrol for another circle.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;Y.w=m(4);return true
end
a.fin=nil
local bI=(c-Y.w)%4
if bI==0 then a.load=U(100,a.load+8);a.msg=d(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif bI==2 then a.load=M(0,a.load-25);a.msg=d(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if m(100)<=5 then j.crash(a)end
else a.load=M(0,a.load-10);a.msg=d(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if b.person.alive then j.arrive()end
return true
end)end
function j.arrive()local a,h,l=j.cur,O.current,b.person
local a3=a.back and a.h or a.to
local a9=M(1,J(a.used/60))if h then h.leaveUntil=I()+y(a9/12)+6 end
l.energy=M(8,l.energy-J(a.z*0.7))a.at=1;a.over=nil;a.used=0
j.quiet=true
local af=b8.ride(a9,'ride',s.Cities()[a3].cells[1])j.quiet=nil
if not af or not l.alive then j.cur=nil;return end
j.km=j.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local av,H=a.late,3
if av>25 then H=H-1 end;if av>90 then H=H-1 end;if a.load<75 then H=H-1 end;if a.load<45 then H=H-1 end
if a.m=='call'then H=a.stars and M(0,a.stars-(H<2 and 1 or 0))or 0 end
H=M(0,H)local aC=J(a.pay*({0.2,0.6,1,1.35})[H+1])j.n=j.n+1;j.best=M(j.best,a.d*10)l.cash=l.cash+aC
local g=({d(false,'The run went badly.'),d(false,'You got there, and that will do.'),d(false,'A good run.'),d(false,'A run like clockwork.')})[H+1]
g=g..' '..(av>5 and d(false,'Minutes late: ')..av or d(false,'On time'))..'. '..C(b_[a.m])..': '..a.load..'%. '..d(false,'Run money ')..b.dollars(aC)..'.'if h then
h.leaveUntil=0;h.shiftsDone=U(6,(h.shiftsDone or 0)+ag(J(a9*2/8),1,4));h.lastShiftDay=I()
local aL=1+H;ai.gainCraft(l,h.craftId or 19,aL);g=g..' '..ai.craftName(h.craftId or 19)..' +'..aL..'.'end
if j.n%6==0 and j.n<=18 then g=g..d(false,' You are trusted with longer runs.')end
b.log(d(false,'Run'),s.title(s.Cities()[a.to])..'. '..g)
j.cur=nil;j.last=(a.msg and a.msg..' 'or'')..g
b.Items.syncHousing();b.screen='run'end
function j.home()local a,l=j.cur,b.person
if not a or not a.at then return false end
if l.energy<30 then b.err=d(false,'Sleep first: you need 30 energy.');return false end
if(b.hour or 8)>16 then b.err=d(false,'They will not let you out at night. In the morning.');return false end
return F.tx(function()local r={};for c=#a.path,1,-1 do r[#r+1]=a.path[c]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev=r,1,nil,1,b.hour,100,0,60,nil,nil
if a.pax then a.pax=5+m(16)end
bo(a);b.screen='run'return true
end)end
function j.locked()return j.cur~=nil and not j.cur.at end
local function cw(a)local cq=b.oy;b.oy=0
local N=a.at and#a.path or U(#a.path,y((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local bK=s.travel(a.path,N,a.m=='plane')local f,e=bK(a.path[N])if a.m=='plane'then
local ao,D=bK(a.path[#a.path]);local E=M(1,((ao-f)^2+(D-e)^2)^0.5)for c=34,U(E,420),22 do local k,t=f+(ao-f)*c/E,e+(D-e)*c/E;local x,Y=k+(ao-f)*12/E,t+(D-e)*12/E
if k>2 and k<478 and x>2 and x<478 and t>90 and t<425 then for r=-1,1 do b.line(k,t+r,x,Y+r)end end end
end
b.cut(f-30,e-21,60,36);b.box(f-30,e-21,60,36);b.box(f-29,e-20,58,34);b.pic(a.m,f,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cq
end
local function a7(f,e,cn,D)b.text(f,e,cn,150,15);b.box(f+136,e+2,84,12);if D>0 then b.ink(f+138,e+4,y(80*U(100,D)/100),8)end
end
local function cf(a)local v=y(a.clock)%24;local B=y(a.clock*60)%60;return(v<10 and'0'or'')..v..':'..(B<10 and'0'or'')..B end
local b3={{false,'Slow'},{false,'Steady'},{false,'Fast'}}local bV={{false,'Low'},{false,'In cloud'},{false,'Above'}}
local b2={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function aT()local a,h=j.cur,O.current
if not a then
local B=j.mode()if not B then b.screen='jobs';return end
b.header(B=='call'and d(false,'Calls to the villages')or d(false,'Runs'),d(false,'leave in the morning · runs ')..j.n..d(false,', km ')..j.km)
local e=80
if j.last then e=b.wrap(j.last,e,444,24,7)+12 end
local Z=j.offers()if#Z==0 then b.wrap(B=='plane'and d(false,'There are no other airfields yet.')or d(false,'Nowhere to go: no town is linked with this one.'),e,444,26)end
for c,i in ipairs(Z)do
b.card(8,e,464,96,function()j.last=nil;j.start(i)end)b.bold(18,e+8,s.title(s.Cities()[i.to]),290,22);b.bold(330,e+8,b.dollars(i.pay),110,22)b.text(18,e+40,i.d*10 ..d(false,' km · hours one way ')..i.h,430,18)
b.text(18,e+66,B=='call'and C(aM[h.craftId])or B=='lorry'and d(false,'load: ')..C(aN[i.g])or B=='train'and d(false,'a passenger train')or B=='bus'and d(false,'with stops on the way')or d(false,'passengers and mail'),430,17)
b.text(446,e+34,'›',20,24)e=e+104
end
if e<560 then b.wrap(B=='call'and d(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or d(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
local a3=a.back and a.h or a.to
cw(a)b.header(s.title(s.Cities()[a.back and a.to or a.h])..' - '..s.title(s.Cities()[a3]),a.at and d(false,'arrived')or cf(a)..' · '..C(cb[a.wx])..d(false,' · km left ')..a.d*10-y(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..d(false,'You are in ')..s.title(s.Cities()[a.to])..(a.late>5 and d(false,', minutes late: ')..a.late or d(false,', on time'))..'. '..d(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,d(false,'Get to work'),function()if b.person.energy<15 then b.err=d(false,'Rest first: you need 15 energy.')else F.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,d(false,'The run home'),a.todo and function()b.confirm(d(false,'Leave without doing the work?'),d(false,'They waited for you. Such a trip is hardly paid.'),j.home,d(false,'Leave'))end or j.home)
b.btn(244,616,228,62,d(false,'Look round the town'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
b.text(16,418,a.late>5 and d(false,'Late, min: ')..a.late or a.late<-5 and d(false,'Early, min: ')..-a.late or d(false,'On schedule'),220,17)
if a.pax then b.text(246,418,d(false,'On board: ')..a.pax,220,17)elseif a.m=='lorry'then b.text(246,418,d(false,'Load: ')..C(aN[a.back and a.g%#aN+1 or a.g]),224,17)end
local bj=a.m=='train'and b.year<1956
a7(16,440,a.m=='lorry'and d(false,'Load is whole')or a.m=='train'and d(false,'Order')or d(false,'Content'),a.load)
a7(246,440,bj and d(false,'Steam')or d(false,'Fuel'),bj and a.st or a.fuel)a7(16,460,d(false,'Tiredness'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.ev then
local x=aW[a.m][a.ev]e=b.wrap(C(x[1]),e,444,22,4)+8
for c=1,2 do b.btn(8,652+(c-1)*62,464,58,C(x[c+1][1]),function()j.answer(c)end)end
return
end
if a.fin then
local Y=a.fin
if a.m=='train'then
e=b.wrap(d(false,'The platform is ahead. The train is ')..C(({{false,'light'},{false,'usual'},{false,'heavy'}})[Y.w])..d(false,', the speed is ')..C(({{false,'low'},{false,'middling'},{false,'full'}})[Y.s])..d(false,', the rails are ')..(Y.wx>1 and d(false,'wet')or d(false,'dry'))..d(false,'. The heavier, faster and wetter, the earlier one brakes.'),e,444,24,5)+10
for c,n in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do b.btn(8,594+(c-1)*60,464,56,C(n),function()j.brake(c)end)end
else
e=b.wrap(d(false,'The strip is below. The wind blows ')..C(b2[Y.w])..d(false,'. One lands into the wind: point the nose where it comes from.'),e,444,24,4)+10
e=586
for c,n in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do b.btn(8+(c-1)%2*236,e+y((c-1)/2)*62,228,56,C(n),function()j.land(c)end)end
b.btn(8,e+124,464,54,d(false,'Circle again · fuel -10'),function()j.land(5)end)
end
return
end
local g=bl(a)local k={}if g.hill>0 then k[#k+1]=d(false,'hills')end
if g.wood>0 then k[#k+1]=d(false,'forest')end
if g.water>0 then k[#k+1]=d(false,'water')end
if g.river and a.m~='plane'then k[#k+1]=d(false,'a bridge')end
if g.night then k[#k+1]=d(false,'night')end
if g.town then k[#k+1]=d(false,'the town of ')..s.title(s.Cities()[g.town])end
e=b.wrap(d(false,'Ahead: ')..(k[1]and table.concat(k,', ')or d(false,'an even road'))..'.',e,444,24,2)+4
e=606
for c=1,3 do
local f=8+(c-1)*156
b.card(f,e,152,96,function()j.go(c)end)
b.bold(f+4,e+8,C((a.m=='plane'and bV or b3)[c]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[c]>0 and d(false,'tail wind ')..a.wind[c]or a.wind[c]<0 and d(false,'head wind ')..-a.wind[c]or d(false,'calm'))or j.minutes(a,c)..d(false,' min'),144,16,true)
b.text(f+4,e+66,d(false,'risk ')..j.risk(a,c)..'%',144,17,true)end
e=e+104
b.btn(8,e,228,56,d(false,'A break · 15 min'),function()if a.z<15 then b.err=d(false,'You are not tired yet.')else F.tx(function()a.z=M(0,a.z-22);a6(a,{t=15});a.msg=nil;return true end)end end)
if bj then b.btn(244,e,228,56,d(false,'Shovel coal'),function()F.tx(function()a.st=a.st+26;a.z=a.z+4;if a.st>100 then a.st=70;a.late=a.late+10;a.load=M(0,a.load-6);a.msg=d(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif a.m~='plane'then b.btn(244,e,228,56,d(false,'Fill up · $2'),function()if not g.town then b.err=d(false,'Petrol is sold in towns. There is none on this leg.');return end
if a.fuel>85 then b.err=d(false,'The tank is full.');return end
if b.person.cash<2 then b.err=d(false,'You need $2.');return end
F.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;a6(a,{t=8});return true end)end)end
end
F.reg('runs',{reset=function()j.cur,j.km,j.n,j.best,j.last,j.day,j.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=j.cur,km=j.km,n=j.n,b=j.best,r=j.rest}end,setExtra=function(f)j.cur,j.km,j.n,j.best,j.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0 end,day_step=function()local a=j.cur;if a and a.at and(not O.current or O.current.cid~=a.h or O.current.leaveUntil and I()>O.current.leaveUntil)then j.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(ak)if j.cur then ak[#ak+1]={d(false,'A run: go back to ')..s.title(s.Cities()[j.cur.h]),b.go('run')}elseif j.mode()and s.S(b.hero)==O.current.cid then if j.mode()~='call'then ak[#ak+1]={d(false,'Take a run'),b.go('run')}elseif I()>=(j.rest or 0)and#j.offers()>0 then ak[#ak+1]={d(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=aT},})
end
do
local b=F.V
local y,U,M,J,ag,al=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp,F.math.abs
local d=b.L
local s,ai,Q,O=b.World,b.Hero,b.Scene,b.Jobs
local m=Q.dice
local function C(D)return d(D[1],D[2])end
local function I()return b.elapsed or 0 end
local o={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=o
local bT={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local b0={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
function o.kind(h)return h and(b0[h.roleId]or bT[h.craftId or 3])end
function o.pick(h)local c=o.kind(h)if c=='cut'then return({'cut','dx','cut','scale'})[m(4)]elseif c=='dx'then return m(2)==1 and'dx'or'scale'elseif c=='scale'and h.roleId==55 then return m(2)==1 and'dx'or'scale'end
return c
end
local function bH()local h=O.current;local n=ai.craftLevel(b.person,h and h.craftId or 3);return n<30 and 1 or n<60 and 2 or 3 end
local w={}o.G=w
local function L(ac,cy)local a,l,h=o.cur,b.person,O.current
a.stars,a.text=ac,cy
b.Odds.xp(2+ac*3)
if a.gig then a.gain=b.Gigs.done(a,ac);return end
local aK=b.Runs and b.Runs.cur
if aK and aK.at and aK.todo then aK.todo,aK.stars=nil,ac end
if#o.log<4 and(ac==3 and m(2)==1 or ac==0 and m(3)==1)then o.log[#o.log+1]={k=a.k,s=ac,d=I()+15+m(40)}end
local g=''o.n=o.n+1;if ac==3 then o.three=o.three+1 end
if h then
local aC=ac>0 and M(1,J(h.weeklyPay*({0.04,0.09,0.16})[ac]))or 0
if aC>0 then l.cash=l.cash+aC;g=d(false,'Extra pay ')..b.dollars(aC)..'. 'end
local aL=({1,1,2,4})[ac+1];ai.gainCraft(l,h.craftId or 3,aL);g=g..ai.craftName(h.craftId or 3)..' +'..aL..'. '
if ac==0 then l.stress=U(100,(l.stress or 0)+8);g=g..d(false,'Stress +8. ')end
if ac==3 then
l.mood=U(100,(l.mood or 60)+8)if b.Politics then b.Politics.addFame(h.cid,2)end
g=g..d(false,'People talk of you. ')if o.three%5==0 then l.hasRec=true;g=g..d(false,'The boss wrote you a reference. ')end
end
end
a.gain=g
b.log(d(false,'Work'),C(w[a.k].name)..': '..({d(false,'a failure'),d(false,'it will do'),d(false,'well done'),d(false,'brilliant')})[ac+1]..'.')end
local function bO(f,e,z,Y)for c=-z,z,2 do local p=y(Y(c));if p>0 then b.ink(f-p,e+c,p*2+1,2)end end end
local function K(cj)return function()F.tx(function()cj(o.cur);return true end)end end
o.finish,o.act=L,K
w.cut={name={false,'An operation'},how={false,'Go down layer by layer. Open vessels (black) bleed: tap one to clamp it. Reach the goal, clamp everything and sew up.'}}
local bt={{false,'Appendicitis'},{false,'A splinter by the rib'},{false,'An ulcer'},{false,'A bladder stone'},{false,'A hernia'}}local bW={{false,'skin'},{false,'fat'},{false,'muscle'},{false,'membrane'},{false,'the goal'}}
local aE={{110,60},{190,40},{280,52},{350,84},{96,128},{352,148},{130,186},{225,200},{310,190}}function w.cut.new(a,G)a.case,a.kg,a.blood,a.deep,a.v,a.drip,a.step,a.lost=m(#bt),45+m(10)*5,100,0,{},2,1,0
for c=1,#aE do a.v[c]=0 end
a.lv=G
end
local function a0(a)local n=0
for c=1,#aE do if a.v[c]==1 then n=n+1 end end
a.blood=a.blood-n*5-(a.awake and 2 or 0);a.lost=a.lost+n*5
if a.blood<=25 then
a.blood=M(0,a.blood)if m(10)<=4 then if b.Politics then b.Politics.addFame(s.S(b.hero)or 1,-3)end;L(0,d(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else L(0,d(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
return true
end
end
local function cp(a,n)for V=1,n do
local aH={};for c=1,#aE do if a.v[c]==0 then aH[#aH+1]=c end end
if#aH>0 then a.v[aH[m(#aH)]]=1 end
end
end
function w.cut.draw(a,e)if a.step==1 then
e=b.wrap(C(bt[a.case])..d(false,'. The patient weighs ')..a.kg..d(false,' kg. One drop of ether for every 5 kg. Too little: they wake. Too much: the heart.'),e,444,25)+14
local aJ=a.kg//5
a.opt=a.opt or(function()local i={aJ,aJ+2+m(2),aJ-2-m(2)};local k=m(3);i[1],i[k]=i[k],i[1];return i end)()for c,n in ipairs(a.opt)do b.btn(8,e+(c-1)*72,464,64,n..d(false,' drops'),K(function()a.step=2;if n<aJ then a.awake=1;a.msg=d(false,'The patient stirs and asks how much longer.')elseif n>aJ then a.blood=80;a.msg=d(false,'The pulse has sunk. The nurses look at you.')else a.msg=d(false,'Sleeping evenly.')end end))end
return
end
b.text(16,e,d(false,'Patient\'s strength'),180,17);b.box(200,e+2,206,14);b.ink(203,e+5,2*a.blood,8);b.text(414,e,a.blood,50,17)e=e+26
local i=b.oy
local am=e+180
local function N(k,p,v)return J(240+math.cos(k)*p*(1+0.05*math.sin(k*3))),J(am+math.sin(k)*v*(1+0.04*math.cos(k*5)))end
local function bL(p,v,n)for r=0,n-1 do local l={};for c=0,36 do local f,P=N(c/36*6.2832,p-r,v-r);l[#l+1]=f;l[#l+1]=P+i end;b.g:polyline(l)end end
b.box(8,e,464,360)for c=0,35 do local x=c/36*6.2832;local f,P=N(x,206,152);local ao,D=N(x+0.05,226+c%3*9,168+c%3*5);if ao>12 and ao<468 and D>e+3 and D<e+357 then b.line(f,P,ao,D)end end
bL(204,150,3)for c=1,a.deep do
local p,v=204-c*27,150-c*20
local n=({40,26,48,20,0})[c]for r=0,n-1 do local x=r/n*6.2832;local f,P=N(x,p+3,v+3);local ao,D=N(x+(c==3 and 0.12 or 0),p+(c==2 and 10 or 17),v+(c==2 and 8 or 13));b.line(f,P,ao,D)end
bL(p,v,c==a.deep and 3 or 1)
end
if a.deep>=5 then bO(240,am,22,function(c)return(484-c*c)^0.5*1.7+c%5 end);b.cut(222,am-9,16,3);b.cut(218,am-5,8,3)end
for c,g in ipairs(aE)do if a.v[c]>0 then
local f,P=g[1]+10,e+26+y(g[2]*1.3)for r=0,2 do b.g:polyline({f-34,P-12+r+i,f-20,P-8+r+i,f-8,P+r+i,f+8,P+1+r+i,f+20,P+8+r+i,f+34,P+6+r+i})end
if a.v[c]==1 then
bO(f,P,13,function(z)return(170-z*z)^0.5 end)b.cut(f-6,P-7,4,4);b.ink(f-3,P+17,7,8);b.ink(f-1,P+14,3,4);b.ink(f+9,P+20,4,5)b.hit(f-34,P-28,68,56,K(function()a.v[c]=2;a.msg=d(false,'The clamp is on.');if m(100)>92+a.lv*2 then a.v[c]=1;a.msg=d(false,'The clamp slipped.')end;a0(a)end),'vessel')
else
for r=0,2 do b.line(f-12+r,P-26,f+5+r,P+12);b.line(f+12+r,P-26,f-5+r,P+12)end
for x=-1,1,2 do local l={};for z=0,8 do l[#l+1]=J(f+x*15+math.cos(z*0.7854)*7);l[#l+1]=J(P-32+math.sin(z*0.7854)*7+i)end;b.g:polyline(l)end
end
end end
e=e+370
b.wrap((a.msg and a.msg..' 'or'')..(a.deep<5 and d(false,'Next: ')..C(bW[a.deep+1])or d(false,'The goal is found and removed'))..'.',e,444,22,2)
e=e+50
if a.deep<5 then b.btn(8,e,228,62,d(false,'Deeper'),K(function()a.deep=a.deep+1;a.msg=nil;cp(a,a.deep==5 and 2 or m(2)+(a.lv==1 and 0 or m(3)==1 and 1 or 0));a0(a)end))else b.btn(8,e,228,62,d(false,'Sew up'),K(function()local bc=0;for c=1,#aE do if a.v[c]==1 then bc=bc+1 end end
if bc>0 then L(1,d(false,'You sewed up while it still seeped inside. It had to be opened again at night. The patient pulled through and took offence.'))
else L(a.blood>=70 and 3 or a.blood>=48 and 2 or 1,d(false,'The last stitch. The patient woke and asked for soup. No soup yet.'))end
end))end
b.btn(244,e,228,62,d(false,'Drip · ')..a.drip,K(function()if a.drip>0 then a.drip=a.drip-1;a.blood=U(100,a.blood+22);a.msg=d(false,'The cheeks grew pink.');a0(a)end end))
end
local bU={{false,'Listen to the chest'},{false,'Thermometer'},{false,'Feel the belly'},{false,'Blood test'},{false,'Look at the throat'},{false,'Ask about food'}}local bv={
{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local ap={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}o.ILL=ap
local bw={{false,'"Doctor, I am weak and nothing pleases me"'},{false,'"The third day I am not myself"'},{false,'"My wife told me to come, so I came"'},{false,'"Nothing hurts, but somehow everywhere"'}}
w.dx={name={false,'Seeing a patient'},how={false,'You may do only a few examinations. Use the findings to rule out illnesses and name one. The fewer, the better.'}}
function w.dx.new(a,G)a.ill,a.seen,a.max,a.tale=m(#ap),{},G==1 and 4 or 3,m(#bw)local i,aa={a.ill},{[a.ill]=true}while#i<5 do local c=m(#ap);if not aa[c]then aa[c]=true;i[#i+1]=c end end
table.sort(i);a.o=i
end
function w.dx.draw(a,e)e=b.wrap(C(bw[a.tale])..d(false,'. Examinations left: ')..a.max-#a.seen..'.',e,444,24,2)+8
for c,x in ipairs(bU)do
local f,u=8+(c-1)%2*236,e+y((c-1)/2)*62
local aS;for V,g in ipairs(a.seen)do if g==c then aS=true end end
b.btn(f,u,228,56,'',not aS and K(function()if#a.seen<a.max then a.seen[#a.seen+1]=c else b.err=d(false,'Time to decide.')end end)or function()end)
b.text(f+6,u+(aS and 6 or 18),C(x),216,17,true);if aS then b.bold(f+6,u+29,C(bv[c][ap[a.ill][c+1]]),216,18,true)end
end
e=e+194
b.bold(16,e,d(false,'Your diagnosis'),300,19);b.btn(330,e-8,142,38,d(false,'Handbook'),K(function()a.book=1 end));e=e+36
for c,q in ipairs(a.o)do
local f,u=8+(c-1)%2*236,e+y((c-1)/2)*60
b.btn(f,u,c==5 and 464 or 228,54,'',K(function()if q==a.ill then L(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d(false,'Right. A week later the patient came back well with a jar of jam.'))
else L(0,d(false,'You treated the wrong thing. It was: ')..b.lower(C(ap[a.ill][1]))..d(false,'. The patient came back in three days, grey and polite.'))end
end))b.text(f+6,u+16,C(ap[q][1]),(c==5 and 464 or 228)-12,19,true)
end
end
local function cd(a)local e=72
for V,q in ipairs(a.o)do
local g=''for c=1,6 do local n=ap[q][c+1];if n>1 then g=g..(g~=''and', 'or'')..C(bv[c][n])end end
b.bold(16,e,C(ap[q][1]),448,20)e=b.wrap(g==''and d(false,'everything else is normal')or g,e+26,444,21,3)+12
end
b.btn(8,622,464,60,d(false,'Back to the patient'),K(function()a.book=nil end))end
local bu={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}w.scale={name={false,'A medicine by prescription'},how={false,'Weigh the powder out. A weight may go to the right pan or to the left one beside the powder: then it is subtracted. Tap a weight to move it.'}}
function w.scale.new(a,G)a.w=G==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.at,a.miss={},{},1,{},0
for c=1,3 do a.need[c]=1+m(G==1 and 12 or 39);a.drug[c]=(m(2)+(c-1)*2-1)%#bu+1 end
for c=1,#a.w do a.at[c]=0 end
end
function w.scale.draw(a,e)local X,ah=a.need[a.i],0
for c,p in ipairs(a.w)do ah=ah+p*a.at[c]end
b.bold(16,e,d(false,'Powder ')..a.i..d(false,' of 3: ')..C(bu[a.drug[a.i]])..' '..X..d(false,' g'),448,22)e=e+40
local bm=ag((ah-X)*3,-34,34)local i=b.oy
b.ink(237,e+14,6,150);b.ink(190,e+164,100,6);b.ink(230,e+6,20,10)
for r=0,2 do b.g:line(90,e+24-bm+r+i,390,e+24+bm+r+i)end
for g=-1,1,2 do
local f,_=240+g*150,e+24+g*bm
b.line(f,_,f-48,_+78);b.line(f,_,f+48,_+78)b.g:polyline({f-56,_+78+i,f-40,_+92+i,f+40,_+92+i,f+56,_+78+i,f-56,_+78+i})local aj=f-40
if g<0 then b.g:polyline({f-22,_+77+i,f-8,_+58+i,f+4,_+54+i,f+22,_+77+i});aj=f+22 end
for c,p in ipairs(a.w)do if a.at[c]==g then local v=12+c*5;b.ink(aj,_+77-v,18,v);b.cut(aj+5,_+80-v,8,2);aj=aj+(g<0 and-20 or 21);if g<0 and aj>f-22 then aj=f-40 end end end
end
b.text(16,e+178,ah==X and d(false,'The scales stand level.')or ah<X and d(false,'The powder is heavier.')or d(false,'The weights are heavier.'),448,20,true)
e=e+212
local n=#a.w
for c,p in ipairs(a.w)do
local f=8+(c-1)*y(468/n)b.btn(f,e,y(468/n)-6,76,'',K(function()a.at[c]=a.at[c]==0 and 1 or a.at[c]==1 and-1 or 0 end))b.bold(f,e+10,p..d(false,' g'),y(468/n)-6,24,true);b.text(f,e+44,a.at[c]==0 and d(false,'in the box')or a.at[c]==1 and d(false,'right')or d(false,'left'),y(468/n)-6,16,true)
end
b.btn(8,e+92,464,64,d(false,'Pour it into the mortar'),K(function()if ah~=X then a.miss=a.miss+al(ah-X)end
a.i=a.i+1;for c=1,n do a.at[c]=0 end
if a.i>3 then
a.i=3
if a.miss==0 then L(3,d(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then L(2,d(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then L(1,d(false,'You had to call it "a tonic".'))
else L(0,d(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))end
w.pipes={name={false,'The network'},how={false,'Turn the pieces by tapping until the line joins the entry at the upper left with the exit at the lower right. The fewer turns, the better.'}}
local aO,aP={0,1,0,-1},{-1,0,1,0}local function bi(B,n)for V=1,n do B=((B<<1)&15)|(B>>3)end;return B end
function w.pipes.new(a,G)a.w,a.h=G==1 and 4 or 5,G==3 and 5 or 4
local p,v=a.w,a.h
local R
for V=1,60 do
local N,aa,T=1,{[1]=true},{1}while N~=p*v do
local i={}
for E=1,4 do local f,e=(N-1)%p+aO[E],y((N-1)/p)+aP[E];if f>=0 and f<p and e>=0 and e<v and not aa[1+f+e*p]then i[#i+1]=1+f+e*p end end
if#i==0 then break end
N=i[m(#i)];aa[N]=true;T[#T+1]=N
end
if N==p*v and(not R or al(#T-(p+v+1))<al(#R-(p+v+1)))then R=T end
end
R=R or(function()local r={};for f=1,p do r[f]=f end;for e=2,v do r[#r+1]=e*p end;return r end)()local B={}for q=1,p*v do B[q]=({5,3,3,7,5})[m(5)]end
local function aR(k,t)local x=t-k;return x==1 and 2 or x==-1 and 4 or x==p and 3 or 1 end
for c,q in ipairs(R)do
local k=c==1 and 4 or aR(q,R[c-1]);local t=c==#R and 2 or aR(q,R[c+1])
B[q]=(1<<(k-1))|(1<<(t-1))end
local X=0
for q=1,p*v do local n=m(4)-1;local cz=B[q];B[q]=bi(cz,n)end
for V,q in ipairs(R)do for n=0,3 do local k=B[q];local c=V;local cr=c==1 and 4 or aR(q,R[c-1]);local cs=c==#R and 2 or aR(q,R[c+1]);if bi(k,n)==(1<<(cr-1))|(1<<(cs-1))then X=X+n;break end end end
a.m,a.need,a.n=B,X,0
end
function w.pipes.lit(a)local p,v,ar,r,c=a.w,a.h,{},{},1
if a.m[1]&8~=0 then r[1]=1;ar[1]=true end
while c<=#r do
local q=r[c];c=c+1
for E=1,4 do if a.m[q]&(1<<(E-1))~=0 then
local f,e=(q-1)%p+aO[E],y((q-1)/p)+aP[E];local h=1+f+e*p
if f>=0 and f<p and e>=0 and e<v and not ar[h]and a.m[h]&(1<<((E+1)%4))~=0 then ar[h]=true;r[#r+1]=h end
end end
end
return ar,ar[p*v]and a.m[p*v]&2~=0
end
function w.pipes.draw(a,e)local ar=w.pipes.lit(a)local g=y(U(420/a.w,440/a.h));local as=y(240-g*a.w/2)b.text(16,e,d(false,'Turns: ')..a.n..d(false,' · a master needs ')..a.need,448,18);e=e+32
b.ink(as-16,e+g/2-5,16,11);b.ink(as+g*a.w,e+g*(a.h-0.5)-5,16,11)for q=1,a.w*a.h do
local f,u=as+(q-1)%a.w*g,e+y((q-1)/a.w)*g
b.box(f,u,g,g)local aF,am,A=f+g/2,u+g/2,7
for E=1,4 do if a.m[q]&(1<<(E-1))~=0 then
local aj,a2=E==4 and f or E==2 and aF or aF-A,E==1 and u or E==3 and am or am-A
local a1,a_=E%2==0 and g/2 or A*2,E%2==1 and g/2 or A*2
b.ink(aj,a2,a1,a_);if not ar[q]then if E%2==0 then b.cut(aj,a2+3,a1,a_-6)else b.cut(aj+3,a2,a1-6,a_)end end
end end
if ar[q]then b.ink(aF-10,am-10,20,20)else b.ink(aF-10,am-10,20,20);b.cut(aF-7,am-7,14,14)end
b.hit(f,u,g,g,K(function()a.m[q]=bi(a.m[q],1);a.n=a.n+1
local V,af=w.pipes.lit(a)if af then L(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,d(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
w.lathe={name={false,'An exact part'},how={false,'Take off what is over, down to size. The coarse tool takes much and unevenly, the fine one little and exactly. Nothing can be put back, and tools grow blunt.'}}
local b6={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local b1={1,2,3,4,3,3,3,[19]=3,[21]=4}function w.lathe.new(a,G)a.over,a.size,a.n,a.max,a.a=26+m(22),40+m(50),0,9-G,bH()end
function w.lathe.draw(a,e)local h=O.current;local A=b6[b1[h and h.craftId or 3]or 3]b.bold(16,e,d(false,'Wanted ')..a.size..d(false,' mm, now ')..a.size+a.over,448,22)
b.text(16,e+30,d(false,'Passes left: ')..a.max-a.n,448,18);e=e+66
local i,p=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-p,300,p*2);b.box(69,e+106-p,298,p*2-2)for c=0,7 do b.line(80+c*36,e+105-p,72+c*36,e+105+p)end
for c=0,18 do b.ink(68+c*16,e+64,9,2);b.ink(68+c*16,e+145,9,2)end
b.g:polyline({368,e+105-y(p)+i,386,e+85-y(p)+i,440,e+85-y(p)+i,440,e+105-y(p)+i,368,e+105-y(p)+i})b.text(372,e+52,d(false,'to'),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bh=({3,2,1})[a.a]local au={{9,3+bh},{4,bh-1>0 and bh-1 or 1},{1,0}}for c=1,3 do
local f=8+(c-1)*156
b.btn(f,e,152,92,'',K(function()local k,t=au[c][1],au[c][2];local bC=M(1,k-t+m(t*2+1)-1)a.over=a.over-bC;a.n=a.n+1;a.msg=d(false,'Taken off ')..bC..d(false,' mm')
if a.over<0 then
if a.over==-1 then L(1,d(false,'A millimetre too thin. They took the part, but made a face.'))else L(0,d(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif a.over==0 then L(3,d(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif a.n>=a.max then L(a.over<=2 and 2 or a.over<=6 and 1 or 0,d(false,'The tool is blunt. Millimetres over: ')..a.over..'.')end
end))b.text(f+4,e+12,C(A[c]),144,16,true);b.bold(f+4,e+50,au[c][2]==0 and'1'or M(1,au[c][1]-au[c][2])..'-'..au[c][1]+au[c][2],144,22,true)end
b.btn(8,e+106,464,58,d(false,'Hand it in as it is'),K(function()L(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,d(false,'Handed in. Millimetres over: ')..a.over..'.')end))
end
local at={1,5,10,25,50,100,200}local bs={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
w.till={name={false,'The queue at the till'},how={false,'Give exact change, with as few coins as you can. Three people are waiting.'}}local function ci(n)local c=0;for q=#at,1,-1 do c=c+n//at[q];n=n%at[q]end;return c end
local function aV(n)return'$'..n//100 ..'.'..(n%100<10 and'0'or'')..n%100 end
function w.till.new(a,G)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for c=1,3 do local bf=G==1 and m(38)*5 or m(380);a.q[c]={bf,bf<=100 and(m(2)==1 and 100 or 200)or bf<=200 and 200 or 500,m(#bs)}end end
function w.till.draw(a,e)local r=a.q[a.i];local ah,n=0,#a.put
for V,c in ipairs(a.put)do ah=ah+at[c]end
e=b.wrap(C(bs[r[3]])..'. '..d(false,'The bill is ')..aV(r[1])..d(false,', given ')..aV(r[2])..'.',e,444,26,2)+10
b.card(8,e,464,96);b.bold(20,e+10,d(false,'On the counter: ')..aV(ah),440,22)
for c,q in ipairs(a.put)do if c<=14 then local f=34+(c-1)*31;local P=e+66;local i=b.oy;local z=9+q;local l={};for k=0,10 do l[#l+1]=J(f+math.cos(k*0.6283)*z);l[#l+1]=J(P+math.sin(k*0.6283)*z+i)end;b.g:polyline(l)end end
e=e+110
for c=1,#at do local f=8+(c-1)%4*117;b.btn(f,e+y((c-1)/4)*78,112,70,c<6 and at[c]..d(false,'c')or'$'..at[c]//100,K(function()if#a.put<14 then a.put[#a.put+1]=c end end))end
b.btn(359,e+78,112,70,d(false,'Take back'),K(function()a.put[#a.put]=nil end))b.btn(8,e+166,464,66,d(false,'Give the change'),K(function()local X=r[2]-r[1]if ah~=X then a.bad=a.bad+1;a.note=d(false,'Last buyer: wrong, it should be ')..aV(X)..'.'else a.more=a.more+n-ci(X);a.note=d(false,'The last buyer is content.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;L(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and d(false,'The queue melted away. Even the lapdog bowed.')or d(false,'You counted it together, aloud, with the whole shop.'))end
end))if a.note then b.text(16,e+246,a.note,448,17,true)end
end
w.ledger={name={false,'Find the mistake'},how={false,'One line is wrong. Find it and tap it. Three sheets, one miss is allowed.'}}
local function bN(a,G)a.r={}local aQ=m(6)for c=1,6 do
local aB=G==1 and m(2)or m(3)local k,t=aB==3 and 2+m(G==3 and 17 or 8)or 10+m(G==1 and 60 or 400),aB==3 and 2+m(8)or 5+m(G==1 and 40 or 300)if aB==2 and t>k then k,t=t,k end
local g=aB==1 and k+t or aB==2 and k-t or k*t
if c==aQ then g=g+({10,-10,1,-1,2})[m(5)]*(g>10 and 1 or 0)+(g<=10 and 1 or 0)end
a.r[c]={k,aB,t,g}end
a.bad=aQ
end
function w.ledger.new(a,G)a.lv,a.i,a.miss=G,1,0;bN(a,G)end
function w.ledger.draw(a,e)b.text(16,e,d(false,'Sheet ')..a.i..d(false,' of 3 · misses ')..a.miss,448,19);e=e+34
b.box(8,e,464,420);b.line(70,e,70,e+420)for c,z in ipairs(a.r)do
local u=e+(c-1)*70
if c>1 then b.line(8,u,472,u)end
b.text(26,u+22,c,40,20);b.bold(90,u+18,z[1]..' '..({'+','-','x'})[z[2]]..' '..z[3]..' = '..z[4],370,26)b.hit(8,u,464,70,K(function()
if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;L(a.miss==0 and 3 or 2,d(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else bN(a,a.lv)end
else a.miss=a.miss+1;b.err=d(false,'This one is right.');if a.miss>=2 then L(a.i>1 and 1 or 0,d(false,'You corrected what was right. Now there are two mistakes.'))end end
end),'line')end
end
local bY={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local aX={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
w.order={name={false,'Everything in order'},how={false,'Remember the order, then repeat it by heart.'}}function w.order.new(a,G)a.s,a.put={},{};local aa={};while#a.s<3+G do local c=m(9);if not aa[c]then aa[c]=true;a.s[#a.s+1]=c end end end
function w.order.draw(a,e)local h=O.current;local aD=not a.gig and h and h.craftId==23 and aX or bY
if not a.go then
e=b.wrap(aD==aX and d(false,'The film tore. Join the pieces like this:')or d(false,'The waiter said it in one breath:'),e,444,26)+12
for c,q in ipairs(a.s)do b.bold(60,e+(c-1)*46,c..'. '..C(aD[q]),380,26)end
b.btn(8,600,464,70,d(false,'Got it'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',K(function()a.go=1 end));return
end
b.text(16,e,d(false,'What was number ')..#a.put+1 ..'?',448,21);e=e+36
for c=1,#a.s do b.box(8+(c-1)*77,e,72,40);if a.put[c]then b.text(10+(c-1)*77,e+12,C(aD[a.put[c]]),68,14,true)end end
e=e+60
for q=1,9 do b.btn(8+(q-1)%3*156,e+y((q-1)/3)*92,152,84,C(aD[q]),K(function()a.put[#a.put+1]=q
if#a.put==#a.s then
local af=0;for c=1,#a.s do if a.s[c]==a.put[c]then af=af+1 end end
local bd=#a.s-af
L(bd==0 and 3 or bd<=2 and 1 or 0,bd==0 and d(false,'Word for word. Somebody at the third table wept with pleasure.')or aD==aX and d(false,'The wedding came before they met. The hall decided it was art.')or d(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local aY={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}w.truth={name={false,'Testimonies'},how={false,'One is guilty. It is known how many told the truth. Find the guilty one.'}}
local function bn(a,ax)local n=0;for c=1,4 do local g=a.s[c];local D;if g[1]==1 then D=ax==g[2]elseif g[1]==2 then D=ax~=g[2]else D=ax==g[2]or ax==g[3]end;if D then n=n+1 end end;return n end
o.truths=bn
function w.truth.new(a,G)for V=1,400 do
a.s={}for c=1,4 do local A=m(G==1 and 2 or 3);local k=m(4);local t=k%4+1;if A==2 and m(2)==1 then k=c end;a.s[c]={A,k,t}end
a.n=m(2)==1 and 1 or G==1 and 3 or m(3)local a8,ax=0,0
for H=1,4 do if bn(a,H)==a.n then a8=a8+1;ax=H end end
if a8==1 then a.who=ax;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for H=1,4 do if bn(a,H)==2 then a.who=H end end end
a.lives=2;a.loot=m(4)end
local bX={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}function w.truth.draw(a,e)e=b.wrap(d(false,'Missing: ')..C(bX[a.loot])..d(false,'. Told the truth: ')..a.n..d(false,' of 4.'),e,444,26,3)+14
for c=1,4 do
local g=a.s[c]b.card(8,e,464,92,K(function()if c==a.who then L(a.lives==2 and 3 or 2,d(false,'It all fits. The guilty one sighed and asked where you had been before.'))else a.lives=a.lives-1;if a.lives==0 then L(0,d(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else b.err=d(false,'It does not fit. One answer is left.')end end
end))b.bold(20,e+12,C(aY[c]),430,20)local k,t=C(aY[g[2]]),C(aY[g[3]])b.text(20,e+48,g[1]==1 and d(false,'"Guilty: ')..b.lower(k)..d(false,'"')or g[1]==2 and(g[2]==c and d(false,'"It was not me"')or d(false,'"Certainly not: ')..b.lower(k)..d(false,'"'))or d(false,'"Either ')..b.lower(k)..d(false,' or ')..b.lower(t)..d(false,'"'),440,19)
e=e+100
end
b.text(16,e+4,d(false,'Tap the guilty one.'),448,18,true)end
w.field={name={false,'In one pass'},how={false,'Cover every square without stepping on any twice. Tap a neighbouring square. Tapping the last one takes a step back.'}}
function w.field.new(a,G)local p,v=5,G==1 and 4 or 5
local R
for V=1,80 do
local N=m(p*v);local aa,T={[N]=true},{N}while true do
local i,a5={},9
for E=1,4 do
local f,e=(N-1)%p+aO[E],y((N-1)/p)+aP[E];local h=1+f+e*p
if f>=0 and f<p and e>=0 and e<v and not aa[h]then
local n=0;for x=1,4 do local k,t=f+aO[x],e+aP[x];if k>=0 and k<p and t>=0 and t<v and not aa[1+k+t*p]then n=n+1 end end
if n<a5 then a5,i=n,{h}elseif n==a5 then i[#i+1]=h end
end
end
if#i==0 then break end
N=i[m(#i)];aa[N]=true;T[#T+1]=N
end
if#T>=p*v-5 and#T<=p*v-1 and(not R or#T<#R)then R=T elseif not R and#T==p*v then a.full=T end
end
R=R or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=p,v,{R[1]},#R,0
a.free={};for q=1,p*v do a.free[q]=0 end;for V,q in ipairs(R)do a.free[q]=1 end
a.best=R
end
function w.field.draw(a,e)local g=84;local as=30;local a4=O.current and O.current.craftId==8
b.text(16,e,d(false,'Covered ')..#a.p..d(false,' of ')..a.all..d(false,' · steps back ')..a.back,448,18);e=e+30
local bk={};for c,q in ipairs(a.p)do bk[q]=c end
local i=b.oy
for q=1,a.w*a.h do
local f,u=as+(q-1)%a.w*g,e+y((q-1)/a.w)*g
if a.free[q]==0 then
if a4 then b.g:polyline({f+14,u+64+i,f+30,u+34+i,f+48,u+26+i,f+70,u+64+i,f+14,u+64+i});b.line(f+48,u+26,f+44,u+62)else b.box(f+16,u+22,52,46);b.g:polyline({f+10,u+24+i,f+42,u+6+i,f+74,u+24+i});b.ink(f+36,u+46,12,22)end
else
b.box(f,u,g,g)if bk[q]then for c=1,6 do b.ink(f+6,u+c*12-2,g-12,2)end elseif a4 then for c=0,5 do local k,t=f+14+c%3*24,u+24+y(c/3)*32;b.line(k,t,k,t+14);b.line(k,t+4,k-5,t-2);b.line(k,t+4,k+5,t-2)end
else for c=0,4 do b.line(f+14+c*13,u+30+c*17%29,f+22+c*13,u+34+c*17%29)end end
b.hit(f,u,g,g,K(function()local bb=a.p[#a.p]if#a.p>1 and(q==a.p[#a.p-1]or q==bb)then a.p[#a.p]=nil;a.back=a.back+1;return end
if bk[q]then return end
local cg,ch=al((q-1)%a.w-(bb-1)%a.w),al(y((q-1)/a.w)-y((bb-1)/a.w))if cg+ch~=1 then b.err=d(false,'Only to the next square.');return end
a.p[#a.p+1]=q
if#a.p==a.all then L(a.back<=1 and 3 or a.back<=8 and 2 or 1,a4 and d(false,'The field lies as if combed. The rooks came to check and approved.')or d(false,'The block is done, and no dog was met twice.'))end
end),'cell')end
end
local N=a.p[#a.p];local f,u=as+(N-1)%a.w*g,e+y((N-1)/a.w)*g
b.cut(f+24,u+16,36,54);b.box(f+24,u+16,36,54);s.drawMan(f+42,u+30,b.ink,2)b.btn(8,e+a.h*g+14,464,54,d(false,'Leave it at that'),K(function()L(a.all-#a.p<=2 and 1 or 0,d(false,'Squares left: ')..a.all-#a.p..'. '..d(false,'Tomorrow they will say it was meant so.'))end))
end
w.tune={name={false,'A melody'},how={false,'Look at the notes and remember how high they stand. Then they are hidden and you play them on five keys. Three phrases.'}}
local function bJ(n)local r,c={},m(5);for q=1,n do r[q]=c;local g=m(3)==1 and 2 or 1;c=c+(m(2)==1 and g or-g);if c<1 then c=1+g elseif c>5 then c=5-g end end;return r end
function w.tune.new(a,G)a.n,a.i,a.bad,a.put,a.look=3+G,1,0,{},1;a.q=bJ(a.n)end
function w.tune.draw(a,e)b.text(16,e,d(false,'Phrase ')..a.i..d(false,' of 3 · mistakes ')..a.bad,448,18)b.card(8,e+28,464,190)for c=0,4 do b.ink(22,e+70+c*24,436,1)end
local az=a.look and a.q or a.put
for c,D in ipairs(az)do
local f,aA=20+(c-0.5)*436/#a.q,e+70+(5-D)*24
for r=-7,7 do local p=J((1-(r/8)^2)^0.5*10);b.ink(f-p+y(-r/3),aA+r,p*2,1)end
b.ink(f+9,aA-42,2,42);if c%3==0 then b.line(f+10,aA-42,f+20,aA-28);b.line(f+10,aA-41,f+20,aA-27)end
end
if a.look then
b.wrap(d(false,'Remember where the tune goes: up, down, over a step.'),e+236,444,27)
b.btn(8,e+330,464,74,d(false,'I have it, I play'),K(function()a.look=nil end));return
end
b.text(16,e+228,a.note or d(false,'Play: low notes on the left, high on the right.'),448,18)for c=1,5 do local f=8+(c-1)*93
b.box(f,e+260,90,190);b.box(f+1,e+261,88,188);if c>1 then b.ink(f-24,e+260,45,104)end
b.hit(f,e+260,90,190,K(function()local n=#a.put+1
if a.q[n]==c then a.put[n]=c;a.note=nil else a.bad=a.bad+1;a.note=d(false,'Off key! The note should be ')..(a.q[n]>c and d(false,'higher.')or d(false,'lower.'))end
if#a.put==#a.q then
if a.i==3 then L(a.bad==0 and 3 or a.bad<=2 and 2 or a.bad<=5 and 1 or 0,a.bad<=2 and d(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or d(false,'The melody did not know itself at once. But it did.'))
else a.i,a.put,a.look,a.q=a.i+1,{},1,bJ(a.n)end
end
end),d(false,'key ')..c)end
end
w.quiz={name={false,'Curious people'},how={false,'You are asked about the towns and things of this world. The map knows the answers. Three questions.'}}
local function bz()local az,A,i={},s.Cities(),{}for c,a in ipairs(A)do if not a.ghost then az[#az+1]=c end end
local function aw(af)for V=1,60 do local c=az[m(#az)];local aa;for V,f in ipairs(i)do if f==c then aa=true end end;if not aa and(not af or af(A[c]))then return c end end end
local ba=m(4)if ba==1 then
for c=1,3 do i[c]=aw()end
if#i==3 then local t=1;for c=2,3 do if A[i[c]].pop>A[i[t]].pop then t=c end end;return{d(false,'Which of these towns is the largest?'),s.title(A[i[1]]),s.title(A[i[2]]),s.title(A[i[3]]),r=t}end
elseif ba==2 then
local n=s.country(b.hero);local ad=s.Countries();n=m(2)==1 and n or ad[m(b.nations)]i[1]=n.cap;i[2],i[3]=aw(),aw()if i[2]and i[3]then local g=m(3);local an={s.title(A[i[2]]),s.title(A[i[3]])};table.insert(an,g,s.title(A[i[1]]));return{d(false,'What is the capital of ')..s.title(n)..'?',an[1],an[2],an[3],r=g}end
elseif ba==3 then
local k=aw(function(a)return a.now>0 and a.items[1]end)if k then local H=A[k].items[1];i[1]=k;i[2]=aw(function(a)for V,f in ipairs(a.items)do if f==H then return false end end return true end);i[3]=aw(function(a)for V,f in ipairs(a.items)do if f==H then return false end end return true end)
if i[2]and i[3]then local g=m(3);local an={s.title(A[i[2]]),s.title(A[i[3]])};table.insert(an,g,s.title(A[k]));return{d(false,'Where do they make: ')..b.lower(s.goods(H))..'?',an[1],an[2],an[3],r=g}end end
end
local f,e=s.xy(b.hero);local function aU(c)local k,t=s.xy(s.cityHex(c));return(k-f)^2+(t-e)^2 end
i={};for c=1,3 do i[c]=aw(function(a)return a.cells[1]~=b.hero end)end
if#i<3 then return{d(false,'How many days are in a leap year?'),'365','366','367',r=2}end
local t=1;for c=2,3 do if aU(i[c])<aU(i[t])then t=c end end
return{d(false,'Which town is nearest to this place?'),s.title(A[i[1]]),s.title(A[i[2]]),s.title(A[i[3]]),r=t}
end
function w.quiz.new(a)a.i,a.ok,a.q=1,0,bz()end
function w.quiz.draw(a,e)local b9={{false,'A lady with a guidebook'},{false,'A boy who writes everything down'},{false,'An old man with a stick, he knows the answer'}}
e=b.wrap(C(b9[a.i])..':',e,444,26)+4
e=b.wrap('«'..a.q[1]..'»',e,444,30)+14
for c=1,3 do b.btn(8,e+(c-1)*78,464,68,a.q[c+1],K(function()if c==a.q.r then a.ok=a.ok+1;a.note=d(false,'Right.')else a.note=d(false,'No: ')..a.q[a.q.r+1]..'.'end
a.i=a.i+1
if a.i>3 then a.i=3;L(a.ok,a.ok==3 and d(false,'They asked you to say it all again, slower: they are taking notes.')or a.ok>0 and d(false,'The old man corrected you, but nodded.')or d(false,'The old man with the stick finished the tour.'))else a.q=bz()end
end))end
b.text(16,e+246,(a.note or'')..d(false,' Right: ')..a.ok,448,19)end
w.seek={name={false,'The search'},how={false,'What you were sent for lies somewhere on the plot. Every try shows how many steps it is to the goal: up, down and sideways, never across.'}}
function w.seek.new(a,G)a.w=5+(G>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=m(a.w),m(a.w),{},6-y(G/3),0 end
function w.seek.draw(a,e)local g=y(440/a.w);local as=240-y(g*a.w/2)b.text(16,e,d(false,'Tries left: ')..a.left,448,20)for t=1,a.w do for k=1,a.w do
local f,u=as+(k-1)*g,e+30+(t-1)*g;local c=k*10+t;local D=a.t[c]b.box(f+2,u+2,g-4,g-4)if D then b.bold(f,u+y(g/2)-14,tostring(D),g,26,true)else local z=(k*7+t*13)%4;b.line(f+14+z*4,u+g-18,f+18+z*4,u+g-28);b.line(f+22+z*4,u+g-18,f+20+z*4,u+g-26);if z==1 then b.line(f+g-26,u+18,f+g-14,u+18)end end
if not D then b.hit(f,u,g,g,K(function()local E=al(k-a.x)+al(t-a.y);a.t[c]=E;a.n=a.n+1;a.left=a.left-1
if E==0 then L(a.n<=3 and 3 or a.left>=1 and 2 or 1,d(false,'Here it is. It lay and kept silent, as always.'))elseif a.left<=0 then L(0,d(false,'Evening. It was where you had your lunch.'))end
end),k..':'..t)end
end end
end
function o.gig(c,H)if o.cur and not o.cur.stars then b.err=d(false,'First finish what you began.');b.screen='hands';return false end
local a={k=c,gig=H,day=I()}o.cur=a;w[c].new(a,H.lv or 1);b.screen='hands'
return true
end
function o.start(c)local h=O.current
c=c or o.pick(h)if not c or o.cur and not o.cur.stars then return false end
local a={k=c}o.cur=a;w[c].new(a,bH());o.last=I();o.next=I()+14+m(14)b.screen='hands'return true
end
function o.ready()local h=O.current;return h and o.kind(h)and s.S(b.hero)==h.cid and I()-o.last>=7 end
function o.take()if o.cur and not o.cur.stars then b.screen='hands';return true end
if not o.ready()then b.err=d(false,'A hard task is given once a week. The next one in days: ')..M(1,7-(I()-o.last))..'.';return false end
if b.person.energy<20 then b.err=d(false,'Your hands do not obey: you need 20 energy.');return false end
return F.tx(function()b.person.energy=b.person.energy-8;return o.start()end)end
local function aT()local a=o.cur
if not a then b.screen=s.S(b.hero)and'place'or'map';return end
local H=w[a.k]b.header(C(H.name),a.gig and b.Gigs.title(a)or O.current and O.current.posTitle or nil)if a.stars then
local i=b.oy
for c=1,3 do
local f,e,l=150+(c-1)*90,130,{}for k=0,10 do local z=k%2==0 and 34 or 14;l[#l+1]=J(f+math.sin(k*0.62832)*z);l[#l+1]=J(e-math.cos(k*0.62832)*z+i)end
b.g:polyline(l);if c<=a.stars then
for r=-33,29,2 do
local ay={}for x=1,#l-2,2 do local by,aZ,cc,bA=l[x],l[x+1]-i-e,l[x+2],l[x+3]-i-e;if(aZ<=r)~=(bA<=r)then ay[#ay+1]=by+(cc-by)*(r-aZ)/(bA-aZ)end end
table.sort(ay);for x=1,#ay-1,2 do b.ink(ay[x],e+r-1,ay[x+1]-ay[x],2)end
end
end
end
local e=b.wrap(a.text,196,444,28,6)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,d(false,'Go on'),function()local bE=a.gig;o.cur=nil;if bE then b.Gigs.leave(bE)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif o.back=='week'then o.back=nil;Q.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.wrap(C(H.how),96,444,28)b.btn(8,540,464,70,d(false,'Begin'),K(function()a.seenHow=1 end))if a.gig and not a.gig.dark then b.btn(8,618,464,56,d(false,'Do it like everybody, no game'),K(function()L(1,d(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if a.book then return cd(a)end
H.draw(a,72)end
o.drawing=aT
Q.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},o={{{false,'Do it yourself'},function(V,k)o.start(k.k);o.back='week';return d(false,'You rolled up your sleeves.')end,{'',''}},
{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})local aM={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'A party of visitors looks at you and raises its hands.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local b5={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'A postcard came from another town: "We checked. All as you said."'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
Q.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})local function bp(l)for c=#o.log,1,-1 do local x=o.log[c]
if I()>=x.d and l.alive and not b.noEvents and not Q.q[1]and(x.s==3 or O.current)then table.remove(o.log,c);Q.push(x.s==3 and'hand_thanks'or'hand_claim',{n=C(b5[x.k])});break end
end
local h=O.current
if not(o.cur and o.cur.gig)and(not h or o.cur and I()-o.last>13)then o.cur=nil end
if not l.alive or b.noEvents or not h or I()<o.next or Q.q[1]or not o.ready()or(h.weeksWorked or 0)<1 or(l.illness or 0)>1 or b.Trip and b.Trip.away()or o.cur then return end
local c=o.pick(h)if c and Q.push('hand_call',{k=c,n=C(aM[c])})then o.next=I()+28+m(21)end
end
F.reg('hands',{reset=function()o.cur,o.next,o.last,o.n,o.three,o.back,o.log=nil,10,-9,0,0,nil,{}end,week_end=bp,extra=function()return{c=o.cur,n=o.next,l=o.last,k=o.n,t=o.three,g=o.log}end,setExtra=function(f)o.cur,o.next,o.last,o.n,o.three,o.log=f.c,f.n or I()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{}end,
deal_cards=function(ak)if o.cur and not o.cur.stars then ak[#ak+1]={d(false,'Finish: ')..C(w[o.cur.k].name),b.go('hands')}elseif o.ready()then ak[#ak+1]={d(false,'Take a hard task at work'),o.take}end end,
screens={hands=aT},})
end
