local z=L17
do
local b=z.V
local Q,I,v,D,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c,an=b.L,b.roll
local o,as,bK,N,at,W,ag,ab,H=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local t=H.dice
local d={}b.Power=d
local function a6()d.st,d.dirt,d.honor,d.next,d.know,d.fell,d.no,d.app,d.perm,d.deny,d.trail,d.deal,d.pick,d.ch,d.sack,d.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a6()function d.epoch(f)return f and d.fell[f]or 0 end
function d.law(f)return an(o.Cities()[f].country or 1,971,10)end
function d.takes(f)local r=o.Cities()[f]if not r or r.ghost or W.mayorCid==f then return false end
local aD,aF=d.law(f),r.d and r.d.safe or 5
if aD>=8 or aF>=9 then return false end
return an(f*61+d.epoch(f),972,60)+(8-aD)*5+(8-aF)*3>=44
end
local bL={{false,'weak'},{false,'so-so'},{false,'strict'}}function d.lawWord(f)local l=d.law(f);return E(bL[l<=3 and 1 or l<=7 and 2 or 3])end
local function aO(f,b_)local l=5+d.law(f)*3+(o.Cities()[f].d.safe or 5);return P(b_ and Q(l/2)or l,3,45)end
d.risk=aO
local function cr(f,G)local cl=at.razeMan(N.plan(f)[G])return D((o.Cities()[f].class or 1)*18+cl*2*at.wage(f)*0.35+at.anger(f,G)*7)
end
function d.price(f,g)local r=o.Cities()[f]local a=r.class or 1
local l=g.k=='chief'and 30+a*25 or g.k=='roof'and 40+a*40 or g.k=='plot'and cr(f,g.i)or g.k=='case'and D(b.EduLaw.legalCase.fine*0.8+b.EduLaw.legalCase.prisonDays*6+40)or(30+(r.class or 1)*30)*(g.f==4 and 2 or 1)+v(0,60-d.chance(f,g.f,g.b,g.d))*2
return v(20,D(l/5)*5)end
function d.take(f,G,co)local s=N.plan(f)[G]local C={k='lot',c=co}if s.t=='obj'then C.b,C.bk='bld',s.k
elseif s.t=='park'or s.t=='church'or s.t=='bank'or s.t=='club'then C.b,C.bk='bld',s.t
elseif s.t=='own'and s.o.k=='m'then C.b,C.bk='bld',tonumber(s.o.s)or s.o.s
elseif s.t=='own'and s.o.k=='clear'then C.b=nil
elseif s.t=='free'then C.b=nil
elseif N.LAND[s.t]then C.b=s.t
else return false end
at.drop(f,s)N.own[f]=N.own[f]or{}N.own[f][G]=C
N.touch();as.refresh()return true
end
function d.forSale(s)
return s.t=='obj'and as.private(s.k)end
function d.unseat(f)d.fell[f]=(d.fell[f]or 0)+1;d.no[f]=nil;if d.app and d.app.c==f then d.app=nil end end
function d.canAsk(f,G)local s=N.plan(f)[G]if W.mayorCid==f then return false end
return s.t=='obj'and not(s.k>=5 and s.k<=8 or s.k==14)or s.t=='park'or s.t=='church'or s.t=='own'and s.o.k=='m'and not s.o.w
end
function d.buyPrice(f,G)local s=N.plan(f)[G]local r=o.Cities()[f]local cj=(bK.homePrice(r)or 400)*0.06*b.Ward.land(f,G)local V,b3=N.grade(f,s.k,s.u)local b0=(s.k==13 and 1500 or s.k==21 and 4200 or 420)*(b3 and 0.4 or 0.6+V*0.05)
return D((cj+b0)/5)*5
end
function d.buy(f,G)local s,e=N.plan(f)[G],b.person
if not d.forSale(s)then return false,c(false,'This building is not for sale.')end
local l=d.buyPrice(f,G)if e.cash<l then return false,c(false,'You are short of ')..b.dollars(l-e.cash)..'.'end
return z.tx(function()e.cash=e.cash-l
b.log(c(false,'Land'),c(false,'Bought together with the plot: ')..as.placeName(s.k)..', '..b.dollars(l)..'.')return d.take(f,G,l)end)end
function d.shut(f,G)local s=N.plan(f)[G]
local g=s.t=='own'and s.o
if not g or g.k~='firm'then return false end
local w,l=at.firm(g.f)if not w then return false end
return z.tx(function()if(w.acqK or 0)>0 then at.drop(f,{t='obj',k=w.acqK,u=w.acqU})end
local cu=ab.retail(w)ab.closeAndSellFirm(l)
N.own[f][G]={k='lot',b='bld',bk=cu and 19 or 13,c=N.landPrice(f,G)or 20}for n,p in pairs(N.own[f])do if p.f==w.id and p.k~='lot'then N.own[f][n]={k='lot',b='bld',bk=13,c=20}end end
N.touch()return true
end)end
local function a1(l)return l<=50 and 1 or l<=80 and 1.8 or 4 end
function d.chiefEra(f)return Q((b.year+an(f,975,4))/4)*100+d.epoch(f)*10+(d.sack[f]or 0)%10 end
function d.chief(f)return as.mayor({originId=f*23+d.chiefEra(f)%9973})end
function d.chiefTakes(f)local r=o.Cities()[f]if not r or r.ghost then return false end
local aD,aF=d.law(f),r.d and r.d.safe or 5
if aD>=9 or aF>=10 then return false end
return an(f*67+d.chiefEra(f),976,60)+(8-aD)*4+(8-aF)*3>=36
end
function d.knownChief(f)local a=d.ch[f];if a and a.e==d.chiefEra(f)and a.k then return a.k==1 end end
function d.chiefFee(f)return D((4+(o.Cities()[f].class or 1)*4)*a1(an(f*71+d.chiefEra(f),977,100)))end
function d.paid(f)return b.Street and b.Street.get().cop[f]and true or false end
function d.roofed(f)local C=d.roof[f];if C and C.e==d.epoch(f)and C.t>x()then return C.t-x()end end
local function S(g)return g.k=='chief'end
local function bA(f,g)if S(g)then return d.chiefTakes(f)end;return d.takes(f)end
local function ch(f,g)if S(g)then return d.knownChief(f)end;return d.known(f)end
local function aM(f,g,B)
if S(g)then d.ch[f]={e=d.chiefEra(f),k=B,no=d.ch[f]and d.ch[f].no}else d.know[f]={d.epoch(f),B}end
end
local function av(f,g)if S(g)then return d.chief(f)end;return as.mayor(o.Cities()[f])end
local function b5(f,g)if S(g)then local a=d.ch[f];return a and a.e==d.chiefEra(f)and a.no or-999 end;return d.no[f]or-999 end
local function bz(f,g)if S(g)then local a=d.ch[f]or{};d.ch[f]={e=d.chiefEra(f),k=a.e==d.chiefEra(f)and a.k or nil,no=x()}else d.no[f]=x()end
end
function d.need(f,g)local V=S(g)and a1(an(f*71+d.chiefEra(f),977,100))or a1(an(f*59+d.epoch(f),974,100))
return v(20,D(d.price(f,g)*V/5)*5)end
local function ca(f,g,l)return P(D(aO(f)*d.need(f,g)/v(1,l)),3,45)end
function d.offer(f,g,l)local e=b.person
if e.cash<l then return false,c(false,'You are short of ')..b.dollars(l-e.cash)..'.'end
if x()-b5(f,g)<60 then return false,c(false,'You have been shown the door. Wait a couple of months.')end
if(g.n or 0)==0 and not b.Week.spend(60)then return false,b.err end
return z.tx(function()local al,am=av(f,g),d.need(f,g)
g.n=(g.n or 0)+1
if not bA(f,g)then
aM(f,g,0);bz(f,g)W.addFame(f,-5)if t(100)<=20+d.law(f)*5 then
b.EduLaw.openCase(f,c(false,'Attempted bribery'),D(I(l,400)/2),15,7)d.msg=S(g)and al..c(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or al..c(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else d.msg=al..c(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
b.log(S(g)and c(false,'Police')or c(false,'Town Hall'),c(false,'The bribe was refused.'))return true
end
if l<am then
aM(f,g,1)if g.n>=4 or l<am*0.2 and g.n>=2 then
bz(f,g)d.msg=al..c(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
g.say=l<am*0.35 and c(false,'"Is this for tea? I do not drink tea." The sum offended him.')or l<am*0.7 and c(false,'"I am hard of hearing. Speak louder, much louder."')
or c(false,'"I almost heard you. Just a little louder."')end
return true
end
e.cash=e.cash-l
aM(f,g,1)if g.k=='plot'then d.take(f,g.i,l)elseif g.k=='permit'then d.perm[d.key(f,g.f,g.b)]={t=x()+180,d=g.d};if d.app and d.app.c==f then d.app=nil end
elseif g.k=='case'then b.EduLaw.legalCase=nil
elseif g.k=='roof'then d.roof[f]={e=d.epoch(f),t=x()+180}elseif S(g)then local aa=b.Street.get();aa.cop[f]=d.chiefEra(f);local br=o.Cities()[f].country;aa.heat[br]=v(0,(aa.heat[br]or 0)-20)end
d.trail[#d.trail+1]={c=f,s=l,r=ca(f,g,l),w=12,h=S(g)and 1 or nil}d.msg=al..(g.k=='plot'and c(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or g.k=='permit'and c(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or g.k=='roof'and c(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or S(g)and c(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..b.dollars(d.chiefFee(f))..'.'
or c(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))b.log(S(g)and c(false,'Police')or c(false,'Town Hall'),(S(g)and c(false,'You came to terms with the police chief: ')or c(false,'You came to terms with the mayor: '))..b.dollars(l)..'.')
return true
end)end
function d.ask(f,g)local e=b.person
if e.cash<5 then return false,c(false,'You need $5 for drinks.')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-5
aM(f,g or{},bA(f,g or{})and 1 or 0)
return true
end)end
function d.known(f)local h=d.know[f];if h and h[1]==d.epoch(f)then return h[2]==1 end end
function d.go(g)d.deal=g;d.msg=nil;b.screen='bribe'end
local function b6()local f,g,e=o.S(b.hero),d.deal,b.person
if not f or not g or W.mayorCid==f and not S(g)or g.k=='case'and not b.EduLaw.legalCase and not d.msg then b.screen=f and'place'or'map';return end
local r=o.Cities()[f]local aK=g.back or g.k=='plot'and'town'or g.k=='permit'and'permit'or'place'b.header(c(false,'A talk without witnesses'),o.title(r))local al,h=av(f,g),ch(f,g)b.card(8,72,116,124);b.Face.who(11,75,1.1,{name=al,cid=f,craftId=S(g)and 24 or 16,slot=S(g)and 71 or 70},nil)
b.bold(136,78,(S(g)and c(false,'Police chief ')or c(false,'Mayor '))..al,334,20)b.text(136,108,h==nil and c(false,'Takes money or not: unknown')or h and c(false,'They say: takes. And is building a villa')or c(false,'They say: honest. A pity'),334,17)
b.text(136,134,c(false,'Order in the country: ')..d.lawWord(f),334,17)b.text(136,160,c(false,'In the town ')..r.d.safe..'/10 · '..c(false,'you have ')..b.dollars(e.cash),334,17)if d.msg then
local j=b.wrap(d.msg,216,444,27)
b.btn(8,v(380,j+24),464,68,c(false,'Go on'),function()d.msg,d.deal=nil,nil;b.screen=g.k=='permit'and not g.back and'business'or aK end)b.bottom(function()d.msg,d.deal=nil,nil;b.screen=aK end)return
end
if S(g)and d.paid(f)then
b.wrap(c(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..b.dollars(d.chiefFee(f))..'.',216,444,27)
b.btn(8,400,464,62,c(false,'Stop paying'),function()z.tx(function()b.Street.get().cop[f]=nil;return true end)end)b.bottom(b.go(aK));return
end
local ba=g.k=='plot'and c(false,'You need the whole plot, to be cleared: ')..N.nameOf(f,g.i)or g.k=='case'and c(false,'You need the case closed: ')..b.lower(b.EduLaw.legalCase.charge)
or g.k=='permit'and c(false,'You need a permit: ')..d.title(g.f,g.b)or g.k=='roof'and(d.roofed(f)and c(false,'Already covers you, days left: ')..d.roofed(f)..c(false,'. You may extend it')or c(false,'Let him not notice your illegal business for half a year'))
or c(false,'Let the police look the other way: fewer raids, less searching')local j=b.wrap(g.say or ba..'.',208,444,24,3)local m,A=b.Odds.guess(d.need(f,g),f*83+(S(g)and 1 or 2))
j=b.wrap(m and h~=false and c(false,'You would say such a person wants ')..b.dollars(m)..c(false,' to ')..b.dollars(A)..'.'or c(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),v(j+4,262),444,21,2)
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c(false,'Not now.')end end end
j=v(j+6,312)if h==nil then b.btn(8,j,464,52,c(false,'Ask around first · 2 h, $5'),K(function()return d.ask(f,g)end))end
g.sum=P(g.sum or 50,5,v(5,e.cash))b.box(8,370,464,52);b.bold(16,380,b.dollars(g.sum),448,30,true)local aH=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for n=0,2 do local l=aH*({1,5,20})[n+1]b.btn(8+n*156,428,152,50,'+'..l,function()g.sum=g.sum+l end)
b.btn(8+n*156,482,152,50,'-'..l,function()g.sum=v(5,g.sum-l)end)end
b.btn(8,540,464,64,c(false,'Put into the envelope ')..b.dollars(g.sum),function()if(g.n or 0)>0 then K(function()return d.offer(f,g,g.sum)end)();return end
b.confirm(c(false,'Offer a bribe?'),b.dollars(g.sum)..c(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),K(function()return d.offer(f,g,g.sum)end),c(false,'Offer'))
end)b.wrap(c(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
b.bottom(b.go(aK))end
local bQ={3,1,1,1,2}function d.key(f,w,A)return f..':'..w..':'..A end
function d.needs(w)return w==3 or w==4 or w==5 end
function d.title(w,A)return b.lower(c(ab.FORMATS[w][2],ab.FORMATS[w][3]))..', '..b.lower(ab.branchName(A))end
function d.granted(f,w,A)local u=d.perm[d.key(f,w,A)];return u and u.t>x()and u or nil end
function d.chance(f,w,A,y,aT)local r=o.Cities()[f]local a,l=r.class or 1,N.districts(r)local ay,bo=y==1 and l>1,y==l and l>1 or l==1
local az=r.d or{}local cs=(az.poor or 0)/v(1,az.pop or 1)
local cg=(az.seek or 0)/v(1,(az.seek or 0)+(az.work or 0))local O={}local function J(B,a8,aY)B=D(B);if B~=0 then O[#O+1]={B,a8,aY}end;return B end
local k=62
k=k+J(-bQ[A]*(w==3 and 6 or 11)*(ay and 1.7 or bo and 0.6 or 1)*(aT and 0.4 or 1),'дым и грохот','smoke and noise')
k=k+J(-(a-1)*(ay and 13 or bo and 2 or 6),ay and'центр богатого города'or'город небедный',ay and'the centre of a rich town'or'the town is not poor')k=k+J(I(26,cs*45),'городу нужны деньги','the town needs money')k=k+J(I(24,cg*170),'людям нужна работа','people need jobs')
local a7=b.Ward.info(f,y).wealth
if l>1 then k=k+J((5-a7)*2,a7>5 and'район богатый'or'район бедный',a7>5 and'a rich district'or'a poor district')end
if ay and a>=2 then k=k+J(-10,'жители центра напишут жалобу','the centre will complain')end
k=k+J(I(8,W.getFame(f)/8),'вас здесь знают','you are known here')if b.person.traits and b.person.traits.record then k=k+J(-12,'у вас судимость','you have a record')end
table.sort(O,function(u,j)return math.abs(u[1])>math.abs(j[1])end)return P(k,2,97),O
end
function d.fee(f)return 8+(o.Cities()[f].class or 1)*8 end
function d.filterCost(w)return D(ab.FORMATS[w][4]*0.22)end
function d.file(f,w,A,y,aT)local e,l=b.person,d.fee(f)if d.app then return false,c(false,'One paper is already being considered.')end
local h=d.key(f,w,A)if(d.deny[h..':'..y]or 0)>x()then return false,c(false,'Refused here. Again in ')..(d.deny[h..':'..y]-x())..c(false,' days, or another district.')end
if e.cash<l then return false,c(false,'You need ')..b.dollars(l)..'.'end
if not b.Week.spend(60)then return false,b.err end
return z.tx(function()e.cash=e.cash-l
d.app={c=f,f=w,b=A,d=y,k=aT and 1 or nil,t=x()+6+t(9)}b.log(c(false,'Papers'),c(false,'Application filed: ')..d.title(w,A)..'.')return true
end)end
function d.answer()local m=d.app
if not m then return end
d.app=nil
local h=d.key(m.c,m.f,m.b)local a,O=d.chance(m.c,m.f,m.b,m.d,m.k)local k
if t(100)<=a then d.perm[h]={t=x()+180,d=m.d,k=m.k};k=c(false,'Permit granted: ')..d.title(m.f,m.b)..c(false,'. Valid for half a year.')
else
d.deny[h..':'..m.d]=x()+60
local C;for U,u in ipairs(O)do if u[1]<0 then C=c(u[2],u[3]);break end end
k=c(false,'Refused: ')..d.title(m.f,m.b)..(C and c(false,'. Reason: ')..C or'')..'.'end
b.log(c(false,'Papers'),k)return k
end
function d.sign(f,w,A,y)
local a=d.chance(f,w,A,y)return z.tx(function()d.perm[d.key(f,w,A)]={t=x()+180,d=y}local l=4+Q(v(0,70-a)/6)W.changeApproval(f,-l);ag.susp=I(100,ag.susp+12)b.err=c(false,'Signed. The town noticed: approval -')..l..'%.'
return true
end)end
function d.settle(w,u)local r=o.Cities()[w.cid]local y=P(u and u.d or 1,1,N.districts(r))local cq=N.plan(w.cid)local k=an(w.cid*7+w.id,973,36)for U,ba in ipairs({'free','field','wood','ruin','house'})do
for n=0,35 do
local G=(y-1)*36+(k+n-1)%36+1
if cq[G].t==ba then N.own[w.cid]=N.own[w.cid]or{};N.own[w.cid][G]={k='firm',f=w.id};N.touch();return G end
end
end
end
function d.open(f,w,A)local u=d.granted(f,w,A)if not u then return false,c(false,'A town permit is needed.')end
local aZ=u.k and d.filterCost(w)or 0
if b.person.cash<ab.FORMATS[w][4]+80+aZ then return false,c(false,'You need ')..b.dollars(ab.FORMATS[w][4]+80+aZ)..'.'end
local _,p=ab.openNew(f,w,80,nil,false,A)if not _ then return false,p end
b.person.cash=b.person.cash-aZ
d.perm[d.key(f,w,A)]=nil
d.settle(ab.firms[#ab.firms],u)return true
end
local function b7()local f,g=o.S(b.hero),d.pick
local r=f and o.Cities()[f]if not r or r.ghost or not g then b.screen='business';return end
local l=N.districts(r)g.d=P(g.d or l,1,l)
local ao=ab.chosenBranch or 1
b.header(c(false,'A permit for production'),d.title(g.f,ao))local m=d.app
if m then
b.wrap(c(false,'The committee is considering: ')..d.title(m.f,m.b)..', '..o.title(o.Cities()[m.c])..c(false,'. The answer in days: ')..v(1,m.t-x())..'.',90,444,28)
if m.c==f and W.mayorCid~=f then b.btn(8,230,464,62,c(false,'Talk to the mayor'),function()d.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
b.btn(8,304,464,62,c(false,'Withdraw the application'),function()z.tx(function()d.app=nil;return true end)end)
b.bottom(b.go('business'));return
end
local u=d.granted(f,g.f,ao)if u then
b.wrap(c(false,'The permit is here: ')..b.Ward.name(f,u.d or 1)..c(false,', days left ')..u.t-x()..c(false,'. The business will open in this district, the plot is set aside.')..(u.k and c(false,' The paper demands filters: another ')..b.dollars(d.filterCost(g.f))..'.'or''),90,444,27)
b.btn(8,260,464,70,c(false,'Open · ')..b.dollars(ab.FORMATS[g.f][4]+80+(u.k and d.filterCost(g.f)or 0)),function()local _,F=d.open(f,g.f,ao)if _ then b.screen='business';b.filter=1;b.navFilter=true else b.err=F end
end)b.bottom(b.go('business'));return
end
b.bold(16,76,c(false,'Where to put it'),448,20)local J=Q(464/l)for h=1,l do
b.btn(8+(h-1)*J,102,J-4,54,l==1 and c(false,'By the village')or b.Ward.name(f,h),function()g.d=h end)if h==g.d then b.ink(14+(h-1)*J,148,J-16,5)end
end
b.btn(8,166,464,54,(g.k and'● 'or'○ ')..c(false,'Fit filters · ')..b.dollars(d.filterCost(g.f)),function()g.k=not g.k end)
local a,O=d.chance(f,g.f,ao,g.d,g.k)b.bar(236,c(false,'Chance'),a,100)local j=280
for h=1,I(5,#O)do b.bold(16,j,(O[h][1]>0 and'+'or'')..O[h][1],60,19);b.text(80,j,c(O[h][2],O[h][3]),384,19);j=j+28 end
j=432
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c(false,'Not now.')end end end
b.btn(8,j,464,62,c(false,'File the application · 1 h, ')..b.dollars(d.fee(f)),K(function()return d.file(f,g.f,ao,g.d,g.k)end))if W.mayorCid==f then
b.btn(8,j+72,464,62,c(false,'Sign it yourself'),function()
b.confirm(c(false,'Sign it yourself?'),c(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()d.sign(f,g.f,ao,g.d)end,c(false,'Sign'))
end)else b.btn(8,j+72,464,62,c(false,'Talk to the mayor'),function()d.go({k='permit',f=g.f,b=ao,d=g.d})end)end
b.wrap(c(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),j+148,444,23,4)
b.bottom(b.go('business'))end
function d.clerk()local n=b.Jobs and b.Jobs.current;return n and n.craftId==16 and n or nil end
function d.office()return W.mayorCid>0 and'mayor'or d.clerk()and'clerk'or nil end
function d.dirty()return d.st=='take'end
local function bk(B)if W.mayorCid>0 then ag.susp=P(ag.susp+B,0,100)else d.dirt=P(d.dirt+B,0,100)end end
H.ext.dirt=function(U,B)bk(B);return B>0 and c(false,'People may find out.')or nil end
H.ext.honor=function(U,B)d.honor=d.honor+B end
H.ext.pay=function(U,B)local n=d.clerk();if n then n.weeklyPay=D(n.weeklyPay*(1+B/100));return c(false,'Pay +')..B..'%.'end end
H.add({g_permit={t={false,'A queue in the corridor'},x={false,'A sawmill owner has waited three weeks for a paper. Today he brought a cake. The cake is heavy and rustles.'},
o={{{false,'Take the cake'},{cash=45,dirt=14,honor=-3},{false,'The paper was found at once. There was no cream in the cake at all.'}},{{false,'Give him the paper, no cake'},{fame=3,honor=2,energy=-5},{false,'He was so confused that he ate the cake himself, on the stairs.'}},
{{false,'Let him wait like everybody'},{honor=1,stress=2},{false,'The paper came out in a week. By then the cake had gone to another department.'}}}},g_land={t={false,'The red folder'},x={false,'A developer asks you to call a garden waste ground. One dot on the map will do. There are $90 in the folder.'},
o={{{false,'Put the dot'},{cash=90,dirt=24,fame=-3,honor=-4},{false,'In spring the benches were taken away. The old man with the newspaper now stands.'}},{{false,'Put it before a public meeting'},{fame=6,honor=3,stress=6},{false,'Everybody came, even the pigeons. The garden stayed a garden.'}}}},
g_nephew={t={false,'The nephew'},x={false,'Your superior asks you to hire his nephew. The nephew can whistle and hides nothing else.'},o={{{false,'Hire him'},{dirt=6,pay=4,stress=3},{false,'He whistles in the archive. The acoustics are splendid, he says.'}},
{{false,'Hold a fair exam'},{honor=2,fame=2,stress=5},{false,'A girl from Riverside won. The nephew whistled after her, but with respect.'}}}},g_folder={t={false,'Somebody else\'s desk'},x={false,'Looking for paper clips you found a list in your colleague\'s desk: names, sums, dates. Yours is there too, marked "does not take yet".'},
o={{{false,'Take it to the prosecutor'},function(e,m)d.honor=d.honor+4;local a=m.c or o.S(b.hero);if a and W.mayorCid~=a and d.takes(a)and t(2)==1 then d.ousted(a);return c(false,'They pulled a thread and out came the mayor. The town has a new one. ')..H.fx(e,{fame=10,stress=10},m)end;return H.fx(e,{fame=6,stress=10},m)end,{false,'Your colleague now sits in another room. It has bars.'}},
{{false,'Ask for a share'},{cash=70,dirt=20,honor=-4},{false,'The mark against your name was corrected. Lovely handwriting.'}},{{false,'Put it back'},{stress=7},{false,'You never found the paper clips.'}}}},
g_black={t={false,'A letter without a signature'},x={false,'"We know all about your money. $80 in the hollow tree by the pond, or others will know too." The typewriter has no letter Y.'},
o={{{false,'Put the money in the tree'},{cash=-80,stress=6},{false,'The next day there was a receipt in the hollow. Decent people.'}},{{false,'Do not pay'},{dirt=15,stress=10},{false,'The letter went higher. They are still reading it.'}},
{{false,'Confess and return some of it'},function(e,m)if e.cash<120 then b.err=c(false,'You need $120.');return false end;bk(-60);d.honor=0;return H.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{false,'You were scolded before everybody and forgiven. Sleep came easier.'}}}},
g_pie={t={false,'A pie on the windowsill'},x={false,'Somebody left a pie with a note: "You are the first who did not take." The whole street signed it.'},
o={{{false,'Share it with the office'},{mood=12,stress=-8,fame=4},{false,'Cabbage pie. The office fell silent for the first time in a year.'}},{{false,'Return it: gifts are forbidden'},{honor=3,fame=2,mood=-4},{false,'The street was offended, then respected you even more.'}}}},
})local bg={'g_permit','g_land','g_nephew','g_folder'}function d.ousted(f)d.fell[f]=d.epoch(f)+1
b.log(c(false,'Scandal'),c(false,'The mayor was dismissed for bribery: ')..o.title(o.Cities()[f])..c(false,'. The new mayor: ')..as.mayor(o.Cities()[f])..'.')
end
local bh={{'honest',{false,'Honestly'},{false,'No cakes and no envelopes. A rise and fame every three months, approval for a mayor, old traces are forgotten.'}},
{'mid',{false,'As it goes'},{false,'You do not ask, but decide every time anew.'}},{'take',{false,'I take'},{false,'Money comes in every week, but so does the risk of audit, trial and dismissal. A mayor may even seize a private building.'}},
}function d.income(f)local a,n=o.Cities()[f].class or 1,d.clerk();return W.mayorCid==f and 20+a*15 or 4+a*3+(n and n.tier or 1)*4 end
local function b8()local s=d.office()if not s then b.screen='deals';return end
local f=s=='mayor'and W.mayorCid or d.clerk().cid
b.header(c(false,'How you serve'),s=='mayor'and c(false,'you are the mayor')or d.clerk().posTitle)local j=78
for U,k in ipairs(bh)do
b.card(8,j,464,124,function()z.tx(function()d.st=k[1];return true end)end)if d.st==k[1]then b.box(11,j+3,458,118)end
b.bold(20,j+10,(d.st==k[1]and'● 'or'○ ')..E(k[2])..(k[1]=='take'and' · +'..b.dollars(d.income(f))..c(false,'/wk')or''),430,21)b.wrap(E(k[3]),j+42,432,23,3)j=j+134
end
local y=s=='mayor'and ag.susp or d.dirt
b.bar(j+6,c(false,'Traces'),y,100)b.wrap((d.st=='honest'and s=='clerk'and c(false,'Weeks to the rise: ')..v(1,12-d.honor)..'. 'or'')
..c(false,'Order in the country: ')..d.lawWord(f)..c(false,'. The stricter it is, the sooner traces are found.'),j+46,444,24,3)b.bottom(b.go('deals'))end
local function aI(e,L)local function ah(k)if L and not L.stopReason then L.stopReason=k end end
for h=#d.trail,1,-1 do
local A=d.trail[h]A.w=A.w-1
if t(1000)<=A.r*10/12 then
table.remove(d.trail,h)if A.h then d.sack[A.c]=(d.sack[A.c]or 0)+1;b.Street.get().cop[A.c]=nil;b.log(c(false,'Scandal'),c(false,'The police chief was dismissed for bribery: ')..o.title(o.Cities()[A.c])..'.')
elseif W.mayorCid~=A.c then d.ousted(A.c)end
b.EduLaw.openCase(A.c,c(false,'Bribery'),A.s,20,7)ah(A.h and c(false,'The bribe came to light: the police chief is out and you face a trial.')or c(false,'The bribe came to light: the mayor is out and you face a trial.'))
elseif A.w<=0 then table.remove(d.trail,h)end
end
local aU=b.Street.get().cop
for a,p in pairs(aU)do
local bu=d.chiefEra(a)if p==true then aU[a]=bu elseif p~=bu then aU[a]=nil;b.log(c(false,'Police'),o.title(o.Cities()[a])..c(false,': a new police chief, ')..d.chief(a)..c(false,', who knows nothing of the old envelopes.'))end
end
for a,C in pairs(d.roof)do if C.t<=x()or C.e~=d.epoch(a)then d.roof[a]=nil end end
for h,u in pairs(d.perm)do if u.t<=x()then d.perm[h]=nil end end
for h,y in pairs(d.deny)do if y<=x()then d.deny[h]=nil end end
local s=d.office()if not s then d.dirt=v(0,d.dirt-1);d.honor=0;return end
local f=s=='mayor'and W.mayorCid or d.clerk().cid
local cw=0.5+d.law(f)/10
if d.st=='take'then
local l=d.income(f)e.cash=e.cash+l;if L then L.earned=(L.earned or 0)+l end
d.honor=0
if s=='mayor'then ag.susp,ag.took=I(100,ag.susp+3),ag.took+l else d.dirt=I(100,d.dirt+3)end
elseif d.st=='honest'then
d.honor=d.honor+1
if s=='mayor'then ag.susp=v(0,ag.susp-1);if d.honor%2==0 then W.changeApproval(f,1)end
else
d.dirt=v(0,d.dirt-2)if d.honor>=12 then
d.honor=0;local n=d.clerk();n.weeklyPay=D(n.weeklyPay*1.06);W.addFame(f,4)
b.log(c(false,'Service'),c(false,'A rise for honest service: ')..b.dollars(n.weeklyPay)..c(false,' a week.'))end
end
else d.dirt=v(0,d.dirt-1)end
if s=='clerk'and d.dirt>8 and t(1000)<=d.dirt*2.2*cw then
b.EduLaw.openCase(f,c(false,'Bribery'),60+d.dirt*2,30,7)b.Jobs.quit();d.dirt=0
ah(c(false,'An inspection found traces of bribes: you are dismissed and face a trial.'))return
end
if x()>=d.next and o.S(b.hero)==f then
local y=s=='mayor'and ag.susp or d.dirt
local h=y>=22 and t(2)==1 and'g_black'or d.st=='honest'and t(4)==1 and'g_pie'or bg[t(#bg)]if h~=d.last and H.push(h,{c=f})then d.last=h;d.next=x()+18+t(16)end
end
end
local function aV(e,L)if d.app and x()>=d.app.t then local k=d.answer();if L and k and not L.stopReason then L.stopReason=k end end
end
local bf={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}z.reg('power',{reset=function()a6();d.last=nil end,week_end=aI,day_step=aV,extra=function()local u={};for U,h in ipairs(bf)do u[h]=d[h]end;return u end,
setExtra=function(u)a6();for U,h in ipairs(bf)do if u[h]~=nil then d[h]=u[h]end end end,deal_cards=function(ad)if d.app then ad[#ad+1]={c(false,'Permit: an answer in days: ')..v(1,d.app.t-x()),function()d.pick={f=d.app.f,d=d.app.d};b.screen='permit'end}end
local s=d.office()if s then local k;for U,p in ipairs(bh)do if p[1]==d.st then k=E(p[2])end end;ad[#ad+1]={c(false,'Service: ')..b.lower(k),b.go('stance')}end
local a3=b.EduLaw.legalCase
if a3 and o.S(b.hero)==a3.cid and W.mayorCid~=a3.cid then ad[#ad+1]={c(false,'Hush up the case through the mayor'),function()d.go({k='case'})end}end
end,screens={bribe=b6,permit=b7,stance=b8},})
end
do
local b=z.V
local Q,I,v,D,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c=b.L
local o,T,H,aw=b.World,b.Hero,b.Scene,b.EduLaw
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local t=H.dice
local Z=12345
local function aj(aG)Z=Z%44488*48271-Z//44488*3399;if Z<=0 then Z=Z+2147483647 end;Z=Z-(b.hr or 1)%100003;if Z<=0 then Z=Z+2147483646 end;return Z/2147483647*100<aG end
local q={next=40,seen={},msg=nil}
b.Body=q
function q.die(aS,aN)local e=b.person
if not e or not e.alive then return end
e.alive,e.health,e.deathCause,e.deathNote=false,0,aS,aN
aw.checkDeathBio()end
local af={heart={{false,'A weak heart'},{false,'short breath, a heavy chest'},1.2,25,nil,{false,'drops and rest'}},
tb={{false,'Tuberculosis'},{false,'a cough, fever in the evenings'},2,40,nil,{false,'treatment of the lungs'}},ulcer={{false,'A stomach ulcer'},{false,'pain on an empty stomach'},1.6,45,true,{false,'an operation'}},
tumor={{false,'A tumour'},{false,'losing weight for no reason'},4,80,true,{false,'an operation'}},sugar={{false,'Diabetes'},{false,'thirst and weakness'},2.6,22,nil,{false,'injections and a diet'}},
back={{false,'A bad back'},{false,'hard to straighten up in the morning'},0,15,nil,{false,'massage and mud baths'}},}q.AIL=af
local bO={'heart','tb','ulcer','tumor','sugar','back'}local bS={{false,'early'},{false,'middle'},{false,'severe'}}
function q.yearly(e,h)local m,r=T.age(e),o.city(b.hero)local y=r and r.d or{}local aa,n=e.stress or 0,b.Jobs and b.Jobs.current
if h=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+aa/60)elseif h=='tb'then return(b.year<1950 and 1.1 or 0.25)*((y.clean or 5)<=4 and 1.6 or 1)*(e.housing=='none'and 3 or 1)*(T.trait(e,'lungs')and 2 or 1)*((e.satiety or 60)<35 and 1.6 or 1)
elseif h=='ulcer'then return 0.9*(aa>50 and 2.5 or 1)*((e.satiety or 60)<40 and 2 or 1)elseif h=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((y.clean or 5)<=3 and 1.5 or 1)elseif h=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(n and n.load==3 and 2.5 or 0)end
end
function q.odds(h,k)local j=b.year
if h=='heart'then return 0,j<1950 and 65 or j<1980 and 80 or 93,0
elseif h=='tb'then if j<1946 then return 34-k*6,45,0 end;return 96-k*4,4,0
elseif h=='ulcer'then return j<1945 and 80 or 93,10,j<1930 and 6 or j<1945 and 3 or 1
elseif h=='tumor'then return P(D(50+(j-1930)*0.5-k*14),8,85),12,(j<1945 and 6 or 2)+k
elseif h=='sugar'then return 0,j<1923 and 35 or 95,0
else return 10,80,0 end
end
function q.find(e,h)for G,p in ipairs(e.ail or{})do if p.k==h then return p,G end end end
local function ap(p)return(p.h or 0)>x()end
function q.catch(e,h)e.ail=e.ail or{};if not q.find(e,h)then e.ail[#e.ail+1]={k=h,s=1};b.dirty=true end end
function q.treat(h)local e,f=b.person,o.S(b.hero)local p,G=q.find(e,h)if not p or not f then return false end
if ap(p)then return false,c(false,'The treatment still holds.')end
local aa,aE=aw.localClinicState(f)if aa~='open'then return false,aE end
local l=q.price(h,p.s)if e.cash<l then return false,c(false,'You need ')..b.dollars(l)..'.'end
if not b.Week.spend(240)then return false,b.err end
return z.tx(function()e.cash=e.cash-l
local bm,ce,b4=q.odds(h,p.s)local C=t(100)if C<=b4 then q.die(h,c(false,'The operation took three hours. The surgeon did all he could.'));return true end
if af[h][5]then e.energy=v(5,e.energy-40)end
local g=t(100)if g<=bm then table.remove(e.ail,G);q.msg=E(af[h][1])..c(false,': cured.')elseif g<=bm+ce then p.h=x()+182;p.s=v(1,p.s-1);q.msg=E(af[h][1])..c(false,': it has gone quiet. Repeat the treatment in half a year.')
else p.f=x();q.msg=E(af[h][1])..c(false,': it did not help. You may try again.')end
b.log(c(false,'Hospital'),q.msg)return true
end)end
function q.price(h,k)return D(af[h][4]*(0.7+k*0.3))end
function q.exam()
local e,f=b.person,o.S(b.hero)if not f then return false,c(false,'Doctors are found in towns.')end
local aa,aE=aw.localClinicState(f)if aa~='open'then return false,aE end
if e.cash<8 then return false,c(false,'The check-up costs $8.')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-8;e.exam=x()local l=0
for U,p in ipairs(e.ail or{})do if not p.v then l=l+1;p.v=1 end end
q.msg=l>0 and c(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or c(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
local ax={leg={{false,'A broken leg'},7,2},arm={{false,'A broken arm'},6,2},head={{false,'Concussion'},2,2},burn={{false,'A burn'},3,1},cut={{false,'A deep wound'},3,1},ribs={{false,'Broken ribs'},4,1},
}function q.hurt(e,h,O)local y=ax[h]if e.inj and e.inj.w>=y[2]then return end
e.inj={k=h,w=y[2]}e.health=v(8,e.health-8*y[3]);e.energy=v(5,e.energy-20)b.log(c(false,'Injury'),E(y[1])..'. '..(O or''))return E(y[1])..'. '..(O or'')end
function q.heal()
local e,f=b.person,o.S(b.hero)local g=e.inj
if not g or g.c then return false,c(false,'The injury is being treated.')end
if not f then return false,c(false,'Doctors are found in towns.')end
local aa,aE=aw.localClinicState(f)
if aa~='open'then return false,aE end
if e.cash<12 then return false,c(false,'You need $12.')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-12;g.c=1;g.w=v(1,math.ceil(g.w*0.6));q.msg=c(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
local function bY(e,L)local ah
local a4=L and L.loadToday
local bC=(e.energy or 50)<30 and 1.6 or 1
local n=b.Jobs and b.Jobs.current
if a4 and a4>=2 and n and aj((a4==3 and 0.1 or 0.035)*bC*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if t(100)<=4 then return q.die('work',c(false,'The machine was not stopped in time. The shift was sent home.'))end
ah=q.hurt(e,({'arm','cut','burn','leg','ribs'})[t(5)],c(false,'It happened at work. The shop collected ')..b.dollars(n.weeklyPay)..'.')
e.cash=e.cash+n.weeklyPay
end
local F,r=b.current(),o.city(b.hero)if(F==12 or F<=2)and b.heat(b.hero)<=2 and aj(0.03*bC*(T.age(e)>60 and 2.5 or 1))then
ah=q.hurt(e,t(2)==1 and'leg'or'arm',c(false,'Ice, a porch, three steps.'))
end
if not b.Street and r and not r.ghost and r.d and r.d.safe<=4 and aj(0.02*(5-r.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if t(100)<=3 then return q.die('crime',c(false,'A dark lane, two strangers. The witnesses saw nothing.'))end
local l=I(e.cash,10+Q(e.cash*0.15));if l>120 then l=120 end
e.cash=e.cash-l
ah=q.hurt(e,t(2)==1 and'ribs'or'head',c(false,'You were beaten and robbed of ')..b.dollars(l)..'.')end
if aj(0.0006)then
local k=({{false,'Lightning struck a tree. You were under it.'},{false,'A piece of ice fell off a roof. March.'},{false,'An iron, a gown, a wire. The neighbours checked theirs afterwards.'},{false,'The stove was shut too early, the fumes came in your sleep.'}})[t(4)]
return q.die('luck',E(k))end
return ah
end
function q.road(cf)local e=b.person
if not e or not e.alive or b.noEvents then return end
if aj(cf*0.012*(b.year<1960 and 1.3 or 1))then
if t(100)<=14 then q.die('crash',c(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
b.err=q.hurt(e,({'ribs','head','leg','arm'})[t(4)],c(false,'An accident on the way.'))end
end
function q.ageRisk(e)local m=T.age(e)return m<50 and 0 or I(60,1.5*1.1^(m-55)*(1.7-(e.health or 80)/130))end
function q.risk(e)local O,k={},0
local function J(l,a8,aY)if l>=0.1 then k=k+l;O[#O+1]={l,c(a8,aY)}end end
J(q.ageRisk(e),'возраст','age')for U,p in ipairs(e.ail or{})do
if p.v or p.s>=2 then local y=af[p.k];if y[3]>0 and not ap(p)then J(p.s==3 and I(90,y[3]*40)or p.s==2 and y[3]*9 or y[3]*2.5,b.lower(E(y[1])),b.lower(E(y[1])))end end
end
local n,r=b.Jobs and b.Jobs.current,o.city(b.hero)if n and(n.load or 1)>=2 then J((n.load==3 and 1 or 0.35)*(b.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(e.health or 80)<40 then J((40-e.health)*0.8,'слабое здоровье','poor health')end
if(e.illness or 0)>=2 then J(e.illness*12,'тяжёлая болезнь','a serious illness')end
if(e.satiety or 60)<20 then J(15,'голод','hunger')end
if e.housing=='none'and not e.tent then J(4,'ночёвки на улице','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then J((5-r.d.safe)*0.22,'опасный город','a dangerous town')end
J(0.6,'случай','chance')table.sort(O,function(u,j)return u[1]>j[1]end)return I(99,k),O
end
local function aV(e,L)if not e.alive then return end
if e.inj then e.energy=v(0,e.energy-5*ax[e.inj.k][3])end
for U,p in ipairs(e.ail or{})do if p.s>=2 and not ap(p)then e.energy=v(0,e.energy-(p.s==3 and 10 or 4))end end
if b.noEvents then return end
local k=bY(e,L)if k and L and not L.stopReason then L.stopReason=k end
end
local bI={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function aI(e,L)if not e.alive then return end
local function ah(k)b.log(c(false,'Health'),k);if L and not L.stopReason then L.stopReason=k end end
local g=e.inj
if g then
if not g.c and(g.k=='cut'or g.k=='burn')and aj(b.year<1943 and 14 or 6)and(e.illness or 0)<2 then e.illness=2;ah(c(false,'The wound is infected. You need a doctor.'))end
g.w=g.w-1
if g.w<=0 then
e.inj=nil
if not g.c and(g.k=='leg'or g.k=='arm')and t(100)<=30 then
local l=g.k=='leg'and 2 or 3;e.stats[l]=v(1,e.stats[l]-1)ah(E(ax[g.k][1])..c(false,': it healed badly. ')..T.statNames()[l]..' -1.')else ah(E(ax[g.k][1])..c(false,': healed.'))end
end
end
if b.noEvents then return end
if aj(q.ageRisk(e)/52)then
return q.die(T.age(e)>=65 and'age'or'heart',T.age(e)>=65 and c(false,'In your sleep, in your own bed. A cup of tea was left unfinished.')or c(false,'The heart stopped in the middle of an ordinary day.'))
end
for U,h in ipairs(bO)do if not q.find(e,h)and aj(q.yearly(e,h)/52)then q.catch(e,h)end end
for U,p in ipairs(e.ail or{})do
local y=af[p.k]if ap(p)then
elseif p.s==3 then
e.health=v(5,e.health-1)if y[3]>0 and aj(y[3])then return q.die(p.k,c(false,'The illness outlived you, but not by much.'))end
elseif aj(p.k=='tumor'and 4 or 1.3)then
p.s=p.s+1;p.v=1
ah(E(y[1])..': '..E(y[2])..'. '..(p.s==3 and c(false,'This is now dangerous.')or c(false,'You should see a doctor.')))end
end
if x()>=q.next and o.S(b.hero)then
local M=q.find(e,'heart')local aC={}for U,h in ipairs(bI)do if h=='b_side'and not q.seen[h]and t(4)==1 or h~='b_side'and(not q.seen[h]or x()-q.seen[h]>900)then aC[#aC+1]=h end end
local h=M and M.s>=2 and not ap(M)and t(3)==1 and'b_heart'or aC[1]and aC[t(#aC)]
if h=='b_heart'and not M and(T.age(e)<48 or t(3)>1)then h=nil end
if not h then q.next=x()+60 elseif H.push(h,{c=o.S(b.hero)})then q.seen[h]=x();q.next=x()+80+t(110)end
end
end
local function aL(m)local aa=m.c and aw.localClinicState(m.c);return aa=='open'end
local function ak(a5,aS,aN,X,bB)return function(e,m)local l=type(a5)=='function'and a5(e,m)or a5
if t(100)<=l then q.die(aS,E(aN));return E(aN)end
return H.fx(e,type(X)=='function'and X(e,m)or X,m)..(bB and' '..E(bB)or'')end
end
local function cy(h)return function(e)return q.hurt(e,h)or''end end
H.ext.hurt=function(e,B)return q.hurt(e,B)end
H.add({b_side={t={false,'A stitch in the side'},x={false,'You woke at night: low on the right it feels like a nail. By morning the nail is bigger.'},
o={{{false,'To hospital at once · $30'},function(e,m)if e.cash<30 and aL(m)then e.cash=0 elseif e.cash>=30 then e.cash=e.cash-30 end
local l=aL(m)and(b.year<1945 and 3 or 1)or 12
if t(100)<=l then q.die('side',c(false,'The operation was an hour too late.'));return''end
e.energy=20;return H.fx(e,{health=-6,stress=6},m)..(aL(m)and c(false,' Appendicitis. The surgeon showed it in a jar and offered it to you.')or c(false,' With no hospital near, a medic cut on a kitchen table. You were lucky.'))end},
{{false,'A hot-water bottle and patience'},ak(30,'side',{false,'A hot-water bottle is no cure for appendicitis. Everybody who tried it knows, except those who tried.'},{health=-20,stress=8},{false,'It let go. Doctors later called it a miracle and asked you not to repeat it.'})}}},
b_heart={t={false,'A weight on the chest'},x={false,'On the stairs there is suddenly no air. Your left arm is not yours, the rail is sinking.'},o={{{false,'Sit down and call for help · $20'},function(e,m)e.cash=v(0,e.cash-20);if t(100)<=(aL(m)and(b.year<1960 and 8 or 4)or 18)then q.die('heart',c(false,'Help was running up the stairs. One floor short.'));return''end;q.catch(e,'heart');local p=q.find(e,'heart');p.v=1;return H.fx(e,{health=-18,stress=5},m)..c(false,' They brought you round. The heart now needs care and treatment.')end},
{{false,'Walk on to your room'},ak(28,'heart',{false,'They found the key in the lock, already turned.'},function(e)q.catch(e,'heart');q.find(e,'heart').v=1;return{health=-25}end,{false,'You got there and lay down. In the morning everything was grey, but it was there.'})}}},
b_gas={t={false,'A strange smell'},x={false,'The kitchen smells of gas, or of the neighbour\'s soup. It is dark, the matches are at hand.'},o={{{false,'Strike a match'},ak(14,'fire',{false,'It was not the soup.'},{hurt='burn',stress=8},{false,'It was not quite soup. No eyebrows for now.'})},
{{false,'Open the window and leave'},{stress=3,fame=2},{false,'It was soup. The neighbour took offence, but better so.'}}}},b_river={t={false,'A cry from the river'},x={false,'A boy has fallen through the jetty. People stand about and advise. The water is cold.'},
o={{{false,'Jump in'},ak(function(e)return v(2,12-e.stats[2]-Q(e.energy/20))end,'river',{false,'You pushed the boy onto the jetty but did not get out. Later his son was given your name.'},{fame=15,mood=14,energy=-25,health=-5},{false,'For a week the boy\'s mother brought you pies.'})},
{{false,'Throw a rope'},{fame=5,mood=5,energy=-8},{false,'The rope reached him at the third throw. It was enough.'}},{{false,'Call for grown-ups'},{fame=-3,mood=-8},{false,'You are the grown-up. A fisherman pulled him out.'}}}},
b_mush={t={false,'White and firm'},x={false,'A neighbour brought a basket of mushrooms. One is suspiciously pretty. "I have eaten these all my life," says the neighbour, aged twenty.'},
o={{{false,'Fry them all'},ak(7,'food',{false,'The neighbour was saved: the pretty one was not his.'},function(e)if t(3)==1 then e.illness=v(e.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{false,'With potatoes it was splendid. Nearly all of it.'})},
{{false,'Throw the pretty one away'},{satiety=22,mood=5},{false,'The neighbour respectfully tapped his temple.'}}}},b_dog={t={false,'A strange dog'},x={false,'A dog with foam on its muzzle bit your leg and went about its business. The wound is small.'},
o={{{false,'The injections · $15'},function(e,m)if e.cash<15 then b.err=c(false,'You need $15.');return false end;return H.fx(e,{cash=-15,energy=-10,stress=5},m)end,{false,'Forty injections. Now you spot that dog from afar and cross the road first.'}},
{{false,'Wash it and forget'},ak(9,'rabies',{false,'A month later a glass of water frightened you. It was too late.'},{hurt='cut'},{false,'The dog had simply been eating soap. It happens.'})}}},
b_roof={t={false,'The roof leaks'},x={false,'It drips right on the pillow. There is a ladder, the rain goes on, the roofer comes on Thursday.'},o={{{false,'Climb up yourself'},ak(function(e)return v(1,5-Q(e.stats[3]/2))end,'fall',{false,'You fixed the roof. The way down was shorter than the way up.'},function(e)return t(12)>e.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{false,'Put a basin under it'},{mood=-3},{false,'By morning the basin had played two symphonies.'}}}},b_bone={t={false,'A fish bone'},x={false,'Lunch, pike, and suddenly no breath and no words. The others go on arguing about the weather.'},
o={{{false,'Bang on the table'},ak(1,'bone',{false,'They argued about the weather for another minute. Then they noticed.'},{health=-5,stress=6},{false,'The cook hugged you from behind so hard that the bone flew into the jug.'})},
{{false,'Swallow some bread'},ak(5,'bone',{false,'The bread helped neither the bone nor you.'},{health=-9,satiety=5},{false,'It went down. You have had no respect for pike since.'})}}},
})local function aX()local e=b.person
local C,O=q.risk(e)b.header(c(false,'Health'),b.years(T.age(e))..c(false,' · the most health ')..T.healthCap(e))b.bar(76,c(false,'Health'),e.health,100)b.bold(16,108,c(false,'Risk to die within a year: ')..(C<1 and'<1'or tostring(D(C)))..'%',448,22)
local k=''for h=1,I(4,#O)do k=k..(h>1 and', 'or'')..O[h][2]..' '..(O[h][1]<1 and'<1'or tostring(D(O[h][1])))end
local j=b.wrap(c(false,'It is made of: ')..k..'.',138,444,22,2)+6
b.line(14,j,466,j);j=j+8
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c(false,'Not now.')else b.err=q.msg end;q.msg=nil end end
if(e.illness or 0)>0 then
b.card(8,j,464,58,b.go('clinic'));b.bold(18,j+6,T.illName(e.illness),420,19);b.text(18,j+32,c(false,'a chill or fever: a doctor or medicine'),420,16);b.bold(446,j+12,'›',22,26);j=j+64
end
if e.inj then
b.card(8,j,464,58);b.bold(18,j+6,E(ax[e.inj.k][1]),300,19);b.text(18,j+32,c(false,'heals in weeks: ')..e.inj.w..(e.inj.c and c(false,' · treated')or''),310,16)if not e.inj.c then b.btn(344,j+6,122,46,c(false,'Treat · $12'),K(q.heal))end
j=j+64
end
local av=0
for U,p in ipairs(e.ail or{})do
if(p.v or p.s>=2)and j<540 then
av=av+1
b.card(8,j,464,58);b.bold(18,j+6,E(af[p.k][1])..' · '..E(bS[p.s]),320,18)b.text(18,j+32,ap(p)and c(false,'quiet, days left: ')..p.h-x()or E(af[p.k][2]),320,16)
if not ap(p)then
b.btn(344,j+6,122,46,c(false,'Treat'),function()local a,M,y=q.odds(p.k,p.s)b.confirm(E(af[p.k][1]),b.upper(E(af[p.k][6]))..', '..b.dollars(q.price(p.k,p.s))..c(false,'. Cures it: ')..a..c(false,'%, quiet for half a year: ')..I(100-a,M)..'%'..(y>0 and c(false,'. Risk to die on the table: ')..y..'%'or'')..'.',K(function()return q.treat(p.k)end),c(false,'Treat it'))
end)end
j=j+64
end
end
if av==0 and not e.inj and(e.illness or 0)==0 then j=b.wrap(c(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),j+6,444,24)+8 end
b.btn(8,610,228,62,c(false,'Check-up · 2 h, $8'),K(q.exam))b.btn(244,610,228,62,c(false,'Hospitals'),b.go('clinic'))if e.exam then b.text(16,582,c(false,'Last check-up, days ago: ')..x()-e.exam,448,17)end
b.bottom(function()b.open('hero',1)end)end
z.reg('body',{reset=function()q.next,q.seen,q.msg=40,{},nil end,day_step=aV,week_end=aI,extra=function()return{n=q.next,l=q.seen,r=Z}end,setExtra=function(u)q.next,q.seen,q.msg=u.n or x()+20,type(u.l)=='table'and u.l or{},nil;Z=u.r or Z end,
screens={body=aX},})
end
do
local b=z.V
local v,I,D,P=z.math.max,z.math.min,z.math.round,z.math.clamp
local c=b.L
local o,T,H=b.World,b.Hero,b.Scene
local t=H.dice
local function x()return b.elapsed or 0 end
local R={next=12,seen={}}b.Days=R
local function K(l,cc,bZ,cd,b1)
return function(e,m)local n=b.Jobs and b.Jobs.current
local B=l==0 and 3+T.craftLevel(e,n and n.craftId or 3)/12 or e.stats[l]local _=t(11)<=B+1
local r=_ and cd or b1
return c(r[1],r[2])..' '..H.fx(e,_ and cc or bZ,m)end
end
H.ext.skl=function(e,B)local n=b.Jobs and b.Jobs.current;if n then T.gainCraft(e,n.craftId or 3,B);return c(false,'Skill +')..B..'.'end end
H.ext.raise=function(e,B)local n=b.Jobs and b.Jobs.current
if n then n.basePay=(n.basePay or n.weeklyPay)+v(1,D(n.weeklyPay*B/100));n.weeklyPay=b.Jobs.effectivePay(e,n.basePay,n.craftId or 3);return c(false,'Pay is now ')..b.dollars(n.weeklyPay)..c(false,' a week.')end
end
H.ext.fine=function(e,B)local n=b.Jobs and b.Jobs.current;local l=I(e.cash,v(2,D((n and n.weeklyPay or 20)*B/100)));e.cash=e.cash-l;return c(false,'Docked ')..b.dollars(l)..'.'end
H.ext.bonus=function(e,B)local n=b.Jobs and b.Jobs.current;local l=v(2,D((n and n.weeklyPay or 20)*B/100));e.cash=e.cash+l;return c(false,'A bonus of ')..b.dollars(l)..'.'end
H.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return c(false,'You are out of work. The days worked were paid.')end end
H.add({d_cow={t={false,'The cow walked out'},x={false,'The gate was left open and Daisy has gone towards the post office. It is not her first attempt.'},
o={{{false,'Catch her and lead her back'},K(3,{skl=3,bonus=10},{energy=-18,mood=-4},{false,'Daisy followed a crust of bread like a banner.'},{false,'Three laps round the post office. Daisy won.'})},
{{false,'Tell the owner'},{stress=5,fame=1},{false,'The owner sighed and showed his key to the post office. They gave it to him long ago.'}}}},d_hail={t={false,'A cloud at the edge'},x={false,'A blue wall rises over the field. The hay is cut and lying. Half an hour to the rain.'},
o={{{false,'Save the hay to the last'},K(2,{bonus=35,energy=-25},{energy=-30,health=-4},{false,'The last cart rolled under the roof together with the first drop.'},{false,'Everybody got wet, including the hay.'})},
{{false,'Cover what is near and run'},{energy=-8,skl=1},{false,'Half was saved. The other half now smells of river.'}}}},d_change={t={false,'Too much change'},x={false,'In the evening the till has $9 too much. Somebody has come home today and is counting.'},
o={{{false,'Put up a notice'},{fame=5,skl=2,stress=-4},{false,'Four people came. The real one was an old lady: she knew the numbers of the notes.'}},{{false,'Keep it'},{cash=9,mood=-5},{false,'You bought an umbrella. You left it on the bus the same day.'}},
{{false,'Give it to the owner'},{rec=1,skl=1},{false,'The owner counted it twice and looked at you more closely.'}}}},d_queue={t={false,'The last pair'},x={false,'There is one pair of boots on the counter and two people hold one each.'},
o={{{false,'Make peace and sell galoshes to the second'},K(5,{bonus=20,skl=3},{stress=8},{false,'Both left happy: one in boots, the other sure that galoshes are better.'},{false,'Now each has one boot and one word about you.'})},
{{false,'Toss a coin'},{skl=1,mood=4},{false,'The coin landed on its edge. It was shown to customers for a week.'}}}},d_press={t={false,'The wrong sound'},x={false,'The machine does not sound like yesterday. The foreman says: "It runs, so be it." The plan is late.'},
o={{{false,'Stop it and look'},K(0,{raise=4,skl=3},{fine=15,stress=5},{false,'A crack in the shaft. One more hour and it would have gone for a walk.'},{false,'Nothing was found. The foreman\'s button was floating in the oil.'})},
{{false,'Work on'},K(6,{bonus=20},{hurt='arm',stress=8},{false,'It passed. By evening the sound was right again, or you got used to it.'},{false,'The shaft did go for a walk.'})}}},
d_plan={t={false,'The night before the deadline'},x={false,'A day to the end of the month, three hundred pieces to the plan. The kettle is already on the machine bed.'},
o={{{false,'Stay till morning'},{bonus=45,energy=-35,stress=8,skl=2},{false,'The three hundred and first piece came at five. Everybody signed it.'}},{{false,'Leave on time'},{mood=5,stress=3},{false,'The plan was met without you, and now the greetings are a little quieter.'}}}},
d_night={t={false,'A night call'},x={false,'A knock at three in the morning: a birth on a farm, snow, one horse and one road.'},o={{{false,'Go'},K(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{false,'A girl, seven pounds. They gave her your name, though it does not quite fit.'},{false,'It was hard and close. The mother said thank you, and you did not believe her.'})},
{{false,'Send the midwife'},{stress=4,fame=-2},{false,'The midwife came back with honey and no longer looks you in the eye.'}}}},d_hen={t={false,'A fee with feathers'},x={false,'The patient is well and poor. Instead of money he puts a live hen on the desk. The hen looks at you with hope.'},
o={{{false,'Take the hen'},{mood=10,satiety=15},{false,'She lives in your kitchen and pays again every morning.'}},{{false,'Let them both go'},{fame=6,stress=-5},{false,'People bow to you in the street. So does the hen.'}}}},
d_dunce={t={false,'The back row'},x={false,'Your worst pupil has solved the problem that took you an evening. Solved it wrong, but more beautifully.'},
o={{{false,'Teach him after classes'},{skl=4,energy=-14,fame=3},{false,'In spring he brought the right solution and asked for a thicker notebook.'}},{{false,'Give him a C and think'},{stress=3},{false,'He was used to C grades. You never got used to this one.'}}}},
d_mother={t={false,'A parent'},x={false,'The mother of a star pupil wants a B changed. She came with a bag, and something clinks in it.'},o={{{false,'Offer a fair retake'},K(5,{skl=3,rec=1},{stress=10},{false,'The girl got an A. It turned out she had simply hated that Thursday.'},{false,'Now you are called to the headmaster together with that bag.'})},
{{false,'Change it and take the bag'},{cash=12,mood=-6},{false,'It was jars of pickles. The girl stopped saying hello.'}}}},d_case={t={false,'An awkward witness'},x={false,'The case is nearly won, but you found a letter that changes everything. Only you and your tea have seen it.'},
o={{{false,'Hand the letter to the court'},{fame=8,skl=3,stress=8},{false,'The case was lost. Next week three people came asking for "the honest one".'}},
{{false,'Spill the tea on it'},{bonus=60,stress=14,mood=-8},{false,'You won. Tea has tasted bitter ever since.'}}}},d_rumor={t={false,'A hot story'},x={false,'A source whispers there is sand in the flour. The issue goes to print in an hour; the miller is having lunch with the editor.'},
o={{{false,'Check it in time and print'},K(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{false,'There was sand. The mill now has a new miller, and the sand sits in a jar.'},{false,'It was sugar. The miller brought you a cake and a lawyer.'})},
{{false,'Put it off'},{stress=4,skl=1},{false,'A week later a rival printed it. With a mistake in the word "sand".'}}}},d_penny={t={false,'It does not add up'},x={false,'The balance is off by eleven cents. The report is tomorrow. Everybody said: "Just put in your own."'},
o={{{false,'Search all night'},K(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{false,'Behind the eleven cents stood four hundred dollars and a deputy director.'},{false,'By morning everything added up except you.'})},
{{false,'Put in your own'},{cash=-1,stress=2},{false,'It added up. A month later it did not again, by the same eleven.'}}}},d_rider={t={false,'A rider without a ticket'},x={false,'An old man is riding his third round, looking out of the window. His ticket is for one.'},
o={{{false,'Let him ride'},{mood=8,stress=-6},{false,'On the fourth round he pointed at the house where he was born. It is your stop now.'}},{{false,'Put him off by the rules'},{skl=1,mood=-5},{false,'He thanked you and walked along your route.'}}}},
d_road={t={false,'A detour'},x={false,'The bridge is closed, the load is due by six. A local boy shows a ford and wants a sweet for it.'},o={{{false,'Take the ford'},K(3,{bonus=35,skl=3},{fine=30,energy=-15},{false,'Water to the hubs, the load dry, the boy fed.'},{false,'Halfway across the boy shouted that the ford was for horses.'})},
{{false,'Thirty miles round'},{energy=-12,skl=1},{false,'You came at nine. The load was in no hurry, unlike its owner.'}}}},d_salt={t={false,'Salt'},x={false,'A banquet for forty, and you have just salted the soup for the second time. The apprentice did it first.'},
o={{{false,'Save the soup'},K(0,{skl=5,bonus=25},{fine=20,stress=6},{false,'Potatoes, cream, a confident look. They asked for the recipe.'},{false,'The guests drank all the water and two jugs of juice. The soup stayed.'})},
{{false,'Call it seaman\'s soup'},K(5,{fame=5,mood=10},{fame=-3,mood=-4},{false,'A sailor at the third table wept and asked for more.'},{false,'A sailor at the third table objected.'})}}},
d_wall={t={false,'The wall has moved'},x={false,'The plumb line says the wall of the second floor is looking at the river. Inspection is tomorrow.'},o={{{false,'Take it down and build again'},{energy=-30,skl=5,rec=1},{false,'By morning the wall stood straight and you did not.'}},
{{false,'Prop a wardrobe against it'},K(5,{bonus=20},{fine=35,fame=-4},{false,'The committee praised the wardrobe.'},{false,'The committee opened the wardrobe.'})}}},d_wire={t={false,'While you are here'},x={false,'You came for five minutes. The lady opens a second door: that does not work either, nor that, nor that over there.'},
o={{{false,'Fix it all'},{energy=-18,skl=4,cash=10,satiety=15},{false,'By evening the house worked, hummed and fed you pies.'}},{{false,'Only what is on the order'},{skl=1,stress=-2},{false,'A week later they called again. The order had nine items and your name.'}}}},
d_bug={t={false,'Friday evening'},x={false,'The program has begun to count wages in degrees. Nobody changed anything, say all those who did.'},
o={{{false,'Stay and find it'},K(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{false,'One comma. You had it framed.'},{false,'By Monday wages were right, but holidays were counted per pound.'})},
{{false,'Restore yesterday\'s version'},{skl=2,stress=2},{false,'It helped. What it was nobody will ever know.'}}}},d_sweep={t={false,'A ring in the leaves'},x={false,'Something clinked under the broom. Gold, with the letters "N. and P., forever".'},
o={{{false,'Look for N. and P.'},K(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{false,'N. was found. So was P., but in another house. N. took the ring.'},{false,'The whole district searched and got acquainted. The ring is still with you.'})},
{{false,'Pawn it'},{cash=30,mood=-7},{false,'The pawnbroker read the letters aloud. He could have done it silently.'}}}},d_cut={t={false,'Layoffs'},x={false,'A list on the board: one person in your department will go. The name will be written in on Friday, in pencil.'},
o={{{false,'Work so that it is not you'},K(0,{energy=-15,skl=3},{sack=1,stress=15},{false,'They wrote in a post that nobody held. The accounts are happy.'},{false,'They wrote you in. A fine hand, a light touch.'})},
{{false,'Go and talk to the boss'},K(5,{raise=3,stress=4},{sack=1,stress=12},{false,'He feared that Friday himself. You tore up the list together.'},{false,'"How good that you came by yourself," he said.'})},
{{false,'Leave yourself, with a payoff'},{bonus=250,sack=1},{false,'You were seen off with a cake. Those who stayed looked at it with envy.'}}}},d_strike={t={false,'A strike'},x={false,'People have walked out into the yard and will not go back. They want ten per cent and hot water. They look at you.'},
o={{{false,'Go out and speak for everybody'},K(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{false,'They gave eight per cent, hot water and a kettle.'},{false,'They gave hot water. No tea with it.'})},
{{false,'Stand with the rest in silence'},{fine=20,mood=4},{false,'A week of standing. Even those who had not spoken for years made friends.'}},{{false,'Go back to work'},{bonus=30,fame=-8,mood=-8},{false,'The shop was empty and echoing. For a long time your soup came without the thick part.'}}}},
d_invent={t={false,'On the back of a receipt'},x={false,'At night you thought of a way to do your job twice as fast. The sketch fitted on an electricity bill.'},
o={{{false,'Patent it · $25'},function(e,m)if e.cash<25 then b.err=c(false,'You need $25.');return false end;e.cash=e.cash-25;if t(12)<=e.stats[4]then e.cash=e.cash+160;return c(false,'A plant abroad bought the patent. $160 and your name misspelt.')..' '..H.fx(e,{fame=5},m)end;return c(false,'It turned out to have been invented in 1871. Also on a bill.')end},
{{false,'Give it to the management'},{raise=5,rec=1},{false,'It was introduced as "the director\'s method". The director sent apples.'}},{{false,'Just work twice as fast'},{energy=15,stress=-10},{false,'Half the day you are free and very busy with your face.'}}}},
d_cat={t={false,'A cat on the stairs'},x={false,'A cat sits by your door and looks as if it were you who is late.'},o={{{false,'Let him in'},{mood=12,stress=-8,cash=-2},{false,'He walked round the room, chose your pillow and stayed till spring.'}},
{{false,'Feed him outside'},{mood=4,cash=-1},{false,'The next day there were three. He had brought witnesses.'}},{{false,'Apologise and walk past'},{stress=1},{false,'He accepted the apology. Not at once.'}}}},
d_wallet={t={false,'A wallet on a bench'},x={false,'It holds $24, a photo of a dog and an address. Nobody around but a pigeon.'},o={{{false,'Take it to the address'},{fame=4,mood=10,cash=5},{false,'The dog opened the door. Then came the owner and shook your hand for a long time.'}},
{{false,'Take the money'},{cash=24,mood=-8,stress=5},{false,'The pigeon saw everything.'}}}},d_lot={t={false,'A lottery ticket'},x={false,'They offer a ticket for your change. "The last one, a lucky one," says the cashier about each of them.'},
o={{{false,'Take it · $2'},function(e)e.cash=v(0,e.cash-2);local C=t(1000);local l=C<=2 and 1000 or C<=30 and 60 or C<=180 and 5 or 0;e.cash=e.cash+l;return l==0 and c(false,'Nothing. The cashier said she had known it.')or l>=1000 and c(false,'A thousand dollars! The cashier sat down.')or c(false,'You won ')..b.dollars(l)..'.'end},
{{false,'A pie instead'},{satiety=15,mood=4},{false,'The pie won at once.'}}}},d_photo={t={false,'The photographer in the square'},x={false,'He hides under the cloth and asks you not to breathe. A card costs $3; everybody looks cleverer on it.'},
o={{{false,'Have it taken'},function(e,m)if b.Past then b.Past.add(c(false,'A photograph in the square.'))end;return H.fx(e,{cash=-3,mood=12},m)end,{false,'You look surprised. The date is on the back, so that you can be surprised again.'}},
{{false,'Watch the others'},{mood=5,stress=-3},{false,'A family of eight held its breath for twenty seconds. The youngest won.'}}}},d_noise={t={false,'The neighbour\'s trumpet'},x={false,'The neighbour is learning a march. The third week, the first six notes. You get up early tomorrow.'},
o={{{false,'Knock and talk'},K(5,{mood=6,stress=-8},{stress=8},{false,'You agreed: he plays while you are at work. Now you miss the seventh note.'},{false,'He decided that you liked it and called a friend with a drum.'})},
{{false,'Knock to the beat'},{mood=10,energy=-8},{false,'By midnight the whole house was playing. The march came out well.'}}}},d_old={t={false,'A heavy bag'},x={false,'An old lady carries a bag bigger than herself. Asked whether she has far to go, she says: "Not any more."'},
o={{{false,'Carry it'},{energy=-8,mood=10,fame=2,satiety=12},{false,'The sixth floor. The bag held books; at home there were four thousand more, and jam.'}},{{false,'Walk past'},{mood=-5},{false,'A boy carried the bag. He did not nod to you.'}}}},
d_class={t={false,'The class reunion'},x={false,'Old classmates are meeting after many years. A note on the invitation: "Come, we will know you by your ears."'},
o={{{false,'Go · $6'},function(e,m)local C=t(3);return H.fx(e,{cash=-6,stress=-12,mood=C==1 and-2 or 14,rec=C==2 and 1 or nil},m)..' '..(C==1 and c(false,'Everybody has become a boss. You said so too.')or C==2 and c(false,'Dull Peters is a director now and remembers who let him copy.')or c(false,'You talked about the physics teacher till morning. He came too.'))end},
{{false,'Write that you are busy'},{mood=-3,energy=5},{false,'They sent a photograph. On the empty chair stands a card with your name.'}}}},})local bi={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bi[a]={'d_press','d_plan'}end
local bW={'d_cut','d_strike','d_invent'}local bT={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function ck(e,L)local n=b.Jobs and b.Jobs.current
if not e.alive or b.noEvents or not n or(n.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local bn=b.Civic.econState(o.Cities()[n.cid])local aG=({decline=25,stagnant=12,stable=5,boom=2})[bn.id]or 5
if(n.tier or 1)>=3 then aG=aG*0.6 end
if t(10000)>aG*10 then return end
local l=n.weeklyPay
local k=c(false,'You were laid off: ')..(n.employer or'')..c(false,'. You got a week of pay, ')..b.dollars(l)..'.'b.Jobs.quit();e.cash=e.cash+l;e.stress=I(100,(e.stress or 0)+10);R.off={n.cid,x()+(({decline=42,stagnant=28})[bn.id]or 14)}
k=k..c(false,' Good posts in town are taken; for now there is only simple work.')b.log(c(false,'Job'),k)if L and not L.stopReason then L.stopReason=k end
end
function R.shut(f)return R.off and R.off[1]==f and x()<R.off[2]and R.off[2]-x()or nil end
local function aI(e,L)ck(e,L)local f=o.S(b.hero)if not e.alive or x()<R.next or not f or(b.EduLaw.prisonDays or 0)>0 or H.q[1]or b.Trip and b.Trip.away()then return end
local n=b.Jobs and b.Jobs.current
local Y={}local function ae(cv,l,cb)for U,h in ipairs(cv or{})do if not R.seen[h]or x()-R.seen[h]>cb then for U=1,l do Y[#Y+1]=h end end end end
if n then ae(bi[n.craftId or 3],5,400);if(n.weeksWorked or 0)>=8 then ae(bW,1,900)end end
ae(bT,1,900)local h=Y[1]and Y[t(#Y)]if h and H.push(h,{c=f})then R.seen[h]=x()end
R.next=x()+17+t(22)end
z.reg('days',{reset=function()R.next,R.seen,R.off=12,{},nil end,week_end=aI,extra=function()return{n=R.next,s=R.seen,o=R.off}end,setExtra=function(u)R.next,R.seen,R.off=u.n or 0,u.s or{},u.o end})
end
do
local b=z.V
local Q,I,v,D,P,bj=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local c=b.L
local o,T,H,ac,bV=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local t=H.dice
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local i={cur=nil,km=0,n=0,best=0}b.Runs=i
local bM={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local be={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local bN={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aJ={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local bX={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'}}function i.mode()local n=ac.current;return n and(bM[n.roleId]or be[n.craftId]and(n.tier or 1)>=2 and'call')end
function i.away()return i.cur~=nil and i.cur.at~=nil and o.S(b.hero)==i.cur.to end
function i.grade()return 1+I(3,Q(i.n/6))end
local function bF(f,F)local r,Y=o.Cities()[f],{}if F=='plane'then
local bc,bd=o.xy(r.cells[1])for bp,a in ipairs(o.Cities())do if bp~=f and not a.ghost and(a.air or a.class>=3)then
local bG,bH=o.xy(a.cells[1]);local y=v(bj(bc-bG),bj(bd-bH));local ar={}
for h=0,y do ar[h+1]=1+D(bc+(bG-bc)*h/y)+D(bd+(bH-bd)*h/y)*b.cols end
if y>=4 then Y[#Y+1]={bp,y,ar}end
end end
else
local ae,g,h,aA={},{},1,{}for U,a in ipairs(r.cells)do ae[a]=0;aA[a]=0;g[#g+1]=a end
if r.stop and not ae[r.stop]then ae[r.stop]=0;aA[r.stop]=0;g[#g+1]=r.stop end
local by={[f]=true}while h<=#g do
local G=g[h];h=h+1
local k=o.S(G)if k and not by[k]and not o.Cities()[k].ghost and(F~='train'or o.Cities()[k].station)then
by[k]=true
local ar,m={},G
while m and m~=0 do table.insert(ar,1,m);m=ae[m]end
if#ar>=3 then Y[#Y+1]={k,#ar-1,ar}end
end
if aA[G]<60 then for y=1,6 do
local n=o.near(G,y)if n and not ae[n]and(F=='train'and o.railed(G,n)or F~='train'and o.road(G,n))then ae[n]=G;aA[n]=aA[G]+1;g[#g+1]=n end
end end
end
end
table.sort(Y,function(m,A)if m[2]~=A[2]then return m[2]<A[2]end;return m[1]<A[1]end)
return Y
end
i.ways=bF
local function cn(F)local aq=b.year>=1955;return F=='plane'and 0.14 or F=='train'and(aq and 0.3 or 0.42)or aq and 0.42 or 0.65 end
function i.offers()local n,F=ac.current,i.mode()if not F then return{}end
local bq=n.cid..':'..x()..':'..F..i.n
if i.day and i.day.k==bq then return i.day.l end
local ai,au=bF(n.cid,F),{}local b9=F=='call'and 9 or({14,22,34,99})[i.grade()]*(F=='plane'and 2 or 1)while#ai>2 and ai[#ai][2]>b9 do ai[#ai]=nil end
for h=1,I(3,#ai)do
local m,A=Q((h-1)*#ai/I(3,#ai))+1,Q(h*#ai/I(3,#ai))
local J=ai[m+b.roll(n.cid*7+h,x()+i.n,A-m+1)-1]local M=v(1,D(J[2]*cn(F)))au[h]={to=J[1],d=J[2],path=J[3],h=M,pay=v(3,D(n.weeklyPay*((F=='call'and 0.06 or 0.1)+M*0.016))),g=b.roll(n.cid+h,x()+5,#aJ)}end
i.day={k=bq,l=au}return au
end
local function aP(a)local m,A=a.path,a.n
local ae,bD=Q((a.i-1)*(#m-1)/A)+1,Q(a.i*(#m-1)/A)+1
local k={a=ae,b=bD,hill=0,wood=0,water=0}for h=ae+1,bD do
local M=m[h]if M<=b.totalHex and M>=1 then
if o.W(M)then k.water=k.water+1 elseif o.T(M)==3 then k.hill=k.hill+1 elseif o.B(M)==1 then k.wood=k.wood+1 end
if h>1 and o.stream(m[h-1],M)then k.river=true end
local r=o.S(M);if r and h<#m and r~=a.h and r~=a.to and not o.Cities()[r].ghost then k.town=r end
end
end
k.night=(a.clock%24)>=21 or a.clock%24<5
return k
end
local function bb(a)local M=a.path[I(#a.path,Q((a.i-0.5)*#a.path/a.n)+1)]
local C=t(10)a.wx=C<=5 and 1 or b.heat(M)<=0 and 4 or C<=8 and 2 or 3
if a.m=='plane'then a.wind={t(5)-3,t(5)-3,t(5)-3}end
end
function i.start(s)local n,e=ac.current,b.person
if i.cur then return false end
if i.mode()=='call'and x()<(i.rest or 0)then b.err=c(false,'The next call comes in days: ')..i.rest-x()..'.';return false end
if o.S(b.hero)~=n.cid then b.err=c(false,'A run begins in the town of your job.');return false end
if e.energy<45 then b.err=c(false,'The tired are not let drive: you need 45 energy.');return false end
if(e.illness or 0)>0 or e.inj then b.err=c(false,'The doctor did not let you go.');return false end
if n.lastShiftDay==x()or(b.hour or 8)>12 then b.err=c(false,'Too late today. Runs leave in the morning.');return false end
return z.tx(function()local a={m=i.mode(),h=n.cid,to=s.to,path=s.path,d=s.d,hrs=s.h,pay=s.pay,g=s.g,n=#s.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}local bs=a.m=='call'and P(D(s.d/2),2,4)or P(D(s.d/3),3,6)
if a.m=='plane'then a.n=bs else a.q=I(1,bs/a.n)end
if a.m=='call'then i.rest=x()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+t(14)elseif a.m=='plane'then a.pax=4+t(b.year<1950 and 8 or 40)end
i.cur=a;n.lastShiftDay=x();bb(a);b.screen='run'return true
end)end
local aQ={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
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
},}i.EV=aQ
local bU={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function a_(a,X)local e=b.person
a.late=a.late+(X.t or 0);a.load=P(a.load+(X.l or 0),0,100);a.z=a.z+(X.z or 0);a.fuel=P(a.fuel+(X.fu or 0),0,100)a.used=a.used+v(0,X.t or 0);a.clock=a.clock+(X.t or 0)/60
e.cash=e.cash+(X.c or 0);e.mood=P((e.mood or 60)+(X.m or 0),0,100)
if X.f and b.Politics then b.Politics.addFame(a.h,X.f)end
if X.k then T.gainCraft(e,ac.current and ac.current.craftId or 19,X.k)end
if X.r and t(100)<=X.r then i.crash(a)end
end
function i.crash(a)local e=b.person
a.load=v(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if t(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and c(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or c(false,'It was not far to the town. Others delivered the load.'))
i.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(e,({'ribs','arm','head','cut'})[t(4)],c(false,'An accident on the run.'))or'')end
function i.risk(a,h)local k,n=aP(a),ac.current
local C
if a.m=='plane'then C=h==1 and 3+k.hill*5+(a.wx==3 and 10 or 0)or h==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
C=5+k.hill*4+(k.river and 2 or 0)+(k.night and 5 or 0)+({0,5,8,11})[a.wx]*(a.m=='train'and 0.5 or 1)C=C*({0.4,1,2.2})[h]end
C=C*(1+v(0,a.z-40)/50)*(1.15-T.craftLevel(b.person,n and n.craftId or 19)/160)return P(D(C*(a.q or 1)),1,85)end
function i.here(a)
if not a.q then return aP(a).town end
local M=a.path[a.i];local r=M and M>=1 and M<=b.totalHex and o.S(M)return r and r~=a.h and r~=a.to and not o.Cities()[r].ghost and r or nil
end
function i.minutes(a,h)local aR=a.hrs*60/a.n
if a.q then return aR*({1.25,1,0.8})[h]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return D(aR*(1-a.wind[h]*0.1))end
return D(aR*({1.25,1,0.8})[h]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function i.go(h)local a=i.cur
if not a or a.ev or a.fin then return false end
return z.tx(function()local k,e=aP(a),b.person
local g=a.q or 1;a.sp=h
local F,aO=i.minutes(a,h),i.risk(a,h)a.msg=nil
a.late=a.late+F-(a.q and a.hrs*60/a.n*1.04 or D(a.hrs*60/a.n*1.04));a.used=a.used+F;a.clock=a.clock+F/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[h]*g)+(k.night and 5*g or 0)if a.m=='plane'then a.fuel=a.fuel-D(86/a.n*(1-a.wind[h]*0.1)*(h==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[h]*g-I(12,k.hill*5*g)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,1,1.5})[h]or D(80/a.n*({0.85,1,1.4})[h]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=v(0,a.load-40);a.used=a.used+90;a.msg=c(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else a.late=a.late+60;a.used=a.used+60;a.msg=c(false,'Out of petrol. An hour on foot with a can to a village and back.')end
end
if t(100)<=aO then
local cp=t(3)a.msg=(a.msg and a.msg..' 'or'')..E(bU[a.m][cp])
a.late=a.late+12+t(18);a.load=v(0,a.load-5-t(14))if t(100)<=7 then i.crash(a)end
end
if not e.alive then return true end
if a.m=='bus'and k.town and not a.q then local l=t(9)-4;a.pax=P(a.pax+l,2,40)end
if a.q and a.m=='bus'and i.here(a)and a.stop~=a.i and not(a.i>1 and o.S(a.path[a.i+1])==o.S(a.path[a.i]))then
a.load=v(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c(false,'You passed the stop. Three wanted to get off and now tell everyone so.')end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=t(3),s=t(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=t(4),g=1}else i.arrive()end
return true
end
if not a.q or t(100)<=a.q*100 then bb(a)end
local r=a.q and i.here(a)if r and r~=a.seen then a.seen=r;a.msg=(a.msg and a.msg..' 'or'')..c(false,'You drove into ')..o.title(o.Cities()[r])..(a.m=='train'and'.'or c(false,'. There is a filling station here.'))end
if t(100)<=55*g then
local p=t(4);if p==a.last then p=p%4+1 end
a.ev=p;a.last=p
end
return true
end)end
function i.halt()local a=i.cur
if not a or a.ev or a.fin then return false end
local r=a.q and i.here(a)if a.z<10 and not(r and a.m=='bus'and a.stop~=a.i)then b.err=c(false,'You are not tired yet, and nobody gets off here.');return false end
return z.tx(function()a.z=v(0,a.z-22);a_(a,{t=r and a.m=='bus'and 8 or 15})a.msg=c(false,'You stood a while. Your legs remembered what they are for.')if r and a.m=='bus'and a.stop~=a.i then local au,bt=t(5),t(6);a.stop=a.i;a.pax=P(a.pax-au+bt,2,40);a.load=I(100,a.load+6);a.msg=c(false,'A stop. Got off: ')..au..c(false,', got on: ')..bt..'.'end
return true
end)end
function i.fill()local a=i.cur
if not i.here(a)then b.err=c(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if a.fuel>92 then b.err=c(false,'The tank is full.');return false end
if b.person.cash<2 then b.err=c(false,'You need $2.');return false end
return z.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;a_(a,{t=8});a.msg=c(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
function i.onward()local a=i.cur
if not a or not a.q or a.ev or a.fin then return false end
local cx=a.wx
for U=1,80 do
if not i.go(a.sp or 2)then break end
if i.cur~=a or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=cx or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or i.here(a)then break end
b.pause(1)end
return true
end
function i.answer(h)local a=i.cur
local p=a and a.ev and aQ[a.m][a.ev]if not p then return false end
return z.tx(function()a.ev=nil;a.msg=E(p[h+1][3]);a_(a,p[h+1][2]);return true end)end
function i.brake(h)local a=i.cur;local w=a.fin
local am=P(4-D((w.w+w.s+(w.wx>1 and 2 or 0))/2.4),1,3)return z.tx(function()a.fin=nil
if h==am then a.load=I(100,a.load+6);a.msg=c(false,'You stopped door to door. The stationmaster saluted.')elseif h<am then a.late=a.late+8;a.msg=c(false,'You braked early and crept to the platform before the band.')
else a.load=v(0,a.load-22);a.msg=c(false,'You overshot the platform by two carriages. The suitcases went on foot.');if h-am>1 and t(12)==1 then i.crash(a)end end
if b.person.alive then i.arrive()end
return true
end)end
function i.land(h)local a=i.cur;local w=a.fin
return z.tx(function()if h==5 then
if a.fuel<12 then b.err=c(false,'Not enough petrol for another circle.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;w.w=t(4);return true
end
a.fin=nil
local bv=(h-w.w)%4
if bv==0 then a.load=I(100,a.load+8);a.msg=c(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif bv==2 then a.load=v(0,a.load-25);a.msg=c(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if t(100)<=5 then i.crash(a)end
else a.load=v(0,a.load-10);a.msg=c(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if b.person.alive then i.arrive()end
return true
end)end
function i.arrive()local a,n,e=i.cur,ac.current,b.person
local aW=a.back and a.h or a.to
local a2=v(1,D(a.used/60))if n then n.leaveUntil=x()+Q(a2/12)+6 end
e.energy=v(8,e.energy-D(a.z*0.7))a.at=1;a.over=nil;a.used=0;a.late=D(a.late);a.load=D(a.load)
if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c(false,'They filled the tank at the terminus.')end end
i.quiet=true
local _=bV.ride(a2,'ride',o.Cities()[aW].cells[1])i.quiet=nil
if not _ or not e.alive then i.cur=nil;return end
i.km=i.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local aq,V=a.late,3
if aq>25 then V=V-1 end;if aq>90 then V=V-1 end;if a.load<75 then V=V-1 end;if a.load<45 then V=V-1 end
if a.m=='call'then V=a.stars and v(0,a.stars-(V<2 and 1 or 0))or 0 end
V=v(0,V)local bw=D(a.pay*({0.2,0.6,1,1.35})[V+1])i.n=i.n+1;i.best=v(i.best,a.d*10)e.cash=e.cash+bw
local k=({c(false,'The run went badly.'),c(false,'You got there, and that will do.'),c(false,'A good run.'),c(false,'A run like clockwork.')})[V+1]
k=k..' '..(aq>5 and c(false,'Minutes late: ')..aq or c(false,'On time'))..'. '..E(bN[a.m])..': '..a.load..'%. '..c(false,'Run money ')..b.dollars(bw)..'.'if n then
n.leaveUntil=0;n.shiftsDone=I(6,(n.shiftsDone or 0)+P(D(a2*2/8),1,4));n.lastShiftDay=x()
local bE=1+V;T.gainCraft(e,n.craftId or 19,bE);k=k..' '..T.craftName(n.craftId or 19)..' +'..bE..'.'end
if i.n%6==0 and i.n<=18 then k=k..c(false,' You are trusted with longer runs.')end
b.log(c(false,'Run'),o.title(o.Cities()[a.to])..'. '..k)
i.cur=nil;i.last=(a.msg and a.msg..' 'or'')..k
b.Items.syncHousing();b.screen='run'end
function i.home()local a,e=i.cur,b.person
if not a or not a.at then return false end
if e.energy<30 then b.err=c(false,'Sleep first: you need 30 energy.');return false end
if(b.hour or 8)>16 then b.err=c(false,'They will not let you out at night. In the morning.');return false end
return z.tx(function()local g={};for h=#a.path,1,-1 do g[#g+1]=a.path[h]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=g,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
if a.pax then a.pax=5+t(16)end
bb(a);b.screen='run'return true
end)end
function i.locked()return i.cur~=nil and not i.cur.at end
local function ct(a)local cm=b.oy;b.oy=0
local bl=a.at and#a.path or I(#a.path,Q((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local bx=o.travel(a.path,bl,a.m=='plane')local u,j=bx(a.path[bl])if a.m=='plane'then
local aH,B=bx(a.path[#a.path]);local y=v(1,((aH-u)^2+(B-j)^2)^0.5)for h=34,I(y,420),22 do local m,A=u+(aH-u)*h/y,j+(B-j)*h/y;local p,w=m+(aH-u)*12/y,A+(B-j)*12/y
if m>2 and m<478 and p>2 and p<478 and A>90 and A<425 then for g=-1,1 do b.line(m,A+g,p,w+g)end end end
end
b.cut(u-30,j-21,60,36);b.box(u-30,j-21,60,36);b.box(u-29,j-20,58,34);b.pic(a.m,u,j-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cm
end
local function a0(u,j,ci,B)b.text(u,j,ci,150,15);b.box(u+136,j+2,84,12);if B>0 then b.ink(u+138,j+4,Q(80*I(100,B)/100),8)end
end
local function b2(a)local M=Q(a.clock)%24;local F=Q(a.clock*60)%60;return(M<10 and'0'or'')..M..':'..(F<10 and'0'or'')..F end
local bR={{false,'Slow'},{false,'Steady'},{false,'Fast'}}local bJ={{false,'Low'},{false,'In cloud'},{false,'Above'}}
local bP={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function aX()local a,n=i.cur,ac.current
if not a then
local F=i.mode()if not F then b.screen='jobs';return end
b.header(F=='call'and c(false,'Calls to the villages')or c(false,'Runs'),c(false,'leave in the morning · runs ')..i.n..c(false,', km ')..i.km)
local j=80
if i.last then j=b.wrap(i.last,j,444,24,7)+12 end
local Y=i.offers()if#Y==0 then b.wrap(F=='plane'and c(false,'There are no other airfields yet.')or c(false,'Nowhere to go: no town is linked with this one.'),j,444,26)end
for h,s in ipairs(Y)do
b.card(8,j,464,96,function()i.last=nil;i.start(s)end)b.bold(18,j+8,o.title(o.Cities()[s.to]),290,22);b.bold(330,j+8,b.dollars(s.pay),110,22)b.text(18,j+40,s.d*10 ..c(false,' km · hours one way ')..s.h,430,18)
b.text(18,j+66,F=='call'and E(be[n.craftId])or F=='lorry'and c(false,'load: ')..E(aJ[s.g])or F=='train'and c(false,'a passenger train')or F=='bus'and c(false,'with stops on the way')or c(false,'passengers and mail'),430,17)
b.text(446,j+34,'›',20,24)j=j+104
end
if j<560 then b.wrap(F=='call'and c(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or c(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),j+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local aW=a.back and a.h or a.to
ct(a)b.header(o.title(o.Cities()[a.back and a.to or a.h])..' - '..o.title(o.Cities()[aW]),a.at and c(false,'arrived')or b2(a)..' · '..E(bX[a.wx])..c(false,' · km left ')..a.d*10-Q(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c(false,'You are in ')..o.title(o.Cities()[a.to])..(a.late>5 and c(false,', minutes late: ')..a.late or c(false,', on time'))..'. '..c(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c(false,'Get to work'),function()if b.person.energy<15 then b.err=c(false,'Rest first: you need 15 energy.')else z.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c(false,'The run home'),a.todo and function()b.confirm(c(false,'Leave without doing the work?'),c(false,'They waited for you. Such a trip is hardly paid.'),i.home,c(false,'Leave'))end or i.home)
b.btn(244,616,228,62,c(false,'Look round the town'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
b.text(16,418,a.late>5 and c(false,'Late, min: ')..D(a.late)or a.late<-5 and c(false,'Early, min: ')..-D(a.late)or c(false,'On schedule'),220,17)
if a.pax then b.text(246,418,c(false,'On board: ')..a.pax,220,17)elseif a.m=='lorry'then b.text(246,418,c(false,'Load: ')..E(aJ[a.back and a.g%#aJ+1 or a.g]),224,17)end
local a9=a.m=='train'and b.year<1956
a0(16,440,a.m=='lorry'and c(false,'Load is whole')or a.m=='train'and c(false,'Order')or c(false,'Content'),a.load)
a0(246,440,a9 and c(false,'Steam')or c(false,'Fuel'),a9 and a.st or a.fuel)a0(16,460,c(false,'Tiredness'),a.z)b.line(14,482,466,482)local j=488
if a.msg and not a.fin then j=b.wrap(a.msg,j,444,19,3)+4 end
if a.ev then
local p=aQ[a.m][a.ev]j=b.wrap(E(p[1]),j,444,22,4)+8
for h=1,2 do b.btn(8,652+(h-1)*62,464,58,E(p[h+1][1]),function()i.answer(h)end)end
return
end
if a.fin then
local w=a.fin
if a.m=='train'then
j=b.wrap(c(false,'The platform is ahead. The train is ')..E(({{false,'light'},{false,'usual'},{false,'heavy'}})[w.w])..c(false,', the speed is ')..E(({{false,'low'},{false,'middling'},{false,'full'}})[w.s])..c(false,', the rails are ')..(w.wx>1 and c(false,'wet')or c(false,'dry'))..c(false,'. The heavier, faster and wetter, the earlier one brakes.'),j,444,24,5)+10
for h,l in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do b.btn(8,594+(h-1)*60,464,56,E(l),function()i.brake(h)end)end
else
j=b.wrap(c(false,'The strip is below. The wind blows ')..E(bP[w.w])..c(false,'. One lands into the wind: point the nose where it comes from.'),j,444,24,4)+10
j=586
for h,l in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do b.btn(8+(h-1)%2*236,j+Q((h-1)/2)*62,228,56,E(l),function()i.land(h)end)end
b.btn(8,j+124,464,54,c(false,'Circle again · fuel -10'),function()i.land(5)end)
end
return
end
local k=aP(a)local m={}if k.hill>0 then m[#m+1]=c(false,'hills')end
if k.wood>0 then m[#m+1]=c(false,'forest')end
if k.water>0 then m[#m+1]=c(false,'water')end
if k.river and a.m~='plane'then m[#m+1]=c(false,'a bridge')end
if k.night then m[#m+1]=c(false,'night')end
if k.town and k.town~=i.here(a)then m[#m+1]=c(false,'the town of ')..o.title(o.Cities()[k.town])end
j=b.wrap(c(false,'Ahead: ')..(m[1]and table.concat(m,', ')or c(false,'an even road'))..'.',j,444,24,2)+4
j=606
for h=1,3 do
local u=8+(h-1)*156
b.card(u,j,152,96,function()i.go(h)end)b.bold(u+4,j+8,E((a.m=='plane'and bJ or bR)[h]),144,20,true)b.text(u+4,j+38,a.m=='plane'and(a.wind[h]>0 and c(false,'tail wind ')..a.wind[h]or a.wind[h]<0 and c(false,'head wind ')..-a.wind[h]or c(false,'calm'))or v(1,D(i.minutes(a,h)))..c(false,' min'),144,16,true)
b.text(u+4,j+66,c(false,'risk ')..i.risk(a,h)..'%',144,17,true)end
j=j+104
local J=a.q and 152 or 228
b.btn(8,j,J,56,c(false,'Stop'),i.halt)if a9 then b.btn(a.q and 164 or 244,j,J,56,c(false,'Coal'),function()z.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;a.late=a.late+10;a.load=v(0,a.load-6);a.msg=c(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,j,J,56,i.here(a)and c(false,'Petrol · $2')or c(false,'Petrol'),i.fill)end
if a.q then b.btn(320,j,152,56,c(false,'Drive on'),i.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{false,'A run'},
{false,'Bring the vehicle to the town whole and on time. You drive every square of the map.'},{false,'Choose a speed on every square: slow is safe but long, fast is risky and burns fuel. "Stop" takes off tiredness, and in a town a bus also changes its riders. Petrol is sold on town squares, at the terminus they fill you up. "Drive on" keeps the speed until a decision is needed.'},
{false,'The pay depends on the delay and on the state of what you bring.'})z.reg('runs',{reset=function()i.cur,i.km,i.n,i.best,i.last,i.day,i.rest=nil,0,0,0,nil,nil,0 end,extra=function()return{c=i.cur,km=i.km,n=i.n,b=i.best,r=i.rest}end,
setExtra=function(u)i.cur,i.km,i.n,i.best,i.rest=u.c,u.km or 0,u.n or 0,u.b or 0,u.r or 0 end,day_step=function()local a=i.cur;if a and a.at and(not ac.current or ac.current.cid~=a.h or ac.current.leaveUntil and x()>ac.current.leaveUntil)then i.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(ad)if i.cur then ad[#ad+1]={c(false,'A run: go back to ')..o.title(o.Cities()[i.cur.h]),b.go('run')}elseif i.mode()and o.S(b.hero)==ac.current.cid then if i.mode()~='call'then ad[#ad+1]={c(false,'Take a run'),b.go('run')}elseif x()>=(i.rest or 0)and#i.offers()>0 then ad[#ad+1]={c(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=aX},})
end
