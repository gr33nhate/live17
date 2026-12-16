local F=L17
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,bi,N,b6,E,bC=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local D=E.dice
local function G(w)return c(w[1],w[2])end
local q={own={},before={},life={},seen={},ruin=nil}a.Past=q
local bH,cd
local function B()return a.elapsed or 0 end
local function au(j)local t=p.Countries()[j];return t and p.title(t)or'?'end
local function bS(b,V,x)return b.sex==2 and x or V end
local bE={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local ap={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function q.world()local aI=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bH and cd==aI then return bH end
local P,aG={},p.Countries()local j=#aG
for i=1,4 do
local h=a.base-84+(i-1)*20+W(i,901,13)if W(i,902,100)<=(i==4 and 85 or 72)and j>0 then
local m,z=W(i,903,j),nil
for O=0,j-1 do local s=(m+O+W(i,904,j))%j+1;if s~=m and(not z or aG[m].adj and aG[m].adj[s])then z=s;if aG[m].adj and aG[m].adj[s]then break end end end
local g=H(a.base-1,h+1+W(i,905,5))if h<a.base-1 then P[#P+1]={k='war',y=h,e=g,a=m,b=z,w=z and(W(i,906,2)==1 and m or z)or m,why=W(i,907,#bE)}end
end
end
for i=1,3 do
if W(i,911,100)<=80 then local h=a.base-76+(i-1)*25+W(i,912,18);if h<a.base then P[#P+1]={k='flu',y=h,e=H(a.base-1,h+W(i,913,2)-1),nm=W(i,914,#ap)}end end
if W(i,915,100)<=70 then local h=a.base-70+(i-1)*24+W(i,916,16);if h<a.base then P[#P+1]={k='slump',y=h,e=H(a.base-1,h+1+W(i,917,3))}end end
end
for t=1,j do
for i=1,2 do if W(t*10+i,921,100)<=45 then local h=a.base-66+(i-1)*32+W(t*10+i,922,26);if h<a.base then P[#P+1]={k='hunger',y=h,e=h,a=t}end end end
end
table.sort(P,function(s,h)if s.y==h.y then return s.k<h.k end;return s.y<h.y end)bH,cd=P,aI
return P
end
local function de(g)return g.y==g.e and tostring(g.y)or g.y..'-'..g.e end
function q.eventText(g)if g.k=='war'then
if not g.b then return c(false,'Civil war, ')..au(g.a)end
return c(false,'War: ')..au(g.a)..c(false,' against ')..au(g.b)..', '..G(bE[g.why or 1])..c(false,'. Winner: ')..au(g.w)elseif g.k=='flu'then return G(ap[g.nm])..c(false,', an epidemic in every country')
elseif g.k=='slump'then return c(false,'World crisis, the factories stand idle')end
return c(false,'Crop failure and hunger, ')..au(g.a)end
local function az(g,t)return g.k=='war'and(g.a==t or g.b==t)or g.k=='hunger'and g.a==t or g.k=='flu'or g.k=='slump'end
function q.recentWar(t,dn)local a7
for I,aT in ipairs({q.world(),q.own})do for I,g in ipairs(aT)do if g.k=='war'and az(g,t)and a.year-g.e<=dn then a7=g end end end
return a7
end
local b3={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local cA={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function q.makeRuin(d)local v=p.Cities()[d]local b1=q.recentWar(v.country,9)local i=b1 and'war'or({'quake','fire','flood'})[W(d,931,3)]q.ruin={cid=d,k=i,y=b1 and b1.e or a.base-1,n=v.pop}local az=#q.before+1;while az>1 and q.before[az-1][1]>q.ruin.y do az=az-1 end
table.insert(q.before,az,{q.ruin.y,p.title(v)..': '..G(b3[i])})v.basePop=v.basePop or v.pop
v.live=r(60,aa(v.pop*0.42));v.children,v.seniors=nil,nil
end
function q.ruinText(d)local C=q.ruin
if not C or C.cid~=d or q.ruinLevel(d)<=0 then return nil end
return G(cA[C.k])..', '..C.y,G(b3[C.k])..c(false,' Before that ')..a.num(C.n)..c(false,' people lived here.')end
function q.ruinLevel(d)for I,V in ipairs(bC.mods)do if V.cid==d and V.ruin and V.left>0 then return aa(100*V.left/V.total)end end
return 0
end
local function da(v,A)local Y=q.ruinLevel(v.id or 0)if Y<=0 or v.ghost then return end
for i,U in pairs(v.services)do
local c0=i==1 and Y<85 or i==10 or i==4 and Y<70 or i==3 and Y<55 or i==16 or Y<25
ai.setOpen(v,i,c0 and r(1,U.open-aa(U.open*Y/130))or 0)
end
end
local cF={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local bA={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
lame={fam=3,unfit=1,child={9,{false,'Fell off a horse. The leg healed in its own way.'}}},face={fam=3,last={2,{false,'A fire in the house. Carried out last, too late for the face.'}}},
lungs={fam=2,unfit=1,jobs={{3,{false,'at the mill, by the furnaces'}},{6,{false,'with the machines in the workshop'}}},last={1,{false,'A cough from the mill smoke. The doctor wrote "change of air" and underlined it twice.'}}},
deaf={unfit=1,jobs={{7,{false,'at a watchmaker\'s'}}},child={6,{false,'A fever took the hearing. The world grew quiet and the fingers grew clever.'}}},debt={fam=1,noDad=1,last={0,{false,'Father died. He left a name, a hat with a hole and a $180 debt.'}}},
prison={stop=3,last={2,{false,'The trial. Two years behind bars counting bricks: there are 4112.'}}},heir={last={0,{false,'A letter from a notary: a distant aunt has left a house. Never heard of the aunt before.'}}},
refugee={last={0,{false,'The border at night, one bundle shared with a neighbour. The neighbour turned back.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{false,'Discharged. They let you keep the coat and took the boots.'}}},
sailor={fam=2,jobs={{26,{false,'as a deckhand on the Seagull'}},{6,{false,'in the engine room of the Seagull'}}},last={0,{false,'The Seagull was laid up. So was the crew.'}}},
outcast={fam=3,edu=3,who={false,'a factory owner'},jobs={{16,{false,'as honorary secretary of a charity'}},{11,{false,'in father\'s office: signatures, visits, dinners'}}},last={0,{false,'A quarrel with father before guests. The will was changed by dessert.'}}},
artist={fam=1,jobs={{5,{false,'Painted signs and stage sets'},0,1},{5,{false,'Painted cups at a penny a piece'},0,1}},last={1,{false,'A creditor took the best picture for a $12 debt.'}}},
exile={fam=2,edu=3,jobs={{13,{false,'as a teacher of literature'}},{15,{false,'at a newspaper, a column on manners'}}},last={0,{false,'One article, one hearing, one suitcase. Deported.'}}},
farmer={fam=1,who={false,'farmers'},jobs={{8,{false,'on the family land with grandfather'}}},last={1,{false,'Grandfather died. He left a field, a cow and a mortgage.'}}},
}local b5={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function q.noDad(aH)return bA[aH]and bA[aH].noDad~=nil end
function q.compose(b,d,aH)local an,bZ,o=aH=='plain',aH=='soldier',bA[aH]or{}
if o.fam then b.familyTier=o.fam end
if o.only then b.edu=o.only elseif o.edu or b.familyTier==3 then b.edu=r(o.edu or 2,b.edu or 1)end
q.before,b.vet,b.noDad={},nil,nil
local P=q.before
local bU=p.Cities()[b.home]local aG=bU.country
local M=b.birthY
local db=M*13+(b.day or 1)*31+(b.m or 7)*7+b.stats[1]*3+b.stats[4]+(a.hr or 1)%997
local i=0
local function C(j)i=i+1;return W(db+i*17,940+i%37,j)end
local function L(h,be,ba)P[#P+1]={h,c(be,ba)}end
local Q=bS(b,'','а')local function U(V,x)return bS(b,V,x)end
local ci=b.familyTier or 2
local bw=ci==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[C(3)]or ci==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[C(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[C(3)]
bw=o.who or bw
L(M,'Родил'..U('ся','ась')..' в г. '..p.title(bU)..', в семье '..G(bw)..'.','Born in '..p.title(bU)..', the child of '..tostring(bw[2])..'.')local aV,aQ,av,aX=o.orphan~=nil,false,nil,nil
local a0=0
local function bs(w)local n=G(w);if a.ru then n=n:gsub('{a}',Q):gsub('{им}',U('им','ей'))end;return n end
if o.child then P[#P+1]={M+o.child[1],bs(o.child[2])}end
if aV then L(M+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local aT={}for I,g in ipairs(q.world())do if az(g,aG)and g.e>=M and g.y<a.year then aT[#aT+1]=g end end
local function c3(g)return g.k=='war'and g.b~=nil and g.w~=aG end
local cr=false
local function cq(h)if cr then return end
cr=true
if(b.edu or 1)>=2 then L(H(h,M+16),'Окончил'..Q..' школу.','Finished school.')else L(H(h,M+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function di(g,aq)aQ=true
local n,x=r(g.y,M+18),g.e
av,aX=n,x
local aB=C(5)if b.sex==2 and aB<=2 then aB=3 end
local aw=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[aB]
if b.sex==2 and aB==3 then aw={false,'as a nurse'}end
if(b.edu or 1)>=3 and not o.edu and n<=M+22 and C(100)<=70 then
b.edu=2
L(n,'Учил'..U('ся','ась')..' в колледже, но война не дала закончить: фронт, '..G(aw)..'.','Was at college, but the war cut it short: the front, '..tostring(aw[2])..'.')
else L(n,'Война: '..au(g.a)..(g.b and' и '..au(g.b)or'')..'. Уш'..U('ёл','ла')..' на фронт, '..G(aw)..'.','War: '..au(g.a)..(g.b and' and '..au(g.b)or'')..'. Went to the front, '..tostring(aw[2])..'.')end
local bh=r(1,x-n+1)N.gainCraft(b,24,H(46,16+bh*6+(aB==2 and 8 or 0)))
if aB==3 then N.gainCraft(b,12,14)elseif aB==4 then N.gainCraft(b,6,12);N.gainCraft(b,19,12)elseif aB==5 then N.gainCraft(b,17,14)end
b.stats[2]=H(10,b.stats[2]+1)local am=bZ and 60 or C(100)if am<=28 then
L(H(x,n+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if an then b.health=84 end
elseif am<=38 and an then
L(H(x,n+1),'Контузия под обстрелом. С тех пор плохо спит'..U('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');b.traits.shell=true;b.stress=26
elseif am<=44 and an then
L(H(x,n+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');b.traits.lame=true
end
local cx=not c3(g)local aZ=C(100)<=24+(aB==2 and 14 or 0)b.vet={y=x,w=cx and 1 or 0,m=aZ and 1 or 0}if cx then L(x,'Победа. Вернул'..U('ся','ась')..(aZ and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(aZ and' with a medal: people greet you first.'or': veterans are respected here.'))
else L(x,'Война проиграна. Вернул'..U('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..U('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for I,g in ipairs(aT)do
local aq=g.y-M
local ca=g.e-M
if g.k=='war'then
local aL=b.familyTier==3
if ca<16 then
local f=C(100)if aL and(f>40 or not an)then L(r(M+1,g.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif an and f<=12 and not aV then
aV=true;L(r(M,g.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif an and f<=40 then L(r(M,g.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');b.noDad=true;b.familyTier=r(1,b.familyTier-1)
elseif f<=70 then L(r(M+1,g.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');b.stats[2]=H(10,b.stats[2]+1)else L(r(M+1,g.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not aQ and ca>=18 and aq<=42 and b.age>g.e-M-1 then
cq(g.y)local f=bZ and(g.e>=a.year-3 and 1 or 75)or C(100)if o.unfit then L(r(g.y,M+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif f<=(b.sex==2 and 38 or 62)then di(g,aq)elseif aL and f<=88 then L(r(g.y,M+16),'Войну прове'..U('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');N.gainCraft(b,11,14)
elseif aL then L(r(g.y,M+18),'На фронт не попал'..Q..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif f<=88 and o.jobs then L(r(g.y,M+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif f<=88 then L(r(g.y,M+16),'Войну проработал'..Q..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');N.gainCraft(b,3,16);b.stress=18
else L(r(g.y,M+18),'От призыва скрыл'..U('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');N.gainCraft(b,4,14)end
elseif not aQ and aq>17 then L(g.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not aQ and aL then L(r(g.y,M+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not aQ then L(r(g.y,M+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');N.gainCraft(b,3,8)end
elseif g.k=='flu'then
local f=C(100)if aq<=15 and an and f<=26 and not aV then aV=true;L(r(M+1,g.y),G(ap[g.nm])..' унесла родителей. Детский дом, койка у окна.',G(ap[g.nm])..' took both parents. An orphanage, a bed by the window.')
elseif f<=50 and an and f>42 then L(r(M+1,g.y),G(ap[g.nm])..': болел'..Q..' тяжело, лёгкие остались слабыми.',G(ap[g.nm])..': a hard illness that left weak lungs.');b.traits.lungs=true
elseif f<=75 and aq>17 then L(r(M+1,g.y),G(ap[g.nm])..'. Повязки, пустые улицы, работа через день.',G(ap[g.nm])..'. Masks, empty streets, work every other day.')
elseif f<=75 then L(r(M+1,g.y),G(ap[g.nm])..'. Полгода без школы и гостей.',G(ap[g.nm])..'. Half a year without school or visitors.')elseif aq>=16 then L(g.y,G(ap[g.nm])..': помогал'..Q..' в больнице, носил'..Q..' вёдра и письма.',G(ap[g.nm])..': helped in the hospital, carrying buckets and letters.');N.gainCraft(b,12,10)end
elseif g.k=='slump'then
if aq<=16 and an and C(100)<=55 then L(r(M+1,g.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');b.familyTier=r(1,b.familyTier-1)elseif aq>16 and a0>=1 then a0=a0+1;if a0==2 then L(g.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aq>16 and b.familyTier==3 then a0=1;L(g.y,'Кризис. Отец продал '..(g.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(g.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aq>16 then a0=1;L(g.y,'Кризис. Брал'..U('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');N.gainCraft(b,10,8)end
elseif g.k=='hunger'and C(100)<=70 then
if b.familyTier==3 then L(r(M+1,g.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif b.familyTier==2 then L(r(M+1,g.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else L(r(M+1,g.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if aq<=14 and b.familyTier<3 then b.stats[1]=r(2,b.stats[1]-1);b.stats[2]=H(10,b.stats[2]+1)end
end
end
if M+16<a.year then cq(M+16)end
if bZ and not aQ then
av,aX=a.year-2,a.year-1
L(a.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');N.gainCraft(b,24,24)
elseif b.age>=20 and not aQ and not o.unfit and not aV and b.sex~=2 and C(100)<=45 then L(M+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');N.gainCraft(b,24,10)end
local aY=M+((b.edu or 1)>=4 and 22 or 19)
if av and av<=aY and aX>=M+17 then aY=H(a.year-1,r(aY,aX+2))end
if(b.edu or 1)>=4 then L(aY,'Диплом университета.','A university degree.')elseif b.edu==3 then L(aY,'Окончил'..Q..' колледж.','Finished college.')end
if aV then
b.noKin,b.familyTier=true,1
b.edu=H(b.edu or 1,2)b.stats[2]=H(10,b.stats[2]+1)if C(100)<=45 then L(M+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');N.gainCraft(b,24,6);N.gainCraft(b,3,6)end
b.cash=12+C(14)if b.housing=='relatives'then b.housing,b.homeCid='none',0 end
elseif an and b.familyTier==1 and b.cash>24 then b.cash=14+C(10)end
local h=b.edu>=3 and aY+1 or M+16
local ag,bo={},a.year-(o.stop or 0)for I,f in ipairs(o.jobs or{})do ag[#ag+1]=f end
if not o.jobs then for I,f in ipairs(cF)do if not(b.familyTier==3 and b5[f[1]])and(b.edu or 1)>=f[3]and(f[4]or 0)<=a.year-4 and not(f[5]==1 and b.sex==2 and M<1935)then ag[#ag+1]=f end end end
if b.edu>=3 and not o.jobs then for ck=#ag,1,-1 do if ag[ck][3]<2 and C(3)~=1 then table.remove(ag,ck)end end end
local cW=h
while h<bo-1 and#ag>0 and#P<15 do
if av and h>=av and h<=aX then h=aX+1;if h>=bo-1 then break end end
local bt=o.jobs and 1 or C(#ag);for I=1,6 do if not o.jobs and(ag[bt][4]or 0)>h then bt=bt%#ag+1 end end
local f=table.remove(ag,bt);if not o.jobs and(f[4]or 0)>h then break end
local j=H(bo-h,(h==cW and 1 or 2)+C(b.edu>=3 and 11 or 8))if o.jobs and#ag==0 then j=bo-h end
local cb=av and h<av and h+j>av
if cb then j=av-h;if o.jobs and#ag==0 then ag[1]=f end end
local Y=_(Z(j*4+C(7)-r(0,a.year-h-j)*0.5),4,62)N.gainCraft(b,f[1],Y)
local ar=not o.jobs and not cb and h+j<a.year-1
local S=ar and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..U('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},b5[f[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[C(5)]or nil
local bh=j==1 and c(false,'a year')or a.years(j)if o.jobs and f[4]then P[#P+1]={h,bs(f[2])..', '..bh..'.'}else L(h,'Работал'..Q..' '..bs(f[2])..', '..bh..'.'..(S and' '..G(S)or''),'Worked '..tostring(f[2][2])..', '..bh..'.'..(S and' '..tostring(S[2])or''))end
b.lastCraft=not ar and f[1]or b.lastCraft
h=h+j+(C(3)==1 and 1 or 0)end
b.weeksExp=r(b.weeksExp or 0,H(10,r(0,b.age-18)))if o.last then P[#P+1]={r(M+17,a.year-o.last[1]),bs(o.last[2])}end
if b.startCid~=b.home and aH~='refugee'and aH~='exile'then L(a.year,'Переезд в г. '..p.title(p.Cities()[d])..'.','Moved to '..p.title(p.Cities()[d])..'.')end
local bF={};for J,g in ipairs(P)do bF[g]=J end
table.sort(P,function(m,z)if m[1]==z[1]then return bF[m]<bF[z]end;return m[1]<z[1]end)for J=2,#P do if P[J][1]==M and P[J][2]:find(c(false,'Born'),1,true)then table.insert(P,1,table.remove(P,J))end end
q.add(c(false,'Independent life begins: ')..p.title(p.Cities()[d])..'.',true)end
function q.hero(b)local w=b and b.vet;return w and w.w==1 and(w.m==1 and 14 or 8)or 0 end
function q.vetText(b)local w=b and b.vet
if not w then return nil end
return w.w==1 and(w.m==1 and c(false,'War hero, a medal')or c(false,'Veteran of the winning side'))or c(false,'Veteran of a lost war')end
function q.add(bv,al)q.life[#q.life+1]={B(),a.year,bv,al and 1 or nil}
if#q.life>60 then for J=2,#q.life do if not q.life[J][4]then table.remove(q.life,J);return end end;table.remove(q.life,2)end
a.dirty=true
end
function q.standing(dq)local b=a.person
local b4,e,o,bB=a.EduLaw,a.Politics,a.Biz,a.Jobs
if b4 and(b4.prisonDays or 0)>0 then return c(false,'Prisoner')end
if e and e.mayorCid>0 then return c(false,'Mayor of ')..p.title(p.Cities()[e.mayorCid])end
local al,j,cf
for I,x in ipairs(o and o.firms or{})do if x.illegal then cf=true else j=(j or 0)+1;if not al or x.fmt*10+(x.level or 1)>al.fmt*10+(al.level or 1)then al=x end end end
if al then
local dl=al.fmt==9 and c(false,'Department store owner')or al.fmt>=5 and((al.level or 1)>=3 and c(false,'Plant owner')or c(false,'Factory owner'))or al.fmt>=3 and c(false,'Workshop owner')or c(false,'Business owner')
return dl..(j>1 and c(false,', firms: ')..j or'')end
if cf then return c(false,'Shadow dealer')end
if bB and bB.current then return bB.current.posTitle or b.jobTitle or''end
if b.traits and b.traits.record and q.freed then return c(false,'Former prisoner')end
return q.vetText(b)or bC.originTitle()end
local function dd()local b=a.person
local bP,Y=0,0
for I,x in ipairs(a.Biz and a.Biz.firms or{})do if not x.illegal then bP=bP+1;Y=r(Y,not a.Biz.retail(x)and(x.level or 1)or 0)end end
local aM=a.Family
local cl=0
for t,w in pairs(b.crafts or{})do if w>=75 then cl=t end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=bP,l=Y,h=#b6.allProps(),e=b.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aM and aM.p and aM.p.st or 0,k=aM and#aM.kids or 0,n=aM and#aM.kin or 0,r=b.cash>=2000 and 1 or 0,w=cl,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function dk(b)local n,u=dd(),q.seen
local a3=a.Family
if u.m then
if n.m~=u.m then
if n.m>0 then q.add(c(false,'Elected mayor of ')..p.title(p.Cities()[n.m])..'.',true);E.push('fate_mayor',{c=n.m})else q.add(c(false,'No longer mayor of ')..p.title(p.Cities()[u.m])..'.',true)end
end
if n.f>u.f and not u.f1 then n.f1=1;q.add(c(false,'A business of my own: became')..(a.ru and bS(b,'','а')or'')..c(false,' an entrepreneur.'),true);E.push('fate_firm',{c=p.S(a.hero)})elseif n.f>u.f then q.add(c(false,'One more business, total: ')..n.f..'.')end
if n.f==0 and u.f>0 then q.add(c(false,'The last business is closed.'),true)end
if n.l>=3 and(u.l or 0)<3 and not u.l3 then n.l3=1;q.add(c(false,'The plant grew to three workshops.'),true);E.push('fate_plant',{c=p.S(a.hero)})end
if n.h>u.h then q.add(n.h==1 and c(false,'Bought a home.')or c(false,'More property: ')..n.h..'.',n.h==1)end
if n.e>u.e then q.add(n.e==4 and c(false,'A university degree.')or n.e==3 and c(false,'Finished college.')or c(false,'A school certificate.'),true)end
if n.j>u.j then q.add(c(false,'Sentenced to prison: ')..(a.Prison.kind=='death'and c(false,'death')or a.Code.span(a.EduLaw.prisonDays))..'.',true)elseif n.j<u.j then q.freed=B();q.add(c(false,'Free again.'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then E.push('fate_free',{c=p.S(a.hero)})end end
if n.s>u.s and a3.p then q.add(n.s==3 and c(false,'Wedding: ')..a3.p.n..'.'or n.s==2 and c(false,'Living together: ')..a3.p.n..'.'or c(false,'In love: ')..a3.p.n..'.',n.s==3)elseif n.s<u.s then q.add(c(false,'On your own again.'),true)end
if n.k>u.k then q.add(c(false,'A child was born: ')..a3.kids[n.k].n..'.',true)end
if n.n<u.n then q.add(c(false,'Someone close has died.'),true)end
if n.r>u.r and not u.r1 then n.r1=1;q.add(c(false,'The first $2000 in hand.'),true);E.push('fate_rich',{c=p.S(a.hero)})end
if n.w>0 and u.w==0 then q.add(c(false,'Master of the trade: ')..N.craftName(n.w)..'.',true)end
if n.v>u.v and not u.v1 then n.v1=1;q.add(c(false,'A senior post: ')..(a.Jobs.current.posTitle or'')..'.',true)end
if n.u>u.u then q.add(c(false,'Promoted in the shadows: ')..a.Under.rankTitle()..'.',true)end
end
for I,i in ipairs({'f1','l3','r1','v1'})do n[i]=n[i]or u[i]end
q.seen=n
end
E.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
o={{{false,'Walk round the town'},{mood=8,energy=-12,fame=8},{false,'By evening you knew every pothole by name.'}},{{false,'Call in all the chiefs'},{craft={16,5},stress=5},{false,'Everyone assured you all was well. In the same words.'}},{{false,'Open champagne'},{mood=16,stress=-10,cash=-5},{false,'The cork hit the portrait of the former mayor.'}}}},
fate_firm={t={false,'A sign of your own'},x={false,'The painter has finished the sign. Your surname, no mistakes, and that is slightly scary: whatever happens behind this door is now yours.'},
o={{{false,'Work the first day yourself'},{craft={9,5},energy=-14,mood=8},{false,'The first customer paid with such a note that you had to run to the neighbours for change.'}},{{false,'Invite the whole block'},{cash=-6,fame=8,mood=10},{false,'They ate everything and bought little. But now they know you.'}},{{false,'Keep the first coin'},{mood=12,stress=-6},{false,'It lies under glass. Sometimes you ask its advice.'}}}},
fate_plant={t={false,'The third chimney'},x={false,'The town now wakes to your whistle. Workers tip their caps and ladies shut their windows. A delegation asks: do something for us too.'},
o={{{false,'Build a canteen · $40'},{cash=-40,fame=14,mood=8},{false,'The soup was better than in the restaurant opposite. The restaurant took offence.'}},{{false,'A one-off bonus · $25'},{cash=-25,fame=8,stress=-5},{false,'For a week nobody was late.'}},{{false,'Politely refuse'},{stress=6,fame=1},{false,'The delegation left. A caricature appeared on the fence, quite a good likeness.'}}}},
fate_free={t={false,'Outside the gate'},x={false,'The gate shut behind you. There is a certificate in your pocket and it is an ordinary day: someone argues with a sweeper, there is a smell of bread. Nobody looks. Where now?'},
o={{{false,'Go straight'},{mood=10,stress=-12},{false,'The first refusal came in an hour, the second in two. The third gave you tea.'}},{{false,'Look up cellmates'},{cash=10,stress=6,craft={24,3}},{false,'They helped with money. The bill, they said, would come later.'}},{{false,'Just walk and look'},{mood=18,stress=-18,energy=-8},{false,'It turned out that the trees had grown meanwhile.'}}}},
fate_rich={t={false,'Two thousand'},x={false,'You counted it twice. Such sums used to exist only in other people\'s talk. The money lies on the table, silent, but meaningfully so.'},
o={{{false,'Put it away and say nothing'},{stress=-6,mood=6},{false,'Keeping quiet proved harder than saving.'}},{{false,'A suit, dinner, a taxi · $45'},{cash=-45,mood=26,stress=-16},{false,'The waiter took you for someone important. You did not argue.'}},{{false,'Help the orphanage · $60'},{cash=-60,fame=18,mood=14},{false,'The children drew you. With a crown and, for some reason, a tail.'}}}},
draft={t={false,'Call-up papers'},x={false,'War. On the table lies a stamped sheet: report tomorrow at eight with a spoon and a change of linen. Somebody is already singing outside.'},
o={{{false,'Go to the front (two months)'},function(b)if a.Army then return a.Army.start(b)end;return q.serve(b,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function q.serve(b,aP)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c(false,'A mayor is not called up.');return false end
local aF,bY,cg=a.Jobs and a.Jobs.current,b.cash,b.rentDebt
if aF then a.Jobs.quit();aF.shiftsDone,aF.owed,bY=0,0,b.cash end
local aj=a.noEvents;a.noEvents=true
local R=a.Week.newLedger(b)for I=1,aP do
b.satiety=r(b.satiety,60);b.energy=r(b.energy,60);b.illness=0;b.health=r(b.health,45)R.stopReason=nil;b.cash,b.rentDebt=r(b.cash,bY),cg
if a.Week.passNight(R,'dorm')=='dead'then break end
end
a.noEvents=aj
if not b.alive then return''end
N.gainCraft(b,24,18);b.cash=r(b.cash,bY)+45;b.rentDebt=cg
b.stress=_((b.stress or 0)+28,0,100)local P,f='',D(100)local aZ=D(100)<=25+N.craftLevel(b,24)/4
if f<=5 then b.alive=false;b.health=0;b.deathCause='violence';a.EduLaw.checkDeathBio();return c(false,'You did not come back.')
elseif f<=30 then b.health=r(20,b.health-30);P=c(false,'Wounded: a month in hospital. ')end
if aF and p.S(a.hero)==aF.cid then a.Jobs.current=aF;b.job,b.jobTitle=aF.roleId,aF.posTitle..' · '..(aF.employer or'');P=P..c(false,'Your post was kept for you. ')end
b.vet={y=a.year,w=1,m=aZ and 1 or 0,live=1}q.add(c(false,'The front. ')..P,true)return c(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..P..(aZ and c(false,'A medal on your chest. ')or'')..c(false,'How the war ends will be decided without you.')
end
function q.warStart(aj)local t=aj.co
local j=#p.Countries()aj.foe=j>1 and(t+D(j-1)-1)%j+1 or nil
aj.y0=a.year
end
function q.warEnd(aj)local by=D(100)<=55+(aj.tilt or 0)local g={k='war',y=aj.y0 or a.year,e=a.year,a=aj.co,b=aj.foe,w=(by or not aj.foe)and aj.co or aj.foe,why=1+(aj.y0 or 0)%#bE}
q.own[#q.own+1]=g
local b=a.person
if b and b.vet and b.vet.live then
b.vet.live=nil;b.vet.w=by and 1 or 0
q.add(by and c(false,'The war is won: the town greets you as a hero.')or c(false,'The war is lost. People avoid the subject.'),true)
if by and p.S(a.hero)then a.Politics.addFame(p.S(a.hero),b.vet.m==1 and 25 or 14)end
end
a.log(c(false,'Peace'),q.eventText(g)..'.')end
local function cQ()local b=a.person
a.header(c(false,'Fate'),q.standing())a.tabs({c(false,'My life'),c(false,'Before'),c(false,'The world')})
local ax={}if a.filter==1 then for J=#q.life,1,-1 do local g=q.life[J];ax[#ax+1]={g[2],g[3],g[4]}end
elseif a.filter==2 then for I,g in ipairs(q.before)do ax[#ax+1]={g[1],g[2]}end
else
for I,bn in ipairs({q.world(),q.own})do for I,g in ipairs(bn)do ax[#ax+1]={de(g),q.eventText(g)..'.',az(g,p.C(a.hero))and g.k~='slump'and g.k~='flu'and 1 or nil}end end
table.sort(ax,function(m,z)return tostring(m[1])>tostring(z[1])end)end
if#ax==0 then a.wrap(a.filter==2 and c(false,'No old papers have survived about this hero.')or c(false,'Empty so far.'),216,444,26)end
local bW=B()==0 and bC.pending
local m,z=a.pager(bW and 640 or 716,#ax,bW and 6 or 7)if bW then a.btn(8,700,464,64,c(false,'Go on: the first day'),a.go('story'))end
for i=m,z do
local h,g=208+(i-m)*71,ax[i]local bx=#tostring(g[1])>4
a.bold(16,h+2,tostring(g[1]),bx and 96 or 56,bx and 17 or 20)a.ink(bx and 116 or 78,h+2,g[3]and 6 or 2,60)local s=bx and 130 or 94
a.wrapAt(g[2],s,h,470-s,21,3)end
a.bottom(a.go('hero'))end
local function at()q.own,q.before,q.life,q.seen,q.ruin,q.freed={},{},{},{},nil,nil end
F.reg('past',{reset=at,city_mod=da,day_step=function(b)if b.alive then dk(b)end end,extra=function()return{w=q.own,b=q.before,l=q.life,s=q.seen,r=q.ruin,f=q.freed,v=a.person and a.person.vet}end,setExtra=function(s)at()
q.own,q.before,q.life,q.seen,q.ruin,q.freed=s.w or{},s.b or{},s.l or{},s.s or{},s.r,s.f
if a.person then a.person.vet=s.v end
if q.ruin and#p.Cities()>0 then ai.refresh()end
end,screens={life=cQ},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c=a.L
local p,bi,N,E,ad=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local D=E.dice
local function G(w)return c(w[1],w[2])end
local l={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=l
local function B()return a.elapsed or 0 end
function a.jailed()return(ad.prisonDays or 0)>0 end
local cy={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: term +10%'}},}E.ext.resp=function(I,w)l.resp=_(l.resp+w,0,100);return c(false,'Respect ')..(w>0 and'+'or'')..w..'.'end
E.ext.guard=function(I,w)l.guard=_(l.guard+w,0,100);return c(false,'Guards ')..(w>0 and'+'or'')..w..'.'end
E.ext.days=function(I,w)if not a.jailed()then return end;ad.prisonDays=r(1,ad.prisonDays+w);return(w>0 and c(false,'Term +')or c(false,'Term '))..w..c(false,' days.')end
local function bO(b,m,cX,cH)local K=D(100)<=30+b.stats[1]*4+N.craftLevel(b,24)/2
return E.fx(b,K and cX or cH,m)..(K and c(false,' You held your ground.')or c(false,' It went badly.'))end
E.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(b,m)return bO(b,m,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(b,m)return bO(b,m,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(b,m)local K=D(12)<=b.stats[4];return E.fx(b,K and{guard=16,resp=8}or{guard=8,mood=4},m)..(K and c(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or c(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(b,m)local K=D(2)==1;return E.fx(b,K and{resp=8,satiety=12}or{satiety=-8,stress=4},m)..(K and c(false,' You won the queen of spades and ate her.')or c(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})E.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(b,m)local K=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return E.fx(b,K and{resp=14,stress=-6}or{resp=2,satiety=-6},m)..(K and c(false,' The pillow came back, and a blanket with it.')or c(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(b,m)local K=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return E.fx(b,K and{resp=16,mood=6}or{mood=2},m)..(K and c(false,' The post is running. She charges cheese.')or c(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(b,m)local K=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if K then l.dig=H(100,l.dig+12)end;return K and c(false,'"Third brick from the left." The brick is indeed loose.')or c(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(b,m)return bO(b,m,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(b,m)local K=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return E.fx(b,K and{health=10,stress=-12}or{guard=-5,stress=3},m)..(K and c(false,' A week by the river. The steamers hooted for you personally.')or c(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(b,m)l.dig=H(100,l.dig+10);return E.fx(b,{mood=4},m)..c(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local bD={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function l.has(d)local v=p.Cities()[d]return v and not v.ghost and(p.Countries()[v.country].cap==d or v.class>=3 and a.roll(d,611,3)==1)or false
end
function l.town(d)if not d or l.has(d)then return d end
local s,h=p.xy(p.cityHex(d));local a7,bG
for i,v in ipairs(p.Cities())do if v.country==p.Cities()[d].country and l.has(i)then local m,z=p.xy(p.cityHex(i));local A=(m-s)^2+(z-h)^2;if not bG or A<bG then a7,bG=i,A end end end
return a7 or d
end
function l.enter(aP)local d=p.S(a.hero)local a2=aP>7 and l.town(d)or d
l.from=nil
if a2 and a2~=d then
l.from=d
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=p.cityHex(a2);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();p.updateRoutes()bi.onArrive(a2);if a.Store.swapActiveTown then a.Store.swapActiveTown(a2)end
a.log(c(false,'Court'),c(false,'Your town has no prison. A barred railway car took you to ')..p.title(p.Cities()[a2])..'.')end
if aP>7 and a.Purse then a.Purse.seize()end
l.act,l.resp,l.guard,l.dig,l.total,l.served='quiet',15+H(25,(a.Under and a.Under.rank or 0)*10),50,0,aP,0
l.terms,l.asked,l.next=l.terms+1,-99,B()+8+D(4)E.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local e=a.Politics
if e then
for d,x in pairs(e.fame)do e.fame[d]=x<0 and x or aa(x*0.45)end
if a.Mayor then a.Mayor.fall(c(false,'The sentence is in force: you are no longer mayor.'))end
end
for I,t in ipairs(bi.contacts)do t.trust=r(5,aa((t.trust or 14)*0.75))end
if l.terms<=2 then E.push(l.terms==2 and'jail_back'or'jail_first',{})else l.next=B()+3 end
end
function l.parole()local b=a.person
local z=a.Code.board()-l.served
if z>0 then return false,l.kind=='death'and c(false,'The board does not hear those sentenced to death.')or c(false,'You may ask in: ')..a.Code.span(z)..'.'end
if B()-l.asked<14 then return false,c(false,'The board meets every two weeks.')end
return F.tx(function()l.asked=B()local cJ=_(l.guard-10+b.stats[5]*2+aa(N.craftLevel(b,14)/3)-l.terms*8-(l.kills or 0)*12,3,92)
if D(100)<=cJ then
ad.prisonDays=1;l.kind,l.kill=nil,nil
a.err=c(false,'The board agreed: you are free tomorrow.')else a.err=c(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function l.late(j)return r(j,aa(H(l.total,9000)/10))end
function l.escape()return F.tx(function()l.e=a.Escape.new();a.screen='escape';return true end)end
function l.escaped(K)local b=a.person
return F.tx(function()l.e=nil
if K then
local ar=ad.prisonDays
ad.prisonDays=0
local d=p.S(a.hero)or 1
local aS=ad.openCase(d,c(false,'Escape'),200,H(25*365,ar)+40+H(365,aa(ar/4)),10)aS.kills=l.kills;l.kind,l.kill,l.kills=nil,nil,nil
if a.Past then a.Past.add(c(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=c(false,'You are out. Better cross the border within ten days.')a.screen=p.S(a.hero)and'place'or'map'else
l.dig=20;l.guard=r(0,l.guard-30)local aN=l.late(25);ad.prisonDays=ad.prisonDays+aN;l.total=l.total+aN;b.health=r(8,b.health-10)
a.err=c(false,'Caught in the yard. Term +')..a.Code.span(aN)..'.';a.screen='prison'end
return true
end)end
local function aO(b)if not a.jailed()then
if l.from and l.total>0 then local j=8;b.cash=b.cash+j;a.err=c(false,'You are free. This is ')..p.title(p.city(a.hero))..c(false,'; you were given $8 for the way home.');a.log(c(false,'Prison'),a.err);l.from=nil end
return
end
l.served=l.served+1
local m=l.act
local function a1(j)b.stress=_((b.stress or 0)+j,0,100)end
if m=='quiet'then a1(-4);if l.served%3==0 then l.guard=H(100,l.guard+1)end
elseif m=='work'then b.cash=b.cash+1;a1(-1);l.guard=H(100,l.guard+1);if l.served%4==0 then N.gainCraft(b,3,1)end
elseif m=='books'then a1(-3);if l.served%3==0 then N.gainCraft(b,l.served%2==0 and 14 or 13,1)end
elseif m=='gym'then a1(-2);N.heal(b,1);if l.served%4==0 then N.gainCraft(b,24,1)end;a.Odds.grow(1,3)elseif m=='gang'then
l.resp=H(100,l.resp+1);if l.served%2==0 then l.guard=r(0,l.guard-1)end
if l.served%5==0 then N.gainCraft(b,24,1)end
elseif m=='dig'then
l.dig=H(100,l.dig+4+aa(b.stats[1]/4));a1(1)if D(100)<=(l.guard<35 and 5 or 3)then
local aN=l.late(20);ad.prisonDays=ad.prisonDays+aN;l.total=l.total+aN;l.dig,l.guard,l.act=0,r(0,l.guard-25),'quiet'
a.log(c(false,'Prison'),c(false,'The tunnel was found. Term +')..a.Code.span(aN)..'.')end
end
if l.resp<12 and D(12)==1 then b.health=r(8,b.health-6);a1(6);a.log(c(false,'Prison'),c(false,'At night they took your blanket and parcel.'))end
if B()>=l.next and ad.prisonDays>2 and not E.q[1]then
l.told=l.told or{}local ar={};for J,f in ipairs(bD)do if not l.told[J]then ar[#ar+1]=J end end
if#ar==0 then l.told={};for J=1,#bD do ar[J]=J end end
local J=ar[D(#ar)];local i=bD[J]
if E.push(i,{})then l.told[J]=1;l.last=i;l.next=B()+7+D(6)+aa(H(l.total,9000)/60)end
end
end
local function bL()local b=a.person
if not a.jailed()then a.screen=p.S(a.hero)and'place'or'map';return end
if l.e then a.screen='escape';return end
local A=ad.prisonDays
a.header(c(false,'Prison of ')..p.title(p.city(a.hero)),a.Code.left()..(l.terms>1 and c(false,' · sentence number ')..l.terms or''))a.bar(70,c(false,'Health'),b.health,100)a.bar(102,c(false,'Stress'),b.stress or 0,100)
a.bar(134,c(false,'Respect'),l.resp,100)a.bar(166,c(false,'Guards'),l.guard,100)a.bold(16,202,c(false,'How the days are spent'),448,19)for J,m in ipairs(cy)do
local h=230+(J-1)*60
local co=l.act==m[1]a.card(8,h,464,55,function()F.tx(function()l.act=m[1]end)end)
if co then a.box(11,h+3,458,49);a.box(12,h+4,456,47)end
a.bold(20,h+5,(co and'● 'or'')..G(m[2])..(m[1]=='dig'and l.dig>0 and' · '..l.dig..'%'or''),440,19)a.text(20,h+30,G(m[3]),440,16)end
a.btn(8,598,110,56,c(false,'Day'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,c(false,'Week'),function()a.Week.advanceTurn(H(7,A))end)a.btn(244,598,110,56,c(false,'Month'),function()a.Week.advanceTurn(H(30,A))end)a.btn(362,598,110,56,A<365 and c(false,'To the end')or c(false,'Year'),function()a.Week.advanceTurn(H(365,A))end)
if l.dig>=100 then a.btn(8,660,149,56,c(false,'Escape!'),function()a.confirm(c(false,'Escape tonight?'),c(false,'If caught, the term grows by a tenth. If you get away, this country will look for you.'),l.escape,c(false,'Escape'))end)
else a.btn(8,660,149,56,c(false,'Parole'),function()local K,V=l.parole();if not K then a.err=V end end)end
a.btn(165,660,150,56,c(false,'Petitions'),a.go('plea'))a.btn(323,660,149,56,c(false,'Menu'),a.go('menu'))a.text(16,728,c(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,c(false,'and public service for three years.'),448,17)end
local function at()l.from,l.e=nil,nil;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last='quiet',15,50,0,0,0,0,-99,0,nil end
F.reg('prison',{reset=at,day_step=aO,extra=function()return{a=l.act,r=l.resp,g=l.guard,d=l.dig,t=l.total,s=l.served,n=l.terms,k=l.asked,x=l.next,l=l.last,f=l.from,e=l.e}end,setExtra=function(s)at();l.from,l.e=s.f,s.e;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last=s.a or'quiet',s.r or 15,s.g or 50,s.d or 0,s.t or 0,s.s or 0,s.n or 0,s.k or-99,s.x or 0,s.l end,
screens={prison=bL},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,bi,N,E,y=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local D=E.dice
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local k={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=k
local a5={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}k.LINES=a5
function k.level(d,aI)local z=k.budget[d];return z and z[aI]or 100 end
local function bM(v,T)if not T[4]or T[1]=='social'then return true end
for I,i in ipairs(T[4])do local U=v.services[i];if U and U.count>0 then return true end end
return false
end
function k.cost(d,T,Y)local v=p.Cities()[d]if not bM(v,T)then return 0 end
local ay,j=0,0
for I,i in ipairs(T[4]or{})do if v.services[i]then j=j+1;ay=ay+a.Works.loss(d,i)end end
return Z(y.base(d)*0.92*T[3]*(Y or k.level(d,T[1]))/100*(j>0 and 1-0.8*ay/j or 1))
end
function k.spending(d)local j=0;for I,T in ipairs(a5)do j=j+k.cost(d,T)end;return j+(k.debt>0 and y.mayorCid==d and k.debtWk or 0)end
function k.change(d,aI,A)if y.mayorCid~=d then return false end
local cw=k.level(d,aI)local Y=_(cw+A,0,150)
if Y==cw then return false end
return F.tx(function()k.budget[d]=k.budget[d]or{}k.budget[d][aI]=Y~=100 and Y or nil
if A<0 then y.changeApproval(d,-2)end
ai.refresh();a.Town.touch()if Y==0 then a.log(c(false,'Mayor'),c(false,'Funding stopped: ')..aI..'.')end
return true
end)end
function k.mood(d)local j,v=0,p.Cities()[d]for I,T in ipairs(a5)do
if bM(v,T)then j=j+T[5]*(k.level(d,T[1])-100)/100
elseif T[1]=='care'or T[1]=='edu'then j=j-0.5 end
end
return j+a.Works.mood(d)end
local function cK(v,A)
local z=k.budget[v.id or 0]if not z or v.ghost then return end
for I,T in ipairs(a5)do
local Y=z[T[1]]if Y then
local x=T[6]if x then A[x]=_((A[x]or 5)+Z((Y-100)/25*(x=='care'and 0.9 or 0.7)),0,10)end
if Y<50 and T[4]then for I,i in ipairs(T[4])do local U=v.services[i];if U then ai.setOpen(v,i,Y==0 and 0 or math.ceil(U.open/2))end end end
end
end
end
function k.deposit(d)return 50+(p.Cities()[d].class or 1)*35 end
function k.checks(d)local b=a.person
local bT=a.Past and a.Past.hero(b)or 0
local aU=bT>0 and 35 or 45
local cL=not(b.traits and b.traits.record)or B()-(a.Past and a.Past.freed or 0)>=1095
return{{c(false,'school certificate'),(b.edu or 1)>=2},{c(false,'fame ')..y.getFame(d)..c(false,' of ')..aU,y.getFame(d)>=aU},{c(false,'half a year of work')..(bT>0 and c(false,' (not for a war hero)')or''),bT>0 or(b.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c(false,'you live in this town'),b.housing~='none'and b.homeCid==d},{c(false,'no record in the last 3 years'),cL},{c(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(false,'deposit ')..a.dollars(k.deposit(d)),b.cash>=k.deposit(d)},}end
function k.nominate(d)for I,t in ipairs(k.checks(d))do if not t[2]then return false,c(false,'Condition not met: ')..t[1]..'.'end end
if y.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if B()-y.lastRunDay<182 then return false,c(false,'Next election in ')..(182-B()+y.lastRunDay)..c(false,' days')end
return F.tx(function()local b=a.person
b.cash=b.cash-k.deposit(d)y.lastRunDay=B()k.camp={cid=d,day=B()+28,pts=0,deb=B()+12}
a.log(c(false,'Election'),c(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..ai.mayor(p.Cities()[d])..'.')return true
end)end
E.ext.appr=function(I,w)local t=y.mayorCid;if t>0 then y.changeApproval(t,w);return c(false,'Approval ')..(w>0 and'+'or'')..w..'%.'end end
E.ext.treas=function(I,w)local t=y.mayorCid;if t>0 then y.ensureCityGov(t);w=y.big(t,w);y.treasury[t]=y.treasury[t]+w;return c(false,'Treasury ')..(w>0 and'+'or'')..a.dollars(w)..'.'end end
E.ext.kick=function(b,w)local j=y.big(r(1,y.mayorCid),w);b.cash=b.cash+j;k.took=k.took+j;return c(false,'You get ')..a.dollars(j)..'.'end
E.ext.susp=function(I,w)k.susp=_(k.susp+w,0,100);return w>0 and c(false,'People may find out.')or nil end
E.ext.votes=function(I,w)if k.camp then k.camp.pts=k.camp.pts+w;return c(false,'Votes ')..(w>0 and'+'or'')..w..'.'end end
E.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(b,m)local K=D(12)<=b.stats[4];return E.fx(b,{votes=K and 8 or-3,stress=5},m)..(K and c(false,' The knitters put down their needles.')or c(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(b,m)local K=D(12)<=b.stats[5];return E.fx(b,{votes=K and 9 or-4},m)..(K and c(false,' Even your rival laughed. Then regretted it.')or c(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(b,m)local aE=a.Past and a.Past.hero(b)or 0;return E.fx(b,{votes=aE>0 and 11 or b.vet and-5 or-6},m)..(aE>0 and c(false,' The hall stood up.')or b.vet and c(false,' Nobody wants to hear about a lost war.')or c(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are {$15} and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{kick=15,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=15,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give {$60} from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take {$80} for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · {$40}'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(b,m)return E.fx(b,k.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(k.susp>20 and c(false,' He found something extra in them.')or c(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local a6={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function k.fall(aJ)k.camp=nil
if y.mayorCid<=0 then return end
y.mayorCid=0;y.lastRunDay=B()a.person.jobTitle=nil
y.lastActionMsg=aJ
k.susp,k.took,k.terms,k.debt,k.debtWk=0,0,0,0,nil
a.log(c(false,'Dismissed'),aJ)end
function k.onCase(cc,aP)if k.camp then
k.camp=nil
a.log(c(false,'Election'),c(false,'You were struck off the ballot because of the criminal case.'))end
local d=y.mayorCid
if d<=0 then return end
y.changeApproval(d,-25)a.log(c(false,'Scandal'),c(false,'The papers: a case against the mayor, ')..a.lower(cc)..c(false,'. Approval -25%.'))if aP>=21 or y.approval[d]<35 then k.fall(c(false,'The council dismissed you pending trial: ')..a.lower(cc)..'.')end
end
function k.reelect(b,d)local I,I,bj=y.ensureCityGov(d)local ay=_(Z(bj*0.82+8-k.susp/4)+D(9)-5,5,92)k.terms=k.terms+1
if k.terms>=3 then k.fall(c(false,'Three terms are the legal limit. The town thanks you.'));return end
if ay>=51 then
y.termWeeksLeft=52
a.log(c(false,'Election'),c(false,'Re-elected with ')..ay..'%.')if a.Past then a.Past.add(c(false,'Re-elected mayor: ')..ay..'%.')end
else k.fall(c(false,'The term is over and the election lost: ')..ay..'%.')end
end
local function aO(b,R)local t=k.camp
if not t then return end
if B()>=t.deb and not t.done and p.S(a.hero)==t.cid then t.done=1;E.push('debate',{c=t.cid})end
if B()>=t.day then
k.camp=nil
y.campPts=t.pts
if p.S(a.hero)~=t.cid then y.lastActionMsg=c(false,'You were not in town on election day and lost.');a.log(c(false,'Election'),y.lastActionMsg)
else y.runForMayor(t.cid,true)end
y.campPts=nil
if R then R.stopReason=y.lastActionMsg end
end
end
function k.week(b,d,R)local j=k.mood(d)if y.approval[d]>65 then j=j-1 end
if p.S(a.hero)~=d then k.away=k.away+1;if k.away>=2 then j=j-4 end else k.away=0 end
if k.debt>0 then k.debt=r(0,k.debt-(k.debtWk or 1));if k.debt==0 then k.debtWk=nil end end
k.susp=r(0,k.susp-1)if k.susp>8 and D(100)<=k.susp/3+H(10,k.took/y.base(d)*20)then
local bg=k.took
a.Purse.owe(d,bg)local aS=a.EduLaw.openCase(d,bg>0 and c(false,'Embezzlement')or c(false,'Corruption'),120+aa(H(bg,4000000)/4),a.Purse.term(d,bg),7);if a.Code.grand(d,bg)then aS.grand=1 end
if R then R.stopReason=c(false,'Auditors found traces of bribes. A trial is set.')end
k.susp=0
return 0
end
if B()>=k.next and p.S(a.hero)==d and y.mayorCid==d then
local i=a6[D(#a6)]if i~=k.last and E.push(i,{c=d})then k.last=i;k.next=B()+12+D(12)end
end
return j
end
local function cR()local d=y.mayorCid
local b=a.person
if d<=0 or p.S(a.hero)~=d then a.screen='politics';return end
local v=p.Cities()[d]local dh,b_,bj=y.ensureCityGov(d)local c9,df,cm=y.cityBudgetNumbers(d)
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c(false,'Not now.')end end end
a.header(c(false,'Town Hall: ')..p.title(v),c(false,'treasury ')..a.Purse.short(b_)..c(false,' · approval ')..bj..'%')
a.tabs({c(false,'Budget'),c(false,'Works'),c(false,'Affairs'),c(false,'The town')})if a.filter==1 then
local h=206
for I,T in ipairs(a5)do
local Y,cU=k.level(d,T[1]),bM(v,T)a.bold(14,h+4,G(T[2]),226,19)if cU then
for i=1,6 do local s=14+(i-1)*26;if Y>=i*25 then a.ink(s,h+33,22,12)else a.box(s,h+33,22,12)end end
a.text(176,h+29,Y..'%',50,18)a.bold(222,h+28,a.Purse.short(k.cost(d,T)),92,18,true)a.hit(8,h,306,56,function()a.Purse.go('line',T[1])end,G(T[2]))a.btn(318,h+4,74,48,'-',ae(function()return k.change(d,T[1],-25)end))a.btn(398,h+4,74,48,'+',ae(function()return k.change(d,T[1],25)end))
else
a.text(14,h+30,c(false,'none in town, people travel'),296,16)a.btn(318,h+4,154,48,c(false,'Build'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,c(false,'Tax ')..dh..'%',226,20)
a.btn(244,h+4,110,48,'-2%',ae(function()return y.adjustTax(d,-2)end))a.btn(362,h+4,110,48,'+2%',ae(function()return y.adjustTax(d,2)end))h=h+60
a.text(14,h,c(false,'taxes ')..a.Purse.short(c9)..c(false,' · spending ')..a.Purse.short(df)..c(false,' · result ')..(cm>=0 and'+'or'')..a.Purse.short(cm)..c(false,'/wk'),452,18)
local bV=k.mood(d)a.wrap(c(false,'Mood from the budget: ')..(bV==0 and'0'or(bV>0 and'+'or'')..string.format('%.1f',bV))..c(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local aT,m,z=a.Town.menu(d,0,7,606)local ct=a.Town.site(d)for f=m,z do
local V=aT[f]local n=V[1]local U=type(n)=='number'and(v.services[n]or v.business[n])local bl,bz=0,nil
for I,u in pairs(a.Town.own[d]or{})do if u.k=='m'and u.s==tostring(n)then if u.w then bz=H(bz or 99,u.w)else bl=bl+1 end end end
local cj=n=='park'and bl+((v.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or r(U and U.open or 0,bl)a.bold(14,h+3,G(V[2]),300,19)a.text(14,h+28,(bz and(c(false,'building, weeks: ')..bz)or(cj>0 and c(false,'have: ')..cj or c(false,'none')))..' · '..a.Town.effect(d,V),316,16)
local aw=ct and a.Works.plan(d,ct,'build',tostring(n),'city')a.btn(336,h+2,136,48,aw and a.Purse.short(a.Works.usual(d,aw))or c(false,'no land'),function()if aw then a.Works.tender(aw)else a.err=c(false,'There is no free land left: something must go.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,c(false,'Plan: raze, repair'),function()a.Town.show(d)end)a.btn(244,664,228,56,c(false,'All buildings'),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c(false,'Approval'),bj,100)a.text(16,246,c(false,'Weeks to the election: ')..y.termWeeksLeft..c(false,' · salary $')..y.mayorSalary()..c(false,'/wk · term ')..(k.terms+1)..c(false,' of 3'),448,17)
local h=276
local function z(c2,aD)a.btn(8,h,464,54,c2,aD);h=h+60 end
z(c(false,'Receive citizens · 3 h · approval +4'),ae(function()if B()-k.meet<7 then return false,c(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return F.tx(function()k.meet=B();y.changeApproval(d,4);N.gainCraft(b,16,2);b.stress=H(100,(b.stress or 0)+5);a.err=c(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))z(c(false,'Ask the capital for money · 2 h'),ae(function()if B()-k.grant<90 then return false,c(false,'Once in three months. Wait ')..(90-B()+k.grant)..c(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()k.grant=B()local K=D(100)<=35+aa(N.craftLevel(b,16)/2)+b.stats[5]*2
local j=y.big(d,120+(v.class or 1)*110)if K then y.treasury[d]=b_+j;a.err=c(false,'The capital gave ')..a.dollars(j)..'.'else a.err=c(false,'The capital replied: "Hold on."')end
return true
end)end))z(k.debt>0 and c(false,'Town loan: left ')..a.dollars(k.debt)or c(false,'Take a town loan of ')..a.dollars(y.big(d,600)),ae(function()if k.debt>0 then return false,c(false,'Repaid at ')..a.dollars(k.debtWk or 1)..c(false,' a week.')end
return F.tx(function()k.debt,k.debtWk=y.big(d,690),y.big(d,24);y.treasury[d]=b_+y.big(d,600);a.err=c(false,'The treasury is refilled. Repay ')..a.dollars(k.debtWk)..c(false,' a week, with interest.');return true end)
end))a.btn(8,h,228,54,c(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,h,228,54,c(false,'Flee abroad'),function()a.Purse.go('flee')end);h=h+60
a.btn(8,h,228,54,c(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,h,228,54,c(false,'Resign'),function()a.confirm(c(false,'Resign as mayor?'),c(false,'No election for half a year.'),function()F.tx(function()k.fall(c(false,'You resigned.'));a.screen='politics';return true end)end,c(false,'Resign'))
end);h=h+60
if y.lastActionMsg then h=a.wrap(y.lastActionMsg,h+6,444,22,3)end
a.wrap(c(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),r(h+6,660),444,21,3)
else
local A=v.d
local h=212
local function bu(j,w)a.bold(16,h,j,170,19);for i=1,10 do local s=190+(i-1)*22;if i<=w then a.ink(s,h+4,18,14)else a.box(s,h+4,18,14)end end;a.bold(416,h,tostring(w),50,20,true);h=h+36 end
bu(c(false,'Health care'),A.care);bu(c(false,'Cleanliness'),A.clean);bu(c(false,'Safety'),A.safe);bu(c(false,'Roads'),A.road)
h=h+6
local function bd(m,z)a.text(16,h,m,270,18);a.bold(280,h,tostring(z),186,19,true);h=h+30 end
bd(c(false,'People'),a.num(A.pop));bd(c(false,'Looking for work'),a.num(A.seek));bd(c(false,'Poor'),a.num(A.poor));bd(c(false,'Firms'),a.num(v.firms))
bd(c(false,'Born and died a year'),a.num(A.births)..' / '..a.num(A.deaths))local C,S=a.Past.ruinText(d)if C then h=a.wrap(c(false,'The town is recovering: ')..C..'.',h+4,444,22,2)end
a.btn(8,648,228,60,c(false,'Town plan'),function()a.Town.show(d)end)
a.btn(244,648,228,60,c(false,'All figures'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function at()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last,k.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
F.reg('mayor',{reset=at,day_step=aO,city_mod=cK,extra=function()return{b=k.budget,c=k.camp,s=k.susp,t=k.took,n=k.terms,x=k.next,m=k.meet,g=k.grant,d=k.debt,a=k.away,l=k.last,p=k.debtWk}end,setExtra=function(s)at()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last=s.b or{},s.c,s.s or 0,s.t or 0,s.n or 0,s.x or 0,s.m or-99,s.g or-99,s.d or 0,s.a or 0,s.l
k.debtWk=s.p
if next(k.budget)and#p.Cities()>0 then ai.refresh()end
end,deal_cards=function(aC)if k.camp then aC[#aC+1]={c(false,'Mayoral election in ')..r(0,k.camp.day-B())..c(false,' days · for you ')..y.pollSupport(k.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cR},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,b6,X,aW,y,k,ab,E=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=E.dice
local e={}a.Power=e
local function at()e.st,e.dirt,e.honor,e.next,e.know,e.fell,e.no,e.app,e.perm,e.deny,e.trail,e.deal,e.pick,e.ch,e.sack,e.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
at()function e.epoch(d)return d and e.fell[d]or 0 end
function e.law(d)return W(p.Cities()[d].country or 1,971,10)end
function e.takes(d)local v=p.Cities()[d]if not v or v.ghost or y.mayorCid==d then return false end
local bc,bf=e.law(d),v.d and v.d.safe or 5
if bc>=8 or bf>=9 then return false end
return W(d*61+e.epoch(d),972,60)+(8-bc)*5+(8-bf)*3>=44
end
local cB={{false,'weak'},{false,'so-so'},{false,'strict'}}function e.lawWord(d)local j=e.law(d);return G(cB[j<=3 and 1 or j<=7 and 2 or 3])end
local function cp(d,al)local j=5+e.law(d)*3+(p.Cities()[d].d.safe or 5);return _(al and aa(j/2)or j,3,45)end
e.risk=cp
local function c7(d,J)local c4=aW.razeMan(X.plan(d)[J])return Z((p.Cities()[d].class or 1)*18+c4*2*aW.wage(d)*0.35+aW.anger(d,J)*7)
end
function e.price(d,f)local v=p.Cities()[d]local t=v.class or 1
local j=f.k=='chief'and 30+t*25 or f.k=='roof'and 40+t*40 or f.k=='plot'and c7(d,f.i)or f.k=='case'and Z(a.EduLaw.legalCase.fine*0.8+H(a.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(v.class or 1)*30)*(f.f==4 and 2 or 1)+r(0,60-e.chance(d,f.f,f.b,f.d))*2
return r(20,Z(j/5)*5)end
function e.take(d,J,c5)local u=X.plan(d)[J]local C={k='lot',c=c5}if u.t=='obj'then C.b,C.bk='bld',u.k
elseif u.t=='park'or u.t=='church'or u.t=='bank'or u.t=='club'then C.b,C.bk='bld',u.t
elseif u.t=='own'and u.o.k=='m'then C.b,C.bk='bld',tonumber(u.o.s)or u.o.s
elseif u.t=='own'and u.o.k=='clear'then C.b=nil
elseif u.t=='free'then C.b=nil
elseif X.LAND[u.t]then C.b=u.t
else return false end
aW.drop(d,u)X.own[d]=X.own[d]or{}X.own[d][J]=C
X.touch();ai.refresh()return true
end
function e.forSale(u)return u.t=='obj'and ai.private(u.k)end
function e.unseat(d)e.fell[d]=(e.fell[d]or 0)+1;e.no[d]=nil;if e.app and e.app.c==d then e.app=nil end end
function e.canAsk(d,J)local u=X.plan(d)[J]
if y.mayorCid==d then return false end
return u.t=='obj'and not(u.k>=5 and u.k<=8 or u.k==14)or u.t=='park'or u.t=='church'or u.t=='own'and u.o.k=='m'and not u.o.w
end
function e.buyPrice(d,J)local u=X.plan(d)[J]local v=p.Cities()[d]local au=X.land(d,J)*1.3
local U,cM=X.grade(d,u.k,u.u)local cI=(u.k==13 and ab.FORMATS[5][4]or u.k==21 and 160000 or ab.FORMATS[2][4])*(cM and 0.6 or 0.6+U*0.05)return Z((au+cI)/5)*5
end
function e.buy(d,J)local u,b=X.plan(d)[J],a.person
if not e.forSale(u)then return false,c(false,'This building is not for sale.')end
local j=e.buyPrice(d,J)if b.cash<j then return false,c(false,'You are short of ')..a.dollars(j-b.cash)..'.'end
return F.tx(function()b.cash=b.cash-j
a.log(c(false,'Land'),c(false,'Bought together with the plot: ')..ai.placeName(u.k)..', '..a.dollars(j)..'.')
return e.take(d,J,j)end)end
function e.shut(d,J)local u=X.plan(d)[J]local f=u.t=='own'and u.o
if not f or f.k~='firm'then return false end
local x,j=aW.firm(f.f)if not x then return false end
return F.tx(function()if(x.acqK or 0)>0 then aW.drop(d,{t='obj',k=x.acqK,u=x.acqU})end
local dc=ab.retail(x)ab.closeAndSellFirm(j)X.own[d][J]={k='lot',b='bld',bk=dc and 19 or 13,c=X.landPrice(d,J)or 20}for O,g in pairs(X.own[d])do if g.f==x.id and g.k~='lot'then X.own[d][O]={k='lot',b='bld',bk=13,c=20}end end
X.touch()
return true
end)end
local function bR(j)return j<=50 and 1 or j<=80 and 1.8 or 4 end
function e.chiefEra(d)return aa((a.year+W(d,975,4))/4)*100+e.epoch(d)*10+(e.sack[d]or 0)%10 end
function e.chief(d)return ai.mayor({originId=d*23+e.chiefEra(d)%9973})end
function e.chiefTakes(d)local v=p.Cities()[d]if not v or v.ghost then return false end
local bc,bf=e.law(d),v.d and v.d.safe or 5
if bc>=9 or bf>=10 then return false end
return W(d*67+e.chiefEra(d),976,60)+(8-bc)*4+(8-bf)*3>=36
end
function e.knownChief(d)local t=e.ch[d];if t and t.e==e.chiefEra(d)and t.k then return t.k==1 end end
function e.chiefFee(d)return Z((4+(p.Cities()[d].class or 1)*4)*bR(W(d*71+e.chiefEra(d),977,100)))end
function e.paid(d)return a.Street and a.Street.get().cop[d]and true or false end
function e.roofed(d)local C=e.roof[d];if C and C.e==e.epoch(d)and C.t>B()then return C.t-B()end end
local function ac(f)return f.k=='chief'end
local function cu(d,f)if ac(f)then return e.chiefTakes(d)end;return e.takes(d)end
local function c1(d,f)if ac(f)then return e.knownChief(d)end;return e.known(d)end
local function bp(d,f,w)
if ac(f)then e.ch[d]={e=e.chiefEra(d),k=w,no=e.ch[d]and e.ch[d].no}else e.know[d]={e.epoch(d),w}end
end
local function a_(d,f)if ac(f)then return e.chief(d)end;return ai.mayor(p.Cities()[d])end
local function cO(d,f)if ac(f)then local t=e.ch[d];return t and t.e==e.chiefEra(d)and t.no or-999 end;return e.no[d]or-999 end
local function cs(d,f)if ac(f)then local t=e.ch[d]or{};e.ch[d]={e=e.chiefEra(d),k=t.e==e.chiefEra(d)and t.k or nil,no=B()}else e.no[d]=B()end
end
function e.need(d,f)local U=ac(f)and bR(W(d*71+e.chiefEra(d),977,100))or bR(W(d*59+e.epoch(d),974,100))
return r(20,Z(e.price(d,f)*U/5)*5)end
local function cV(d,f,j)return _(Z(cp(d)*e.need(d,f)/r(1,j)),3,45)end
function e.offer(d,f,j)local b=a.person
if b.cash<j then return false,c(false,'You are short of ')..a.dollars(j-b.cash)..'.'end
if B()-cO(d,f)<60 then return false,c(false,'You have been shown the door. Wait a couple of months.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return F.tx(function()local aK,aU=a_(d,f),e.need(d,f)
f.n=(f.n or 0)+1
if not cu(d,f)then
bp(d,f,0);cs(d,f)y.addFame(d,-5)if D(100)<=20+e.law(d)*5 then
a.EduLaw.openCase(d,c(false,'Attempted bribery'),Z(H(j,400)/2),15,7)e.msg=ac(f)and aK..c(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or aK..c(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else e.msg=aK..c(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(ac(f)and c(false,'Police')or c(false,'Town Hall'),c(false,'The bribe was refused.'))return true
end
if j<aU then
bp(d,f,1)if f.n>=4 or j<aU*0.2 and f.n>=2 then
cs(d,f)e.msg=aK..c(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
f.say=j<aU*0.35 and c(false,'"Is this for tea? I do not drink tea." The sum offended him.')or j<aU*0.7 and c(false,'"I am hard of hearing. Speak louder, much louder."')
or c(false,'"I almost heard you. Just a little louder."')end
return true
end
b.cash=b.cash-j
bp(d,f,1)if f.k=='plot'then e.take(d,f.i,j)elseif f.k=='permit'then e.perm[e.key(d,f.f,f.b)]={t=B()+180,d=f.d};if e.app and e.app.c==d then e.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then e.roof[d]={e=e.epoch(d),t=B()+180}elseif ac(f)then local ak=a.Street.get();ak.cop[d]=e.chiefEra(d);local bn=p.Cities()[d].country;ak.heat[bn]=r(0,(ak.heat[bn]or 0)-20)end
e.trail[#e.trail+1]={c=d,s=j,r=cV(d,f,j),w=12,h=ac(f)and 1 or nil}e.msg=aK..(f.k=='plot'and c(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or f.k=='permit'and c(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or f.k=='roof'and c(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or ac(f)and c(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(e.chiefFee(d))..'.'
or c(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(ac(f)and c(false,'Police')or c(false,'Town Hall'),(ac(f)and c(false,'You came to terms with the police chief: ')or c(false,'You came to terms with the mayor: '))..a.dollars(j)..'.')
return true
end)end
function e.ask(d,f)local b=a.person
if b.cash<5 then return false,c(false,'You need $5 for drinks.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-5
bp(d,f or{},cu(d,f or{})and 1 or 0)
return true
end)end
function e.known(d)local i=e.know[d];if i and i[1]==e.epoch(d)then return i[2]==1 end end
function e.go(f)e.deal=f;e.msg=nil;a.screen='bribe'end
local function cP()local d,f,b=p.S(a.hero),e.deal,a.person
if not d or not f or y.mayorCid==d and not ac(f)or f.k=='case'and not a.EduLaw.legalCase and not e.msg then a.screen=d and'place'or'map';return end
local v=p.Cities()[d]local bk=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(c(false,'A talk without witnesses'),p.title(v))local aK,i=a_(d,f),c1(d,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aK,cid=d,craftId=ac(f)and 24 or 16,slot=ac(f)and 71 or 70},nil)
a.bold(136,78,(ac(f)and c(false,'Police chief ')or c(false,'Mayor '))..aK,334,20)a.text(136,108,i==nil and c(false,'Takes money or not: unknown')or i and c(false,'They say: takes. And is building a villa')or c(false,'They say: honest. A pity'),334,17)
a.text(136,134,c(false,'Order in the country: ')..e.lawWord(d),334,17)a.text(136,160,c(false,'In the town ')..v.d.safe..'/10 · '..c(false,'you have ')..a.dollars(b.cash),334,17)if e.msg then
local h=a.wrap(e.msg,216,444,27)
a.btn(8,r(380,h+24),464,68,c(false,'Go on'),function()e.msg,e.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or bk end)a.bottom(function()e.msg,e.deal=nil,nil;a.screen=bk end)return
end
if ac(f)and e.paid(d)then
a.wrap(c(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(e.chiefFee(d))..'.',216,444,27)
a.btn(8,400,464,62,c(false,'Stop paying'),function()F.tx(function()a.Street.get().cop[d]=nil;return true end)end)a.bottom(a.go(bk));return
end
local b0=f.k=='plot'and c(false,'You need the whole plot, to be cleared: ')..X.nameOf(d,f.i)or f.k=='case'and c(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and c(false,'You need a permit: ')..e.title(f.f,f.b)or f.k=='roof'and(e.roofed(d)and c(false,'Already covers you, days left: ')..e.roofed(d)..c(false,'. You may extend it')or c(false,'Let him not notice your illegal business for half a year'))
or c(false,'Let the police look the other way: fewer raids, less searching')local h=a.wrap(f.say or b0..'.',208,444,24,3)local m,z=a.Odds.guess(e.need(d,f),d*83+(ac(f)and 1 or 2))
h=a.wrap(m and i~=false and c(false,'You would say such a person wants ')..a.dollars(m)..c(false,' to ')..a.dollars(z)..'.'or c(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),r(h+4,262),444,21,2)
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c(false,'Not now.')end end end
h=r(h+6,312)if i==nil then a.btn(8,h,464,52,c(false,'Ask around first · 2 h, $5'),ae(function()return e.ask(d,f)end))end
f.sum=_(f.sum or 50,5,r(5,b.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local dj=b.cash>=15000 and 100 or b.cash>=1500 and 10 or 5
for O=0,2 do local j=dj*({1,5,20})[O+1]a.btn(8+O*156,428,152,50,'+'..j,function()f.sum=f.sum+j end)
a.btn(8+O*156,482,152,50,'-'..j,function()f.sum=r(5,f.sum-j)end)end
a.btn(8,540,464,64,c(false,'Put into the envelope ')..a.dollars(f.sum),function()if(f.n or 0)>0 then ae(function()return e.offer(d,f,f.sum)end)();return end
a.confirm(c(false,'Offer a bribe?'),a.dollars(f.sum)..c(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),ae(function()return e.offer(d,f,f.sum)end),c(false,'Offer'))
end)a.wrap(c(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(bk))end
local cD={3,1,1,1,2}function e.key(d,x,z)return d..':'..x..':'..z end
function e.needs(x)return x==3 or x==4 or x==5 end
function e.title(x,z)return a.lower(c(ab.FORMATS[x][2],ab.FORMATS[x][3]))..', '..a.lower(ab.branchName(z))end
function e.granted(d,x,z)local s=e.perm[e.key(d,x,z)];return s and s.t>B()and s or nil end
function e.chance(d,x,z,A,bJ)local v=p.Cities()[d]local t,j=v.class or 1,X.districts(v)local a8,ch=A==1 and j>1,A==j and j>1 or j==1
local a9=v.d or{}local c8=(a9.poor or 0)/r(1,a9.pop or 1)
local c_=(a9.seek or 0)/r(1,(a9.seek or 0)+(a9.work or 0))local S={}local function Q(w,be,ba)w=Z(w);if w~=0 then S[#S+1]={w,be,ba}end;return w end
local n=62
n=n+Q(-cD[z]*(x==3 and 6 or 11)*(a8 and 1.7 or ch and 0.6 or 1)*(bJ and 0.4 or 1),'дым и грохот','smoke and noise')
n=n+Q(-(t-1)*(a8 and 13 or ch and 2 or 6),a8 and'центр богатого города'or'город небедный',a8 and'the centre of a rich town'or'the town is not poor')n=n+Q(H(26,c8*45),'городу нужны деньги','the town needs money')n=n+Q(H(24,c_*170),'людям нужна работа','people need jobs')
local aL=a.Ward.info(d,A).wealth
if j>1 then n=n+Q((5-aL)*2,aL>5 and'район богатый'or'район бедный',aL>5 and'a rich district'or'a poor district')end
if a8 and t>=2 then n=n+Q(-10,'жители центра напишут жалобу','the centre will complain')end
n=n+Q(H(8,y.getFame(d)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then n=n+Q(-12,'у вас судимость','you have a record')end
table.sort(S,function(s,h)return math.abs(s[1])>math.abs(h[1])end)return _(n,2,97),S
end
function e.fee(d)return 8+(p.Cities()[d].class or 1)*8 end
function e.filterCost(x)return Z(ab.FORMATS[x][4]*0.22)end
function e.file(d,x,z,A,bJ)local b,j=a.person,e.fee(d)if e.app then return false,c(false,'One paper is already being considered.')end
local i=e.key(d,x,z)if(e.deny[i..':'..A]or 0)>B()then return false,c(false,'Refused here. Again in ')..(e.deny[i..':'..A]-B())..c(false,' days, or another district.')end
if b.cash<j then return false,c(false,'You need ')..a.dollars(j)..'.'end
if not a.Week.spend(60)then return false,a.err end
return F.tx(function()b.cash=b.cash-j
e.app={c=d,f=x,b=z,d=A,k=bJ and 1 or nil,t=B()+6+D(9)}a.log(c(false,'Papers'),c(false,'Application filed: ')..e.title(x,z)..'.')return true
end)end
function e.answer()local m=e.app
if not m then return end
e.app=nil
local i=e.key(m.c,m.f,m.b)local t,S=e.chance(m.c,m.f,m.b,m.d,m.k)local n
if D(100)<=t then e.perm[i]={t=B()+180,d=m.d,k=m.k};n=c(false,'Permit granted: ')..e.title(m.f,m.b)..c(false,'. Valid for half a year.')
else
e.deny[i..':'..m.d]=B()+60
local C;for I,s in ipairs(S)do if s[1]<0 then C=c(s[2],s[3]);break end end
n=c(false,'Refused: ')..e.title(m.f,m.b)..(C and c(false,'. Reason: ')..C or'')..'.'end
a.log(c(false,'Papers'),n)return n
end
function e.sign(d,x,z,A)
local t=e.chance(d,x,z,A)return F.tx(function()e.perm[e.key(d,x,z)]={t=B()+180,d=A}local j=4+aa(r(0,70-t)/6)y.changeApproval(d,-j);k.susp=H(100,k.susp+12)a.err=c(false,'Signed. The town noticed: approval -')..j..'%.'
return true
end)end
function e.settle(x,s)local v=p.Cities()[x.cid]local A=_(s and s.d or 1,1,X.districts(v))local c6=X.plan(x.cid)local n=W(x.cid*7+x.id,973,36)for I,b0 in ipairs({'free','field','wood','ruin','house'})do
for O=0,35 do
local J=(A-1)*36+(n+O-1)%36+1
if c6[J].t==b0 then X.own[x.cid]=X.own[x.cid]or{};X.own[x.cid][J]={k='firm',f=x.id};X.touch();return J end
end
end
end
function e.open(d,x,z)local s=e.granted(d,x,z)if not s then return false,c(false,'A town permit is needed.')end
local bN=s.k and e.filterCost(x)or 0
if a.person.cash<ab.FORMATS[x][4]+ab.start(x)+bN then return false,c(false,'You need ')..a.dollars(ab.FORMATS[x][4]+ab.start(x)+bN)..'.'end
local K,g=ab.openNew(d,x,ab.start(x),nil,false,z)if not K then return false,g end
a.person.cash=a.person.cash-bN
e.perm[e.key(d,x,z)]=nil
e.settle(ab.firms[#ab.firms],s)return true
end
local function cS()local d,f=p.S(a.hero),e.pick
local v=d and p.Cities()[d]if not v or v.ghost or not f then a.screen='business';return end
local j=X.districts(v)f.d=_(f.d or j,1,j)local aA=ab.chosenBranch or 1
a.header(c(false,'A permit for production'),e.title(f.f,aA))local m=e.app
if m then
a.wrap(c(false,'The committee is considering: ')..e.title(m.f,m.b)..', '..p.title(p.Cities()[m.c])..c(false,'. The answer in days: ')..r(1,m.t-B())..'.',90,444,28)
if m.c==d and y.mayorCid~=d then a.btn(8,230,464,62,c(false,'Talk to the mayor'),function()e.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,c(false,'Withdraw the application'),function()F.tx(function()e.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local s=e.granted(d,f.f,aA)if s then
a.wrap(c(false,'The permit is here: ')..a.Ward.name(d,s.d or 1)..c(false,', days left ')..s.t-B()..c(false,'. The business will open in this district, the plot is set aside.')..(s.k and c(false,' The paper demands filters: another ')..a.dollars(e.filterCost(f.f))..'.'or''),90,444,27)
local an=ab.FORMATS[f.f][4]+ab.start(f.f)+(s.k and e.filterCost(f.f)or 0)a.btn(8,260,464,70,c(false,'Open · ')..a.dollars(ab.FORMATS[f.f][4]+ab.start(f.f)+(s.k and e.filterCost(f.f)or 0)),function()if a.person.cash<an then ab.credit(an,a.upper(e.title(f.f,aA)),function()return e.open(d,f.f,aA)end);return end
local K,V=e.open(d,f.f,aA)if K then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c(false,'Where to put it'),448,20)local Q=aa(464/j)for i=1,j do
a.btn(8+(i-1)*Q,102,Q-4,54,j==1 and c(false,'By the village')or a.Ward.name(d,i),function()f.d=i end)
if i==f.d then a.ink(14+(i-1)*Q,148,Q-16,5)end
end
a.btn(8,166,464,54,(f.k and'● 'or'○ ')..c(false,'Fit filters · ')..a.dollars(e.filterCost(f.f)),function()f.k=not f.k end)local t,S=e.chance(d,f.f,aA,f.d,f.k)a.bar(236,c(false,'Chance'),t,100)
local h=280
for i=1,H(5,#S)do a.bold(16,h,(S[i][1]>0 and'+'or'')..S[i][1],60,19);a.text(80,h,c(S[i][2],S[i][3]),384,19);h=h+28 end
h=432
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c(false,'Not now.')end end end
a.btn(8,h,464,62,c(false,'File the application · 1 h, ')..a.dollars(e.fee(d)),ae(function()return e.file(d,f.f,aA,f.d,f.k)end))if y.mayorCid==d then
a.btn(8,h+72,464,62,c(false,'Sign it yourself'),function()
a.confirm(c(false,'Sign it yourself?'),c(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()e.sign(d,f.f,aA,f.d)end,c(false,'Sign'))
end)else a.btn(8,h+72,464,62,c(false,'Talk to the mayor'),function()e.go({k='permit',f=f.f,b=aA,d=f.d})end)end
a.wrap(c(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function e.clerk()local O=a.Jobs and a.Jobs.current;return O and O.craftId==16 and O or nil end
function e.office()return y.mayorCid>0 and'mayor'or e.clerk()and'clerk'or nil end
function e.dirty()return e.st=='take'end
local function b9(w)if y.mayorCid>0 then k.susp=_(k.susp+w,0,100)else e.dirt=_(e.dirt+w,0,100)end end
E.ext.dirt=function(I,w)b9(w);return w>0 and c(false,'People may find out.')or nil end
E.ext.honor=function(I,w)e.honor=e.honor+w end
E.ext.pay=function(I,w)local O=e.clerk();if O then O.weeklyPay=Z(O.weeklyPay*(1+w/100));return c(false,'Pay +')..w..'%.'end end
E.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(b,m)e.honor=e.honor+4;local t=m.c or p.S(a.hero);if t and y.mayorCid~=t and e.takes(t)and D(2)==1 then e.ousted(t);return c(false,'They pulled a thread and out came the mayor. The town has a new one. ')..E.fx(b,{fame=10,stress=10},m)end;return E.fx(b,{fame=6,stress=10},m)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(b,m)if b.cash<120 then a.err=c(false,'You need $120.');return false end;b9(-60);e.honor=0;return E.fx(b,{cash=-120,fame=-6,stress=-8},m)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local a6={'g_permit','g_land','g_nephew','g_folder'}function e.ousted(d)e.fell[d]=e.epoch(d)+1
a.log(c(false,'Scandal'),c(false,'The mayor was dismissed for bribery: ')..p.title(p.Cities()[d])..c(false,'. The new mayor: ')..ai.mayor(p.Cities()[d])..'.')
end
local b8={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function e.income(d)local t,O=p.Cities()[d].class or 1,e.clerk();return y.mayorCid==d and 20+t*15 or 4+t*3+(O and O.tier or 1)*4 end
local function cT()local u=e.office()if not u then a.screen='deals';return end
local d=u=='mayor'and y.mayorCid or e.clerk().cid
a.header(c(false,'How you serve'),u=='mayor'and c(false,'you are the mayor')or e.clerk().posTitle)local h=78
for I,n in ipairs(b8)do
a.card(8,h,464,124,function()F.tx(function()e.st=n[1];return true end)end)if e.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(e.st==n[1]and'● 'or'○ ')..G(n[2])..(n[1]=='take'and' · +'..a.dollars(e.income(d))..c(false,'/wk')or''),430,21)a.wrap(G(n[3]),h+42,432,23,3)h=h+134
end
local A=u=='mayor'and k.susp or e.dirt
a.bar(h+6,c(false,'Traces'),A,100)a.wrap((e.st=='honest'and u=='clerk'and c(false,'Weeks to the rise: ')..r(1,12-e.honor)..'. 'or'')
..c(false,'Order in the country: ')..e.lawWord(d)..c(false,'. The stricter it is, the sooner traces are found.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function b2(b,R)local function ah(n)if R and not R.stopReason then R.stopReason=n end end
for i=#e.trail,1,-1 do
local z=e.trail[i]z.w=z.w-1
if D(1000)<=z.r*10/12 then
table.remove(e.trail,i)if z.h then e.sack[z.c]=(e.sack[z.c]or 0)+1;a.Street.get().cop[z.c]=nil;a.log(c(false,'Scandal'),c(false,'The police chief was dismissed for bribery: ')..p.title(p.Cities()[z.c])..'.')
elseif y.mayorCid~=z.c then e.ousted(z.c)end
a.EduLaw.openCase(z.c,c(false,'Bribery'),z.s,20,7)ah(z.h and c(false,'The bribe came to light: the police chief is out and you face a trial.')or c(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif z.w<=0 then table.remove(e.trail,i)end
end
local bK=a.Street.get().cop
for t,g in pairs(bK)do
local cn=e.chiefEra(t)if g==true then bK[t]=cn elseif g~=cn then bK[t]=nil;a.log(c(false,'Police'),p.title(p.Cities()[t])..c(false,': a new police chief, ')..e.chief(t)..c(false,', who knows nothing of the old envelopes.'))end
end
for t,C in pairs(e.roof)do if C.t<=B()or C.e~=e.epoch(t)then e.roof[t]=nil end end
for i,s in pairs(e.perm)do if s.t<=B()then e.perm[i]=nil end end
for i,A in pairs(e.deny)do if A<=B()then e.deny[i]=nil end end
local u=e.office()if not u then e.dirt=r(0,e.dirt-1);e.honor=0;return end
local d=u=='mayor'and y.mayorCid or e.clerk().cid
local dg=0.5+e.law(d)/10
if e.st=='take'then
local j=e.income(d)b.cash=b.cash+j;if R then R.earned=(R.earned or 0)+j end
e.honor=0
if u=='mayor'then k.susp,k.took=H(100,k.susp+3),k.took+j else e.dirt=H(100,e.dirt+3)end
elseif e.st=='honest'then
e.honor=e.honor+1
if u=='mayor'then k.susp=r(0,k.susp-1);if e.honor%2==0 then y.changeApproval(d,1)end
else
e.dirt=r(0,e.dirt-2)if e.honor>=12 then
e.honor=0;local O=e.clerk();O.weeklyPay=Z(O.weeklyPay*1.06);y.addFame(d,4)
a.log(c(false,'Service'),c(false,'A rise for honest service: ')..a.dollars(O.weeklyPay)..c(false,' a week.'))end
end
else e.dirt=r(0,e.dirt-1)end
if u=='clerk'and e.dirt>8 and D(1000)<=e.dirt*2.2*dg then
a.EduLaw.openCase(d,c(false,'Corruption'),60+e.dirt*2,30,7)a.Jobs.quit();e.dirt=0
ah(c(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if B()>=e.next and p.S(a.hero)==d then
local A=u=='mayor'and k.susp or e.dirt
local i=A>=22 and D(2)==1 and'g_black'or e.st=='honest'and D(4)==1 and'g_pie'or a6[D(#a6)]if i~=e.last and E.push(i,{c=d})then e.last=i;e.next=B()+18+D(16)end
end
end
local function aO(b,R)if e.app and B()>=e.app.t then local n=e.answer();if R and n and not R.stopReason then R.stopReason=n end end
end
local b7={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}F.reg('power',{reset=function()at();e.last=nil end,week_end=b2,day_step=aO,extra=function()local s={};for I,i in ipairs(b7)do s[i]=e[i]end;return s end,
setExtra=function(s)at();for I,i in ipairs(b7)do if s[i]~=nil then e[i]=s[i]end end end,deal_cards=function(aC)if e.app then aC[#aC+1]={c(false,'Permit: an answer in days: ')..r(1,e.app.t-B()),function()e.pick={f=e.app.f,d=e.app.d};a.screen='permit'end}end
local u=e.office()if u then local n;for I,g in ipairs(b8)do if g[1]==e.st then n=G(g[2])end end;aC[#aC+1]={c(false,'Service: ')..a.lower(n),a.go('stance')}end
local aS=a.EduLaw.legalCase
if aS and p.S(a.hero)==aS.cid and y.mayorCid~=aS.cid then aC[#aC+1]={c(false,'Hush up the case through the mayor'),function()e.go({k='case'})end}end
end,screens={bribe=cP,permit=cS,stance=cT},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c=a.L
local p,N,E,ad=a.World,a.Hero,a.Scene,a.EduLaw
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=E.dice
local af=12345
local function as(ay)af=af%44488*48271-af//44488*3399;if af<=0 then af=af+2147483647 end;af=af-(a.hr or 1)%100003;if af<=0 then af=af+2147483646 end;return af/2147483647*100<ay end
local o={next=40,seen={},msg=nil}
a.Body=o
o.lot=as
function o.die(bI,br)local b=a.person
if not b or not b.alive then return end
b.alive,b.health,b.deathCause,b.deathNote=false,0,bI,br
ad.checkDeathBio()end
local ao={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}o.AIL=ao
local cC={'heart','tb','ulcer','tumor','sugar','back'}local cE={{false,'early'},{false,'middle'},{false,'severe'}}
function o.yearly(b,i)local m,v=N.age(b),p.city(a.hero)local A=v and v.d or{}local ak,O=b.stress or 0,a.Jobs and a.Jobs.current
if i=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+ak/60)elseif i=='tb'then return(a.year<1950 and 1.1 or 0.25)*((A.clean or 5)<=4 and 1.6 or 1)*(b.housing=='none'and 3 or 1)*(N.trait(b,'lungs')and 2 or 1)*((b.satiety or 60)<35 and 1.6 or 1)
elseif i=='ulcer'then return 0.9*(ak>50 and 2.5 or 1)*((b.satiety or 60)<40 and 2 or 1)elseif i=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((A.clean or 5)<=3 and 1.5 or 1)elseif i=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(O and O.load==3 and 2.5 or 0)end
end
function o.odds(i,n)local h=a.year
if i=='heart'then return 0,h<1950 and 65 or h<1980 and 80 or 93,0
elseif i=='tb'then if h<1946 then return 34-n*6,45,0 end;return 96-n*4,4,0
elseif i=='ulcer'then return h<1945 and 80 or 93,10,h<1930 and 6 or h<1945 and 3 or 1
elseif i=='tumor'then return _(Z(50+(h-1930)*0.5-n*14),8,85),12,(h<1945 and 6 or 2)+n
elseif i=='sugar'then return 0,h<1923 and 35 or 95,0
else return 10,80,0 end
end
function o.find(b,i)for J,g in ipairs(b.ail or{})do if g.k==i then return g,J end end end
local function aR(g)return(g.h or 0)>B()end
function o.catch(b,i)b.ail=b.ail or{};if not o.find(b,i)then b.ail[#b.ail+1]={k=i,s=1};a.dirty=true end end
function o.treat(i)local b,d=a.person,p.S(a.hero)local g,J=o.find(b,i)if not g or not d then return false end
if aR(g)then return false,c(false,'The treatment still holds.')end
local ak,aJ=ad.localClinicState(d)if ak~='open'then return false,aJ end
local j=o.price(i,g.s)if b.cash<j then return false,c(false,'You need ')..a.dollars(j)..'.'end
if not a.Week.spend(240)then return false,a.err end
return F.tx(function()b.cash=b.cash-j
local ce,cY,cN=o.odds(i,g.s)local C=D(100)if C<=cN then o.die(i,c(false,'The operation took three hours. The surgeon did all he could.'));return true end
if ao[i][5]then b.energy=r(5,b.energy-40)end
local f=D(100)if f<=ce then table.remove(b.ail,J);o.msg=G(ao[i][1])..c(false,': cured.')elseif f<=ce+cY then g.h=B()+182;g.s=r(1,g.s-1);o.msg=G(ao[i][1])..c(false,': it has gone quiet. Repeat the treatment in half a year.')
else g.f=B();o.msg=G(ao[i][1])..c(false,': it did not help. You may try again.')end
a.log(c(false,'Hospital'),o.msg)return true
end)end
function o.price(i,n)return Z(ao[i][4]*(0.7+n*0.3))end
function o.exam()
local b,d=a.person,p.S(a.hero)if not d then return false,c(false,'Doctors are found in towns.')end
local ak,aJ=ad.localClinicState(d)if ak~='open'then return false,aJ end
if b.cash<8 then return false,c(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-8;b.exam=B()local j=0
for I,g in ipairs(b.ail or{})do if not g.v then j=j+1;g.v=1 end end
o.msg=j>0 and c(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or c(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local a4={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function o.hurt(b,i,S)local A=a4[i]if b.inj and b.inj.w>=A[2]then return end
b.inj={k=i,w=A[2]}b.health=r(8,b.health-8*A[3]);b.energy=r(5,b.energy-20)a.log(c(false,'Injury'),G(A[1])..'. '..(S or''))return G(A[1])..'. '..(S or'')end
function o.heal()
local b,d=a.person,p.S(a.hero)local f=b.inj
if not f or f.c then return false,c(false,'The injury is being treated.')end
if not d then return false,c(false,'Doctors are found in towns.')end
local ak,aJ=ad.localClinicState(d)
if ak~='open'then return false,aJ end
if b.cash<12 then return false,c(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-12;f.c=1;f.w=r(1,math.ceil(f.w*0.6));o.msg=c(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function cG(b,R)local ah
local bq=R and R.loadToday
local cv=(b.energy or 50)<30 and 1.6 or 1
local O=a.Jobs and a.Jobs.current
if bq and bq>=2 and O and as((bq==3 and 0.1 or 0.035)*cv*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if D(100)<=4 then return o.die('work',c(false,'The machine was not stopped in time. The shift was sent home.'))end
ah=o.hurt(b,({'arm','cut','burn','leg','ribs'})[D(5)],c(false,'It happened at work. The shop collected ')..a.dollars(O.weeklyPay)..'.')
b.cash=b.cash+O.weeklyPay
if a.Maim and D(100)<=(bq==3 and 7 or 4)then ah=a.Maim.give(b,b.inj and b.inj.k=='burn'and'eye'or b.inj and b.inj.k=='leg'and'leg'or'arm',c(false,'The machine was stopped a second too late.'))or ah end
end
local V,v=a.current(),p.city(a.hero)if(V==12 or V<=2)and a.heat(a.hero)<=2 and as(0.03*cv*(N.age(b)>60 and 2.5 or 1))then
ah=o.hurt(b,D(2)==1 and'leg'or'arm',c(false,'Ice, a porch, three steps.'))end
if not a.Street and v and not v.ghost and v.d and v.d.safe<=4 and as(0.02*(5-v.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if D(100)<=3 then return o.die('crime',c(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local j=H(b.cash,10+aa(b.cash*0.15));if j>120 then j=120 end
b.cash=b.cash-j
ah=o.hurt(b,D(2)==1 and'ribs'or'head',c(false,'You were beaten and robbed of ')..a.dollars(j)..'.')
end
if as(0.0006)then
local n=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[D(4)]
return o.die('luck',G(n))end
return ah
end
function o.road(cZ)local b=a.person
if not b or not b.alive or a.noEvents then return end
if as(cZ*0.012*(a.year<1960 and 1.3 or 1))then
if D(100)<=14 then o.die('crash',c(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=o.hurt(b,({'ribs','head','leg','arm'})[D(4)],c(false,'An accident on the way.'))if a.Maim and D(100)<=7 then a.err=a.Maim.give(b,({'leg','lame','eye','arm'})[D(4)],c(false,'An accident on the way.'))or a.err end
end
end
function o.ageRisk(b)local m=N.age(b)return m<50 and 0 or H(60,1.5*1.1^(m-55)*(1.7-(b.health or 80)/130))end
function o.risk(b)local S,n={},0
local function Q(j,be,ba)if j>=0.1 then n=n+j;S[#S+1]={j,c(be,ba)}end end
Q(o.ageRisk(b),'возраст','age')
for I,g in ipairs(b.ail or{})do
if g.v or g.s>=2 then local A=ao[g.k];if A[3]>0 and not aR(g)then Q(g.s==3 and H(90,A[3]*40)or g.s==2 and A[3]*9 or A[3]*2.5,a.lower(G(A[1])),a.lower(G(A[1])))end end
end
local O,v=a.Jobs and a.Jobs.current,p.city(a.hero)if O and(O.load or 1)>=2 then Q((O.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(b.health or 80)<40 then Q((40-b.health)*0.8,'слабое здоровье','poor health')end
if(b.illness or 0)>=2 then Q(b.illness*12,'тяжёлая болезнь','a serious illness')end
if(b.satiety or 60)<20 then Q(15,'голод','hunger')end
if b.housing=='none'and not b.tent then Q(4,'ночёвки на улице','nights in the open')end
if v and v.d and v.d.safe and v.d.safe<=4 then Q((5-v.d.safe)*0.22,'опасный город','a dangerous town')end
Q(0.6,'случай','chance')table.sort(S,function(s,h)return s[1]>h[1]end)return H(99,n),S
end
local function aO(b,R)if not b.alive then return end
if b.inj then b.energy=r(0,b.energy-5*a4[b.inj.k][3])end
for I,g in ipairs(b.ail or{})do if g.s>=2 and not aR(g)then b.energy=r(0,b.energy-(g.s==3 and 10 or 4))end end
if a.noEvents then return end
local n=cG(b,R)if n and R and not R.stopReason then R.stopReason=n end
end
local cz={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function b2(b,R)if not b.alive then return end
local function ah(n)a.log(c(false,'Health'),n);if R and not R.stopReason then R.stopReason=n end end
local f=b.inj
if f then
if not f.c and(f.k=='cut'or f.k=='burn')and as(a.year<1943 and 14 or 6)and(b.illness or 0)<2 then b.illness=2;ah(c(false,'The wound is infected. You need a doctor.'))
elseif a.Maim and not f.c and f.k=='cut'and(b.illness or 0)>=2 and as(a.year<1943 and 16 or 5)then ah(a.Maim.give(b,D(2)==1 and'arm'or'leg',c(false,'The wound was neglected. The surgeon chose life.'))or'')end
f.w=f.w-1
if f.w<=0 then
b.inj=nil
if not f.c and(f.k=='leg'or f.k=='arm')and D(100)<=30 then
local j=f.k=='leg'and 2 or 3;b.stats[j]=r(1,b.stats[j]-1)ah(G(a4[f.k][1])..c(false,': it healed badly. ')..N.statNames()[j]..' -1.')else ah(G(a4[f.k][1])..c(false,': healed.'))end
end
end
if as(o.ageRisk(b)/52)then
return o.die(N.age(b)>=65 and'age'or'heart',N.age(b)>=65 and c(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or c(false,'The heart stopped in the middle of an ordinary day.'))
end
if a.noEvents then return end
for I,i in ipairs(cC)do if not o.find(b,i)and as(o.yearly(b,i)/52)then o.catch(b,i)end end
for I,g in ipairs(b.ail or{})do
local A=ao[g.k]if aR(g)then
elseif g.s==3 then
b.health=r(5,b.health-1)if A[3]>0 and as(A[3])then return o.die(g.k,c(false,'The illness outlived you, but not by much.'))end
elseif as(g.k=='tumor'and 4 or 1.3)then
g.s=g.s+1;g.v=1
ah(G(A[1])..': '..G(A[2])..'. '..(g.s==3 and c(false,'This is now dangerous.')or c(false,'You should see a doctor.')))end
end
if B()>=o.next and p.S(a.hero)then
local aE=o.find(b,'heart')local bb={}for I,i in ipairs(cz)do if i=='b_side'and not o.seen[i]and D(4)==1 or i~='b_side'and(not o.seen[i]or B()-o.seen[i]>900)then bb[#bb+1]=i end end
local i=aE and aE.s>=2 and not aR(aE)and D(3)==1 and'b_heart'or bb[1]and bb[D(#bb)]
if i=='b_heart'and not aE and(N.age(b)<48 or D(3)>1)then i=nil end
if not i then o.next=B()+60 elseif E.push(i,{c=p.S(a.hero)})then o.seen[i]=B();o.next=B()+80+D(110)end
end
end
local function bm(m)local ak=m.c and ad.localClinicState(m.c);return ak=='open'end
local function am(bX,bI,br,bQ,bv)return function(b,m)local j=type(bX)=='function'and bX(b,m)or bX
if D(100)<=j then o.die(bI,G(br));return G(br)end
return E.fx(b,type(bQ)=='function'and bQ(b,m)or bQ,m)..(bv and' '..G(bv)or'')end
end
local function dp(i)return function(b)return o.hurt(b,i)or''end end
E.ext.hurt=function(b,w)return o.hurt(b,w)end
E.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(b,m)if b.cash<30 and bm(m)then b.cash=0 elseif b.cash>=30 then b.cash=b.cash-30 end
local j=bm(m)and(a.year<1945 and 3 or 1)or 12
if D(100)<=j then o.die('side',c(false,'The operation was an hour too late.'));return''end
b.energy=20;return E.fx(b,{health=-6,stress=6},m)..(bm(m)and c(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or c(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},am(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(b,m)b.cash=r(0,b.cash-20);if D(100)<=(bm(m)and(a.year<1960 and 8 or 4)or 18)then o.die('heart',c(false,'Help was running up the stairs. One floor short.'));return''end;o.catch(b,'heart');local g=o.find(b,'heart');g.v=1;return E.fx(b,{health=-18,stress=5},m)..c(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},am(28,'heart',{false,'They found the key in the lock, already turned.'},function(b)o.catch(b,'heart');o.find(b,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},am(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},am(function(b)return r(2,12-b.stats[2]-aa(b.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},am(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(b)if D(3)==1 then b.illness=r(b.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(b,m)if b.cash<15 then a.err=c(false,'You need $15.');return false end;return E.fx(b,{cash=-15,energy=-10,stress=5},m)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},am(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},am(function(b)return r(1,5-aa(b.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(b)return D(12)>b.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},am(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},am(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function bL()local b=a.person
local C,S=o.risk(b)a.header(c(false,'Health'),a.years(N.age(b))..c(false,' · the most health ')..N.healthCap(b))a.bar(76,c(false,'Health'),b.health,100)a.bold(16,108,c(false,'Risk to die within a year: ')..(C<1 and'<1'or tostring(Z(C)))..'%',448,22)
local n=''for i=1,H(4,#S)do n=n..(i>1 and', 'or'')..S[i][2]..' '..(S[i][1]<1 and'<1'or tostring(Z(S[i][1])))end
local h=a.wrap(c(false,'It is made of: ')..n..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c(false,'Not now.')else a.err=o.msg end;o.msg=nil end end
if(b.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,N.illName(b.illness),420,19);a.text(18,h+32,c(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,h+12,'›',22,26);h=h+64
end
if b.inj then
a.card(8,h,464,58);a.bold(18,h+6,G(a4[b.inj.k][1]),300,19);a.text(18,h+32,c(false,'heals in weeks: ')..b.inj.w..(b.inj.c and c(false,' · treated')or''),310,16)if not b.inj.c then a.btn(344,h+6,122,46,c(false,'Treat · $12'),ae(o.heal))end
h=h+64
end
if a.Maim and p.S(a.hero)then local dm=a.Maim.rows(b,h);if o.msg then a.err=o.msg;o.msg=nil end;h=dm end
local a_=0
for I,g in ipairs(b.ail or{})do
if(g.v or g.s>=2)and h<540 then
a_=a_+1
a.card(8,h,464,58);a.bold(18,h+6,G(ao[g.k][1])..' · '..G(cE[g.s]),320,18)
a.text(18,h+32,aR(g)and c(false,'quiet, days left: ')..g.h-B()or G(ao[g.k][2]),320,16)if not aR(g)then
a.btn(344,h+6,122,46,c(false,'Treat'),function()local t,aE,A=o.odds(g.k,g.s)a.confirm(G(ao[g.k][1]),a.upper(G(ao[g.k][6]))..', '..a.dollars(o.price(g.k,g.s))..c(false,'. Cures it: ')..t..c(false,'%, quiet for half a year: ')..H(100-t,aE)..'%'..(A>0 and c(false,'. Risk to die on the table: ')..A..'%'or'')..'.',ae(function()return o.treat(g.k)end),c(false,'Treat it'))
end)end
h=h+64
end
end
if a_==0 and not b.inj and(b.illness or 0)==0 then h=a.wrap(c(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),h+6,444,24)+8 end
a.btn(8,610,228,62,c(false,'Check-up · 2 h, $8'),ae(o.exam))a.btn(244,610,228,62,c(false,'Hospitals'),a.go('clinic'))if b.exam then a.text(16,582,c(false,'Last check-up, days ago: ')..B()-b.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
F.reg('body',{reset=function()o.next,o.seen,o.msg=40,{},nil end,day_step=aO,week_end=b2,extra=function()return{n=o.next,l=o.seen,r=af}end,setExtra=function(s)o.next,o.seen,o.msg=s.n or B()+20,type(s.l)=='table'and s.l or{},nil;af=s.r or af end,
screens={body=bL},})
end
