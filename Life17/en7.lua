local y=L17
do
local a=y.V
local I,Y,z,V,L,bd=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local b=a.L
local x,G,K=a.World,a.Hero,a.Scene
local U=K.dice
local function T(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
local s={}a.Odds=s
local v
local function bz()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
v=bz()function s.get()return v end
local function a3()local d=a.person;if d and d.name then local ap=(d.birthY or 0)*400+(d.m or 1)*31+(d.day or 1);if v.w and v.w~=ap then v=bz()end;v.w=ap end;if not v.b and d and d.stats then v.b={};for c=1,6 do v.b[c]=d.stats[c]or 5 end end;return v.b or{5,5,5,5,5,5}end
function s.s(c)local d=a.person
local j=d and d.stats and d.stats[c]or 5
if not d then return j end
if c~=5 and(d.energy or 50)<20 then j=j-1 end
if c<=3 and((d.illness or 0)>=2 or d.inj)then j=j-2 elseif(d.illness or 0)==1 and c<=2 then j=j-1 end
if c<=2 and(d.satiety or 50)<15 then j=j-1 end
if(c==4 or c==6)and(d.stress or 0)>=80 then j=j-1 end
return L(j,1,10)end
local bK={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}s.PERK=bK
function s.has(dp)return v.k[dp]==true end
function s.level()a3();return v.l,v.x,40+v.l*30,v.f end
function s.xp(j)if not a.person or not a.person.alive then return end
a3();v.x=v.x+z(0,V(j))while v.l<18 and v.x>=40+v.l*30 do
v.x=v.x-(40+v.l*30);v.l=v.l+1;v.f=v.f+1
local N=b(false,'Level ')..v.l..b(false,'! You may learn a new skill: Affairs, Development.')a.log(b(false,'Experience'),N);s.said=N;v.up=1
end
end
function s.canLearn(f)if v.k[f[1]]then return false,b(false,'Already learned.')end
if(a.person.stats[f[2]]or 0)<f[3]then return false,b(false,'Needed: ')..a.lower(G.statNames()[f[2]])..' '..f[3]..'.'end
if v.f<1 then return false,b(false,'No skill points. A new level gives one.')end
return true
end
function s.learn(f)local ah,B=s.canLearn(f);if not ah then a.err=B;return false end
return y.tx(function()v.k[f[1]]=true;v.f=v.f-1;v.up=nil;a.log(b(false,'Experience'),b(false,'A new skill: ')..T(f[4])..'.');return true end)end
local cT={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function s.nick()local d,ax=a.person,1
for c=2,6 do if d.stats[c]>d.stats[ax]then ax=c end end
local aw=a.Street and a.Street.get()or{};local cW=a.Ring and a.Ring.get()or{}if(cW.w or 0)>=8 then return b(false,'The fighter')elseif(aw.rep or 0)>=50 then return b(false,'Terror of the streets')elseif(aw.jobs or 0)>=12 then return b(false,'The shadow')end
return T(cT[ax])end
local cS={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function aR(ae,br,dt,dm)local j,aj=ae,{}for r,w in ipairs(br)do
local t,Q=w[1],w[2]if w.k then t,Q=(s.s(w.k)-5)*w.w,cS[w.k]end
t=V(t);j=j+t
if t~=0 then aj[#aj+1]={t,Q,#aj}end
end
table.sort(aj,function(o,O)if bd(o[1])==bd(O[1])then return o[3]<O[3]end;return bd(o[1])>bd(O[1])end)return V(L(j,dt or 3,dm or 92)),aj
end
s.calc=aR
function s.why(aj,j)local p={}for c=1,Y(j or 3,#aj)do p[#p+1]=T(aj[c][2])..(aj[c][1]>0 and' +'or' -')..bd(aj[c][1])end
return table.concat(p,', ')end
local function bh(e)return a.Politics and a.Politics.getFame(e)or 0 end
s.fame=bh
function s.fameWord(e)local j=bh(e)return j>=50 and b(false,'you are loved here')or j>=15 and b(false,'people speak well of you')or j>-15 and b(false,'hardly anybody knows you')or j>-50 and b(false,'people speak ill of you')or b(false,'you are feared here')
end
function s.caught(e,ae)local d,p=a.person,x.Cities()[e or 0]local aw=a.Street and a.Street.get()or{cop={},heat={},rep=0}local dn=a.Street and a.Street.heat(e)or 0
local k=bh(e)return aR(ae,{{((p and p.d and p.d.safe or 5)-5)*4,{false,'order in the town'}},
{dn/4,{false,'you are wanted'}},{aw.cop[e or 0]and-18 or 0,{false,'the station is bought'}},{k<0 and-k/6 or-k/10,k<0 and{false,'a bad name'}or{false,'a good name'}},{-G.craftLevel(d,24)/8,{false,'drill'}},{-(aw.jobs or 0)/4>-8 and-(aw.jobs or 0)/4 or-8,{false,'experience'}},
{s.has('trace')and-10 or 0,{false,'no traces'}},{(G.trait(d,'scar')and 5 or 0)+(G.trait(d,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function s.talk(e,ae,dK)local d=a.person;local k=bh(e)
return aR(ae,{{k=5,w=5},{k=4,w=1},{k/4,k<0 and{false,'a bad name'}or{false,'a good name'}},{s.has('charm')and 10 or 0,{false,'life of the party'}},{(dK or 0)/3,{false,'trust'}},{a.Items and a.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{G.trait(d,'scar')and-4 or 0,{false,'the scar'}},{G.trait(d,'record')and-4 or 0,{false,'a record'}},},3,95)end
function s.scare(e,ae)local d=a.person;local k=bh(e)return aR(ae,{{k=1,w=4},{k=5,w=2},{-k/3,k<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(a.Street and a.Street.get().rep or 0)/3,{false,'a street name'}},{G.craftLevel(d,24)/8,{false,'drill'}},{G.trait(d,'scar')and 6 or 0,{false,'the scar'}},{s.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function s.fight(ae,dw)
local d=a.person
return aR(ae,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{G.craftLevel(d,24)/4,{false,'drill'}},{d.inj and-15 or 0,{false,'an injury'}},dw},4,94)end
function s.run(ae)return aR(ae,{{k=3,w=4},{k=2,w=4},{G.trait(a.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function s.sneak(ae)return aR(ae,{{k=3,w=5},{k=6,w=3},{s.has('soft')and 12 or 0,{false,'a soft step'}},{G.trait(a.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function s.prey()local d=a.person
return V(L(100-(s.s(5)-5)*9-(s.s(1)-5)*6-(s.s(6)-5)*4-G.craftLevel(d,24)/3-(a.Street and a.Street.get().rep or 0)/2+(G.age(d)>=60 and 20 or 0),20,190)*(s.has('sense')and 0.6 or 1))
end
function s.hit(j)return U(100)<=j end
local cP=3
function s.cap(c)local av=G.age(a.person)local j=Y(10,a3()[c]+cP)if c<=3 then j=j-z(0,I((av-42)/8))elseif c==6 then j=j-z(0,I((av-55)/10))end
return z(2,j)end
local function b5(c,aq,j)a.log(j>aq and b(false,'Growth')or b(false,'The years'),G.statNames()[c]..': '..aq..' → '..j..'.')end
function s.grow(c,b1)local d=a.person
if not d or not d.stats then return false end
local aq=d.stats[c];v.d[c]=C()if aq>=s.cap(c)then v.p[c]=Y(v.p[c],60);return false end
v.p[c]=v.p[c]+z(1,V(b1))if v.p[c]>=100 then v.p[c]=0;d.stats[c]=aq+1;b5(c,aq,aq+1);return true end
return false
end
function s.sink(c,b1)local d=a.person
local aq=d.stats[c]v.p[c]=v.p[c]-b1
if v.p[c]<0 then
if aq>2 then v.p[c]=70;d.stats[c]=aq-1;b5(c,aq,aq-1);return true end
v.p[c]=0
end
return false
end
function s.step(c)local d=a.person
local av=G.age(d)
local j=(12-d.stats[c])*0.9
if c<=3 then j=j*(av<30 and 1.2 or av<45 and 1 or av<60 and 0.65 or 0.4)end
if(d.illness or 0)>0 or d.inj then j=j*0.4 end
return z(1,V(j))end
local bx={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function s.train(c)local d=a.person
if v.t==C()then a.err=b(false,'Enough for today: one grows while asleep.');return false end
if d.inj and c<=3 then a.err=b(false,'Heal the injury first.');return false end
if d.energy<bx[c][3]+10 then a.err=b(false,'No strength. Get some sleep.');return false end
if d.stats[c]>=s.cap(c)then a.err=b(false,'This is your ceiling. From here one only keeps in shape.');v.d[c]=C()end
if not a.Week.spend(60)then return false end
return y.tx(function()v.t=C();d.energy=d.energy-bx[c][3]local j=s.step(c)if c==4 then v.bk=v.bk+1 end
if c<=2 then d.satiety=z(0,d.satiety-5)end
s.xp(3);s.said=T(bx[c][2])..(s.grow(c,j)and' '..G.statNames()[c]..b(false,' is up!')or'')
return true
end)end
function s.read(j)v.bk=v.bk+(j or 1)end
function s.knows()local d=a.person
local j=z(s.s(4)*10+(s.has('trade')and 15 or 0),s.s(4)*6+Y(40,v.bk*2),G.craftLevel(d,9)*2+30,G.craftLevel(d,11)*2+30)return j>=70 and z(5,45-V((j-70)*0.8))or nil
end
function s.guess(j,dG)local E=s.knows()if not E then return nil end
local bo=j*(100+(a.roll(dG or 1,977,2*E+1)-E-1)/2)/100
local w=bo>=400 and 50 or bo>=80 and 10 or bo>=20 and 5 or 1
return z(1,V(bo*(100-E/2)/100/w)*w),z(2,V(bo*(100+E/2)/100/w)*w)
end
function s.birthday(d)local av=d.age or G.age(d);a3()local function X(c,bk,df)if av>=bk and(av-bk)%df==0 then
if C()-(v.d[c]or 0)<60 and U(2)==1 then a.log(b(false,'The years'),G.statNames()[c]..b(false,': the years gave way to exercise.'));return end
if d.stats[c]>2 then local aq=d.stats[c];d.stats[c]=aq-1;b5(c,aq,aq-1)end
end
end
X(1,46,4);X(2,48,4);X(3,50,5);X(6,58,6);X(4,74,6)end
local function aO(d)if not d.alive or not d.stats then return end
a3()if(d.illness or 0)>=2 then s.sink(1,12);s.sink(2,18)end
for r,E in ipairs(d.ail or{})do if(E.s or 1)>=2 then s.sink(2,6);s.sink(1,4);break end end
if d.satiety<12 then s.sink(1,8)end
for c=1,6 do if d.stats[c]>a3()[c]and C()-(v.d[c]or 0)>(c<=3 and 70 or 180)then s.sink(c,c<=3 and 5 or 2)end end
end
local cZ={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function de(n)local d=a.person
local bU=G.statNames()for c=1,6 do
a.card(8,n,464,70)a.bold(18,n+5,bU[c]..' '..d.stats[c],190,19)a.text(206,n+7,d.stats[c]>=s.cap(c)and b(false,'the ceiling')or b(false,'ceiling ')..s.cap(c),90,16)a.text(300,n+7,T(bx[c][1]),166,15,true)
a.box(18,n+32,270,12);a.ink(20,n+34,I(266*L(v.p[c],0,100)/100),8)a.text(18,n+48,T(cZ[c]),272,14)a.btn(300,n+28,166,39,d.stats[c]>=s.cap(c)and b(false,'Keep fit')or'+'..s.step(c)..'%',function()s.train(c)end)n=n+72
end
a.wrap(s.said or b(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),n+2,444,20,2)
end
local function da(n)local d,bU=a.person,G.statNames()local o,O=a.pager(610,#bK,6)for c=o,O do
local f=bK[c];local bY=v.k[f[1]]a.card(8,n,464,62,function()s.learn(f)end)if bY then a.box(11,n+3,458,56);a.box(12,n+4,456,54)end
a.bold(20,n+7,(bY and'● 'or'○ ')..T(f[4]),270,20)
a.text(296,n+9,bY and b(false,'learned')or bU[f[2]]..' '..d.stats[f[2]]..'/'..f[3],168,16)a.text(20,n+35,T(f[5]),440,16)n=n+66
end
end
local function c4()local d=a.person;local dq,W,bW,bP=s.level()a.header(b(false,'Development'),s.nick()..b(false,' · level ')..dq..b(false,' · experience ')..W..b(false,' of ')..bW)
a.box(16,72,448,14);a.ink(18,74,I(444*Y(W,bW)/bW),10)a.wrap(b(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..bP..'.',94,444,21,2)
a.tabs({b(false,'Training'),bP>0 and b(false,'Skills: ')..'+'..bP or b(false,'Skills')})if a.filter==1 then de(208)else da(208)end
a.bottom(a.back)end
y.reg('odds',{reset=function()v=bz();s.said=nil end,week_end=aO,
extra=function()return v end,setExtra=function(W)v=bz();for c,t in pairs(W or{})do v[c]=t end end,deal_cards=function(bf)bf[#bf+1]={b(false,'Development: level ')..s.level()..(v.f>0 and b(false,' · a new skill!')or''),function()s.said=nil;a.open('train',v.f>0 and 2 or 1)end}end,
screens={train=c4},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,_,aC,G,S,K=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not K then return end
local U,cE=K.dice,K.say
local h={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=h
local cQ={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local cO={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function T(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
function h.kidAge(c)return I((C()-c.b)/365)end
local function a2(W)return a.year-W.by end
local function b4(Q,aD)local N=Q:match('%S+$')or''if a.ru then
local ae=N:gsub('а$','')
if ae:match('ов$')or ae:match('ев$')or ae:match('ёв$')or ae:match('ин$')then N=aD and ae..'а'or ae end
local ch=N:match('^(.*)ский$')or N:match('^(.*)ская$')if ch then N=ch..(aD and'ская'or'ский')end
end
return N
end
h.surname=b4
local function bC()local d=a.person;return d.housing~='none'and d.homeCid==x.S(a.hero)and x.S(a.hero)or nil end
function h.together()return h.p and h.p.st>=2 and h.p.cid==x.S(a.hero)end
local function bv()local M={};for r,c in ipairs(h.kids)do if not c.away then M[#M+1]=c end end;return M end
h.atHome=bv
K.ext.love=function(r,t)if h.p then h.p.love=L(h.p.love+t,0,100);return b(false,'Closeness ')..(t>0 and'+'or'')..t..'.'end end
K.ext.bond=function(r,t,o)local c=h.kids[o.k or 0];if c then c.bond=L(c.bond+t,0,100);return c.n..b(false,': closeness ')..(t>0 and'+'or'')..t..'.'end end
K.ext.kidcraft=function(r,t,o)local c=h.kids[o.k or 0];if c then c.craft=t end end
K.ext.kidedu=function(r,t,o)local c=h.kids[o.k or 0];if c then c.edu=z(c.edu or 1,t)end end
K.ext.away=function(r,r,o)local c=h.kids[o.k or 0];if c then c.away=true end end
function h.canCourt(ao)local d=a.person
return not h.p and ao.trust>=45 and G.age(d)>=18 and math.abs(ao.age-G.age(d))<=20
end
function h.court(ao)local d=a.person
if not h.canCourt(ao)then return false end
if d.cash<4 then a.err=b(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return y.tx(function()d.cash=d.cash-4
local ah=U(100)<=20+ao.trust/2+(d.stats[5]or 5)*4-(G.trait(d,'scar')and 8 or 0)if not ah then
K.ext.tr(d,-4,{n=ao.name})a.Social.lastLine=cE({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=ao.name})
d.mood=L((d.mood or 60)-6,0,100)return true
end
h.p={n=ao.name,f=ao.fem,cid=ao.cid,by=a.year-ao.age,role=ao.role,craft=ao.craftId,love=35,st=1,seen=C()}a.log(b(false,'Family'),ao.name..b(false,': first date.'))K.push('love_first',{n=ao.name:match('^%S+')or ao.name,f=ao.fem,c=ao.cid})
a.screen='scene'return true
end)end
local function bS(dE)local f=h.p
if not f then return end
local j=f.n
h.p,h.due,h.want=nil,nil,false
for r,u in ipairs(aC.contacts)do if u.name==j then u.trust=Y(u.trust or 14,25)end end
a.log(b(false,'Family'),j..': '..dE)
end
local function cg(aD,a_,Q)local J,B=a.day,a.current()local c={n=Q,f=aD,b=C()-a_*365,by=a.year-a_,m=B,d=Y(J,28),bond=a_>0 and 35 or 60,done=a_,edu=1}h.kids[#h.kids+1]=c
h.due,h.want=nil,false
a.log(b(false,'Family'),b(false,'The family now has ')..Q..'.')
return#h.kids
end
local function cA(aD,i)return T((aD and cO or cQ)[(i-1)%8+1])end
local function cu(aD,bk)for i=0,7 do
local j,b7=cA(aD,bk+i),false
for r,c in ipairs(h.kids)do b7=b7 or c.n==j end
if not b7 then return j end
end
return cA(aD,bk)
end
local function dN()return{{{false,'A feast for the whole street · $40'},function(d,o)if d.cash<40 then a.err=b(false,'You need $40.');return false end
h.p.st=3
for r,u in ipairs(aC.contacts)do if u.cid==x.S(a.hero)then u.trust=L((u.trust or 14)+6,0,100)end end
return K.fx(d,{cash=-40,mood=25,stress=-20,fame=10,love=18},o)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(d,o)if d.cash<5 then a.err=b(false,'You need $5.');return false end
h.p.st=3
return K.fx(d,{cash=-5,mood=18,stress=-12,love=14},o)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
K.add({love_first={must=true,t={false,'An evening for two'},x={false,'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
o={{{false,'Walk to the door'},{love=8,mood=14,stress=-10},{false,'"See you tomorrow," you both said. It was tomorrow already.'}},{{false,'Tell everything about yourself'},{love=12,stress=-6},{false,'{n} listens without looking away. The hardest part turned out to be the easiest.'}},
{{false,'Make {him|her} laugh'},{love=10,mood=16},{false,'The watchman shook his stick at you. You ran like children.'}}}},wedding={must=true,t={false,'The wedding'},x={false,'{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'},o=dN},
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
o={{{false,'Ask {him|her} to stay'},function(d,o)if h.p and U(100)<=40+(d.stats[5]or 5)*4 then h.p.love=32;h.p.seen=C();return b(false,'The suitcase went back on the wardrobe. It is the last time, and you both know it.')end
bS(b(false,'you are no longer together.'));d.mood=z(0,(d.mood or 50)-25);d.stress=L((d.stress or 0)+18,0,100)return b(false,'The door closed quietly. That is how it closes when the matter is settled.')end},
{{false,'Help to carry the suitcase'},function(d,o)bS(b(false,'you parted kindly.'));d.mood=z(0,(d.mood or 50)-15)return b(false,'At the station you talked about the weather. The train was on time.')end}}},
expecting={must=true,t={false,'There will be more of us'},x={false,'{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
o={{{false,'Hug and dance in the kitchen'},{love=14,mood=22,stress=-8},{false,'The neighbours below knocked. You knocked back.'}},{{false,'Start building a cradle'},{love=10,energy=-12,craft={4,4}},{false,'The cradle rocks slightly sideways. But it is solid.'}},
{{false,'Admit that you are scared'},{love=12,stress=-6},{false,'"Me too," says {n}. Being afraid is easier together.'}}}},born={must=true,t={false,'A name'},x={false,'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
o=function(r,o)local M={}for i=0,1 do
local j=cu(o.f,(o.i or 1)+i*3)M[#M+1]={{j,j},function(d)cg(o.f,0,j);d.mood=L((d.mood or 60)+25,0,100);if h.p then h.p.love=L(h.p.love+10,0,100)end;return b(false,'Now there is ')..j..b(false,' in the house. Nobody will sleep for a year.')end}
end
return M
end},adopt={must=true,t={false,'The orphanage'},quiet=true,x={false,'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
o={{{false,'Hand over a tool and wait'},function(d,o)if d.cash<25 then a.err=b(false,'You need $25 for papers and clothes.');return false end
d.cash=d.cash-25
local i=cg(o.f,o.m,o.n);h.kids[i].craft=6
d.mood=L((d.mood or 60)+18,0,100)return cE({false,'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'},o)end},
{{false,'Leave: you are not ready'},{stress=5},{false,'The engine hit the floor behind you. You did not look back.'}}}},k1={t={false,'The first step'},x={false,'{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
o={{{false,'Catch {him|her}'},{bond=8,mood=12},{false,'Four steps and your hands. Then twenty more times.'}},{{false,'Let {him|her} get there alone'},{bond=5,mood=12},{false,'{n} reached the window and slapped it: mine.'}}}},
k3={t={false,'A cough at night'},x={false,'{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
o={{{false,'Run for the doctor · $10'},{cash=-10,bond=8,energy=-14},{false,'The doctor came in a coat over pyjamas. In time.'}},{{false,'Give medicine from the bag'},function(d,o)if(d.meds or 0)<1 then a.err=b(false,'You have no medicine.');return false end;d.meds=d.meds-1;return K.fx(d,{bond=8,stress=6},o)end,{false,'By dawn {n} asked about breakfast. The best question in the world.'}},{{false,'Give tea and stay awake'},{energy=-30,stress=14,bond=10},{false,'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'}}}},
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
o={{{false,'Study further · $45'},{cash=-45,bond=10,kidedu=3},{false,'Letters from college come on Wednesdays. Each asks for jam.'}},{{false,'Teach your own craft'},function(d,o)
local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
local c=h.kids[o.k or 0];if c then c.craft,c.lv=ax,z(12,I(au*0.5))end
return K.fx(d,{bond=12,energy=-8},o)end,{false,'The first piece came out crooked. You put it where everyone can see it.'}},
{{false,'"Listen to yourself"'},{bond=8,kidcraft=15},{false,'{n} was silent for a week and then said: "I will write for a newspaper."'}}}},k18={t={false,'A suitcase by the door'},x={false,'{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
o={{{false,'Give $30 for the road'},{cash=-30,bond=14,away=1,mood=-4},{false,'The train left. You kept waving for a long time, by then only at the signal.'}},{{false,'Hug and let go'},{bond=8,away=1,mood=-6},{false,'At home you can hear the clock now.'}},{{false,'Ask {him|her} to stay near'},{bond=-2,mood=4},{false,'{n} stayed. The suitcase is under the bed, still packed.'}}}},
k_letter={t={false,'A letter from {n}'},x={false,'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
o={{{false,'Write a long answer'},{bond=8,stress=-8},{false,'You meant to write three lines. It came to six pages.'}},{{false,'Send $10'},{cash=-10,bond=7},{false,'A month later the money came back: "Buy yourself a coat."'}},{{false,'Invite {him|her}'},{bond=10,mood=14,energy=-5},{false,'{n} came for two days and mended everything that creaked.'}}}},
k_help={t={false,'Help from the children'},x={false,'{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},o={{{false,'Accept'},{cash=24,bond=4,mood=8},{false,'Accepting turned out harder than giving.'}},{{false,'Take just enough for tea'},{cash=4,bond=9,mood=10},{false,'You drank tea until midnight.'}}}},
kin_ill={t={false,'A telegram from home'},x={false,'"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},o={{{false,'Send $20 for a doctor'},function(d,o)if d.cash<20 then a.err=b(false,'You need $20.');return false end;d.cash=d.cash-20;h.cure(o.n,92);d.mood=L((d.mood or 60)+4,0,100)end,{false,'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'}},
{{false,'Send medicine'},function(d,o)if(d.meds or 0)<1 then a.err=b(false,'You have no medicine.');return false end;d.meds=d.meds-1;h.cure(o.n,80)end,{false,'The parcel took four days. You counted each one.'}},
{{false,'Write that you will come later'},function(d,o)h.cure(o.n,55);d.stress=L((d.stress or 0)+10,0,100)end,{false,'"Later" is a good word. Only a long one.'}}}},kin_parcel={t={false,'A parcel from home'},x={false,'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
o={{{false,'Put the socks on at once'},{rations=2,mood=14,stress=-8},{false,'One is longer than the other. Nothing is warmer.'}},{{false,'Send back $8 and a letter'},{rations=2,cash=-8,mood=16,stress=-10},{false,'{n} hid the money and read the letter to the neighbours.'}}}},
kin_help={t={false,'The roof at home leaks'},x={false,'{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
o={{{false,'Send $12 for the roof'},{cash=-12,mood=10},{false,'The basin now holds flowers.'}},{{false,'Ask the neighbours to help'},{energy=-5,stress=3},{false,'They mended it for one evening and one dinner. You will hear about that dinner.'}}}},
kin_dead={must=true,t={false,'A black border'},x={false,'{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
o={{{false,'Go to say goodbye · $10'},{cash=-10,stress=6,mood=-14,energy=-10},{false,'More people stood at the grave than you expected. Each told a story.'}},{{false,'Light a candle here'},{mood=-16,stress=4},{false,'The candle burned steadily to the end.'}}}},
kin_house={must=true,t={false,'The key to the house'},quiet=true,x={false,'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
o={{{false,'Keep the house'},function(d,o)S.addProp(o.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{false,'There are marks of your height on the door frame. The last is from age twelve.'}},{{false,'Sell it'},function(d)d.cash=d.cash+120;d.mood=z(0,(d.mood or 60)-8);return'+$120'end,{false,'The buyer promised not to cut down the apple tree.'}}}},
})function h.cure(j,c3)for r,c in ipairs(h.kin)do if c.n==j then c.sick=U(100)>c3 and C()+20+U(30)or nil end end
end
function h.weekCost()local u=0
for r,c in ipairs(bv())do local o=h.kidAge(c);u=u+(o<7 and 2 or o<16 and 3 or 1)end
return u
end
function h.weekIncome()
local f=h.p
if not f or f.st<2 then return 0 end
local cl=false
for r,c in ipairs(bv())do if h.kidAge(c)<3 then cl=true end end
local dM=_.meanWeeklyWage(x.Cities()[f.cid])or 20
return cl and 0 or z(1,V(dM*0.2))end
local cU={1,3,5,7,9,11,13,15,18}
local cV={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function aO(d,af)if not d.alive then return end
local f=h.p
local a5,cx=h.weekCost(),h.weekIncome()d.cash=d.cash+cx
local bZ=Y(d.cash,a5);d.cash=d.cash-bZ
if af then af.family=(af.family or 0)+cx-bZ end
if bZ<a5 then
for r,c in ipairs(bv())do c.bond=z(0,c.bond-3)end
if f then f.love=z(0,f.love-3)end
d.stress=L((d.stress or 0)+6,0,100)if af then af.note=b(false,'There was not enough for the children\'s food and shoes.')end
end
if f then
local cw=C()-(f.seen or 0)local ck=f.cid~=x.S(a.hero)if cw>21 or(ck and cw>10)then f.love=z(0,f.love-(ck and 3 or 2))elseif f.st>=2 and f.love<90 then f.love=f.love+1 end
if f.love<=12 and K.push('leaving',{n=f.n:match('^%S+')or f.n,f=f.f,c=f.cid})then return end
if f.st==2 and f.love>=75 and not f.asked and h.together()and K.push('wedding',{n=f.n:match('^%S+')or f.n,f=f.f})then f.asked=C();return end
if f.asked and C()-f.asked>120 then f.asked=nil end
end
if h.due and C()>=h.due and(not f or h.together())then
h.due=nil
if K.push('born',{f=U(2)==1,i=U(8)})then return end
h.due=C()end
for i,c in ipairs(h.kids)do
local o=h.kidAge(c)for r,H in ipairs(cU)do
if o>=H and c.done<H and not c.away then
c.done=H
if o<=H+1 and K.push('k'..H,{n=c.n,f=c.f,k=i})then return end
end
end
end
if C()<h.gap then return end
local aa={}if h.together()then for r,N in ipairs(cV)do aa[#aa+1]={N,{n=f.n:match('^%S+')or f.n,f=f.f}}end end
for i,c in ipairs(h.kids)do
if c.away and h.kidAge(c)>=18 then aa[#aa+1]={(c.bond>=60 and d.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=i}}end
end
for r,c in ipairs(h.kin)do
if not c.sick then
local X=a2(c)>=62
aa[#aa+1]={X and U(2)==1 and'kin_ill'or U(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=d.home}}end
end
if#aa>0 and U(3)==1 then
local E=aa[U(#aa)]if E[1]~=h.last and K.push(E[1],E[2])then h.last=E[1];h.gap=C()+26+U(24)end
end
end
local function du(d)local f=h.p
if f and h.want and not h.due and h.together()and f.love>=50 and(f.f and true or false)~=(d.sex==2)then
if z(f.f and a2(f)or 0,d.sex==2 and G.age(d)or 0)<45 and U(4)==1 then
h.due=C()+250+U(25);h.want=false
K.push('expecting',{n=f.n:match('^%S+')or f.n,f=f.f})end
end
for i=#h.kin,1,-1 do
local c=h.kin[i]local o=a2(c)if(c.sick and C()>=c.sick)or(o>=70 and U(1000)<=(o-66)*2)then
if not K.push('kin_dead',{n=c.n,f=c.f,c=d.home})then break end
table.remove(h.kin,i)
if#h.kin==0 then
d.noKin=true
K.push('kin_house',{c=d.home})S.syncHousing()end
break
end
end
end
function h.heirs()local M={}for i,c in ipairs(h.kids)do if h.kidAge(c)>=1 then M[#M+1]=i end end
table.sort(M,function(o,O)return h.kids[o].b<h.kids[O].b end)
return M
end
function h.continueAs(i)local X,c=a.person,h.kids[i]if not X or X.alive or not c then return false end
return y.tx(function()local bF=z(0,16*365+4-(C()-c.b))local a_=I(bF/365)if bF>0 then
local dO=a.year
local J,B,n=a.future(bF)
a.day=J;a.date(B);a.year=n;a.elapsed=C()+bF
for dP=dO+1,n do y.emit('year_end',dP)end
end
local av=h.kidAge(c)local N={}for as=1,6 do N[as]=L(I(((X.stats or{})[as]or 5)/2+2.5)+U(3)-2,2,9)end
local co={}if c.craft then co[c.craft]=c.lv or 14 end
local d={name=c.n..' '..b4(X.name,c.f),sex=c.f and 2 or 1,age=av,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=N,home=X.homeCid and X.homeCid>0 and X.homeCid or X.home,startCid=x.S(a.hero)or X.home,familyTier=X.cash>=400 and 3 or X.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=z(6,I(X.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=z(1,X.bagType or 1),tent=X.tent,skills={work=10,nav=10,drive=0,count=N[4]*4},crafts=co,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local aK,dg,c1,cp=S.ownedHome,S.flats,S.bag,a.Under and a.Under.deadNpcs
for r,j in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local B=y.mods[j]if B then
if B.reset then B.reset()elseif B.unpack then B.unpack(nil)end
if B.setExtra then B.setExtra({})end
end
end
S.ownedHome,S.flats,S.bag=aK,dg,c1
if cp then a.Under.deadNpcs=cp end
for r,u in ipairs(aC.contacts)do u.trust=z(12,I((u.trust or 14)*0.5))end
local aT,f={},h.p
if f and a.year-f.by<80 then aT[1]={n=f.n,f=f.f,by=f.by};d.noKin=false;d.home=f.cid end
for as,g in ipairs(h.kids)do
if as~=i then local u=aC.addContact(g.n..' '..b4(X.name,g.f),g.f and b(false,'sister')or b(false,'brother'),d.home,0);u.trust=L(40+I(g.bond/3),40,80)end
end
local dj=h.gen+1
h.p,h.kids,h.kin,h.due,h.want,h.gap,h.gen=nil,{},aT,nil,false,C()+30,dj
K.q={}a.person=d
local H=d.home
if x.Cities()[H]and not x.Cities()[H].ghost then a.hero=x.cityHex(H)end
d.start=a.hero;d.startCid=x.S(a.hero)or H
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
x.updateRoutes()S.syncHousing()if a.Past then
a.Past.before={{c.by,b(false,'Parent: ')..X.name..b(false,'. Childhood was spent in this very house.')},{a.year,b(false,'Inheritance: ')..a.dollars(d.cash)..b(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b(false,'Independent life begins after a parent: ')..X.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(d.startCid,6)end
a.log(b(false,'A new generation'),d.name..b(false,', ')..av..b(false,' y. Life goes on.')..(a_>0 and b(false,' Years passed: ')..a_..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',d.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local cX={{false,'dating'},{false,'living together'},{false,'married'}}local function dA(d,f)local ab=x.S(a.hero)==f.cid
local br={}local function A(p,aE)br[#br+1]={p,aE}end
A(b(false,'Evening together · 2 h, $3'),function()if not ab then a.err=f.n..b(false,' lives in ')..x.title(x.Cities()[f.cid])..'.';return end
if f.day==C()then a.err=b(false,'You have already spent this evening together.');return end
if d.cash<3 then a.err=b(false,'You need $3.');return end
if not a.Week.spend(120)then return end
y.tx(function()d.cash=d.cash-3;f.day,f.seen=C(),C();f.love=L(f.love+5,0,100);d.mood=L((d.mood or 60)+8,0,100);d.stress=z(0,(d.stress or 0)-10)end)
a.err=b(false,'A good evening. Closeness +5.')end)A(ab and b(false,'A present · $8, once a week')or b(false,'A letter and a present · $8'),function()if(f.gift or-9)>C()-7 then a.err=b(false,'There was a present this week already.');return end
if d.cash<8 then a.err=b(false,'You need $8.');return end
y.tx(function()d.cash=d.cash-8;f.gift,f.seen=C(),C();f.love=L(f.love+8,0,100)end)a.err=b(false,'Closeness +8.')end)if f.st==1 then
A(b(false,'Live together'),function()
if not ab or not bC()then a.err=b(false,'You need a home in the same town.');return end
if d.housing=='rent'and S.lease and S.lease.kind=='dorm'then a.err=b(false,'A dormitory does not take couples.');return end
if f.love<60 then a.err=b(false,'Too early: closeness 60 is needed.');return end
y.tx(function()f.st=2;f.love=L(f.love+6,0,100);a.log(b(false,'Family'),f.n..b(false,': we live together now.'))end)end)
else
if not ab and bC()then
A(b(false,'Ask to move here'),function()if f.love<50 then a.err=b(false,'Closeness 50 is needed.');return end
if d.cash<15 then a.err=b(false,'Moving costs $15.');return end
y.tx(function()d.cash=d.cash-15;f.cid=x.S(a.hero);f.love=f.love-5;f.seen=C();a.log(b(false,'Family'),b(false,'The family moved to ')..x.title(x.Cities()[f.cid])..'.')end)end)end
if(f.f and true or false)~=(d.sex==2)then
A(h.due and b(false,'Expecting a child')or h.want and b(false,'Want a child: yes')or b(false,'Want a child: no'),function()if h.due then a.err=b(false,'Weeks left: ')..z(1,I((h.due-C())/7));return end
y.tx(function()h.want=not h.want end)end)end
end
A(b(false,'Part'),function()a.confirm(b(false,'Part?'),b(false,'This cannot be undone. The children stay with you.'),function()y.tx(function()bS(b(false,'you parted.'))end);a.screen='family'end,b(false,'Part'))
end)return br
end
local function c5()local d=a.person
a.header(b(false,'Family'),h.gen>1 and b(false,'generation ')..h.gen or nil)local n,f=72,h.p
if f then
a.card(8,n,88,94);a.Face.who(11,n+5,0.8,{name=f.n,fem=f.f or false,age=a2(f),cid=f.cid},f.love>=70 and 1 or f.love<30 and 2 or nil)
a.bold(106,n+4,f.n..', '..a2(f),360,22)a.text(106,n+34,T(cX[f.st]),360,17)a.text(106,n+60,b(false,'Closeness ')..f.love,130,17);a.box(240,n+64,226,12);a.ink(242,n+66,I(222*L(f.love,0,100)/100),8)n=n+102
for r,w in ipairs(dA(d,f))do a.btn(8,n,464,48,w[1],w[2]);n=n+54 end
else
n=a.wrap(b(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),n,444,24)+8
end
a.line(14,n+2,466,n+2);n=n+10
local j=#h.kids
local b_=z(1,I((570-n)/56))local o,O=a.pager(650,j,Y(b_,5))for i=o,O do
local c=h.kids[i]a.card(8,n,464,50,function()h.sel=i;a.screen='kid'end)a.Face.draw(12,n+2,0.41,a.Face.kid(c),h.kidAge(c))a.bold(62,n+13,c.n..', '..h.kidAge(c),146,20)
a.text(210,n+15,c.away and b(false,'lives apart')or b(false,'at home'),130,16)a.box(346,n+18,90,12);a.ink(348,n+20,I(86*c.bond/100),8)a.bold(446,n+8,'›',22,28)n=n+56
end
local aT={}for r,c in ipairs(h.kin)do aT[#aT+1]=c.n..' ('..a2(c)..')'end
if j==0 then n=a.wrap(#aT>0 and b(false,'Parents: ')..table.concat(aT,', ')..'.'or b(false,'Your parents are gone.'),n,444,22)+4 end
local p=x.city(a.hero)if p and(p.class or 1)>=2 and j<5 and(bC()and(d.housing=='own'or(f and f.st>=2)))then
a.btn(8,Y(n,592),464,50,b(false,'Adopt a child'),function()if h.adoptDay and C()-h.adoptDay<30 then a.err=b(false,'The orphanage sees you once a month.');return end
local k=U(2)==1
y.tx(function()h.adoptDay=C();K.push('adopt',{n=cu(k,U(8)),f=k,m=3+U(6)})end)
if K.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cb={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function c8()local d,c=a.person,h.kids[h.sel]
if not c then a.screen='family';return end
local o=h.kidAge(c)a.header(c.n..', '..o,(c.f and b(false,'born ')or b(false,'born '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),o,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,b(false,'Closeness ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,I(326*L(c.bond,0,100)/100),8)local n=a.wrapAt((o<7 and b(false,'For now the lessons are a spoon, stairs and words.')or b(false,'Education: ')..T(cb[c.edu or 1])..'.')
..(c.craft and' '..b(false,'Drawn to a trade: ')..G.craftName(c.craft)..'.'or'')..b(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
n=z(n,212)if c.away then
a.btn(8,n,464,62,b(false,'Write a letter · 30 min'),function()if(c.day or-9)>C()-7 then a.err=b(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
y.tx(function()c.day=C();c.bond=L(c.bond+4,0,100)end)
a.err=b(false,'Closeness +4.')end)else
local function cN(bp,ct,aE)return function()if not bC()then a.err=b(false,'The children are at home and you are away.');return end
if c.day==C()then a.err=b(false,'Enough for today: bedtime.');return end
if d.energy<ct+5 then a.err=b(false,'Not enough energy.');return end
if not a.Week.spend(bp)then return end
y.tx(function()c.day=C();d.energy=d.energy-ct;aE()end)end
end
a.btn(8,n,464,62,o<10 and b(false,'Play · 1 h')or b(false,'Walk and talk · 1 h'),cN(60,4,function()c.bond=L(c.bond+4,0,100);d.stress=z(0,(d.stress or 0)-8);d.mood=L((d.mood or 60)+6,0,100);a.err=b(false,'Closeness +4, stress -8.')end))
if o>=8 then
a.btn(8,n+70,464,62,b(false,'Teach your craft · 2 h'),cN(120,10,function()local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
if c.craft~=ax then c.craft,c.lv=ax,0 end
c.lv=Y(z(5,I(au*0.7)),(c.lv or 0)+1);c.bond=L(c.bond+2,0,100)
a.err=G.craftName(ax)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function c6()local d=a.person
if not d or d.alive then a.screen='place';return end
a.header(b(false,'Who goes on'))local n=a.wrap(b(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for j,i in ipairs(h.heirs())do
if j<=5 then
local c=h.kids[i]a.card(8,n,464,70,function()h.continueAs(i)end)a.bold(20,n+9,c.n..', '..h.kidAge(c),400,22)a.text(20,n+40,T(cb[c.edu or 1])..(c.craft and' · '..G.craftName(c.craft)or'')..b(false,' · closeness ')..c.bond,410,17)
a.bold(446,n+18,'›',22,28)n=n+78
end
end
a.btn(8,706,464,58,b(false,'Back'),a.go('bio_end'))end
local function aG()h.p,h.kids,h.kin,h.want,h.due,h.gap,h.gen,h.sel,h.last,h.adoptDay,h.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function h.begin(d)aG()K.rng=1+(a.seed*7+11)%99991
if d.noKin then return end
local av=G.age(d)for i,k in ipairs({true,false})do
local o=av+19+U(14)if o<78 and not(d.noDad and not k)then h.kin[#h.kin+1]={n=k and b(false,'Mother')or b(false,'Father'),f=k,by=a.year-o}end
end
end
y.reg('family',{reset=aG,week_end=aO,day_step=function(d)local B=a.current()if h.mon~=B then if h.mon then du(d)end;h.mon=B end
end,extra=function()return{p=h.p,k=h.kids,o=h.kin,w=h.want,d=h.due,g=h.gap,n=h.gen,l=h.last,a=h.adoptDay,m=h.mon}end,
setExtra=function(W)aG()h.p,h.kids,h.kin,h.want,h.due=W.p,W.k or{},W.o or{},W.w or false,W.d
h.gap,h.gen,h.last,h.adoptDay,h.mon=W.g or(a.elapsed or 0)+20,W.n or 1,W.l,W.a,W.m
if not W.o and a.person and(a.elapsed or 0)>0 then h.begin(a.person)end
end,deal_cards=function(bf)local f,j=h.p,#bv()bf[#bf+1]={b(false,'Family: ')..(f and f.n..(j>0 and b(false,', children at home: ')..j or'')or j>0 and b(false,'children at home: ')..j or#h.kin>0 and b(false,'parents')or b(false,'nobody yet')),a.go('family')}
end,screens={family=c5,kid=c8,heir=c6},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,G,S,cY,K=a.World,a.Hero,a.Items,a.Store,a.Scene
if not K then return end
local U=K.dice
local function T(t)return b(t[1],t[2])end
local q={gap=30,mon=nil,workDay=-1,free=300}a.Home=q
local bL={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}q.UP=bL
local bI,cc,cR=12,6,4
q.MAX_ROOMS=bI
local ce={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}q.ROOMS=ce
local bb={}for r,w in ipairs(ce)do bb[w[1]]=w end
function q.roomName(c)return c=='empty'and b(false,'Empty room')or T(bb[c][2])end
function q.total(m)local j=0;for r,k in ipairs(q.rooms(m))do j=j+#k end;return j end
function q.count(m,at)local j=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if c==at then j=j+1 end end end;return j end
function q.shape(m)local p={};for c,k in ipairs(q.rooms(m))do p[c]=#k end;return p end
local function cG(m)local w,ag=m.r,m.up
for r,c in ipairs({'bath','garage'})do
if ag[c]then
ag[c]=nil
local j,H=0,nil
for r,k in ipairs(w)do j=j+#k end
for u,t in ipairs(w[1])do if t=='empty'then H=u end end
if not H and j<bI and#w[1]<cc then H=#w[1]+1 end
if not H then for r,dB in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for u,t in ipairs(w[1])do if t==dB then H=H or u end end end end
if H then w[1][H]=c end
end
end
end
function q.rooms(m,b3)if m.r then if m.up and(m.up.bath or m.up.garage)then cG(m)end;return m.r end
local bH=a.Market
b3=b3 or m.tp and bH and bH.HOMES[m.tp]and bH.HOMES[m.tp][8][1]or{2,1}local aA,w={},{}for k,j in ipairs(b3)do w[k]={};for u=1,j do w[k][u]='empty';aA[#aA+1]={k,u}end end
local ag=m.up or{}local function bj(at)for r,cJ in ipairs({'empty','living','kitchen','bed'})do
if cJ=='bed'and at=='rent'then return end
for r,d in ipairs(aA)do if w[d[1]][d[2]]==cJ then w[d[1]][d[2]]=at;return end end
end
end
if#aA>1 then w[#w][#w[#w]]='bed';bj('kitchen');if#aA>2 then bj('living')end else w[1][1]='bed'end
for r,c in ipairs({'work','books','nursery','lodger'})do if ag[c]then bj(c=='lodger'and'rent'or c);ag[c]=nil end end
if ag.beds then for r,d in ipairs(aA)do w[d[1]][d[2]]='dorm'end;ag.beds=nil end
if m.mode=='beds'then m.mode='rooms'end
m.r=w
if m.up and(m.up.bath or m.up.garage)then cG(m)end
return w
end
local aQ={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function q.ownRooms(m)local j=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then j=j+1 end end end;return j end
function q.roomIncome(m,p)if not p or p.ghost then return 0 end
local ag,P=m.up or{},{}
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do
if aQ[c]then
local t=aQ[c]if c=='shop'then t=t*(0.6+0.2*(p.class or 1))elseif c=='plant'then t=t*(ag.power and 1.2 or 0.8)else t=t*(ag.furn and 1.2 or 1)end
P[#P+1]=t
end
end end
table.sort(P,function(o,O)return o>O end)
local aM=0
for c,t in ipairs(P)do aM=aM+t*(c>6 and 0.7 or 1)end
if aM==0 then return 0 end
return z(1,V((S.weeklyRoomRent(p)or 6)*aM*(0.5+0.06*m.cond)*(1+(ag.pipes and 0.12 or 0)+(ag.power and 0.08 or 0)+(ag.stove and 0.05 or 0))))end
local function b2(m,ai)
local d=a.person
if m.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if d.cash<ai then a.err=b(false,'You are short of ')..a.dollars(ai-d.cash)..'.';return false end
return true
end
function q.setRoom(m,k,u,at)local R,J=q.rooms(m)[k],bb[at]if not R or not R[u]or not J or R[u]==at then return false end
if J[7]and not a.Market.hasYard(m)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if J[6]and a.year<J[6]then a.err=b(false,'Not invented yet. Wait until ')..J[6]..b(false,'.');return false end
if J[5]and k>1 then a.err=b(false,'Only on the ground floor.');return false end
if aQ[at]and not aQ[R[u]]and not m.tenant and m==q.here()and q.ownRooms(m)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not b2(m,J[3])then return false end
return y.tx(function()
local d=a.person
d.cash=d.cash-J[3];R[u]=at
d.mood=L((d.mood or 60)+3,0,100)return true
end)end
function q.allLet(m,at)local j=0
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then j=j+1 end end end
local ai=j*bb[at][3]return j,ai,function()
if not b2(m,ai)then return false end
return y.tx(function()a.person.cash=a.person.cash-ai
for r,k in ipairs(m.r)do for u,c in ipairs(k)do if not aQ[c]then k[u]=at end end end
return true
end)end
end
function q.canAdd(m,k)local w=q.rooms(m)if not a.Market.hasYard(m)or q.total(m)>=bI then return false end
if k==#w+1 then return k<=cR end
return w[k]~=nil and#w[k]<(k==1 and cc or#w[k-1])end
function q.addCost(e,k)return z(16,V((S.homePrice(x.Cities()[e])or 300)*(k>1 and 0.19 or 0.22)))end
function q.addRoom(m,e,k)local ai=q.addCost(e,k)
if not q.canAdd(m,k)or not b2(m,ai)then return false end
return y.tx(function()a.person.cash=a.person.cash-ai
local w=q.rooms(m)w[k]=w[k]or{}w[k][#w[k]+1]='empty'm.f=(m.f or 1)+0.18
m.upkeep=(m.upkeep or 4)+1
a.log(b(false,'Home'),(k>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..q.total(m)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function q.upName(D,e)if D[1]=='stove'then return a.modernTown(e)and b(false,'Radiators')or b(false,'A new stove')end
if D[1]=='garden'and a.modernTown(e)then return b(false,'Garden and greenhouse')end
if D[1]=='power'and a.year>=1945 then return b(false,'New wiring')end
return T(D[2])end
function q.target()local e=x.S(a.hero)if not e then return nil end
for r,m in ipairs(S.props(e))do if m==a.estate then return m,e end end
return q.here()
end
function q.here()local d,e=a.person,x.S(a.hero)local m=e and S.ownedHome[e]if m and not m.tenant and d.housing=='own'then return m,e end
end
function q.has(m,c)return m~=nil and q.count(m,c)>0 end
local function ak(m,c)return m and(m.up and m.up[c]or bb[c]and q.count(m,c)>0)end
local function cK(d)local ax,au=4,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
return ax,au
end
function q.buildKey(c)for i,D in ipairs(bL)do if D[1]==c then return q.build(i)end end end
function q.build(i)local D,d=bL[i],a.person
local m,e=q.target()
if not m or ak(m,D[1])then return false end
if D[5]and a.year<D[5]then a.err=b(false,'Not invented yet. Wait until ')..D[5]..b(false,'.');return false end
if m.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if d.cash<D[3]then a.err=b(false,'You are short of ')..a.dollars(D[3]-d.cash);return false end
return y.tx(function()d.cash=d.cash-D[3]m.up=m.up or{};m.up[D[1]]=1
d.mood=L((d.mood or 60)+8,0,100)a.log(b(false,'Home'),q.upName(D,e)..b(false,': done.'))
return true
end)end
function q.evening()local d=a.person
local m=q.here()if not ak(m,'work')then return false end
if q.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if d.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return y.tx(function()local u,au=cK(d)local cC=2+I(au/12)+U(2)q.workDay=a.elapsed
d.energy=d.energy-15;d.cash=d.cash+cC
G.gainCraft(d,u,1)a.err=G.craftName(u)..': +$'..cC..b(false,', craft +1')
return true
end)end
K.ext.cond=function(r,t)local m=q.here();if m then m.cond=L(m.cond+t,1,10);return b(false,'House ')..(t>0 and'+'or'')..t..'.'end end
K.add({leak={t={false,'Dripping'},x={false,'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
o={{{false,'Hire a roofer · $14'},{cash=-14,cond=1},{false,'He found a nest in the roof and carefully worked around it.'}},{{false,'Climb up yourself'},function(d,o)local ah=U(100)<=45+(d.crafts[4]or 0);return K.fx(d,ah and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},o)..(ah and b(false,' Dry! Almost.')or b(false,' You came down faster than you went up.'))end},{{false,'Put another basin'},{cond=-1,stress=4},{false,'At night the house plays the basins. The tune is dull.'}}}},
mice={t={false,'Mice'},x={false,'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
o={{{false,'Get a cat'},{mood=8,stress=-4,cash=-2},{false,'The cat looked at the mice, at you, and went to sleep. But the mice left.'}},{{false,'Block the holes'},{energy=-12,craft={4,1}},{false,'Nineteen holes. You left the twentieth out of respect.'}}}},
wall={t={false,'Behind the wallpaper'},x={false,'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
o={{{false,'Open the niche'},function(d,o)local w=U(3);return K.fx(d,w==1 and{cash=18,mood=8}or w==2 and{mood=10}or{cond=-1},o)..(w==1 and b(false,' There was a jar of coins.')or w==2 and b(false,' There was a tin soldier. He had waited long enough.')or b(false,' There was a pipe. Now it is in the room.'))end},{{false,'Keep the drawing and paper over'},{mood=8,stress=-5},{false,'You framed the drawing. It shows this very house, with a flag.'}}}},
lodger={t={false,'The lodger'},x={false,'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},more={{false,'The instrument is already outside, in the rain.'},{false,'He plays, in his own words, "almost".'}},
o={{{false,'Yes'},{mood=12,stress=-8,fame=2},{false,'Passers-by now stop under your windows. Some with a slipper in hand.'}},{{false,'Yes, for $6'},{cash=6,mood=4},{false,'He paid at once and played something ironic.'}},{{false,'No'},{mood=-4},{false,'The piano was taken away. In the evenings he drums his fingers on the table.'}}}},
orchard={t={false,'Harvest'},x={false,'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
o={{{false,'Give to the neighbours'},{trust=8,fame=4,mood=8},{false,'For a month you were treated to your own apples in various pies.'}},{{false,'Take to the market'},{cash=11,energy=-14},{false,'Everything was sold. Even the wormy ones, "for honesty".'}},{{false,'Make jam'},{rations=4,energy=-10},{false,'Twenty jars. There were nineteen lids.'}}}},
guests={t={false,'Visitors asking'},x={false,'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
o={{{false,'Give the society $25'},{cash=-25,fame=14,mood=8},{false,'The shelter got new blankets. And your surname, misspelled.'}},{{false,'Give the inventor $30'},function(d,o)if d.cash<30 then a.err=b(false,'You need $30.');return false end;local ah=U(5)<=2;return K.fx(d,{cash=ah and 45 or-30,mood=4},o)..(ah and b(false,' The potato peeler sells! Here is your share.')or b(false,' The machine took off. It was a potato peeler.'))end},{{false,'See nobody'},{fame=-4,stress=-2},{false,'They argued outside for a long time about whose fault it was.'}}}},
})local function aO(d,af)for r,E in ipairs(S.allProps())do
local e,m=E[1],E[2]local p=x.Cities()[e]if not m.tenant and m.cond>=3 then
local j=q.roomIncome(m,p)if j>0 then
d.cash=d.cash+j;m.wear=(m.wear or 0)+1
if af then af.earned=af.earned+j end
end
end
if ak(m,'garden')and a.current()>=5 and a.current()<=10 and e==x.S(a.hero)then
local aw=cY.swapActiveTown(e)if(aw.locker[1]or 0)<12 then aw.locker[1]=(aw.locker[1]or 0)+2;aw.dirty=true end
end
end
local m=q.here()if m then
local cH=q.count(m,'books')
if cH>0 then local u,au=cK(d);if au>0 then G.gainCraft(d,u,Y(2,cH))end end
if ak(m,'gym')then G.heal(d,1)end
if ak(m,'office')then G.gainCraft(d,16,1)end
if ak(m,'stove')and(a.current()>=11 or a.current()<=3)then G.heal(d,1)end
if ak(m,'pipes')then G.heal(d,2)end
if ak(m,'nursery')and a.Family then for r,c in ipairs(a.Family.atHome())do c.bond=Y(100,c.bond+1)end end
end
if(a.elapsed or 0)<q.gap then return end
local aa={}if m then
aa={'mice','wall'}if m.cond<=7 then aa[#aa+1]='leak';aa[#aa+1]='leak'end
if ak(m,'rent')then aa[#aa+1]='lodger'end
if ak(m,'garden')and(a.current()==9 or a.current()==8)then aa[#aa+1]='orchard';aa[#aa+1]='orchard'end
end
if d.cash>=600 and x.S(a.hero)then aa[#aa+1]='guests'end
if#aa>0 and U(3)==1 then
local c=aa[U(#aa)]
if c~=q.last and K.push(c,{})then q.last=c;q.gap=(a.elapsed or 0)+35+U(30)end
end
end
function q.monthTax(d)local bO=-1
bO=bO+#S.allProps()return z(0,V((d.cash-q.free)*0.015))+z(0,bO)*4
end
local function a6(d,af)
local m=q.here()if m then
if ak(m,'stove')and(a.current()>=11 or a.current()<=3)then d.energy=Y(100,d.energy+5)end
if ak(m,'bed')then d.energy=Y(100,d.energy+4)end
if ak(m,'kitchen')then d.satiety=Y(100,d.satiety+5)end
if ak(m,'living')then d.mood=Y(100,(d.mood or 60)+2)end
if ak(m,'gym')then d.stress=z(0,(d.stress or 0)-1)end
if ak(m,'plant')then d.mood=z(0,(d.mood or 60)-2)end
if ak(m,'power')then d.mood=Y(100,(d.mood or 60)+2)end
if ak(m,'pipes')then d.stress=z(0,(d.stress or 0)-1)end
if ak(m,'bath')then d.stress=z(0,(d.stress or 0)-3)end
end
local B=a.current()if q.mon~=B then
if q.mon then
local aW=Y(d.cash,q.monthTax(d))if aW>0 then d.cash=d.cash-aW;if af then af.tax=(af.tax or 0)+aW end end
end
q.mon=B
end
end
local function c7()local m,e=q.target()if not m then a.screen=x.S(a.hero)and'housing'or'map';return end
a.House.screen(m,e)end
local function aG()q.gap,q.mon,q.workDay,q.last=30,nil,-1,nil end
y.reg('home',{reset=aG,day_step=a6,week_end=aO,extra=function()local ag={}for e,m in pairs(S.ownedHome)do if m.up then ag[e]=m.up end end
return{u=ag,g=q.gap,m=q.mon,w=q.workDay,l=q.last}end,setExtra=function(W)aG()for e,ag in pairs(W.u or{})do if S.ownedHome[e]then S.ownedHome[e].up=ag end end
q.gap,q.mon,q.workDay,q.last=W.g or(a.elapsed or 0)+30,W.m,W.w or-1,W.l
end,screens={home_up=c7},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aH=a.L,a.roll
local x,_,aC,G,S=a.World,a.Civic,a.Know,a.Hero,a.Items
local function T(t)return b(t[1],t[2])end
local a9,cf=6,6
local an=a9*cf
local l={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=l
local aJ={}local function C()return a.elapsed or 0 end
local function aX()aJ={};a.dirty=true end
l.touch=aX
local a8={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local bJ={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad, the rich are not'}},{'homes',{false,'Housing'},24,5,{false,'treasury +$24 a week'}},
{21,{false,'Market hall'},18,4,{false,'treasury +$18 a week'}},{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},
{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},
{12,{false,'Museum'},-4,4,{false,'a place to go'}},{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'treasury +$30 a week'}},
{'bc',{false,'Business centre'},40,2,{false,'treasury +$40 a week, offices and an exchange'},1925},{13,{false,'Plant'},34,1,{false,'treasury +$34 a week, and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},
{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}l.MUN=bJ
local aP={}for r,B in ipairs(bJ)do aP[tostring(B[1])]=B end
l.MKEY=aP
local ba={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function l.districts(p)return p.ghost and 1 or L(p.class or 1,1,4)end
l.LAND=ba
local function aL(e)local w=l.own[e];if not w then w={};l.own[e]=w end;return w end
local function bV(i)local M,ca={},i-1
local ae,u,w=I(ca/an)*an,ca%an%a9,I(ca%an/a9)
for cs=-1,1 do for cr=-1,1 do
local o,O=u+cr,w+cs
if(cr~=0 or cs~=0)and o>=0 and o<a9 and O>=0 and O<cf then M[#M+1]=ae+O*a9+o+1 end
end end
return M
end
function l.plan(e)local u=aJ[e]local bs=a.Past and I(a.Past.ruinLevel(e)/10)*10 or 0
if u and u.y==a.year and u.z==bs then return u end
local p=x.Cities()[e]local j=l.districts(p)*an
u={y=a.year,n=j,z=bs,shown={},at={}}aJ[e]=u
local Z=aL(e)local bR=a.Works and a.Works.gone[e]or{}local function a7(g,bj,ay)local aU=bj and an or j
local N=aH(e*131+ay,811,aU)
for as=0,aU-1 do
local i=(N+as*7-1)%aU+1
if aU%7==0 then i=(N+as-1)%aU+1 end
if not u[i]and not Z[i]then u[i]=g;if g.k then u.at[g.k..':'..g.u]=i end;return i end
end
end
if not p.ghost then
a7({t='hall'},true,1);if not bR['church:1']then a7({t='church'},true,2)end
if p.class>=2 then a7({t='bank'},true,3);if not bR['park:1']then a7({t='park'},true,4)end;a7({t='club'},true,5)end
end
local bA=I(j*(p.class==1 and 0.42 or 0.5))local b0=0
local bD={}for c=1,23 do local F=p.services and p.services[c]or p.business and p.business[c];if F then bD[c]=F.open-(a.Works and not _.private(c)and select(2,a.Works.gains(e,c))or 0)end end
for D=1,24 do
for c=1,23 do
local F=p.services and p.services[c]or p.business and p.business[c]local aU=c==19 and 24 or c==20 and 12 or 5
if F and not F.built and D<=F.count and D<=aU and(D==1 or b0<bA)then
local az=false
local aw=bR[c..':'..D]local cB=not aw and bD[c]>0
if cB then bD[c]=bD[c]-1 end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e and k.acqK==c and k.acqU==D then az=true end end
if not az and(D==1 and c<=12 or aH(e*17+c*100+D,816,100)>bs*0.7)then
u.shown[c]=(u.shown[c]or 0)+1
if aw~='x'then a7({t='obj',k=c,u=D,open=cB},D==1 and c~=13,c*100+D)end
b0=b0+1
end
end
end
end
local dC=p.d and p.d.poor and p.d.pop and p.d.poor/z(1,p.d.pop)or 0.3
local ag={};for J=1,j/an do ag[J]=a.Ward and a.Ward.shift(e,J)or 0 end
for i=1,j do
if not u[i]then
local f=aH(e*977+i,812,100)local m=p.class==1 and 46 or 62
if p.ghost then u[i]={t=f<50 and'ruin'or'wood'}
elseif bs>0 and aH(e*29+i,817,100)<=bs*0.8 then u[i]={t='ruin'}elseif f<=m then u[i]={t='house',c=L(10-aH(e*13+i,813,6)-V(dC*4)+aH(e+i*3,814,3)+ag[I((i-1)/an)+1],1,10)}elseif f<=m+12 then u[i]={t='wood'}elseif f<=m+24 then u[i]={t='free'}
elseif f<=m+34 then u[i]={t='field'}else u[i]={t='ruin'}end
end
end
for i,g in pairs(Z)do if i<=j then u[i]=g.k=='alt'and{t=g.tt,c=g.cc}or{t='own',o=g}end end
return u
end
local function dJ(e,k)if(k.acqK or 0)<=0 then return nil end
local Z,c,H=aL(e),k.acqK,nil
for i,g in pairs(Z)do if g.f==k.id then if g.k~='firm'then return nil end;H=i end end
local aq=H and Z[H]if H then Z[H]=nil end
k.acqK=0;aJ[e]=nil
local ac=l.plan(e)k.acqK=c;if H then Z[H]=aq end
aJ[e]=nil
for i=1,ac.n do local g=ac[i];if g.t=='obj'and g.k==c and g.u==k.acqU then return i,H end end
end
function l.settle(e)local Z,cj=aL(e),{}local p=x.Cities()[e]if not p or p.ghost then return end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e and not k.at and(k.acqK or 0)>0 then
k.at=true
local i,X=dJ(e,k)if i and i~=X then if X then Z[X]=nil end;Z[i]={k='firm',f=k.id};aX()end
end
end
local ac=l.plan(e)local bg=false
local function bG(P,g)for r,aN in ipairs({'free','field','wood','ruin','house'})do
for r,i in ipairs(P)do
if ac[i]and ac[i].t==aN and not Z[i]then Z[i]=g;bg=true;ac[i]={t='own',o=g};return i end
end
end
end
local aA
local function bM()if not aA then aA={};local N=aH(e,815,ac.n);for as=0,ac.n-1 do aA[as+1]=(N+as*5-1)%ac.n+1 end end
return aA
end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e then
cj[k.id]=true
local H,bu=nil,0
for i,g in pairs(Z)do if g.f==k.id then if g.k=='firm'then H=i elseif g.k=='shop'and not g.w then bu=bu+1 end end end
local f=not H and a.Block.want;if f and f[1]==e and Z[f[2]]and Z[f[2]].k=='lot'and not Z[f[2]].b then H=f[2];Z[H]={k='firm',f=k.id};a.Block.want=nil;bg=true end
if not H then H=bG(bM(),{k='firm',f=k.id})end
if H and not a.Biz.retail(k)and not k.illegal then
while bu<(k.ext or k.level or 1)-(k.ext and 0 or 1)do
local P=bV(H)for i,g in pairs(Z)do if g.f==k.id and g.k=='shop'then for r,as in ipairs(bV(i))do P[#P+1]=as end end end
if not(bG(P,{k='shop',f=k.id})or bG(bM(),{k='shop',f=k.id}))then break end
bu=bu+1
end
end
end
end
local aK,aN=0,#S.props(e)for i,g in pairs(Z)do
if g.f and not cj[g.f]then Z[i]=nil;bg=true
elseif g.k=='home'and not g.w then
if aK<aN then aK=aK+1 else Z[i]=nil;bg=true end
end
end
while aK<aN and bG(bM(),{k='home'})do aK=aK+1 end
if bg then aX()end
end
function l.rank(e,c,D)local j=D
for ay,t in pairs(a.Works and a.Works.gone[e]or{})do local o,O=ay:match('^(%d+):(%d+)$');if t and tonumber(o)==c and tonumber(O)<D then j=j-1 end end
return j
end
function l.grade(e,c,D)local p=x.Cities()[e]
local cI=a.Works and a.Works.gone[e]and a.Works.gone[e][c..':'..D]if cI then return z(1,7-aH(e*7+c*31+D,821,3)-I((C()-(tonumber(cI)or 0))/130)),a.year end
local Z=D
if not _.private(c)then D=l.rank(e,c,D)end
local r,F,a4=_.condition(p,c,D)
F=F or 5
if not a4 and not _.private(c)and not p.ghost then
F=F-aH(e*7+c*31+D,821,4)+1
if a.Mayor then for r,cy in ipairs(a.Mayor.LINES)do for r,f in ipairs(cy[4]or{})do if f==c then F=F-I(z(0,100-a.Mayor.level(e,cy[1]))/40)end end end end
local i=a.Ward and l.plan(e).at[c..':'..Z]
if i then F=F+V(a.Ward.shift(e,a.Ward.of(i))*0.7)end
F=L(F,1,10)end
local a6=l.fix[e]and l.fix[e][c..':'..D]if a6 and not a4 then F=Y(10,F+z(0,4-I((C()-a6)/180)))end
return F,a4
end
local function b8(F)return F>=9 and b(false,'excellent')or F>=7 and b(false,'good')or F>=5 and b(false,'fair')or F>=3 and b(false,'poor')or b(false,'dangerous')
end
l.word=b8
local function aV(e)return a.Politics and a.Politics.mayorCid==e end
function l.fixCost(e,c,F)return 8+V((10-F)*a.Works.wage(e)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function l.repair(e,c,D)local a0=a.Politics
local F,a4=l.grade(e,c,D)
if not aV(e)or a4 or F>=9 then return false,b(false,'No repair needed.')end
local a5=l.fixCost(e,c,F)local r,aY=a0.ensureCityGov(e)if aY<a5 then return false,b(false,'The treasury has ')..a.dollars(aY)..'.'end
return y.tx(function()a0.treasury[e]=aY-a5
l.fix[e]=l.fix[e]or{};l.fix[e][c..':'..D]=C()a0.changeApproval(e,2)_.refresh();aX()a.log(b(false,'Mayor'),_.placeName(c)..b(false,': repaired, -$')..a5..b(false,' of the treasury.'))
return true
end)end
function l.revenue(e)local j=0
for r,g in pairs(l.own[e]or{})do if g.k=='m'and not g.w then j=j+aP[g.s][3]end end
return j
end
function l.store(k)for r,g in pairs(l.own[k.cid]or{})do if g.k=='store'and g.f==k.id and not g.w then return true end end
return false
end
local function b9(e)return S.homePrice(x.Cities()[e])or 400 end
function l.landPrice(e,i)local g=l.plan(e)[i]local N=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[g.t]or g.t=='house'and 0.16+0.04*(g.c or 5)return N and z(8,V(b9(e)*N*a.Ward.land(e,i)))
end
local bB
function l.firmNear(e,i)local Z=l.own[e]or{}for r,as in ipairs(bV(i))do
local g=Z[as]if g and g.f and(g.k=='firm'or g.k=='shop'or g.k=='store')then
for j,k in ipairs(a.Biz.firms)do if k.id==g.f and not a.Biz.retail(k)and not k.illegal and k.cond>0 then return k,j end end
end
end
end
bB=l.firmNear
function l.buyLand(e,i)local d,g=a.person,l.plan(e)[i]local ai=l.landPrice(e,i)if not ai then return false,b(false,'This plot is not for sale.')end
if d.cash<ai then return false,b(false,'You are short of ')..a.dollars(ai-d.cash)..'.'end
return y.tx(function()d.cash=d.cash-ai
aL(e)[i]={k='lot',b=g.t~='free'and g.t or nil,c=ai}aX()a.log(b(false,'Land'),b(false,'Bought a plot in ')..x.title(x.Cities()[e])..', '..a.dollars(ai)..'.')return true
end)
end
local function bQ(bl,aF)return a.Works.start(bl,aF or a.Works.offers(bl)[2])end
function l.clearLand(e,i,aF)local g=aL(e)[i]if not g or g.w or g.k=='lot'and not g.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[g.k]then return false end
return bQ(a.Works.plan(e,i,'raze',nil,'me'),aF)
end
function l.buildCost(e,ar,k)if ar=='shop'then return a.Biz.upgradeCost(k)elseif ar=='store'then return 220
elseif ar:sub(1,2)=='g:'then return a.Block.price(e,ar)elseif ar=='home'then return V(b9(e)*0.75)else return V(b9(e)*0.95)end
end
function l.shopsPlanned(k)local j=0
for r,g in pairs(l.own[k.cid]or{})do if g.k=='shop'and g.f==k.id and g.w then j=j+1 end end
return j
end
function l.canBuild(e,i,ar)local g=aL(e)[i]if not g or g.k~='lot'then return false end
if g.b then return false,b(false,'Clear the plot first.')end
local k=(ar=='shop'or ar=='store')and bB(e,i)if(ar=='shop'or ar=='store')and not k then return false,b(false,'Your plant is not next to this plot.')end
if ar=='shop'and a.Plant.total(k)+l.shopsPlanned(k)+(k.b and 1 or 0)>=a.Plant.limit(k)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
function l.build(e,i,ar,aF)local ah,B=l.canBuild(e,i,ar)if not ah then return false,B end
return bQ(a.Works.plan(e,i,'build',ar,'me'),aF)end
function l.sellLot(e,i)local g=aL(e)[i]if not g or g.w or(g.k~='lot'and g.k~='rent'and g.k~='block')then return false end
return y.tx(function()local cv=I((g.c or 20)*0.75)a.person.cash=a.person.cash+cv
aL(e)[i]=(g.k=='rent'or g.k=='block')and nil or(not g.b and{k='clear'}or nil)aX()a.err=b(false,'Sold for ')..a.dollars(cv)..'.'return true
end)end
function l.canCity(e,i)
local g=l.plan(e)[i]if not aV(e)or not(ba[g.t]or g.t=='own'and g.o.k=='clear')then return false end
if g.t=='house'and(g.c or 5)>2 then return false,b(false,'A sound house stands here. Pull it down first.')end
return true
end
function l.cityBuild(e,i,ay,aF)local ah,B=l.canCity(e,i)if not ah or not aP[ay]then return false,B end
return bQ(a.Works.plan(e,i,'build',ay,'city'),aF)end
function l.site(e)l.settle(e)local ac=l.plan(e)for r,aN in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,ac.n do
local g=ac[i]if g.t==aN and(aN~='house'or(g.c or 5)<=2)or aN=='clear'and g.t=='own'and g.o.k=='clear'then return i end
end
end
end
function l.autoBuild(e,ay,aF)local i=l.site(e)if not i then return false,b(false,'There is no free land left in the town.')end
return l.cityBuild(e,i,ay,aF)end
function l.menu(e,n,b_,H)local P={}for r,B in ipairs(bJ)do if not B[6]or a.year>=B[6]then P[#P+1]=B end end
local o,O=a.pager(H,#P,b_)return P,o,O
end
function l.ownName(g)if g.k=='m'then return g.mn and a.Alive.monument(g.mn)or T(aP[g.s][2])end
if g.k=='block'or g.k:sub(1,2)=='g:'then return a.Block.name(g)end
local cd={firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return T(cd[g.k]or cd.clear)end
local function aO(d,af)local a1={}for e,Z in pairs(l.own)do
local p=x.Cities()[e]for i,g in pairs(Z)do
if g.w then
if a.Works.tick(e,g,af)then
g.w,g.mw,g.ct,g.cw,g.st=nil,nil,nil,nil,nil;aJ={}local Q=l.ownName(g)
if g.k=='raze'then a1[#a1+1]=function()a.Works.cleared(e,i,g)end
elseif g.k=='shop'then
for r,k in ipairs(a.Biz.firms)do
if k.id==g.f then
local dD=a.Biz.nextWorkshopProduct(k)a.Plant.rooms(k);k.ext=(k.ext or 0)+1;a.Plant.grow(k);k.cond=Y(10,(k.cond or 8)+1)
Q=b(false,'workshop #')..k.level..(k.level<=3 and' ('..dD..')'or'')..b(false,'. It needs workers')k.lastEvent=b(false,'Opened ')..Q..'.'end
end
elseif g.k:sub(1,2)=='g:'then a.Block.made(g)elseif g.k=='home'then
local cD=_.monthlyRoomRent(p)or 40
S.addProp(e,{cond=10,upkeep=z(4,V(cD*0.18)),tenant=false,rentRate=cD,tp=4,f=1})elseif g.k=='m'then
if g.mv then a1[#a1+1]=function()a.Works.moved(e,g)end
elseif g.s=='social'then local o,O=a.Works.social(e,i);a.Politics.changeApproval(e,o-O);Q=Q..b(false,'. The poor +')..o..b(false,'%, the well-off -')..O..'%'
elseif not g.ci then a.Politics.changeApproval(e,aP[g.s][4])end
local N=tonumber(g.s)if N==1 and p.services and not p.services[1]then Q=Q..b(false,'. It opens with the new year')end
_.refresh()end
if not g.ci or e==x.S(a.hero)then a.log(b(false,'Building'),b(false,'Finished: ')..Q..'.')end
if af and not g.ci and not af.stopReason then af.stopReason=b(false,'Building finished: ')..Q..'.'end
end
elseif g.k=='rent'and not g.g and p and not p.ghost then
local j=V((S.weeklyRoomRent(p)or 6)*1.5)d.cash=d.cash+j
if af then af.earned=(af.earned or 0)+j end
end
end
end
for r,aE in ipairs(a1)do aE()end
if#a1>0 then aX();_.refresh()end
end
l.week=aO
local function dr(e,ac,J)local aI,cF=a.TownArt,{}local ci,c2={},nil
if e==x.S(a.hero)and a.Owner then ci,c2=a.Owner.notice(e)end
for j=1,an do
local g=ac[(J-1)*an+j]if g.t=='own'then
local f=g.o
local N=tonumber(f.s)or f.s
local bA=f.w and(f.k=='raze'and b(false,'razing ')or b(false,'works '))..f.w or f.k=='m'and T(a8[N]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[f.k]
if bA then aI.label(j,bA,f.k~='m'and f.k~='clear')end
else
local c=g.t=='obj'and g.k or g.t
if ci[(J-1)*an+j]then aI.label(j,b(false,'for sale'),true)elseif aI.named(g,not cF[c])then cF[c]=true;aI.label(j,T(a8[c]))end
end
end
end
local function bN(e,i,ab)
local p,g=x.Cities()[e],l.plan(e)[i]local d,bn=a.person,aV(e)local ad={}local function A(bm,aE)if#ad<4 then ad[#ad+1]={bm,aE}end end
local function aZ(aE)return function()local ah,B=aE();if B or not ah then a.err=a.err or not ah and(B or b(false,'Not now.'))or nil end end end
local function bq(bp,aS,di)return function()if d.cash<aS then a.err=b(false,'You need ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;a.err=di()end)end
end
local function be(j,B)d.stress=z(0,(d.stress or 0)-j);d.mood=Y(100,(d.mood or 60)+B)end
local function cn()if bn then A(b(false,'Build for the town'),function()l.mode='city';a.page=1 end)end
end
local function bE()if bn then A(b(false,'Decide its fate'),a.go('orders'))end end
local function bt(f)A(f.town and b(false,'Ask the mayor to sell')or b(false,'See the owner'),function()a.Owner.go(e,i)end)end
local function bw(o,ay)return function()a.Works.tender(a.Works.plan(e,i,o,ay,'me'))end end
local function bc(o,ay)return' · '..b(false,'about ')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,o,ay,'me')))end
if g.t=='obj'then
local F,a4=l.grade(e,g.k,g.u)
local Q=g.k==19 and select(2,_.shopProfile(p,g.u))or g.k>=15 and g.k<=18 and _.utility(p,g.k)or g.k==13 and(_.placeName(13):gsub('ы$','')..': '..(p.items[g.u]and x.product(p,g.u)or''))or _.placeName(g.k)local am=b(false,'Built in ').._.yearBuilt(p,g.k,g.u)..b(false,', condition ')..b8(F)..', '..F..'/10. '
if not g.open then am=am..b(false,'Closed.')else
local dl=p.services and p.services[g.k]or p.business and p.business[g.k]local j=_.staff(dl,_.private(g.k)and g.u or l.rank(e,g.k,g.u))if(j or 0)>0 then am=am..b(false,'Staff ')..j..b(false,'. ')end
if _.private(g.k)then local N,aW=_.company(p,g.k,g.u);am=am..b(false,'Turnover ')..a.dollars(V(N))..b(false,' a year, tax ')..a.dollars(V(aW))..'.'end
end
if ab and g.open then
local c=g.k
if c==1 or c==2 then A(b(false,'Study'),function()a.open('edu_law',1)end)
elseif c==3 or c==22 then A(b(false,'See a doctor'),a.go('clinic'))elseif c==5 or c==6 or c==14 then A(b(false,'Tickets'),function()a.open('transit',1)end)elseif c==19 or c==21 then A(b(false,'Go in'),a.go('shop'))elseif c==13 then A(b(false,'Jobs here'),function()a.open('jobs',1)end)
elseif c==20 then A(b(false,'Vacancies'),function()a.open('jobs',2)end)elseif c==9 then A(b(false,'Have a look · 30 min'),bq(30,0,function()be(5,5);return b(false,'You stood and read the plaque. Stress -5.')end))
elseif c==12 then A(b(false,'Visit · 1 h, $1'),bq(60,1,function()be(8,8);if d.museumDay~=C()then d.museumDay=C();G.gainCraft(d,13,1)end;return b(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local f=a.Owner.of(e,i)if f then am=am..(f.town and b(false,' Town property: talk to the mayor.')or b(false,' Owner: ')..f.name..(a.Owner.sells(f)and b(false,', sells.')or'.'));if ab then bt(f)end end
if a.Works.can(e,i)then bE()end
return Q,am,ad
elseif g.t=='own'then
local f=g.o
local Q=l.ownName(f)if f.w then
local az=f.py~='c'if f.st then
if az or bn then A(b(false,'Hire somebody else'),function()a.Works.tender(a.Works.plan(e,i,'go',nil,az and'me'or'city'))end)end
return Q,b(false,'The contractor vanished with the advance, the work has stopped.'),ad
end
if f.cw then
A(b(false,'Send one more'),aZ(function()return a.Works.crew(e,i,1)end))if f.cw.n>0 then A(b(false,'Recall one'),aZ(function()return a.Works.crew(e,i,-1)end))end
return Q,b(false,'Your own people at work: ')..f.cw.n..(f.cw.n>0 and b(false,'. Weeks left: ')..f.w or b(false,'. The work has stopped'))..'.',ad
end
return Q,(f.ct and f.ct.n..b(false,', people ')..f.ct.p..'. 'or'')..b(false,'Weeks left: ')..f.w..'.'..(f.ct and f.ct.r>0 and b(false,' Still to pay ')..a.dollars(f.ct.r)..'.'or'')..(f.ct and f.ct.w and b(false,' Stopped: no money.')or'')..(f.mv and b(false,' Then the old building goes.')or''),ad
end
if f.k=='m'then
if f.s=='bc'and ab then A(b(false,'The exchange'),function()a.open('stock',1)end);A(b(false,'Vacancies'),function()a.open('jobs',2)end)end
if(f.s=='park'or f.s=='sq')and ab then A(b(false,'Take a walk · 1 h'),bq(60,0,function()be(10,6);return b(false,'An hour without hurry. Stress -10.')end))end
bE();local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return Q,(f.mn and b(false,'Bronze, flowers and a pigeon on the head.')or b(false,'Built by the town: ')..T(aP[f.s][5])..'.'),ad
elseif f.k=='firm'or f.k=='shop'or f.k=='store'then
local k,j
for as,E in ipairs(a.Biz.firms)do if E.id==f.f then k,j=E,as end end
if not k then return Q,'',ad end
A(b(false,'Run the business'),function()a.Biz.selIdx=j;a.open('business',1)end)if a.Plant.has(k)and f.k=='firm'then A(b(false,'The building'),function()a.Plant.open(k)end)end
local dk=not a.Biz.retail(k)and not k.illegal
if f.k=='firm'and ab then A(b(false,'Close and clear'),function()a.confirm(b(false,'Close it to pull it down?'),k.name..b(false,': you will get ')..a.dollars(a.Biz.liquidationValue(k))..b(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),aZ(function()return a.Power.shut(e,i)end),b(false,'Close'))
end)end
if f.k~='firm'and ab then A(b(false,'Pull down')..bc('raze'),bw('raze'))end
return f.k=='firm'and k.name or Q,b(false,'Cash ')..a.dollars(k.cash)..b(false,', workshops ')..(k.level or 1)..b(false,', gear ')..k.cond..'/10. '
..(not dk and b(false,'Departments are added inside the building.')or a.Plant.total(k)>=a.Plant.limit(k)and b(false,'The plant is complete.')or b(false,'A workshop can be added to the building or put on a neighbouring plot.')),ad
elseif f.k=='home'then
local az=a.Works.homeAt(e,i)if not az then return Q,'',ad end
if ab then A(b(false,'Manage'),function()a.estate=az;a.screen='estate'end);A(b(false,'Rooms'),function()a.estate=az;a.screen='home_up'end);A(b(false,'Floors'),function()a.Block.open(e,i)end);A(b(false,'Pull down')..bc('raze'),bw('raze'))end
return a.Market.homeName(az),b(false,'Condition ')..az.cond..'/10. '..(az.tenant and b(false,'Let to tenants.')or''),ad
elseif f.k=='rent'or f.k=='block'then
if ab then A(b(false,'Floors and rooms'),function()a.Block.open(e,i)end);A(b(false,'Sell'),function()a.confirm(b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,i)end),b(false,'Sell'))end);A(b(false,'Pull down')..bc('raze'),bw('raze'))end
return Q,b(false,'Tenants pay ')..a.dollars(f.g and a.Block.income(e,f)or V((S.weeklyRoomRent(p)or 6)*1.5))..b(false,' a week.'),ad
elseif f.k=='lot'then
if ab then
if f.b then A((f.b=='house'and b(false,'Pull down')or f.b=='bld'and b(false,'Pull down')or f.b=='wood'and b(false,'Fell it')or b(false,'Clear'))..bc('raze'),bw('raze'))
if f.b=='house'or f.b=='bld'then A(b(false,'Convert it · ')..a.dollars(a.Block.takeCost(e)),function()a.Block.take(e,i)end)end
else
local k=bB(e,i)local function O(bm,ar)A(bm..bc('build',ar),function()local ah,B=l.canBuild(e,i,ar);if ah then bw('build',ar)()else a.err=B end end)end
if k and a.Plant.total(k)+l.shopsPlanned(k)<a.Plant.limit(k)then O(b(false,'Workshop'),'shop')end
if k and not l.store(k)then O(b(false,'Warehouse'),'store')end
A(b(false,'Build...'),function()a.Block.raise(e,i)end)end
if#ad<4 then A(b(false,'Sell'),function()a.confirm(b(false,'Sell the plot?'),b(false,'You will get ')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,i)end),b(false,'Sell'))end)end
end
return Q,f.b and(b(false,'On it: ')..a.lower(f.bk and _.placeName(f.bk)~=''and _.placeName(f.bk)or T(a8[f.bk]or ba[f.b]))..b(false,'. It must be cleared before building.'))or b(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),ad
end
cn();local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return Q,b(false,'Town land.'),ad
elseif a8[g.t]then
local c=g.t
local dL=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[c]
if ab then
if c=='hall'then A(bn and b(false,'To your office')or b(false,'Go in'),a.go('politics'))elseif c=='bank'then A(b(false,'Go in'),function()a.open('edu_law',2)end)elseif c=='club'then A(b(false,'Go in'),function()a.open('underworld',1)end)
elseif c=='park'then A(b(false,'Take a walk · 1 h'),bq(60,0,function()be(10,6);return b(false,'An hour without hurry. Stress -10.')end))else A(b(false,'Sit in silence · 30 min'),bq(30,0,function()be(6,3);return b(false,'Candles and silence. Stress -6.')end))end
end
if c=='park'or c=='church'then bE()end
local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return T(a8[c]),T(dL),ad
end
local ai=l.landPrice(e,i)local am=g.t=='house'and(b(false,'Condition ')..b8(g.c or 5)..', '..(g.c or 5)..'/10. ')or''
if ai then
am=am..(a.Works.razeMan(g)>0 and(b(false,'Clearing about ')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,'raze',nil,'me')))..'. ')or'')local k=bB(e,i)if k then am=am..b(false,'Your plant is next door: a workshop fits here.')end
local f=a.Owner.of(e,i)if f then
local aB=a.Owner.notice(e)[i]am=am..(aB and g.t=='house'and b(false,'For sale: ')..a.lower(T(aB.h[1]))..b(false,', condition ')..aB.cond..b(false,'/10, rooms ')..aB.rooms..'. 'or a.Owner.sells(f)and b(false,'For sale for ')..a.dollars(a.Owner.price(f))..'. 'or b(false,'Not for sale, but you may ask. '))..(f.town and b(false,'Town land.')or b(false,'Owner: ')..f.name..'.')
if ab then
if aB and g.t=='house'then A(b(false,'Buy · ')..a.dollars(aB.price),function()a.confirm(b(false,'Buy: ')..T(aB.h[1])..'?',b(false,'Condition ')..aB.cond..b(false,'/10, rooms ')..aB.rooms..'.',aZ(function()return a.Market.buyHome(e,aB)end),b(false,'Buy'))end)end
bt(f)end
elseif ab then
A(b(false,'Buy · ')..a.dollars(ai),function()a.confirm(b(false,'Buy the plot?'),T(ba[g.t])..'. '..b(false,'Price ')..a.dollars(ai)..b(false,', you have ')..a.dollars(d.cash)..'.',aZ(function()return l.buyLand(e,i)end),b(false,'Buy'))
end)end
if g.t~='house'or(g.c or 5)<=2 then cn()end
if bn and g.t~='free'then bE()end
end
return T(ba[g.t]),am,ad
end
l.describe=bN
function l.nameOf(e,i)return(bN(e,i,false))end
local function cM()local e=l.cid or x.S(a.hero)
local p=e and x.Cities()[e]if not p then return nil end
return e,p,e==x.S(a.hero)end
function l.show(e,i)l.cid=e;l.mode=nil;l.back=nil
l.settle(e)if i then l.sel=i;l.d=I((i-1)/an)+1 end
a.screen='town'end
function l.showFirm(k)
l.settle(k.cid)for i,g in pairs(l.own[k.cid]or{})do if g.k=='firm'and g.f==k.id then return l.show(k.cid,i)end end
l.show(k.cid)end
local function dd()local e,p,ab=cM()if not e then a.screen='map';return end
l.settle(e)local j=l.districts(p)
l.d=L(l.d or 1,1,j)local ac=l.plan(e)if not l.sel or I((l.sel-1)/an)+1~=l.d or not ac[l.sel]then l.sel=(l.d-1)*an+1;for i=(l.d-1)*an+1,l.d*an do if ac[i].t=='own'or ac[i].t=='hall'then l.sel=i;break end end end
a.header(x.title(p)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(e)and b(false,'After the disaster: ')..a.Past.ruinText(e)or b(false,'Tap a building or a plot'))..(ab and''or b(false,' · you are away, look only')))
local ap=I(464/(j+1))for c=1,j do
a.btn(8+(c-1)*ap,68,ap-4,42,a.Ward.name(e,c),function()l.d=c;l.sel=nil;l.mode=nil end)if c==l.d then a.ink(12+(c-1)*ap,103,ap-12,4)end
end
a.btn(8+j*ap,68,ap,42,b(false,'A list'),function()a.Ward.show(e,l.d)end)
a.tabCount,a.tabActions=j,{}for c=1,j do a.tabActions[c]=function()l.d=c;l.sel=nil;l.mode=nil;a.filter=c end end
a.filter=l.d
local aI,dz=a.TownArt,a.oy
a.oy=0
aI.draw(e,l.d,ac)aI.pick((l.sel-1)%an+1)dr(e,ac,l.d)a.hit(0,130,480,396,function(W,n)
local c=W and aI.touch(W,n)if c then l.sel=(l.d-1)*an+c;l.mode=nil end
end,'plan')a.oy=dz
if l.mode=='city'and aV(e)then
local r,aY=a.Politics.ensureCityGov(e)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(aY),448,19)
local P,o,O=l.menu(e,0,6,635)for c=o,O do
local B=P[c]local bl=a.Works.plan(e,l.sel,'build',tostring(B[1]),'city')a.btn(8+(c-o)%2*234,532+I((c-o)/2)*34,230,32,T(B[2])..' '..a.dollars(a.Works.usual(e,bl)),function()local ah,E=l.canCity(e,l.sel)
if ah then a.Works.tender(bl)else a.err=E or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local Q,am,ad=bN(e,l.sel,ab)a.bold(16,511,Q,448,21)a.wrap(am,536,448,21,#ad>2 and 2 or 3)for c,o in ipairs(ad)do
local cL=#ad>2
local ds=#ad%2==1 and c==#ad
a.btn(8+(c-1)%2*234,(cL and 584 or 614)+I((c-1)/2)*50,ds and 464 or 230,cL and 46 or 60,o[1],o[2])end
a.bottom(a.go(l.back or'place'))end
local function dc()local e,p,ab=cM()if not e then a.screen='map';return end
local J,a0=p.d,a.Politics
a.header(b(false,'Figures: ')..x.title(p),aV(e)and b(false,'your town')or b(false,'mayor ').._.mayor(p))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local n=212
local function R(o,O)a.text(16,n,o,290,19);a.bold(300,n,tostring(O),168,19,true);n=n+31 end
local function al(j)j=V(j or 0);local N=tostring(j);while true do local c;N,c=N:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if c==0 then break end end;return N end
if p.ghost or not J then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
R(b(false,'People'),al(J.pop));R(b(false,'Children'),al(J.kids));R(b(false,'Adults'),al(J.adults));R(b(false,'Elderly'),al(J.old))a.line(16,n,464,n);n=n+8
R(b(false,'At work'),al(J.work));R(b(false,'Looking for work'),al(J.seek));R(b(false,'Public service'),al(J.public));R(b(false,'In private firms'),al(J.private))
a.line(16,n,464,n);n=n+8
R(b(false,'Poor'),al(J.poor));R(b(false,'Middle'),al(J.middle));R(b(false,'Rich'),al(J.rich))a.line(16,n,464,n);n=n+8
R(b(false,'Born and died in a year'),al(J.births)..' / '..al(J.deaths));R(b(false,'Doctors'),al(J.doctors));R(b(false,'Crimes in a year'),al(J.crimes))
a.text(16,n+2,b(false,'Care ')..J.care..b(false,' · clean ')..J.clean..b(false,' · safety ')..J.safe..b(false,' · roads ')..J.road,448,18)elseif a.filter==2 then
local P={}for c=1,23 do
local F=p.services and p.services[c]or p.business and p.business[c]
if F and F.count>0 then
local bT,cz,aM,B=11,1,0,0
for D=1,Y(F.open,5)do local f=l.grade(e,c,D);aM=aM+f;B=B+1;if f<bT then bT,cz=f,D end end
P[#P+1]={k=c,n=F.count,o=F.open,low=bT,u=cz,avg=B>0 and V(aM/B)or 0}end
end
local o,O=a.pager(716,#P,8)
for f=o,O do
local E=P[f]a.card(8,n-4,464,58,function()local ac=l.plan(e)for i=1,ac.n do if ac[i].t=='obj'and ac[i].k==E.k and ac[i].u==E.u then l.show(e,i);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,n+2,_.placeName(E.k),290,19)a.bold(316,n+2,E.o..(E.n>E.o and b(false,' of ')..E.n or''),120,19,true)a.text(18,n+28,E.avg>0 and(b(false,'average condition ')..E.avg..'/10'..(E.low<5 and b(false,' · worst ')..E.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,n+8,'›',22,26)n=n+62
end
else
R(b(false,'Firms'),al(p.firms));R(b(false,'Turnover a year'),'$'..al(p.turnover));R(b(false,'Taxes a year'),'$'..al(p.tax))for r,c in ipairs({19,20,21,13})do local F=p.business and p.business[c];if F then R('  '.._.placeName(c)..' · '..F.open,'$'..al(F.tax))end end
a.line(16,n,464,n);n=n+8
if aV(e)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16 then
local aW,aY,c0=a0.ensureCityGov(e)local dF,dI,dx=a0.cityBudgetNumbers(e)R(b(false,'Town treasury'),a.dollars(aY));R(b(false,'Local tax'),aW..'%');R(b(false,'Weekly revenue'),a.dollars(dF));R(b(false,'Weekly spending'),a.dollars(dI))
R(b(false,'  mayor\'s buildings'),a.dollars(l.revenue(e)));R(b(false,'Weekly result'),a.dollars(dx));R(b(false,'Approval'),c0..'%')if aV(e)and ab then a.btn(8,n+6,464,54,b(false,'To the mayor\'s office'),a.go('politics'))end
else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),n+4,444,24)end
end
a.bottom(a.go('town'))end
function l.tags(e)local M,p={},x.Cities()[e]
local d=a.person
local bX=#S.props(e)if bX>0 then M[#M+1]=bX==1 and b(false,'your home')or b(false,'your homes: ')..bX elseif S.lease and S.lease.cid==e then M[#M+1]=b(false,'rented room')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==e then M[#M+1]=b(false,'job')end
if a.Politics and a.Politics.mayorCid==e then M[#M+1]=b(false,'you are the mayor')end
local bi=0
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e then bi=bi+1;if bi==1 then M[#M+1]=k.name end end end
if bi>1 then M[#M+1]=b(false,'more firms: ')..(bi-1)end
local cm={}for r,u in ipairs(p.cells)do cm[u]=true end
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do if cm[t.hex]then M[#M+1]=a.Transit.name(t)end end
for r,g in pairs(l.own[e]or{})do if g.k=='lot'or g.k=='rent'then M[#M+1]=b(false,'land');break end end
local f=a.Family and a.Family.p
if f and f.cid==e then M[#M+1]=f.n end
if d and d.home==e and not d.noKin then M[#M+1]=b(false,'family')end
return M
end
local function c_(a6)local j=C()-a6
return j<=0 and b(false,'today')or j<60 and j..b(false,' days ago')or j<720 and I(j/30)..b(false,' months ago')or I(j/365)..b(false,' years ago')
end
local function db()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local P={}for e,p in ipairs(x.Cities())do
if a.filter==1 then
local b6=l.tags(e)if#b6>0 then P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=table.concat(b6,', '),key=-#b6}end
elseif aC.seenDay[e]and aC.visited[e]then
P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=b(false,'last time ')..c_(aC.seenDay[e]),key=-aC.seenDay[e]}
end
end
if a.filter==1 then
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do
if not x.S(t.hex)then P[#P+1]={hex=t.hex,name=a.Transit.name(t),sub=b(false,'left on the way: ')..x.name(t.hex),key=0}end
end
end
table.sort(P,function(o,O)if o.key==O.key then return o.hex<O.hex end;return o.key<O.key end)
if#P==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local o,O=a.pager(716,#P,6)for c=o,O do
local E=P[c]local n=208+(c-o)*83
local H=E.hex==a.hero or E.cid and E.cid==x.S(a.hero)a.card(8,n,464,77);a.hit(8,n,H and 464 or 334,77,function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil;a.screen='map'end)a.bold(18,n+7,E.name,310,21)a.wrap(E.sub,n+34,310,19,2)
if H then a.text(344,n+26,b(false,'you are here'),120,18,true)else a.btn(344,n+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil
if E.cid and x.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function c9()local d=a.person
local N=V(d.stress or 0)local e=x.S(a.hero)local p=e and x.Cities()[e]if p and p.ghost then e,p=nil,nil end
a.header(b(false,'Nerves: ')..N..b(false,' of 100'),N>=70 and b(false,'the limit: crafts grow half as fast, illness is easier')or N>=45 and b(false,'tension is building, time to rest')or b(false,'all calm'))
a.box(8,72,464,18);a.ink(10,74,I(460*L(N,0,100)/100),14)local r,dH=a.Week.shelterInfo(d)local at=d.housing
local dy=(at=='own'or at=='relatives')and 8 or at=='rent'and 5 or 2
local aj=b(false,'A night now takes off ')..dy..' ('..dH..b(false,'; 8 in your own house, 5 under a roof, 2 outdoors). ')
if a.Week.tempo=='hard'then aj=aj..b(false,'The hard pace adds 6 with every shift. ')end
if d.traits and d.traits.shell then aj=aj..b(false,'Shell shock adds 2 a day. ')end
if(d.rentDebt or 0)>0 then aj=aj..b(false,'The housing debt gives no peace either. ')end
aj=aj..b(false,'Quarrels, raids, debts and hard decisions cost nerves too.')local n=a.wrap(aj,100,444,23,6)+8
a.bold(16,n,b(false,'What helps now:'),448,19);n=n+28
local function by(bm,bp,aS,cq,dh,dv)
a.btn(8,n,464,52,bm,function()if d.cash<aS then a.err=b(false,'You need ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;d.stress=z(0,(d.stress or 0)-cq);d.satiety=Y(100,d.satiety+dh);d.mood=Y(100,(d.mood or 60)+dv);a.err=b(false,'That helped: stress -')..cq..'.'end)
end)n=n+57
end
if a.Week.tempo=='hard'then a.btn(8,n,464,52,b(false,'Slow down at work'),function()y.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end);n=n+57 end
if p then
by(b(false,'Park · 1 h · stress -10'),60,0,10,-2,6)by(b(false,'Bar · 1 h 30 min, $4 · stress -18'),90,4,18,12,10)if p.class>=2 then by(b(false,'Restaurant · 1 h 30 min, $9 · stress -14'),90,9,14,65,14)end
a.btn(8,n,464,52,b(false,'Talk to people · stress -3 each'),function()a.open('place',3)end);n=n+57
else
by(b(false,'Sit by the fire · 1 h · stress -7'),60,0,7,0,4)end
if n<626 then a.btn(8,n,464,52,b(false,'A day of rest · stress -12'),function()y.tx(function()a.Week.restDay()end)end);n=n+57 end
a.bottom(a.go('hero'))end
local function aG()l.own,l.fix,l.cid,l.sel,l.d,l.mode={},{},nil,nil,1,nil;aJ={}end
y.reg('town',{reset=aG,week_end=aO,year_end=function()aJ={}end,extra=function()return{o=l.own,f=l.fix}end,
setExtra=function(W)aG()l.own,l.fix=W.o or{},W.f or{}if(next(l.own)or next(l.fix))and#x.Cities()>0 then _.refresh()end
end,screens={town=dd,town_sum=dc,spots=db,nerves=c9},})
end
