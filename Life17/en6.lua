local t=L17
do
local a=t.V
local J,V,v,U,H=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local d,aW=a.L,a.roll
local q,aL,ah,D=a.World,a.Civic,a.Know,a.Hero
local m={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cc=6
local function z(g)m.rng=(m.rng*16807+11)%100003
return 1+J(m.rng/7)%g
end
local function G(r)return r and d(r[1],r[2])or''end
local function b1(cv)local B,F,i=a.future(cv or 0);return i*12+F end
local ce={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function aU(g)return G(ce[(g-1)%12+1])..' '..J((g-1)/12)end
local bI={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function b4()return G(bI[aW((q.C(a.hero)or 1)*13,5,#bI)])end
local cn={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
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
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local cl={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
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
}local bg={cn,{},cl,aN}local aK={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function bm(s)local a1
for B,w in ipairs(ah.contacts)do if(not s or w.cid==s)and(not a1 or(w.trust or 0)>(a1.trust or 0))then a1=w end end
return a1
end
local be={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function bi(b,u,s)local K={}local function _(l)K[#K+1]=l end
if not u then return''end
if u.cash then
local y=v(-(b.cash or 0),u.cash);b.cash=b.cash+y
if y~=0 then _((y>0 and'+$'or'-$')..math.abs(y))end
end
for B,g in ipairs(be)do
local c=g[1]if u[c]then
local Q=b[c]or 0
local W=c=='health'and D.healthCap(b)or 100
b[c]=u[c]>0 and v(Q,V(W,Q+u[c]))or V(Q,v((c=='health'or c=='satiety')and 15 or 0,Q+u[c]))
local y=U(b[c]-Q)if y~=0 then _(d(g[2],g[3])..(y>0 and' +'or' ')..y)end
end
end
if u.rations then b.rations=(b.rations or 0)+u.rations;_(d(false,'ration +')..u.rations)end
if u.meds then b.meds=(b.meds or 0)+u.meds;_(d(false,'medicine +')..u.meds)end
if u.craft then D.gainCraft(b,u.craft[1],u.craft[2]);_(D.craftName(u.craft[1])..' +'..u.craft[2])end
if u.trust then
local w=bm(s)if w then w.trust=H((w.trust or 0)+u.trust,0,100);_(w.name..d(false,': trust ')..(u.trust>0 and'+'or'')..u.trust)end
end
return#K>0 and' ('..table.concat(K,', ')..')'or''end
local function a3()local E=q.city(a.hero)return b1(E and(E.class>=3 and 0 or E.class==2 and-1 or-4)or-4)end
local function bo(g)for B,L in ipairs(m.issues)do if L.n==g then return L end end end
local function bs(bA,g,cX)local al=q.Cities()for o=0,30 do
local A=aW(bA+o*7,g,#al)if not al[A].ghost and A~=cX then return A end
end
return q.S(a.hero)or 1
end
local function by(aI,g,ct,K)local c0,O=bg[aI],{}local i=J((g-1)/12)for o,h in ipairs(c0)do if i>=(h[3]or 0)and i<=(h[4]or 9999)then O[#O+1]=o end end
for Y=1,ct do
local o=O[(aW(aI*91,17,#O)+g*3+Y*1)%#O+1]local h=bs(g*11+aI*5+Y,3)K[#K+1]={aI,'T',o,h,bs(g*13+aI*7+Y,9,h),1+aW(g*5+Y,aI,8)}end
end
local function bP(g)local s=q.S(a.hero)or 1
local h={}local ag=a.Events
local ax=0
if ag then
for B,ay in ipairs(ag.list)do
if ax<2 then h[#h+1]={1,'E',ay.k,ay.cid or 0,ay.co or 0,ay.left};ax=ax+1 end
end
local ad=m.plan
if ad and ad.day>(a.elapsed or 0)and ax<2 then h[#h+1]={1,'F',ad.k,ad.cid};ax=ax+1 end
end
by(1,g,3-ax,h)local ap=a.Politics
local am=3
if ap then
if ap.mayorCid>0 then h[#h+1]={3,'H',1,ap.mayorCid,U(ap.approval[ap.mayorCid]or 55)};am=am-1
elseif ap.getFame(s)>=40 then h[#h+1]={3,'H',2,s,ap.getFame(s)};am=am-1
else h[#h+1]={3,'M',s,U(ap.approval[s]or(q.Cities()[s].support)or 56)};am=am-1 end
end
by(3,g,am,h)by(4,g,2,h)return h
end
local function cp(h,s,bS)local b6=d(false,'newspaper')local b0=a.Jobs and a.Jobs.findRegionalLeads(s,nil)or{}for o=1,V(5,#b0)do
local at=b0[o]h[#h+1]={2,'J',at.cid,at.sample.title,at.sample.weeklyPay,at.count,at.distKm}
ah.record(at.cid,'jobs',at.sample.title..' $'..at.sample.weeklyPay..d(false,'/wk'),b6,true,bS)end
local cO,cP=q.xy(a.hero)local bj,bk
for ar,E in ipairs(q.Cities())do
if not E.ghost and aL.econState(E).id=='decline'then
local A,i=q.xy(E.cells[1]);local y=math.abs(A-cO)+math.abs(i-cP)
if not bk or y<bk then bj,bk=ar,y end
end
end
if bj then h[#h+1]={2,'D',bj}end
local bD=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if bD[1]then ah.record(bD[1].cid,'edu',d(false,'University open ($')..bD[1].crs.fee..')',b6,true,bS)end
end
function m.buy()local s,E,b=q.S(a.hero),q.city(a.hero),a.person
if not s or not E or E.ghost then return false,d(false,'There is no stand here.')end
local g=a3()if bo(g)then m.view=g;return true end
if b.cash<1 then return false,d(false,'You need $1.')end
return t.tx(function()b.cash=b.cash-1
local L={n=g,a=bP(g),ad=(aW(7,3,#aK)+g)%#aK+1,c=s}cp(L.a,s,a.elapsed or 0)m.issues[#m.issues+1]=L
table.sort(m.issues,function(A,i)return A.n<i.n end)while#m.issues>cc do table.remove(m.issues,1)end
m.view=g
return true
end)end
local function a0(k)local al=q.Cities()local function au(ar)return al[ar]and q.title(al[ar])or'?'end
local function bq(ar)return q.title(q.Countries()[ar])end
local as=k[2]if as=='T'then
local L=bg[k[1]][k[3]]if not L then return'?',''end
local ba=al[k[4]]local a7=ba and ba.country or 1
local bw=al[k[5]]and al[k[5]].country or a7
if bw==a7 and#q.Countries()>1 then bw=a7%#q.Countries()+1 end
local c2={a=au(k[4]),b=au(k[5]),m=ba and aL.mayor(ba)or'?',n=tostring(k[6]),l=bq(a7),k=bq(bw)}
local function bW(r)return(G(r):gsub('{(%a)}',c2))end
return bW(L[1]),bW(L[2])elseif as=='E'or as=='F'then
local c=a.Events.KINDS[k[3]]if not c then return'?',''end
local b7=(k[4]or 0)>0 and au(k[4])or(k[5]or 0)>0 and bq(k[5])or'?'if as=='E'then return G(c.t)..' · '..b7,G(c.e)..d(false,' Weeks to go: ')..k[6]..'.',(k[4]or 0)>0 and k[4]or nil end
return d(false,'Expected: ')..G(c.t)..' · '..b7,d(false,'Our man on the spot is sure it starts within weeks. ')..G(c.e),k[4]elseif as=='J'then
return au(k[3])..' · $'..k[5]..d(false,'/wk'),k[4]..d(false,'. Openings: ')..k[6]..d(false,', about ')..k[7]..d(false,' km away.'),k[3]
elseif as=='D'then
return au(k[3])..d(false,' is losing jobs'),d(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif as=='M'then
local E=al[k[3]]local l=k[4]return d(false,'Mayor: ')..(E and aL.mayor(E)or'?'),au(k[3])..d(false,': about ')..H(U(l/10),1,9)..d(false,' in 10 are satisfied. ')..(l>=60 and d(false,'Hard to unseat.')or l>=45 and d(false,'An election could go either way.')or d(false,'People are waiting for a challenger.'))
elseif as=='H'then
local b=a.person
if k[3]==1 then
return d(false,'What they say of the mayor'),b.name..', '..au(k[4])..d(false,': support ')..k[5]..d(false,' of 100. ')..(k[5]>=55 and d(false,'The editors offer careful praise.')or d(false,'The editors print angry letters.'))
end
return d(false,'The person everyone talks about'),b.name..d(false,' is on everyone\'s lips. ')..au(k[4])..d(false,': will this be the next candidate for mayor?')
end
return'?',''end
local bc={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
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
}local function cR(b)local s,E=q.S(a.hero),q.city(a.hero)local l={}if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return{prison=true},s end
l[({'winter','spring','summer','autumn'})[J(a.current()%12/3)+1]]=true
if not E or E.ghost then l.road=true;return l,nil end
l.town=true
if a.modernTown(s)then l.modern=true elseif E.class<=2 and a.year<1985 then l.old=true end
if a.year>=1958 and(l.modern or a.year>=1975)then l.tv=true end
if a.year>=1996 then l.net=true end
l[E.class>=3 and'city'or'small']=true
local Y=a.Jobs and a.Jobs.current
if Y and Y.cid==s and a.weekday()<=5 then l.job=true end
local aM=a.Items
if aM and(aM.lease and(aM.lease.cid==nil or aM.lease.cid==s)or aM.ownedHome[s])then l.home=true elseif not b.tent then l.street=true end
local N=bm(s)if N and(N.trust or 0)>=35 then l.friend=true end
if(b.illness or 0)>0 then l.ill=true end
if a.Biz and a.Biz.hasFirmIn and a.Biz.hasFirmIn(s)then l.firm=true end
if a.Politics and a.Politics.mayorCid==s then l.mayor=true end
if b.cash<5 then l.poor=true elseif b.cash>=400 then l.rich=true end
return l,s
end
function m.happen(b,ab,cI)
local c3,s=cR(b)local o=cI
if not o then
local az={}for c,S in ipairs(bc)do
local O=not(S[3].cash and S[3].cash<0 and b.cash<-S[3].cash)if(b.illness or 0)>=2 and(S[3].energy or 0)<0 then O=false end
for C in S[1]:gmatch('%a+')do if not c3[C]then O=false end end
for B,P in ipairs(m.recent)do if P==c then O=false end end
if O then
az[#az+1]=c
if S[1]~='town'then az[#az+1]=c end
end
end
if#az==0 then return end
o=az[z(#az)]end
local S=bc[o]m.recent[#m.recent+1]=o
if#m.recent>16 then table.remove(m.recent,1)end
local N=bm(s)local Y=a.Jobs and a.Jobs.current
local E=q.Cities()[s or 0]local av=G(S[2]):gsub('{(%a)}',{f=N and N.name or'?',c=E and q.title(E)or'?',w=Y and Y.employer or d(false,'Work')})av=av..bi(b,S[3],s)a.log(d(false,'Incident'),av)
if ab then ab.diary=av end
return av
end
local function cu(b,ab)if not b.alive then return end
local g=b1(0)if g~=m.mon then
if m.mon==0 then m.rng=((a.seed or 1)*31+(b.birthY or 1900)*7+(b.startCid or 1))%99991+7 end
m.mon=g
if not m.plan and not a.noEvents and z(2)==1 then
local b_={'fair','building','fair','flood','epidemic'}local w=z(3)>1 and q.S(a.hero)or bs(g,21)if q.Cities()[w]and not q.Cities()[w].ghost then m.plan={k=b_[z(#b_)],cid=w,day=(a.elapsed or 0)+12+z(14)}end
end
end
m.gap=m.gap-1
if m.gap<=0 and z(4)==1 then m.gap=3;m.happen(b,ab)end
end
local function c9(b,ab)local ad,ag=m.plan,a.Events
if not ad or not ag or not b.alive or(a.elapsed or 0)<ad.day or ag.pending then return end
m.plan=nil
if a.noEvents or q.Cities()[ad.cid].ghost then return end
for B,ay in ipairs(ag.list)do if ay.k==ad.k and ay.cid==ad.cid then return end end
ag.spawn(ad.k,ad.cid)if ag.pending and ab then ab.stopReason=ag.title(ag.pending)..'.'end
end
local function cC()local s=q.S(a.hero)local g=a3()local L=bo(m.view or g)
local bO=a.go(s and'place'or'map')if not L then
m.view=nil
a.header(b4(),d(false,'Comes out once a month'))a.tabCount=nil
a.bold(16,166,aU(g),448,26)local i=210
if s then
i=a.wrap(d(false,'On the front page: ')..'«'..a0(bP(g)[1])..'».',i,444,26)+10
i=a.wrap(d(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),i,444,26)+16
a.btn(8,i,464,66,d(false,'Buy this issue for $1'),function()local O,F=m.buy();a.err=not O and F or nil;a.filter=1
end)i=i+80
else i=a.wrap(d(false,'No papers are sold out here.'),i,444,26)+10 end
if#m.issues>0 then
a.btn(8,i,464,58,d(false,'Reread the last issue'),function()m.view=m.issues[#m.issues].n;a.filter=1 end)end
a.bottom(bO)return
end
a.header(b4(),aU(L.n))a.tabs({d(false,'World'),d(false,'Jobs'),d(false,'Politics'),d(false,'Oddities')})
local i=214
for B,k in ipairs(L.a)do
if k[1]==a.filter then
local c5,cr,aH=a0(k)a.bold(16,i,c5,448,20)i=a.wrap(cr,i+28,aH and aH~=s and 310 or 444,23,4)if aH and aH~=s and q.Cities()[aH]then
a.btn(340,i-48,132,46,d(false,'Route'),function()a.sel=q.Cities()[aH].cells[1];a.screen='trip'end)
end
i=i+8;a.line(14,i,466,i);i=i+10
end
end
if a.filter==4 then
local X=aK[L.ad]a.bold(16,i,d(false,'Small ad'),448,18)i=a.wrap(G(X[1]),i+26,444,23)+6
if L.done then a.text(16,i,d(false,'You have already answered.'),448,18)elseif L.n~=g or not s then a.text(16,i,d(false,'This ad is out of date.'),448,18)
else
a.btn(8,i,464,58,G(X[2]),function()local b=a.person
if b.energy<X[4]+5 then a.err=d(false,'Not enough energy.');return end
if(X[5].cash or 0)<0 and b.cash<-X[5].cash then a.err=d(false,'Not enough money.');return end
t.tx(function()
if not a.Week.spend(X[3])then return false end
b.energy=b.energy-X[4];L.done=true
local aS=not X[7]or z(100)<=60
local u=aS and X[5]or{cash=(X[5].cash or 0)<0 and X[5].cash or nil}local l=(X[6]and G(aS and X[6]or X[7])or d(false,'Done.'))..bi(b,u,s)
a.log(d(false,'Small ad'),G(X[1])..' '..l)a.err=l
end)end)end
elseif a.filter==2 and i<230 then a.wrap(d(false,'Nobody is hiring now.'),i,444,26)end
local T
for o,A in ipairs(m.issues)do if A==L then T=o end end
if T>1 then a.btn(8,704,228,46,'‹ '..aU(m.issues[T-1].n),function()m.view=m.issues[T-1].n end)end
if T<#m.issues then a.btn(244,704,228,46,aU(m.issues[T+1].n)..' ›',function()m.view=m.issues[T+1].n end)elseif L.n<g and s then a.btn(244,704,228,46,d(false,'New issue ›'),function()m.view=g end)end
a.bottom(bO)
end
function m.fresh()return q.S(a.hero)~=nil and not bo(a3())end
m.monthName,m.headline=aU,function(L)return(a0(L.a[1]))end
m.DAILY,m.POOLS,m.ADS,m.article,m.current=bc,bg,aK,a0,a3
a.Press=m
local function an()m.issues,m.view,m.mon,m.plan,m.gap,m.recent={},nil,0,nil,3,{}end
m.fx=bi
t.reg('press',{reset=an,day_step=cu,week_end=c9,extra=function()return{i=m.issues,m=m.mon,p=m.plan,g=m.gap,r=m.recent,s=m.rng}end,
setExtra=function(A)an()m.issues,m.mon,m.plan,m.gap,m.recent=A.i or{},A.m or 0,A.p,A.g or 3,A.r or{}m.rng=A.s or m.rng
for o=#m.issues,1,-1 do local L=m.issues[o];if type(L)~='table'or not L.a or not aK[L.ad or 0]then table.remove(m.issues,o)end end
end,screens={press=cC},})
end
do
local a=t.V
local J,V,v,U,H=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local d=a.L
local q,ah,D=a.World,a.Know,a.Hero
local f={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}a.Scene=f
function f.dice(g)f.rng=(f.rng*16807+13)%100019
return 1+J(f.rng/7)%g
end
local z=f.dice
local function G(r)return r and d(r[1],r[2])or''end
local aN={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function f.cases(ai,af)
local g=ai:match('^%S+')or ai
if not a.ru or aN[g]then return aN[g]or g,aN[g]or g end
local l=g:match('^(.*)а$')if l then
local cK=not(l:match('г$')or l:match('к$')or l:match('х$')or l:match('ж$')or l:match('ш$')or l:match('ч$')or l:match('щ$'))return l..(cK and'ы'or'и'),l..'у'
end
l=g:match('^(.*)я$')if l then return l..'и',l..'ю'end
if af then return g,g end
l=g:match('^(.*)й$')or g:match('^(.*)ь$')if l then return l..'я',l..'я'end
return g..'а',g..'а'end
function f.say(r,h)h=h or{}local E=q.Cities()[h.c or q.S(a.hero)or 0]local bn,co=f.cases(tostring(h.n or''),h.f)
local l=G(r):gsub('{n}',tostring(h.n or'')):gsub('{g}',bn):gsub('{v}',co):gsub('{c}',E and q.title(E)or'?'):gsub('{m}',tostring(h.m or''))for B,c in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do l=l:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(aa)return aa..a.lower(c)end)end
l=l:gsub('{([^{}|]*)|([^{}|]*)}',h.f and'%2'or'%1')return(l:gsub('<([^<>|]*)|([^<>|]*)>',a.person and a.person.sex==2 and'%2'or'%1'))end
function f.add(cw)for c,y in pairs(cw)do f.defs[c]=y end end
function f.push(c,h)local y=f.defs[c]if not y or(a.noEvents and not y.must)then return false end
if a.jailed and a.jailed()and not y.jail and not y.must then return false end
for B,k in ipairs(f.q)do if k.k==c then return false end end
f.q[#f.q+1]={k=c,a=h or{}}a.dirty=true
return true
end
function f.fx(b,u,h)local K=a.Press and a.Press.fx(b,u,q.S(a.hero))or''
for c,aq in pairs(f.ext)do
if u[c]then local l=aq(b,u[c],h);if l then K=K..' '..l end end
end
return K
end
f.ext.tr=function(B,r,h)for B,w in ipairs(ah.contacts)do
if w.name==h.n then
w.trust=H((w.trust or 14)+r,0,100)return w.name..d(false,': trust ')..(r>0 and'+'or'')..r..'.'
end
end
end
f.ext.fame=function(B,r)local w=q.S(a.hero);if w and a.Politics then a.Politics.addFame(w,r);return d(false,'Fame ')..(r>0 and'+'or'')..r..'.'end end
f.ext.rec=function(b)b.hasRec=true;return d(false,'You have a recommendation.')end
function f.options(k)local y=f.defs[k.k]return type(y.o)=='function'and y.o(a.person,k.a)or y.o
end
function f.choose(o)local k,b=f.q[1],a.person
if not k or k.r then return false end
local ac=f.options(k)[o]if not ac then return false end
local u=ac[2]
if type(u)=='table'and(u.cash or 0)<0 and b.cash<-u.cash then
a.err=d(false,'Not enough money: ')..a.dollars(-u.cash);return false
end
return t.tx(function()local bb=''if type(u)=='function'then
local P=u(b,k.a)if P==false then return false end
bb=type(P)=='string'and P or''elseif u then bb=f.fx(b,u,k.a)end
local y=f.defs[k.k]local a8=ac[3]and f.say(ac[3],k.a)or''if a.Odds then a.Odds.xp(1)end
k.r=a8..(a8~=''and bb~=''and'\n'or'')..bb
if k.r==''then k.r=d(false,'So it was done.')end
if not y.quiet then a.log(f.say(y.t,k.a),f.say(ac[1],k.a)..(a8~=''and'. '..a8 or'.'))end
return true
end)end
function f.close()t.tx(function()table.remove(f.q,1)end)if f.q[1]then a.screen='scene';return end
local P=a.Week and a.Week.lastReport
a.screen=P and not P.seen and'week_report'or(q.S(a.hero)and'place'or'map')local aq=f.after;f.after=nil;if aq then aq()end
end
local function cD()local k=f.q[1]if not k or not f.defs[k.k]then f.q={};a.screen=q.S(a.hero)and'place'or'map';return end
local y=f.defs[k.k]a.header(f.say(y.t,k.a))local aZ=k.a.n and k.a.n~=''and not y.thing and type(k.a.n)=='string'and k.a.f~=nil
local a6=aZ and k.a.k and a.Family and a.Family.kids[k.a.k]local function bV(b2)a.card(8,68,116,124)if type(a6)=='table'and a6.n==k.a.n then a.Face.draw(13,74,1.06,a.Face.kid(a6),a.Family.kidAge(a6),b2)else a.Face.who(13,74,1.06,{name=k.a.n,cid=k.a.c,fem=k.a.f and true or false},b2)end
end
if k.r then
local i=aZ and v(204,a.wrapAt(k.r,136,76,332,27))+24 or a.wrap(k.r,100,444,30)+24
if aZ then bV(1)end
a.btn(8,v(i,300),464,70,d(false,'Go on'),f.close)return
end
local i=aZ and v(200,a.wrapAt(f.say(y.x,k.a),136,76,332,27))or a.wrap(f.say(y.x,k.a),92,444,29)
if aZ then bV()end
if y.more then local F=y.more[(a.year+#k.k)%#y.more+1];i=a.wrap(f.say(F,k.a),i+8,444,27)end
i=i+20
for o,ac in ipairs(f.options(k))do
a.btn(8,i,464,66,f.say(ac[1],k.a),function()f.choose(o)end)i=i+75
end
end
local bd={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}f.add({newyear={t={false,'New Year'},x={false,'{c} stayed up until dawn. There is a tree with paper chains in the square, and every window smells of pie.'},
more={{false,'The town hall clock struck thirteen. Nobody objected.'},{false,'The snow came exactly at midnight, as if ordered.'},{false,'The children wished for a holiday until spring. So did the adults.'}},
o={{{false,'Set a table for the neighbours · $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{false,'There were not enough chairs, so people sat on crates. They left by noon.'}},
{{false,'Keep it quiet and look back'},{stress=-14,mood=5},{false,'You wrote down three things that went well. There were four.'}},{{false,'Deliver presents for pay'},{cash=7,energy=-18,mood=4},{false,'Twenty-six doors and twenty-six glasses of fruit punch.'}}}},
thaw={t={false,'Farewell to winter'},x={false,'A straw winter is burning on the common. The pancakes are hot, the snow is wet and two men already argue who is stronger.'},
more={{false,'The straw figure looks like the mayor. By chance, they say.'},{false,'The river ice cracked like a cannon and everyone cheered.'}},
o={{{false,'Climb the pole for the boots'},function(b,h)local O=z(10)<=(b.stats[1]+b.stats[5]+1)/2
return f.fx(b,O and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},h)..(O and d(false,' The boots are yours! Too big, so you sold them at once.')or d(false,' You were a hand short of the boots. At least everyone saw.'))end},
{{false,'Eat pancakes while they last'},{satiety=40,mood=8},{false,'You lost count after seven.'}},{{false,'Make peace with people'},{trust=10,stress=-8},{false,'On this day people hurry to apologise first. You were in time.'}}}},
labour={t={false,'Labour Day'},x={false,'A banner hangs across the street and the band practises the same march. Mills and workshops are shut: nobody works today but the baker.'},
more={{false,'An old worker tells how they won the free Sunday. There used to be none.'},{false,'The flag-bearer took a wrong turn and the march ended in a blind alley. They sang there.'}},
o={{{false,'March in the front row'},{fame=6,mood=8,energy=-8},{false,'A photographer took your picture. You blinked.'}},{{false,'Plant trees with the neighbours'},{trust=8,energy=-12,mood=8,craft={8,2}},{false,'Ten lime trees. There will be shade for the grandchildren.'}},
{{false,'Sleep through it'},{energy=25,stress=-8},{false,'The best tribute to labour there is.'}}}},fires={t={false,'Night of bonfires'},x={false,'The shortest night. Bonfires burn outside {c}, the young weave garlands and the old pretend they came for herbs.'},
more={{false,'They say a fern flower brings riches. People mostly find nettles.'},{false,'Mist lies on the water, and voices from the other bank sound like yours.'}},
o={{{false,'Jump over the fire'},{mood=16,stress=-10,trust=5,energy=-6},{false,'Your sole smoked a little, but the flight was beautiful.'}},{{false,'Gather healing herbs'},{meds=1,health=3,energy=-8},{false,'An old woman corrected you: "That is not St John\'s wort, that is its neighbour."'}},
{{false,'Look for the fern flower'},function(b,h)local aS=z(12)==1
return f.fx(b,aS and{cash=25,mood=10}or{mood=5,energy=-8},h)..(aS and d(false,' There was a purse under the fern. Nobody knows whose.')or d(false,' No flower. But you saw the sun come up.'))end}}},
fair={t={false,'Harvest fair'},x={false,'You would not know the square: carts, honey, piglets, a carousel pulled by a donkey. Even people who need nothing are haggling.'},
more={{false,'The winning pumpkin came in two wheelbarrows. The second carried its owner\'s pride.'},{false,'A strongman lifts an anvil and asks people not to tell his mother.'}},
o={{{false,'Stock up for winter · $8'},{cash=-8,rations=5,mood=4},{false,'Flour, bacon, dried apples. The seller added a handful of nuts.'}},{{false,'Sell your own craft'},function(b,h)
local W=0
for B,r in pairs(b.crafts or{})do W=v(W,r)end
local g=3+J(W/5)+z(4)return f.fx(b,{cash=g,energy=-16,fame=3},h)..d(false,' By evening the stall was empty.')end},{{false,'Bet $5 on the piglet race'},function(b,h)
if b.cash<5 then a.err=d(false,'You need $5.');return false end
local b8=z(5)<=2
return f.fx(b,{cash=b8 and 8 or-5,mood=8},h)..(b8 and d(false,' Yours came first. The others stopped to eat.')or d(false,' Yours ran to the trough and considered the job done.'))end}}},
memory={t={false,'Remembrance Day'},x={false,'There is no music in {c} today. People stand by the stone with names and take turns reading them aloud.'},
more={{false,'One name was read twice: the grandson came late and had not heard.'},{false,'The wind put out all the candles but one. They lit the rest from it.'}},
o={{{false,'Read names with the others'},{trust=6,stress=-6,fame=3},{false,'The last name was the same as yours. You read it louder.'}},{{false,'Remember your own'},{stress=-10,mood=4},{false,'You stood in silence for a long time. It did not get easier, but steadier.'}},
{{false,'Give $5 to the widows'},{cash=-5,fame=8,mood=8},{false,'The box was made by a carpenter to whom nobody came back.'}}}},})function f.nextHoliday()local F,y=a.current(),a.day
for B,S in ipairs(bd)do if S[1]>F or(S[1]==F and S[2]>y)then return G(S[4])..', '..string.format('%02d.%02d',S[2],S[1])end end
return G(bd[1][4])..', 01.01'end
local aO={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}f.WORK=aO
function f.workNow(F)local K={}
F=F or a.current()local s=a.World.S(a.hero)local cU=s and a.modernTown(s)for o,C in ipairs(aO)do
if cU and(C[3][2]=='Cutting river ice'or C[3][2]=='Wood and coal round the yards')then
elseif(C[1]<=C[2]and F>=C[1]and F<=C[2])or(C[1]>C[2]and(F>=C[1]or F<=C[2]))then K[#K+1]=o end
end
return K
end
local ci={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function f.playWork(o)local C,b,c=aO[o],a.person,ci[o]if not c or not a.Gigs then return f.doWork(o)end
if f.workDay==a.elapsed or b.energy<C[5]+5 then return f.doWork(o)end
if a.Hands.cur and not a.Hands.cur.stars then a.screen='hands';return false end
if not a.Week.spend(C[4]*60)then return false end
return t.tx(function()f.workDay=a.elapsed
a.Gigs.NAMES.season,a.Gigs.ENDS.season=C[3],function(w,ao,cJ)f.doWork(cJ.w,ao);return f.workMsg end
return a.Hands.gig(c,{id='season',w=o,lv=1+o%2,back='season_work'})end)end
function f.doWork(o,ao)local C,b=aO[o],a.person
if not ao and f.workDay==a.elapsed then a.err=d(false,'Enough seasonal work for today.');return false end
if not ao and b.energy<C[5]+5 then a.err=d(false,'Not enough energy. Get some sleep.');return false end
if not ao and not a.Week.spend(C[4]*60)then return false end
return t.tx(function()f.workDay=a.elapsed
b.energy=v(0,b.energy-C[5])
local u,av=C[6],C[7]if u=='fish'then
local g=ao or z(4)-1
u={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}av=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[g]end
if ao and ao~=1 and u.cash then local j={};for h,aa in pairs(u)do j[h]=aa end;j.cash=v(1,U(u.cash*({0.5,1,1.3,1.7})[ao+1]));u=j end
local l=G(av)..' '..f.fx(b,u,{})if C[8]and z(100)<=C[8]then l=l..d(false,' You got hurt: ')..f.fx(b,{health=-7},{})end
b.satiety=v(0,b.satiety-C[4]*2)f.workMsg=l
return true
end)end
local bJ={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function cF()if not q.S(a.hero)then a.screen='map';return end
local am=a.Week.minutesLeft()a.header(d(false,'Seasonal work'),G(bJ[a.season]or bJ[1])..d(false,' · free ')..v(0,J(am/60))..d(false,' h'))local i=a.wrap(f.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for B,o in ipairs(f.workNow())do
local C=aO[o]a.card(8,i,464,62,function()f.playWork(o)end)a.bold(18,i+7,G(C[3]),440,20)local cZ=type(C[6])=='table'and((C[6].cash and' · $'..C[6].cash or'')..(C[6].rations and d(false,' · rations +')..C[6].rations or''))or d(false,' · a catch')
a.text(18,i+34,C[4]..d(false,' h · energy -')..C[5]..cZ..(C[8]and d(false,' · risky')or''),440,17)i=i+69
end
a.text(16,i+6,d(false,'Next holiday: ')..f.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
end
local bh={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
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
}f.VIL=bh
local function bF(I)return(a.seed%97+I.cid*5+I.slot)%#bh+1 end
f.vilOf=bF
for o,r in ipairs(bh)do
f.defs['v'..o..'a']={t=r[1],x=r[2],o=r[3]}f.defs['v'..o..'b']={t=r[1],x=r[4],o=r[5]}end
f.add({quarrel={t={false,'A quarrel'},x={false,'{n} walks past without a greeting. Someone repeated your words to {him|her}. The words were not yours, but the hurt is real.'},
more={{false,'It seems to be about a shovel you supposedly never returned.'},{false,'They say you laughed at {his|her} hat. The hat is indeed funny.'},{false,'The root of it is a birthday that you forgot.'}},
o={{{false,'Explain at once'},function(b,h)local O=z(10)<=4+J((b.stats[5]or 5)/2);if not O then f.cold(h)end;return f.fx(b,O and{tr=4,stress=2}or{tr=-12,stress=5},h)..(O and d(false,' You laughed and shook hands.')or d(false,' It only got worse, one word after another.'))end},
{{false,'Pay back in kind'},function(b,h)f.cold(h);return f.fx(b,{tr=-20,stress=-3,mood=-4},h)end,{false,'A lot was said, and said well. Now it is quiet.'}},{{false,'Let it cool down'},function(b,h)f.cold(h);return f.fx(b,{tr=-7},h)end,{false,'Sometimes time is a friend too, though a slow one.'}}}},
peace={t={false,'Making up'},x={false,'{n} sits on the bench by your door, picking at the wood. "That was silly," {he|she} says. "I brought apples."'},
o={{{false,'Sit down and take an apple'},{tr=20,mood=10,stress=-10,satiety=5},{false,'The apples were sour. You ate them all.'}},{{false,'Accept, but remember'},{tr=8,stress=-3},{false,'A thin peace, but without splinters.'}}}},
})function f.cold(h)local l=h.key and f.vil[h.key];if l then l.q=a.elapsed or 0 end end
local function c6()local s,x=q.S(a.hero),a.elapsed or 0
if not s or not a.Social or x<f.vnext or a.noEvents then return end
local aV=a.Social.townPeople(s)
if#aV==0 then return end
local aA=z(#aV)for o=1,#aV do
local I=aV[(aA+o)%#aV+1]local bp=s..':'..I.slot
local l=f.vil[bp]or{s=0}local h={n=I.name,f=I.fem,c=s,key=bp}local aD
if l.q then aD=x-l.q>=21 and'peace'or nil;if aD then l.q=nil end
elseif l.s==0 and I.trust>=30 then aD='v'..bF(I)..'a';l.s=1
elseif l.s==1 and I.trust>=60 then aD='v'..bF(I)..'b';l.s=2
elseif l.s>=1 and I.trust>=45 and z(16)==1 then aD='quarrel'end
if aD and f.push(aD,h)then f.vil[bp]=l;f.vnext=x+14+z(14);return end
end
end
local function an()f.q,f.done,f.vil,f.vnext,f.workDay,f.workMsg={},{},{},20,-1,nil
f.rng=1+(a.seed or 1)%99991
end
t.reg('scenes',{reset=an,day_step=function(b)f.workMsg=nil
if not q.S(a.hero)or(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then return end
local y,F=a.future(1)for B,S in ipairs(bd)do if S[1]==F and S[2]==y then f.push(S[3],{c=q.S(a.hero)})end end
end,week_end=function(b)if b.alive and(a.EduLaw and a.EduLaw.prisonDays or 0)<=0 then c6()end end,extra=function()return{q=f.q,v=f.vil,n=f.vnext,w=f.workDay,r=f.rng}end,
setExtra=function(A)an()f.q,f.vil,f.vnext,f.workDay,f.rng=A.q or{},A.v or{},A.n or(a.elapsed or 0)+7,A.w or-1,A.r or f.rng
for o=#f.q,1,-1 do local k=f.q[o];if type(k)~='table'or not f.defs[k.k or'']then table.remove(f.q,o)elseif not k.a then k.a={}end end
end,screens={scene=cD,season_work=cF},})
end
do
local a=t.V
local J,V,v,U,H,aP=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp,t.math.abs
local d=a.L
local q,D,f=a.World,a.Hero,a.Scene
local z=f.dice
local function G(r)return d(r[1],r[2])end
local function x()return a.elapsed or 0 end
local n={}a.Odds=n
local p
local function a2()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
p=a2()function n.get()return p end
local function aG()local b=a.person;if b and b.name then local C=(b.birthY or 0)*400+(b.m or 1)*31+(b.day or 1);if p.w and p.w~=C then p=a2()end;p.w=C end;if not p.b and b and b.stats then p.b={};for c=1,6 do p.b[c]=b.stats[c]or 5 end end;return p.b or{5,5,5,5,5,5}end
function n.s(c)local b=a.person
local g=b and b.stats and b.stats[c]or 5
if not b then return g end
if c~=5 and(b.energy or 50)<20 then g=g-1 end
if c<=3 and((b.illness or 0)>=2 or b.inj)then g=g-2 elseif(b.illness or 0)==1 and c<=2 then g=g-1 end
if c<=2 and(b.satiety or 50)<15 then g=g-1 end
if(c==4 or c==6)and(b.stress or 0)>=80 then g=g-1 end
return H(g,1,10)end
local bf={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}n.PERK=bf
function n.has(ar)return p.k[ar]==true end
function n.level()aG();return p.l,p.x,40+p.l*30,p.f end
function n.xp(g)if not a.person or not a.person.alive then return end
aG();p.x=p.x+v(0,U(g))while p.l<18 and p.x>=40+p.l*30 do
p.x=p.x-(40+p.l*30);p.l=p.l+1;p.f=p.f+1
local l=d(false,'Level ')..p.l..d(false,'! You may learn a new skill: Affairs, Development.')a.log(d(false,'Experience'),l);n.said=l;p.up=1
end
end
function n.canLearn(j)if p.k[j[1]]then return false,d(false,'Already learned.')end
if(a.person.stats[j[2]]or 0)<j[3]then return false,d(false,'Needed: ')..a.lower(D.statNames()[j[2]])..' '..j[3]..'.'end
if p.f<1 then return false,d(false,'No skill points. A new level gives one.')end
return true
end
function n.learn(j)local O,F=n.canLearn(j);if not O then a.err=F;return false end
return t.tx(function()p.k[j[1]]=true;p.f=p.f-1;p.up=nil;a.log(d(false,'Experience'),d(false,'A new skill: ')..G(j[4])..'.');return true end)end
local cf={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function n.nick()local b,W=a.person,1
for c=2,6 do if b.stats[c]>b.stats[W]then W=c end end
local aJ=a.Street and a.Street.get()or{};local cj=a.Ring and a.Ring.get()or{}if(cj.w or 0)>=8 then return d(false,'The fighter')elseif(aJ.rep or 0)>=50 then return d(false,'Terror of the streets')elseif(aJ.jobs or 0)>=12 then return d(false,'The shadow')end
return G(cf[W])end
local be={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function aw(R,aX,cS,cL)local g,aj=R,{}for B,P in ipairs(aX)do
local r,ai=P[1],P[2]if P.k then r,ai=(n.s(P.k)-5)*P.w,be[P.k]end
r=U(r);g=g+r
if r~=0 then aj[#aj+1]={r,ai,#aj}end
end
table.sort(aj,function(h,aa)if aP(h[1])==aP(aa[1])then return h[3]<aa[3]end;return aP(h[1])>aP(aa[1])end)return U(H(g,cS or 3,cL or 92)),aj
end
n.calc=aw
function n.why(aj,g)local E={}for c=1,V(g or 3,#aj)do E[#E+1]=G(aj[c][2])..(aj[c][1]>0 and' +'or' -')..aP(aj[c][1])end
return table.concat(E,', ')end
local function aR(s)return a.Politics and a.Politics.getFame(s)or 0 end
n.fame=aR
function n.fameWord(s)local g=aR(s)return g>=50 and d(false,'you are loved here')or g>=15 and d(false,'people speak well of you')or g>-15 and d(false,'hardly anybody knows you')or g>-50 and d(false,'people speak ill of you')or d(false,'you are feared here')
end
function n.caught(s,R)local b,E=a.person,q.Cities()[s or 0]local aJ=a.Street and a.Street.get()or{cop={},heat={},rep=0}local cN=a.Street and a.Street.heat(s)or 0
local N=aR(s)return aw(R,{{((E and E.d and E.d.safe or 5)-5)*4,{false,'order in the town'}},
{cN/4,{false,'you are wanted'}},{aJ.cop[s or 0]and-18 or 0,{false,'the station is bought'}},{N<0 and-N/6 or-N/10,N<0 and{false,'a bad name'}or{false,'a good name'}},{-D.craftLevel(b,24)/8,{false,'drill'}},{-(aJ.jobs or 0)/4>-8 and-(aJ.jobs or 0)/4 or-8,{false,'experience'}},
{n.has('trace')and-10 or 0,{false,'no traces'}},{(D.trait(b,'scar')and 5 or 0)+(D.trait(b,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function n.talk(s,R,c4)local b=a.person;local N=aR(s)
return aw(R,{{k=5,w=5},{k=4,w=1},{N/4,N<0 and{false,'a bad name'}or{false,'a good name'}},{n.has('charm')and 10 or 0,{false,'life of the party'}},{(c4 or 0)/3,{false,'trust'}},{a.Items and a.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{D.trait(b,'scar')and-4 or 0,{false,'the scar'}},{D.trait(b,'record')and-4 or 0,{false,'a record'}},},3,95)end
function n.scare(s,R)local b=a.person;local N=aR(s)return aw(R,{{k=1,w=4},{k=5,w=2},{-N/3,N<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(a.Street and a.Street.get().rep or 0)/3,{false,'a street name'}},{D.craftLevel(b,24)/8,{false,'drill'}},{D.trait(b,'scar')and 6 or 0,{false,'the scar'}},{n.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function n.fight(R,cW)
local b=a.person
return aw(R,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{D.craftLevel(b,24)/4,{false,'drill'}},{b.inj and-15 or 0,{false,'an injury'}},cW},4,94)end
function n.run(R)return aw(R,{{k=3,w=4},{k=2,w=4},{a.Maim and(a.Maim.has(a.person,'blind')and-40 or a.Maim.has(a.person,'leg')and-25)or 0,{false,'a lasting injury'}},{D.trait(a.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function n.sneak(R)return aw(R,{{k=3,w=5},{k=6,w=3},{n.has('soft')and 12 or 0,{false,'a soft step'}},{D.trait(a.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function n.prey()local b=a.person
return U(H(100-(n.s(5)-5)*9-(n.s(1)-5)*6-(n.s(6)-5)*4-D.craftLevel(b,24)/3-(a.Street and a.Street.get().rep or 0)/2+(D.age(b)>=60 and 20 or 0),20,190)*(n.has('sense')and 0.6 or 1))
end
function n.hit(g)return z(100)<=g end
local cb=3
function n.cap(c)local Z=D.age(a.person)local g=V(10,aG()[c]+cb)if c<=3 then g=g-v(0,J((Z-42)/8))elseif c==6 then g=g-v(0,J((Z-55)/10))end
return v(2,g)end
local function bC(c,Q,g)a.log(g>Q and d(false,'Growth')or d(false,'The years'),D.statNames()[c]..': '..Q..' → '..g..'.')end
function n.grow(c,bz)local b=a.person
if not b or not b.stats then return false end
local Q=b.stats[c];p.d[c]=x()if Q>=n.cap(c)then p.p[c]=V(p.p[c],60);return false end
p.p[c]=p.p[c]+v(1,U(bz))if p.p[c]>=100 then p.p[c]=0;b.stats[c]=Q+1;bC(c,Q,Q+1);return true end
return false
end
function n.sink(c,bz)local b=a.person
local Q=b.stats[c]p.p[c]=p.p[c]-bz
if p.p[c]<0 then
if Q>2 then p.p[c]=70;b.stats[c]=Q-1;bC(c,Q,Q-1);return true end
p.p[c]=0
end
return false
end
function n.step(c)local b=a.person
local Z=D.age(b)
local g=(12-b.stats[c])*0.9
if c<=3 then g=g*(Z<30 and 1.2 or Z<45 and 1 or Z<60 and 0.65 or 0.4)end
if(b.illness or 0)>0 or b.inj then g=g*0.4 end
return v(1,U(g))end
local a_={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function n.train(c)local b=a.person
if p.t==x()then a.err=d(false,'Enough for today: one grows while asleep.');return false end
if b.inj and c<=3 then a.err=d(false,'Heal the injury first.');return false end
if b.energy<a_[c][3]+10 then a.err=d(false,'No strength. Get some sleep.');return false end
if b.stats[c]>=n.cap(c)then a.err=d(false,'This is your ceiling. From here one only keeps in shape.');p.d[c]=x()end
if not a.Week.spend(60)then return false end
return t.tx(function()p.t=x();b.energy=b.energy-a_[c][3]local g=n.step(c)if c==4 then p.bk=p.bk+1 end
if c<=2 then b.satiety=v(0,b.satiety-5)end
n.xp(3);n.said=G(a_[c][2])..(n.grow(c,g)and' '..D.statNames()[c]..d(false,' is up!')or'')
return true
end)end
function n.read(g)p.bk=p.bk+(g or 1)end
function n.knows()local b=a.person
local g=v(n.s(4)*10+(n.has('trade')and 15 or 0),n.s(4)*6+V(40,p.bk*2),D.craftLevel(b,9)*2+30,D.craftLevel(b,11)*2+30)return g>=70 and v(5,45-U((g-70)*0.8))or nil
end
function n.guess(g,bA)local k=n.knows()if not k then return nil end
local aT=g*(100+(a.roll(bA or 1,977,2*k+1)-k-1)/2)/100
local P=aT>=400 and 50 or aT>=80 and 10 or aT>=20 and 5 or 1
return v(1,U(aT*(100-k/2)/100/P)*P),v(2,U(aT*(100+k/2)/100/P)*P)
end
function n.birthday(b)local Z=b.age or D.age(b);aG()local function M(c,aA,cG)if Z>=aA and(Z-aA)%cG==0 then
if x()-(p.d[c]or 0)<60 and z(2)==1 then a.log(d(false,'The years'),D.statNames()[c]..d(false,': the years gave way to exercise.'));return end
if b.stats[c]>2 then local Q=b.stats[c];b.stats[c]=Q-1;bC(c,Q,Q-1)end
end
end
M(1,46,4);M(2,48,4);M(3,50,5);M(6,58,6);M(4,74,6)end
local function bG(b)if not b.alive or not b.stats then return end
aG()if(b.illness or 0)>=2 then n.sink(1,12);n.sink(2,18)end
for B,k in ipairs(b.ail or{})do if(k.s or 1)>=2 then n.sink(2,6);n.sink(1,4);break end end
if b.satiety<12 then n.sink(1,8)end
for c=1,6 do if b.stats[c]>aG()[c]and x()-(p.d[c]or 0)>(c<=3 and 70 or 180)then n.sink(c,c<=3 and 5 or 2)end end
end
local cm={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function cE(i)local b=a.person
local bt=D.statNames()for c=1,6 do
a.card(8,i,464,70)a.bold(18,i+5,bt[c]..' '..b.stats[c],190,19)a.text(206,i+7,b.stats[c]>=n.cap(c)and d(false,'the ceiling')or d(false,'ceiling ')..n.cap(c),90,16)a.text(300,i+7,G(a_[c][1]),166,15,true)
a.box(18,i+32,270,12);a.ink(20,i+34,J(266*H(p.p[c],0,100)/100),8)a.text(18,i+48,G(cm[c]),272,14)a.btn(300,i+28,166,39,b.stats[c]>=n.cap(c)and d(false,'Keep fit')or'+'..n.step(c)..'%',function()n.train(c)end)i=i+72
end
a.wrap(n.said or d(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),i+2,444,20,2)
end
local function cB(i)local b,bt=a.person,D.statNames()local h,aa=a.pager(610,#bf,6)for c=h,aa do
local j=bf[c];local bv=p.k[j[1]]a.card(8,i,464,62,function()n.learn(j)end)if bv then a.box(11,i+3,458,56);a.box(12,i+4,456,54)end
a.bold(20,i+7,(bv and'● 'or'○ ')..G(j[4]),270,20)
a.text(296,i+9,bv and d(false,'learned')or bt[j[2]]..' '..b.stats[j[2]]..'/'..j[3],168,16)a.text(20,i+35,G(j[5]),440,16)i=i+66
end
end
local function cx()local b=a.person;local cQ,A,bu,bl=n.level()a.header(d(false,'Development'),n.nick()..d(false,' · level ')..cQ..d(false,' · experience ')..A..d(false,' of ')..bu)
a.box(16,72,448,14);a.ink(18,74,J(444*V(A,bu)/bu),10)a.wrap(d(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..bl..'.',94,444,21,2)
a.tabs({d(false,'Training'),bl>0 and d(false,'Skills: ')..'+'..bl or d(false,'Skills')})if a.filter==1 then cE(208)else cB(208)end
a.bottom(a.back)end
t.reg('odds',{reset=function()p=a2();n.said=nil end,week_end=bG,
extra=function()return p end,setExtra=function(A)p=a2();for c,r in pairs(A or{})do p[c]=r end end,deal_cards=function(aQ)aQ[#aQ+1]={d(false,'Development: level ')..n.level()..(p.f>0 and d(false,' · a new skill!')or''),function()n.said=nil;a.open('train',p.f>0 and 2 or 1)end}end,
screens={train=cx},})
end
do
local a=t.V
local J,V,v,U,H=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local d=a.L
local q,aL,ah,D,ae,f=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not f then return end
local z,b5=f.dice,f.say
local e={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=e
local cd={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local ca={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function G(r)return d(r[1],r[2])end
local function x()return a.elapsed or 0 end
function e.kidAge(c)return J((x()-c.b)/365)end
local function aF(A)return a.year-A.by end
local function bB(ai,af)local l=ai:match('%S+$')or''if a.ru then
local R=l:gsub('а$','')
if R:match('ов$')or R:match('ев$')or R:match('ёв$')or R:match('ин$')then l=af and R..'а'or R end
local bL=l:match('^(.*)ский$')or l:match('^(.*)ская$')if bL then l=bL..(af and'ская'or'ский')end
end
return l
end
e.surname=bB
local function a5()local b=a.person;return b.housing~='none'and b.homeCid==q.S(a.hero)and q.S(a.hero)or nil end
function e.together()return e.p and e.p.st>=2 and e.p.cid==q.S(a.hero)end
local function aY()local K={};for B,c in ipairs(e.kids)do if not c.away then K[#K+1]=c end end;return K end
e.atHome=aY
f.ext.love=function(B,r)if e.p then e.p.love=H(e.p.love+r,0,100);return d(false,'Closeness ')..(r>0 and'+'or'')..r..'.'end end
f.ext.bond=function(B,r,h)local c=e.kids[h.k or 0];if c then c.bond=H(c.bond+r,0,100);return c.n..d(false,': closeness ')..(r>0 and'+'or'')..r..'.'end end
f.ext.kidcraft=function(B,r,h)local c=e.kids[h.k or 0];if c then c.craft=r end end
f.ext.kidedu=function(B,r,h)local c=e.kids[h.k or 0];if c then c.edu=v(c.edu or 1,r)end end
f.ext.away=function(B,B,h)local c=e.kids[h.k or 0];if c then c.away=true end end
function e.canCourt(I)local b=a.person
return not e.p and I.trust>=45 and D.age(b)>=18 and math.abs(I.age-D.age(b))<=20
end
function e.court(I)local b=a.person
if not e.canCourt(I)then return false end
if b.cash<4 then a.err=d(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return t.tx(function()b.cash=b.cash-4
local O=z(100)<=20+I.trust/2+(b.stats[5]or 5)*4-(D.trait(b,'scar')and 8 or 0)if not O then
f.ext.tr(b,-4,{n=I.name})a.Social.lastLine=b5({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=I.name})
b.mood=H((b.mood or 60)-6,0,100)return true
end
e.p={n=I.name,f=I.fem,cid=I.cid,by=a.year-I.age,role=I.role,craft=I.craftId,love=35,st=1,seen=x()}a.log(d(false,'Family'),I.name..d(false,': first date.'))f.push('love_first',{n=I.name:match('^%S+')or I.name,f=I.fem,c=I.cid})
a.screen='scene'return true
end)end
local function br(c1)local j=e.p
if not j then return end
local g=j.n
e.p,e.due,e.want=nil,nil,false
for B,w in ipairs(ah.contacts)do if w.name==g then w.trust=V(w.trust or 14,25)end end
a.log(d(false,'Family'),g..': '..c1)
end
local function bK(af,aE,ai)local y,F=a.day,a.current()local c={n=ai,f=af,b=x()-aE*365,by=a.year-aE,m=F,d=V(y,28),bond=aE>0 and 35 or 60,done=aE,edu=1}e.kids[#e.kids+1]=c
e.due,e.want=nil,false
a.log(d(false,'Family'),d(false,'The family now has ')..ai..'.')
return#e.kids
end
local function b3(af,o)return G((af and ca or cd)[(o-1)%8+1])end
local function bX(af,aA)for o=0,7 do
local g,bE=b3(af,aA+o),false
for B,c in ipairs(e.kids)do bE=bE or c.n==g end
if not bE then return g end
end
return b3(af,aA)
end
local function c8()return{{{false,'A feast for the whole street · $40'},function(b,h)if b.cash<40 then a.err=d(false,'You need $40.');return false end
e.p.st=3
for B,w in ipairs(ah.contacts)do if w.cid==q.S(a.hero)then w.trust=H((w.trust or 14)+6,0,100)end end
return f.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},h)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(b,h)if b.cash<5 then a.err=d(false,'You need $5.');return false end
e.p.st=3
return f.fx(b,{cash=-5,mood=18,stress=-12,love=14},h)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
f.add({love_first={must=true,t={false,'An evening for two'},x={false,'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
o={{{false,'Walk to the door'},{love=8,mood=14,stress=-10},{false,'"See you tomorrow," you both said. It was tomorrow already.'}},{{false,'Tell everything about yourself'},{love=12,stress=-6},{false,'{n} listens without looking away. The hardest part turned out to be the easiest.'}},
{{false,'Make {him|her} laugh'},{love=10,mood=16},{false,'The watchman shook his stick at you. You ran like children.'}}}},wedding={must=true,t={false,'The wedding'},x={false,'{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'},o=c8},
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
o={{{false,'Ask {him|her} to stay'},function(b,h)if e.p and z(100)<=40+(b.stats[5]or 5)*4 then e.p.love=32;e.p.seen=x();return d(false,'The suitcase went back on the wardrobe. It is the last time, and you both know it.')end
br(d(false,'you are no longer together.'));b.mood=v(0,(b.mood or 50)-25);b.stress=H((b.stress or 0)+18,0,100)return d(false,'The door closed quietly. That is how it closes when the matter is settled.')end},
{{false,'Help to carry the suitcase'},function(b,h)br(d(false,'you parted kindly.'));b.mood=v(0,(b.mood or 50)-15)return d(false,'At the station you talked about the weather. The train was on time.')end}}},
expecting={must=true,t={false,'There will be more of us'},x={false,'{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
o={{{false,'Hug and dance in the kitchen'},{love=14,mood=22,stress=-8},{false,'The neighbours below knocked. You knocked back.'}},{{false,'Start building a cradle'},{love=10,energy=-12,craft={4,4}},{false,'The cradle rocks slightly sideways. But it is solid.'}},
{{false,'Admit that you are scared'},{love=12,stress=-6},{false,'"Me too," says {n}. Being afraid is easier together.'}}}},born={must=true,t={false,'A name'},x={false,'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
o=function(B,h)local K={}for o=0,1 do
local g=bX(h.f,(h.i or 1)+o*3)K[#K+1]={{g,g},function(b)bK(h.f,0,g);b.mood=H((b.mood or 60)+25,0,100);if e.p then e.p.love=H(e.p.love+10,0,100)end;return d(false,'Now there is ')..g..d(false,' in the house. Nobody will sleep for a year.')end}
end
return K
end},adopt={must=true,t={false,'The orphanage'},quiet=true,x={false,'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
o={{{false,'Hand over a tool and wait'},function(b,h)if b.cash<25 then a.err=d(false,'You need $25 for papers and clothes.');return false end
b.cash=b.cash-25
local o=bK(h.f,h.m,h.n);e.kids[o].craft=6
b.mood=H((b.mood or 60)+18,0,100)return b5({false,'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'},h)end},
{{false,'Leave: you are not ready'},{stress=5},{false,'The engine hit the floor behind you. You did not look back.'}}}},k1={t={false,'The first step'},x={false,'{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
o={{{false,'Catch {him|her}'},{bond=8,mood=12},{false,'Four steps and your hands. Then twenty more times.'}},{{false,'Let {him|her} get there alone'},{bond=5,mood=12},{false,'{n} reached the window and slapped it: mine.'}}}},
k3={t={false,'A cough at night'},x={false,'{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
o={{{false,'Run for the doctor · $10'},{cash=-10,bond=8,energy=-14},{false,'The doctor came in a coat over pyjamas. In time.'}},{{false,'Give medicine from the bag'},function(b,h)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;return f.fx(b,{bond=8,stress=6},h)end,{false,'By dawn {n} asked about breakfast. The best question in the world.'}},{{false,'Give tea and stay awake'},{energy=-30,stress=14,bond=10},{false,'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'}}}},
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
o={{{false,'Study further · $45'},{cash=-45,bond=10,kidedu=3},{false,'Letters from college come on Wednesdays. Each asks for jam.'}},{{false,'Teach your own craft'},function(b,h)
local W,aC=8,0
for w,r in pairs(b.crafts or{})do if r>aC then W,aC=w,r end end
local c=e.kids[h.k or 0];if c then c.craft,c.lv=W,v(12,J(aC*0.5))end
return f.fx(b,{bond=12,energy=-8},h)end,{false,'The first piece came out crooked. You put it where everyone can see it.'}},
{{false,'"Listen to yourself"'},{bond=8,kidcraft=15},{false,'{n} was silent for a week and then said: "I will write for a newspaper."'}}}},k18={t={false,'A suitcase by the door'},x={false,'{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
o={{{false,'Give $30 for the road'},{cash=-30,bond=14,away=1,mood=-4},{false,'The train left. You kept waving for a long time, by then only at the signal.'}},{{false,'Hug and let go'},{bond=8,away=1,mood=-6},{false,'At home you can hear the clock now.'}},{{false,'Ask {him|her} to stay near'},{bond=-2,mood=4},{false,'{n} stayed. The suitcase is under the bed, still packed.'}}}},
k_letter={t={false,'A letter from {n}'},x={false,'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
o={{{false,'Write a long answer'},{bond=8,stress=-8},{false,'You meant to write three lines. It came to six pages.'}},{{false,'Send $10'},{cash=-10,bond=7},{false,'A month later the money came back: "Buy yourself a coat."'}},{{false,'Invite {him|her}'},{bond=10,mood=14,energy=-5},{false,'{n} came for two days and mended everything that creaked.'}}}},
k_help={t={false,'Help from the children'},x={false,'{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},o={{{false,'Accept'},{cash=24,bond=4,mood=8},{false,'Accepting turned out harder than giving.'}},{{false,'Take just enough for tea'},{cash=4,bond=9,mood=10},{false,'You drank tea until midnight.'}}}},
kin_ill={t={false,'A telegram from home'},x={false,'"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},o={{{false,'Send $20 for a doctor'},function(b,h)if b.cash<20 then a.err=d(false,'You need $20.');return false end;b.cash=b.cash-20;e.cure(h.n,92);b.mood=H((b.mood or 60)+4,0,100)end,{false,'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}},
{{false,'Send medicine'},function(b,h)if(b.meds or 0)<1 then a.err=d(false,'You have no medicine.');return false end;b.meds=b.meds-1;e.cure(h.n,80)end,{false,'The parcel took four days. You counted each one.'}},
{{false,'Write that you will come later'},function(b,h)e.cure(h.n,55);b.stress=H((b.stress or 0)+10,0,100)end,{false,'"Later" is a good word. Only a long one.'}}}},kin_parcel={t={false,'A parcel from home'},x={false,'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
o={{{false,'Put the socks on at once'},{rations=2,mood=14,stress=-8},{false,'One is longer than the other. Nothing is warmer.'}},{{false,'Send back $8 and a letter'},{rations=2,cash=-8,mood=16,stress=-10},{false,'{n} hid the money and read the letter to the neighbours.'}}}},
kin_help={t={false,'The roof at home leaks'},x={false,'{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
o={{{false,'Send $12 for the roof'},{cash=-12,mood=10},{false,'The basin now holds flowers.'}},{{false,'Ask the neighbours to help'},{energy=-5,stress=3},{false,'They mended it for one evening and one dinner. You will hear about that dinner.'}}}},
kin_dead={must=true,t={false,'A black border'},x={false,'{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
o={{{false,'Go to say goodbye · $10'},{cash=-10,stress=6,mood=-14,energy=-10},{false,'More people stood at the grave than you expected. Each told a story.'}},{{false,'Light a candle here'},{mood=-16,stress=4},{false,'The candle burned steadily to the end.'}}}},
kin_house={must=true,t={false,'The key to the house'},quiet=true,x={false,'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
o={{{false,'Keep the house'},function(b,h)ae.addProp(h.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{false,'There are marks of your height on the door frame. The last is from age twelve.'}},{{false,'Sell it'},function(b)b.cash=b.cash+120;b.mood=v(0,(b.mood or 60)-8);return'+$120'end,{false,'The buyer promised not to cut down the apple tree.'}}}},
})function e.cure(g,cs)for B,c in ipairs(e.kin)do if c.n==g then c.sick=z(100)>cs and x()+20+z(30)or nil end end
end
function e.weekCost()local w=0
for B,c in ipairs(aY())do local h=e.kidAge(c);w=w+(h<7 and 2 or h<16 and 3 or 1)end
return w
end
function e.weekIncome()
local j=e.p
if not j or j.st<2 then return 0 end
local bN=false
for B,c in ipairs(aY())do if e.kidAge(c)<3 then bN=true end end
local c7=aL.meanWeeklyWage(q.Cities()[j.cid])or 20
return bN and 0 or v(1,U(c7*0.2))end
local cg={1,3,5,7,9,11,13,15,18}
local ch={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bG(b,ab)if not b.alive then return end
local j=e.p
local bQ,bZ=e.weekCost(),e.weekIncome()b.cash=b.cash+bZ
local bx=V(b.cash,bQ);b.cash=b.cash-bx
if ab then ab.family=(ab.family or 0)+bZ-bx end
if bx<bQ then
for B,c in ipairs(aY())do c.bond=v(0,c.bond-3)end
if j then j.love=v(0,j.love-3)end
b.stress=H((b.stress or 0)+6,0,100)if ab then ab.note=d(false,'There was not enough for the children\'s food and shoes.')end
end
if j then
local bY=x()-(j.seen or 0)local bM=j.cid~=q.S(a.hero)if bY>21 or(bM and bY>10)then j.love=v(0,j.love-(bM and 3 or 2))elseif j.st>=2 and j.love<90 then j.love=j.love+1 end
if j.love<=12 and f.push('leaving',{n=j.n:match('^%S+')or j.n,f=j.f,c=j.cid})then return end
if j.st==2 and j.love>=75 and not j.asked and e.together()and f.push('wedding',{n=j.n:match('^%S+')or j.n,f=j.f})then j.asked=x();return end
if j.asked and x()-j.asked>120 then j.asked=nil end
end
if e.due and x()>=e.due and(not j or e.together())then
e.due=nil
if f.push('born',{f=z(2)==1,i=z(8)})then return end
e.due=x()end
for o,c in ipairs(e.kids)do
local h=e.kidAge(c)for B,T in ipairs(cg)do
if h>=T and c.done<T and not c.away then
c.done=T
if h<=T+1 and f.push('k'..T,{n=c.n,f=c.f,k=o})then return end
end
end
end
if x()<e.gap then return end
local ak={}if e.together()then for B,l in ipairs(ch)do ak[#ak+1]={l,{n=j.n:match('^%S+')or j.n,f=j.f}}end end
for o,c in ipairs(e.kids)do
if c.away and e.kidAge(c)>=18 then ak[#ak+1]={(c.bond>=60 and b.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=o}}end
end
for B,c in ipairs(e.kin)do
if not c.sick then
local M=aF(c)>=62
ak[#ak+1]={M and z(2)==1 and'kin_ill'or z(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=b.home}}end
end
if#ak>0 and z(3)==1 then
local k=ak[z(#ak)]if k[1]~=e.last and f.push(k[1],k[2])then e.last=k[1];e.gap=x()+26+z(24)end
end
end
local function cV(b)local j=e.p
if j and e.want and not e.due and e.together()and j.love>=50 and(j.f and true or false)~=(b.sex==2)then
if v(j.f and aF(j)or 0,b.sex==2 and D.age(b)or 0)<45 and z(4)==1 then
e.due=x()+250+z(25);e.want=false
f.push('expecting',{n=j.n:match('^%S+')or j.n,f=j.f})end
end
for o=#e.kin,1,-1 do
local c=e.kin[o]local h=aF(c)if(c.sick and x()>=c.sick)or(h>=70 and z(1000)<=(h-66)*2)then
if not f.push('kin_dead',{n=c.n,f=c.f,c=b.home})then break end
table.remove(e.kin,o)
if#e.kin==0 then
b.noKin=true
f.push('kin_house',{c=b.home})ae.syncHousing()end
break
end
end
end
function e.heirs()local K={}for o,c in ipairs(e.kids)do if e.kidAge(c)>=1 then K[#K+1]=o end end
table.sort(K,function(h,aa)return e.kids[h].b<e.kids[aa].b end)
return K
end
function e.continueAs(o)local M,c=a.person,e.kids[o]if not M or M.alive or not c then return false end
return t.tx(function()local a9=v(0,16*365+4-(x()-c.b))local aE=J(a9/365)if a9>0 then
local da=a.year
local y,F,i=a.future(a9)
a.day=y;a.date(F);a.year=i;a.elapsed=x()+a9
for db=da+1,i do t.emit('year_end',db)end
end
local Z=e.kidAge(c)local l={}for Y=1,6 do l[Y]=H(J(((M.stats or{})[Y]or 5)/2+2.5)+z(3)-2,2,9)end
local bR={}if c.craft then bR[c.craft]=c.lv or 14 end
local b={name=c.n..' '..bB(M.name,c.f),sex=c.f and 2 or 1,age=Z,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=l,home=M.homeCid and M.homeCid>0 and M.homeCid or M.home,startCid=q.S(a.hero)or M.home,familyTier=M.cash>=400 and 3 or M.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=v(6,J(M.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=v(1,M.bagType or 1),tent=M.tent,skills={work=10,nav=10,drive=0,count=l[4]*4},crafts=bR,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local cM,cH,cq,bT=ae.ownedHome,ae.flats,ae.bag,a.Under and a.Under.deadNpcs
for B,g in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local F=t.mods[g]if F then
if F.reset then F.reset()elseif F.unpack then F.unpack(nil)end
if F.setExtra then F.setExtra({})end
end
end
ae.ownedHome,ae.flats,ae.bag=cM,cH,cq
if bT then a.Under.deadNpcs=bT end
for B,w in ipairs(ah.contacts)do w.trust=v(12,J((w.trust or 14)*0.5))end
local aB,j={},e.p
if j and a.year-j.by<80 then aB[1]={n=j.n,f=j.f,by=j.by};b.noKin=false;b.home=j.cid end
for Y,ac in ipairs(e.kids)do
if Y~=o then local w=ah.addContact(ac.n..' '..bB(M.name,ac.f),ac.f and d(false,'sister')or d(false,'brother'),b.home,0);w.trust=H(40+J(ac.bond/3),40,80)end
end
local bn=e.gen+1
e.p,e.kids,e.kin,e.due,e.want,e.gap,e.gen=nil,{},aB,nil,false,x()+30,bn
f.q={}a.person=b
local T=b.home
if q.Cities()[T]and not q.Cities()[T].ghost then a.hero=q.cityHex(T)end
b.start=a.hero;b.startCid=q.S(a.hero)or T
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
q.updateRoutes()ae.syncHousing()if a.Past then
a.Past.before={{c.by,d(false,'Parent: ')..M.name..d(false,'. Childhood was spent in this very house.')},{a.year,d(false,'Inheritance: ')..a.dollars(b.cash)..d(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d(false,'Independent life begins after a parent: ')..M.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d(false,'A new generation'),b.name..d(false,', ')..Z..d(false,' y. Life goes on.')..(aE>0 and d(false,' Years passed: ')..aE..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local ck={{false,'dating'},{false,'living together'},{false,'married'}}local function cY(b,j)local a4=q.S(a.hero)==j.cid
local aX={}local function _(E,aq)aX[#aX+1]={E,aq}end
_(d(false,'Evening together · 2 h, $3'),function()if not a4 then a.err=j.n..d(false,' lives in ')..q.title(q.Cities()[j.cid])..'.';return end
if j.day==x()then a.err=d(false,'You have already spent this evening together.');return end
if b.cash<3 then a.err=d(false,'You need $3.');return end
if not a.Week.spend(120)then return end
t.tx(function()b.cash=b.cash-3;j.day,j.seen=x(),x();j.love=H(j.love+5,0,100);b.mood=H((b.mood or 60)+8,0,100);b.stress=v(0,(b.stress or 0)-10)end)
a.err=d(false,'A good evening. Closeness +5.')end)_(a4 and d(false,'A present · $8, once a week')or d(false,'A letter and a present · $8'),function()if(j.gift or-9)>x()-7 then a.err=d(false,'There was a present this week already.');return end
if b.cash<8 then a.err=d(false,'You need $8.');return end
t.tx(function()b.cash=b.cash-8;j.gift,j.seen=x(),x();j.love=H(j.love+8,0,100)end)a.err=d(false,'Closeness +8.')end)if j.st==1 then
_(d(false,'Live together'),function()
if not a4 or not a5()then a.err=d(false,'You need a home in the same town.');return end
if b.housing=='rent'and ae.lease and ae.lease.kind=='dorm'then a.err=d(false,'A dormitory does not take couples.');return end
if j.love<60 then a.err=d(false,'Too early: closeness 60 is needed.');return end
t.tx(function()j.st=2;j.love=H(j.love+6,0,100);a.log(d(false,'Family'),j.n..d(false,': we live together now.'))end)end)
else
if not a4 and a5()then
_(d(false,'Ask to move here'),function()if j.love<50 then a.err=d(false,'Closeness 50 is needed.');return end
if b.cash<15 then a.err=d(false,'Moving costs $15.');return end
t.tx(function()b.cash=b.cash-15;j.cid=q.S(a.hero);j.love=j.love-5;j.seen=x();a.log(d(false,'Family'),d(false,'The family moved to ')..q.title(q.Cities()[j.cid])..'.')end)end)end
if(j.f and true or false)~=(b.sex==2)then
_(e.due and d(false,'Expecting a child')or e.want and d(false,'Want a child: yes')or d(false,'Want a child: no'),function()if e.due then a.err=d(false,'Weeks left: ')..v(1,J((e.due-x())/7));return end
t.tx(function()e.want=not e.want end)end)end
end
_(d(false,'Part'),function()a.confirm(d(false,'Part?'),d(false,'This cannot be undone. The children stay with you.'),function()t.tx(function()br(d(false,'you parted.'))end);a.screen='family'end,d(false,'Part'))
end)return aX
end
local function cy()local b=a.person
a.header(d(false,'Family'),e.gen>1 and d(false,'generation ')..e.gen or nil)local i,j=72,e.p
if j then
a.card(8,i,88,94);a.Face.who(11,i+5,0.8,{name=j.n,fem=j.f or false,age=aF(j),cid=j.cid},j.love>=70 and 1 or j.love<30 and 2 or nil)
a.bold(106,i+4,j.n..', '..aF(j),360,22)a.text(106,i+34,G(ck[j.st]),360,17)a.text(106,i+60,d(false,'Closeness ')..j.love,130,17);a.box(240,i+64,226,12);a.ink(242,i+66,J(222*H(j.love,0,100)/100),8)i=i+102
for B,P in ipairs(cY(b,j))do a.btn(8,i,464,48,P[1],P[2]);i=i+54 end
else
i=a.wrap(d(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),i,444,24)+8
end
a.line(14,i+2,466,i+2);i=i+10
local g=#e.kids
local c_=v(1,J((570-i)/56))local h,aa=a.pager(650,g,V(c_,5))for o=h,aa do
local c=e.kids[o]a.card(8,i,464,50,function()e.sel=o;a.screen='kid'end)a.Face.draw(12,i+2,0.41,a.Face.kid(c),e.kidAge(c))a.bold(62,i+13,c.n..', '..e.kidAge(c),146,20)
a.text(210,i+15,c.away and d(false,'lives apart')or d(false,'at home'),130,16)a.box(346,i+18,90,12);a.ink(348,i+20,J(86*c.bond/100),8)a.bold(446,i+8,'›',22,28)i=i+56
end
local aB={}for B,c in ipairs(e.kin)do aB[#aB+1]=c.n..' ('..aF(c)..')'end
if g==0 then i=a.wrap(#aB>0 and d(false,'Parents: ')..table.concat(aB,', ')..'.'or d(false,'Your parents are gone.'),i,444,22)+4 end
local E=q.city(a.hero)if E and(E.class or 1)>=2 and g<5 and(a5()and(b.housing=='own'or(j and j.st>=2)))then
a.btn(8,V(i,592),464,50,d(false,'Adopt a child'),function()if e.adoptDay and x()-e.adoptDay<30 then a.err=d(false,'The orphanage sees you once a month.');return end
local N=z(2)==1
t.tx(function()e.adoptDay=x();f.push('adopt',{n=bX(N,z(8)),f=N,m=3+z(6)})end)
if f.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local bH={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function cA()local b,c=a.person,e.kids[e.sel]
if not c then a.screen='family';return end
local h=e.kidAge(c)a.header(c.n..', '..h,(c.f and d(false,'born ')or d(false,'born '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),h,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d(false,'Closeness ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,J(326*H(c.bond,0,100)/100),8)local i=a.wrapAt((h<7 and d(false,'For now the lessons are a spoon, stairs and words.')or d(false,'Education: ')..G(bH[c.edu or 1])..'.')
..(c.craft and' '..d(false,'Drawn to a trade: ')..D.craftName(c.craft)..'.'or'')..d(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
i=v(i,212)if c.away then
a.btn(8,i,464,62,d(false,'Write a letter · 30 min'),function()if(c.day or-9)>x()-7 then a.err=d(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
t.tx(function()c.day=x();c.bond=H(c.bond+4,0,100)end)
a.err=d(false,'Closeness +4.')end)else
local function b9(cT,bU,aq)return function()if not a5()then a.err=d(false,'The children are at home and you are away.');return end
if c.day==x()then a.err=d(false,'Enough for today: bedtime.');return end
if b.energy<bU+5 then a.err=d(false,'Not enough energy.');return end
if not a.Week.spend(cT)then return end
t.tx(function()c.day=x();b.energy=b.energy-bU;aq()end)end
end
a.btn(8,i,464,62,h<10 and d(false,'Play · 1 h')or d(false,'Walk and talk · 1 h'),b9(60,4,function()c.bond=H(c.bond+4,0,100);b.stress=v(0,(b.stress or 0)-8);b.mood=H((b.mood or 60)+6,0,100);a.err=d(false,'Closeness +4, stress -8.')end))
if h>=8 then
a.btn(8,i+70,464,62,d(false,'Teach your craft · 2 h'),b9(120,10,function()local W,aC=8,0
for w,r in pairs(b.crafts or{})do if r>aC then W,aC=w,r end end
if c.craft~=W then c.craft,c.lv=W,0 end
c.lv=V(v(5,J(aC*0.7)),(c.lv or 0)+1);c.bond=H(c.bond+2,0,100)
a.err=D.craftName(W)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function cz()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d(false,'Who goes on'))local i=a.wrap(d(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for g,o in ipairs(e.heirs())do
if g<=5 then
local c=e.kids[o]a.card(8,i,464,70,function()e.continueAs(o)end)a.bold(20,i+9,c.n..', '..e.kidAge(c),400,22)a.text(20,i+40,G(bH[c.edu or 1])..(c.craft and' · '..D.craftName(c.craft)or'')..d(false,' · closeness ')..c.bond,410,17)
a.bold(446,i+18,'›',22,28)i=i+78
end
end
a.btn(8,706,464,58,d(false,'Back'),a.go('bio_end'))end
local function an()e.p,e.kids,e.kin,e.want,e.due,e.gap,e.gen,e.sel,e.last,e.adoptDay,e.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function e.begin(b)an()f.rng=1+(a.seed*7+11)%99991
if b.noKin then return end
local Z=D.age(b)for o,N in ipairs({true,false})do
local h=Z+19+z(14)if h<78 and not(b.noDad and not N)then e.kin[#e.kin+1]={n=N and d(false,'Mother')or d(false,'Father'),f=N,by=a.year-h}end
end
end
t.reg('family',{reset=an,week_end=bG,day_step=function(b)local F=a.current()if e.mon~=F then if e.mon then cV(b)end;e.mon=F end
end,extra=function()return{p=e.p,k=e.kids,o=e.kin,w=e.want,d=e.due,g=e.gap,n=e.gen,l=e.last,a=e.adoptDay,m=e.mon}end,
setExtra=function(A)an()e.p,e.kids,e.kin,e.want,e.due=A.p,A.k or{},A.o or{},A.w or false,A.d
e.gap,e.gen,e.last,e.adoptDay,e.mon=A.g or(a.elapsed or 0)+20,A.n or 1,A.l,A.a,A.m
if not A.o and a.person and(a.elapsed or 0)>0 then e.begin(a.person)end
end,deal_cards=function(aQ)local j,g=e.p,#aY()aQ[#aQ+1]={d(false,'Family: ')..(j and j.n..(g>0 and d(false,', children at home: ')..g or'')or g>0 and d(false,'children at home: ')..g or#e.kin>0 and d(false,'parents')or d(false,'nobody yet')),a.go('family')}
end,screens={family=cy,kid=cA,heir=cz},})
end
