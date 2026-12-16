local x=L17
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d,a4=a.L,a.roll
local s,aS,aq,F=a.World,a.Civic,a.Know,a.Hero
local p={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cD=6
local function D(e)p.rng=(p.rng*16807+11)%100003
return 1+M(p.rng/7)%e
end
local function L(o)return o and d(o[1],o[2])or''end
local function co(cY)local y,K,j=a.future(cY or 0);return j*12+K end
local cG={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function a1(e)return L(cG[(e-1)%12+1])..' '..M((e-1)/12)end
local b4={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function cr()return L(b4[a4((s.C(a.hero)or 1)*13,5,#b4)])end
local cQ={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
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
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local cN={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local aU={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local bx={cQ,{},cN,aU}local aR={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function bG(n)local bc
for y,w in ipairs(aq.contacts)do if(not n or w.cid==n)and(not bc or(w.trust or 0)>(bc.trust or 0))then bc=w end end
return bc
end
local bv={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function bA(b,G,n)local P={}local function aj(m)P[#P+1]=m end
if not G then return''end
if G.cash then
local C=A(-(b.cash or 0),G.cash);b.cash=b.cash+C
if C~=0 then aj((C>0 and'+$'or'-$')..math.abs(C))end
end
for y,e in ipairs(bv)do
local c=e[1]if G[c]then
local W=b[c]or 0
local aa=c=='health'and F.healthCap(b)or 100
b[c]=G[c]>0 and A(W,S(aa,W+G[c]))or S(W,A((c=='health'or c=='satiety')and 15 or 0,W+G[c]))
local C=V(b[c]-W)if C~=0 then aj(d(e[2],e[3])..(C>0 and' +'or' ')..C)end
end
end
if G.rations then b.rations=(b.rations or 0)+G.rations;aj(d(false,'ration +')..G.rations)end
if G.meds then b.meds=(b.meds or 0)+G.meds;aj(d(false,'medicine +')..G.meds)end
if G.craft then F.gainCraft(b,G.craft[1],G.craft[2]);aj(F.craftName(G.craft[1])..' +'..G.craft[2])end
if G.trust then
local w=bG(n)if w then w.trust=J((w.trust or 0)+G.trust,0,100);aj(w.name..d(false,': trust ')..(G.trust>0 and'+'or'')..G.trust)end
end
return#P>0 and' ('..table.concat(P,', ')..')'or''end
local function be()local E=s.city(a.hero)return co(E and(E.class>=3 and 0 or E.class==2 and-1 or-4)or-4)end
local function bI(e)for y,T in ipairs(p.issues)do if T.n==e then return T end end end
local function bM(bV,e,dr)local at=s.Cities()for r=0,30 do
local B=a4(bV+r*7,e,#at)if not at[B].ghost and B~=dr then return B end
end
return s.S(a.hero)or 1
end
local function bS(aQ,e,cW,P)local dv,O=bx[aQ],{}local j=M((e-1)/12)for r,i in ipairs(dv)do if j>=(i[3]or 0)and j<=(i[4]or 9999)then O[#O+1]=r end end
for ag=1,cW do
local r=O[(a4(aQ*91,17,#O)+e*3+ag*1)%#O+1]local i=bM(e*11+aQ*5+ag,3)P[#P+1]={aQ,'T',r,i,bM(e*13+aQ*7+ag,9,i),1+a4(e*5+ag,aQ,8)}end
end
local function cc(e)local n=s.S(a.hero)or 1
local i={}local ap=a.Events
local aF=0
if ap then
for y,aG in ipairs(ap.list)do
if aF<2 then i[#i+1]={1,'E',aG.k,aG.cid or 0,aG.co or 0,aG.left};aF=aF+1 end
end
local al=p.plan
if al and al.day>(a.elapsed or 0)and aF<2 then i[#i+1]={1,'F',al.k,al.cid};aF=aF+1 end
end
bS(1,e,3-aF,i)local ax=a.Politics
local au=3
if ax then
if ax.mayorCid>0 then i[#i+1]={3,'H',1,ax.mayorCid,V(ax.approval[ax.mayorCid]or 55)};au=au-1
elseif ax.getFame(n)>=40 then i[#i+1]={3,'H',2,n,ax.getFame(n)};au=au-1
else i[#i+1]={3,'M',n,V(ax.approval[n]or(s.Cities()[n].support)or 56)};au=au-1 end
end
bS(3,e,au,i)bS(4,e,2,i)return i
end
local function cS(i,n,bf)local cw=d(false,'newspaper')local cn=a.Jobs and a.Jobs.findRegionalLeads(n,nil)or{}for r=1,S(5,#cn)do
local aA=cn[r]i[#i+1]={2,'J',aA.cid,aA.sample.title,aA.sample.weeklyPay,aA.count,aA.distKm}
aq.record(aA.cid,'jobs',aA.sample.title..' $'..aA.sample.weeklyPay..d(false,'/wk'),cw,true,bf)end
local dh,di=s.xy(a.hero)local bB,bC
for az,E in ipairs(s.Cities())do
if not E.ghost and aS.econState(E).id=='decline'then
local B,j=s.xy(E.cells[1]);local C=math.abs(B-dh)+math.abs(j-di)
if not bC or C<bC then bB,bC=az,C end
end
end
if bB then i[#i+1]={2,'D',bB}end
local b_=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if b_[1]then aq.record(b_[1].cid,'edu',d(false,'University open ($')..b_[1].crs.fee..')',cw,true,bf)end
end
function p.buy()local n,E,b=s.S(a.hero),s.city(a.hero),a.person
if not n or not E or E.ghost then return false,d(false,'There is no stand here.')end
local e=be()if bI(e)then p.view=e;return true end
if b.cash<1 then return false,d(false,'You need $1.')end
return x.tx(function()b.cash=b.cash-1
local T={n=e,a=cc(e),ad=(a4(7,3,#aR)+e)%#aR+1,c=n}cS(T.a,n,a.elapsed or 0)p.issues[#p.issues+1]=T
table.sort(p.issues,function(B,j)return B.n<j.n end)while#p.issues>cD do table.remove(p.issues,1)end
p.view=e
return true
end)end
local function bb(l)local at=s.Cities()local function aB(az)return at[az]and s.title(at[az])or'?'end
local function bK(az)return s.title(s.Countries()[az])end
local Y=l[2]if Y=='T'then
local T=bx[l[1]][l[3]]if not T then return'?',''end
local bp=at[l[4]]local bk=bp and bp.country or 1
local bQ=at[l[5]]and at[l[5]].country or bk
if bQ==bk and#s.Countries()>1 then bQ=bk%#s.Countries()+1 end
local dx={a=aB(l[4]),b=aB(l[5]),m=bp and aS.mayor(bp)or'?',n=tostring(l[6]),l=bK(bk),k=bK(bQ)}
local function ci(o)return(L(o):gsub('{(%a)}',dx))end
return ci(T[1]),ci(T[2])elseif Y=='E'or Y=='F'then
local c=a.Events.KINDS[l[3]]if not c then return'?',''end
local cy=(l[4]or 0)>0 and aB(l[4])or(l[5]or 0)>0 and bK(l[5])or'?'if Y=='E'then return L(c.t)..' · '..cy,L(c.e)..d(false,' Weeks to go: ')..l[6]..'.',(l[4]or 0)>0 and l[4]or nil end
return d(false,'Expected: ')..L(c.t)..' · '..cy,d(false,'Our man on the spot is sure it starts within weeks. ')..L(c.e),l[4]elseif Y=='J'then
return aB(l[3])..' · $'..l[5]..d(false,'/wk'),l[4]..d(false,'. Openings: ')..l[6]..d(false,', about ')..l[7]..d(false,' km away.'),l[3]
elseif Y=='D'then
return aB(l[3])..d(false,' is losing jobs'),d(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif Y=='M'then
local E=at[l[3]]local m=l[4]return d(false,'Mayor: ')..(E and aS.mayor(E)or'?'),aB(l[3])..d(false,': about ')..J(V(m/10),1,9)..d(false,' in 10 are satisfied. ')..(m>=60 and d(false,'Hard to unseat.')or m>=45 and d(false,'An election could go either way.')or d(false,'People are waiting for a challenger.'))
elseif Y=='H'then
local b=a.person
if l[3]==1 then
return d(false,'What they say of the mayor'),b.name..', '..aB(l[4])..d(false,': support ')..l[5]..d(false,' of 100. ')..(l[5]>=55 and d(false,'The editors offer careful praise.')or d(false,'The editors print angry letters.'))
end
return d(false,'The person everyone talks about'),b.name..d(false,' is on everyone\'s lips. ')..aB(l[4])..d(false,': will this be the next candidate for mayor?')
end
return'?',''end
local br={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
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
}local function dk(b)local n,E=s.S(a.hero),s.city(a.hero)local m={}if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return{prison=true},n end
m[({'winter','spring','summer','autumn'})[M(a.current()%12/3)+1]]=true
if not E or E.ghost then m.road=true;return m,nil end
m.town=true
if a.modernTown(n)then m.modern=true elseif E.class<=2 and a.year<1985 then m.old=true end
if a.year>=1958 and(m.modern or a.year>=1975)then m.tv=true end
if a.year>=1996 then m.net=true end
m[E.class>=3 and'city'or'small']=true
local ag=a.Jobs and a.Jobs.current
if ag and ag.cid==n and a.weekday()<=5 then m.job=true end
local aT=a.Items
if aT and(aT.lease and(aT.lease.cid==nil or aT.lease.cid==n)or aT.ownedHome[n])then m.home=true elseif not b.tent then m.street=true end
local v=bG(n)if v and(v.trust or 0)>=35 then m.friend=true end
if(b.illness or 0)>0 then m.ill=true end
if a.Biz and a.Biz.hasFirmIn and a.Biz.hasFirmIn(n)then m.firm=true end
if a.Politics and a.Politics.mayorCid==n then m.mayor=true end
if b.cash<5 then m.poor=true elseif b.cash>=400 then m.rich=true end
return m,n
end
function p.happen(b,Z,db)
local dy,n=dk(b)local r=db
if not r then
local aH={}for c,h in ipairs(br)do
local O=not(h[3].cash and h[3].cash<0 and b.cash<-h[3].cash)if(b.illness or 0)>=2 and(h[3].energy or 0)<0 then O=false end
for I in h[1]:gmatch('%a+')do if not dy[I]then O=false end end
for y,z in ipairs(p.recent)do if z==c then O=false end end
if O then
aH[#aH+1]=c
if h[1]~='town'then aH[#aH+1]=c end
end
end
if#aH==0 then return end
r=aH[D(#aH)]end
local h=br[r]p.recent[#p.recent+1]=r
if#p.recent>16 then table.remove(p.recent,1)end
local v=bG(n)local ag=a.Jobs and a.Jobs.current
local E=s.Cities()[n or 0]local aC=L(h[2]):gsub('{(%a)}',{f=v and v.name or'?',c=E and s.title(E)or'?',w=ag and ag.employer or d(false,'Work')})aC=aC..bA(b,h[3],n)a.log(d(false,'Incident'),aC)
if Z then Z.diary=aC end
return aC
end
local function cX(b,Z)if not b.alive then return end
local e=co(0)if e~=p.mon then
if p.mon==0 then p.rng=((a.seed or 1)*31+(b.birthY or 1900)*7+(b.startCid or 1))%99991+7 end
p.mon=e
if not p.plan and not a.noEvents and D(2)==1 then
local cm={'fair','building','fair','flood','epidemic'}local w=D(3)>1 and s.S(a.hero)or bM(e,21)if s.Cities()[w]and not s.Cities()[w].ghost then p.plan={k=cm[D(#cm)],cid=w,day=(a.elapsed or 0)+12+D(14)}end
end
end
p.gap=p.gap-1
if p.gap<=0 and D(4)==1 then p.gap=3;p.happen(b,Z)end
end
local function dE(b,Z)local al,ap=p.plan,a.Events
if not al or not ap or not b.alive or(a.elapsed or 0)<al.day or ap.pending then return end
p.plan=nil
if a.noEvents or s.Cities()[al.cid].ghost then return end
for y,aG in ipairs(ap.list)do if aG.k==al.k and aG.cid==al.cid then return end end
ap.spawn(al.k,al.cid)if ap.pending and Z then Z.stopReason=ap.title(ap.pending)..'.'end
end
local function c5()local n=s.S(a.hero)local e=be()local T=bI(p.view or e)
local cb=a.go(n and'place'or'map')if not T then
p.view=nil
a.header(cr(),d(false,'Comes out once a month'))a.tabCount=nil
a.bold(16,166,a1(e),448,26)local j=210
if n then
j=a.wrap(d(false,'On the front page: ')..'«'..bb(cc(e)[1])..'».',j,444,26)+10
j=a.wrap(d(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),j,444,26)+16
a.btn(8,j,464,66,d(false,'Buy this issue for $1'),function()local O,K=p.buy();a.err=not O and K or nil;a.filter=1
end)j=j+80
else j=a.wrap(d(false,'No papers are sold out here.'),j,444,26)+10 end
if#p.issues>0 then
a.btn(8,j,464,58,d(false,'Reread the last issue'),function()p.view=p.issues[#p.issues].n;a.filter=1 end)end
a.bottom(cb)return
end
a.header(cr(),a1(T.n))a.tabs({d(false,'World'),d(false,'Jobs'),d(false,'Politics'),d(false,'Oddities')})
local j=214
for y,l in ipairs(T.a)do
if l[1]==a.filter then
local dA,cU,aP=bb(l)a.bold(16,j,dA,448,20)j=a.wrap(cU,j+28,aP and aP~=n and 310 or 444,23,4)if aP and aP~=n and s.Cities()[aP]then
a.btn(340,j-48,132,46,d(false,'Route'),function()a.sel=s.Cities()[aP].cells[1];a.screen='trip'end)
end
j=j+8;a.line(14,j,466,j);j=j+10
end
end
if a.filter==4 then
local ae=aR[T.ad]a.bold(16,j,d(false,'Small ad'),448,18)j=a.wrap(L(ae[1]),j+26,444,23)+6
if T.done then a.text(16,j,d(false,'You have already answered.'),448,18)elseif T.n~=e or not n then a.text(16,j,d(false,'This ad is out of date.'),448,18)
else
a.btn(8,j,464,58,L(ae[2]),function()local b=a.person
if b.energy<ae[4]+5 then a.err=d(false,'Not enough energy.');return end
if(ae[5].cash or 0)<0 and b.cash<-ae[5].cash then a.err=d(false,'Not enough money.');return end
x.tx(function()
if not a.Week.spend(ae[3])then return false end
b.energy=b.energy-ae[4];T.done=true
local a_=not ae[7]or D(100)<=60
local G=a_ and ae[5]or{cash=(ae[5].cash or 0)<0 and ae[5].cash or nil}local m=(ae[6]and L(a_ and ae[6]or ae[7])or d(false,'Done.'))..bA(b,G,n)
a.log(d(false,'Small ad'),L(ae[1])..' '..m)a.err=m
end)end)end
elseif a.filter==2 and j<230 then a.wrap(d(false,'Nobody is hiring now.'),j,444,26)end
local Q
for r,B in ipairs(p.issues)do if B==T then Q=r end end
if Q>1 then a.btn(8,704,228,46,'‹ '..a1(p.issues[Q-1].n),function()p.view=p.issues[Q-1].n end)end
if Q<#p.issues then a.btn(244,704,228,46,a1(p.issues[Q+1].n)..' ›',function()p.view=p.issues[Q+1].n end)elseif T.n<e and n then a.btn(244,704,228,46,d(false,'New issue ›'),function()p.view=e end)end
a.bottom(cb)
end
function p.fresh()return s.S(a.hero)~=nil and not bI(be())end
p.monthName,p.headline=a1,function(T)return(bb(T.a[1]))end
p.DAILY,p.POOLS,p.ADS,p.article,p.current=br,bx,aR,bb,be
a.Press=p
local function am()p.issues,p.view,p.mon,p.plan,p.gap,p.recent={},nil,0,nil,3,{}end
p.fx=bA
x.reg('press',{reset=am,day_step=cX,week_end=dE,extra=function()return{i=p.issues,m=p.mon,p=p.plan,g=p.gap,r=p.recent,s=p.rng}end,
setExtra=function(B)am()p.issues,p.mon,p.plan,p.gap,p.recent=B.i or{},B.m or 0,B.p,B.g or 3,B.r or{}p.rng=B.s or p.rng
for r=#p.issues,1,-1 do local T=p.issues[r];if type(T)~='table'or not T.a or not aR[T.ad or 0]then table.remove(p.issues,r)end end
end,screens={press=c5},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,aq,F=a.World,a.Know,a.Hero
local g={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}a.Scene=g
function g.dice(e)g.rng=(g.rng*16807+13)%100019
return 1+M(g.rng/7)%e
end
local D=g.dice
local function L(o)return o and d(o[1],o[2])or''end
local aU={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function g.cases(ar,an)
local e=ar:match('^%S+')or ar
if not a.ru or aU[e]then return aU[e]or e,aU[e]or e end
local m=e:match('^(.*)а$')if m then
local dd=not(m:match('г$')or m:match('к$')or m:match('х$')or m:match('ж$')or m:match('ш$')or m:match('ч$')or m:match('щ$'))return m..(dd and'ы'or'и'),m..'у'
end
m=e:match('^(.*)я$')if m then return m..'и',m..'ю'end
if an then return e,e end
m=e:match('^(.*)й$')or e:match('^(.*)ь$')if m then return m..'я',m..'я'end
return e..'а',e..'а'end
function g.say(o,i)i=i or{}local E=s.Cities()[i.c or s.S(a.hero)or 0]local bH,cR=g.cases(tostring(i.n or''),i.f)
local function a3(B)B=tostring(B or''):gsub('%%','%%%%');return B end
local m=L(o):gsub('{n}',a3(i.n)):gsub('{g}',a3(bH)):gsub('{v}',a3(cR)):gsub('{c}',E and a3(s.title(E))or'?'):gsub('{m}',a3(i.m)):gsub('{%$(%d+)}',function(e)return a.dollars(a.Politics.big(i.c or s.S(a.hero)or 1,tonumber(e)))end)
for y,c in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do m=m:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(af)return af..a.lower(c)end)end
m=m:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(m:gsub('<([^<>|]*)|([^<>|]*)>',a.person and a.person.sex==2 and'%2'or'%1'))
end
function g.add(cZ)for c,C in pairs(cZ)do g.defs[c]=C end end
function g.push(c,i)local C=g.defs[c]if not C or(a.noEvents and not C.must)then return false end
if a.jailed and a.jailed()and not C.jail and not C.must then return false end
for y,l in ipairs(g.q)do if l.k==c then return false end end
g.q[#g.q+1]={k=c,a=i or{}}a.dirty=true
return true
end
function g.fx(b,G,i)local P=a.Press and a.Press.fx(b,G,s.S(a.hero))or''for c,ay in pairs(g.ext)do
if G[c]then local m=ay(b,G[c],i);if m then P=P..' '..m end end
end
return P
end
g.ext.tr=function(y,o,i)
for y,w in ipairs(aq.contacts)do
if w.name==i.n then
w.trust=J((w.trust or 14)+o,0,100)return w.name..d(false,': trust ')..(o>0 and'+'or'')..o..'.'end
end
end
g.ext.fame=function(y,o)local w=s.S(a.hero);if w and a.Politics then a.Politics.addFame(w,o);return d(false,'Fame ')..(o>0 and'+'or'')..o..'.'end end
g.ext.rec=function(b)b.hasRec=true;return d(false,'You have a recommendation.')end
function g.options(l)local C=g.defs[l.k]return type(C.o)=='function'and C.o(a.person,l.a)or C.o
end
function g.choose(r)local l,b=g.q[1],a.person
if not l or l.r then return false end
local ak=g.options(l)[r]if not ak then return false end
local G=ak[2]if type(G)=='table'and(G.cash or 0)<0 and b.cash<-G.cash then
a.err=d(false,'Not enough money: ')..a.dollars(-G.cash);return false
end
return x.tx(function()local bq=''if type(G)=='function'then
local z=G(b,l.a)if z==false then return false end
bq=type(z)=='string'and z or''elseif G then bq=g.fx(b,G,l.a)end
local C=g.defs[l.k]local bm=ak[3]and g.say(ak[3],l.a)or''if a.Odds then a.Odds.xp(1)end
l.r=bm..(bm~=''and bq~=''and'\n'or'')..bq
if l.r==''then l.r=d(false,'So it was done.')end
if not C.quiet then a.log(g.say(C.t,l.a),g.say(ak[1],l.a)..(bm~=''and'. '..bm or'.'))end
return true
end)end
function g.close()x.tx(function()table.remove(g.q,1)end)
if g.q[1]then a.screen='scene';return end
local z=a.Week and a.Week.lastReport
a.screen=z and not z.seen and'week_report'or(s.S(a.hero)and'place'or'map')local ay=g.after;g.after=nil;if ay then ay()end
end
local function c6()local l=g.q[1]if not l or not g.defs[l.k]then g.q={};a.screen=s.S(a.hero)and'place'or'map';return end
local C=g.defs[l.k]a.header(g.say(C.t,l.a))local a9=l.a.n and l.a.n~=''and not C.thing and type(l.a.n)=='string'and l.a.f~=nil
local bi=a9 and l.a.k and a.Family and a.Family.kids[l.a.k]local function ch(cp)a.card(8,68,116,124)if type(bi)=='table'and bi.n==l.a.n then a.Face.draw(13,74,1.06,a.Face.kid(bi),a.Family.kidAge(bi),cp)else a.Face.who(13,74,1.06,{name=l.a.n,cid=l.a.c,fem=l.a.f and true or false},cp)end
end
if l.r then
local j=a9 and A(204,a.wrapAt(l.r,136,76,332,27))+24 or a.wrap(l.r,100,444,30)+24
if a9 then ch(1)end
a.btn(8,A(j,300),464,70,d(false,'Go on'),g.close)return
end
local j=a9 and A(200,a.wrapAt(g.say(C.x,l.a),136,76,332,27))or a.wrap(g.say(C.x,l.a),92,444,29)
if a9 then ch()end
if C.more then local K=C.more[(a.year+#l.k)%#C.more+1];j=a.wrap(g.say(K,l.a),j+8,444,27)end
j=j+20
for r,ak in ipairs(g.options(l))do
a.btn(8,j,464,66,g.say(ak[1],l.a),function()g.choose(r)end)j=j+75
end
end
local bs={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}g.add({newyear={t={false,'New Year'},x={false,'{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
more={{false,'The town hall clock struck thirteen. Nobody objected.'},{false,'The snow came exactly at midnight, as if ordered.'},{false,'The children wished for a holiday until spring. So did the adults.'}},
o={{{false,'Set a table for the neighbours · $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{false,'There were not enough chairs, so people sat on crates. They left by noon.'}},
{{false,'Keep it quiet and look back'},{stress=-14,mood=5},{false,'You wrote down three things that went well. There were four.'}},{{false,'Deliver presents for pay'},{cash=7,energy=-18,mood=4},{false,'Twenty-six doors and twenty-six glasses of fruit punch.'}}}},
thaw={t={false,'Farewell to winter'},x={false,'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
more={{false,'The straw figure looks like the mayor. By chance, they say.'},{false,'The river ice cracked like a cannon and everyone cheered.'}},
o={{{false,'Climb the pole for the boots'},function(b,i)local O=D(10)<=(b.stats[1]+b.stats[5]+1)/2
return g.fx(b,O and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},i)..(O and d(false,' The boots are yours! Too big, so you sold them at once.')or d(false,' You were a hand short of the boots. At least everyone saw.'))end},
{{false,'Eat pancakes while they last'},{satiety=40,mood=8},{false,'You lost count after seven.'}},{{false,'Make peace with people'},{trust=10,stress=-8},{false,'On this day people hurry to apologise first. You were in time.'}}}},
labour={t={false,'Labour Day'},x={false,'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
more={{false,'An old worker tells how they won the free Sunday. There used to be none.'},{false,'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'}},
o={{{false,'March in the front row'},{fame=6,mood=8,energy=-8},{false,'A photographer took your picture. You blinked.'}},{{false,'Plant trees with the neighbours'},{trust=8,energy=-12,mood=8,craft={8,2}},{false,'Ten lime trees. There will be shade for the grandchildren.'}},
{{false,'Sleep through it'},{energy=25,stress=-8},{false,'The best tribute to labour there is.'}}}},fires={t={false,'Night of bonfires'},x={false,'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
more={{false,'They say a fern flower brings riches. People mostly find nettles.'},{false,'Mist lies on the water, and voices from the other bank sound like yours.'}},
o={{{false,'Jump over the fire'},{mood=16,stress=-10,trust=5,energy=-6},{false,'Your sole smoked a little, but the flight was beautiful.'}},{{false,'Gather healing herbs'},{meds=1,health=3,energy=-8},{false,'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'}},
{{false,'Look for the fern flower'},function(b,i)local a_=D(12)==1
return g.fx(b,a_ and{cash=25,mood=10}or{mood=5,energy=-8},i)..(a_ and d(false,' There was a purse under the fern. Nobody knows whose.')or d(false,' No flower. But you saw the sun come up.'))end}}},
fair={t={false,'Harvest fair'},x={false,'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
more={{false,'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'},{false,'A strongman lifts an anvil and asks people not to tell his mother.'}},
o={{{false,'Stock up for winter · $8'},{cash=-8,rations=5,mood=4},{false,'Flour, bacon, dried apples. The seller added a handful of nuts.'}},{{false,'Sell your own craft'},function(b,i)
local aa=0
for y,o in pairs(b.crafts or{})do aa=A(aa,o)end
local e=3+M(aa/5)+D(4)return g.fx(b,{cash=e,energy=-16,fame=3},i)..d(false,' By evening the stall was empty.')end},{{false,'Bet $5 on the piglet race'},function(b,i)
if b.cash<5 then a.err=d(false,'You need $5.');return false end
local cz=D(5)<=2
return g.fx(b,{cash=cz and 8 or-5,mood=8},i)..(cz and d(false,' Yours came first. The others stopped to eat.')or d(false,' Yours ran to the trough and considered the job done.'))end}}},
memory={t={false,'Remembrance Day'},x={false,'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
more={{false,'One name was read twice: the grandson came late and had not heard.'},{false,'The wind put out all the candles but one. They lit the rest from it.'}},
o={{{false,'Read names with the others'},{trust=6,stress=-6,fame=3},{false,'The last name was the same as yours. You read it louder.'}},{{false,'Remember your own'},{stress=-10,mood=4},{false,'You stood in silence for a long time. It did not get easier, but steadier.'}},
{{false,'Give $5 to the widows'},{cash=-5,fame=8,mood=8},{false,'The box was made by a carpenter to whom nobody came back.'}}}},})function g.nextHoliday()local K,C=a.current(),a.day
for y,h in ipairs(bs)do if h[1]>K or(h[1]==K and h[2]>C)then return L(h[4])..', '..string.format('%02d.%02d',h[2],h[1])end end
return L(bs[1][4])..', 01.01'end
local aW={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}g.WORK=aW
function g.workNow(K)local P={}
K=K or a.current()local n=a.World.S(a.hero)local dn=n and a.modernTown(n)for r,I in ipairs(aW)do
if dn and(I[3][2]=='Cutting river ice'or I[3][2]=='Wood and coal round the yards')then
elseif(I[1]<=I[2]and K>=I[1]and K<=I[2])or(I[1]>I[2]and(K>=I[1]or K<=I[2]))then P[#P+1]=r end
end
return P
end
local cK={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function g.playWork(r)local I,b,c=aW[r],a.person,cK[r]if not c or not a.Gigs then return g.doWork(r)end
if g.workDay==a.elapsed or b.energy<I[5]+5 then return g.doWork(r)end
if a.Hands.cur and not a.Hands.cur.stars then a.screen='hands';return false end
if not a.Week.spend(I[4]*60)then return false end
return x.tx(function()g.workDay=a.elapsed
a.Gigs.NAMES.season,a.Gigs.ENDS.season=I[3],function(w,aw,dc)g.doWork(dc.w,aw);return g.workMsg end
return a.Hands.gig(c,{id='season',w=r,lv=1+r%2,back='season_work'})end)end
function g.doWork(r,aw)local I,b=aW[r],a.person
if not aw and g.workDay==a.elapsed then a.err=d(false,'Enough seasonal work for today.');return false end
if not aw and b.energy<I[5]+5 then a.err=d(false,'Not enough energy. Get some sleep.');return false end
if not aw and not a.Week.spend(I[4]*60)then return false end
return x.tx(function()g.workDay=a.elapsed
b.energy=A(0,b.energy-I[5])
local G,aC=I[6],I[7]if G=='fish'then
local e=aw or D(4)-1
G={rations=e>0 and e or nil,stress=-10,mood=e>0 and 5 or 2}aC=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[e]end
if aw and aw~=1 and G.cash then local k={};for i,af in pairs(G)do k[i]=af end;k.cash=A(1,V(G.cash*({0.5,1,1.3,1.7})[aw+1]));G=k end
local m=L(aC)..' '..g.fx(b,G,{})if I[8]and D(100)<=I[8]then m=m..d(false,' You got hurt: ')..g.fx(b,{health=-7},{})end
b.satiety=A(0,b.satiety-I[4]*2)g.workMsg=m
return true
end)end
local b6={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function c8()if not s.S(a.hero)then a.screen='map';return end
local au=a.Week.minutesLeft()a.header(d(false,'Seasonal work'),L(b6[a.season]or b6[1])..d(false,' · free ')..A(0,M(au/60))..d(false,' h'))local j=a.wrap(g.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for y,r in ipairs(g.workNow())do
local I=aW[r]a.card(8,j,464,62,function()g.playWork(r)end)a.bold(18,j+7,L(I[3]),440,20)local bl=type(I[6])=='table'and((I[6].cash and' · $'..I[6].cash or'')..(I[6].rations and d(false,' · rations +')..I[6].rations or''))or d(false,' · a catch')
a.text(18,j+34,I[4]..d(false,' h · energy -')..I[5]..bl..(I[8]and d(false,' · risky')or''),440,17)j=j+69
end
a.text(16,j+6,d(false,'Next holiday: ')..g.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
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
}g.VIL=bz
local function b1(N)return(a.seed%97+N.cid*5+N.slot)%#bz+1 end
g.vilOf=b1
for r,o in ipairs(bz)do
g.defs['v'..r..'a']={t=o[1],x=o[2],o=o[3]}g.defs['v'..r..'b']={t=o[1],x=o[4],o=o[5]}end
g.add({quarrel={t={false,'A quarrel'},x={false,'{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
more={{false,'It seems to be about a shovel you supposedly never returned.'},{false,'They say you laughed at {his|her} hat. The hat is indeed funny.'},{false,'The root of it is a birthday that you forgot.'}},
o={{{false,'Explain at once'},function(b,i)local O=D(10)<=4+M((b.stats[5]or 5)/2);if not O then g.cold(i)end;return g.fx(b,O and{tr=4,stress=2}or{tr=-12,stress=5},i)..(O and d(false,' You laughed and shook hands.')or d(false,' It only got worse, one word after another.'))end},
{{false,'Pay back in kind'},function(b,i)g.cold(i);return g.fx(b,{tr=-20,stress=-3,mood=-4},i)end,{false,'A lot was said, and said well. Now it is quiet.'}},{{false,'Let it cool down'},function(b,i)g.cold(i);return g.fx(b,{tr=-7},i)end,{false,'Sometimes time is a friend too, though a slow one.'}}}},
peace={t={false,'Making up'},x={false,'{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
o={{{false,'Sit down and take an apple'},{tr=20,mood=10,stress=-10,satiety=5},{false,'The apples were sour. You ate them all.'}},{{false,'Accept, but remember'},{tr=8,stress=-3},{false,'A thin peace, but without splinters.'}}}},
})function g.cold(i)local m=i.key and g.vil[i.key];if m then m.q=a.elapsed or 0 end end
local function dB()local n,H=s.S(a.hero),a.elapsed or 0
if not n or not a.Social or H<g.vnext or a.noEvents then return end
local a2=a.Social.townPeople(n)
if#a2==0 then return end
local aI=D(#a2)for r=1,#a2 do
local N=a2[(aI+r)%#a2+1]local bJ=n..':'..N.slot
local m=g.vil[bJ]or{s=0}local i={n=N.name,f=N.fem,c=n,key=bJ}local aK
if m.q then aK=H-m.q>=21 and'peace'or nil;if aK then m.q=nil end
elseif m.s==0 and N.trust>=30 then aK='v'..b1(N)..'a';m.s=1
elseif m.s==1 and N.trust>=60 then aK='v'..b1(N)..'b';m.s=2
elseif m.s>=1 and N.trust>=45 and D(16)==1 then aK='quarrel'end
if aK and g.push(aK,i)then g.vil[bJ]=m;g.vnext=H+14+D(14);return end
end
end
local function am()g.q,g.done,g.vil,g.vnext,g.workDay,g.workMsg={},{},{},20,-1,nil
g.rng=1+(a.seed or 1)%99991
end
x.reg('scenes',{reset=am,day_step=function(b)g.workMsg=nil
if not s.S(a.hero)or(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then return end
local C,K=a.future(1)for y,h in ipairs(bs)do if h[1]==K and h[2]==C then g.push(h[3],{c=s.S(a.hero)})end end
end,week_end=function(b)if b.alive and(a.EduLaw and a.EduLaw.prisonDays or 0)<=0 then dB()end end,extra=function()return{q=g.q,v=g.vil,n=g.vnext,w=g.workDay,r=g.rng}end,
setExtra=function(B)am()g.q,g.vil,g.vnext,g.workDay,g.rng=B.q or{},B.v or{},B.n or(a.elapsed or 0)+7,B.w or-1,B.r or g.rng
for r=#g.q,1,-1 do local l=g.q[r];if type(l)~='table'or not g.defs[l.k or'']then table.remove(g.q,r)elseif not l.a then l.a={}end end
end,screens={scene=c6,season_work=c8},})
end
do
local a=x.V
local M,S,A,V,J,aX=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp,x.math.abs
local d=a.L
local s,F,g=a.World,a.Hero,a.Scene
local D=g.dice
local function L(o)return d(o[1],o[2])end
local function H()return a.elapsed or 0 end
local t={}a.Odds=t
local u
local function bd()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
u=bd()function t.get()return u end
local function aO()local b=a.person;if b and b.name then local I=(b.birthY or 0)*400+(b.m or 1)*31+(b.day or 1);if u.w and u.w~=I then u=bd()end;u.w=I end;if not u.b and b and b.stats then u.b={};for c=1,6 do u.b[c]=b.stats[c]or 5 end end;return u.b or{5,5,5,5,5,5}end
function t.s(c)local b=a.person
local e=b and b.stats and b.stats[c]or 5
if not b then return e end
if c~=5 and(b.energy or 50)<20 then e=e-1 end
if c<=3 and((b.illness or 0)>=2 or b.inj)then e=e-2 elseif(b.illness or 0)==1 and c<=2 then e=e-1 end
if c<=2 and(b.satiety or 50)<15 then e=e-1 end
if(c==4 or c==6)and(b.stress or 0)>=80 then e=e-1 end
return J(e,1,10)end
local bw={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}t.PERK=bw
function t.has(az)return u.k[az]==true end
function t.level()aO();return u.l,u.x,40+u.l*30,u.f end
function t.xp(e)if not a.person or not a.person.alive then return end
aO();u.x=u.x+A(0,V(e))while u.l<18 and u.x>=40+u.l*30 do
u.x=u.x-(40+u.l*30);u.l=u.l+1;u.f=u.f+1
local m=d(false,'Level ')..u.l..d(false,'! You may learn a new skill: Affairs, Development.')a.log(d(false,'Experience'),m);t.said=m;u.up=1
end
end
function t.canLearn(k)if u.k[k[1]]then return false,d(false,'Already learned.')end
if(a.person.stats[k[2]]or 0)<k[3]then return false,d(false,'Needed: ')..a.lower(F.statNames()[k[2]])..' '..k[3]..'.'end
if u.f<1 then return false,d(false,'No skill points. A new level gives one.')end
return true
end
function t.learn(k)local O,K=t.canLearn(k);if not O then a.err=K;return false end
return x.tx(function()u.k[k[1]]=true;u.f=u.f-1;u.up=nil;a.log(d(false,'Experience'),d(false,'A new skill: ')..L(k[4])..'.');return true end)end
local cH={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function t.nick()local b,aa=a.person,1
for c=2,6 do if b.stats[c]>b.stats[aa]then aa=c end end
local ao=a.Street and a.Street.get()or{};local cL=a.Ring and a.Ring.get()or{}if(cL.w or 0)>=8 then return d(false,'The fighter')elseif(ao.rep or 0)>=50 then return d(false,'Terror of the streets')elseif(ao.jobs or 0)>=12 then return d(false,'The shadow')end
return L(cH[aa])end
local bv={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function aE(_,a6,dl,de)local e,as=_,{}for y,z in ipairs(a6)do
local o,ar=z[1],z[2]if z.k then o,ar=(t.s(z.k)-5)*z.w,bv[z.k]end
o=V(o);e=e+o
if o~=0 then as[#as+1]={o,ar,#as}end
end
table.sort(as,function(i,af)if aX(i[1])==aX(af[1])then return i[3]<af[3]end;return aX(i[1])>aX(af[1])end)return V(J(e,dl or 3,de or 92)),as
end
t.calc=aE
function t.why(as,e)local E={}for c=1,S(e or 3,#as)do E[#E+1]=L(as[c][2])..(as[c][1]>0 and' +'or' -')..aX(as[c][1])end
return table.concat(E,', ')end
local function aZ(n)return a.Politics and a.Politics.getFame(n)or 0 end
t.fame=aZ
function t.fameWord(n)local e=aZ(n)return e>=50 and d(false,'you are loved here')or e>=15 and d(false,'people speak well of you')or e>-15 and d(false,'hardly anybody knows you')or e>-50 and d(false,'people speak ill of you')or d(false,'you are feared here')
end
function t.caught(n,_)local b,E=a.person,s.Cities()[n or 0]local ao=a.Street and a.Street.get()or{cop={},heat={},rep=0}local dg=a.Street and a.Street.heat(n)or 0
local v=aZ(n)return aE(_,{{((E and E.d and E.d.safe or 5)-5)*4,{false,'order in the town'}},
{dg/4,{false,'you are wanted'}},{ao.cop[n or 0]and-18 or 0,{false,'the station is bought'}},{v<0 and-v/6 or-v/10,v<0 and{false,'a bad name'}or{false,'a good name'}},{-F.craftLevel(b,24)/8,{false,'drill'}},{-(ao.jobs or 0)/4>-8 and-(ao.jobs or 0)/4 or-8,{false,'experience'}},
{t.has('trace')and-10 or 0,{false,'no traces'}},{(F.trait(b,'scar')and 5 or 0)+(F.trait(b,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function t.talk(n,_,dz)local b=a.person;local v=aZ(n)
return aE(_,{{k=5,w=5},{k=4,w=1},{v/4,v<0 and{false,'a bad name'}or{false,'a good name'}},{t.has('charm')and 10 or 0,{false,'life of the party'}},{(dz or 0)/3,{false,'trust'}},{a.Items and a.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{F.trait(b,'scar')and-4 or 0,{false,'the scar'}},{F.trait(b,'record')and-4 or 0,{false,'a record'}},},3,95)end
function t.scare(n,_)local b=a.person;local v=aZ(n)return aE(_,{{k=1,w=4},{k=5,w=2},{-v/3,v<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(a.Street and a.Street.get().rep or 0)/3,{false,'a street name'}},{F.craftLevel(b,24)/8,{false,'drill'}},{F.trait(b,'scar')and 6 or 0,{false,'the scar'}},{t.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function t.fight(_,dq)
local b=a.person
return aE(_,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{F.craftLevel(b,24)/4,{false,'drill'}},{b.inj and-15 or 0,{false,'an injury'}},dq},4,94)end
function t.run(_)return aE(_,{{k=3,w=4},{k=2,w=4},{a.Maim and(a.Maim.has(a.person,'blind')and-40 or a.Maim.has(a.person,'leg')and-25)or 0,{false,'a lasting injury'}},{F.trait(a.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function t.sneak(_)return aE(_,{{k=3,w=5},{k=6,w=3},{t.has('soft')and 12 or 0,{false,'a soft step'}},{F.trait(a.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function t.prey()local b=a.person
return V(J(100-(t.s(5)-5)*9-(t.s(1)-5)*6-(t.s(6)-5)*4-F.craftLevel(b,24)/3-(a.Street and a.Street.get().rep or 0)/2+(F.age(b)>=60 and 20 or 0),20,190)*(t.has('sense')and 0.6 or 1))
end
function t.hit(e)return D(100)<=e end
local cC=3
function t.cap(c)local ai=F.age(a.person)local e=S(10,aO()[c]+cC)if c<=3 then e=e-A(0,M((ai-42)/8))elseif c==6 then e=e-A(0,M((ai-55)/10))end
return A(2,e)end
local function bZ(c,W,e)a.log(e>W and d(false,'Growth')or d(false,'The years'),F.statNames()[c]..': '..W..' → '..e..'.')end
function t.grow(c,bT)local b=a.person
if not b or not b.stats then return false end
local W=b.stats[c];u.d[c]=H()if W>=t.cap(c)then u.p[c]=S(u.p[c],60);return false end
u.p[c]=u.p[c]+A(1,V(bT))if u.p[c]>=100 then u.p[c]=0;b.stats[c]=W+1;bZ(c,W,W+1);return true end
return false
end
function t.sink(c,bT)local b=a.person
local W=b.stats[c]u.p[c]=u.p[c]-bT
if u.p[c]<0 then
if W>2 then u.p[c]=70;b.stats[c]=W-1;bZ(c,W,W-1);return true end
u.p[c]=0
end
return false
end
function t.step(c)local b=a.person
local ai=F.age(b)
local e=(12-b.stats[c])*0.9
if c<=3 then e=e*(ai<30 and 1.2 or ai<45 and 1 or ai<60 and 0.65 or 0.4)end
if(b.illness or 0)>0 or b.inj then e=e*0.4 end
return A(1,V(e))end
local ba={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function t.train(c)local b=a.person
if u.t==H()then a.err=d(false,'Enough for today: one grows while asleep.');return false end
if b.inj and c<=3 then a.err=d(false,'Heal the injury first.');return false end
if b.energy<ba[c][3]+10 then a.err=d(false,'No strength. Get some sleep.');return false end
if b.stats[c]>=t.cap(c)then a.err=d(false,'This is your ceiling. From here one only keeps in shape.');u.d[c]=H()end
if not a.Week.spend(60)then return false end
return x.tx(function()u.t=H();b.energy=b.energy-ba[c][3]local e=t.step(c)if c==4 then u.bk=u.bk+1 end
if c<=2 then b.satiety=A(0,b.satiety-5)end
t.xp(3);t.said=L(ba[c][2])..(t.grow(c,e)and' '..F.statNames()[c]..d(false,' is up!')or'')
return true
end)end
function t.read(e)u.bk=u.bk+(e or 1)end
function t.knows()local b=a.person
local e=A(t.s(4)*10+(t.has('trade')and 15 or 0),t.s(4)*6+S(40,u.bk*2),F.craftLevel(b,9)*2+30,F.craftLevel(b,11)*2+30)return e>=70 and A(5,45-V((e-70)*0.8))or nil
end
function t.guess(e,bV)local l=t.knows()if not l then return nil end
local a0=e*(100+(a.roll(bV or 1,977,2*l+1)-l-1)/2)/100
local z=a0>=400 and 50 or a0>=80 and 10 or a0>=20 and 5 or 1
return A(1,V(a0*(100-l/2)/100/z)*z),A(2,V(a0*(100+l/2)/100/z)*z)
end
function t.birthday(b)local ai=b.age or F.age(b);aO()local function U(c,aI,c9)if ai>=aI and(ai-aI)%c9==0 then
if H()-(u.d[c]or 0)<60 and D(2)==1 then a.log(d(false,'The years'),F.statNames()[c]..d(false,': the years gave way to exercise.'));return end
if b.stats[c]>2 then local W=b.stats[c];b.stats[c]=W-1;bZ(c,W,W-1)end
end
end
U(1,46,4);U(2,48,4);U(3,50,5);U(6,58,6);U(4,74,6)end
local function a8(b)if not b.alive or not b.stats then return end
aO()if(b.illness or 0)>=2 then t.sink(1,12);t.sink(2,18)end
for y,l in ipairs(b.ail or{})do if(l.s or 1)>=2 then t.sink(2,6);t.sink(1,4);break end end
if b.satiety<12 then t.sink(1,8)end
for c=1,6 do if b.stats[c]>aO()[c]and H()-(u.d[c]or 0)>(c<=3 and 70 or 180)then t.sink(c,c<=3 and 5 or 2)end end
end
local cP={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function c7(j)local b=a.person
local bN=F.statNames()for c=1,6 do
a.card(8,j,464,70)a.bold(18,j+5,bN[c]..' '..b.stats[c],190,19)a.text(206,j+7,b.stats[c]>=t.cap(c)and d(false,'the ceiling')or d(false,'ceiling ')..t.cap(c),90,16)a.text(300,j+7,L(ba[c][1]),166,15,true)
a.box(18,j+32,270,12);a.ink(20,j+34,M(266*J(u.p[c],0,100)/100),8)a.text(18,j+48,L(cP[c]),272,14)a.btn(300,j+28,166,39,b.stats[c]>=t.cap(c)and d(false,'Keep fit')or'+'..t.step(c)..'%',function()t.train(c)end)j=j+72
end
a.wrap(t.said or d(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),j+2,444,20,2)
end
local function c4(j)local b,bN=a.person,F.statNames()local i,af=a.pager(610,#bw,6)for c=i,af do
local k=bw[c];local bP=u.k[k[1]]a.card(8,j,464,62,function()t.learn(k)end)if bP then a.box(11,j+3,458,56);a.box(12,j+4,456,54)end
a.bold(20,j+7,(bP and'● 'or'○ ')..L(k[4]),270,20)
a.text(296,j+9,bP and d(false,'learned')or bN[k[2]]..' '..b.stats[k[2]]..'/'..k[3],168,16)a.text(20,j+35,L(k[5]),440,16)j=j+66
end
end
local function c_()local b=a.person;local dj,B,bO,bF=t.level()a.header(d(false,'Development'),t.nick()..d(false,' · level ')..dj..d(false,' · experience ')..B..d(false,' of ')..bO)
a.box(16,72,448,14);a.ink(18,74,M(444*S(B,bO)/bO),10)a.wrap(d(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..bF..'.',94,444,21,2)
a.tabs({d(false,'Training'),bF>0 and d(false,'Skills: ')..'+'..bF or d(false,'Skills')})if a.filter==1 then c7(208)else c4(208)end
a.bottom(a.back)end
x.reg('odds',{reset=function()u=bd();t.said=nil end,week_end=a8,
extra=function()return u end,setExtra=function(B)u=bd();for c,o in pairs(B or{})do u[c]=o end end,deal_cards=function(aY)aY[#aY+1]={d(false,'Development: level ')..t.level()..(u.f>0 and d(false,' · a new skill!')or''),function()t.said=nil;a.open('train',u.f>0 and 2 or 1)end}end,
screens={train=c_},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,aS,aq,F,X,g=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not g then return end
local D,cs=g.dice,g.say
local f={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=f
local cE={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local cB={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function L(o)return d(o[1],o[2])end
local function H()return a.elapsed or 0 end
function f.kidAge(c)return M((H()-c.b)/365)end
local function aM(B)return a.year-B.by end
local function bX(ar,an)local m=ar:match('%S+$')or''if a.ru then
local _=m:gsub('а$','')
if _:match('ов$')or _:match('ев$')or _:match('ёв$')or _:match('ин$')then m=an and _..'а'or _ end
local b8=m:match('^(.*)ский$')or m:match('^(.*)ская$')if b8 then m=b8..(an and'ская'or'ский')end
end
return m
end
f.surname=bX
local function bh()local b=a.person;return b.housing~='none'and b.homeCid==s.S(a.hero)and s.S(a.hero)or nil end
function f.together()return f.p and f.p.st>=2 and f.p.cid==s.S(a.hero)end
local function a7()local P={};for y,c in ipairs(f.kids)do if not c.away then P[#P+1]=c end end;return P end
f.atHome=a7
g.ext.love=function(y,o)if f.p then f.p.love=J(f.p.love+o,0,100);return d(false,'Closeness ')..(o>0 and'+'or'')..o..'.'end end
g.ext.bond=function(y,o,i)local c=f.kids[i.k or 0];if c then c.bond=J(c.bond+o,0,100);return c.n..d(false,': closeness ')..(o>0 and'+'or'')..o..'.'end end
g.ext.kidcraft=function(y,o,i)local c=f.kids[i.k or 0];if c then c.craft=o end end
g.ext.kidedu=function(y,o,i)local c=f.kids[i.k or 0];if c then c.edu=A(c.edu or 1,o)end end
g.ext.away=function(y,y,i)local c=f.kids[i.k or 0];if c then c.away=true end end
function f.canCourt(N)local b=a.person
return not f.p and N.trust>=45 and F.age(b)>=18 and math.abs(N.age-F.age(b))<=20
end
function f.court(N)local b=a.person
if not f.canCourt(N)then return false end
if b.cash<4 then a.err=d(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return x.tx(function()b.cash=b.cash-4
local O=D(100)<=20+N.trust/2+(b.stats[5]or 5)*4-(F.trait(b,'scar')and 8 or 0)if not O then
g.ext.tr(b,-4,{n=N.name})a.Social.lastLine=cs({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=N.name})
b.mood=J((b.mood or 60)-6,0,100)return true
end
f.p={n=N.name,f=N.fem,cid=N.cid,by=a.year-N.age,role=N.role,craft=N.craftId,love=35,st=1,seen=H()}a.log(d(false,'Family'),N.name..d(false,': first date.'))g.push('love_first',{n=N.name:match('^%S+')or N.name,f=N.fem,c=N.cid})
a.screen='scene'return true
end)end
local function bL(dw)local k=f.p
if not k then return end
local e=k.n
f.p,f.due,f.want=nil,nil,false
for y,w in ipairs(aq.contacts)do if w.name==e then w.trust=S(w.trust or 14,25)end end
a.log(d(false,'Family'),e..': '..dw)
end
local function b7(an,aL,ar)local C,K=a.day,a.current()local c={n=ar,f=an,b=H()-aL*365,by=a.year-aL,m=K,d=S(C,28),bond=aL>0 and 35 or 60,done=aL,edu=1}f.kids[#f.kids+1]=c
f.due,f.want=nil,false
a.log(d(false,'Family'),d(false,'The family now has ')..ar..'.')
return#f.kids
end
local function cq(an,r)return L((an and cB or cE)[(r-1)%8+1])end
local function cj(an,aI)for r=0,7 do
local e,b0=cq(an,aI+r),false
for y,c in ipairs(f.kids)do b0=b0 or c.n==e end
if not b0 then return e end
end
return cq(an,aI)
end
local function dD()return{{{false,'A feast for the whole street · $40'},function(b,i)if b.cash<40 then a.err=d(false,'You need $40.');return false end
f.p.st=3
for y,w in ipairs(aq.contacts)do if w.cid==s.S(a.hero)then w.trust=J((w.trust or 14)+6,0,100)end end
return g.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},i)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(b,i)if b.cash<5 then a.err=d(false,'You need $5.');return false end
f.p.st=3
return g.fx(b,{cash=-5,mood=18,stress=-12,love=14},i)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
g.add({love_first={must=true,t={false,'An evening for two'},x={false,'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
o={{{false,'Walk to the door'},{love=8,mood=14,stress=-10},{false,'"See you tomorrow," you both said. It was tomorrow already.'}},{{false,'Tell everything about yourself'},{love=12,stress=-6},{false,'{n} listens without looking away. The hardest part turned out to be the easiest.'}},
{{false,'Make {him|her} laugh'},{love=10,mood=16},{false,'The watchman shook his stick at you. You ran like children.'}}}},wedding={must=true,t={false,'The wedding'},x={false,'{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'},o=dD},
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
o={{{false,'Ask {him|her} to stay'},function(b,i)if f.p and D(100)<=40+(b.stats[5]or 5)*4 then f.p.love=32;f.p.seen=H();return d(false,'The suitcase went back on the wardrobe. It is the last time, and you both know it.')end
bL(d(false,'you are no longer together.'));b.mood=A(0,(b.mood or 50)-25);b.stress=J((b.stress or 0)+18,0,100)return d(false,'The door closed quietly. That is how it closes when the matter is settled.')end},
{{false,'Help to carry the suitcase'},function(b,i)bL(d(false,'you parted kindly.'));b.mood=A(0,(b.mood or 50)-15)return d(false,'At the station you talked about the weather. The train was on time.')end}}},
expecting={must=true,t={false,'There will be more of us'},x={false,'{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
o={{{false,'Hug and dance in the kitchen'},{love=14,mood=22,stress=-8},{false,'The neighbours below knocked. You knocked back.'}},{{false,'Start building a cradle'},{love=10,energy=-12,craft={4,4}},{false,'The cradle rocks slightly sideways. But it is solid.'}},
{{false,'Admit that you are scared'},{love=12,stress=-6},{false,'"Me too," says {n}. Being afraid is easier together.'}}}},born={must=true,t={false,'A name'},x={false,'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
o=function(y,i)local P={}for r=0,1 do
local e=cj(i.f,(i.i or 1)+r*3)P[#P+1]={{e,e},function(b)b7(i.f,0,e);b.mood=J((b.mood or 60)+25,0,100);if f.p then f.p.love=J(f.p.love+10,0,100)end;return d(false,'Now there is ')..e..d(false,' in the house. Nobody will sleep for a year.')end}
end
return P
end},adopt={must=true,t={false,'The orphanage'},quiet=true,x={false,'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
o={{{false,'Hand over a tool and wait'},function(b,i)if b.cash<25 then a.err=d(false,'You need $25 for papers and clothes.');return false end
b.cash=b.cash-25
local r=b7(i.f,i.m,i.n);f.kids[r].craft=6
b.mood=J((b.mood or 60)+18,0,100)return cs({false,'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'},i)end},
{{false,'Leave: you are not ready'},{stress=5},{false,'The engine hit the floor behind you. You did not look back.'}}}},k1={t={false,'The first step'},x={false,'{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
o={{{false,'Catch {him|her}'},{bond=8,mood=12},{false,'Four steps and your hands. Then twenty more times.'}},{{false,'Let {him|her} get there alone'},{bond=5,mood=12},{false,'{n} reached the window and slapped it: mine.'}}}},
k3={t={false,'A cough at night'},x={false,'{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
o={{{false,'Run for the doctor · $10'},{cash=-10,bond=8,energy=-14},{false,'The doctor came in a coat over pyjamas. In time.'}},{{false,'Give medicine from the bag'},function(b,i)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;return g.fx(b,{bond=8,stress=6},i)end,{false,'By dawn {n} asked about breakfast. The best question in the world.'}},{{false,'Give tea and stay awake'},{energy=-30,stress=14,bond=10},{false,'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'}}}},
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
o={{{false,'Study further · $45'},{cash=-45,bond=10,kidedu=3},{false,'Letters from college come on Wednesdays. Each asks for jam.'}},{{false,'Teach your own craft'},function(b,i)
local aa,ah=8,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
local c=f.kids[i.k or 0];if c then c.craft,c.lv=aa,A(12,M(ah*0.5))end
return g.fx(b,{bond=12,energy=-8},i)end,{false,'The first piece came out crooked. You put it where everyone can see it.'}},
{{false,'"Listen to yourself"'},{bond=8,kidcraft=15},{false,'{n} was silent for a week and then said: "I will write for a newspaper."'}}}},k18={t={false,'A suitcase by the door'},x={false,'{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
o={{{false,'Give $30 for the road'},{cash=-30,bond=14,away=1,mood=-4},{false,'The train left. You kept waving for a long time, by then only at the signal.'}},{{false,'Hug and let go'},{bond=8,away=1,mood=-6},{false,'At home you can hear the clock now.'}},{{false,'Ask {him|her} to stay near'},{bond=-2,mood=4},{false,'{n} stayed. The suitcase is under the bed, still packed.'}}}},
k_letter={t={false,'A letter from {n}'},x={false,'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
o={{{false,'Write a long answer'},{bond=8,stress=-8},{false,'You meant to write three lines. It came to six pages.'}},{{false,'Send $10'},{cash=-10,bond=7},{false,'A month later the money came back: "Buy yourself a coat."'}},{{false,'Invite {him|her}'},{bond=10,mood=14,energy=-5},{false,'{n} came for two days and mended everything that creaked.'}}}},
k_help={t={false,'Help from the children'},x={false,'{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},o={{{false,'Accept'},{cash=24,bond=4,mood=8},{false,'Accepting turned out harder than giving.'}},{{false,'Take just enough for tea'},{cash=4,bond=9,mood=10},{false,'You drank tea until midnight.'}}}},
kin_ill={t={false,'A telegram from home'},x={false,'"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},o={{{false,'Send $20 for a doctor'},function(b,i)if b.cash<20 then a.err=d(false,'You need $20.');return false end;b.cash=b.cash-20;f.cure(i.n,92);b.mood=J((b.mood or 60)+4,0,100)end,{false,'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}},
{{false,'Send medicine'},function(b,i)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;f.cure(i.n,80)end,{false,'The parcel took four days. You counted each one.'}},
{{false,'Write that you will come later'},function(b,i)f.cure(i.n,55);b.stress=J((b.stress or 0)+10,0,100)end,{false,'"Later" is a good word. Only a long one.'}}}},kin_parcel={t={false,'A parcel from home'},x={false,'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
o={{{false,'Put the socks on at once'},{rations=2,mood=14,stress=-8},{false,'One is longer than the other. Nothing is warmer.'}},{{false,'Send back $8 and a letter'},{rations=2,cash=-8,mood=16,stress=-10},{false,'{n} hid the money and read the letter to the neighbours.'}}}},
kin_help={t={false,'The roof at home leaks'},x={false,'{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
o={{{false,'Send $12 for the roof'},{cash=-12,mood=10},{false,'The basin now holds flowers.'}},{{false,'Ask the neighbours to help'},{energy=-5,stress=3},{false,'They mended it for one evening and one dinner. You will hear about that dinner.'}}}},
kin_dead={must=true,t={false,'A black border'},x={false,'{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
o={{{false,'Go to say goodbye · $10'},{cash=-10,stress=6,mood=-14,energy=-10},{false,'More people stood at the grave than you expected. Each told a story.'}},{{false,'Light a candle here'},{mood=-16,stress=4},{false,'The candle burned steadily to the end.'}}}},
kin_house={must=true,t={false,'The key to the house'},quiet=true,x={false,'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
o={{{false,'Keep the house'},function(b,i)X.addProp(i.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{false,'There are marks of your height on the door frame. The last is from age twelve.'}},{{false,'Sell it'},function(b)b.cash=b.cash+120;b.mood=A(0,(b.mood or 60)-8);return'+$120'end,{false,'The buyer promised not to cut down the apple tree.'}}}},
})function f.cure(e,cV)for y,c in ipairs(f.kin)do if c.n==e then c.sick=D(100)>cV and H()+20+D(30)or nil end end
end
function f.weekCost()local w=0
for y,c in ipairs(a7())do local i=f.kidAge(c);w=w+(i<7 and 2 or i<16 and 3 or 1)end
return w
end
function f.weekIncome()
local k=f.p
if not k or k.st<2 then return 0 end
local ca=false
for y,c in ipairs(a7())do if f.kidAge(c)<3 then ca=true end end
local dC=aS.meanWeeklyWage(s.Cities()[k.cid])or 20
return ca and 0 or A(1,V(dC*0.2))end
local cI={1,3,5,7,9,11,13,15,18}
local cJ={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function a8(b,Z)if not b.alive then return end
local k=f.p
local cd,cl=f.weekCost(),f.weekIncome()b.cash=b.cash+cl
local bR=S(b.cash,cd);b.cash=b.cash-bR
if Z then Z.family=(Z.family or 0)+cl-bR end
if bR<cd then
for y,c in ipairs(a7())do c.bond=A(0,c.bond-3)end
if k then k.love=A(0,k.love-3)end
b.stress=J((b.stress or 0)+6,0,100)if Z then Z.note=d(false,'There was not enough for the children\'s food and shoes.')end
end
if k then
local ck=H()-(k.seen or 0)local b9=k.cid~=s.S(a.hero)if ck>21 or(b9 and ck>10)then k.love=A(0,k.love-(b9 and 3 or 2))elseif k.st>=2 and k.love<90 then k.love=k.love+1 end
if k.love<=12 and g.push('leaving',{n=k.n:match('^%S+')or k.n,f=k.f,c=k.cid})then return end
if k.st==2 and k.love>=75 and not k.asked and f.together()and g.push('wedding',{n=k.n:match('^%S+')or k.n,f=k.f})then k.asked=H();return end
if k.asked and H()-k.asked>120 then k.asked=nil end
end
if f.due and H()>=f.due and(not k or f.together())then
f.due=nil
if g.push('born',{f=D(2)==1,i=D(8)})then return end
f.due=H()end
for r,c in ipairs(f.kids)do
local i=f.kidAge(c)for y,Q in ipairs(cI)do
if i>=Q and c.done<Q and not c.away then
c.done=Q
if i<=Q+1 and g.push('k'..Q,{n=c.n,f=c.f,k=r})then return end
end
end
end
if H()<f.gap then return end
local R={}if f.together()then for y,m in ipairs(cJ)do R[#R+1]={m,{n=k.n:match('^%S+')or k.n,f=k.f}}end end
for r,c in ipairs(f.kids)do
if c.away and f.kidAge(c)>=18 then R[#R+1]={(c.bond>=60 and b.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=r}}end
end
for y,c in ipairs(f.kin)do
if not c.sick then
local U=aM(c)>=62
R[#R+1]={U and D(2)==1 and'kin_ill'or D(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=b.home}}end
end
if#R>0 and D(3)==1 then
local l=R[D(#R)]if l[1]~=f.last and g.push(l[1],l[2])then f.last=l[1];f.gap=H()+26+D(24)end
end
end
local function dp(b)local k=f.p
if k and f.want and not f.due and f.together()and k.love>=50 and(k.f and true or false)~=(b.sex==2)then
if A(k.f and aM(k)or 0,b.sex==2 and F.age(b)or 0)<45 and D(4)==1 then
f.due=H()+250+D(25);f.want=false
g.push('expecting',{n=k.n:match('^%S+')or k.n,f=k.f})end
end
for r=#f.kin,1,-1 do
local c=f.kin[r]local i=aM(c)if(c.sick and H()>=c.sick)or(i>=70 and D(1000)<=(i-66)*2)then
if not g.push('kin_dead',{n=c.n,f=c.f,c=b.home})then break end
table.remove(f.kin,r)
if#f.kin==0 then
b.noKin=true
g.push('kin_house',{c=b.home})X.syncHousing()end
break
end
end
end
function f.heirs()local P={}for r,c in ipairs(f.kids)do if f.kidAge(c)>=1 then P[#P+1]=r end end
table.sort(P,function(i,af)return f.kids[i].b<f.kids[af].b end)
return P
end
function f.continueAs(r)local U,c=a.person,f.kids[r]if not U or U.alive or not c then return false end
return x.tx(function()local bn=A(0,16*365+4-(H()-c.b))local aL=M(bn/365)if bn>0 then
local dF=a.year
local C,K,j=a.future(bn)
a.day=C;a.date(K);a.year=j;a.elapsed=H()+bn
for dG=dF+1,j do x.emit('year_end',dG)end
end
local ai=f.kidAge(c)local m={}for ag=1,6 do m[ag]=J(M(((U.stats or{})[ag]or 5)/2+2.5)+D(3)-2,2,9)end
local ce={}if c.craft then ce[c.craft]=c.lv or 14 end
local b={name=c.n..' '..bX(U.name,c.f),sex=c.f and 2 or 1,age=ai,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=m,home=U.homeCid and U.homeCid>0 and U.homeCid or U.home,startCid=s.S(a.hero)or U.home,familyTier=U.cash>=400 and 3 or U.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=A(6,M(U.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=A(1,U.bagType or 1),tent=U.tent,skills={work=10,nav=10,drive=0,count=m[4]*4},crafts=ce,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local df,da,cT,cf=X.ownedHome,X.flats,X.bag,a.Under and a.Under.deadNpcs
for y,e in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local K=x.mods[e]if K then
if K.reset then K.reset()elseif K.unpack then K.unpack(nil)end
if K.setExtra then K.setExtra({})end
end
end
X.ownedHome,X.flats,X.bag=df,da,cT
if cf then a.Under.deadNpcs=cf end
for y,w in ipairs(aq.contacts)do w.trust=A(12,M((w.trust or 14)*0.5))end
local aJ,k={},f.p
if k and a.year-k.by<80 then aJ[1]={n=k.n,f=k.f,by=k.by};b.noKin=false;b.home=k.cid end
for ag,ak in ipairs(f.kids)do
if ag~=r then local w=aq.addContact(ak.n..' '..bX(U.name,ak.f),ak.f and d(false,'sister')or d(false,'brother'),b.home,0);w.trust=J(40+M(ak.bond/3),40,80)end
end
local bH=f.gen+1
f.p,f.kids,f.kin,f.due,f.want,f.gap,f.gen=nil,{},aJ,nil,false,H()+30,bH
g.q={}a.person=b
local Q=b.home
if s.Cities()[Q]and not s.Cities()[Q].ghost then a.hero=s.cityHex(Q)end
b.start=a.hero;b.startCid=s.S(a.hero)or Q
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
s.updateRoutes()X.syncHousing()if a.Past then
a.Past.before={{c.by,d(false,'Parent: ')..U.name..d(false,'. Childhood was spent in this very house.')},{a.year,d(false,'Inheritance: ')..a.dollars(b.cash)..d(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d(false,'Independent life begins after a parent: ')..U.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d(false,'A new generation'),b.name..d(false,', ')..ai..d(false,' y. Life goes on.')..(aL>0 and d(false,' Years passed: ')..aL..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local cM={{false,'dating'},{false,'living together'},{false,'married'}}local function ds(b,k)local bg=s.S(a.hero)==k.cid
local a6={}local function aj(E,ay)a6[#a6+1]={E,ay}end
aj(d(false,'Evening together · 2 h, $3'),function()if not bg then a.err=k.n..d(false,' lives in ')..s.title(s.Cities()[k.cid])..'.';return end
if k.day==H()then a.err=d(false,'You have already spent this evening together.');return end
if b.cash<3 then a.err=d(false,'You need $3.');return end
if not a.Week.spend(120)then return end
x.tx(function()b.cash=b.cash-3;k.day,k.seen=H(),H();k.love=J(k.love+5,0,100);b.mood=J((b.mood or 60)+8,0,100);b.stress=A(0,(b.stress or 0)-10)end)
a.err=d(false,'A good evening. Closeness +5.')end)aj(bg and d(false,'A present · $8, once a week')or d(false,'A letter and a present · $8'),function()if(k.gift or-9)>H()-7 then a.err=d(false,'There was a present this week already.');return end
if b.cash<8 then a.err=d(false,'You need $8.');return end
x.tx(function()b.cash=b.cash-8;k.gift,k.seen=H(),H();k.love=J(k.love+8,0,100)end)a.err=d(false,'Closeness +8.')end)if k.st==1 then
aj(d(false,'Live together'),function()
if not bg or not bh()then a.err=d(false,'You need a home in the same town.');return end
if b.housing=='rent'and X.lease and X.lease.kind=='dorm'then a.err=d(false,'A dormitory does not take couples.');return end
if k.love<60 then a.err=d(false,'Too early: closeness 60 is needed.');return end
x.tx(function()k.st=2;k.love=J(k.love+6,0,100);a.log(d(false,'Family'),k.n..d(false,': we live together now.'))end)end)
else
if not bg and bh()then
aj(d(false,'Ask to move here'),function()if k.love<50 then a.err=d(false,'Closeness 50 is needed.');return end
if b.cash<15 then a.err=d(false,'Moving costs $15.');return end
x.tx(function()b.cash=b.cash-15;k.cid=s.S(a.hero);k.love=k.love-5;k.seen=H();a.log(d(false,'Family'),d(false,'The family moved to ')..s.title(s.Cities()[k.cid])..'.')end)end)end
if(k.f and true or false)~=(b.sex==2)then
aj(f.due and d(false,'Expecting a child')or f.want and d(false,'Want a child: yes')or d(false,'Want a child: no'),function()if f.due then a.err=d(false,'Weeks left: ')..A(1,M((f.due-H())/7));return end
x.tx(function()f.want=not f.want end)end)end
end
aj(d(false,'Part'),function()a.confirm(d(false,'Part?'),d(false,'This cannot be undone. The children stay with you.'),function()x.tx(function()bL(d(false,'you parted.'))end);a.screen='family'end,d(false,'Part'))
end)return a6
end
local function c0()local b=a.person
a.header(d(false,'Family'),f.gen>1 and d(false,'generation ')..f.gen or nil)local j,k=72,f.p
if k then
a.card(8,j,88,94);a.Face.who(11,j+5,0.8,{name=k.n,fem=k.f or false,age=aM(k),cid=k.cid},k.love>=70 and 1 or k.love<30 and 2 or nil)
a.bold(106,j+4,k.n..', '..aM(k),360,22)a.text(106,j+34,L(cM[k.st]),360,17)a.text(106,j+60,d(false,'Closeness ')..k.love,130,17);a.box(240,j+64,226,12);a.ink(242,j+66,M(222*J(k.love,0,100)/100),8)j=j+102
for y,z in ipairs(ds(b,k))do a.btn(8,j,464,48,z[1],z[2]);j=j+54 end
else
j=a.wrap(d(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),j,444,24)+8
end
a.line(14,j+2,466,j+2);j=j+10
local e=#f.kids
local dt=A(1,M((570-j)/56))local i,af=a.pager(650,e,S(dt,5))for r=i,af do
local c=f.kids[r]a.card(8,j,464,50,function()f.sel=r;a.screen='kid'end)a.Face.draw(12,j+2,0.41,a.Face.kid(c),f.kidAge(c))a.bold(62,j+13,c.n..', '..f.kidAge(c),146,20)
a.text(210,j+15,c.away and d(false,'lives apart')or d(false,'at home'),130,16)a.box(346,j+18,90,12);a.ink(348,j+20,M(86*c.bond/100),8)a.bold(446,j+8,'›',22,28)j=j+56
end
local aJ={}for y,c in ipairs(f.kin)do aJ[#aJ+1]=c.n..' ('..aM(c)..')'end
if e==0 then j=a.wrap(#aJ>0 and d(false,'Parents: ')..table.concat(aJ,', ')..'.'or d(false,'Your parents are gone.'),j,444,22)+4 end
local E=s.city(a.hero)if E and(E.class or 1)>=2 and e<5 and(bh()and(b.housing=='own'or(k and k.st>=2)))then
a.btn(8,S(j,592),464,50,d(false,'Adopt a child'),function()if f.adoptDay and H()-f.adoptDay<30 then a.err=d(false,'The orphanage sees you once a month.');return end
local v=D(2)==1
x.tx(function()f.adoptDay=H();g.push('adopt',{n=cj(v,D(8)),f=v,m=3+D(6)})end)
if g.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local b2={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function c3()local b,c=a.person,f.kids[f.sel]
if not c then a.screen='family';return end
local i=f.kidAge(c)a.header(c.n..', '..i,(c.f and d(false,'born ')or d(false,'born '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),i,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d(false,'Closeness ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,M(326*J(c.bond,0,100)/100),8)local j=a.wrapAt((i<7 and d(false,'For now the lessons are a spoon, stairs and words.')or d(false,'Education: ')..L(b2[c.edu or 1])..'.')
..(c.craft and' '..d(false,'Drawn to a trade: ')..F.craftName(c.craft)..'.'or'')..d(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
j=A(j,212)if c.away then
a.btn(8,j,464,62,d(false,'Write a letter · 30 min'),function()if(c.day or-9)>H()-7 then a.err=d(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
x.tx(function()c.day=H();c.bond=J(c.bond+4,0,100)end)
a.err=d(false,'Closeness +4.')end)else
local function cA(dm,cg,ay)return function()if not bh()then a.err=d(false,'The children are at home and you are away.');return end
if c.day==H()then a.err=d(false,'Enough for today: bedtime.');return end
if b.energy<cg+5 then a.err=d(false,'Not enough energy.');return end
if not a.Week.spend(dm)then return end
x.tx(function()c.day=H();b.energy=b.energy-cg;ay()end)end
end
a.btn(8,j,464,62,i<10 and d(false,'Play · 1 h')or d(false,'Walk and talk · 1 h'),cA(60,4,function()c.bond=J(c.bond+4,0,100);b.stress=A(0,(b.stress or 0)-8);b.mood=J((b.mood or 60)+6,0,100);a.err=d(false,'Closeness +4, stress -8.')end))
if i>=8 then
a.btn(8,j+70,464,62,d(false,'Teach your craft · 2 h'),cA(120,10,function()local aa,ah=8,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
if c.craft~=aa then c.craft,c.lv=aa,0 end
c.lv=S(A(5,M(ah*0.7)),(c.lv or 0)+1);c.bond=J(c.bond+2,0,100)
a.err=F.craftName(aa)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function c1()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d(false,'Who goes on'))local j=a.wrap(d(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for e,r in ipairs(f.heirs())do
if e<=5 then
local c=f.kids[r]a.card(8,j,464,70,function()f.continueAs(r)end)a.bold(20,j+9,c.n..', '..f.kidAge(c),400,22)a.text(20,j+40,L(b2[c.edu or 1])..(c.craft and' · '..F.craftName(c.craft)or'')..d(false,' · closeness ')..c.bond,410,17)
a.bold(446,j+18,'›',22,28)j=j+78
end
end
a.btn(8,706,464,58,d(false,'Back'),a.go('bio_end'))end
local function am()f.p,f.kids,f.kin,f.want,f.due,f.gap,f.gen,f.sel,f.last,f.adoptDay,f.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function f.begin(b)am()g.rng=1+(a.seed*7+11)%99991
if b.noKin then return end
local ai=F.age(b)for r,v in ipairs({true,false})do
local i=ai+19+D(14)if i<78 and not(b.noDad and not v)then f.kin[#f.kin+1]={n=v and d(false,'Mother')or d(false,'Father'),f=v,by=a.year-i}end
end
end
x.reg('family',{reset=am,week_end=a8,day_step=function(b)local K=a.current()if f.mon~=K then if f.mon then dp(b)end;f.mon=K end
end,extra=function()return{p=f.p,k=f.kids,o=f.kin,w=f.want,d=f.due,g=f.gap,n=f.gen,l=f.last,a=f.adoptDay,m=f.mon}end,
setExtra=function(B)am()f.p,f.kids,f.kin,f.want,f.due=B.p,B.k or{},B.o or{},B.w or false,B.d
f.gap,f.gen,f.last,f.adoptDay,f.mon=B.g or(a.elapsed or 0)+20,B.n or 1,B.l,B.a,B.m
if not B.o and a.person and(a.elapsed or 0)>0 then f.begin(a.person)end
end,deal_cards=function(aY)local k,e=f.p,#a7()aY[#aY+1]={d(false,'Family: ')..(k and k.n..(e>0 and d(false,', children at home: ')..e or'')or e>0 and d(false,'children at home: ')..e or#f.kin>0 and d(false,'parents')or d(false,'nobody yet')),a.go('family')}
end,screens={family=c0,kid=c3,heir=c1},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,F,X,cO,g=a.World,a.Hero,a.Items,a.Store,a.Scene
if not g then return end
local D=g.dice
local function L(o)return d(o[1],o[2])end
local q={gap=30,mon=nil,workDay=-1,free=300}a.Home=q
local by={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}q.UP=by
local bu,b3,cF=12,6,4
q.MAX_ROOMS=bu
local b5={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}q.ROOMS=b5
local aV={}for y,z in ipairs(b5)do aV[z[1]]=z end
function q.roomName(c)return c=='empty'and d(false,'Empty room')or L(aV[c][2])end
function q.total(h)local e=0;for y,v in ipairs(q.rooms(h))do e=e+#v end;return e end
function q.count(h,Y)local e=0;for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if c==Y then e=e+1 end end end;return e end
function q.shape(h)local E={};for c,v in ipairs(q.rooms(h))do E[c]=#v end;return E end
local function ct(h)local z,ac=h.r,h.up
for y,c in ipairs({'bath','garage'})do
if ac[c]then
ac[c]=nil
local e,Q=0,nil
for y,v in ipairs(z)do e=e+#v end
for w,o in ipairs(z[1])do if o=='empty'then Q=w end end
if not Q and e<bu and#z[1]<b3 then Q=#z[1]+1 end
if not Q then for y,du in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for w,o in ipairs(z[1])do if o==du then Q=Q or w end end end end
if Q then z[1][Q]=c end
end
end
end
function q.rooms(h,bW)if h.r then if h.up and(h.up.bath or h.up.garage)then ct(h)end;return h.r end
local bt=a.Market
bW=bW or h.tp and bt and bt.HOMES[h.tp]and bt.HOMES[h.tp][8][1]or{2,1}local aN,z={},{}for v,e in ipairs(bW)do z[v]={};for w=1,e do z[v][w]='empty';aN[#aN+1]={v,w}end end
local ac=h.up or{}local function bE(Y)for y,cv in ipairs({'empty','living','kitchen','bed'})do
if cv=='bed'and Y=='rent'then return end
for y,b in ipairs(aN)do if z[b[1]][b[2]]==cv then z[b[1]][b[2]]=Y;return end end
end
end
if#aN>1 then z[#z][#z[#z]]='bed';bE('kitchen');if#aN>2 then bE('living')end else z[1][1]='bed'end
for y,c in ipairs({'work','books','nursery','lodger'})do if ac[c]then bE(c=='lodger'and'rent'or c);ac[c]=nil end end
if ac.beds then for y,b in ipairs(aN)do z[b[1]][b[2]]='dorm'end;ac.beds=nil end
if h.mode=='beds'then h.mode='rooms'end
h.r=z
if h.up and(h.up.bath or h.up.garage)then ct(h)end
return z
end
local aD={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function q.ownRooms(h)local e=0;for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if not aD[c]then e=e+1 end end end;return e end
function q.roomIncome(h,E)if not E or E.ghost then return 0 end
local ac,bj=h.up or{},{}
for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do
if aD[c]then
local o=aD[c]if c=='shop'then o=o*(0.6+0.2*(E.class or 1))elseif c=='plant'then o=o*(ac.power and 1.2 or 0.8)else o=o*(ac.furn and 1.2 or 1)end
bj[#bj+1]=o
end
end end
table.sort(bj,function(i,af)return i>af end)
local bo=0
for c,o in ipairs(bj)do bo=bo+o*(c>6 and 0.7 or 1)end
if bo==0 then return 0 end
return A(1,V((X.weeklyRoomRent(E)or 6)*bo*(0.5+0.06*h.cond)*(1+(ac.pipes and 0.12 or 0)+(ac.power and 0.08 or 0)+(ac.stove and 0.05 or 0))))end
local function bU(h,av)
local b=a.person
if h.cond<4 then a.err=d(false,'Repair first: the house is below 4.');return false end
if b.cash<av then a.err=d(false,'You are short of ')..a.dollars(av-b.cash)..'.';return false end
return true
end
function q.setRoom(h,v,w,Y)local a5,C=q.rooms(h)[v],aV[Y]if not a5 or not a5[w]or not C or a5[w]==Y then return false end
if C[7]and not a.Market.hasYard(h)then a.err=d(false,'Not in a flat: it takes a house of your own.');return false end
if C[6]and a.year<C[6]then a.err=d(false,'Not invented yet. Wait until ')..C[6]..d(false,'.');return false end
if C[5]and v>1 then a.err=d(false,'Only on the ground floor.');return false end
if aD[Y]and not aD[a5[w]]and not h.tenant and h==q.here()and q.ownRooms(h)<=1 then a.err=d(false,'This is the last room you live in yourself.');return false end
if not bU(h,C[3])then return false end
return x.tx(function()
local b=a.person
b.cash=b.cash-C[3];a5[w]=Y
b.mood=J((b.mood or 60)+3,0,100)return true
end)end
function q.allLet(h,Y)local e=0
for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if not aD[c]then e=e+1 end end end
local av=e*aV[Y][3]return e,av,function()
if not bU(h,av)then return false end
return x.tx(function()a.person.cash=a.person.cash-av
for y,v in ipairs(h.r)do for w,c in ipairs(v)do if not aD[c]then v[w]=Y end end end
return true
end)end
end
function q.canAdd(h,v)local z=q.rooms(h)if not a.Market.hasYard(h)or q.total(h)>=bu then return false end
if v==#z+1 then return v<=cF end
return z[v]~=nil and#z[v]<(v==1 and b3 or#z[v-1])end
function q.addCost(n,v)return A(16,V((X.homePrice(s.Cities()[n])or 300)*(v>1 and 0.19 or 0.22)))end
function q.addRoom(h,n,v)local av=q.addCost(n,v)
if not q.canAdd(h,v)or not bU(h,av)then return false end
return x.tx(function()a.person.cash=a.person.cash-av
local z=q.rooms(h)z[v]=z[v]or{}z[v][#z[v]+1]='empty'h.f=(h.f or 1)+0.18
h.upkeep=(h.upkeep or 4)+1
a.log(d(false,'Home'),(v>1 and d(false,'A new room upstairs, rooms now: ')or d(false,'The extension is ready, rooms now: '))..q.total(h)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function q.upName(ad,n)if ad[1]=='stove'then return a.modernTown(n)and d(false,'Radiators')or d(false,'A new stove')end
if ad[1]=='garden'and a.modernTown(n)then return d(false,'Garden and greenhouse')end
if ad[1]=='power'and a.year>=1945 then return d(false,'New wiring')end
return L(ad[2])end
function q.target()local n=s.S(a.hero)if not n then return nil end
for y,h in ipairs(X.props(n))do if h==a.estate then return h,n end end
return q.here()
end
function q.here()local b,n=a.person,s.S(a.hero)local h=n and X.ownedHome[n]if h and not h.tenant and b.housing=='own'then return h,n end
end
function q.has(h,c)return h~=nil and q.count(h,c)>0 end
local function ab(h,c)return h and(h.up and h.up[c]or aV[c]and q.count(h,c)>0)end
local function cx(b)local aa,ah=4,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
return aa,ah
end
function q.buildKey(c)for r,ad in ipairs(by)do if ad[1]==c then return q.build(r)end end end
function q.build(r)local ad,b=by[r],a.person
local h,n=q.target()
if not h or ab(h,ad[1])then return false end
if ad[5]and a.year<ad[5]then a.err=d(false,'Not invented yet. Wait until ')..ad[5]..d(false,'.');return false end
if h.cond<4 then a.err=d(false,'Repair first: the house is below 4.');return false end
if b.cash<ad[3]then a.err=d(false,'You are short of ')..a.dollars(ad[3]-b.cash);return false end
return x.tx(function()b.cash=b.cash-ad[3]h.up=h.up or{};h.up[ad[1]]=1
b.mood=J((b.mood or 60)+8,0,100)a.log(d(false,'Home'),q.upName(ad,n)..d(false,': done.'))
return true
end)end
function q.evening()local b=a.person
local h=q.here()if not ab(h,'work')then return false end
if q.workDay==a.elapsed then a.err=d(false,'Enough at the bench for today.');return false end
if b.energy<20 then a.err=d(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return x.tx(function()local w,ah=cx(b)local bl=2+M(ah/12)+D(2)q.workDay=a.elapsed
b.energy=b.energy-15;b.cash=b.cash+bl
F.gainCraft(b,w,1)a.err=F.craftName(w)..': +$'..bl..d(false,', craft +1')
return true
end)end
g.ext.cond=function(y,o)local h=q.here();if h then h.cond=J(h.cond+o,1,10);return d(false,'House ')..(o>0 and'+'or'')..o..'.'end end
g.add({leak={t={false,'Dripping'},x={false,'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
o={{{false,'Hire a roofer · $14'},{cash=-14,cond=1},{false,'He found a nest in the roof and carefully worked around it.'}},{{false,'Climb up yourself'},function(b,i)local O=D(100)<=45+(b.crafts[4]or 0);return g.fx(b,O and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},i)..(O and d(false,' Dry! Almost.')or d(false,' You came down faster than you went up.'))end},{{false,'Put another basin'},{cond=-1,stress=4},{false,'At night the house plays the basins. The tune is dull.'}}}},
mice={t={false,'Mice'},x={false,'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
o={{{false,'Get a cat'},{mood=8,stress=-4,cash=-2},{false,'The cat looked at the mice, at you, and went to sleep. But the mice left.'}},{{false,'Block the holes'},{energy=-12,craft={4,1}},{false,'Nineteen holes. You left the twentieth out of respect.'}}}},
wall={t={false,'Behind the wallpaper'},x={false,'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
o={{{false,'Open the niche'},function(b,i)local z=D(3);return g.fx(b,z==1 and{cash=18,mood=8}or z==2 and{mood=10}or{cond=-1},i)..(z==1 and d(false,' There was a jar of coins.')or z==2 and d(false,' There was a tin soldier. He had waited long enough.')or d(false,' There was a pipe. Now it is in the room.'))end},{{false,'Keep the drawing and paper over'},{mood=8,stress=-5},{false,'You framed the drawing. It shows this very house, with a flag.'}}}},
lodger={t={false,'The lodger'},x={false,'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},more={{false,'The instrument is already outside, in the rain.'},{false,'He plays, in his own words, "almost".'}},
o={{{false,'Yes'},{mood=12,stress=-8,fame=2},{false,'Passers-by now stop under your windows. Some with a slipper in hand.'}},{{false,'Yes, for $6'},{cash=6,mood=4},{false,'He paid at once and played something ironic.'}},{{false,'No'},{mood=-4},{false,'The piano was taken away. In the evenings he drums his fingers on the table.'}}}},
orchard={t={false,'Harvest'},x={false,'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
o={{{false,'Give to the neighbours'},{trust=8,fame=4,mood=8},{false,'For a month you were treated to your own apples in various pies.'}},{{false,'Take to the market'},{cash=11,energy=-14},{false,'Everything was sold. Even the wormy ones, "for honesty".'}},{{false,'Make jam'},{rations=4,energy=-10},{false,'Twenty jars. There were nineteen lids.'}}}},
guests={t={false,'Visitors asking'},x={false,'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
o={{{false,'Give the society $25'},{cash=-25,fame=14,mood=8},{false,'The shelter got new blankets. And your surname, misspelled.'}},{{false,'Give the inventor $30'},function(b,i)if b.cash<30 then a.err=d(false,'You need $30.');return false end;local O=D(5)<=2;return g.fx(b,{cash=O and 45 or-30,mood=4},i)..(O and d(false,' The potato peeler sells! Here is your share.')or d(false,' The machine took off. It was a potato peeler.'))end},{{false,'See nobody'},{fame=-4,stress=-2},{false,'They argued outside for a long time about whose fault it was.'}}}},
})local function a8(b,Z)for y,l in ipairs(X.allProps())do
local n,h=l[1],l[2]local E=s.Cities()[n]if not h.tenant and h.cond>=3 then
local e=q.roomIncome(h,E)if e>0 then
b.cash=b.cash+e;h.wear=(h.wear or 0)+1
if Z then Z.earned=Z.earned+e end
end
end
if ab(h,'garden')and a.current()>=5 and a.current()<=10 and n==s.S(a.hero)then
local ao=cO.swapActiveTown(n)if(ao.locker[1]or 0)<12 then ao.locker[1]=(ao.locker[1]or 0)+2;ao.dirty=true end
end
end
local h=q.here()if h then
local cu=q.count(h,'books')
if cu>0 then local w,ah=cx(b);if ah>0 then F.gainCraft(b,w,S(2,cu))end end
if ab(h,'gym')then F.heal(b,1)end
if ab(h,'office')then F.gainCraft(b,16,1)end
if ab(h,'stove')and(a.current()>=11 or a.current()<=3)then F.heal(b,1)end
if ab(h,'pipes')then F.heal(b,2)end
if ab(h,'nursery')and a.Family then for y,c in ipairs(a.Family.atHome())do c.bond=S(100,c.bond+1)end end
end
if(a.elapsed or 0)<q.gap then return end
local R={}if h then
R={'mice','wall'}if h.cond<=7 then R[#R+1]='leak';R[#R+1]='leak'end
if ab(h,'rent')then R[#R+1]='lodger'end
if ab(h,'garden')and(a.current()==9 or a.current()==8)then R[#R+1]='orchard';R[#R+1]='orchard'end
end
if b.cash>=600 and s.S(a.hero)then R[#R+1]='guests'end
if#R>0 and D(3)==1 then
local c=R[D(#R)]
if c~=q.last and g.push(c,{})then q.last=c;q.gap=(a.elapsed or 0)+35+D(30)end
end
end
function q.monthTax(b)local bD=-1
bD=bD+#X.allProps()return A(0,V((b.cash-q.free)*0.015))+A(0,bD)*4
end
local function bf(b,Z)
local h=q.here()if h then
if ab(h,'stove')and(a.current()>=11 or a.current()<=3)then b.energy=S(100,b.energy+5)end
if ab(h,'bed')then b.energy=S(100,b.energy+4)end
if ab(h,'kitchen')then b.satiety=S(100,b.satiety+5)end
if ab(h,'living')then b.mood=S(100,(b.mood or 60)+2)end
if ab(h,'gym')then b.stress=A(0,(b.stress or 0)-1)end
if ab(h,'plant')then b.mood=A(0,(b.mood or 60)-2)end
if ab(h,'power')then b.mood=S(100,(b.mood or 60)+2)end
if ab(h,'pipes')then b.stress=A(0,(b.stress or 0)-1)end
if ab(h,'bath')then b.stress=A(0,(b.stress or 0)-3)end
end
local K=a.current()if q.mon~=K then
if q.mon then
local bY=S(b.cash,q.monthTax(b))if bY>0 then b.cash=b.cash-bY;if Z then Z.tax=(Z.tax or 0)+bY end end
end
q.mon=K
end
end
local function c2()local h,n=q.target()if not h then a.screen=s.S(a.hero)and'housing'or'map';return end
a.House.screen(h,n)end
local function am()q.gap,q.mon,q.workDay,q.last=30,nil,-1,nil end
x.reg('home',{reset=am,day_step=bf,week_end=a8,extra=function()local ac={}for n,h in pairs(X.ownedHome)do if h.up then ac[n]=h.up end end
return{u=ac,g=q.gap,m=q.mon,w=q.workDay,l=q.last}end,setExtra=function(B)am()for n,ac in pairs(B.u or{})do if X.ownedHome[n]then X.ownedHome[n].up=ac end end
q.gap,q.mon,q.workDay,q.last=B.g or(a.elapsed or 0)+30,B.m,B.w or-1,B.l
end,screens={home_up=c2},})
end
