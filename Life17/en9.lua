local y=L17
do
local b=y.V
local E,O,H,S=y.math.max,y.math.min,y.math.round,y.math.clamp
local c=b.L
local v,Y,L=b.World,b.Hero,b.Scene
local q=L.dice
local function w()return b.elapsed or 0 end
local N={next=12,seen={}}b.Days=N
local function W(o,cJ,cy,cK,cA)
return function(h,p)local i=b.Jobs and b.Jobs.current
local C=o==0 and 3+Y.craftLevel(h,i and i.craftId or 3)/12 or h.stats[o]local ad=q(11)<=C+1
local t=ad and cK or cA
return c(t[1],t[2])..' '..L.fx(h,ad and cJ or cy,p)end
end
L.ext.skl=function(h,C)local i=b.Jobs and b.Jobs.current;if i then Y.gainCraft(h,i.craftId or 3,C);return c(false,'Skill +')..C..'.'end end
L.ext.raise=function(h,C)local i=b.Jobs and b.Jobs.current
if i then i.basePay=(i.basePay or i.weeklyPay)+E(1,H(i.weeklyPay*C/100));i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,i.craftId or 3);return c(false,'Pay is now ')..b.dollars(i.weeklyPay)..c(false,' a week.')end
end
L.ext.fine=function(h,C)local i=b.Jobs and b.Jobs.current;local o=O(h.cash,E(2,H((i and i.weeklyPay or 20)*C/100)));h.cash=h.cash-o;return c(false,'Docked ')..b.dollars(o)..'.'end
L.ext.bonus=function(h,C)local i=b.Jobs and b.Jobs.current;local o=E(2,H((i and i.weeklyPay or 20)*C/100));h.cash=h.cash+o;return c(false,'A bonus of ')..b.dollars(o)..'.'end
L.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return c(false,'You are out of work. The days worked were paid.')end end
L.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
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
o={{{false,'Patent it · $25'},function(h,p)if h.cash<25 then b.err=c(false,'You need $25.');return false end;h.cash=h.cash-25;if q(12)<=h.stats[4]then h.cash=h.cash+160;return c(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..L.fx(h,{fame=5},p)end;return c(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(h)h.cash=E(0,h.cash-2);local J=q(1000);local o=J<=2 and 1000 or J<=30 and 60 or J<=180 and 5 or 0;h.cash=h.cash+o;return o==0 and c(false,'Nothing. The cashier said she had known it.')or o>=1000 and c(false,'A thousand dollars! The cashier sat down.')or c(false,'You won ')..b.dollars(o)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(h,p)if b.Past then b.Past.add(c(false,'A photograph in the square.'))end;return L.fx(h,{cash=-3,mood=12},p)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},W(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(h,p)local J=q(3);return L.fx(h,{cash=-6,stress=-12,mood=J==1 and-2 or 14,rec=J==2 and 1 or nil},p)..' '..(J==1 and c(false,'Everybody has become a boss. You said so too.')or J==2 and c(false,'Dull Peters is a director now and remembers who let him copy.')or c(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local bc={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bc[a]={'d_press','d_plan'}end
local cx={'d_cut','d_strike','d_invent'}local bU={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
N.STREET,N.TRADE,N.try=bU,bc,W
local function cN(h,aT)local i=b.Jobs and b.Jobs.current
if not h.alive or b.noEvents or not i or(i.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local b_=b.Civic.econState(v.Cities()[i.cid])
local bv=({decline=25,stagnant=12,stable=5,boom=2})[b_.id]or 5
if(i.tier or 1)>=3 then bv=bv*0.6 end
if q(10000)>bv*10 then return end
local o=i.weeklyPay
local l=c(false,'You were laid off: ')..(i.employer or'')..c(false,'. You got a week of pay, ')..b.dollars(o)..'.'
b.Jobs.quit();h.cash=h.cash+o;h.stress=O(100,(h.stress or 0)+10);N.off={i.cid,w()+(({decline=42,stagnant=28})[b_.id]or 14)}l=l..c(false,' Good posts in town are taken; for now there is only simple work.')
b.log(c(false,'Job'),l)if aT and not aT.stopReason then aT.stopReason=l end
end
function N.shut(av)return N.off and N.off[1]==av and w()<N.off[2]and N.off[2]-w()or nil end
local function bF(h,aT)cN(h,aT)local av=v.S(b.hero)if not h.alive or w()<N.next or not av or(b.EduLaw.prisonDays or 0)>0 or L.q[1]or b.Trip and b.Trip.away()then return end
local i=b.Jobs and b.Jobs.current
local ac={}local function ah(c0,o,cI)for X,d in ipairs(c0 or{})do if(not N.seen[d]or w()-N.seen[d]>cI)and(not N.fits or N.fits(d))then for X=1,o do ac[#ac+1]=d end end end end
if i then ah(bc[i.craftId or 3],5,400);if(i.weeksWorked or 0)>=8 then ah(cx,1,900)end end
ah(bU,1,900)local d=ac[1]and ac[q(#ac)]if d and L.push(d,{c=av})then N.seen[d]=w()end
N.next=w()+9+q(14)end
y.reg('days',{reset=function()N.next,N.seen,N.off=12,{},nil end,week_end=bF,extra=function()return{n=N.next,s=N.seen,o=N.off}end,setExtra=function(f)N.next,N.seen,N.off=f.n or 0,f.s or{},f.o end})
end
do
local b=y.V
local G,O,E,H,S,ap=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c=b.L
local v,Y,L,P,cw=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function w()return b.elapsed or 0 end
local g={cur=nil,km=0,n=0,best=0}b.Runs=g
local cl={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aK={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local cn={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aZ={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local a1={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'},{false,'ice'}}local ag={NAME=a1,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=ag
function ag.make(R)local as,a4,n={},0,1
for r=1,#R do
if a4==0 then
local t,J,bD=b.heat(R[r]),q(10),n
if J<=4 then n=1 elseif t<=-4 then n=J<=8 and 4 or J==9 and 5 or 3 elseif t<=2 then n=J<=7 and 5 or J<=9 and 4 or 3 else n=J<=8 and 2 or 3 end
if n==bD and n>1 then n=1 end
a4=(n==1 and 2 or 1)+q(3)end
as[r]=n;a4=a4-1
end
return as
end
function ag.ahead(bw,r)local n,o=bw[r]or 1,0
while bw[r+o]==n do o=o+1 end
local b6=bw[r+o]return D(a1[n])..c(false,', squares: ')..E(1,o)..(b6 and c(false,', then ')..D(a1[b6])or c(false,', to the very end'))end
function ag.paint(n,c7,aY)
if n==1 or b.dry then return end
local d=0
for e=c7+14,aY-16,n==3 and 22 or 40 do
d=d+1
for f=14+d*23%46,466,n==3 and 116 or 58 do
if n==2 then b.line(f,e,f-6,e+13)elseif n==3 then b.line(f,e,O(474,f+70),e)elseif n==4 then b.line(f-4,e,f+4,e);b.line(f,e-4,f,e+4)else b.line(f-5,e+3,f,e-4);b.line(f,e-4,f+5,e+3);b.line(f+5,e+3,f-5,e+3)end
end
end
end
function g.mode()local i=P.current;return i and(cl[i.roleId]or aK[i.craftId]and(i.tier or 1)>=2 and'call')end
function g.away()return g.cur~=nil and g.cur.at~=nil and v.S(b.hero)==g.cur.to end
function g.grade()return 1+O(3,G(g.n/6))end
local function cf(av,A)
local t,ac=v.Cities()[av],{}if A=='plane'then
local bH,aY=v.xy(t.cells[1])for aS,a in ipairs(v.Cities())do if aS~=av and not a.ghost and(a.air or a.class>=3)then
local cg,ch=v.xy(a.cells[1]);local z=E(ap(bH-cg),ap(aY-ch));local R={}for d=0,z do R[d+1]=1+H(bH+(cg-bH)*d/z)+H(aY+(ch-aY)*d/z)*b.cols end
if z>=4 then ac[#ac+1]={aS,z,R}end
end end
else
local ah,s,d,aR={},{},1,{}for X,a in ipairs(t.cells)do ah[a]=0;aR[a]=0;s[#s+1]=a end
if t.stop and not ah[t.stop]then ah[t.stop]=0;aR[t.stop]=0;s[#s+1]=t.stop end
local cc={[av]=true}while d<=#s do
local r=s[d];d=d+1
local l=v.S(r)if l and not cc[l]and not v.Cities()[l].ghost and(A~='train'or v.Cities()[l].station)then
cc[l]=true
local R,p={},r
while p and p~=0 do table.insert(R,1,p);p=ah[p]end
if#R>=3 then ac[#ac+1]={l,#R-1,R}end
end
if aR[r]<60 then for z=1,6 do
local i=v.near(r,z)if i and not ah[i]and(A=='train'and v.railed(r,i)or A~='train'and v.road(r,i))then ah[i]=r;aR[i]=aR[r]+1;s[#s+1]=i end
end end
end
end
table.sort(ac,function(p,I)if p[2]~=I[2]then return p[2]<I[2]end;return p[1]<I[1]end)
return ac
end
g.ways=cf
local function cW(A)local ax=b.year>=1955;return A=='plane'and 0.14 or A=='train'and(ax and 0.3 or 0.42)or ax and 0.42 or 0.65 end
function g.offers()local i,A=P.current,g.mode()if not A then return{}end
local aH=i.cid..':'..w()..':'..A..g.n
if g.day and g.day.k==aH then return g.day.l end
local ae,as=cf(i.cid,A),{}local cE=A=='call'and 9 or({14,22,34,99})[g.grade()]*(A=='plane'and 2 or 1)while#ae>2 and ae[#ae][2]>cE do ae[#ae]=nil end
for d=1,O(3,#ae)do
local p,I=G((d-1)*#ae/O(3,#ae))+1,G(d*#ae/O(3,#ae))
local n=ae[p+b.roll(i.cid*7+d,w()+g.n,I-p+1)-1]local x=E(1,H(n[2]*cW(A)))as[d]={to=n[1],d=n[2],path=n[3],h=x,pay=E(3,H(i.weeklyPay*((A=='call'and 0.06 or 0.1)+x*0.016))),g=b.roll(i.cid+d,w()+5,#aZ)}end
g.day={k=aH,l=as}return as
end
local function a6(a)local p,I=a.path,a.n
local ah,ce=G((a.i-1)*(#p-1)/I)+1,G(a.i*(#p-1)/I)+1
local l={a=ah,b=ce,hill=0,wood=0,water=0}for d=ah+1,ce do
local x=p[d]if x<=b.totalHex and x>=1 then
if v.W(x)then l.water=l.water+1 elseif v.T(x)==3 then l.hill=l.hill+1 elseif v.B(x)==1 then l.wood=l.wood+1 end
if d>1 and v.stream(p[d-1],x)then l.river=true end
local t=v.S(x);if t and d<#p and t~=a.h and t~=a.to and not v.Cities()[t].ghost then l.town=t end
end
end
l.night=(a.clock%24)>=21 or a.clock%24<5
return l
end
local function bE(a)if a.q then a.sky=a.sky or ag.make(a.path);a.wx=a.sky[a.i]or 1;return end
local x=a.path[O(#a.path,G((a.i-0.5)*#a.path/a.n)+1)]local J=q(10)a.wx=J<=5 and 1 or b.heat(x)<=0 and 4 or J<=8 and 2 or 3
if a.m=='plane'then a.wind={q(5)-3,q(5)-3,q(5)-3}end
end
local function bA(a)if not a.q then return end
a.sky=ag.make(a.path)local _,au=a.hrs*60/a.n,0
for r=1,a.n do au=au+_*ag.SLOW[a.sky[r]]end
a.plan,a.t0,a.used=H(au*0.94+4),a.clock,0
end
function g.spare(a)local _,au=a.hrs*60/a.n,0
for r=a.i,a.over and 0 or a.n do au=au+_*ag.SLOW[a.sky[r]or 1]end
return H(a.plan-a.used-au)end
local function aI(a,t)a.late=a.late+t;a.used=a.used+t;a.clock=a.clock+t/60 end
g.lose=aI
function g.start(u)local i,h=P.current,b.person
if g.cur then return false end
if g.mode()=='call'and w()<(g.rest or 0)then b.err=c(false,'The next call comes in days: ')..g.rest-w()..'.';return false end
if v.S(b.hero)~=i.cid then b.err=c(false,'A run begins in the town of your job.');return false end
if h.energy<45 then b.err=c(false,'The tired are not let drive: you need 45 energy.');return false end
if(h.illness or 0)>0 or h.inj then b.err=c(false,'The doctor did not let you go.');return false end
if i.lastShiftDay==w()or(b.hour or 8)>12 then b.err=c(false,'Too late today. Runs leave in the morning.');return false end
return y.tx(function()local a={m=g.mode(),h=i.cid,to=u.to,path=u.path,d=u.d,hrs=u.h,pay=u.pay,g=u.g,n=#u.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local b1=a.m=='call'and S(H(u.d/2),2,4)or S(H(u.d/3),3,6)if a.m=='plane'then a.n=b1 else a.q=O(1,b1/a.n)end
if a.m=='call'then g.rest=w()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+q(14)elseif a.m=='plane'then a.pax=4+q(b.year<1950 and 8 or 40)end
g.cur=a;i.lastShiftDay=w();bA(a);bE(a);b.screen='run'return true
end)end
local aM={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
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
},}g.EV=aM
g.EV=aM
local cv={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function bn(a,V)local h=b.person
a.late=a.late+(V.t or 0);a.load=S(a.load+(V.l or 0),0,100);a.z=a.z+(V.z or 0);a.fuel=S(a.fuel+(V.fu or 0),0,100)a.used=a.used+E(0,V.t or 0);a.clock=a.clock+(V.t or 0)/60
h.cash=h.cash+(V.c or 0);h.mood=S((h.mood or 60)+(V.m or 0),0,100)
if V.f and b.Politics then b.Politics.addFame(a.h,V.f)end
if V.k then Y.gainCraft(h,P.current and P.current.craftId or 19,V.k)end
if V.r and q(100)<=V.r then g.crash(a)end
end
function g.crash(a)local h=b.person
a.load=E(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if q(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and c(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or c(false,'It was not far to the town. Others delivered the load.'))
g.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(h,({'ribs','arm','head','cut'})[q(4)],c(false,'An accident on the run.'))or'')end
function g.risk(a,d)local l,i=a6(a),P.current
local J
if a.m=='plane'then J=d==1 and 3+l.hill*5+(a.wx==3 and 10 or 0)or d==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
local b9=a.m=='train'and 0.5 or 1
J=5+l.hill*4+(l.river and 2 or 0)+(l.night and 5 or 0)+(ag.ADD[a.wx]+(a.wx==5 and(l.hill>0 or l.river)and 8 or 0))*b9
J=J*({0.35,1,1.4+(ag.FAST[a.wx]-1.4)*b9})[d]end
J=J*(1+E(0,a.z-40)/50)*(1.15-Y.craftLevel(b.person,i and i.craftId or 19)/160)
return S(H(J*(a.q or 1)),1,85)end
function g.here(a)if not a.q then return a6(a).town end
local x=a.path[a.i];local t=x and x>=1 and x<=b.totalHex and v.S(x)return t and t~=a.h and t~=a.to and not v.Cities()[t].ghost and t or nil
end
function g.minutes(a,d)local _=a.hrs*60/a.n
if a.q then return _*({1.3,1,0.74})[d]*ag.SLOW[a.wx or 1]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return H(_*(1-a.wind[d]*0.1))end
return H(_*({1.25,1,0.8})[d]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function g.go(d)local a=g.cur
if not a or a.ev or a.fin then return false end
if a.broken then b.err=c(false,'First mend the vehicle.');return false end
return y.tx(function()local l,h=a6(a),b.person
local s=a.q or 1;a.sp=d
local A,cY=g.minutes(a,d),g.risk(a,d)a.msg=nil
a.late=a.late+A-(a.q and a.hrs*60/a.n*1.04 or H(a.hrs*60/a.n*1.04));a.used=a.used+A;a.clock=a.clock+A/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[d]*s)+(l.night and 5*s or 0)if a.m=='plane'then a.fuel=a.fuel-H(86/a.n*(1-a.wind[d]*0.1)*(d==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[d]*s-O(12,l.hill*5*s)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,0.95,1.15})[d]or H(80/a.n*({0.85,1,1.4})[d]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=E(0,a.load-40);a.used=a.used+90;a.msg=c(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else a.late=a.late+40;a.used=a.used+40;a.msg=c(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if q(100)<=cY then
local at=q(3)if a.q and a.m~='train'and b.Fix and a.i<a.n and q(100)<=55 then b.Fix.breakdown(a)else
a.msg=(a.msg and a.msg..' 'or'')..D(cv[a.m][at])aI(a,12+q(18));a.load=E(0,a.load-5-q(14))if q(100)<=7 then g.crash(a)end
end
end
if not h.alive then return true end
if a.m=='bus'and l.town and not a.q then local o=q(9)-4;a.pax=S(a.pax+o,2,40)end
if a.q and a.m=='bus'and g.here(a)and a.stop~=a.i and not(a.i>1 and v.S(a.path[a.i+1])==v.S(a.path[a.i]))then
a.load=E(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=q(3),s=q(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=q(4),g=1}else g.arrive()end
return true
end
bE(a)local t=a.q and g.here(a)if t and t~=a.seen then a.seen=t;a.msg=(a.msg and a.msg..' 'or'')..c(false,'You drove into ')..v.title(v.Cities()[t])..(a.m=='train'and'.'or c(false,'. There is a filling station here.'))end
if not a.broken and q(100)<=55*s then
local ae=#aM[a.m];local K=q(ae);if K==a.last then K=K%ae+1 end
a.ev=K;a.last=K
end
return true
end)end
function g.halt()local a=g.cur
if not a or a.ev or a.fin then return false end
local t=a.q and g.here(a)if a.z<10 and not(t and a.m=='bus'and a.stop~=a.i)then b.err=c(false,'You are not tired yet, and nobody gets off here.');return false end
return y.tx(function()a.z=E(0,a.z-22);bn(a,{t=t and a.m=='bus'and 8 or 15})a.msg=c(false,'You stood a while. Your legs remembered what they are for.')if t and a.m=='bus'and a.stop~=a.i then local as,b4=q(5),q(6);a.stop=a.i;a.pax=S(a.pax-as+b4,2,40);a.load=O(100,a.load+6);a.msg=c(false,'A stop. Got off: ')..as..c(false,', got on: ')..b4..'.'end
return true
end)end
function g.fill()local a=g.cur
if not g.here(a)then b.err=c(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if a.fuel>92 then b.err=c(false,'The tank is full.');return false end
if b.person.cash<2 then b.err=c(false,'You need $2.');return false end
return y.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;bn(a,{t=8});a.msg=c(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
function g.onward()local a=g.cur
if not a or not a.q or a.ev or a.fin then return false end
local c6=a.wx
for X=1,80 do
if not g.go(a.sp or 2)then break end
if g.cur~=a or a.broken or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=c6 or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or g.here(a)then break end
b.pause(1)end
return true
end
function g.answer(d)local a=g.cur
local K=a and a.ev and aM[a.m][a.ev]if not K then return false end
return y.tx(function()a.ev=nil;a.msg=D(K[d+1][3]);bn(a,K[d+1][2]);return true end)end
function g.brake(d)local a=g.cur;local aa=a.fin
local ao=S(4-H((aa.w+aa.s+(aa.wx>1 and 2 or 0))/2.4),1,3)return y.tx(function()a.fin=nil
if d==ao then a.load=O(100,a.load+6);a.msg=c(false,'You stopped door to door. The stationmaster saluted.')elseif d<ao then aI(a,8);a.msg=c(false,'You braked early and crept to the platform before the band.')
else a.load=E(0,a.load-22);a.msg=c(false,'You overshot the platform by two carriages. The suitcases went on foot.');if d-ao>1 and q(12)==1 then g.crash(a)end end
if b.person.alive then g.arrive()end
return true
end)end
function g.land(d)local a=g.cur;local aa=a.fin
return y.tx(function()if d==5 then
if a.fuel<12 then b.err=c(false,'Not enough petrol for another circle.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;aa.w=q(4);return true
end
a.fin=nil
local b7=(d-aa.w)%4
if b7==0 then a.load=O(100,a.load+8);a.msg=c(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif b7==2 then a.load=E(0,a.load-25);a.msg=c(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if q(100)<=5 then g.crash(a)end
else a.load=E(0,a.load-10);a.msg=c(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if b.person.alive then g.arrive()end
return true
end)end
function g.arrive()local a,i,h=g.cur,P.current,b.person
local bk=a.back and a.h or a.to
local bq=E(1,H(a.used/60))if a.q and a.plan then a.late=H(a.used-a.plan)end
if i then i.leaveUntil=w()+G(bq/12)+6 end
h.energy=E(8,h.energy-H(a.z*0.7))
a.at=1;a.over=nil;a.used=0;a.late=H(a.late);a.load=H(a.load)if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c(false,'They filled the tank at the terminus.')end end
g.quiet=true
local ad=cw.ride(bq,'ride',v.Cities()[bk].cells[1])g.quiet=nil
if not ad or not h.alive then g.cur=nil;return end
g.km=g.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local ax,B=a.late+(a.out or 0),3
if ax>10 then B=B-1 end;if ax>45 then B=B-1 end;if ax>120 then B=B-1 end;if a.load<75 then B=B-1 end;if a.load<45 then B=B-1 end
if a.m=='call'then B=a.stars and E(0,a.stars-(B<2 and 1 or 0))or 0 end
B=E(0,B)local ar=H(a.pay*({0.2,0.6,1,1.35})[B+1])g.n=g.n+1;g.best=E(g.best,a.d*10)h.cash=h.cash+ar
local l=({c(false,'The run went badly.'),c(false,'You got there, and that will do.'),c(false,'A good run.'),c(false,'A run like clockwork.')})[B+1]
l=l..' '..(ax>5 and c(false,'Minutes late: ')..ax or c(false,'On time'))..'. '..D(cn[a.m])..': '..a.load..'%. '..c(false,'Run money ')..b.dollars(ar)..'.'if i then
i.leaveUntil=0;i.shiftsDone=O(6,(i.shiftsDone or 0)+S(H(bq*2/8),1,4));i.lastShiftDay=w()
local aX=1+B;Y.gainCraft(h,i.craftId or 19,aX);l=l..' '..Y.craftName(i.craftId or 19)..' +'..aX..'.'end
if g.n%6==0 and g.n<=18 then l=l..c(false,' You are trusted with longer runs.')end
b.log(c(false,'Run'),v.title(v.Cities()[a.to])..'. '..l)
g.cur=nil;g.last=(a.msg and a.msg..' 'or'')..l
b.Items.syncHousing();b.screen='run'end
function g.home()local a,h=g.cur,b.person
if not a or not a.at then return false end
if h.energy<30 then b.err=c(false,'Sleep first: you need 30 energy.');return false end
if(b.hour or 8)>16 then b.err=c(false,'They will not let you out at night. In the morning.');return false end
return y.tx(function()local s={};for d=#a.path,1,-1 do s[#s+1]=a.path[d]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=s,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
a.out=a.q and E(0,a.late)or nil;bA(a)if a.pax then a.pax=5+q(16)end
bE(a);b.screen='run'return true
end)end
function g.locked()return g.cur~=nil and not g.cur.at end
local function c_(a)local cT=b.oy;b.oy=0
local Z=a.at and#a.path or O(#a.path,G((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local b8=v.travel(a.path,Z,a.m=='plane')local f,e=b8(a.path[Z])if a.m=='plane'then
local bC,C=b8(a.path[#a.path]);local z=E(1,((bC-f)^2+(C-e)^2)^0.5)for d=34,O(z,420),22 do local p,I=f+(bC-f)*d/z,e+(C-e)*d/z;local K,aa=p+(bC-f)*12/z,I+(C-e)*12/z
if p>2 and p<478 and K>2 and K<478 and I>90 and I<425 then for s=-1,1 do b.line(p,I+s,K,aa+s)end end end
end
if a.wx and not a.at then ag.paint(a.q and a.wx or a.wx,86,428)end
b.cut(f-30,e-21,60,36);b.box(f-30,e-21,60,36);b.box(f-29,e-20,58,34);b.pic(a.m,f,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cT
end
local function bo(f,e,cM,C)
b.text(f,e,cM,150,15);b.box(f+136,e+2,84,12);if C>0 then b.ink(f+138,e+4,G(80*O(100,C)/100),8)end
end
local function bW(a)local x=G(a.clock)%24;local A=G(a.clock*60)%60;return(x<10 and'0'or'')..x..':'..(A<10 and'0'or'')..A end
local cr={{false,'Slow'},{false,'Steady'},{false,'Fast'}}
local ci={{false,'Low'},{false,'In cloud'},{false,'Above'}}local cp={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function aF()local a,i=g.cur,P.current
if not a then
local A=g.mode()if not A then b.screen='jobs';return end
b.header(A=='call'and c(false,'Calls to the villages')or c(false,'Runs'),c(false,'leave in the morning · runs ')..g.n..c(false,', km ')..g.km)local e=80
if g.last then e=b.wrap(g.last,e,444,24,7)+12 end
local ac=g.offers()if#ac==0 then b.wrap(A=='plane'and c(false,'There are no other airfields yet.')or c(false,'Nowhere to go: no town is linked with this one.'),e,444,26)end
for d,u in ipairs(ac)do
b.card(8,e,464,96,function()g.last=nil;g.start(u)end)b.bold(18,e+8,v.title(v.Cities()[u.to]),290,22);b.bold(330,e+8,b.dollars(u.pay),110,22)b.text(18,e+40,u.d*10 ..c(false,' km · hours one way ')..u.h,430,18)
b.text(18,e+66,A=='call'and D(aK[i.craftId])or A=='lorry'and c(false,'load: ')..D(aZ[u.g])or A=='train'and c(false,'a passenger train')or A=='bus'and c(false,'with stops on the way')or c(false,'passengers and mail'),430,17)
b.text(446,e+34,'›',20,24)e=e+104
end
if e<560 then b.wrap(A=='call'and c(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or c(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local bk=a.back and a.h or a.to
c_(a)b.header(v.title(v.Cities()[a.back and a.to or a.h])..' - '..v.title(v.Cities()[bk]),a.at and c(false,'arrived')or bW(a)..' · '..D(a1[a.wx])..c(false,' · km left ')..a.d*10-G(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c(false,'You are in ')..v.title(v.Cities()[a.to])..(a.late>5 and c(false,', minutes late: ')..a.late or c(false,', on time'))..'. '..c(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c(false,'Get to work'),function()if b.person.energy<15 then b.err=c(false,'Rest first: you need 15 energy.')else y.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c(false,'The run home'),a.todo and function()b.confirm(c(false,'Leave without doing the work?'),c(false,'They waited for you. Such a trip is hardly paid.'),g.home,c(false,'Leave'))end or g.home)
b.btn(244,616,228,62,c(false,'Look round the town'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
if a.q then
local o,bZ=g.spare(a),a.t0+a.plan/60
b.text(16,418,c(false,'Due ')..bW({clock=bZ})..(bZ>=24 and c(false,' tomorrow')or'')..(o>=0 and c(false,' · to spare: ')or c(false,' · late by: '))..ap(o),300,17)
else b.text(16,418,a.late>5 and c(false,'Late, min: ')..H(a.late)or a.late<-5 and c(false,'Early, min: ')..-H(a.late)or c(false,'On schedule'),220,17)end
if a.pax then b.text(a.q and 324 or 246,418,c(false,'On board: ')..a.pax,a.q and 142 or 220,17)elseif a.m=='lorry'then b.text(324,418,D(aZ[a.back and a.g%#aZ+1 or a.g]),142,17)end
local bz=a.m=='train'and b.year<1956
bo(16,440,a.m=='lorry'and c(false,'Load is whole')or a.m=='train'and c(false,'Order')or c(false,'Content'),a.load)bo(246,440,bz and c(false,'Steam')or c(false,'Fuel'),bz and a.st or a.fuel)
bo(16,460,c(false,'Tiredness'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.broken and b.Fix then return b.Fix.panel(a,e,'run')end
if a.ev then
local K=aM[a.m][a.ev]e=b.wrap(D(K[1]),e,444,22,4)+8
for d=1,2 do b.btn(8,652+(d-1)*62,464,58,D(K[d+1][1]),function()g.answer(d)end)end
return
end
if a.fin then
local aa=a.fin
if a.m=='train'then
e=b.wrap(c(false,'The platform is ahead. The train is ')..D(({{false,'light'},{false,'usual'},{false,'heavy'}})[aa.w])..c(false,', the speed is ')..D(({{false,'low'},{false,'middling'},{false,'full'}})[aa.s])..c(false,', the rails are ')..(aa.wx>1 and c(false,'wet')or c(false,'dry'))..c(false,'. The heavier, faster and wetter, the earlier one brakes.'),e,444,24,5)+10
for d,o in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do b.btn(8,594+(d-1)*60,464,56,D(o),function()g.brake(d)end)end
else
e=b.wrap(c(false,'The strip is below. The wind blows ')..D(cp[aa.w])..c(false,'. One lands into the wind: point the nose where it comes from.'),e,444,24,4)+10
e=586
for d,o in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do b.btn(8+(d-1)%2*236,e+G((d-1)/2)*62,228,56,D(o),function()g.land(d)end)end
b.btn(8,e+124,464,54,c(false,'Circle again · fuel -10'),function()g.land(5)end)
end
return
end
local l=a6(a)local p={}if l.hill>0 then p[#p+1]=c(false,'hills')end
if l.wood>0 then p[#p+1]=c(false,'forest')end
if l.water>0 then p[#p+1]=c(false,'water')end
if l.river and a.m~='plane'then p[#p+1]=c(false,'a bridge')end
if l.night then p[#p+1]=c(false,'night')end
if l.town and l.town~=g.here(a)then p[#p+1]=c(false,'the town of ')..v.title(v.Cities()[l.town])end
if a.q then e=b.wrap(c(false,'Weather: ')..ag.ahead(a.sky,a.i)..'.',e,410,21,2)end
if e<570 then e=b.wrap(c(false,'Ahead: ')..(p[1]and table.concat(p,', ')or c(false,'an even road'))..'.',e,410,21,1)+4 end
e=606
for d=1,3 do
local f=8+(d-1)*156
b.card(f,e,152,96,function()g.go(d)end)b.bold(f+4,e+8,D((a.m=='plane'and ci or cr)[d]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[d]>0 and c(false,'tail wind ')..a.wind[d]or a.wind[d]<0 and c(false,'head wind ')..-a.wind[d]or c(false,'calm'))or E(1,H(g.minutes(a,d)))..c(false,' min'),144,16,true)
b.text(f+4,e+66,c(false,'risk ')..g.risk(a,d)..'%',144,17,true)end
e=e+104
local n=a.q and 152 or 228
b.btn(8,e,n,56,c(false,'Stop'),g.halt)if bz then b.btn(a.q and 164 or 244,e,n,56,c(false,'Coal'),function()y.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;aI(a,10);a.load=E(0,a.load-6);a.msg=c(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,e,n,56,g.here(a)and c(false,'Petrol · $2')or c(false,'Petrol'),g.fill)end
if a.q then b.btn(320,e,152,56,c(false,'Drive on'),g.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{false,'A run'},
{false,'Bring the vehicle to the town whole and by the hour set. You drive every square of the map.'},{false,'Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
{false,'The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})y.reg('runs',{reset=function()g.cur,g.km,g.n,g.best,g.last,g.day,g.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=g.cur,km=g.km,n=g.n,b=g.best,r=g.rest}end,setExtra=function(f)g.cur,g.km,g.n,g.best,g.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0;local a=g.cur;if a and a.q and not a.plan then a.late=0;a.sky=nil;bA(a);a.i=1 end end,day_step=function()local a=g.cur;if a and a.at and(not P.current or P.current.cid~=a.h or P.current.leaveUntil and w()>P.current.leaveUntil)then g.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(an)if g.cur then an[#an+1]={c(false,'A run: go back to ')..v.title(v.Cities()[g.cur.h]),b.go('run')}elseif g.mode()and v.S(b.hero)==P.current.cid then if g.mode()~='call'then an[#an+1]={c(false,'Take a run'),b.go('run')}elseif w()>=(g.rest or 0)and#g.offers()>0 then an[#an+1]={c(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=aF},})
end
do
local b=y.V
local G,O,E,H,S,ap=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c=b.L
local v,Y,L,P=b.World,b.Hero,b.Scene,b.Jobs
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function w()return b.elapsed or 0 end
local m={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=m
local bJ={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local bR={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
m.BY,m.ROLE=bJ,bR
function m.kind(i)return i and(bR[i.roleId]or bJ[i.craftId or 3])end
function m.pick(i)local d=m.kind(i)if d=='cut'then return({'cut','dx','cut','scale'})[q(4)]elseif d=='dx'then return q(2)==1 and'dx'or'scale'elseif d=='scale'and i.roleId==55 then return q(2)==1 and'dx'or'scale'end
if d=='motor'or d=='wheel'then if b.year<1912 then return'load'end;return q(3)==1 and(d=='motor'and'wheel'or'motor')or d end
if d=='wire'and b.year<1890 then return'pipes'end
if m.more and m.more[d]then return m.more[d](i)end
return d
end
local function b2()local i=P.current;local o=Y.craftLevel(b.person,i and i.craftId or 3);return o<30 and 1 or o<60 and 2 or 3 end
local F={}m.G=F
local function ab(af,c5)local a,h,i=m.cur,b.person,P.current
a.stars,a.text=af,c5
b.Odds.xp(2+af*3)if a.gig then a.gain=b.Gigs.done(a,af);return end
local aV=b.Runs and b.Runs.cur
if aV and aV.at and aV.todo then aV.todo,aV.stars=nil,af end
if#m.log<4 and(af==3 and q(2)==1 or af==0 and q(3)==1)then m.log[#m.log+1]={k=a.k,s=af,d=w()+15+q(40)}end
local l=''m.n=m.n+1;if af==3 then m.three=m.three+1 end
if i then
local ar=af>0 and E(1,H(i.weeklyPay*({0.04,0.09,0.16})[af]))or 0
if ar>0 then h.cash=h.cash+ar;l=c(false,'Extra pay ')..b.dollars(ar)..'. 'end
local aX=({1,1,2,4})[af+1];Y.gainCraft(h,i.craftId or 3,aX);l=l..Y.craftName(i.craftId or 3)..' +'..aX..'. 'if af==0 then h.stress=O(100,(h.stress or 0)+8);l=l..c(false,'Stress +8. ')end
if af==3 then
h.mood=O(100,(h.mood or 60)+8)if b.Politics then b.Politics.addFame(i.cid,2)end
l=l..c(false,'People talk of you. ')if m.three%5==0 then h.hasRec=true;l=l..c(false,'The boss wrote you a reference. ')end
end
end
a.gain=l
b.log(c(false,'Work'),D(F[a.k].name)..': '..({c(false,'a failure'),c(false,'it will do'),c(false,'well done'),c(false,'brilliant')})[af+1]..'.')end
local function c8(f,e,J,aa)for d=-J,J,2 do local n=G(aa(d));if n>0 then b.ink(f-n,e+d,n*2+1,2)end end end
local function al(cH)return function()y.tx(function()cH(m.cur);return true end)end end
m.finish,m.act=ab,al
local cq={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local aN={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}m.ILL=aN
F.dx={name={false,'Seeing a patient'}}function F.dx.new(a,U)a.ill,a.seen,a.max,a.who=q(#aN),{},U==1 and 4 or 3,q(900)local u,ak={a.ill},{[a.ill]=true}while#u<5 do local d=q(#aN);if not ak[d]then ak[d]=true;u[#u+1]=d end end
table.sort(u);a.o=u
end
local function cz(a)local e=72
for X,r in ipairs(a.o)do
local l=''for d=1,6 do local o=aN[r][d+1];if o>1 then l=l..(l~=''and', 'or'')..D(cq[d][o])end end
b.bold(16,e,D(aN[r][1]),448,20)e=b.wrap(l==''and c(false,'everything else is normal')or l,e+26,444,21,3)+12
end
b.btn(8,622,464,60,c(false,'Back to the patient'),al(function()a.book=nil end))end
local bK={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}F.scale={name={false,'A medicine by prescription'}}
function F.scale.new(a,U)a.w=U==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+q(U==1 and 12 or 39);a.drug[d]=(q(2)+(d-1)*2-1)%#bK+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
m.DRUG=bK
F.pipes={name={false,'The network'}}local a_,a0={0,1,0,-1},{-1,0,1,0}local function by(A,o)for X=1,o do A=((A<<1)&15)|(A>>3)end;return A end
function F.pipes.new(a,U)a.w,a.h=U==1 and 4 or 5,U==3 and 5 or 4
local n,x=a.w,a.h
local M
for X=1,60 do
local Z,ak,R=1,{[1]=true},{1}
while Z~=n*x do
local u={}for z=1,4 do local f,e=(Z-1)%n+a_[z],G((Z-1)/n)+a0[z];if f>=0 and f<n and e>=0 and e<x and not ak[1+f+e*n]then u[#u+1]=1+f+e*n end end
if#u==0 then break end
Z=u[q(#u)];ak[Z]=true;R[#R+1]=Z
end
if Z==n*x and(not M or ap(#R-(n+x+1))<ap(#M-(n+x+1)))then M=R end
end
M=M or(function()local s={};for f=1,n do s[f]=f end;for e=2,x do s[#s+1]=e*n end;return s end)()local A={}for r=1,n*x do A[r]=({5,3,3,7,5})[q(5)]end
local function a2(p,I)local K=I-p;return K==1 and 2 or K==-1 and 4 or K==n and 3 or 1 end
for d,r in ipairs(M)do
local p=d==1 and 4 or a2(r,M[d-1]);local I=d==#M and 2 or a2(r,M[d+1])
A[r]=(1<<(p-1))|(1<<(I-1))end
local ao=0
for r=1,n*x do local o=q(4)-1;local bD=A[r];A[r]=by(bD,o)end
for X,r in ipairs(M)do for o=0,3 do local p=A[r];local d=X;local cU=d==1 and 4 or a2(r,M[d-1]);local cV=d==#M and 2 or a2(r,M[d+1]);if by(p,o)==(1<<(cU-1))|(1<<(cV-1))then ao=ao+o;break end end end
a.m,a.need,a.n=A,ao,0
end
function F.pipes.lit(a)local n,x,ay,s,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then s[1]=1;ay[1]=true end
while d<=#s do
local r=s[d];d=d+1
for z=1,4 do if a.m[r]&(1<<(z-1))~=0 then
local f,e=(r-1)%n+a_[z],G((r-1)/n)+a0[z];local i=1+f+e*n
if f>=0 and f<n and e>=0 and e<x and not ay[i]and a.m[i]&(1<<((z+1)%4))~=0 then ay[i]=true;s[#s+1]=i end
end end
end
return ay,ay[n*x]and a.m[n*x]&2~=0
end
function F.pipes.draw(a,e)local ay=F.pipes.lit(a)local l=G(O(420/a.w,440/a.h));local bG=G(240-l*a.w/2)b.text(16,e,c(false,'Turns: ')..a.n..c(false,' · a master needs ')..a.need,448,18);e=e+32
b.ink(bG-16,e+l/2-5,16,11);b.ink(bG+l*a.w,e+l*(a.h-0.5)-5,16,11)for r=1,a.w*a.h do
local f,a7=bG+(r-1)%a.w*l,e+G((r-1)/a.w)*l
b.box(f,a7,l,l)local aP,aQ,t=f+l/2,a7+l/2,7
for z=1,4 do if a.m[r]&(1<<(z-1))~=0 then
local bi,bj=z==4 and f or z==2 and aP or aP-t,z==1 and a7 or z==3 and aQ or aQ-t
local bh,bg=z%2==0 and l/2 or t*2,z%2==1 and l/2 or t*2
b.ink(bi,bj,bh,bg);if not ay[r]then if z%2==0 then b.cut(bi,bj+3,bh,bg-6)else b.cut(bi+3,bj,bh-6,bg)end end
end end
if ay[r]then b.ink(aP-10,aQ-10,20,20)else b.ink(aP-10,aQ-10,20,20);b.cut(aP-7,aQ-7,14,14)end
b.hit(f,a7,l,l,al(function()a.m[r]=by(a.m[r],1);a.n=a.n+1
local X,ad=F.pipes.lit(a)if ad then ab(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
F.lathe={name={false,'An exact part'}}local ct={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local co={1,2,3,4,3,3,3,[19]=3,[21]=4}function F.lathe.new(a,U)a.over,a.size,a.n,a.max,a.a=26+q(22),40+q(50),0,9-U,b2()end
function F.lathe.draw(a,e)local i=P.current;local t=ct[co[i and i.craftId or 3]or 3]b.bold(16,e,c(false,'Wanted ')..a.size..c(false,' mm, now ')..a.size+a.over,448,22)
b.text(16,e+30,c(false,'Passes left: ')..a.max-a.n,448,18);e=e+66
local u,n=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-n,300,n*2);b.box(69,e+106-n,298,n*2-2)for d=0,7 do b.line(80+d*36,e+105-n,72+d*36,e+105+n)end
for d=0,18 do b.ink(68+d*16,e+64,9,2);b.ink(68+d*16,e+145,9,2)end
b.g:polyline({368,e+105-G(n)+u,386,e+85-G(n)+u,440,e+85-G(n)+u,440,e+105-G(n)+u,368,e+105-G(n)+u})b.text(372,e+52,c(false,'to'),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bx=({3,2,1})[a.a]local aA={{9,3+bx},{4,bx-1>0 and bx-1 or 1},{1,0}}for d=1,3 do
local f=8+(d-1)*156
b.btn(f,e,152,92,'',al(function()local p,I=aA[d][1],aA[d][2];local bX=E(1,p-I+q(I*2+1)-1)a.over=a.over-bX;a.n=a.n+1;a.msg=c(false,'Taken off ')..bX..c(false,' mm')
if a.over<0 then
if a.over==-1 then ab(1,c(false,'A millimetre too thin. They took the part, but made a face.'))else ab(0,c(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif a.over==0 then ab(3,c(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif a.n>=a.max then ab(a.over<=2 and 2 or a.over<=6 and 1 or 0,c(false,'The tool is blunt. Millimetres over: ')..a.over..'.')end
end))b.text(f+4,e+12,D(t[d]),144,16,true);b.bold(f+4,e+50,aA[d][2]==0 and'1'or E(1,aA[d][1]-aA[d][2])..'-'..aA[d][1]+aA[d][2],144,22,true)end
b.btn(8,e+106,464,58,c(false,'Hand it in as it is'),al(function()ab(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c(false,'Handed in. Millimetres over: ')..a.over..'.')end))
end
local a9={1,5,10,25,50,100,200}local bI={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
F.till={name={false,'The queue at the till'}}local function cG(o)local d=0;for r=#a9,1,-1 do d=d+o//a9[r];o=o%a9[r]end;return d end
local function cR(o)return'$'..o//100 ..'.'..(o%100<10 and'0'or'')..o%100 end
function F.till.new(a,U)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aU=U==1 and q(38)*5 or q(380);a.q[d]={aU,aU<=100 and(q(2)==1 and 100 or 200)or aU<=200 and 200 or 500,q(#bI)}end end
m.BUYER=bI
function m.change(a,au,o)local s=a.q[a.i];local ao=s[2]-s[1]if au~=ao then a.bad=a.bad+1;a.note=c(false,'Last buyer: wrong, it should be ')..cR(ao)..'.'else a.more=a.more+o-cG(ao);a.note=c(false,'The last buyer is content.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;ab(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c(false,'The queue melted away. Even the lapdog bowed.')or c(false,'You counted it together, aloud, with the whole shop.'))end
end
local ck={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local bb={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
F.order={name={false,'Everything in order'}}function F.order.new(a,U)a.s,a.put={},{};local ak={};while#a.s<3+U do local d=q(9);if not ak[d]then ak[d]=true;a.s[#a.s+1]=d end end end
function F.order.draw(a,e)local i=P.current;local aO=not a.gig and i and i.craftId==23 and bb or ck
if not a.go then
e=b.wrap(aO==bb and c(false,'The film tore. Join the pieces like this:')or c(false,'The waiter said it in one breath:'),e,444,26)+12
for d,r in ipairs(a.s)do b.bold(60,e+(d-1)*46,d..'. '..D(aO[r]),380,26)end
b.btn(8,600,464,70,c(false,'Got it'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',al(function()a.go=1 end));return
end
b.text(16,e,c(false,'What was number ')..#a.put+1 ..'?',448,21);e=e+36
for d=1,#a.s do b.box(8+(d-1)*77,e,72,40);if a.put[d]then b.text(10+(d-1)*77,e+12,D(aO[a.put[d]]),68,14,true)end end
e=e+60
for r=1,9 do b.btn(8+(r-1)%3*156,e+G((r-1)/3)*92,152,84,D(aO[r]),al(function()a.put[#a.put+1]=r
if#a.put==#a.s then
local ad=0;for d=1,#a.s do if a.s[d]==a.put[d]then ad=ad+1 end end
local bs=#a.s-ad
ab(bs==0 and 3 or bs<=2 and 1 or 0,bs==0 and c(false,'Word for word. Somebody at the third table wept with pleasure.')or aO==bb and c(false,'The wedding came before they met. The hall decided it was art.')or c(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local bd={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}F.truth={name={false,'Testimonies'}}local function bB(a,aB)local o=0;for d=1,4 do local l=a.s[d];local C;if l[1]==1 then C=aB==l[2]elseif l[1]==2 then C=aB~=l[2]else C=aB==l[2]or aB==l[3]end;if C then o=o+1 end end;return o end
m.truths=bB
function F.truth.new(a,U)for X=1,400 do
a.s={}for d=1,4 do local t=q(U==1 and 2 or 3);local p=q(4);local I=p%4+1;if t==2 and q(2)==1 then p=d end;a.s[d]={t,p,I}end
a.n=q(2)==1 and 1 or U==1 and 3 or q(3)local bp,aB=0,0
for B=1,4 do if bB(a,B)==a.n then bp=bp+1;aB=B end end
if bp==1 then a.who=aB;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for B=1,4 do if bB(a,B)==2 then a.who=B end end end
a.lives=2;a.loot=q(4)end
local cj={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function F.truth.draw(a,e)e=b.wrap(c(false,'Missing: ')..D(cj[a.loot])..c(false,'. Told the truth: ')..a.n..c(false,' of 4.'),e,444,26,3)+14
for d=1,4 do
local l=a.s[d]b.card(8,e,464,92,al(function()if d==a.who then ab(a.lives==2 and 3 or 2,c(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else a.lives=a.lives-1;if a.lives==0 then ab(0,c(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else b.err=c(false,'It does not fit. One answer is left.')end end
end))b.bold(20,e+12,D(bd[d]),430,20)local p,I=D(bd[l[2]]),D(bd[l[3]])b.text(20,e+48,l[1]==1 and c(false,'"Guilty: ')..b.lower(p)..c(false,'"')or l[1]==2 and(l[2]==d and c(false,'"It was not me"')or c(false,'"Certainly not: ')..b.lower(p)..c(false,'"'))or c(false,'"Either ')..b.lower(p)..c(false,' or ')..b.lower(I)..c(false,'"'),440,19)
e=e+100
end
b.text(16,e+4,c(false,'Tap the guilty one.'),448,18,true)end
F.field={name={false,'In one pass'}}function F.field.new(a,U)local n,x=5,U==1 and 4 or 5
local M
for d=1,80 do
if d%10==0 then b.pause(3)end
local Z=q(n*x);local ak,R={[Z]=true},{Z}
while true do
local u,bl={},9
for z=1,4 do
local f,e=(Z-1)%n+a_[z],G((Z-1)/n)+a0[z];local i=1+f+e*n
if f>=0 and f<n and e>=0 and e<x and not ak[i]then
local o=0;for K=1,4 do local p,I=f+a_[K],e+a0[K];if p>=0 and p<n and I>=0 and I<x and not ak[1+p+I*n]then o=o+1 end end
if o<bl then bl,u=o,{i}elseif o==bl then u[#u+1]=i end
end
end
if#u==0 then break end
Z=u[q(#u)];ak[Z]=true;R[#R+1]=Z
end
if#R>=n*x-5 and#R<=n*x-1 and(not M or#R<#M)then M=R elseif not M and#R==n*x then a.full=R end
end
M=M or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=n,x,{M[1]},#M,0
a.free={};for r=1,n*x do a.free[r]=0 end;for X,r in ipairs(M)do a.free[r]=1 end
a.best=M
end
function m.pass(a,r,c1,cF)local br=a.p[#a.p]if#a.p>1 and(r==a.p[#a.p-1]or r==br)then a.p[#a.p]=nil;a.back=a.back+1;return end
if c1[r]then return end
local cB,cC=ap((r-1)%a.w-(br-1)%a.w),ap(G((r-1)/a.w)-G((br-1)/a.w))
if cB+cC~=1 then b.err=c(false,'Only to the next square.');return end
a.p[#a.p+1]=r
if#a.p==a.all then ab(a.back<=1 and 3 or a.back<=8 and 2 or 1,cF and c(false,'The field lies as if combed. The rooks came to check and approved.')or c(false,'The block is done, and no dog was met twice.'))end
end
F.seek={name={false,'The search'}}function F.seek.new(a,U)a.w=5+(U>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=q(a.w),q(a.w),{},6-G(U/3),0 end
function m.dig(a,p,I)local z=ap(p-a.x)+ap(I-a.y);a.t[p*10+I]=z;a.n=a.n+1;a.left=a.left-1
if z==0 then ab(a.n<=3 and 3 or a.left>=1 and 2 or 1,c(false,'Here it is. It lay and kept silent, as always.'))elseif a.left<=0 then ab(0,c(false,'Evening. It was where you had your lunch.'))end
end
function m.gig(d,B)if m.cur and not m.cur.stars then b.err=c(false,'First finish what you began.');b.screen='hands';return false end
local a={k=d,gig=B,day=w(),z=3}m.cur=a;F[d].new(a,B.lv or 1);b.screen='hands'return true
end
function m.start(d)
local i=P.current
d=d or m.pick(i)if not d or m.cur and not m.cur.stars then return false end
local a={k=d,z=3}m.cur=a;F[d].new(a,b2());m.last=w();m.next=w()+14+q(14)b.screen='hands'return true
end
function m.ready()local i=P.current;return i and m.kind(i)and v.S(b.hero)==i.cid and w()-m.last>=7 end
function m.take()if m.cur and not m.cur.stars then b.screen='hands';return true end
if not m.ready()then b.err=c(false,'A hard task is given once a week. The next one in days: ')..E(1,7-(w()-m.last))..'.';return false end
if b.person.energy<20 then b.err=c(false,'Your hands do not obey: you need 20 energy.');return false end
return y.tx(function()b.person.energy=b.person.energy-8;return m.start()end)end
local function aF()local a=m.cur
if not a then b.screen=v.S(b.hero)and'place'or'map';return end
local B=F[a.k]b.header(D(B.name),a.gig and b.Gigs.title(a)or P.current and P.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c(false,'You stepped back')or nil)local e=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,c(false,'Go on'),function()local b0=a.gig;m.cur=nil;if b0 then b.Gigs.leave(b0)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif m.back=='week'then m.back=nil;L.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c(false,'Go on playing')or c(false,'Begin'),al(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.gig.hard and not a.was then b.btn(8,624,464,54,c(false,'Do it like everybody, no game'),al(function()ab(1,c(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if a.book then return cz(a)end
B.draw(a,72)if m.cur==a and not a.stars then b.Rules.mark(a.k,(B.at or{438,64})[1],(B.at or{438,64})[2],al(function()a.seenHow=nil end))end
end
m.drawing=aF
L.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},
o={{{false,'Do it yourself'},function(X,p)m.start(p.k);m.back='week';return c(false,'You rolled up your sleeves.')end,{'',''}},{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})
local aK={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local bV={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
L.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})m.CALL,m.THANKS=aK,bV
local function bF(h)
for d=#m.log,1,-1 do local K=m.log[d]if w()>=K.d and h.alive and not b.noEvents and not L.q[1]and(K.s==3 or P.current)then table.remove(m.log,d);L.push(K.s==3 and'hand_thanks'or'hand_claim',{n=D(bV[K.k])});break end
end
local i=P.current
if not(m.cur and m.cur.gig)and(not i or m.cur and w()-m.last>13)then m.cur=nil end
if not h.alive or b.noEvents or not i or w()<m.next or L.q[1]or not m.ready()or(i.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or m.cur then return end
local d=m.pick(i)if d and L.push('hand_call',{k=d,n=D(aK[d])})then m.next=w()+H((28+q(21))*O(3,1+m.n/15))end
end
y.reg('hands',{reset=function()m.cur,m.next,m.last,m.n,m.three,m.back,m.log,m.kept=nil,10,-9,0,0,nil,{},nil end,week_end=bF,extra=function()return{c=m.cur,n=m.next,l=m.last,k=m.n,t=m.three,g=m.log,kp=m.kept}end,setExtra=function(f)m.kept=f.kp;m.cur,m.next,m.last,m.n,m.three,m.log=f.c,f.n or w()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{};local a=m.cur;if a and not a.stars and a.z~=3 and F[a.k]then local B=a.gig;m.cur={k=a.k,gig=B,day=a.day or w(),z=3};F[a.k].new(m.cur,B and B.lv or 1)end end,
deal_cards=function(an)if m.cur and not m.cur.stars then an[#an+1]={c(false,'Finish: ')..D(F[m.cur.k].name),b.go('hands')}elseif m.ready()then an[#an+1]={c(false,'Take a hard task at work'),m.take}end end,
screens={hands=aF},})
end
do
local b=y.V
local G,O,E,H,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,a5=b.L,b.roll
local v,aL,aE,Y,L,ai=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local k={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=k
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function a3(o)return tostring(o or''):match('^%S+')or''end
local function w()return b.elapsed or 0 end
local ba={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return Y.trait(f.p,'record')end,elder=function(f)return Y.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local bL={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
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
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local bS={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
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
},}local a8={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local bM={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local bN={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local bT={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local bO={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local cs={0,18,32,46,60}local aC={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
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
}local bP={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}k.LIKE=bP
local cu={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local cm={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function aH(j)return j.cid..':'..j.name end
function k.temper(j)return j.tr or 1 end
function k.moodOf(j)local J=a5(j.cid*31+#j.name*7+j.slot,w()+77,10);return J<=3 and 1 or J<=7 and 2 or J<=8 and 3 or 4 end
local function bf(j)local t=v.Cities()[j.cid]
local K=aL.econState and aL.econState(t)return{npc=j,p=b.person,t=t,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=K and K.mult or 1}end
local function b3(t)local M,z=nil,1e9
local f,e=v.xy(t.cells[1])for r,u in ipairs(v.Cities())do
if u~=t and not u.ghost and u.cells[1]then local p,I=v.xy(u.cells[1]);local s=math.abs(p-f)+math.abs(I-e)+a5(r,w()+3,4);if s<z then M,z=u,s end end
end
return M
end
function k.fill(C,j)local l,t=D(C),v.Cities()[j.cid]if l:find('{o}',1,true)then
local u
for X,s in ipairs(ai.townPeople(j.cid))do if s.name~=j.name and(not u or q(2)==1)then u=s end end
k.other=u and u.name
l=l:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(p,I)return'{o} '..(u and u.fem and I or p)end):gsub('{o}',(u and a3(u.name)or c(false,'A neighbour')))
end
if l:find('{w}',1,true)then local u=b3(t);l=l:gsub('{w}',u and v.title(u)or c(false,'Faraway'))end
l=l:gsub('{h}',a3(b.person.name)):gsub('{m}',(aL.mayor(t):gsub('%%',''))):gsub('{r}',Y.craftName(j.craftId)):gsub('{p}',t.items and t.items[1]and v.product(t,1)or'')
return L.say({l,l},{f=j.fem,c=j.cid})end
local function at(cX,j,c4)local f,aw,be=bf(j),{},{}for X,s in ipairs(cX)do
local C=type(s[1])=='table'and s[1]or s
local a=C~=s and s[2]if not(a and not ba[a](f))and not(C~=s and s[3]and s[3]~=c4)then
local n=C[1]or C[2]local x=#n*131+(n:byte(8)or 0)*7+(n:byte(-9)or 0)+(n:byte(14)or 0)local aJ=false
for X,l in ipairs(k.seen)do if l==x then aJ=true;break end end
be[#be+1]={C,x}if not aJ then aw[#aw+1]={C,x};if a or(C~=s and s[3])then aw[#aw+1]=aw[#aw]end end
end
end
local Q=#aw>0 and aw or be
if#Q==0 then return''end
local B=Q[q(#Q)]k.seen[#k.seen+1]=B[2]if#k.seen>60 then table.remove(k.seen,1)end
return k.fill(B[1],j)end
k.pick=at
function k.advice(j)local h,f,t=b.person,bf(j),v.Cities()[j.cid]
local Q={}local function aq(cZ,cD)Q[#Q+1]={cZ,cD}end
if(h.illness or 0)>0 then aq('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then aq('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then aq('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not f.job then aq('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if f.m>=9 and b.Items and not b.Items.hasItem(17)and f.heat<12 then aq('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then aq('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not ba.boss(f)then aq('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if f.job and(h.tenure or 0)>=0 and not h.hasRec then aq('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local B=b.Goods.tip(j.cid);if B then aq(B,B)end end
local n=b3(t)if n then
local ar=H((aL.meanWeeklyWage(n)or 20)*(aL.econState(n).mult or 1))aq('«В городе '..n.ru..' платят около $'..ar..' в неделю. '..(n.now>0 and'Делают там: '..b.lower(v.product(n,1))..'».'or'Заводов нет, зато тихо».'),'"In '..n.en..' they pay about $'..ar..' a week."')
if a5(j.slot,w(),2)==1 then aE.record(n.id,'jobs',c(false,'about $')..ar..c(false,' a week'),j.name,false)end
end
local s=Q[(w()+j.slot+#k.seen)%#Q+1]k.seen[#k.seen+1]=-w()if#k.seen>60 then table.remove(k.seen,1)end
return c(s[1],s[2])end
function k.open(j)j.tr=j.tr or 1
ai.selectedNpc=j
k.ask,k.said,k.list=nil,nil,nil
k.line=at(bL,j,j.tr)b.err=nil;b.screen='talk_npc'end
ai.openTalk=k.open
y.mods.social.openTalk=k.open
local function aG(h,cS,c2)h.mood=S((h.mood or 60)+cS,0,100);h.stress=S((h.stress or 0)+c2,0,100)end
local function aI(j,o)local a=aE.addContact(j.name,j.role,j.cid,0);a.trust=S((a.trust or 14)-o,0,100)end
function k.say(j,aj)
local h=b.person
if h.energy<4 then b.err=c(false,'You are too tired to talk.');return false end
if not b.Week.spend(30)then return false end
h.energy=E(0,h.energy-3)local aW,az=j.tr,k.moodOf(j)local T=bP[aj][aW]
local d=aH(j)if k.last[d]==aj and T>0 then T=T-1 end
k.last[d]=aj
if aj=='complain'and az==4 then T=3 elseif az==4 and T>1 then T=T-1 elseif az==1 and T==1 then T=2 end
local _=({[0]=-2,4,7,10})[T]k.said=nil
if aj=='joke'then
local ad=q(100)<=30+(h.stats[5]or 5)*4+T*9+(b.Goods and b.Goods.bonus('joke')or 0)k.said=at(bM,j)k.line=at(ad and bN or bT,j)_=ad and 6+T*2 or(az==4 or T==1)and-2 or 1
aG(h,ad and 7 or-2,ad and-6 or 2)elseif aj=='life'then
local o=k.known[d]or 0
if o<5 and j.trust>=cs[o+1]and(T>0 or j.trust>=25)then
local cd=bO[o+1]k.known[d]=o+1
k.line=k.fill(cd[(a5(j.cid*7+j.slot,40+o,#cd))],j)_=9
elseif o>=5 then k.line=c(false,'You know this life almost by heart. It is still pleasant to listen.');_=4
else k.line=at(a8.life,j);_=o==0 and 1 or 2 end
aG(h,3,-3)elseif aj=='advice'then k.line=k.advice(j);aG(h,2,-2)elseif T==0 then k.line=at(a8[aj],j);aG(h,-1,1)else
local b5=aj=='gossip'and b.Events and b.Events.news
if b5 and q(4)==1 then k.line=c(false,'"Heard? ')..b5..c(false,'"')else k.line=at(bS[aj],j,aW)end
if aj=='complain'then aG(h,2,-9)else aG(h,4,-3)end
end
if _<0 then aI(j,-_)else
local X,bm=ai.bond(j,H(_*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not bm then b.err=c(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aj=='gossip'and T>0 and k.other and q(8)==1 then
for X,a in ipairs(aE.contacts)do if a.name==k.other and a.cid==j.cid then a.trust=E(0,(a.trust or 14)-3);k.said=c(false,'Word reached the person you discussed: ')..a3(a.name)..c(false,' -3 trust.')end end
end
k.other=nil
if q(5)<=2 and k.askDay[d]~=w()then k.askDay[d]=w();k.question(j)end
return _
end
function k.question(j,o)local f,Q=bf(j),{}for r,s in ipairs(aC)do
if not s[3]or ba[s[3]](f)then local aJ;for X,l in ipairs(k.seen)do aJ=aJ or l==100000+r end;if not aJ then Q[#Q+1]=r end end
end
if o==nil and#Q==0 then return end
local r=o or Q[q(#Q)]k.seen[#k.seen+1]=100000+r
if#k.seen>60 then table.remove(k.seen,1)end
k.ask=r;k.askText=k.fill(aC[r][1],j)end
k.questions=#aC
function k.answer(j,d)local s=aC[k.ask or 0];local p=s and s[2][d]
if not p then return false end
local h,V=b.person,p[4]if V and(V.cash or 0)<0 and h.cash<-V.cash then b.err=c(false,'Not enough money.');return false end
return y.tx(function()local o,aW=p[2],tostring(j.tr)if p[5]and p[5]:find(aW,1,true)then o=o+3 end
if p[6]and p[6]:find(aW,1,true)then o=o-4 end
local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)local c3=V and L.fx(h,V,{n=j.name,f=j.fem,c=j.cid})or''k.said=nil
k.line=k.fill(p[3],j)..' '..c(false,'Trust ')..(o>0 and'+'or'')..o..'. '..c3
k.ask=nil
return true
end)end
local function cO(j)local h=b.person
if h.energy<10 then b.err=c(false,'You need at least 10 energy.');return end
if h.learnDay==b.elapsed then b.err=c(false,'Enough lessons for today.');return end
if not b.Week.spend(60)then return end
h.learnDay=b.elapsed;h.energy=E(0,h.energy-7)local cQ=Y.gainCraft(h,j.craftId,j.trust>=55 and 3 or 2)local i=b.Jobs and b.Jobs.current
if i and i.craftId==j.craftId then i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,j.craftId)end
ai.bond(j,5)k.said=nil
k.line=Y.craftName(j.craftId)..': '..(cQ or Y.craftLevel(h,j.craftId))..'/100. '..({c(false,'"Remember it with your hands, not your head."'),c(false,'"Again. And again. Now it is almost not a shame."'),c(false,'"Who taught you that? Oh, I did, yesterday."'),c(false,'"Spoiled it? Good. It is educational damage."')})[w()%4+1]
end
local function cP(j)local h=b.person
if h.cash<4 then b.err=c(false,'You need $4.');return end
if not b.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=S((h.satiety or 50)+32,0,100);h.mood=S((h.mood or 60)+7,0,100)local X,bm=ai.bond(j,13)
local ca=b.Items and b.Items.weeklyRoomRent(v.Cities()[j.cid])if ca then aE.record(j.cid,'rent','$'..ca..c(false,'/wk'),j.name,false)end
k.said=nil
k.line=not bm and c(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({c(false,'You ate the soup in silence and argued about the compote.'),c(false,'You shared lunch and talked about how the town lives.'),c(false,'The cutlets were of different sizes. You got the bigger one.'),c(false,'"You pay? Then a pie as well."')})[w()%3+1]
end
local function cL(j)local h=b.person
if w()-(ai.helpedDay[j.name]or-99)<14 then b.err=c(false,'This friend helped you recently. Wait a couple of weeks.');return end
y.tx(function()ai.helpedDay[j.name]=w();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(c(false,'Friends'),j.name..c(false,' gave a recommendation.'))k.said=nil;k.line=c(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
function k.give(j,aS)local F,h=b.Goods,b.person
local d=aH(j)if w()-(k.gift[d]or-99)<7 then b.err=c(false,'One present a week, or it looks like a bribe.');return false end
local T,aU=F.liking(aS,j.tr)
return y.tx(function()if not F.take(aS)then return false end
k.gift[d]=w()local o=T==0 and-2 or O(18,H((5+aU^0.5*2)*(T==2 and 1.4 or 0.8)))local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)k.list,k.said=nil,nil
k.line=k.fill(T==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or T==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},j)..' '..c(false,'Trust ')..(o>0 and'+'or'')..o..'.'if b.Family and b.Family.p and b.Family.p.n==j.name and o>0 then b.Family.p.love=S(b.Family.p.love+G(o/2),0,100)end
return true
end)end
local function aF()local j,h=ai.selectedNpc,b.person
if not j or not h then b.screen='place';return end
j.trust=ai.findTrust(j.cid,j.name);j.tr=j.tr or 1
local az=k.moodOf(j)b.header(j.name,j.age..c(false,' y · ')..j.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,j,az==1 and 1 or az==4 and 2 or nil)b.bold(134,72,ai.friendTier(j.trust),220,20);b.text(360,75,j.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,G(328*S(j.trust,0,100)/100),8)b.text(134,120,j.trait,332,18);b.text(134,145,c(false,'Today ')..D(cm[az]),332,17)
b.text(134,170,j.place..c(false,' · known of their life: ')..(k.known[aH(j)]or 0)..'/5',332,16)local e=210
if k.said then e=b.wrap(k.said,e,448,22,3)+4 end
if k.line then e=b.wrap(k.line,e,448,25,k.said and 4 or 6)+4 end
if k.ask then
e=b.wrap(k.askText,E(e+4,300),448,26,5)+10
for d,p in ipairs(aC[k.ask][2])do b.btn(8,e,464,58,D(p[1]),function()k.answer(j,d)end);e=e+64 end
b.bottom(function()k.ask=nil end);return
end
if k.list then
local Q=b.Goods.gifts()
b.bold(16,366,c(false,'What to give?'),448,20)if#Q==0 then b.wrap(c(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for d=1,O(8,#Q)do local z=b.Items.def(Q[d]);b.btn(8+(d-1)%2*236,396+G((d-1)/2)*58,228,52,c(z[2],z[3]),function()k.give(j,Q[d])end)end
b.bottom(function()k.list=nil end);return
end
e=366
b.text(16,e-2,c(false,'Talk, half an hour:'),448,16)
for d,s in ipairs(cu)do b.btn(8+(d-1)%2*236,e+19+G((d-1)/2)*49,228,44,D(s[2]),function()k.say(j,s[1])end)end
e=e+219
local am={{c(false,'Learn the trade'),cO},{c(false,'Lunch · $4, 1 h'),cP}}if b.Goods then am[#am+1]={c(false,'Give a present...'),function()k.list=true end}end
if j.trust>=55 then am[#am+1]={c(false,'Ask for help'),cL}end
local aD=b.Family
if aD and aD.p and aD.p.n==j.name then am[#am+1]={c(false,'Family'),b.go('family')}elseif aD and aD.canCourt(j)then am[#am+1]={c(false,'Date · 2 h, $4'),function()aD.court(j)end}end
local n=#am>4 and 152 or 228
local bt=#am>4 and 3 or 2
for d,p in ipairs(am)do b.btn(8+(d-1)%bt*(n+4+(bt==2 and 4 or 0)),e+G((d-1)/bt)*49,n,44,p[1],function()p[2](j)end)end
b.bottom(function()b.open('place',3)end)end
local bQ={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function k.request(bu,bY)
local Q=bQ[bu.tpl or 0]if not Q or#Q==0 then return bY end
local d=(#bu.name+(ai.lastReqDay or 0))%(#Q+1)if d==0 then return bY end
local l=D(Q[d]):gsub('{h}',a3(b.person.name)):gsub('{a}',tostring(bu.amt))return L.say({l,l},{})end
k.pools={HELLO=bL,SAY=bS,BAD=a8,JOKE=bM,LAUGH=bN,SILENCE=bT,LIFE=bO,ASK=aC,REQ=bQ}
local function cb()k.askDay={};k.seen,k.known,k.gift,k.last,k.ask,k.line,k.said,k.list={},{},{},{},nil,nil,nil,nil end
y.reg('talk',{reset=cb,week_end=function()for d,z in pairs(k.gift)do if w()-z>30 then k.gift[d]=nil end end;k.askDay={}end,
extra=function()return{s=k.seen,k=k.known,g=k.gift}end,setExtra=function(f)cb();k.seen,k.known,k.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aF},})
end
