return function()
local c=L17
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local p,T,N,az=a.World,a.Hero,a.Scene,a.Jobs
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local j={cur=nil,next=10,last=-9,n=0,three=0,log={}}a.Hands=j
local cB={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local cS={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
j.BY,j.ROLE=cB,cS
function j.kind(S)return S and(cS[S.roleId]or cB[S.craftId or 3])end
function j.pick(...)return(c.F[5048]or c.cold(5048,function()return j,a,m end))(...)end
local function a_()local S=az.current;local g=T.craftLevel(a.person,S and S.craftId or 3);return g<30 and 1 or g<60 and 2 or 3 end
local i={}j.G=i
local function U(...)return(c.F[5049]or c.cold(5049,function()return i,j,T,az,e,G,a,m,y,P,F,B end))(...)end
local function fA(f,D,z,E)for d=-z,z,2 do local K=C(E(d));if K>0 then a.ink(f-K,D+d,K*2+1,2)end end end
local function ac(eJ)return function()c.tx(function()eJ(j.cur);return true end)end end
j.finish,j.act=U,ac
local d6={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local bo={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}j.ILL=bo
i.dx={name={false,'Seeing a patient'}}function i.dx.new(b,W)b.ill,b.seen,b.max,b.who=m(#bo),{},W==1 and 4 or 3,m(900)local ay,bH={b.ill},{[b.ill]=true}while#ay<5 do local d=m(#bo);if not bH[d]then bH[d]=true;ay[#ay+1]=d end end
table.sort(ay);b.o=ay
end
local function eh(b)local D=72
for V,J in ipairs(b.o)do
local q=''for d=1,6 do local g=bo[J][d+1];if g>1 then q=q..(q~=''and', 'or'')..G(d6[d][g])end end
a.bold(16,D,G(bo[J][1]),448,20)D=a.wrap(q==''and e(false,'everything else is normal')or q,D+26,444,21,3)+12
end
a.btn(8,622,464,60,e(false,'Back to the patient'),ac(function()b.book=nil end))end
local cE={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}i.scale={name={false,'A medicine by prescription'}}
function i.scale.new(b,W)b.w=W==1 and{1,3,9}or{1,3,9,27}b.need,b.drug,b.i,b.l,b.r,b.miss={},{},1,{},{},0
for d=1,3 do b.need[d]=1+m(W==1 and 12 or 39);b.drug[d]=(m(2)+(d-1)*2-1)%#cE+1 end
for d=1,#b.w do b.l[d],b.r[d]=false,false end
end
j.DRUG=cE
i.pipes={name={false,'The network'}}local bk,bl={0,1,0,-1},{-1,0,1,0}local function du(x,g)for V=1,g do x=((x<<1)&15)|(x>>3)end;return x end
function i.pipes.new(...)return(c.F[5050]or c.cold(5050,function()return bk,bl,ad,m,C,du end))(...)end
function i.pipes.lit(b)local K,s,a0,X,d=b.w,b.h,{},{},1
if b.m[1]&8~=0 then X[1]=1;a0[1]=true end
while d<=#X do
local J=X[d];d=d+1
for M=1,4 do if b.m[J]&(1<<(M-1))~=0 then
local f,D=(J-1)%K+bk[M],C((J-1)/K)+bl[M];local S=1+f+D*K
if f>=0 and f<K and D>=0 and D<s and not a0[S]and b.m[S]&(1<<((M+1)%4))~=0 then a0[S]=true;X[#X+1]=S end
end end
end
return a0,a0[K*s]and b.m[K*s]&2~=0
end
function i.pipes.draw(...)return(c.F[5051]or c.cold(5051,function()return i,e,a,ac,U,C,P,du end))(...)end
i.lathe={name={false,'An exact part'}}local ea={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local d4={1,2,3,4,3,3,3,[19]=3,[21]=4}function i.lathe.new(b,W)b.over,b.size,b.n,b.max,b.a=26+m(22),40+m(50),0,9-W,a_()end
function i.lathe.draw(...)return(c.F[5052]or c.cold(5052,function()return az,e,d4,G,ea,a,ac,m,U,C,y end))(...)end
local bZ={1,5,10,25,50,100,200}local cA={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
i.till={name={false,'The queue at the till'}}local function eC(g)local d=0;for J=#bZ,1,-1 do d=d+g//bZ[J];g=g%bZ[J]end;return d end
local function eX(g)return'$'..g//100 ..'.'..(g%100<10 and'0'or'')..g%100 end
function i.till.new(b,W)b.i,b.q,b.put,b.bad,b.more=1,{},{},0,0;for d=1,3 do local bE=W==1 and m(38)*5 or m(380);b.q[d]={bE,bE<=100 and(m(2)==1 and 100 or 200)or bE<=200 and 200 or 500,m(#cA)}end end
j.BUYER=cA
function j.change(...)return(c.F[5053]or c.cold(5053,function()return e,eC,U,eX end))(...)end
local dU={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local d3={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
i.order={name={false,'Everything in order'}}function i.order.new(b,W)b.s,b.put={},{};local bH={};while#b.s<3+W do local d=m(9);if not bH[d]then bH[d]=true;b.s[#b.s+1]=d end end end
function i.order.draw(...)return(c.F[5054]or c.cold(5054,function()return az,e,dU,d3,G,a,ac,U,C end))(...)end
local ec={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}i.truth={name={false,'Testimonies'}}local function dA(b,a1)local g=0;for d=1,4 do local q=b.s[d];local o;if q[1]==1 then o=a1==q[2]elseif q[1]==2 then o=a1~=q[2]else o=a1==q[2]or a1==q[3]end;if o then g=g+1 end end;return g end
j.truths=dA
function i.truth.new(...)return(c.F[5055]or c.cold(5055,function()return m,dA end))(...)end
local b5={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function i.truth.draw(...)return(c.F[5056]or c.cold(5056,function()return e,b5,G,a,ec,ac,U end))(...)end
i.field={name={false,'In one pass'}}function i.field.new(...)return(c.F[5057]or c.cold(5057,function()return bk,bl,a,m,C end))(...)end
function j.pass(...)return(c.F[5058]or c.cold(5058,function()return e,a,ad,U,C end))(...)end
i.seek={name={false,'The search'}}function i.seek.new(b,W)b.w=5+(W>1 and 1 or 0);b.x,b.y,b.t,b.left,b.n=m(b.w),m(b.w),{},6-C(W/3),0 end
function j.dig(b,t,w)local M=ad(t-b.x)+ad(w-b.y);b.t[t*10+w]=M;b.n=b.n+1;b.left=b.left-1
if M==0 then U(b.n<=3 and 3 or b.left>=1 and 2 or 1,e(false,'Here it is. It lay and kept silent, as always.'))elseif b.left<=0 then U(0,e(false,'Evening. It was where you had your lunch.'))end
end
function j.gig(d,k)if j.cur and not j.cur.stars then a.err=e(false,'First finish what you began.');a.screen='hands';return false end
local b={k=d,gig=k,day=F(),z=3}j.cur=b;i[d].new(b,k.lv or 1);a.screen='hands'return true
end
function j.start(d)
local S=az.current
d=d or j.pick(S)if not d or j.cur and not j.cur.stars then return false end
local b={k=d,z=3}j.cur=b;i[d].new(b,a_());j.last=F();j.next=F()+14+m(14)a.screen='hands'return true
end
function j.ready()local S=az.current;return S and j.kind(S)and p.S(a.hero)==S.cid and F()-j.last>=7 end
function j.take()if j.cur and not j.cur.stars then a.screen='hands';return true end
if not j.ready()then a.err=e(false,'A hard task is given once a week. The next one in days: ')..y(1,7-(F()-j.last))..'.';return false end
if a.person.energy<20 then a.err=e(false,'Your hands do not obey: you need 20 energy.');return false end
return c.tx(function()a.person.energy=a.person.energy-8;return j.start()end)end
local function aq(...)return(c.F[5059]or c.cold(5059,function()return i,j,az,e,N,G,a,p,ac,eh,U end))(...)end
j.drawing=aq
N.later('hand_call',112,function()return j,e,N end)
local cC={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local cV={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
N.later('hand_thanks hand_claim',113,function()return N end)j.CALL,j.THANKS=cC,cV
local function aU(h)
for d=#j.log,1,-1 do local A=j.log[d]if F()>=A.d and h.alive and not a.noEvents and not N.q[1]and(A.s==3 or az.current)then table.remove(j.log,d);N.push(A.s==3 and'hand_thanks'or'hand_claim',{n=G(cV[A.k])});break end
end
local S=az.current
if not(j.cur and j.cur.gig)and(not S or j.cur and F()-j.last>13)then j.cur=nil end
if not h.alive or a.noEvents or not S or F()<j.next or N.q[1]or not j.ready()or(S.weeksWorked or 0)<1 or(h.illness or 0)>1 or a.Trip and a.Trip.away()or j.cur then return end
local d=j.pick(S)if d and N.push('hand_call',{k=d,n=G(cC[d])})then j.next=F()+B((28+m(21))*P(3,1+j.n/15))end
end
c.reg('hands',{reset=function()j.cur,j.next,j.last,j.n,j.three,j.back,j.log,j.kept=nil,10,-9,0,0,nil,{},nil end,week_end=aU,extra=function()return{c=j.cur,n=j.next,l=j.last,k=j.n,t=j.three,g=j.log,kp=j.kept}end,setExtra=function(f)j.kept=f.kp;j.cur,j.next,j.last,j.n,j.three,j.log=f.c,f.n or F()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{};local b=j.cur;if b and not b.stars and b.z~=3 and i[b.k]then local k=b.gig;j.cur={k=b.k,gig=k,day=b.day or F(),z=3};i[b.k].new(j.cur,k and k.lv or 1)end end,
deal_cards=function(ap)if j.cur and not j.cur.stars then ap[#ap+1]={e(false,'Finish: ')..G(i[j.cur.k].name),a.go('hands')}elseif j.ready()then ap[#ap+1]={e(false,'Take a hard task at work'),j.take}end end,
screens={hands=aq},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,aG,aH,T,N,aN=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Social
local O={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
a.Talk=O
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function ce(g)return tostring(g or''):match('^%S+')or''end
local function F()return a.elapsed or 0 end
local b3={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(a.hour or 8)>=18 end,morning=function(f)return(a.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return a.Biz and a.Biz.firms and#a.Biz.firms>0 end,mayor=function(f)return a.Politics and a.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return a.Family and a.Family.p end,kids=function()return a.Family and#a.Family.kids>0 end,alone=function()return not(a.Family and a.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return T.trait(f.p,'record')end,elder=function(f)return T.age(f.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local cI={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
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
},}local bJ={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local cK={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local cL={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local cT={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local cM={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local br={0,18,32,46,60}local aW={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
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
}local cN={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}O.LIKE=cN
local eb={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local dV={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function ar(af)return af.cid..':'..af.name end
function O.temper(af)return af.tr or 1 end
function O.moodOf(af)local z=am(af.cid*31+#af.name*7+af.slot,F()+77,10);return z<=3 and 1 or z<=7 and 2 or z<=8 and 3 or 4 end
local function b9(af)local v=p.Cities()[af.cid]
local A=aG.econState and aG.econState(v)return{npc=af,p=a.person,t=v,m=a.current(),heat=a.heat(a.hero),job=a.Jobs and a.Jobs.current,eco=A and A.mult or 1}end
local function bD(v)local c0,M=nil,1e9
local f,D=p.xy(v.cells[1])for J,ay in ipairs(p.Cities())do
if ay~=v and not ay.ghost and ay.cells[1]then local t,w=p.xy(ay.cells[1]);local X=math.abs(t-f)+math.abs(w-D)+am(J,F()+3,4);if X<M then c0,M=ay,X end end
end
return c0
end
function O.fill(...)return(c.F[5060]or c.cold(5060,function()return aG,T,e,N,aN,G,O,a,p,m,ce,bD end))(...)end
local function cr(...)return(c.F[5061]or c.cold(5061,function()return b3,O,b9,m end))(...)end
O.pick=cr
function O.advice(...)return(c.F[5062]or c.cold(5062,function()return aG,b3,aH,e,O,a,p,b9,bD,F,am,B end))(...)end
function O.open(af)af.tr=af.tr or 1
aN.selectedNpc=af
O.ask,O.said,O.list=nil,nil,nil
O.line=cr(cI,af,af.tr)a.err=nil;a.screen='talk_npc'end
aN.openTalk=O.open
c.mods.social.openTalk=O.open
local function eB(h,eY,fn)h.mood=Q((h.mood or 60)+eY,0,100);h.stress=Q((h.stress or 0)+fn,0,100)end
local function eU(af,g)local b=aH.addContact(af.name,af.role,af.cid,0);b.trust=Q((b.trust or 14)-g,0,100)end
function O.say(...)return(c.F[5063]or c.cold(5063,function()return bJ,cK,aH,e,cL,cM,cN,bb,cT,br,aN,O,a,m,eB,ce,ar,eU,y,F,cr,am,B end))(...)end
function O.question(af,g)local f,Z=b9(af),{}for J,X in ipairs(aW)do
if not X[3]or b3[X[3]](f)then local cq;for V,q in ipairs(O.seen)do cq=cq or q==100000+J end;if not cq then Z[#Z+1]=J end end
end
if g==nil and#Z==0 then return end
local J=g or Z[m(#Z)]O.seen[#O.seen+1]=100000+J
if#O.seen>60 then table.remove(O.seen,1)end
O.ask=J;O.askText=O.fill(aW[J][1],af)end
O.questions=#aW
function O.answer(...)return(c.F[5064]or c.cold(5064,function()return aW,c,aH,e,N,O,a,Q end))(...)end
local function bA(...)return(c.F[5065]or c.cold(5065,function()return T,e,aN,O,a,y,F end))(...)end
local function eV(...)return(c.F[5066]or c.cold(5066,function()return aH,e,aN,O,a,p,Q,F end))(...)end
local function eP(...)return(c.F[5067]or c.cold(5067,function()return c,e,aN,O,a,F end))(...)end
function O.give(...)return(c.F[5068]or c.cold(5068,function()return c,aH,e,O,a,Q,C,ar,P,F,B end))(...)end
local function aq(...)return(c.F[5069]or c.cold(5069,function()return aW,e,dV,aN,G,eb,O,a,Q,C,eP,ar,bA,eV,y,P end))(...)end
local cR={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function O.request(cs,c5)
local Z=cR[cs.tpl or 0]if not Z or#Z==0 then return c5 end
local d=(#cs.name+(aN.lastReqDay or 0))%(#Z+1)if d==0 then return c5 end
local q=G(Z[d]):gsub('{h}',ce(a.person.name)):gsub('{a}',tostring(cs.amt))return N.say({q,q},{})end
O.pools={HELLO=cI,SAY=bb,BAD=bJ,JOKE=cK,LAUGH=cL,SILENCE=cT,LIFE=cM,ASK=aW,REQ=cR}
local function bF()O.askDay={};O.seen,O.known,O.gift,O.last,O.ask,O.line,O.said,O.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bF,week_end=function()for d,M in pairs(O.gift)do if F()-M>30 then O.gift[d]=nil end end;O.askDay={}end,
extra=function()return{s=O.seen,k=O.known,g=O.gift}end,setExtra=function(f)bF();O.seen,O.known,O.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aq},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,aG,aH,T,N,aa,bc=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local R={w={},sold={},line=nil}
a.Goods=R
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local function cn()return a.year*12+a.current()end
local ak=aa.catalog()local bn=#ak+1
local b7={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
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
}local i,a3={},{}for V,g in ipairs(b7)do
local I=#ak+1
ak[I]={I,g[1][1],g[1][2],g[2],g[3],g[4],g[5],g[6]==1 and 1 or g[6]==5 and 7 or 3,nil,g[11]}g[10].dep,g[10].class,g[10].seen=g[6],g[7],g[8]i[I]=g[10];a3[I]=g[9];aa.SLOT[I]=g[10].on
end
R.G,R.first=i,bn
local dX={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local dL=#b7
b7=nil
local dM={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function R.dep(I)return i[I]and i[I].dep or dX[I]end
local e1=aa.note
function aa.note(I)return a3[I]and G(a3[I])or e1(I)end
local function dj(v,k)if k.made and v.now>0 then for V,X in ipairs(v.items)do for V,x in ipairs(k.made)do if X==x then return true end end end end
end
local function cv(v)local dd=v.cells[1]
for M=1,6 do local S=p.near and p.near(dd,M)or nil;if S and p.W(S)~=nil then return true,p.W(S)==0 end;if S and p.stream and p.stream(dd,S)then return true end end
end
R.wet=cv
function R.stock(u,M,aQ)local v,k=p.Cities()[u],i[M[1]]if not v or v.ghost or a.year<M[7]or(M[10]and a.year>M[10])then return 0 end
if k.here then return u%10==k.here and 4 or 0 end
if dj(v,k)then return 6+u%4 end
if v.class<k.class then return 0 end
local cy=p.Z(v.cells[1])local aO=k.seen-(v.class==1 and 22 or v.class==2 and 6 or 0)if k.south then aO=aO+(cy==3 and 45 or cy==1 and-22 or 0)end
if k.zone and cy~=k.zone then aO=aO-40 end
if k.sea then local K,q=cv(v);aO=aO+(q and 45 or K and 10 or-35)end
if k.warm then local x=aQ%12;aO=aO+((x>=4 and x<=9)and 25 or-35)end
if(am(u*97+M[1]*13,5,100)+am(u*89+M[1]*7,aQ,100))/2>aO then return 0 end
return 1+am(u+M[1],aQ+9,4)+(v.class>=3 and 2 or 0)
end
local de,fB=aa.initTownState,aa.unpackTownState
function R.restock(ae)local aQ=cn()if ae.stock[0]==aQ then return ae end
local c8=de(ae.cid)for V,M in ipairs(ak)do
local I=M[1]if i[I]then ae.stock[I]=R.stock(ae.cid,M,aQ)else ae.stock[I]=y(ae.stock[I]or 0,c8.stock[I]or 0)end
end
ae.cash=y(ae.cash or 0,c8.cash);ae.stock[0]=aQ;ae.dirty=true
return ae
end
function aa.initTownState(u)local ae=de(u);ae.stock[0]=nil;R.restock(ae);ae.dirty=false;return ae end
c.mods.items_housing.initTownState=aa.initTownState
local bE=aa.localPrice
function aa.localPrice(...)return(c.F[5070]or c.cold(5070,function()return i,a,p,dj,y,bE,am,B end))(...)end
function R.payout(v,I)local M,k=ak[I],i[I]local h=aa.localPrice(v,M)
if not k then return y(1,C(h*0.55))end
if k.here then return y(1,C(h*0.8))end
local a7=k.n and R.w[I]and Q(R.w[I]/k.n,0.2,1)or 1
return y(1,C(h*(k.keepPrice and 0.75 or 0.5)*(k.keepPrice and 1 or a7)))end
function aa.sell(...)return(c.F[5071]or c.cold(5071,function()return c,ak,R,aa,e,bc,a,p end))(...)end
local ek=aa.buy
function aa.buy(u,I,be)local e8=not be and aa.canWear(I)local aI,e_=ek(u,I,be)if aI and e8 then aa.tidy();a.err=e(ak[I][2],ak[I][3])..e(false,': bought and put on at once, the bag stays free.')end
local k=i[I]if aI and k and not be and k.n and(aa.bag[I]or 0)==1 then
R.w[I]=k.n
if k.start then N.fx(a.person,k.start,{})end
end
return aI,e_
end
function R.take(I)local g=aa.bag[I]or 0
if g<=0 then return false end
aa.bag[I]=g>1 and g-1 or nil
R.w[I]=g>1 and i[I]and i[I].n or nil
return true
end
function R.use(...)return(c.F[5072]or c.cold(5072,function()return c,ak,aG,i,R,aa,aH,e,N,G,a,p,Q,m,P,B end))(...)end
local function fx(I,bB)if(aa.bag[I]or 0)>0 then return'bag'end
if i[I].home and bB and(bB[I]or 0)>0 then return'home'end
end
local function eT()local b,h=p.S(a.hero),a.person
if not b or h.housing=='none'or h.homeCid~=b then return nil end
local ae=bc.activeTownId==b and bc.activeTownData or bc.swapActiveTown(b)return ae and ae.locker
end
function R.bonus(au)local g=0
for I,X in pairs(aa.bag)do if X>0 and i[I]then g=g+(i[I][au]or 0)end end
return P(g,30)end
function R.has(au)for I,X in pairs(aa.bag)do if X>0 and i[I]and i[I][au]then return true end end return false end
function R.liking(I,dz)local k=i[I]return k.like and k.like:find(tostring(dz),1,true)and 2 or(I+dz)%5==0 and 0 or 1,ak[I][6]
end
function R.gifts()local Z={};for I,X in pairs(aa.bag)do if X>0 and i[I]and i[I].g then Z[#Z+1]=I end end;table.sort(Z,function(t,w)return ak[t][6]==ak[w][6]and t<w or ak[t][6]>ak[w][6]end);return Z end
function R.tip(u)local v=p.Cities()[u]
for V,M in ipairs(ak)do
local k=i[M[1]]if k and k.here==u%10 then return e(false,'"Take our own: '..a.lower(M[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local fz={}function R.week(h,bh)local bB,ai,bw=eT(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local v=p.city(a.hero)local aP,x=a.heat(a.hero),a.current()local S=a.Jobs and a.Jobs.current
for I=bn,#ak do
local k=i[I]
local ax=k.k~='now'and fx(I,bB)if ax then
local e2=not(k.hot and aP<24)and not(k.cold and aP>0)and not(k.hands and not(S and(S.load or 1)>=2))and not(k.water and not(v and cv(v)))and not(k.home and not bB)if e2 then
for d,o in pairs(k.wk or{})do ai[d]=ai[d]+o end
if k.craft and(k.craft[2]<=2 or F()%(k.craft[2]*7)<7)then bw[#bw+1]=k.craft[1]end
if k.bad and m(100)<=k.bad[1]then N.fx(h,k.bad[2],{});a.log(e(false,'Things'),G(k.bad[3]))end
end
if ax=='bag'then
local eM=k.lose and m(100)<=k.lose[1]and not(k.lose.city and(not v or v.class<k.lose.city))and not(a.jailed and a.jailed())
if eM then R.take(I);a.log(e(false,'Things'),G(k.lose[2]));if bh then bh.note=G(k.lose[2])end
else
R.w[I]=(R.w[I]or k.n or 50)-1
if R.w[I]<=0 then
R.take(I)a.log(e(false,'Things'),e(ak[I][2],ak[I][3])..(k.dep==4 and e(false,': read and given to the neighbours.')or I and k.warm and e(false,': withered.')or k.dep==5 and e(false,': used up.')or e(false,': has served its time.')))
end
end
end
end
end
h.mood=Q((h.mood or 60)+Q(ai.mood,-5,7),0,100);h.stress=Q((h.stress or 0)+Q(ai.stress,-7,5),0,100)if ai.health>0 then T.heal(h,P(2,ai.health))end
h.energy=Q(h.energy+Q(ai.energy,-8,8),0,100);h.satiety=Q((h.satiety or 50)+Q(ai.satiety,0,14),0,100)
local b=ai.cash+(R.cents or 0)local dE=b>=0 and C(b)or-C(-b)R.cents=b-dE;h.cash=y(0,h.cash+dE)for d=1,P(2,#bw)do if T.craftLevel(h,bw[d])<45 then T.gainCraft(h,bw[d],1)end end
local aQ=cn()for d in pairs(R.sold)do if tonumber(d:match('^%d+:(%d+)'))~=aQ then R.sold[d]=nil end end
end
local fm,fa=T.stepEnergy,T.illnessRisk
function T.stepEnergy(h,b)local A=fm(h,b);if(aa.bag[bn+10]or 0)>0 then A=math.ceil(A*0.85)end;return A end
function T.illnessRisk(h,au)local z,aV=fa(h,au)local x=a.current()if(x==12 or x<=2)and((aa.bag[bn+11]or 0)>0 or R.has('warmth'))then z=y(1,z-2)end
return z,aV
end
function R.used(...)return(c.F[5073]or c.cold(5073,function()return ak,dL,bn,i,R,a,p,y,cn,am,B end))(...)end
function R.buyUsed(...)return(c.F[5074]or c.cold(5074,function()return c,ak,i,R,T,aa,e,bc,a,C,y end))(...)end
local function fg(...)return(c.F[5075]or c.cold(5075,function()return ak,dM,i,R,T,aa,e,bc,G,a,p,C end))(...)end
local function bF()R.w,R.sold,R.cents,R.d,R.line={},{},0,1,nil end
c.reg('goods',{reset=bF,week_end=R.week,extra=function()local q={};for d in pairs(R.sold)do q[#q+1]=d end;return{w=R.w,s=q,c=B((R.cents or 0)*100)}end,setExtra=function(f)bF();R.w=f.w or{};for V,d in ipairs(f.s or{})do R.sold[d]=1 end;R.cents=(f.c or 0)/100 end,
screens={shop=fg},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,aH,T,N,aB,az,an=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local aX=25
local H
local function aC()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
H=aC()local l={}a.Band=l
function l.get()return H end
local cU={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local cJ={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local aM={{false,'fast'},{false,'slow'},{false,'funny'}}local dW={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local d7={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local d8={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local aY={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}l.HALL=aY
function l.fame()local t,w=0,0
for d,v in ipairs(p.Cities())do if not v.ghost then t=t+(H.pop[d]or 0)*v.class;w=w+100*v.class end end
return w>0 and B(t/w*100)or 0
end
function l.rank(E)E=E or l.fame()return E>=60 and e(false,'a legend')or E>=35 and e(false,'stars')or E>=15 and e(false,'known in the region')or E>=4 and e(false,'local favourites')or e(false,'nobody knows you yet')
end
local function bv(h,g)return Q(B(h),0,g or 100)end
local function bt(u,g)if not u or not p.Cities()[u]then return end
H.pop[u]=bv((H.pop[u]or 0)+g)if H.pop[u]==0 then H.pop[u]=nil end
end
l.addPop=bt
local function fj(u,g)local f,D=p.xy(p.cityHex(u))
for d,v in ipairs(p.Cities())do if d~=u and not v.ghost then
local t,w=p.xy(p.cityHex(d))local bx=(t-f)^2+(w-D)^2>(a.year>=1925 and 144 or 64)if not bx or a.Great and a.Great.mast()then bt(d,g*(bx and 0.15 or 0.3))end
end end
end
local function bC(g)for V,x in ipairs(H.m)do x.h=bv(x.h+g)end end
local function aL()return T.craftLevel(a.person,aX)end
local function a_()local q=aL()*0.5;local g=0
for V,x in ipairs(H.m)do g=g+x.s end
if#H.m>0 then q=q+g/#H.m*0.3+H.tie*0.2 else q=q+aL()*0.15 end
if a.Goods and a.Goods.has('music')then q=q+4 end
return Q(q/10,0,10)end
l.level=a_
local function ch()local w;for V,q in ipairs(H.songs)do if not w or q.q*10+q.h>w.q*10+w.h then w=q end end;return w end
l.hit=ch
local function aS(g)local h=a.person;if h.energy<g+5 then a.err=e(false,'No strength left. Rest first.');return true end end
function l.start(aA,ae)return c.tx(function()H.on=true;H.name=aA;H.st=ae;H.day=F()if aL()<8 then T.gainCraft(a.person,aX,8)end
a.log(e(false,'Music'),e(false,'You go on stage as '..aA..'.'))
if a.Past then a.Past.add(e(false,'On stage for the first time: '..aA..'.'))end
return true
end)end
function l.rehearse(...)return(c.F[5076]or c.cold(5076,function()return c,H,aX,T,e,a,aB,bv,m,bC,F,aL,aS end))(...)end
function l.compose(...)return(c.F[5077]or c.cold(5077,function()return c,H,aX,T,e,G,d7,d8,a,aB,Q,m,F,B,aL,aS end))(...)end
function l.people(...)return(c.F[5078]or c.cold(5078,function()return H,cJ,G,a,am end))(...)end
function l.hire(x)if#H.m>=4 then a.err=e(false,'There are five of you. A sixth will not fit on the poster.');return false end
if x.s>35+l.fame()and x.s>aL()+25 then a.err=e(false,'"With you? Some day. When people have heard of you."');return false end
return c.tx(function()H.m[#H.m+1]=x;H.tie=y(5,H.tie-12);a.err=x.n..e(false,' is with you now.');a.log(e(false,'Music'),a.err);return true end)
end
local function cm(d,aV)local x=table.remove(H.m,d);H.tie=y(5,H.tie-10);a.log(e(false,'Music'),x.n..': '..aV);return x end
function l.fire(d)return c.tx(function()cm(d,e(false,'you parted.'));bC(-6);return true end)end
local bj={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local dN={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local dO={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local bJ={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function l.halls(u)local v=p.Cities()[u];local ag={}for d,s in ipairs(aY)do if v.class>=s[5]then ag[#ag+1]=d end end
return ag
end
function l.crowd(u,d)local s,h=aY[d],H.pop[u]or 0
local ct=d==1 and 0.5 or Q(0.3+h/100*0.8-(d-2)*0.07,0.06,1)if H.last[u]and F()-H.last[u]<28 then ct=ct*0.45 end
local v=p.Cities()[u]return y(3,P(s[2],B(s[2]*ct),B((v.live or v.pop)*0.25)))end
function l.play(...)return(c.F[5079]or c.cold(5079,function()return c,H,bj,aY,e,l,a,p,m,C,a_,F,B,aS end))(...)end
function l.effect(t)local k,h=H.gig,a.person
if not k.hall then k.hall,k.air=Q(20+k.p*5,5,70),60 end
local dD=bj[k.q[k.i]][2]==t
local s=({22,14,10+B(a_()),9+B(h.stats[5]*0.7),k.hall>=60 and 34 or 20})[t]local cZ=({-28,16,-14,8,-26})[t]if not dD then s=B(s/3)-2 end
if t==1 and k.prev==2 then s=s+9 end
if t==k.prev then s=B(s/2)-2 end
if k.air+cZ<0 then s=-8 end
return s,cZ,dD
end
function l.number(...)return(c.F[5080]or c.cold(5080,function()return c,H,bJ,aX,dO,aY,T,e,l,G,a,p,aB,bt,bv,Q,m,C,y,bC,F,B,fj end))(...)end
function l.record(...)return(c.F[5081]or c.cold(5081,function()return c,H,e,a,p,ch,a_,F,B end))(...)end
local function a1()return H.m[1]and H.m[m(#H.m)]end
N.ext.pop=function(V,o)local b=p.S(a.hero);for d in pairs(H.pop)do bt(d,o)end;if b then bt(b,o)end;return e(false,'The group\'s fame ')..(o>0 and'+'or'')..o..'.'end
N.ext.band=function(V,o)bC(o);H.tie=bv(H.tie+C(o/2));return e(false,'The group\'s spirits ')..(o>0 and'+'or'')..o..'.'end
N.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return H,e,N,m,cm,a_ end)N.ext.muz=function(h,o)T.gainCraft(h,aX,o);return T.craftName(aX)..' +'..o..'.'end
local function aU(h)if not H.on or not h.alive then return end
for b,o in pairs(H.pop)do local g=o>5 and o*0.985 or o-0.2;H.pop[b]=g>0.5 and g or nil end
local E,ai=l.fame(),0
for d=#H.recs,1,-1 do local z=H.recs[d];ai=ai+z.q/100*(2+E*0.9)*z.w/40;z.w=z.w-1;if z.w<=0 then table.remove(H.recs,d)end end
ai=B(ai);H.roy=ai;if ai>0 then h.cash=h.cash+ai end
for V,q in ipairs(H.songs)do q.h=y(0,q.h-1)end
if#H.m>0 and F()-(H.gigDay or 0)>0 then
local ci=999;for V,M in pairs(H.last)do ci=P(ci,F()-M)end
if ci>35 then bC(-4)end
for d=#H.m,1,-1 do if H.m[d].h<=10 then local x=cm(d,e(false,'bored without concerts, left the group.'));a.err=x.n..e(false,' is no longer with you: no concerts for too long.')end end
end
if H.n>0 and F()>=H.next and not a.noEvents and not N.q[1]and not(a.jailed and a.jailed())and p.S(a.hero)then
local Z={}for V,d in ipairs(N.names())do local M=d:sub(1,3)=='bd_'and N.mark(d);if M and(not M.group or#H.m>0)and(not M.big or E>=8)and(not M.year or a.year>=M.year)and d~=H.sc then Z[#Z+1]=d end end
table.sort(Z)local d=Z[m(#Z)];local x=a1()if d and N.push(d,N.mark(d).group and{n=x.n,f=x.f,c=x.c}or{})then H.sc=d end
H.next=F()+21+m(21)end
end
a.Rules.add('gig',{false,'A concert'},{false,'Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
{false,'The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
{false,'The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})local function eQ(...)return(c.F[5082]or c.cold(5082,function()return a end))(...)end
local function dw(...)return(c.F[5083]or c.cold(5083,function()return H,a,Q,C,eQ,P,B end))(...)end
local function ev(...)return(c.F[5084]or c.cold(5084,function()return c,H,bj,dN,aY,e,l,G,a,p,ch,B,dw end))(...)end
local function fl(...)return(c.F[5085]or c.cold(5085,function()return H,e,l,dW,cU,G,a,dw end))(...)end
local function ds(...)return(c.F[5086]or c.cold(5086,function()return H,aY,l,an,p,F,B end))(...)end
l.routes=ds
function l.go(z)local h=a.person
if h.cash<z.cost then a.err=e(false,'The tickets cost ')..a.dollars(z.cost)..'.';return false end
az.guardLeaveTown(p.cityHex(z.c),function()local aI,x=c.tx(function()h.cash=h.cash-(z.cost-z.tk.fare);return true end)aI,x=an.buyTicket(z.tk)if aI then if a.person.alive and p.S(a.hero)==z.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=x or a.err end
end)end
local function aq(...)return(c.F[5087]or c.cold(5087,function()return H,aX,aY,cJ,aM,e,l,cU,G,a,p,y,F,B,ds,aL,fl end))(...)end
c.reg('band',{reset=function()H=aC()end,week_end=aU,extra=function()return H end,setExtra=function(f)H=aC();for d,o in pairs(f)do H[d]=o end end,
deal_cards=function(ap)ap[#ap+1]={H.on and'«'..H.name..'»: '..l.rank()or e(false,'Music: form a group and tour'),function()a.open('band',1)end}end,screens={band=aq,gig=ev},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,aH,T,N,aB,a2,aG=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local n
local function aC()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
n=aC()local l={}a.Street=l
function l.get()return n end
local function cl(u)local v=p.Cities()[u or 0];return v and v.country or p.C(a.hero)end
local function aP(u)return n.heat[cl(u)]or 0 end
l.heat=aP
local function a9(u,g)local b=cl(u);n.heat[b]=Q(aP(u)+(n.cop[u]and g>0 and B(g/2)or g),0,100)end
local function aA(g)n.rep=Q(n.rep+g,0,100);if g>0 then a.Odds.xp(P(12,g*2))end end
l.name=aA
local function a8(h)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(h.inj and-12 or 0)+C(T.craftLevel(h,24)/4)+C(n.rep/8)end
local function bd()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function bQ()local g=0;for V,x in ipairs(n.gang)do g=g+x.s end;return g end
local function eR()local g=0;for V,o in pairs(n.turf)do if o>=100 then g=g+1 end end;return g end
function l.title()local d=eR()return d>=3 and e(false,'king of the streets')or d>0 and e(false,'boss of a town')or n.rep>=50 and e(false,'people step aside')or n.rep>=20 and e(false,'a known name')or n.rep>0 and e(false,'small fry')or e(false,'clean hands')
end
function l.boss(...)return(c.F[5088]or c.cold(5088,function()return n,G,p,am end))(...)end
local function aZ(u,el,eF,eq,ee)local b=a.Odds.caught(u,14+(ee or 0))if m(100)>b then return false end
a2.openCase(u,el,eF,eq,3);a.Politics.addFame(u,-5);return true
end
local function bg(A,eW)local h=a.person
if a.jailed and a.jailed()then return false end
if h.energy<A+8 then a.err=e(false,'No strength for such a job.');return false end
if n.last==F()then a.err=e(false,'Enough for today. The greedy are caught first.');return false end
return aB.spend(eW)end
local function bG(h,g)h.cash=h.cash+g;n.got=(n.got or 0)+g end
local function di(_,g)return y(1,B(g*({0,0.7,1,1.5})[_+1]))end
function l.pocket()local u,h=p.S(a.hero),a.person
if not bg(8,60)then return false end
return c.tx(function()
n.last=F();n.jobs=n.jobs+1;h.energy=h.energy-8;a9(u,3)return a.Hands.gig('purse',{id='purse',c=u,lv=P(3,p.Cities()[u].class),dark=1,back='street'})end)end
function l.shoplift()local u,h=p.S(a.hero),a.person
if not bg(10,60)then return false end
return c.tx(function()n.last=F();n.jobs=n.jobs+1;h.energy=h.energy-10;a9(u,4)return a.Hands.gig('shelf',{id='shelf',c=u,lv=1,dark=1,back='street'})end)end
local function ez()local al,aw=a.Gigs.ENDS,a.Gigs.NAMES
aw.purse,aw.shelf,aw.burgle,aw.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom'}
al.purse=function(b,_,k)if _>0 then local g=di(_,3+m(5)+p.Cities()[k.c].class*4);bG(a.person,g);aA(1);return e(false,'The purse held ')..a.dollars(g)..e(false,' and a stranger\'s comb.')end
if b.quit then return e(false,'At least your conscience will sleep.')end
return aZ(k.c,e(false,'Pickpocketing'),12,7,22)and e(false,'You were taken to the station, there will be a trial.')or e(false,'You broke free and did not look back for two blocks.')
end
al.shelf=function(b,_,k)if _>0 then
local g=di(_,5+m(5)+p.Cities()[k.c].class*5);bG(a.person,g);aA(1);a.person.rations=(a.person.rations or 0)+1
return e(false,'The things went for ')..a.dollars(g)..e(false,', and the sausage stayed with you.')..(_==1 and aZ(k.c,e(false,'Shoplifting'),16,8,-6)and e(false,' The owner remembered your face. There will be a trial.')or'')
end
if b.quit then return e(false,'The change was right.')end
return aZ(k.c,e(false,'Shoplifting'),16,8,24)and e(false,'The station is across the road. There will be a trial.')or e(false,'You were chased out with a broom. A new one, from the same shop.')
end
al.burgle=function(b,_,k)if _>0 then l.enter(k.k,k.c,_,k.n);k.back='burgle';return e(false,'The door opened. The house sleeps.')end
if b.quit then return''end
return aZ(k.c,e(false,'Attempted burglary'),25,9,4)and e(false,'A neighbour with a lantern heard the creak. There will be a trial.')or e(false,'The dog behind the fence kept a tactful silence.')
end
al.big=function(b,_,k)return l.raid(k.k,k.p,_,b)end
end
function l.mug()local u,h=p.S(a.hero),a.person
if not bg(16,90)then return false end
n.last=F();n.jobs=n.jobs+1;h.energy=h.energy-16
local q=m(5)n.mark={k=q,n=6+m(8)+p.Cities()[u].class*5+(q==2 and 14 or 0)}
N.push('st_mug'..q,{m=n.mark.n});a.screen='scene'return true
end
local bM={{{false,'A clerk with a case. He holds it like a child.'},20,'bowler'},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'},10,'top'},
{{false,'A docker after his shift. His shoulders do not fit the lane.'},45,'cap'},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'},15,'scarf'},
{{false,'A retired soldier, marching in step with himself.'},60,'helm'},}for d,x in ipairs(bM)do
N.add({['st_mug'..d]={must=true,t={false,'The lane'},x=x[1],o={{{false,'Block the way'},function()l.meet(d);return e(false,'You stepped out of the shadow.')end,{'',''}},
d==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
a.Rules.add('mug',{false,'A robbery'},{false,'Fill the stranger\'s fear before his anger.'},{false,'Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
{false,'Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})local bj={{{false,'His hands are shaking.'},{false,'He swallowed and stepped back.'}},
{{false,'He looks around for somebody to call.'},{false,'He glances at the lit street.'}},{{false,'He clenched his fists.'},{false,'He took a step towards you.'}},
{{false,'He slowly reaches into his coat.'},{false,'His hand disappeared in a pocket.'}},}local dI={{false,'Demand the purse'},{false,'Block the way'},{false,'Lower your tone'},{false,'Hold his arm'}}
function l.meet(d)n.mark=n.mark or{k=d,n=15};n.mark.k=d
n.m={k=d,n=n.mark.n,fear=0,rage=bM[d][2]//4,left=7,cue=m(4),v=m(2)}a.screen='mug'end
local a4={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for K in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do a4[#a4+1]={K..'([ %.])',(K=='нашёл'and'нашла'or K..'а')..'%1'}end
a4[#a4+1]={'Он ','Она '};a4[#a4+1]={' он ',' она '}local function dc(q)if a.ru and n.m and n.m.k==4 then for V,h in ipairs(a4)do q=q:gsub(h[1],h[2])end elseif n.m and n.m.k==4 then q=q:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return q end
function l.mugOdds()local x=n.m;return Q(62+B(a8(a.person)/2)+bd()-bM[x.k][2],15,92)end
local function e0(x,fv,bU)bU=dc(bU);x.over,x.win,x.say=true,fv,bU;a.log(e(false,'Night'),bU);return true end
function l.answer(...)return(c.F[6001]or c.cold(6001,function()return c,e,l,bM,n,a,p,bd,aZ,Q,m,C,y,P,e0,aA,a8,F,B,bG,a9 end))(...)end
local function e3(r,f,D,A)r.lines(f-15,D+34,30,22,3);r.box(f-15,D+34,30,22)r.path({f-A*9,D+4,f-A*2,D+14,f-A*3,D+26});r.path({f+A*12,D+6,f+A*2,D+10})r.limb(f+A*12,D+16,6,f+A*26,D-6,5,2)
r.shape(r.soft({f-18,D-4,f+18,D-4,f+15,D+36,f-15,D+36},2),2)for d=0,3 do local t=f-13+d*9;r.limb(t,D+2,4.6,t+(d-1.5)*2.4,D-28-({2,7,8,1})[A>0 and d+1 or 4-d],4,2)end
end
local function eG(...)return(c.F[6002]or c.cold(6002,function()return  end))(...)end
function l.hands(...)return(c.F[6003]or c.cold(6003,function()return eG,e3 end))(...)end
local function ex(...)return(c.F[6004]or c.cold(6004,function()return dI,c,bj,e,l,n,G,a,C,dc end))(...)end
l.kit={can=bg,take=bG,warm=a9,caught=aZ,name=aA,nerve=a8,armed=bd}local cH={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}
function l.recruits(u)local ag,dk={},a.year*12+a.current()for d=1,3 do local J=am(u*19+d,dk,#cH);local g=G(cH[J]);local cg
for V,x in ipairs(n.gang)do if x.n==g then cg=true end end;for V,x in ipairs(ag)do if x.n==g then cg=true end end
if not cg then ag[#ag+1]={n=g,f=J==4 or J==6 or J==9,s=8+am(u+d*5,dk+1,22),l=60,c=u}end end
return ag
end
function l.hire(x)local h=a.person;local cc=x.s*2
if#n.gang>=5 then a.err=e(false,'Five is plenty: the table is full.');return false end
if n.rep<5 then a.err=e(false,'"And who are you?" First make a name by deeds.');return false end
if h.cash<cc then a.err=e(false,'An advance: ')..a.dollars(cc)..'.';return false end
return c.tx(function()h.cash=h.cash-cc;n.gang[#n.gang+1]=x;a.err=x.n..e(false,' is with you now.');return true end)end
local bY={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local b8={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function l.big(...)return(c.F[6005]or c.cold(6005,function()return c,bY,e,b8,n,a,p,bg,F end))(...)end
function l.raid(...)return(c.F[6006]or c.cold(6006,function()return c,bY,e,b8,n,G,a,p,aZ,Q,bQ,m,C,aP,y,P,aA,a8,B,bG,a9 end))(...)end
function l.fight(...)return(c.F[6007]or c.cold(6007,function()return c,a2,e,l,n,a,p,bd,bg,aZ,Q,bQ,m,C,y,P,aA,a8,F,a9 end))(...)end
function l.bribe()a.Power.go({k='chief',back='street'})end
function l.income(u)local v=p.Cities()[u];local o=n.turf[u]or 0;return B(o/100*(6+v.class*11)*(o>=100 and 1.4 or 1))end
local function eI(h,t)if a.Odds.hit((a.Odds.run(62)))then return e(false,'You ran until the town ended. Then you came back.')end;h.cash=y(0,h.cash-t.m);h.health=y(6,h.health-12);return e(false,'They caught you at the second corner. You lost ')..a.dollars(t.m)..'.'end
local function ej(...)return(c.F[6008]or c.cold(6008,function()return e,a,bd,m,y,aA,a8 end))(...)end
N.later('st_hit st_home st_ghost st_vend st_kid',115,function()return a2,e,n,N,a,p,ej,Q,bQ,m,eI,y,P,aA,F end)local function cd(h)if not h.alive or a.noEvents or N.q[1]or a.jailed and a.jailed()then return end
local u,v=p.S(a.hero),p.city(a.hero)if n.ghost and F()>=n.ghost then n.ghost=nil;N.push('st_ghost',{});return end
if n.vend and F()>=n.vend then n.vend=nil;if u then N.push('st_vend',{})end;return end
if not u or v.ghost or not v.d or F()<(n.hit or 12)then return end
local bf=7-v.d.safe
if bf<=0 then return end
if h.cash>=4 and m(1000)<=B(bf*1.5*((n.turf[u]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
n.hit=F()+25;N.push('st_hit',{m=P(120,y(3,B(h.cash*(15+m(20))/100)))})
elseif(h.housing=='own'or h.housing=='rent')and h.cash>=10 and F()>(n.lock or 0)and m(1000)<=bf then
n.hit=F()+25;N.push('st_home',{m=P(90,y(3,B(h.cash*0.2)))})end
end
local function aU(h,bh)for b,o in pairs(n.heat)do local g=o-(cl(p.S(a.hero))==b and 3 or 8);n.heat[b]=g>0 and g or nil end
if not h.alive then return end
local ai=0
local cj=a.jailed and a.jailed()for u,o in pairs(n.turf)do
ai=ai+l.income(u)if cj or#n.gang==0 or p.S(a.hero)~=u then o=o-(#n.gang>0 and F()%14<7 and 0 or 1)elseif o>=100 then o=101 end
n.turf[u]=o>0 and P(100,o)or nil
end
for u in pairs(n.cop)do local b=a.Power.chiefFee(u);if h.cash>=b then h.cash=h.cash-b else n.cop[u]=nil end end
local bi=0;for V,x in ipairs(n.gang)do bi=bi+3+C(x.s/8)end
if cj then bi=0;for V,x in ipairs(n.gang)do x.l=x.l-1 end end
n.inc=ai-bi
if h.cash+ai>=bi then h.cash=h.cash+ai-bi else h.cash=0;for V,x in ipairs(n.gang)do x.l=x.l-20 end end
for d=#n.gang,1,-1 do local x=n.gang[d];x.l=P(100,x.l+(n.inc>0 and 1 or-2))if x.l<=15 then table.remove(n.gang,d);local dq=m(3)==1;if dq then a2.openCase(p.S(a.hero)or x.c,e(false,'A tip from a former partner'),60,30,5)end
a.log(e(false,'Gang'),x.n..(dq and e(false,' went to the detective and told everything.')or e(false,' left without a word.')))end end
local u=p.S(a.hero)if u and not cj and not a.noEvents and aP(u)>=55 and m(100)<=aP(u)-45 then
a2.openCase(u,e(false,'Robbery and extortion'),80,25,3);a9(u,-30)local q=e(false,'A raid. You were dragged out of bed and given three days until the trial.');a.log(e(false,'Police'),q);if bh then bh.stopReason=q end
elseif n.rep>=10 and u and m(18)==1 and not N.q[1]then N.push('st_kid',{})end
end
local function aq(...)return(c.F[6009]or c.cold(6009,function()return c,bY,e,l,b8,n,G,a,p,bd,bQ,C,aP,a8,B end))(...)end
c.reg('street',{wire=ez,reset=function()n=aC()end,day_step=cd,week_end=aU,
extra=function()return n end,setExtra=function(f)n=aC();for d,o in pairs(f)do n[d]=o end end,deal_cards=function(ap)ap[#ap+1]={e(false,'The street: ')..l.title(),function()if n.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aq,mug=ex},
})
end
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,am=a.L,a.roll
local p,aG,T,N,aB,Y,j=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local i,ac,U,m=j.G,j.act,j.finish,N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local l={}a.Gigs=l
local n={day=-1,n=0}function l.get()return n end
local function eA(g)return Y.has('eye')or Y.s(6)>=g end
local dS={{false,'reads the paper'},{false,'looks at the tram'},{false,'adjusts the hat'},{false,'looks at you'}}
i.purse={name={false,'Someone else\'s pocket'}}function i.purse.new(b,W)local g=3+(W>=2 and 1 or 0)+(W>=3 and m(2)-1 or 0)b.p={};for d=1,g do b.p[d]=m(3)end;b.p[m(g)]=4;if g>=5 then local d=m(g);b.p[d]=4 end
b.need,b.got,b.al,b.i,b.left,b.h,b.who=3+(W>=2 and 1 or 0),0,0,m(g),12+(Y.has('pick')and 2 or 0),{},m(9999)
b.h[1]=b.p[b.i]end
local function eL(b)b.i=b.i%#b.p+1;b.left=b.left-1;b.h[#b.h+1]=b.p[b.i];if#b.h>8 then table.remove(b.h,1)end
if b.left<=0 and b.got<b.need then b.quit=1;U(0,e(false,'The tram came and took the purse away together with its owner.'))end end
function i.purse.draw(...)return(c.F[6010]or c.cold(6010,function()return e,dS,Y,G,a,ac,eA,U,eL,y,B end))(...)end
i.load={name={false,'Loading'}}local b4={
{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},
{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},{'cart',{false,'Load a trailer'},{false,'The owner is in a hurry, the driver is at lunch.'},'load',150,22,0.9,21},
{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},
{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},
{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},
{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the trailer is narrow.'},'load',180,22,1,10,{11,3}},
{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}l.JOB=b4
local function ca(I)for V,S in ipairs(b4)do if S[1]==I then return S end end end
function l.pay(u,S)return y(2,B((aG.meanWeeklyWage(p.Cities()[u])or 20)/5*S[7]))end
function l.offers(...)return(c.F[6011]or c.cold(6011,function()return b4,a,F,am end))(...)end
function l.take(...)return(c.F[6012]or c.cold(6012,function()return c,j,T,e,n,a,p,aB,ca,y,F end))(...)end
l.ENDS,l.NAMES={},{}c.mods.street.wire()function l.title(b)local S=ca(b.gig.id);return S and G(S[2])or l.NAMES[b.gig.id]and G(l.NAMES[b.gig.id])or nil end
function l.done(...)return(c.F[6013]or c.cold(6013,function()return T,e,l,Y,n,G,a,ca,P,B end))(...)end
function l.leave(k)if j.kept then j.cur=j.kept;j.kept=nil end;a.screen=k.back or(p.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cG={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in papers'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
l.GAME=cG
local function aq(...)return(c.F[6014]or c.cold(6014,function()return cG,e,l,Y,n,G,a,p,C,F,B end))(...)end
local function cd()local b=j.cur;if b and b.gig and not b.stars and F()>=(b.day or 0)+1 then b.quit=1;j.finish(0,e(false,'Time ran out and the job fell apart by itself.'));j.cur=nil end end
local function aU(h,bh)local u=p.S(a.hero);local v=u and p.Cities()[u]if not h.alive or not v or v.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and h.cash<6 and h.health>15 then
local g=y(5,B((aG.meanWeeklyWage(v)or 20)*(0.3+Y.s(1)*0.02)))
h.cash=h.cash+g;h.energy=y(10,h.energy-12)if F()>=(n.poor or 0)then n.poor=F()+28;a.log(e(false,'Day labour'),e(false,'No money left. You unloaded wagons for ')..a.dollars(g)..e(false,' a week. Enough for bread, not for dreams.'))end
end
if h.cash<12 and h.health<45 and F()>=(n.bed or 0)then
n.bed=F()+35;h.illness=y(0,(h.illness or 0)-2);T.heal(h,22)a.log(e(false,'The charity ward'),e(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
c.reg('gigs',{week_end=aU,reset=function()n={day=-1,n=0}end,day_step=cd,extra=function()return n end,setExtra=function(f)n={day=-1,n=0};for d,o in pairs(f or{})do n[d]=o end end,deal_cards=function(ap)local u=p.S(a.hero);if u and not p.Cities()[u].ghost then ap[#ap+1]={e(false,'Odd jobs: today\'s board'),a.go('gigs')}end end,
screens={gigs=aq},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,T,N,aB,Y=a.World,a.Hero,a.Scene,a.Week,a.Odds
local m=N.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local l={}a.Ring=l
local n
local function aC()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
n=aC()function l.get()return n end
local aM={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}l.KIND=aM
local b0={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local cO={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local d9={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function dl(E)return E.k==2 and cO[2]or cO[1]end
function l.foe(au)local g=P(9,n.r[au]+1);return g,b0[g],2+g*1.05+(au==3 and 0.5 or 0)end
function l.prize(u,au)local g=l.foe(au);local fs=a.Civic.meanWeeklyWage(p.Cities()[u])or 20;return y(3,B(fs/5*(0.8+g*0.45)*aM[au][6]*(0.8+Y.s(5)*0.04)))end
function l.can(...)return(c.F[6015]or c.cold(6015,function()return aM,e,n,a,p,F end))(...)end
function l.start(...)return(c.F[6016]or c.cold(6016,function()return c,T,e,l,Y,n,G,a,p,aB,F,B end))(...)end
function l.think()local E=n.f
local aS=E.ebr<25
E.m=aS and({3,3,1,4})[m(4)]or({1,1,2,2,2,3,4,E.ehp<E.meh*0.4 and 3 or 1})[m(8)]
E.tl=m(100)<=Q(44+Y.s(6)*5+(Y.has('eye')and 12 or 0)-E.n*2,40,96)and E.m or m(4)end
local dT={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local dK={7,13,-9,5}function l.act(...)return(c.F[6017]or c.cold(6017,function()return c,dK,aM,e,l,dT,Y,n,G,a,Q,m,y,P,dl,B end))(...)end
function l.yield()if not n.f or n.f.over then return false end;return c.tx(function()return l.over(false,false)end)end
function l.over(...)return(c.F[6018]or c.cold(6018,function()return b0,T,aM,e,Y,n,G,a,m,C,y,P,B end))(...)end
N.later('ring_fix',116,function()return e,Y,n,N,a,p,m,y,F end)
local function aU(h)if not h.alive or a.noEvents or N.q[1]or n.w<3 or F()-n.last>40 or not p.S(a.hero)then return end
if m(9)==1 then local g=15+n.w*4;N.push('ring_fix',{n=a.dollars(g),m=g})end
end
local dJ={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bR={}local function eE(...)return(c.F[6019]or c.cold(6019,function()return dJ,c,a,C,y,P,B end))(...)end
local function eg(f,D,M,dn,c1)
local ar=dn+(c1 and 10 or 0)+(M>0 and 100 or 0)local h=bR[ar]if not h then
h={};local g=0
eE(f,D,M,dn,c1,function(t,w,K,s,b)h[g+1],h[g+2],h[g+3],h[g+4],h[g+5]=t,w,K,s,b;g=g+5 end)bR[ar]=h
end
if a.dry then return end
for d=1,#h,5 do if h[d+4]==1 then a.ink(h[d],h[d+1],h[d+2],h[d+3])else a.cut(h[d],h[d+1],h[d+2],h[d+3])end end
end
local function eD(...)return(c.F[6020]or c.cold(6020,function()return c,b0,aM,e,l,n,G,d9,a,eg,C,y,dl,B end))(...)end
local function aq()if n.f then a.screen='fight';return end
if next(bR)then bR={}end
local u=p.S(a.hero);local v=u and p.Cities()[u]if not v or v.ghost then a.screen='map';return end
a.header(e(false,'Fights'),e(false,'wins ')..n.w..e(false,' · losses ')..n.l..(n.won>0 and e(false,' · earned ')..a.dollars(n.won)or''))a.text(16,68,e(false,'Strength ')..Y.s(1)..e(false,' · endurance ')..Y.s(2)..e(false,' · dexterity ')..Y.s(3)..e(false,' · drill ')..T.craftLevel(a.person,24),448,17)
local D=94
for d,X in ipairs(aM)do
local g,a1,W=l.foe(d);local aI,x=l.can(d)a.card(8,D,464,172);a.Face.who(14,D+8,0.72,{name='foe'..g..d,cid=1,fem=false,age=22+g*2,craftId=3})a.bold(104,D+8,G(X[1])..(n.ch[d]and e(false,' · champion')or e(false,' · rung ')..g..e(false,' of 9')),360,19)
a.wrapAt(G(X[2]),104,D+34,356,19,2)a.text(104,D+76,G(a1[1])..e(false,', power ')..B(W)..e(false,' · prize ')..a.dollars(l.prize(u,d)),360,16)if aI then
a.btn(14,D+106,222,58,e(false,'Step in'),function()l.start(d,0)end)local ae=y(2,C(P(a.person.cash,l.prize(u,d)*2)))
if a.person.cash>=2 then a.btn(244,D+106,222,58,e(false,'With a stake ')..a.dollars(ae),function()l.start(d,ae)end)end
else a.wrapAt(x,20,D+112,436,22,2)end
D=D+180
end
a.text(16,D+4,e(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
a.bottom(a.back)end
c.reg('ring',{reset=function()n=aC()end,week_end=aU,extra=function()return n end,setExtra=function(f)n=aC();for d,o in pairs(f or{})do n[d]=o end;for d=1,3 do n.r[d]=n.r[d]or 0 end end,deal_cards=function(ap)local u=p.S(a.hero);if u and not p.Cities()[u].ghost then ap[#ap+1]={e(false,'Boxing, wrestling, cellar fights'),a.go('ring')}end end,
screens={ring=aq,fight=eD},})
end
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local p,N,az,Y,j,r,at,ab=a.World,a.Scene,a.Jobs,a.Odds,a.Hands,a.Pen,a.Iso,a.Rules
local i,ac,U,m=j.G,j.act,j.finish,N.dice
local function G(o)return e(o[1],o[2])end
local aF,aD,aJ=math.sin,math.cos,math.pi
i.cut={name={false,'An operation'},at={438,412}}ab.add('cut',i.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'The big button does the next step. After a step vessels open: the more drops beside one, the more blood is lost each move. Tap a vessel to put a clamp on. Tap again to tie it, and the clamp is free. There are only two clamps.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and weaken twice as fast. The more strength is left, the better.'})
local cD={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local br={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local bq={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function i.cut.new(b,W)b.lv,b.case,b.blood,b.st,b.v,b.drip,b.ether,b.sleep,b.lost=W,m(#cD),100,0,{},2,2,17+W,0
for d=1,#bq do b.v[d]=0 end
b.s={}end
local function cb(b)local g=2;for d=1,#bq do if b.v[d]==2 then g=g-1 end end;return g end
i.cut.clamps=cb
local function dg(b)local g=0;for d=1,#bq do if b.v[d]==1 then g=g+b.s[d]*2 end end;return g+(b.sleep<=0 and 8 or 0)end
local function co(...)return(c.F[6021]or c.cold(6021,function()return e,a,p,m,U,dg end))(...)end
function i.cut.step(...)return(c.F[6022]or c.cold(6022,function()return e,bq,a,m,U,co end))(...)end
function i.cut.tap(b,d)if b.v[d]==1 then
if cb(b)==0 then a.err=e(false,'Both clamps are in use. Tie a vessel and one is free.');return end
b.v[d]=2;b.msg=e(false,'The clamp holds.')else b.v[d]=3;b.msg=e(false,'Tied.')end
co(b)end
local function e5(...)return(c.F[6023]or c.cold(6023,function()return at,r,ad,aD,aJ,aF end))(...)end
function i.cut.draw(...)return(c.F[6024]or c.cold(6024,function()return cD,i,e,r,bq,br,G,a,ac,cb,aD,C,dg,P,co,e5,aJ,B,aF end))(...)end
i.tune={name={false,'A melody'},at={440,67}}ab.add('tune',i.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local a3={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function i.tune.new(b,W)b.q,b.n,b.last,b.bad,b.peek,b.put,b.look={},3,({5,6,7})[W],0,0,{},1
local d=m(5);for J=1,b.last do b.q[J]=d;local q=m(4)==1 and 2 or 1;d=d+(m(2)==1 and q or-q);if d<1 then d=1+q elseif d>5 then d=5-q end end
end
local function e6()
for A=-1,1,2 do local f=240+A*222
r.shape({f-3,128,f,118,f+3,128,f,133},1,1);r.solid(f-3,135,6,20);r.shape({f-9,151,f+9,151,f+5,158,f-5,158},3);r.path({f,158,f,168,f-A*6,172})end
for d=0,4 do local f=54+d*93;r.path({f,136,f,356})end
r.box(22,130,436,228);r.box(17,126,446,237)
r.lines(8,120,464,6,2);r.box(8,116,464,11)r.lines(8,364,464,12,2);r.box(8,363,464,14)end
function i.tune.draw(...)return(c.F[6025]or c.cold(6025,function()return e,a3,r,G,a,ac,U,C,y,e6,B end))(...)end
i.quiz={name={false,'The seating'},at={440,67}}
ab.add('quiz',i.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the fourteenth patience runs out.'})local dQ={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function c_(t,w)local f,D,av,o=(t-1)%3,C((t-1)/3),(w-1)%3,C((w-1)/3);return ad(f-av)+ad(D-o)==1 end
local function aE(ax,h)for d=1,6 do if ax[d]==h then return d end end end
local function cf(ax,K)local q=aE(ax,K[1])if K[2]==1 then return c_(q,aE(ax,K[3]))elseif K[2]==2 then return not c_(q,aE(ax,K[3]))elseif K[2]==3 then return q<=3 elseif K[2]==4 then return q>3 elseif K[2]==5 then return q%3==1 else return q%3==0 end
end
local function bP(ax,Z)local g=0;for V,K in ipairs(Z)do if cf(ax,K)then g=g+1 end end;return g end
i.quiz.content=bP
local function er()local Z,ay={1,2,3,4,5,6},{};for d=1,6 do ay[d]=table.remove(Z,m(#Z))end;return ay end
function i.quiz.new(...)return(c.F[6026]or c.cold(6026,function()return bP,er,m,cf end))(...)end
function i.quiz.swap(...)return(c.F[6027]or c.cold(6027,function()return e,bP,U end))(...)end
function i.quiz.draw(...)return(c.F[6028]or c.cold(6028,function()return i,dQ,e,G,a,ac,bP,U,C,cf,y end))(...)end
i.lock={name={false,'A lock'},at={440,67}}ab.add('lock',i.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function i.lock.new(b,W)local g=2+W;b.a,b.s,b.on={},{},1
for d=1,g do b.a[d]=3+m(6);b.s[d]=0 end
b.left=g*3+4-W+(Y.s(3)>=7 and 1 or 0)+(Y.has('pick')and 2 or 0)end
function i.lock.push(...)return(c.F[6029]or c.cold(6029,function()return e,a,U end))(...)end
function i.lock.word(b,d)local M=b.a[d]-b.s[d];return M==0 and e(false,'set')or M<=2 and e(false,'tight')or M<=4 and e(false,'springy')or e(false,'easy')end
local function ei(g)
local K=C(400/g)for d=1,g do local f=40+(d-0.5)*K;r.box(f-21,138,42,226)end
for A=-1,1,2 do r.ball(240+A*208,134,6,2);r.ball(240+A*208,366,6,2)end
r.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);r.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
r.slope(20,122,440,252,7);r.box(20,122,440,252);r.box(14,116,452,264)end
function i.lock.draw(...)return(c.F[6030]or c.cold(6030,function()return i,e,Y,r,G,a,ac,ei,U,C,y,B end))(...)end
i.safe={name={false,'A safe'},at={440,67}}ab.add('safe',i.safe.name,{false,'Find three numbers on the dial quickly and carry out as many bags as you can.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
{false,'The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})local bp,bX=16,6
function i.safe.new(b,W)b.left,b.i,b.t,b.bags=16-W+(Y.has('pick')and 2 or 0),1,{},0;b.a=m(bp)end
local function be(t,w)local M=ad(t-w);return P(M,bp-M)end
i.safe.away=be
function i.safe.listen(...)return(c.F[6031]or c.cold(6031,function()return e,bp,be,m,U,y end))(...)end
function i.safe.take(b)b.bags=b.bags+1;b.left=b.left-1;b.msg=nil
if b.bags>=bX or b.left<=0 then U(b.bags>=4 and 3 or b.bags>=2 and 2 or 1,b.bags>=bX and e(false,'You carried out everything, even the sign "Till closed".')or e(false,'The watchman was jingling his keys as the last bag went out of the window.'))end
end
local function fr(...)return(c.F[6032]or c.cold(6032,function()return r,bp,aD,C,aJ,aF end))(...)end
function i.safe.draw(...)return(c.F[6033]or c.cold(6033,function()return bX,i,e,r,bp,a,ac,aD,U,aJ,B,aF,fr end))(...)end
i.shelf={name={false,'The shop'},at={440,67}}ab.add('shelf',i.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. The dearer the loot, the better.'})local b6={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local cW={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}local function bW(b,f,D)local z=b6[b.m][D];return not z or f<1 or f>6 or z:sub(f,f)=='#'or D==6 and z:sub(f,f)~='D'end
local function dC(J)J=(J-1)%18+1;if J<=5 then return J,1 elseif J<=9 then return 6,J-5 elseif J<=14 then return 6-(J-10),5 else return 1,5-(J-15)end end
local function bT(b)local f,D=dC(b.o);local av,o=dC(b.o+b.d);local c6,c7=av-f,o-D;local ag={}if b.blind==0 then for d=1,3+b.seen do local t,w=f+c6*d,D+c7*d;if bW(b,t,w)or w>5 then break end;ag[t*10+w]=true end end
return ag,f,D,c6,c7
end
local function dx(b)
if b.blind>0 then b.blind=b.blind-1 elseif b.nx==1 then b.o=(b.o+b.d-1)%18+1 elseif b.nx==3 then b.d=-b.d end
local z=m(100);b.nx=z<=6+b.lv*4 and 3 or z<=16+b.lv*6 and 2 or 1
end
i.shelf.sees,i.shelf.wall,i.shelf.THING=bT,bW,cW
function i.shelf.new(b,W)b.lv,b.m,b.o,b.d,b.nx,b.blind,b.g,b.bag,b.sum,b.seen,b.coin,b.n=W,m(2),5+m(3),1,1,0,{},0,0,0,2+(Y.has('soft')and 1 or 0),0
b.x,b.y=b6[b.m][6]:find('D'),6
local bD,bx={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do b.g[table.remove(bD,m(#bD))]=d end
for d=3,4 do b.g[table.remove(bx,m(#bx))]=d end
end
local function dv(...)return(c.F[6034]or c.cold(6034,function()return e,Y,a,Q,U,bT end))(...)end
function i.shelf.go(...)return(c.F[6035]or c.cold(6035,function()return e,G,cW,a,ad,U,bT,dv,dx,bW end))(...)end
local function fp(...)return(c.F[6036]or c.cold(6036,function()return at,r end))(...)end
local function fe(av,o)for d=1,5 do local v=d/6;at.line({av+v,o+0.08,0,av+v,o+0.92,0})end
end
function r.board(K,s,ah)for d=0,K do at.line({d,0,0,d,s,0})end;for d=0,s do at.line({0,d,0,K,d,0})end
local t,w={at.P(0,0,0)},{at.P(K,0,0)};local A={at.P(0,s,0)}r.path({A[1],A[2],A[1],A[2]-ah,t[1],t[2]-ah,w[1],w[2]-ah,w[1],w[2]});r.path({t[1],t[2],t[1],t[2]-ah})
at.hatch(t[1],t[2]-ah,w[1],w[2]-ah,w[1],w[2]-ah+6,t[1],t[2]-ah+6,5)end
function i.shelf.draw(...)return(c.F[6037]or c.cold(6037,function()return i,at,e,b6,r,a,ad,ac,U,C,bT,fe,dv,dx,fp,bW end))(...)end
ab.add('till',i.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
i.till.at={440,67}local cF={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function en(...)return(c.F[6038]or c.cold(6038,function()return cF,a,aD,aJ,B,aF end))(...)end
local function eo()for d=0,3 do for X=0,2 do r.box(384+d*17,168+X*13,11,8)end end
r.box(388,132,60,18);r.box(380,126,76,28);r.shape({374,220,380,158,456,158,464,220},2);r.lines(364,222,104,12,3);r.box(364,220,104,16)r.shape({182,236,190,222,226,218,234,236},3);r.path({196,221,200,208,216,206,220,219})r.lines(8,238,464,10,2);r.box(8,236,464,13)
for d=0,5 do r.box(16+d*76,340,68,14)end;r.box(8,334,464,26)end
function i.till.draw(...)return(c.F[6039]or c.cold(6039,function()return cF,j,e,r,G,a,ac,en,eo,C end))(...)end
local function eO(...)return(c.F[6040]or c.cold(6040,function()return r,C,B end))(...)end
ab.add('seek',i.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A 1 means: it is in the next square. Compare two boards and few squares are left.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})i.seek.at={440,67}function i.seek.draw(...)return(c.F[6041]or c.cold(6041,function()return j,az,e,r,a,ac,m,C,eO end))(...)end
ab.add('pipes',i.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
ab.add('lathe',i.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
ab.add('order',i.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
ab.add('truth',i.truth.name,{false,'Find the one who lies.'},{false,'The words of the honest agree. Look for the one whose words keep the rest from fitting, and tap them.'},{false,'Two stories in a row. Accuse the wrong one and the real one walks away.'})
ab.add('purse',i.purse.name,{false,'Pull out the purse while the passer-by looks elsewhere.'},{false,'The eyes go round and the round repeats. Watch, remember the order and pull when he is not looking at you.'},{false,'Suspicion is full: you are caught. The tram comes first: the purse is gone.'})
ab.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local al={}a.Escape=al
local aw=7
al.N=aw
local function bV(t,w,v)local g=w-t;v=v%(2*g);return v<=g and t+v or w-(v-g),v<g and 1 or-1 end
function al.light(A,d,v)v=v+A.o[d]if d==1 then v=v%12;if v<3 then return 2+v,2 elseif v<6 then return 5,2+v-3 elseif v<9 then return 5-(v-6),5 else return 2,5-(v-9)end end
return(bV(2,6,v)),A.row
end
function al.guard(A,v)local f,M=bV(1,aw,v+A.o[3]);return f,A.gr,M end
function al.seen(A,f,D,v)if not A.box[f*10+D]then for d=1,2 do local t,w=al.light(A,d,v);if ad(t-f)+ad(w-D)<=1 then return d end end end
local t,w,M=al.guard(A,v)return w==D and(t==f or t+M==f)and 3 or nil
end
function al.solve(...)return(c.F[6042]or c.cold(6042,function()return al,aw end))(...)end
function al.new()local A
for d=1,40 do
A={x=1+m(2),y=aw,t=0,gx=2+m(4),o={m(12),m(8),m(12)},row=2+m(3),gr=3+m(2),box={},left=0+(Y.s(3)>=7 and 1 or 0)+(a.Hero.craftLevel(a.person,24)>=40 and 1 or 0)}
if A.row==A.gr then A.row=A.row==3 and 5 or 3 end
for V=1,7-d//10 do local t,w=m(aw),1+m(aw-2);A.box[t*10+w]=1 end
if not al.seen(A,A.x,A.y,0)then local g=al.solve(A);if g and g>=9 then break end end
a.pause(1)end
return A
end
function al.go(...)return(c.F[6043]or c.cold(6043,function()return c,al,e,aw,a,ad end))(...)end
local b1,b2,dY,dZ=32,19,240,198
local function fy(...)return(c.F[6044]or c.cold(6044,function()return al,at,aw,r,ad end))(...)end
local function et(...)return(c.F[6045]or c.cold(6045,function()return al,b1,b2,e,aw,dY,dZ,r,ab,a,fy end))(...)end
c.reg('play',{screens={escape=et}})ab.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. Dodge the heavy ones, be patient or quick against a guard. Heavy blows use up breath, and without it you hit weakly.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function r.hall(...)return(c.F[6046]or c.cold(6046,function()return r end))(...)end
end
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,j,r,at,ab=a.L,a.Hands,a.Pen,a.Iso,a.Rules
local i,U,ac,m=j.G,j.finish,j.act,a.Scene.dice
local function G(o)return e(o[1],o[2])end
local b_={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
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
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}j.DOC=b_
local dP={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}i.ledger={name={false,'Find the mistake'},at={440,67}}ab.add('ledger',i.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function dt(...)return(c.F[6047]or c.cold(6047,function()return b_,m end))(...)end
function i.ledger.new(b,W)local t={1,2,3};b.kind={}for d=1,3 do b.kind[d]=table.remove(t,m(#t))end
b.lv,b.i,b.miss,b.z=W,1,0,b.z;dt(b)
end
local function ef(...)return(c.F[6048]or c.cold(6048,function()return e,a,ac,U,dt end))(...)end
local function da(...)return(c.F[6049]or c.cold(6049,function()return r end))(...)end
local function fk(...)return(c.F[6050]or c.cold(6050,function()return r end))(...)end
function i.ledger.draw(...)return(c.F[6051]or c.cold(6051,function()return b_,dP,e,r,G,a,ef,C,da,fk end))(...)end
i.scale.at={440,67}ab.add('scale',i.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local cY,cX={22,27,33,40},{24,31,39,48}local function ft(f,k,d,q)local K,s=cY[d]*q/2,cX[d]*q;local g=K*0.4
r.box(f-K*0.62,k-s*0.5,K*1.24,s*0.36)r.shape({f-K,k,f-K,k-s*0.58,f-g,k-s*0.68,f-g*0.7,k-s*0.8,f+g*0.7,k-s*0.8,f+g,k-s*0.68,f+K,k-s*0.58,f+K,k},1)r.ball(f,k-s*0.9,g,1,s*0.12)end
function i.scale.draw(...)return(c.F[6052]or c.cold(6052,function()return j,e,r,G,a,cX,cY,ad,ac,Q,U,C,P,ft end))(...)end
ab.add('field',i.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. In a field the tall corn waits and furrows stay behind you. In town the letter boxes wait. Tapping the previous square takes a step back. Trees, ponds and houses are passed by.'},
{false,'Everything covered: done. The fewer steps back, the better. At a dead end go back, or leave it at that.'})local b1,b2=46,32
function i.field.draw(...)return(c.F[6053]or c.cold(6053,function()return j,b1,b2,at,e,r,a,ad,ac,U,C end))(...)end
i.load.at={440,67}ab.add('load',i.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the trailer. Tap it on the trailer and it comes back to the yard. The trailer takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: good enough. What is left after that somebody else will take.'})function i.load.new(b,W)b.trips,b.trip,b.w,b.on=W==1 and 2 or 3,1,{},{}
b.cap=70+m(6)*5;local fi=({4,2,1})[W]or 2
local a6={}for V=1,b.trips do
local g=2+m(2);local a7=b.cap-m(fi)+1
for d=g,2,-1 do local t=y(8,P(a7-8*(d-1),B(a7/d*(60+m(80))/100)));a6[#a6+1]=t;a7=a7-t end
a6[#a6+1]=a7
end
while#a6>0 do b.w[#b.w+1]=table.remove(a6,m(#a6));b.on[#b.w]=0 end
end
local function ep(f,k,q)local x=q/2;local A=y(4,B(q*0.12))r.box(f-q*0.3,k-q*0.66,q*0.6,q*0.32)r.path({f-x+A,k-A,f+x-A,k-q+A});r.path({f-x+A+5,k-A,f+x-A,k-q+A+5})
for d=1,3 do r.path({f-x+A+(q-2*A)*d/4,k-A,f-x+A+(q-2*A)*d/4,k-q+A})end
r.path({f-x+A,k-A,f+x-A,k-A,f+x-A,k-q+A,f-x+A,k-q+A,f-x+A,k-A})r.box(f-x,k-q,q,q)end
local function fu(f,D,z)r.ball(f,D,5);for d=0,5 do local t=d*math.pi/3;r.ball(f+math.cos(t)*11,D+math.sin(t)*11,2)end
r.ball(f,D,z*0.5,2);r.ball(f,D,z*0.6,2);r.ball(f,D,z,1)end
function i.load.draw(...)return(c.F[6054]or c.cold(6054,function()return e,r,a,ac,ep,U,C,y,P,fu end))(...)end
i.dx.at={440,67}ab.add('dx',i.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local aW={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local bb={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local a3={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local d1={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local d5={1,1,1,2,2,3,2,3,3,1}function i.dx.draw(...)return(c.F[6055]or c.cold(6055,function()return aW,j,e,a3,d1,r,bb,d5,G,a,ac,m,U,C,da,y end))(...)end
end
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=a.L
local p,T,N,an,Y,ab,aB=a.World,a.Hero,a.Scene,a.Transit,a.Odds,a.Rules,a.Week
local m,bs=N.dice,a.Sky
local function G(o)return e(o[1],o[2])end
local L={cur=nil,film=nil}a.Way=L
local bm={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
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
},}L.EV=bm
L.EV=bm
local function bO(...)return(c.F[6056]or c.cold(6056,function()return e,an,a,Q,m,C,y,P end))(...)end
local function fo(f,b)local q={}local function K(o,fb,ey)if o and o~=0 then q[#q+1]=e(fb,ey)..' '..(o>0 and'+'or'')..o end end
K(f.t,'минут','minutes');K(f.e,'бодрость','energy');K(f.h,'здоровье','health');K(f.s,'сытость','food');K(f.c,'$','$');K(f.r,'пайки','rations');K(f.k,'состояние машины','vehicle')return q[1]and' ('..table.concat(q,', ')..')'or''end
function L.locked()return L.cur~=nil end
function L.start(...)return(c.F[6057]or c.cold(6057,function()return c,e,bs,an,a,p,L,m,y,B end))(...)end
local function bI(b,J)if not b.sky then b.sky=bs.make(b.path)end;return b.sky[J or b.i+1]or 1 end
local function aT(b)return b.v and an.getVehicle(b.v)or nil end
function L.plan(...)return(c.F[6058]or c.cold(6058,function()return T,bs,an,a,p,C,y,B,aT,bI end))(...)end
function L.town(b)local q=p.S(a.hero);local v=q and p.Cities()[q];return v and not v.ghost and q or nil end
local cP={{false,'a jar with something alive'},{false,'a letter with three seals'},{false,'a cake that must not be tilted'},{false,'spectacles for somebody\'s granny'},{false,'a violin without a case'}}
local function U(...)return(c.F[6059]or c.cold(6059,function()return e,cP,G,an,a,p,L,C,B end))(...)end
function L.stop()local b=L.cur;if not b then return false end;return c.tx(function()U(b,b.msg);return true end)end
local function c4(h)if not h.alive and(h.deathCause==nil or h.deathCause=='exhaustion')then h.deathCause='road'end;if not h.alive then L.cur=nil end;return not h.alive end
function L.limit(b)return(b.m=='ride'and aT(b)and aT(b).kind=='car'and 24 or 22)*60 end
function L.go(...)return(c.F[6060]or c.cold(6060,function()return c,bm,e,an,a,p,L,bO,m,U,C,y,aT end))(...)end
function L.answer(...)return(c.F[6061]or c.cold(6061,function()return c,bm,e,Y,G,a,L,bO,Q,c4,m,fo,aT end))(...)end
function L.rest(...)return(c.F[6062]or c.cold(6062,function()return c,e,a,L,bO end))(...)end
local function ff(b)if L.town(b)then return nil,a.Trip and''or''end
if b.m=='ride'and aT(b)and aT(b).kind=='car'then return'ride'end
return a.person.tent and'tent'or'open'end
function L.night(...)return(c.F[6063]or c.cold(6063,function()return c,e,a,aB,L,Q,c4,P,ff end))(...)end
function L.fuel(...)return(c.F[6064]or c.cold(6064,function()return e,an,a,L,aT end))(...)end
function L.onward()local b=L.cur
if not b then return false end
local fd=b.seen
for V=1,90 do
if not L.go(b.sp or 1)then break end
if L.cur~=b or b.broken or b.ev or b.msg or b.seen~=fd or bI(b)~=bI(b,b.i)then break end
a.pause(3)end
return true
end
local function e9(...)return(c.F[6065]or c.cold(6065,function()return p end))(...)end
local function fh(t,w)local cw,cx=p.xy(t);local dG,dH=p.xy(w);local M=y(ad(cw-dG),ad(cx-dH));local h={}
for d=0,M do h[d+1]=1+B(cw+(dG-cw)*d/M)+B(cx+(dH-cx)*d/M)*a.cols end
return h
end
local d0={rail='train',air='plane',bus='bus',lift='lorry'}function L.roll(...)return(c.F[6066]or c.cold(6066,function()return a,p,L,e9,fh end))(...)end
function L.tick()local E=L.film
if not E then return false end
E.wait=nil
local db=C(#E.path/2)if E.ev and E.at+E.step>db then E.ev=nil;E.at=y(1,db);a.screen='scene';return true end
E.at=E.at+E.step
if E.at>=#E.path then return L.land()end
return true
end
function L.land()
local E=L.film;if not E then return false end
L.film=nil;a.err=E.err
local q=E.back or(p.S(a.hero)and'place'or'map')a.screen=E.ev and'scene'or q~='way'and q or p.S(a.hero)and'place'or'map'return true
end
function L.force(q)local E=L.film
if E then
if q=='way'then return nil end
if q=='scene'and not E.ev and a.Scene.q[1]then return nil end
if q~='scene'then E.back=q end
return'way'end
if L.cur and q~='way'and not(q=='hands'and L.cur.broken)then return'way'end
end
local function bV(E)if E.wait then return end
E.wait=true
local aI,z=pcall(function()return ctx:after(E.m=='air'and 500 or 420,function()
if L.film~=E or not E.wait or a.task then E.wait=nil;return end
a.run(function()return a.ready(a.act(L.tick))end,false)end)end)E.hand=not aI or z==false
end
local function dB(...)return(c.F[6067]or c.cold(6067,function()return bs,a,p,y,P end))(...)end
local function eK(f,D,eS,o,x)a.text(f,D,eS,130,15);a.box(f+120,D+2,98,12);local g=C(94*Q(o,0,x)/x);if g>0 then a.ink(f+122,D+4,g,8)end
end
ab.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function eu(...)return(c.F[6068]or c.cold(6068,function()return e,d0,G,a,p,L,C,y,P,bV,dB end))(...)end
local function aq(...)return(c.F[6069]or c.cold(6069,function()return c,bm,e,cP,ab,bs,G,an,a,p,L,eu,C,eK,B,aT,dB,bI end))(...)end
L.wx,L.apply=bI,bO
c.reg('way',{
reset=function()L.cur,L.film=nil,nil end,extra=function()return{c=L.cur}end,setExtra=function(f)L.cur,L.film=f.c,nil end,screens={way=aq},})
end
do
local a=c.V
local C,P,y,B,Q=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,am=a.L,a.roll
local p,T,bL,dR,r,at,Y=a.World,a.Hero,a.House,a.Home,a.Pen,a.Iso,a.Odds
local l,a2=a.Street,a.EduLaw
local ba,m=l.kit,a.Scene.dice
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
local bK={{{false,'A cottage on the outskirts'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{false,'A flat above a shop'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{false,'The doctor\'s house'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{false,'The factory owner\'s mansion'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}l.DWELL=bK
local b5={hall={3,{false,'an umbrella and change in a coat'},{false,'gloves, both for one hand'}},
kitchen={8,{false,'silver spoons, one bent'},{false,'a jar of grain with notes in it'}},living={12,{false,'a mantel clock'},{false,'a portrait in a frame: the frame is good'}},
bed={24,{false,'a box of rings'},{false,'a watch on the night table, next to an ear'}},books={14,{false,'an old atlas with gilt edges'},{false,'money between the pages, at the word "honesty"'}},
office={30,{false,'an envelope under the bills'},{false,'a signet ring and a wad of bonds'}},nursery={3,{false,'a piggy bank. You felt awkward'},{false,'a plush hare with a coin sewn in'}},
work={10,{false,'a set of chisels in velvet'},{false,'a micrometer, dear and exact'}},shop={18,{false,'the takings in a tea tin'},{false,'a box of the best gloves'}},
gym={6,{false,'a cup for the second place'},{false,'signed boxing gloves'}},bath={4,{false,'a bottle of scent, nearly full'},{false,'a silver soap dish'}},
garage={11,{false,'tools and a can of petrol'},{false,'a headlamp in its box, new'}},empty={9,{false,'a box of old letters, coins beneath'},{false,'a painting with its face to the wall'}},
}local function dr(d)return d=='hall'and e(false,'Hall')or dR.roomName(d)end
function l.plan(...)return(c.F[6070]or c.cold(6070,function()return bK,a,C,F,am end))(...)end
local function c3(z)local g=0;for V,aR in ipairs(z)do g=g+#aR end;return g end
local function aE(s,J)for E,aR in ipairs(s.b.r)do if J<=#aR then return E,J end;J=J-#aR end end
local function cp(s,E,b)local g=b;for d=1,E-1 do g=g+#s.b.r[d]end;return g end
function l.near(s,J)local E,b=aE(s,J);local ag,aR={},s.b.r[E]if b>1 then ag[#ag+1]=J-1 end;if b<#aR then ag[#ag+1]=J+1 end
for V,f in ipairs(s.b.st[E]or{})do if f==b then ag[#ag+1]=cp(s,E+1,b)end end
for V,f in ipairs(s.b.st[E-1]or{})do if f==b then ag[#ag+1]=cp(s,E-1,b)end end
return ag
end
local function bS(s,t,w)for V,d in ipairs(l.near(s,t))do if d==w then return true end end end
function l.onward(t,w,s)s=s or l.get().h
if t==w then return t end
local by,X={[t]=t},{t}for V,z in ipairs(X)do for V,d in ipairs(l.near(s,z))do if not by[d]then by[d]=z;X[#X+1]=d end end end
if not by[w]then return t end
while by[w]~=t do w=by[w]end
return w
end
local function ck(s,J)local E,b=aE(s,J);return s.b.r[E][b]end
a.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},{false,'Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})
function l.scout(d)local u=p.S(a.hero)if not u or d>p.Cities()[u].class+1 then a.err=e(false,'There are no such houses here.');return false end
l.look=d;a.screen='houses';return true
end
function l.burgle(...)return(c.F[6071]or c.cold(6071,function()return c,ba,e,l,a,p,F end))(...)end
local function ew(...)return(c.F[6072]or c.cold(6072,function()return bK,bL,e,l,G,a,p,c3 end))(...)end
function l.enter(...)return(c.F[6073]or c.cold(6073,function()return c,e,l,a,c3,m,ck,B end))(...)end
local function dh(s,aV)local h=a.person
s.over=true;ba.warm(s.c,aV and 14 or 7);ba.take(h,s.got)if s.got>0 then ba.name(aV and 1 or 3)end
s.case=ba.caught(s.c,e(false,'Burglary'),40+s.got,12+s.k*4,aV and 35 or-12)a.log(e(false,'Night'),e(false,'A stranger\'s house. Taken: ')..a.dollars(s.got)..'.')
end
local function cu(...)return(c.F[6074]or c.cold(6074,function()return e,l,y,P end))(...)end
local function dp()return B(Y.s(3)*0.8+T.craftLevel(a.person,24)/16+(Y.has('soft')and 4 or 0))end
local function bu(s)return not s or s.over or s.met end
function l.step(...)return(c.F[6075]or c.cold(6075,function()return c,e,l,a,bu,m,bS,ck,y,aE,dp,dr,cu end))(...)end
function l.search(...)return(c.F[6076]or c.cold(6076,function()return c,e,b5,l,G,a,bu,m,ck,y,dp,B,cu end))(...)end
function l.still()local s=l.get().h;if bu(s)then return false end;return c.tx(function()s.note,s.say=e(false,'You keep still and count someone\'s breaths.'),nil;cu(s,0);return true end)end
function l.out(...)return(c.F[6077]or c.cold(6077,function()return c,e,l,Y,a,bu,dh,y,aE end))(...)end
function l.awake(...)return(c.F[6078]or c.cold(6078,function()return c,a2,ba,e,l,Y,a,Q,m,C,dh,y,F,aE end))(...)end
local bz
local function e7(s)
local a0=s.up==2 and not s.over and s.own
local ar=s.k..':'..s.b.n..':'..s.c..':'..s.at..':'..s.own..':'..s.up..(s.over and 1 or 0)..(s.got>0 and 1 or 0)..(s.dog or 0)if bz and bz.k==ar then return bz.out end
local cz=bL.BASE
local ag=bL.build(s.b,s.c,function(z,aj,aK,dF)
local function ax(J)local E,b=aE(s,J);return dF+(b-1)*aj,cz-(E-1)*aK end
local dy=P(56,aK-10)if not s.over then
local f,k=ax(s.at)r.man(f+aj/2-(s.at==s.own and aj*0.24 or 0),k-4,dy,{coat=1,hat='cap',arms={16,48,-15,40},hold=s.got>0 and function(a5,L)r.ball(a5(-18),L(44),7,3)end or nil})
end
local f,k=ax(s.own)if a0 then r.man(f+aj/2+(s.at==s.own and aj*0.2 or 4),k-4,dy,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(a5,L)for d=0,7 do local t=d*0.785;r.path({a5(26)+math.cos(t)*8,L(60)+math.sin(t)*8,a5(26)+math.cos(t)*16,L(60)+math.sin(t)*16})end;r.ball(a5(26),L(60),5,2)end})
elseif not s.over then
r.ball(f+17,k-22,4,2)if s.up==1 then for d=0,2 do r.path({f+24+d*8,k-32-d*4,f+28+d*8,k-37-d*4,f+32+d*8,k-32-d*4})end
else for d=0,2 do local t,w=f+26+d*9,k-36-d*8;r.path({t,w,t+6,w,t,w+6,t+6,w+6})end end
end
if s.dog then local av,o=ax(s.dog);r.shape({av+aj-34,o-4,av+aj-34,o-13,av+aj-16,o-14,av+aj-14,o-21,av+aj-6,o-19,av+aj-6,o-13,av+aj-11,o-11,av+aj-11,o-4},1)end
a.pause(3)for E,aR in ipairs(z)do for b=1,#aR do
local t,w=dF+(b-1)*aj,cz-(E-1)*aK
if b<#aR then r.shape({t+aj-4,w-42,t+aj+4,w-42,t+aj+4,w-3,t+aj-4,w-3},2)end
for V,X in ipairs(s.b.st[E]or{})do if X==b then
local g=7;local K,v=P(34,aj*0.42),aK/g;local q=t+aj*0.5
r.shape({q+K-12,w-aK-2,q+K+8,w-aK-2,q+K+8,w-aK+3,q+K-12,w-aK+3},2)local h={q,w-3};for d=1,g do h[#h+1]=q+(d-1)*K/g;h[#h+1]=w-d*v;h[#h+1]=q+d*K/g;h[#h+1]=w-d*v end
for d=g,1,-1 do h[#h+1]=q+d*K/g;h[#h+1]=w-d*v+v*1.7>w-3 and w-3 or w-d*v+v*1.7 end
r.shape(h,4)
end end
end end
end,function(f,D,aj,aK,E,b)local J=cp(s,E,b)if not s.over and J~=a0 and J~=s.at then r.slope(f+3,D+3,aj-6,aK-6,8)end
end)bz={k=ar,out=ag}return ag
end
local function aq(...)return(c.F[6079]or c.cold(6079,function()return c,bK,bL,at,e,l,G,a,bu,P,e7,aE,dr,B end))(...)end
c.reg('night',{reset=function()bz,l.look=nil,nil end,screens={burgle=aq,houses=ew}})
end
do
local a=c.V
local C,P,y,B,Q,ad=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,j,r,ab,Y=a.L,a.Hands,a.Pen,a.Rules,a.Odds
local i,U,ac,m=j.G,j.finish,j.act,a.Scene.dice
local p,T,an,as=a.World,a.Hero,a.Transit,a.Gigs
local aF,aD,aJ=math.sin,math.cos,math.pi
local function G(o)return e(o[1],o[2])end
local function F()return a.elapsed or 0 end
i.wire={name={false,'The circuit'},at={438,64}}ab.add('wire',i.wire.name,{false,'Join every device to the fuse with the same number.'},
{false,'Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
{false,'The wire on the reel is counted. The less you relay, the higher the mark.'})local bk,bl={0,1,0,-1},{-1,0,1,0}function i.wire.new(...)return(c.F[6080]or c.cold(6080,function()return bk,bl,a,ad,m,C end))(...)end
local function dm(b,J)for d,h in ipairs(b.p)do if h[1]==J or h[2]==J then return d,true end;for V,S in ipairs(b.l[d])do if S==J then return d,false end end end
for V,S in ipairs(b.b)do if S==J then return 0,true end end
end
function i.wire.left(b)local g=b.m-b.cut;for V,Z in ipairs(b.l)do g=g-y(0,#Z-1)end;return g end
local function bS(b,d)local Z,h=b.l[d],b.p[d];return#Z>1 and(Z[#Z]==h[1]or Z[#Z]==h[2])end
i.wire.joined=bS
function i.wire.tap(...)return(c.F[6081]or c.cold(6081,function()return i,e,a,ad,U,C,bS,y,dm end))(...)end
local function es(...)return(c.F[6082]or c.cold(6082,function()return r,aD,aF end))(...)end
local function eN(b)local q=C(P(438/b.w,400/b.h));return q,C(240-q*b.w/2),130 end
local function fw(...)return(c.F[6083]or c.cold(6083,function()return a,ad,y,P end))(...)end
function i.wire.draw(...)return(c.F[7001]or c.cold(7001,function()return i,e,r,a,ac,es,U,C,eN,dm,fw end))(...)end
i.wheel={name={false,'Change the wheel'},at={438,64}}
ab.add('wheel',i.wheel.name,{false,'Take off the flat wheel and put on the spare. Make fewer than four mistakes.'},{false,'First decide whether the car needs a support. Then undo the nuts: the number on a nut is how many turns it still needs. After each turn take the next nut but one, not a neighbour and not the same one: the good ones are ringed. Think ahead so as not to get stuck.'},
{false,'There is one drop of oil: after it any nut may be taken. No mistakes is three stars, each mistake costs.'})local br={{false,'Support'},{false,'Undo'},{false,'Lift'},{false,'Tighten'}}
local cQ={{{false,'A bottle from the boot rolled off down the road by itself and vanished round the bend.'},{false,'The car went after the bottle. You caught it by the ditch.'}},
{{false,'It rained at night. Your heel sank into the roadside up to the lace.'},{false,'The jack went down, the car stayed where it was. You dug it out.'}},
{{false,'A dry level road, fit for dancing. The grasshoppers have begun.'},{false,'You put it there, stood a while and took it away. All was steady anyway.'}}}
function i.wheel.new(b,W)b.st,b.where,b.n,b.err,b.oil,b.last=1,m(3),{0,0,0,0,0},0,1,nil
local d=m(5)local function c9(M)d=(d-1+M)%5+1;b.n[d]=b.n[d]+1 end
for V=1,5 do c9(2)end
for V=1,1+W*2 do c9(m(2)==1 and 2 or 3)end
end
local function bf(b,aV)b.err=b.err+1;b.msg=aV
if b.err>=4 then U(0,e(false,'The wheel is jammed askew. The nuts lie in the grass, and two of them are grasshoppers.'));return true end
end
function i.wheel.prop(b,d)b.put=d~=3 and b.where==d and d or nil
if b.where==d then b.msg=d==3 and e(false,'Right: it is level here.')or d==1 and e(false,'Stones under the wheels. The car thought better of leaving.')or e(false,'A board under the jack. It will not sink now.')
else if bf(b,G(cQ[b.where][2]))then return end;b.put=b.where~=3 and b.where or nil end
b.st=2
end
function i.wheel.across(b,d)return not b.last or(d-b.last)%5==2 or(d-b.last)%5==3 end
function i.wheel.nut(...)return(c.F[7002]or c.cold(7002,function()return i,e,a,bf,U end))(...)end
function i.wheel.lift(b)b.st,b.last,b.msg=4,nil,nil;for X=1,5 do b.n[X]=1 end end
local function fq(f,D,z,eH)if eH then r.ball(f,D,5,1);r.ball(f,D,z*0.5,2);r.ball(f,D+3,z+5,1,z-5);return end
r.ball(f,D,5,1);for d=0,4 do local t=d*2*aJ/5;r.ball(f+aD(t)*z*0.36,D+aF(t)*z*0.36,2.5,1)end
r.ball(f,D,z*0.58,2);r.ball(f,D,z,1)end
local function fc(...)return(c.F[7003]or c.cold(7003,function()return r,a,aD,aJ,aF,fq end))(...)end
local a5,ed,d2=240,280,140
local function em(...)return(c.F[7004]or c.cold(7004,function()return i,r,d2,a,a5,ed,ac,aD,aJ,B,aF end))(...)end
function i.wheel.draw(...)return(c.F[7005]or c.cold(7005,function()return i,e,cQ,r,br,G,a,ac,em,fc end))(...)end
i.motor={name={false,'The engine is silent'},at={438,64}}ab.add('motor',i.motor.name,{false,'Find what broke, replace it and start the engine.'},{false,'The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
{false,'A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})local d_={{{false,'Tank'},{false,'Tap'},{false,'Pump'},{false,'Filter'},{false,'Carburettor'}},{{false,'Battery'},{false,'Cable'},{false,'Coil'},{false,'Distributor'},{false,'Plugs'}}}
function i.motor.new(b,W)local g=W==1 and 1 or W==2 and m(2)or 2
b.f,b.s={},{};while#b.f<g do local t,w=m(2),m(5);if not b.f[1]or b.f[1][1]~=t or b.f[1][2]~=w then b.f[#b.f+1]={t,w}end end
b.all,b.t,b.wrong,b.looks=g,14+g*21,0,0
end
local function c2(b,z,d)for J,E in ipairs(b.f)do if E[1]==z and E[2]==d then return J end end end
function i.motor.flows(b,z,d)for X=1,d do if c2(b,z,X)then return false end end;return true end
local function ar(z,d)return z*10+d end
local function aS(b,g)b.t=b.t-g;if b.t<=0 and not b.stars then U(0,e(false,'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.'));return true end end
function i.motor.look(b,z,d)if b.s[ar(z,d)]then return end;b.looks=b.looks+1;b.s[ar(z,d)]=i.motor.flows(b,z,d)and 1 or 2;b.msg=b.s[ar(z,d)]==1 and e(false,'It comes through. All is sound up to here.')or e(false,'Dry and dark. The fault is somewhere before.');aS(b,3)end
function i.motor.swap(b)local z,d=b.pr,b.pk;if not z then return end
local J=c2(b,z,d);b.pr,b.pk=nil,nil
if J then
table.remove(b.f,J);for X=1,5 do if b.s[ar(z,X)]==2 then b.s[ar(z,X)]=nil end end
b.msg=e(false,'The old part fell to pieces in your hands. It was the one.')
else b.wrong=b.wrong+1;b.msg=e(false,'You took it off and held it to the light: sound. You put in a new one, a pity.')end
aS(b,8)end
function i.motor.start(b)if#b.f==0 then U(b.wrong==0 and b.looks<=b.all*3 and 3 or b.wrong<=1 and 2 or 1,e(false,'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.'));return end
b.msg=i.motor.sign(b);aS(b,2)end
function i.motor.sign(b)local t,w=not i.motor.flows(b,1,5),not i.motor.flows(b,2,5)return t and w and e(false,'It does not catch, the plugs are dry and dark: neither petrol nor spark.')or t and e(false,'There is a spark but the plugs are dry: no petrol comes.')or e(false,'It smells of petrol, but there is no spark.')
end
local function e4(...)return(c.F[7006]or c.cold(7006,function()return r,ad end))(...)end
function i.motor.draw(...)return(c.F[7007]or c.cold(7007,function()return i,e,d_,r,G,a,ac,aD,ar,e4,aJ,aF end))(...)end
local ao={}a.Fix=ao
local bb={wheel={{false,'A bang, and the car began to limp. A flat tyre.'},{false,'A wheel quietly left the game. It says "everlasting" on it.'}},motor={{false,'The engine coughed and fell silent as if it remembered an insult.'},{false,'Something sighed under the bonnet, and one could hear the grasshoppers.'}}}
function ao.breakdown(b,au)b.broken=au or(m(2)==1 and'wheel'or'motor');b.tried=nil
b.msg=(b.msg and b.msg..' 'or'')..G(bb[b.broken][m(2)])end
local function aL()local h=a.person;local g=y(T.craftLevel(h,6),T.craftLevel(h,19));return g>=35 and 1 or g>=12 and 2 or 3 end
ao.level=aL
function ao.begin(au,I,ah,eZ)if j.cur and not j.cur.stars then j.kept=j.cur end
j.cur=nil
local k={id=I,lv=aL(),back=ah,hard=1};for d,o in pairs(eZ or{})do k[d]=o end
return j.gig(au,k)end
function ao.price(b,ah)local S=a.Jobs.current;local o=ah=='way'and an.getVehicle(b.v);return o and an.fixCost(o)or y(2,B((S and S.weeklyPay or 30)*0.12))end
local function df(b,ah,v)if ah=='run'then a.Runs.lose(b,v)else a.Way.apply(b,{t=v})end end
function ao.self(b,ah)if b.tried then return false end;return c.tx(function()b.msg=nil;return ao.begin(b.broken,'fix_'..ah,ah)end)end
function ao.hire(b,ah)
local g=ao.price(b,ah)if a.person.cash<g then a.err=e(false,'The mechanic asks for ')..a.dollars(g)..e(false,'. You do not have that much.');return false end
return c.tx(function()a.person.cash=a.person.cash-g;df(b,ah,50);b.broken,b.tried=nil,nil;b.msg=e(false,'The mechanic came, hummed and struck once. He took the money for knowing where.');return true end)
end
function ao.wait(b,ah)return c.tx(function()if ah=='way'and(a.hour or 8)>=19 then a.Way.night();b=a.Way.cur;if not b then return true end else df(b,ah,150)end
b.broken,b.tried=nil,nil;b.msg=e(false,'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.');return true
end)end
function ao.panel(...)return(c.F[7008]or c.cold(7008,function()return ao,e,a end))(...)end
function ao.service(o)local h,g=a.person,an.fixCost(o)if o.cond>=9 then a.err=e(false,'Nothing to mend.');return false end
if h.cash<g then a.err=e(false,'You need ')..a.dollars(g)..'.';return false end
return c.tx(function()h.cash=h.cash-g;o.cond=P(10,o.cond+4);an.syncHere();a.err=e(false,'Mended. The bill is longer than the list of faults.');return true end)
end
function ao.garage(...)return(c.F[7009]or c.cold(7009,function()return c,ao,e,a,m,F end))(...)end
as.NAMES.fix_run,as.NAMES.fix_way,as.NAMES.fix_home={false,'By the roadside'},{false,'By the roadside'},{false,'With your own hands'}
local function bA(_)if _>0 then T.gainCraft(a.person,6,_);return T.craftName(6)..' +'.._..'. 'end;return''end
local bN={40,35,25,15}function as.ENDS.fix_run(b,_)local z=a.Runs.cur;if not z then return''end
a.Runs.lose(z,bN[_+1]);z.msg=nil
if _>0 then z.broken,z.tried=nil,nil;return bA(_)..e(false,'It took minutes: ')..bN[_+1]..'.'end
z.tried=1;return e(false,'A mechanic is needed, and he takes money.')end
function as.ENDS.fix_way(b,_)
local z=a.Way.cur;if not z then return''end
a.Way.apply(z,{t=bN[_+1],e=-5});z.msg=nil
if _>0 then z.broken,z.tried=nil,nil;return bA(_)..e(false,'It took minutes: ')..bN[_+1]..'.'end
z.tried=1;return e(false,'A mechanic is needed, and he takes money.')
end
function as.ENDS.fix_home(b,_,k)local o=an.getVehicle(k.v);if not o then return''end
local g=({-1,2,4,6})[_+1];o.cond=Q(o.cond+g,1,10);an.syncHere()return _==0 and e(false,'It got worse. Now only the garage can help.')or bA(_)..e(false,'Condition: ')..o.cond..'/10.'
end
j.ROLE[34],j.ROLE[31],j.ROLE[110],j.ROLE[32],j.ROLE[33],j.ROLE[85]='motor','load','load','wheel','wheel','wheel'j.BY[17]='wire'j.CALL.wire={false,'The new house is dark, and the tenants have moved in with bulbs in their hands.'}
j.CALL.wheel={false,'The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}j.CALL.motor={false,'The director\'s car is silent. The director is not.'}
j.THANKS.wire={false,'In the house you wired nothing has blown yet. The neighbours come to look.'}j.THANKS.wheel={false,'The driver you changed a wheel for came to say it is still round.'}
j.THANKS.motor={false,'The engine you revived now starts at a glance. They send you greetings and a can of oil.'}as.GAME.wire,as.GAME.wheel,as.GAME.motor={false,'a circuit'},{false,'a wheel'},{false,'an engine'}
as.JOB[#as.JOB+1]={'shed',{false,'Put light in a shed'},{false,'The owner fears the dark, the cow fears electricity.'},'wire',150,12,1.1,17,nil,nil,nil,1895}as.JOB[#as.JOB+1]={'flat',{false,'A wheel by the road'},{false,'The wedding car has stopped and the bride holds the lantern.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
as.JOB[#as.JOB+1]={'tractor',{false,'Revive a tractor'},{false,'It has stood since spring. There is a nest in the cab; please keep quiet.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()ao.day=nil end})
end

end