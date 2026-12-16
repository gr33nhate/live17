local E=L17
do
local b=E.V
local M,Q,G,A,V=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local d,aA=b.L,b.roll
local C,dD,au,ad,a0,aZ,bE=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local u=ad.dice
local function H(x)return d(x[1],x[2])end
local function I()return b.elapsed or 0 end
local j
local function aI()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
j=aI()local t={}b.Street=t
function t.get()return j end
local function b_(r)local s=C.Cities()[r or 0];return s and s.country or C.C(b.hero)end
local function aU(r)return j.heat[b_(r)]or 0 end
t.heat=aU
local function at(r,n)local a=b_(r);j.heat[a]=V(aU(r)+(j.cop[r]and n>0 and A(n/2)or n),0,100)end
local function ah(n)j.rep=V(j.rep+n,0,100);if n>0 then b.Odds.xp(Q(12,n*2))end end
t.name=ah
local function aL(g)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(g.inj and-12 or 0)+M(au.craftLevel(g,24)/4)+M(j.rep/8)end
local function aS()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function br()local n=0;for U,o in ipairs(j.gang)do n=n+o.s end;return n end
local function dl()local n=0;for U,x in pairs(j.turf)do if x>=100 then n=n+1 end end;return n end
function t.title()local c=dl()return c>=3 and d(false,'king of the streets')or c>0 and d(false,'boss of a town')or j.rep>=50 and d(false,'people step aside')or j.rep>=20 and d(false,'a known name')or j.rep>0 and d(false,'small fry')or d(false,'clean hands')
end
function t.boss(r)local s=C.Cities()[r]local n=(j.dead[r]or 0)local dd=H(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[aA(r*7,731+n,6)])local dq=H(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[aA(r*11,733+n,7)])
return dd..' '..dq,12+s.class*14+(10-(s.d and s.d.safe or 5))*3+aA(r,735+n,15)end
local function ao(r,c2,dc,c5,cZ)local a=b.Odds.caught(r,14+(cZ or 0))if u(100)>a then return false end
aZ.openCase(r,c2,dc,c5,3);b.Politics.addFame(r,-5);return true
end
local function aT(h,dn)local g=b.person
if b.jailed and b.jailed()then return false end
if g.energy<h+8 then b.err=d(false,'No strength for such a job.');return false end
if j.last==I()then b.err=d(false,'Enough for today. The greedy are caught first.');return false end
return a0.spend(dn)end
local function aX(g,n)g.cash=g.cash+n;j.got=(j.got or 0)+n end
local function cA(ab,n)return G(1,A(n*({0,0.7,1,1.5})[ab+1]))end
function t.pocket()local r,g=C.S(b.hero),b.person
if not aT(8,60)then return false end
return E.tx(function()
j.last=I();j.jobs=j.jobs+1;g.energy=g.energy-8;at(r,3)return b.Hands.gig('purse',{id='purse',c=r,lv=Q(3,C.Cities()[r].class),dark=1,back='street'})end)end
function t.shoplift()local r,g=C.S(b.hero),b.person
if not aT(10,60)then return false end
return E.tx(function()j.last=I();j.jobs=j.jobs+1;g.energy=g.energy-10;at(r,4)return b.Hands.gig('shelf',{id='shelf',c=r,lv=1,dark=1,back='street'})end)end
local function c8()local T,R=b.Gigs.ENDS,b.Gigs.NAMES
R.purse,R.shelf,R.burgle,R.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom'}
T.purse=function(a,ab,K)if ab>0 then local n=cA(ab,3+u(5)+C.Cities()[K.c].class*4);aX(b.person,n);ah(1);return d(false,'The purse held ')..b.dollars(n)..d(false,' and a stranger\'s comb.')end
if a.quit then return d(false,'At least your conscience will sleep.')end
return ao(K.c,d(false,'Pickpocketing'),12,7,22)and d(false,'You were taken to the station, there will be a trial.')or d(false,'You broke free and did not look back for two blocks.')
end
T.shelf=function(a,ab,K)if ab>0 then
local n=cA(ab,5+u(5)+C.Cities()[K.c].class*5);aX(b.person,n);ah(1);b.person.rations=(b.person.rations or 0)+1
return d(false,'The things went for ')..b.dollars(n)..d(false,', and the sausage stayed with you.')..(ab==1 and ao(K.c,d(false,'Shoplifting'),16,8,-6)and d(false,' The owner remembered your face. There will be a trial.')or'')
end
if a.quit then return d(false,'The change was right.')end
return ao(K.c,d(false,'Shoplifting'),16,8,24)and d(false,'The station is across the road. There will be a trial.')or d(false,'You were chased out with a broom. A new one, from the same shop.')
end
T.burgle=function(a,ab,K)if ab>0 then t.enter(K.k,K.c,ab,K.n);K.back='burgle';return d(false,'The door opened. The house sleeps.')end
if a.quit then return''end
return ao(K.c,d(false,'Attempted burglary'),25,9,4)and d(false,'A neighbour with a lantern heard the creak. There will be a trial.')or d(false,'The dog behind the fence kept a tactful silence.')
end
T.big=function(a,ab,K)return t.raid(K.k,K.p,ab,a)end
end
function t.mug()local r,g=C.S(b.hero),b.person
if not aT(16,90)then return false end
j.last=I();j.jobs=j.jobs+1;g.energy=g.energy-16
local i=u(5)j.mark={k=i,n=6+u(8)+C.Cities()[r].class*5+(i==2 and 14 or 0)}
ad.push('st_mug'..i,{m=j.mark.n});b.screen='scene'return true
end
local bn={{{false,'A clerk with a case. He holds it like a child.'},20,'bowler'},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'},10,'top'},
{{false,'A docker after his shift. His shoulders do not fit the lane.'},45,'cap'},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'},15,'scarf'},
{{false,'A retired soldier, marching in step with himself.'},60,'helm'},}for c,o in ipairs(bn)do
ad.add({['st_mug'..c]={must=true,t={false,'The lane'},x=o[1],o={{{false,'Block the way'},function()t.meet(c);return d(false,'You stepped out of the shadow.')end,{'',''}},
c==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
b.Rules.add('mug',{false,'A robbery'},{false,'Fill the stranger\'s fear before his anger.'},{false,'Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
{false,'Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})local cT={{{false,'His hands are shaking.'},{false,'He swallowed and stepped back.'}},
{{false,'He looks around for somebody to call.'},{false,'He glances at the lit street.'}},{{false,'He clenched his fists.'},{false,'He took a step towards you.'}},
{{false,'He slowly reaches into his coat.'},{false,'His hand disappeared in a pocket.'}},}local cQ={{false,'Demand the purse'},{false,'Block the way'},{false,'Lower your tone'},{false,'Hold his arm'}}
function t.meet(c)j.mark=j.mark or{k=c,n=15};j.mark.k=c
j.m={k=c,n=j.mark.n,fear=0,rage=bn[c][2]//4,left=7,cue=u(4),v=u(2)}b.screen='mug'end
local aH={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for w in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do aH[#aH+1]={w..'([ %.])',(w=='нашёл'and'нашла'or w..'а')..'%1'}end
aH[#aH+1]={'Он ','Она '};aH[#aH+1]={' он ',' она '}local function bu(i)if b.ru and j.m and j.m.k==4 then for U,g in ipairs(aH)do i=i:gsub(g[1],g[2])end elseif j.m and j.m.k==4 then i=i:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return i end
function t.mugOdds()local o=j.m;return V(62+A(aL(b.person)/2)+aS()-bn[o.k][2],15,92)end
local function bb(o,aB,bB)bB=bu(bB);o.over,o.win,o.say=true,aB,bB;b.log(d(false,'Night'),bB);return true end
function t.answer(l)
local o,g,r=j.m,b.person,C.S(b.hero)or 1
if not o or o.over then return false end
return E.tx(function()local bC=bn[o.k][2]o.left=o.left-1
if l==5 then o.knife=true;o.fear=o.fear+45;o.rage=o.rage+8+bC//6;o.say=d(false,'The blade caught the light of the lamp.')
elseif l==o.cue then
if u(100)<=t.mugOdds()then o.fear=o.fear+30;o.say=({d(false,'He began to speak more quietly.'),d(false,'There is no way out, and he knows it.'),d(false,'He opened his fists.'),d(false,'It was a whistle. Now you have it.')})[l]
else o.fear=o.fear+10;o.rage=o.rage+10;o.say=d(false,'You read him right, but it came out shaky.')end
else o.rage=o.rage+22+bC//5;o.say=({d(false,'Shouting only made him angry.'),d(false,'You stood in the wrong place and he pushed you away.'),d(false,'He took politeness for weakness.'),d(false,'You grabbed the air.')})[l]end
o.fear,o.rage=Q(100,o.fear),Q(100,o.rage)local a8=o.knife and 2 or 1
if o.rage>=100 then
at(r,8+a8*6)if o.knife and u(100)<=22 then
j.kills=j.kills+1;ah(8);aX(g,o.n);at(r,30);g.stress=V(g.stress+35,0,100);g.mood=V((g.mood or 60)-30,0,100);j.ghost=I()+10+u(20)
local a=ao(r,d(false,'Murder'),200,90,25)if b.Past then b.Past.add(d(false,'A night after which you no longer sleep well.'),true)end
return bb(o,true,d(false,'He threw himself at the knife, fell and did not get up. You have ')..b.dollars(o.n)..d(false,' and his watch. It is still ticking.')..(a and d(false,' You were seen.')or''))
end
ah(-1)if u(100)<=V(40+bC-aL(g)-aS(),10,90)then
local b3=Q(g.cash,A(g.cash*0.15)+u(6));g.cash=g.cash-b3;g.health=G(6,g.health-12-M(bC/4));g.stress=V(g.stress+12,0,100)local a=ao(r,d(false,'Attempted robbery'),30,7,10)
return bb(o,false,d(false,'He was the stronger one. You lie in a puddle')..(b3>0 and d(false,', and your ')..b.dollars(b3)..d(false,' walk away with him.')or'.')..(a and d(false,' Then came the police station.')or''))
end
g.health=G(6,g.health-5)return bb(o,false,d(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(ao(r,d(false,'Attempted robbery'),30,7,0)and d(false,' A block away he found a policeman.')or''))
elseif o.fear>=100 then
at(r,8+a8*8);aX(g,o.n);ah(2+a8);g.stress=V(g.stress+6+a8*5,0,100)local a=ao(r,d(false,'Robbery'),40+o.n,10+a8*9)return bb(o,true,d(false,'He handed the purse over himself. You took ')..b.dollars(o.n)..'. '..(a and d(false,'A policeman stood at the corner.')or d(false,'The steps died away.')))
elseif o.left<=0 then
at(r,8);local bg=u(100)<=b.Odds.run(60)local a=not bg and ao(r,d(false,'Attempted robbery'),30,7,40)return bb(o,false,d(false,'A patrol with lanterns turned the corner. ')..(a and d(false,'You did not get away. A trial follows.')or d(false,'You left through the yards, empty-handed.')))
end
o.cue,o.v=u(4),u(2)return true
end)end
local function cE(m,e,f,h)m.lines(e-15,f+34,30,22,3);m.box(e-15,f+34,30,22)m.path({e-h*9,f+4,e-h*2,f+14,e-h*3,f+26});m.path({e+h*12,f+6,e+h*2,f+10})m.limb(e+h*12,f+16,6,e+h*26,f-6,5,2)
m.shape(m.soft({e-18,f-4,e+18,f-4,e+15,f+36,e-15,f+36},2),2)for c=0,3 do local l=e-13+c*9;m.limb(l,f+2,4.6,l+(c-1.5)*2.4,f-28-({2,7,8,1})[h>0 and c+1 or 4-c],4,2)end
end
local function bT(m,e,f,i)m.path({e+4*i,f+5*i,e+9*i,f+9*i});m.limb(e-18*i,f+13*i,7*i,e+8*i,f+8*i,6*i,2)
for c=0,3 do m.path({e+(-19+c*12)*i,f-2*i,e+(-14+c*12)*i,f-2*i});m.shape(m.soft({e+(-25+c*12)*i,f-(20+(c%3>0 and 4 or 0))*i,e+(-13+c*12)*i,f-(20+(c%3>0 and 4 or 0))*i,e+(-13+c*12)*i,f+8*i,e+(-25+c*12)*i,f+8*i}),2)end
m.lines(e-16*i,f+24*i,34*i,26*i,3);m.box(e-17*i,f+24*i,35*i,26*i)
m.shape(m.soft({e-27*i,f-20*i,e+25*i,f-20*i,e+25*i,f+18*i,e+14*i,f+27*i,e-14*i,f+27*i,e-27*i,f+18*i},2),2)end
function t.hands(m,a,cD)if cD and a==1 then
m.ball(393,262,4);m.ball(401,262,4);m.solid(378,268,38,4);m.shape(m.soft({380,272,414,272,426,306,368,306},2),4)
for c=0,3 do m.limb(352+c*4,318-c*4,6,420+c*6,316-c*5,5,2)end
m.shape(m.soft({340,312,430,310,440,322,412,342,366,344},2),3);m.lines(356,344,44,22,3);m.box(354,344,48,22)elseif cD then bT(m,392,300,1.25);for c=0,9 do local l=c*0.6283;m.path({396+math.cos(l)*50,292+math.sin(l)*46,396+math.cos(l)*(60+c%2*8),292+math.sin(l)*(56+c%2*8)})end
elseif a==1 then cE(m,366,296,1);cE(m,428,302,-1)for h=0,1 do for c=0,2 do local l,p=340+h*114,276+c*16;m.path({l,p,l+(h==0 and-5 or 5),p+4,l,p+8})end end
elseif a==2 then
m.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});m.lamp(396,350,104)
for c=0,8 do local l=c*0.7;m.path({396+math.cos(l)*18,254+math.sin(l)*16,396+math.cos(l)*27,254+math.sin(l)*24})end
for v=0,8 do m.path({330,236+v*15,366,246+v*12})end;for v=0,8 do m.path({336+v%2*14,238+v*15,336+v%2*14,252+v*14})end;m.path({366,232,366,352})
for v=0,2 do for c=0,4 do m.path({336+c*27+v%2*12,354+v*6,350+c*27+v%2*12,354+v*6})end end
elseif a==3 then bT(m,364,292,0.98);bT(m,430,298,0.98)else
m.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for c=0,2 do m.path({386+c*5,296+c*6,396+c*3,290+c*7})end
m.limb(352,352,17,398,304,13,3);m.ball(404,344,4);m.ball(404,360,4)m.path({396,232,392,366});m.lines(332,234,62,132,4);m.slope(396,236,66,128,7)end
end
local function c7()local o,m=j.m,b.Pen
if not o then b.screen='street';return end
if b.Rules.gate('mug')then return end
b.header(d(false,'The lane'),o.over and(o.win and d(false,'it worked')or d(false,'it failed'))or d(false,'moves until the patrol: ')..o.left)local a=o.over and(o.win and 1 or 3)or o.cue
m.show('lane',8,92,471,372,function()
m.mark(m.oval(198,264,82,108,24));m.mark({92,376,112,342,160,328,236,328,286,342,304,376})m.lamp(62,346,214)m.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for h=-1,1,2 do local e=240+h*232
for v=0,12 do local l,p=92+v*20,150+v*12;m.path({e,l,e-h*150,p});for k=0,3 do local s=(k+(v%2)*0.5)/4;if s<1 then m.path({e-h*150*s,l+(p-l)*s,e-h*150*s,l+20+(p+12-l-20)*s})end end end
m.mark({e,92,e-h*150,150,e-h*150,300,e,352})end
for c=0,2 do m.house(206+c*36,300,26+c%2*6,true)end
for v=0,5 do local f=306+v*v*2.6;for c=0,11 do local i=20+v*9;local e=240+(c-5.5+v%2*0.5)*i;m.path({e-i*0.4,f+2,e-i*0.2,f,e+i*0.2,f,e+i*0.4,f+2})end end
end)b.rest()local X=b.oy;b.oy=0
b.Face.who(96,160,2.04,{name='stranger '..o.k..o.n,fem=o.k==4,age=({34,52,41,74,61})[o.k],craftId=({11,16,21,12,14})[o.k]},(a==3 or o.rage>o.fear+25)and 2 or nil)b.rest()b.cut(0,373,480,18);b.ink(8,373,464,2)b.cut(324,226,146,146);b.box(324,226,146,146);b.box(327,229,140,140)
m.show('hands'..a..(o.over and'x'or''),330,232,464,366,function()b.pause(3);t.hands(m,a,o.over)end)b.oy=X
if b.dry then return end
if o.over then
b.wrap(o.say,372,444,28,8)b.btn(8,610,464,68,d(false,'Leave'),function()E.tx(function()j.m=nil;return true end);b.screen='street'end);return
end
b.bar(358,d(false,'Fear'),o.fear,100);b.bar(388,d(false,'Anger'),o.rage,100)local f=b.wrap(o.say and bu(o.say)or'',420,404,21,2)b.bold(16,464,bu(H(cT[o.cue][o.v])),448,21)for c,z in ipairs(cQ)do b.btn(8+(c-1)%2*236,498+M((c-1)/2)*60,228,55,bu(H(z)),function()t.answer(c)end)end
b.btn(8,620,228,54,o.knife and d(false,'The knife is out')or d(false,'Draw a knife'),function()if o.knife then b.err=d(false,'You have no second knife.')else t.answer(5)end end)b.btn(244,620,228,54,d(false,'Step back'),function()E.tx(function()j.m=nil;return true end);b.err=d(false,'You apologised and asked the time.');b.screen='street'end)
b.Rules.mark('mug',440,420)end
t.kit={can=aT,take=aX,warm=at,caught=ao,name=ah,nerve=aL,armed=aS}local cd={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}
function t.recruits(r)local ai,aK={},b.year*12+b.current()for c=1,3 do local N=aA(r*19+c,aK,#cd);local n=H(cd[N]);local bV
for U,o in ipairs(j.gang)do if o.n==n then bV=true end end;for U,o in ipairs(ai)do if o.n==n then bV=true end end
if not bV then ai[#ai+1]={n=n,f=N==4 or N==6 or N==9,s=8+aA(r+c*5,aK+1,22),l=60,c=r}end end
return ai
end
function t.hire(o)local g=b.person;local bO=o.s*2
if#j.gang>=5 then b.err=d(false,'Five is plenty: the table is full.');return false end
if j.rep<5 then b.err=d(false,'"And who are you?" First make a name by deeds.');return false end
if g.cash<bO then b.err=d(false,'An advance: ')..b.dollars(bO)..'.';return false end
return E.tx(function()g.cash=g.cash-bO;j.gang[#j.gang+1]=o;b.err=o.n..d(false,' is with you now.');return true end)end
local bD={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local bI={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function t.big(c,bw)local r,g=C.S(b.hero),b.person
local p,k=bD[c],bI[bw]
if#j.gang<c then b.err=d(false,'People needed: ')..c..'.';return false end
if j.bigDay and I()-j.bigDay<30 then b.err=d(false,'After the last job wait days: ').. 30-(I()-j.bigDay)..'.';return false end
if not aT(35,240)then return false end
return E.tx(function()j.last,j.bigDay=I(),I();j.jobs=j.jobs+1;g.energy=g.energy-35;j.pick=nil
return b.Hands.gig('safe',{id='big',c=r,k=c,p=bw,lv=c,dark=1,back='street'})end)end
function t.raid(c,bw,ab,a)local r,g=C.S(b.hero)or 1,b.person
local p,k=bD[c],bI[bw]local co=a and a.bags or 3
return E.tx(function()if a and not a.alarm and co==0 then at(r,6);return a.quit and d(false,'You left one by one, as you came.')or ao(r,d(false,'An attempted raid'),60,20,10)and d(false,'The watchman remembered your faces. A trial follows.')or d(false,'You left by the roof with nothing.')end
local ar=u(100)<=V(58+br()-p[4]+aL(g)/2-k[2]-M(aU(r)/4)-(a and a.alarm and 34 or 0)+(b.Odds.s(4)-5)*3,6,94)at(r,25+c*10)local i=H(p[1])..'. 'if ar then
local n=A(p[3]*k[3]*(0.35+co*0.25)*(80+u(40))/100);local aF=A(n/(1+#j.gang*0.5));aX(g,aF);ah(6+c*4)
for U,o in ipairs(j.gang)do o.l=Q(100,o.l+10);o.s=Q(60,o.s+2)end
i=i..d(false,'Clean. In all ')..b.dollars(n)..d(false,', your share ')..b.dollars(aF)..'.'else
g.health=G(5,g.health-10-u(15));local o=j.gang[u(#j.gang)]
i=i..d(false,'The bell rang. It was a fight to the corner. ')if o and u(2)==1 then for N,e in ipairs(j.gang)do if e==o then table.remove(j.gang,N);break end end;i=i..o.n..d(false,' did not come back.')end
end
if ao(r,d(false,'Armed raid'),150,45,ar and 0 or 30)then i=i..d(false,' You were identified, a trial follows.')end
b.log(d(false,'Raid'),i)return i
end)end
function t.fight(b9)local r,g=C.S(b.hero),b.person
local aD,bA=t.boss(r)if#j.gang<1 and b9~=3 then b.err=d(false,'Nobody takes the streets alone. Gather people.');return false end
if not aT(28,180)then return false end
return E.tx(function()j.last=I();g.energy=g.energy-28
local cB=br()+aL(g)/2+aS()+(j.turf[r]or 0)/4
local i
if b9==2 then
if u(100)<=b.Odds.calc(34+M(j.rep/3),{{k=5,w=5},{k=4,w=2}})then local n=12+u(10);j.turf[r]=Q(90,(j.turf[r]or 0)+n);i=aD..d(false,' gave up the market. The tea was strong and all hands were on the table.')
else ah(-2);i=aD..d(false,' listened, laughed and poured your tea into the ficus.')end
elseif b9==1 then
at(r,12)if u(100)<=V(50+cB-bA,8,92)then local n=18+u(14);j.turf[r]=Q(100,(j.turf[r]or 0)+n);ah(4);i=d(false,'Two streets are yours. The lamps there are lit at your word now.')
else g.health=G(5,g.health-10-u(12));j.turf[r]=G(0,(j.turf[r]or 0)-10);for U,o in ipairs(j.gang)do o.l=o.l-8 end;i=d(false,'You fell back through the yards. ')..aD..d(false,' did not even leave his house.')end
else
at(r,35)if u(100)<=V(22+cB-bA/2,5,80)then
j.kills=j.kills+1;j.dead[r]=(j.dead[r]or 0)+1;j.turf[r]=Q(100,(j.turf[r]or 0)+45);ah(14);g.stress=V(g.stress+30,0,100);j.ghost=I()+8+u(20)i=aD..d(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if b.Past then b.Past.add(C.title(C.Cities()[r])..d(false,': the old street boss is gone.'),true)end
if ao(r,d(false,'Murder'),200,100,15)then i=i..d(false,' So did the police.')end
elseif u(100)<=22 then g.health,g.alive,g.deathCause=0,false,'violence';g.deathNote=aD..d(false,' was waiting. The chair opposite had been drawn back.');aZ.checkDeathBio();return true
else g.health=G(4,g.health-35);ah(-3);j.vend=I()+5+u(12);i=aD..d(false,' survived and remembers. You had to be stitched up too.')end
end
if(j.turf[r]or 0)>=100 and not j.crown then j.crown=true;if b.Past then b.Past.add(d(false,'The streets of ')..C.title(C.Cities()[r])..d(false,' are yours now.'))end end
b.log(d(false,'Street'),i);b.err=i
return true
end)end
function t.bribe()b.Power.go({k='chief',back='street'})end
function t.income(r)local s=C.Cities()[r];local x=j.turf[r]or 0;return A(x/100*(6+s.class*11)*(x>=100 and 1.4 or 1))end
local function de(g,l)if b.Odds.hit((b.Odds.run(62)))then return d(false,'You ran until the town ended. Then you came back.')end;g.cash=G(0,g.cash-l.m);g.health=G(6,g.health-12);return d(false,'They caught you at the second corner. You lost ')..b.dollars(l.m)..'.'end
local function c0(g,l)if u(100)<=22+aL(g)+aS()then ah(2);local n=u(9);g.cash=g.cash+n;return d(false,'Two are down, the third apologises. They had ')..b.dollars(n)..'.'end
if u(100)<=4 then b.Body.die('crime',d(false,'The wallet should have been given up. It held ')..b.dollars(l.m)..'.');return''end
g.cash=G(0,g.cash-l.m);return b.Body.hurt(g,u(2)==1 and'ribs'or'head',d(false,'There were three. They took ')..b.dollars(l.m)..'.')or d(false,'There were three.')end
ad.add({st_hit={t={false,'A lane without lamps'},x={false,'Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'},o={
{{false,'Give them the wallet'},function(g,l)g.cash=G(0,g.cash-l.m);g.stress=V(g.stress+10,0,100);return d(false,'They took ')..b.dollars(l.m)..d(false,'. One wished you a good evening and seemed to mean it.')end},
{{false,'Run'},de},{{false,'Fight'},c0},{{false,'Talk them out of it'},function(g,l)if b.Odds.hit((b.Odds.talk(C.S(b.hero)or 1,30)))then b.Odds.xp(5);return d(false,'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.')end;g.cash=G(0,g.cash-l.m);g.stress=V(g.stress+6,0,100);return d(false,'"Speaks well. A pity he is rich." They took ')..b.dollars(l.m)..'.'end},
{{false,'Say your name'},function(g,l)if j.rep>=20 then ah(1);return d(false,'Silence. Then they walked you home and carried your bag.')end;g.cash=G(0,g.cash-l.m);return d(false,'The name told them nothing. The wallet told more: ')..b.dollars(l.m)..'.'end}}},
st_home={t={false,'Strange footprints'},x={false,'The door is open, drawers on the floor. The thief finished your soup and washed the plate.'},o={{{false,'Tell the police'},function(g,l)g.cash=G(0,g.cash-l.m);if u(4)==1 then g.cash=g.cash+l.m;return d(false,'Found in a day: the thief came back for the recipe.')end;return d(false,'Stolen: ')..b.dollars(l.m)..d(false,'. The station wrote it down and sighed.')end},
{{false,'Fit a good lock · $6'},function(g,l)g.cash=G(0,g.cash-l.m-6);j.lock=I()+360;return d(false,'Stolen: ')..b.dollars(l.m)..d(false,'. The new lock will guard what is left for a year.')end},
{{false,'Ask in the street'},function(g,l)if j.rep>=15 then return d(false,'By evening it all lay at the door with a note: "wrong address".')end;g.cash=G(0,g.cash-l.m);return d(false,'The street shrugged.')end}}},
st_ghost={t={false,'No sleep'},x={false,'For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'},o={{{false,'Take money to the family'},function(g)local n=Q(g.cash,40);g.cash=g.cash-n;g.mood=V((g.mood or 60)+12,0,100);g.stress=V(g.stress-15,0,100);return d(false,'You left ')..b.dollars(n)..d(false,' at the door. The ticking grew softer.')end},
{{false,'Drink and forget'},{health=-6,mood=4,cash=-4},{false,'You forgot all but that.'}},{{false,'Give yourself up'},function(g)aZ.openCase(C.S(b.hero)or 1,d(false,'Confession'),20,40,2);g.stress=V(g.stress-40,0,100);return d(false,'The detective poured tea. You slept at last, on a chair.')end}}},
st_vend={t={false,'A return visit'},x={false,'At night a stone came through the window, wrapped in a map of the town. Your house is circled.'},o={{{false,'Strike first'},function(g)if u(100)<=35+br()then ah(6);return d(false,'By morning the map had been redrawn.')end;g.health=G(5,g.health-22);return d(false,'They were waiting for just that.')end},
{{false,'Pay for peace · $40'},{cash=-40,stress=-6},{false,'They sent you a new pane. With a letter cut into it.'}},{{false,'Leave for a while'},{stress=6},{false,'A suitcase under the bed was always a good idea.'}}}},
st_kid={t={false,'An apprentice'},x={false,'A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'},o={{{false,'Lead him to school by the ear'},{mood=10,honor=3},{false,'The teacher asked if you had studied here. You had.'}},
{{false,'Let him carry notes'},function()ah(2);return d(false,'He read the notes and corrected the spelling.')end}}},})local function bR(g)if not g.alive or b.noEvents or ad.q[1]or b.jailed and b.jailed()then return end
local r,s=C.S(b.hero),C.city(b.hero)if j.ghost and I()>=j.ghost then j.ghost=nil;ad.push('st_ghost',{});return end
if j.vend and I()>=j.vend then j.vend=nil;if r then ad.push('st_vend',{})end;return end
if not r or s.ghost or not s.d or I()<(j.hit or 12)then return end
local bK=7-s.d.safe
if bK<=0 then return end
if g.cash>=4 and u(1000)<=A(bK*1.5*((j.turf[r]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
j.hit=I()+25;ad.push('st_hit',{m=Q(120,G(3,A(g.cash*(15+u(20))/100)))})
elseif(g.housing=='own'or g.housing=='rent')and g.cash>=10 and I()>(j.lock or 0)and u(1000)<=bK then
j.hit=I()+25;ad.push('st_home',{m=Q(90,G(3,A(g.cash*0.2)))})end
end
local function bj(g,b0)for a,x in pairs(j.heat)do local n=x-(b_(C.S(b.hero))==a and 3 or 8);j.heat[a]=n>0 and n or nil end
if not g.alive then return end
local ay=0
local bY=b.jailed and b.jailed()for r,x in pairs(j.turf)do
ay=ay+t.income(r)if bY or#j.gang==0 or C.S(b.hero)~=r then x=x-(#j.gang>0 and I()%14<7 and 0 or 1)elseif x>=100 then x=101 end
j.turf[r]=x>0 and Q(100,x)or nil
end
for r in pairs(j.cop)do local a=b.Power.chiefFee(r);if g.cash>=a then g.cash=g.cash-a else j.cop[r]=nil end end
local aW=0;for U,o in ipairs(j.gang)do aW=aW+3+M(o.s/8)end
if bY then aW=0;for U,o in ipairs(j.gang)do o.l=o.l-1 end end
j.inc=ay-aW
if g.cash+ay>=aW then g.cash=g.cash+ay-aW else g.cash=0;for U,o in ipairs(j.gang)do o.l=o.l-20 end end
for c=#j.gang,1,-1 do local o=j.gang[c];o.l=Q(100,o.l+(j.inc>0 and 1 or-2))if o.l<=15 then table.remove(j.gang,c);local cG=u(3)==1;if cG then aZ.openCase(C.S(b.hero)or o.c,d(false,'A tip from a former partner'),60,30,5)end
b.log(d(false,'Gang'),o.n..(cG and d(false,' went to the detective and told everything.')or d(false,' left without a word.')))end end
local r=C.S(b.hero)if r and not bY and not b.noEvents and aU(r)>=55 and u(100)<=aU(r)-45 then
aZ.openCase(r,d(false,'Robbery and extortion'),80,25,3);at(r,-30)local i=d(false,'A raid. You were dragged out of bed and given three days until the trial.');b.log(d(false,'Police'),i);if b0 then b0.stopReason=i end
elseif j.rep>=10 and r and u(18)==1 and not ad.q[1]then ad.push('st_kid',{})end
end
local function a4()local g,r=b.person,C.S(b.hero)local s=r and C.Cities()[r];if s and s.ghost then r=nil end
b.header(d(false,'The street'),t.title()..(j.kills>0 and d(false,' · on your conscience ')..j.kills or''))
b.bar(80,d(false,'Street name'),j.rep,100);b.bar(108,d(false,'Police attention'),aU(r),100)b.text(16,134,d(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
b.tabs({d(false,'Jobs'),d(false,'Gang'),d(false,'Districts')})if not r then b.wrap(d(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,d(false,'Pockets'),t.pocket)
b.btn(164,206,152,50,d(false,'A shop'),t.shoplift)b.btn(320,206,152,50,d(false,'A lane'),t.mug)local du,dB=b.Odds.caught(r,14)b.text(16,259,d(false,'Caught: ')..du..d(false,' of 100 · ')..b.Odds.why(dB,2),448,15)b.bold(16,277,d(false,'Break into a house · 2.5 h'),448,17)
for c,z in ipairs(t.DWELL)do b.btn(8+(c-1)%2*236,298+M((c-1)/2)*60,228,54,H(z[1]),function()t.scout(c)end)end
b.bold(16,424,d(false,'A big job with the gang'),448,18)if j.pick then
for c,k in ipairs(bI)do b.btn(8,450+(c-1)*58,464,52,H(k[1]),function()t.big(j.pick,c)end)end
b.btn(8,626,464,52,d(false,'Change your mind'),function()j.pick=nil end)else
for c,p in ipairs(bD)do b.btn(8,450+(c-1)*58,464,52,H(p[1])..d(false,' · people ')..c..d(false,' · up to ')..b.dollars(A(p[3]*1.4)),function()j.pick=c end)end
b.text(16,634,d(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif b.filter==2 then
local f=206
for c,o in ipairs(j.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=o.n,cid=o.c or 1,fem=o.f,craftId=1},o.l<35 and 2 or nil)
b.bold(72,f+6,o.n,200,19);b.text(72,f+32,d(false,'strength ')..o.s..d(false,' · loyalty ')..o.l,270,17)b.btn(352,f+7,112,44,d(false,'Dismiss'),function()E.tx(function()table.remove(j.gang,c)end)end);f=f+63
end
b.text(16,f+2,d(false,'A week gives: ')..b.dollars(j.inc or 0)..d(false,' after shares'),448,17);f=f+28
if#j.gang<5 then
for U,o in ipairs(t.recruits(r))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=o.n,cid=o.c,fem=o.f,craftId=1})b.bold(72,f+6,o.n,200,19);b.text(72,f+32,d(false,'strength ')..o.s..d(false,' · waits in the pub'),270,17)
b.btn(332,f+7,132,44,d(false,'Take · ')..b.dollars(o.s*2),function()t.hire(o)end);f=f+63 end end
end
else
local aD,bA=t.boss(r);local x=j.turf[r]or 0
b.bar(214,C.title(s),x,100)local f=b.wrap(x>=100 and d(false,'The town is yours. While you are here with your people nobody argues.')or d(false,'The street boss: ')..aD..d(false,'. His strength ')..bA..d(false,', yours ')..A(br()+aL(g)/2+aS())..'.',246,444,25,3)+8
if x<100 then
b.btn(8,f,464,56,d(false,'Push his people out'),function()t.fight(1)end)b.btn(8,f+62,464,56,d(false,'Agree on a division'),function()t.fight(2)end)b.btn(8,f+124,464,56,d(false,'Remove the boss...'),function()b.confirm(d(false,'Go for a killing?'),d(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()t.fight(3)end,d(false,'Go'))end)
end
f=f+(x<100 and 190 or 6)b.btn(8,f,464,56,d(false,'Police chief: ')..(j.cop[r]and d(false,'on your side')or b.Power.knownChief(r)==false and d(false,'honest')or d(false,'have a talk')),t.bribe)f=f+70
for a,k in pairs(j.turf)do if f<650 then b.text(16,f,C.title(C.Cities()[a])..': '..k..d(false,' of 100 · income ')..b.dollars(t.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(d(false,'Three towns, and they will call you king of the streets.'),f+4,444,22)end
end
b.bottom(b.back)end
E.reg('street',{wire=c8,reset=function()j=aI()end,day_step=bR,week_end=bj,
extra=function()return j end,setExtra=function(e)j=aI();for c,x in pairs(e)do j[c]=x end end,deal_cards=function(aE)aE[#aE+1]={d(false,'The street: ')..t.title(),function()if j.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=a4,mug=c7},
})
end
do
local b=E.V
local M,Q,G,A,V,ag=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp,E.math.abs
local d,aA=b.L,b.roll
local C,bE,au,ad,a0,D,ac=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local B,S,W,u=ac.G,ac.act,ac.finish,ad.dice
local function H(x)return d(x[1],x[2])end
local function I()return b.elapsed or 0 end
local t={}b.Gigs=t
local j={day=-1,n=0}function t.get()return j end
local function c9(n)return D.has('eye')or D.s(6)>=n end
local cg={{false,'reads the paper'},{false,'looks at the tram'},{false,'adjusts the hat'},{false,'looks at you'}}
B.purse={name={false,'Someone else\'s pocket'}}function B.purse.new(a,aa)local n=3+(aa>=2 and 1 or 0)+(aa>=3 and u(2)-1 or 0)a.p={};for c=1,n do a.p[c]=u(3)end;a.p[u(n)]=4;if n>=5 then local c=u(n);a.p[c]=4 end
a.need,a.got,a.al,a.i,a.left,a.h,a.who=3+(aa>=2 and 1 or 0),0,0,u(n),12+(D.has('pick')and 2 or 0),{},u(9999)
a.h[1]=a.p[a.i]end
local function cv(a)a.i=a.i%#a.p+1;a.left=a.left-1;a.h[#a.h+1]=a.p[a.i];if#a.h>8 then table.remove(a.h,1)end
if a.left<=0 and a.got<a.need then a.quit=1;W(0,d(false,'The tram came and took the purse away together with its owner.'))end end
function B.purse.draw(a,f)local cw=a.p[a.i]b.card(8,f,180,196);b.Face.who(16,f+10,1.55,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local _,ax,aQ=250,f+92,A(54*a.got/a.need)for c=0,2 do b.box(_+40+c,ax-aQ-16+c,100-c*2,80-c*2)end
b.ink(_+82,ax-aQ-4,16,10);b.cut(_+86,ax-aQ-1,8,4)b.cut(_,ax,190,100);for c=0,1 do b.box(_+c,ax+c,188-c*2,100-c*2)end
for c=0,15 do b.ink(_+8+c*11,ax+8,6,2)end;for c=0,7 do b.ink(_+8,ax+14+c*11,2,6);b.ink(_+178,ax+14+c*11,2,6)end
for c=0,8 do b.line(_+24+c*16,ax+92,_+34+c*16,ax+78)end
f=f+208
b.bold(16,f,d(false,'Now he ')..H(cg[cw]),448,23)local s={};for c=1,#a.h do s[c]=H(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[a.h[c]])end
b.wrap(d(false,'So far: ')..table.concat(s,', ')..'.',f+32,444,22,2)
if c9(7)then b.text(16,f+80,d(false,'Your eye tells you: next he ')..H(cg[a.p[a.i%#a.p+1]])..'.',448,17)end
b.bar(f+106,d(false,'Suspicion'),a.al,100)b.text(16,f+134,d(false,'Moves until the tram: ')..a.left..d(false,' · pulled out ')..a.got..'/'..a.need,448,18)
f=f+168
b.btn(8,f,228,70,d(false,'Pull'),S(function()if cw==4 then a.al=a.al+G(18,62-D.s(3)*4-(D.has('soft')and 10 or 0))else a.al=a.al+3 end
a.got=a.got+1
if a.al>=100 then W(0,d(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if a.got>=a.need then W(a.al<15 and 3 or a.al<55 and 2 or 1,d(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
cv(a)end))b.btn(244,f,228,70,d(false,'Watch'),S(function()a.al=G(0,a.al-8);cv(a)end))
b.btn(8,f+76,464,56,d(false,'Walk away empty-handed'),S(function()a.quit=1;W(0,d(false,'You changed your mind. That is a craft too.'))end))end
B.load={name={false,'Loading'}}local a_={
{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},
{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},{'cart',{false,'Load a trailer'},{false,'The owner is in a hurry, the driver is at lunch.'},'load',150,22,0.9,21},
{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},
{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},
{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},
{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the trailer is narrow.'},'load',180,22,1,10,{11,3}},
{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}t.JOB=a_
local function bL(aJ)for U,J in ipairs(a_)do if J[1]==aJ then return J end end end
function t.pay(r,J)return G(2,A((bE.meanWeeklyWage(C.Cities()[r])or 20)/5*J[7]))end
function t.offers(r)local ai,cM,aK={},{},b.current()for c=1,24 do
local N=aA(r*37+c,981+I(),#a_);local J=a_[N];local o=J[9]local bQ=#ai==3
if not cM[N]and b.year>=(J[12]or 0)and(not o or o[1]<=o[2]and aK>=o[1]and aK<=o[2]or o[1]>o[2]and(aK>=o[1]or aK<=o[2]))and(J[10]~=nil)==bQ then cM[N]=true;ai[#ai+1]=J;if#ai==4 then break end end
end
if#ai<4 then for U,J in ipairs(a_)do if J[10]and aA(r+I(),985,4)==1 then ai[#ai+1]=J;break end end end
return ai
end
function t.take(aJ)local g,r,J=b.person,C.S(b.hero),bL(aJ)if not r or not J then return false end
if j.day==I()then b.err=d(false,'One odd job a day. Tomorrow the board is new.');return false end
if g.energy<J[6]+6 then b.err=d(false,'Not enough energy. Get some sleep.');return false end
if ac.cur and not ac.cur.stars then b.screen='hands';return false end
if not a0.spend(J[5])then return false end
return E.tx(function()j.day=I();g.energy=g.energy-J[6];g.satiety=G(0,g.satiety-5)
local aa=au.craftLevel(g,J[8])>=45 and 3 or au.craftLevel(g,J[8])>=15 and 2 or 1
return ac.gig(J[4],{id=aJ,c=r,lv=aa,dark=J[10]and 1 or nil,back='gigs'})end)end
t.ENDS,t.NAMES={},{}E.mods.street.wire()function t.title(a)local J=bL(a.gig.id);return J and H(J[2])or t.NAMES[a.gig.id]and H(t.NAMES[a.gig.id])or nil end
function t.done(a,ab)local K,g=a.gig,b.person
if t.ENDS[K.id]then return t.ENDS[K.id](a,ab,K)or''end
local J=bL(K.id);if not J then return''end
j.n=j.n+1
local n=A(t.pay(K.c,J)*({0.25,0.75,1,1.35})[ab+1]*(D.has('deft')and 1.25 or 1))if a.quit then n=0 end
g.cash=g.cash+n
local i=n>0 and d(false,'Paid ')..b.dollars(n)..'. 'or d(false,'Not paid. ')local aQ=({0,1,2,3})[ab+1];if aQ>0 then au.gainCraft(g,J[8],aQ);i=i..au.craftName(J[8])..' +'..aQ..'. 'end
if ab==3 then g.mood=Q(100,(g.mood or 60)+6);if not J[10]then b.Politics.addFame(K.c,2);i=i..d(false,'People talk of you. ')end end
if J[10]then
local z=J[10];b.Street.name(1)local dp=D.caught(K.c,z[2]+(ab==0 and 14 or ab==3 and-8 or 0))if D.hit(dp)then b.EduLaw.openCase(K.c,H(z[1]),z[3],z[4],4);b.Politics.addFame(K.c,-6);i=i..d(false,'In the evening a policeman came. There will be a trial.')else i=i..d(false,'Nobody saw a thing.')end
end
b.log(d(false,'Odd job'),H(J[2])..(n>0 and': '..b.dollars(n)or'')..'.')return i
end
function t.leave(K)if ac.kept then ac.cur=ac.kept;ac.kept=nil end;b.screen=K.back or(C.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local cc={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in papers'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
t.GAME=cc
local function a4()local r=C.S(b.hero);local s=r and C.Cities()[r]if not s or s.ghost then b.screen='map';return end
b.header(d(false,'Odd jobs'),C.title(s)..d(false,' · the board changes every day'))local f=b.wrap(j.day==I()and d(false,'You have done your share today. New papers tomorrow.')or d(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for U,J in ipairs(t.offers(r))do
b.card(8,f,464,114,function()t.take(J[1])end)b.bold(20,f+8,H(J[2]),330,20);b.bold(352,f+8,d(false,'up to ')..b.dollars(A(t.pay(r,J)*1.35)),112,19)b.wrapAt(H(J[3]),20,f+36,436,21,2)local O=J[5]/60;b.text(20,f+88,(O%1==0 and M(O)or M(O)..(b.ru and',5'or'.5'))..d(false,' h · energy -')..J[6]..' · '..H(cc[J[4]])..(J[10]and d(false,' · caught: ')..D.caught(r,J[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,d(false,'Seasonal work'),b.go('season_work'))b.bottom(b.go('go_walk'))end
local function bR()local a=ac.cur;if a and a.gig and not a.stars and I()>=(a.day or 0)+1 then a.quit=1;ac.finish(0,d(false,'Time ran out and the job fell apart by itself.'));ac.cur=nil end end
local function bj(g,b0)local r=C.S(b.hero);local s=r and C.Cities()[r]if not g.alive or not s or s.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and g.cash<6 and g.health>15 then
local n=G(5,A((bE.meanWeeklyWage(s)or 20)*(0.3+D.s(1)*0.02)))
g.cash=g.cash+n;g.energy=G(10,g.energy-12)if I()>=(j.poor or 0)then j.poor=I()+28;b.log(d(false,'Day labour'),d(false,'No money left. You unloaded wagons for ')..b.dollars(n)..d(false,' a week. Enough for bread, not for dreams.'))end
end
if g.cash<12 and g.health<45 and I()>=(j.bed or 0)then
j.bed=I()+35;g.illness=G(0,(g.illness or 0)-2);au.heal(g,22)b.log(d(false,'The charity ward'),d(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
E.reg('gigs',{week_end=bj,reset=function()j={day=-1,n=0}end,day_step=bR,extra=function()return j end,setExtra=function(e)j={day=-1,n=0};for c,x in pairs(e or{})do j[c]=x end end,deal_cards=function(aE)local r=C.S(b.hero);if r and not C.Cities()[r].ghost then aE[#aE+1]={d(false,'Odd jobs: today\'s board'),b.go('gigs')}end end,
screens={gigs=a4},})
end
do
local b=E.V
local M,Q,G,A,V=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local d,aA=b.L,b.roll
local C,au,ad,a0,D=b.World,b.Hero,b.Scene,b.Week,b.Odds
local u=ad.dice
local function H(x)return d(x[1],x[2])end
local function I()return b.elapsed or 0 end
local t={}b.Ring=t
local j
local function aI()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
j=aI()function t.get()return j end
local az={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}t.KIND=az
local bG={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local ch={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local cX={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function b6(q)return q.k==2 and ch[2]or ch[1]end
function t.foe(aj)local n=Q(9,j.r[aj]+1);return n,bG[n],2+n*1.05+(aj==3 and 0.5 or 0)end
function t.prize(r,aj)local n=t.foe(aj);local dA=b.Civic.meanWeeklyWage(C.Cities()[r])or 20;return G(3,A(dA/5*(0.8+n*0.45)*az[aj][6]*(0.8+D.s(5)*0.04)))end
function t.can(aj)local g,r=b.person,C.S(b.hero);local s=r and C.Cities()[r]if not s or s.ghost then return false,d(false,'There is nobody to fight here.')end
if s.class<az[aj][4]then return false,d(false,'This town has no ring.')end
if I()-j.last<5 then return false,d(false,'The bruises are still there. Days to the next fight: ').. 5-(I()-j.last)..'.'end
if b.Maim and b.Maim.any(g)then return false,d(false,'The doctor at the door shook your shoulder: no ring for you.')end
if g.inj then return false,d(false,'They will not let you in with an injury.')end
if g.health<45 then return false,d(false,'The doctor at the door shakes his head: health below 45.')end
if g.energy<35 then return false,d(false,'You need at least 35 energy.')end
return true
end
function t.start(aj,bh)local ar,o=t.can(aj);local g,r=b.person,C.S(b.hero)if not ar then b.err=o;return false end
bh=bh or 0
if g.cash<bh then b.err=d(false,'Not enough for the stake.');return false end
if not a0.spend(120)then return false end
return E.tx(function()local n,aG,b4=t.foe(aj)local c4=au.craftLevel(g,24)g.cash=g.cash-bh;g.energy=g.energy-22;j.last=I()j.f={k=aj,c=r,n=n,lv=b4,st=bh,pay=t.prize(r,aj),rd=1,ex=1,hp=60+D.s(2)*5+D.s(1)*2,br=50+D.s(2)*6,ehp=A(60+b4*7),ebr=A(50+b4*6),pt=0,ept=0,cr=c4,
say=H(aG[1])..d(false,': ')..H(aG[2])..'.'}j.f.mh,j.f.mb,j.f.meh,j.f.meb=j.f.hp,j.f.br,j.f.ehp,j.f.ebr
t.think();b.screen='fight';return true
end)end
function t.think()local q=j.f
local dy=q.ebr<25
q.m=dy and({3,3,1,4})[u(4)]or({1,1,2,2,2,3,4,q.ehp<q.meh*0.4 and 3 or 1})[u(8)]
q.tl=u(100)<=V(44+D.s(6)*5+(D.has('eye')and 12 or 0)-q.n*2,40,96)and q.m or u(4)end
local cV={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local cb={7,13,-9,5}function t.act(o)local q,g=j.f,b.person
if not q or q.over then return false end
return E.tx(function()local w=az[q.k][3]local c=cV[o][q.m]local l,p=c[1],c[2]if o==4 and D.has('duck')and q.m~=4 then p=p*0.4;l=l+0.15 end
local aF=(D.s(1)*w[1]+D.s(3)*w[3]+D.s(2)*0.3*w[2])*0.95+q.cr/14+3
local bW=q.lv*2.15+4
if q.br<15 then aF=aF*0.6 end;if q.ebr<15 then bW=bW*0.6 end
if D.has('fist')then aF=aF*1.25 end
l,p=A(l*aF*(80+u(40))/100),A(p*bW*(80+u(40))/100*(1-(D.s(3)-5)*0.03))q.ehp,q.hp=G(0,q.ehp-l),G(0,q.hp-p);q.pt,q.ept=q.pt+l,q.ept+p
q.br=V(q.br-cb[o],0,q.mb);q.ebr=V(q.ebr-cb[q.m],0,q.meb)local dk=b.lower(H(b6(q)[q.m]))q.say=d(false,'You: ')..b.lower(H(b6(q)[o]))..d(false,'. He: ')..dk..'. '..(l>0 and p>0 and d(false,'Both got it: he lost ')..l..d(false,', you ')..p..'.'or l>0 and d(false,'A hit! He lost ')..l..'.'or p>0 and d(false,'You took ')..p..'.'or d(false,'The public wants its money back.'))
if q.ehp<=0 then return t.over(true,true)elseif q.hp<=0 then return t.over(false,true)end
q.ex=q.ex+1
if q.ex>5 then q.ex=1;q.rd=q.rd+1;q.br=Q(q.mb,q.br+18+D.s(2)*2);q.ebr=Q(q.meb,q.ebr+24);q.hp=Q(q.mh,q.hp+D.s(2))if q.rd>3 then return t.over(q.pt>q.ept,false)end
q.say=q.say..d(false,' The gong. Round ')..q.rd..'.'end
t.think();return true
end)end
function t.yield()if not j.f or j.f.over then return false end;return E.tx(function()return t.over(false,false)end)end
function t.over(aB,bZ)local q,g=j.f,b.person
local i
q.over,q.win=true,aB
b.Politics.addFame(q.c,q.k<3 and(aB and 3 or 1)or 0)au.gainCraft(g,24,aB and 3 or 1);D.grow(q.k==2 and 1 or 3,8);D.grow(2,6);D.xp(aB and 8+q.n*4 or 5)local bX=A((1-q.hp/q.mh)*26*az[q.k][5]*(D.has('nine')and 0.7 or 1))g.health=G(6,g.health-bX)
if aB then
j.w=j.w+1;j.r[q.k]=Q(9,j.r[q.k]+1);local n=q.pay+q.st*2;g.cash=g.cash+n;j.won=j.won+n
g.mood=Q(100,(g.mood or 60)+12)i=(bZ and d(false,'He lies there counting the lamps. ')or d(false,'The referee raised your hand. '))..d(false,'Yours: ')..b.dollars(n)..'.'
if q.n==9 and not j.ch[q.k]then j.ch[q.k]=true;if b.Past then b.Past.add((q.k==3 and d(false,'First in the cellars of the land: ')or d(false,'Champion of the country: '))..b.lower(H(az[q.k][1]))..'.',true)end;i=i..d(false,' You are the champion!')end
else
j.l=j.l+1;if j.r[q.k]>0 and u(2)==1 then j.r[q.k]=j.r[q.k]-1 end
local n=q.k<3 and A(q.pay*0.3)or 0;g.cash=g.cash+n
i=(bZ and d(false,'The ceiling was closer than you thought. ')or d(false,'The referee raised the other hand. '))..(n>0 and d(false,'For courage ')..b.dollars(n)..'.'or'')
if bZ and u(100)<=20+q.n*3+(q.k==3 and 20 or 0)-(D.has('nine')and 15 or 0)and b.Body then local o=b.Body.hurt(g,({'ribs','head','arm'})[u(3)],d(false,'The fight ended before the blow did.'));if o then i=i..' '..o end end
end
if bX>0 then i=i..d(false,' Health -')..bX..'.'end
if q.k==3 then
if b.Street then b.Street.name(aB and 2 or 1)end
if D.hit(M(D.caught(q.c,8)/2))then b.EduLaw.openCase(q.c,d(false,'Illegal fights'),A(20+q.pay),8,5);i=i..d(false,' A raid! Everyone was written down, there will be a trial.')end
end
b.log(H(az[q.k][1]),H(bG[q.n][1])..': '..(aB and d(false,'a win')or d(false,'a loss'))..'.')q.say=i
return true
end
ad.add({ring_fix={t={false,'An offer before the fight'},x={false,'He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'},o={
{{false,'Take it and go down'},function(g,l)g.cash=g.cash+l.m;j.l=j.l+1;j.last=I();for c=1,3 do j.r[c]=G(0,j.r[c]-1)end;b.Politics.addFame(C.S(b.hero),-6);g.mood=G(0,(g.mood or 60)-12);return d(false,'You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.')end},
{{false,'Refuse'},function(g)b.Politics.addFame(C.S(b.hero),4);if D.hit(D.prey()/3)then g.health=G(8,g.health-16);return d(false,'On Sunday three of them met you. But on Saturday you won.')end;return d(false,'He shrugged and put his money on you.')end},
{{false,'Take the money and win'},function(g,l)if D.hit((D.fight(38)))then g.cash=g.cash+l.m*2;j.w=j.w+1;j.last=I();if b.Street then b.Street.get().vend=I()+4+u(8)end;return d(false,'You won and were paid twice. At night somebody was silent under your windows for a long time.')end;g.health=G(8,g.health-18);j.l=j.l+1;j.last=I();return d(false,'You were beaten fairly, which hurts the most.')end}}}})
local function bj(g)if not g.alive or b.noEvents or ad.q[1]or j.w<3 or I()-j.last>40 or not C.S(b.hero)then return end
if u(9)==1 then local n=15+j.w*4;ad.push('ring_fix',{n=b.dollars(n),m=n})end
end
local cR={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bs={}local function db(e,f,z,aN,bp,cF)local b={ink=function(l,p,w,O)cF(l,p,w,O,1)end,cut=function(l,p,w,O)cF(l,p,w,O,0)end}local h=aN==4 and-16 or aN==2 and 10 or aN==3 and-4 or 0
local Z=cR[aN]local function am(b2,Y,cr,dr,cx)
local bg={}local function cu(k)if cx==1 then b.ink(k[1],f+k[3],k[2],k[4])else b.cut(k[1],f+k[3],k[2],k[4])end end
local a9,bx={},{}for c=1,#b2 do
local k=b2[c];local l,p={},{};a9[c],bx[c]=l,p
for n=0,8 do
local s=n/8;local bP=k[2]+(k[5]-k[2])*s;local bf=k[3]+(k[6]-k[3])*s+dr;local P=k[1]+(k[4]-k[1])*s
if bf>0 then
for v=G(Y,Y+2*M((bP-bf-Y)/2)),Q(cr,M(bP+bf)),2 do
local O=v-bP;local w=bf*bf-O*O
if w>0 then w=w^0.5;if not l[v]or P-w<l[v]then l[v]=P-w end;if not p[v]or P+w>p[v]then p[v]=P+w end end
end
end
end
end
E.V.pause(12)for v=Y,cr,2 do
local i={}
for c=1,#b2 do local l=a9[c][v];if l then
local n=#i+1;while n>1 and i[n-1][1]>l do i[n]=i[n-1];n=n-1 end
i[n]={l,bx[c][v]}end end
local n,N=1,0
while n<=#i do
local l,p=i[n][1],i[n][2]while i[n+1]and i[n+1][1]<=p do n=n+1;p=G(p,i[n][2])end
n=n+1
local _,w=A(z>0 and e+l or e-p),G(1,A(p-l))
N=N+1
if cx<3 then
local k=bg[N]if k and k[3]+k[4]==v and math.abs(k[1]-_)<=1 and math.abs(k[2]-w)<=2 and k[4]<8 then k[4]=k[4]+2
else if k then cu(k)end;bg[N]={_,w,v,2}end
elseif v%6==0 then local y=G(2,A(w*0.42));b.ink(z>0 and _ or _+w-y,f+v,y,1)end
end
end
for U,k in pairs(bg)do cu(k)end
end
local ba={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,h*0.5,30,15},{h*0.5,30,15,h,6,18},{h-8,2,9,h+12,2,9},{h+2,-6,8,h*1.2+6,-20,7},{h*1.3+7,-32,15,h*1.3+11,-22,10},{h*1.3+21,-27,3,h*1.3+24,-24,3}}
local an={{Z[7]+h,Z[8],9,Z[9]+h-4,Z[10],7},{Z[9]+h,Z[10],11,Z[9]+h+4,Z[10],11}}local a1={{Z[1]+h,Z[2],10,Z[3]+h,Z[4],7},{Z[3]+h,Z[4],7,Z[5],Z[6],6},{Z[5],Z[6],12,Z[5]+5,Z[6],11}}if bp then
am(an,-20,30,2,2);am(an,-20,30,0,1)am(ba,-50,144,2,2);am(ba,-50,144,0,1)
am(a1,-36,32,3,2);am(a1,-36,32,0,1)for c=0,5 do b.cut(e+(h*0.6-14+c)*z-(z<0 and 10 or 0),f+12+c*5,10,1)end
b.cut(e-16,f+48,32,3);b.cut(e+14*z-1,f+54,3,18);for c=0,3 do b.cut(e+17*z-(z<0 and 6 or 0),f+74+c*5,6,1)end
b.cut(e+A(h*1.3+15)*z-2,f-32,4,2)
for c=0,3 do b.cut(A(e+(Z[5]+2)*z)-4,A(f+Z[6]-7+c*2),7-c,1)end
else
am(an,-20,30,2,1);am(an,-20,30,0,2)am(ba,-50,144,2,1);am(ba,-50,144,0,2);am(ba,-14,138,-1,3)b.ink(e-15,f+50,30,22)b.ink(e+A(h*1.3+15)*z-2,f-33,4,3)
local av=e+A(h*1.3+4)*z;for c=0,11 do local w=M((225-(14-c*2)^2)^0.5);local y=c<4 and w*2-c*2 or 12-c;b.ink(z>0 and av+2-w or av-2+w-y,f-46+c*2,y,2)end
am(a1,-36,32,2,1);am(a1,-36,32,0,2);am(a1,-36,32,-1,3)end
end
local function cq(e,f,z,aN,bp)
local ap=aN+(bp and 10 or 0)+(z>0 and 100 or 0)local g=bs[ap]if not g then
g={};local n=0
db(e,f,z,aN,bp,function(l,p,w,O,a)g[n+1],g[n+2],g[n+3],g[n+4],g[n+5]=l,p,w,O,a;n=n+5 end)bs[ap]=g
end
if b.dry then return end
for c=1,#g,5 do if g[c+4]==1 then b.ink(g[c],g[c+1],g[c+2],g[c+3])else b.cut(g[c],g[c+1],g[c+2],g[c+3])end end
end
local function da()local q=j.f
if not q then b.screen='ring';return end
if not q.over and b.Rules.gate('fight')then return end
local aG=bG[q.n]b.header(H(az[q.k][1]),q.over and(q.win and d(false,'a win')or d(false,'a loss'))or d(false,'round ')..q.rd..d(false,' of 3 · exchange ')..q.ex..d(false,' of 5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,H(aG[1]),224,18)local function bo(e,f,x,o,bQ)b.box(e,f,220,14);local n=A(216*x/G(1,o));if bQ then b.ink(e+2,f+2,n,10)else for k=0,n-2,4 do b.ink(e+2+k,f+2,2,10)end end end
bo(16,90,q.hp,q.mh,true);bo(244,90,q.ehp,q.meh,true);bo(16,108,q.br,q.mb);bo(244,108,q.ebr,q.meb)
b.text(16,124,d(false,'strength ')..q.hp..d(false,' · breath ')..q.br,220,15);b.text(244,124,d(false,'strength ')..q.ehp..d(false,' · breath ')..q.ebr,224,15)b.Pen.hall(q.k)cq(162,248,1,q.pose or 3,true);cq(318,248,-1,q.over and 3 or q.tl,false)
if b.dry then return end
if q.over then
b.wrap(q.say,424,444,27,6)b.btn(8,610,464,70,d(false,'Leave the hall'),function()E.tx(function()j.f=nil end);b.screen='ring'end);b.backFn=function()E.tx(function()j.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(q.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,d(false,'He ')..H(cX[q.tl])..'.',448,18)for c,n in ipairs(b6(q))do b.btn(8+(c-1)%2*236,514+M((c-1)/2)*60,228,54,H(n),function()q.pose=c;t.act(c)end)end
b.btn(8,638,464,48,d(false,'Give up'),t.yield)
b.bottom(function()b.err=d(false,'One leaves the ring after the gong.')end)end
local function a4()if j.f then b.screen='fight';return end
if next(bs)then bs={}end
local r=C.S(b.hero);local s=r and C.Cities()[r]if not s or s.ghost then b.screen='map';return end
b.header(d(false,'Fights'),d(false,'wins ')..j.w..d(false,' · losses ')..j.l..(j.won>0 and d(false,' · earned ')..b.dollars(j.won)or''))b.text(16,68,d(false,'Strength ')..D.s(1)..d(false,' · endurance ')..D.s(2)..d(false,' · dexterity ')..D.s(3)..d(false,' · drill ')..au.craftLevel(b.person,24),448,17)
local f=94
for c,k in ipairs(az)do
local n,aG,aa=t.foe(c);local ar,o=t.can(c)b.card(8,f,464,172);b.Face.who(14,f+8,0.72,{name='foe'..n..c,cid=1,fem=false,age=22+n*2,craftId=3})b.bold(104,f+8,H(k[1])..(j.ch[c]and d(false,' · champion')or d(false,' · rung ')..n..d(false,' of 9')),360,19)
b.wrapAt(H(k[2]),104,f+34,356,19,2)b.text(104,f+76,H(aG[1])..d(false,', power ')..A(aa)..d(false,' · prize ')..b.dollars(t.prize(r,c)),360,16)if ar then
b.btn(14,f+106,222,58,d(false,'Step in'),function()t.start(c,0)end)local cI=G(2,M(Q(b.person.cash,t.prize(r,c)*2)))
if b.person.cash>=2 then b.btn(244,f+106,222,58,d(false,'With a stake ')..b.dollars(cI),function()t.start(c,cI)end)end
else b.wrapAt(o,20,f+112,436,22,2)end
f=f+180
end
b.text(16,f+4,d(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
b.bottom(b.back)end
E.reg('ring',{reset=function()j=aI()end,week_end=bj,extra=function()return j end,setExtra=function(e)j=aI();for c,x in pairs(e or{})do j[c]=x end;for c=1,3 do j.r[c]=j.r[c]or 0 end end,deal_cards=function(aE)local r=C.S(b.hero);if r and not C.Cities()[r].ghost then aE[#aE+1]={d(false,'Boxing, wrestling, cellar fights'),b.go('ring')}end end,
screens={ring=a4,fight=da},})
end
do
local b=E.V
local M,Q,G,A,V,ag=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp,E.math.abs
local d=b.L
local C,ad,bl,D,ac,m,L,af=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local B,S,W,u=ac.G,ac.act,ac.finish,ad.dice
local function H(x)return d(x[1],x[2])end
local ak,al,aw=math.sin,math.cos,math.pi
B.cut={name={false,'An operation'},at={438,412}}af.add('cut',B.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'The big button does the next step. After a step vessels open: the more drops beside one, the more blood is lost each move. Tap a vessel to put a clamp on. Tap again to tie it, and the clamp is free. There are only two clamps.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and weaken twice as fast. The more strength is left, the better.'})
local ca={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local cW={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local aR={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function B.cut.new(a,aa)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=aa,u(#ca),100,0,{},2,2,17+aa,0
for c=1,#aR do a.v[c]=0 end
a.s={}end
local function bM(a)local n=2;for c=1,#aR do if a.v[c]==2 then n=n-1 end end;return n end
B.cut.clamps=bM
local function cy(a)local n=0;for c=1,#aR do if a.v[c]==1 then n=n+a.s[c]*2 end end;return n+(a.sleep<=0 and 8 or 0)end
local function bv(a)local n=cy(a);a.blood=a.blood-n;a.lost=a.lost+n
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=d(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if u(10)<=4 then if b.Politics then b.Politics.addFame(C.S(b.hero)or 1,-3)end;W(0,d(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else W(0,d(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
function B.cut.step(a)if a.st>=3 then for c=1,#aR do if a.v[c]==1 or a.v[c]==2 then b.err=d(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then W(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,d(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local n=({1,2,1,0})[a.st]+(a.st<4 and u(4)<a.lv and 1 or 0)
for U=1,n do local a7={};for c=1,#aR do if a.v[c]==0 then a7[#a7+1]=c end end
if#a7>0 then local c=a7[u(#a7)];a.v[c]=1;a.s[c]=u(3)end end
bv(a)end
function B.cut.tap(a,c)if a.v[c]==1 then
if bM(a)==0 then b.err=d(false,'Both clamps are in use. Tie a vessel and one is free.');return end
a.v[c]=2;a.msg=d(false,'The clamp holds.')else a.v[c]=3;a.msg=d(false,'Tied.')end
bv(a)end
local function ds(a)local e,f=240,284;local i=a.st
local l,p=({[0]=0,122,140,140,122})[i],({[0]=0,26,62,62,24})[i]local function b1(g,k)local s={};for c=0,11 do local h=c/12*2*aw;s[#s+1]=e+g*al(h);s[#s+1]=f+k*ak(h)*(ag(al(h))>0.8 and 0.7 or 1)end;return m.soft(s,1)end
if i==2 or i==3 then
for h=-1,1,2 do for k=-1,1,2 do local av=e+k*62
m.shape({av-5,f+h*44,av+5,f+h*44,av+5,f+h*112,av-5,f+h*112},2);m.shape({av-15,f+h*112,av+15,f+h*112,av+15,f+h*119,av-15,f+h*119},1)end end
if i==2 then
local c=a.case
if c==1 then m.shape({e-8,f+4,e+14,f-4,e+40,f+4,e+56,f+20,e+48,f+28,e+30,f+14,e+8,f+10,e-4,f+14},3,2)
elseif c==2 then m.shape({e-20,f+18,e-2,f-24,e+8,f-8,e+26,f-18,e+12,f+22},4)elseif c==3 then for k=0,4 do m.ball(e+al(k*1.26)*13,f+ak(k*1.26)*9,2)end;m.ball(e,f,24,2,17)elseif c==4 then m.ball(e+4,f+2,17,3);else m.shape({e-26,f+6,e-14,f-18,e+12,f-20,e+28,f-2,e+18,f+18,e-10,f+20},3,2)end
end
for k=-2,2 do local P=e+k*44;m.shape({P-30,f+26,P-26,f+2,P,f-10+k%2*8,P+26,f+4,P+30,f+28,P,f+38},3,2)end
for k=-1,1 do local P=e+k*50;m.shape({P-32,f-8,P-24,f-34,P+4,f-42,P+30,f-30,P+32,f-6,P,f+2},3,2)end
end
if i>0 then
if i==4 then for c=-4,4 do local P=e+c*24;m.path({P-5,f-13,P+5,f+13});m.path({P+5,f-13,P-5,f+13})end;m.path({e-110,f,e-40,f+2,e+40,f-2,e+110,f})end
m.shape(b1(l,p),i==1 and 4 or i==4 and 2 or 1)m.shape(b1(l+7,p+7),2);m.shape(b1(l+16,p+15),4)else for c=0,11 do local F=e-118+c*21;m.path({F,f+ak(c*0.6)*2,F+11,f+ak(c*0.6+0.3)*2})end end
for h=-1,1,2 do m.path({e+h*30,f-104,e+h*80,f-98,e+h*128,f-80,e+h*164,f-50});m.path({e+h*150,f+70,e+h*176,f+40,e+h*186,f+8})end
m.shape(m.oval(e,f,208,122,26),2)for c=0,43 do local h=c/44*2*aw;local v=1.06+c%3*0.07;m.path({e+al(h)*212,f+ak(h)*126,e+al(h+0.04)*212*v,f+ak(h+0.04)*126*(v+0.03)})end
m.mark(m.oval(e,f,216,129,26))L.hatch(8,152,472,152,472,418,8,418,12);m.box(8,152,463,266)
end
function B.cut.draw(a,f)b.bar(f-4,d(false,'Strength'),a.blood,100);b.bar(f+26,d(false,'Sleeps, moves'),a.sleep,20)local X=b.oy
m.show('cut'..a.st..a.case,8,152,471,418,function()ds(a)end)b.oy=0
for c,i in ipairs(aR)do if a.v[c]>0 then
local e,y=240+i[1],284+i[2]for k=-20,20,2 do local w=A((1-(k/22)^2)^0.5*27);b.cut(e-w,y+k,w*2,2)end
for k=0,4 do b.g:polyline({e-25,y-7+k,e-8,y-3+k,e+6,y-1+k,e+25,y+5+k})end
for k=0,2 do b.g:polyline({e-4,y-2+k,e+4,y-11+k,e+12,y-15+k});b.g:polyline({e+4,y+2+k,e-3,y+10+k,e-10,y+13+k})end
if a.v[c]==1 then
for k=0,1 do local g={};for h=0,24 do g[#g+1]=A(e+al(h*aw/12)*(29+k));g[#g+1]=A(y+ak(h*aw/12)*(22+k))end;b.g:polyline(g)end
for k=1,a.s[c]do local l=e+(k-(a.s[c]+1)/2)*15;b.cut(l-7,y+23,14,20);for v=0,7 do local w=v<5 and 2+v*2 or 14-v;b.ink(l-M(w/2),y+25+v*2,w,2)end end
elseif a.v[c]==2 then
for k=0,2 do b.line(e-12+k,y-26,e+5+k,y+10);b.line(e+12+k,y-26,e-5+k,y+10)end
for h=-1,1,2 do local g={};for v=0,8 do g[#g+1]=A(e+h*15+al(v*0.7854)*7);g[#g+1]=A(y-32+ak(v*0.7854)*7)end;b.g:polyline(g)end
else for k=-2,2 do b.line(e+k*2-2,y-9,e+k*2+2,y+9)end end
if a.v[c]<3 then b.hit(e-34,y-30,68,62,S(function()B.cut.tap(a,c)end),'vessel '..c)end
end end
b.oy=X
f=408
local n=cy(a)b.wrap((a.msg and a.msg..' 'or'')..(n>0 and d(false,'Lost each move: ')..n..'. 'or'')..d(false,'Free clamps: ')..bM(a)..'.',f,412,22,2)
local i=cW[a.st+1]b.btn(8,462,464,66,a.st+1 ..d(false,' of 5. ')..H(i)..(a.st==2 and H(ca[a.case])or''),S(function()B.cut.step(a)end))b.btn(8,536,228,60,d(false,'Drip · ')..a.drip,S(function()if a.drip>0 then a.drip=a.drip-1;a.blood=Q(100,a.blood+20);a.msg=d(false,'The cheeks grew pink.');bv(a)else b.err=d(false,'No drips left.')end end))
b.btn(244,536,228,60,d(false,'Ether · ')..a.ether,S(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=Q(20,a.sleep+5);a.blood=a.blood-4;a.msg=d(false,'Even breath, a fainter pulse.');bv(a)else b.err=d(false,'The ether has run out.')end end))
b.text(16,604,d(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
B.tune={name={false,'A melody'},at={440,67}}af.add('tune',B.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local ci={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function B.tune.new(a,aa)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[aa],0,0,{},1
local c=u(5);for N=1,a.last do a.q[N]=c;local i=u(4)==1 and 2 or 1;c=c+(u(2)==1 and i or-i);if c<1 then c=1+i elseif c>5 then c=5-i end end
end
local function dt()
for h=-1,1,2 do local e=240+h*222
m.shape({e-3,128,e,118,e+3,128,e,133},1,1);m.solid(e-3,135,6,20);m.shape({e-9,151,e+9,151,e+5,158,e-5,158},3);m.path({e,158,e,168,e-h*6,172})end
for c=0,4 do local e=54+c*93;m.path({e,136,e,356})end
m.box(22,130,436,228);m.box(17,126,446,237)
m.lines(8,120,464,6,2);m.box(8,116,464,11)m.lines(8,364,464,12,2);m.box(8,363,464,14)end
function B.tune.draw(a,f)b.text(16,f-4,d(false,'Notes: ')..a.n..d(false,' of ')..a.last..d(false,' · mistakes ')..a.bad..d(false,' of 3'),400,19)
m.show('piano',8,114,471,380,dt)local X=b.oy;b.oy=0
local aq=a.look and a.q or a.put;local n=a.look and a.n or#a.put
local _,bc
for c=1,n do
local e,y=54+(aq[c]-1)*93,152+M((c-1)*190/G(1,a.n-1))if _ then local z=G(1,((e-_)^2+(y-bc)^2)^0.5);local l,p=(e-_)/z,(y-bc)/z;for k=18,z-22,9 do b.line(_+l*k,bc+p*k,_+l*(k+4),bc+p*(k+4))end end
for k=-15,15 do local w=A((1-(k/16)^2)^0.5*16);b.ink(e-w,y+k,w*2,1)end
for k=-11,11 do local w=A((1-(k/12)^2)^0.5*12);b.cut(e-w,y+k,w*2,1)end
b.bold(e-15,y-12,tostring(c),30,20,true)_,bc=e,y
end
b.oy=X
f=362
for c=1,5 do local e=8+(c-1)*93
b.box(e,f,92,178);b.box(e+1,f+1,90,176);if c>1 and c~=4 then b.ink(e-23,f,45,96)end
b.bold(e,f+140,H(ci[c]),92,21,true)if not a.look then b.hit(e,f,92,178,S(function()local N=#a.put+1
if a.q[N]~=c then
a.bad=a.bad+1;a.put,a.look={},1;a.note=d(false,'Wrong one: after number ')..N-1 ..d(false,' comes ')..H(ci[a.q[N]])..'.'
if a.bad>3 then W(0,d(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[N]=c;a.note=nil
if N==a.n then
if a.n==a.last then local h=a.bad+a.peek;W(h==0 and 3 or h<=2 and 2 or 1,h<=2 and d(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or d(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,d(false,'Right! Now one note longer.')end
end
end),d(false,'key ')..c)end
end
b.text(16,546,a.note or a.look and d(false,'Remember the order by the numbers.')or d(false,'Notes played: ')..#a.put..d(false,' of ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,d(false,'I have it, I play'),S(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,d(false,'Look once more'),S(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
B.quiz={name={false,'The seating'},at={440,67}}
af.add('quiz',B.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the fourteenth patience runs out.'})local bH={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function cp(l,p)local e,f,F,x=(l-1)%3,M((l-1)/3),(p-1)%3,M((p-1)/3);return ag(e-F)+ag(f-x)==1 end
local function b8(as,g)for c=1,6 do if as[c]==g then return c end end end
local function bt(as,w)local i=b8(as,w[1])if w[2]==1 then return cp(i,b8(as,w[3]))elseif w[2]==2 then return not cp(i,b8(as,w[3]))elseif w[2]==3 then return i<=3 elseif w[2]==4 then return i>3 elseif w[2]==5 then return i%3==1 else return i%3==0 end
end
local function bq(as,aq)local n=0;for U,w in ipairs(aq)do if bt(as,w)then n=n+1 end end;return n end
B.quiz.content=bq
local function bS()local aq,X={1,2,3,4,5,6},{};for c=1,6 do X[c]=table.remove(aq,u(#aq))end;return X end
function B.quiz.new(a,aa)
local bx,aq=bS(),{}local aG=bS()for c=1,aa+3 do local g=aG[c]for U=1,30 do
local s=u(6);if s>2 and u(2)==1 then s=u(2)end
local w={g,s,s<=2 and(g+u(5)-1)%6+1 or nil}local cL;for U,k in ipairs(aq)do if k[2]<=2 and k[3]==g and k[1]==w[3]then cL=true end end
if not cL and bt(bx,w)then aq[#aq+1]=w;break end
end
end
a.w,a.n,a.seed=aq,0,u(900)for U=1,60 do a.at=bS();if bq(a.at,aq)<=#aq-3 then break end end
end
function B.quiz.swap(a,c)if not a.pick then a.pick=c;return end
if a.pick==c then a.pick=nil;return end
a.at[c],a.at[a.pick]=a.at[a.pick],a.at[c];a.pick=nil;a.n=a.n+1
if bq(a.at,a.w)==#a.w then W(a.n<=5 and 3 or a.n<=9 and 2 or 1,d(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then W(0,d(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
function B.quiz.draw(a,f)b.text(16,f-4,d(false,'Window'),90,18);b.text(110,f-4,d(false,'Moves: ')..a.n..d(false,' of 14'),220,18,true);b.text(340,f-4,d(false,'Door'),88,18,true)f=f+28
for c=1,6 do
b.pause(3)local g=a.at[c];local e,y=8+(c-1)%3*156,f+M((c-1)/3)*162
local cP,ar=false,true
for U,w in ipairs(a.w)do if w[1]==g then cP=true;if not bt(a.at,w)then ar=false end end end
b.card(e,y,152,156);if a.pick==c then for k=2,5 do b.box(e+k,y+k,152-k*2,156-k*2)end end
b.Face.coarse=true;b.Face.who(e+30,y+12,0.951,{name='guest '..a.seed..' '..g,fem=g%2==0,age=20+(a.seed+g*37)%50,craftId=11},cP and(ar and 1 or 2)or nil);b.Face.coarse=nil
b.cut(e+6,y+124,140,26);b.bold(e+6,y+125,H(bH[g]),140,19,true)b.hit(e,y,152,156,S(function()B.quiz.swap(a,c)end),'seat '..c)end
f=f+332
local cY={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for c,w in ipairs(a.w)do
local y=f+(c-1)*27;b.box(18,y+3,16,16);if bt(a.at,w)then b.ink(20,y+5,12,12)end
b.text(44,y,H(bH[w[1]])..': '..H(cY[w[2]])..(w[3]and H(bH[w[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,G(f,600),464,54,d(false,'Let them sit like this'),S(function()local a9=#a.w-bq(a.at,a.w);W(a9==1 and 1 or 0,a9==1 and d(false,'One guest sighed all evening. The rest were content.')or d(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
B.lock={name={false,'A lock'},at={440,67}}af.add('lock',B.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function B.lock.new(a,aa)local n=2+aa;a.a,a.s,a.on={},{},1
for c=1,n do a.a[c]=3+u(6);a.s[c]=0 end
a.left=n*3+4-aa+(D.s(3)>=7 and 1 or 0)+(D.has('pick')and 2 or 0)end
function B.lock.push(a,n)local c=a.on
if a.s[c]==a.a[c]then b.err=d(false,'This pin is set. Choose another.');return end
a.s[c]=a.s[c]+n;a.left=a.left-1
local a3=true
if a.s[c]>a.a[c]then a.s[c]=0;a.left=a.left-1;a.msg=d(false,'Too hard: the pin fell and it was heard.')elseif a.s[c]==a.a[c]then a.msg=d(false,'Click! The pin is set.')else a.msg=nil end
for k=1,#a.a do if a.s[k]~=a.a[k]then a3=false end end
if a3 then W(a.left>=3 and 3 or a.left>=1 and 2 or 1,d(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then W(0,d(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[c]==a.a[c]then for k=1,#a.a do if a.s[k]~=a.a[k]then a.on=k;break end end end
end
function B.lock.word(a,c)local z=a.a[c]-a.s[c];return z==0 and d(false,'set')or z<=2 and d(false,'tight')or z<=4 and d(false,'springy')or d(false,'easy')end
local function c_(n)
local w=M(400/n)for c=1,n do local e=40+(c-0.5)*w;m.box(e-21,138,42,226)end
for h=-1,1,2 do m.ball(240+h*208,134,6,2);m.ball(240+h*208,366,6,2)end
m.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);m.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
m.slope(20,122,440,252,7);m.box(20,122,440,252);m.box(14,116,452,264)end
function B.lock.draw(a,f)local n=#a.a;local w=M(400/n)b.text(16,f-4,d(false,'Moves left: ')..a.left,400,20)m.show('lock'..n,8,114,471,404,function()c_(n)end)
local X=b.oy;b.oy=0
for c=1,n do
local e=40+M((c-0.5)*w);local ar=a.s[c]==a.a[c]local dm=346-M(a.s[c]*110/(ar and a.a[c]or G(a.a[c]+1,10)))local Y=dm-46
local g,bU={},false
for k=0,7 do local y=142+(Y-144)*k/7;g[#g+1]=e+(bU and 13 or-13);g[#g+1]=A(y);bU=not bU end;b.g:polyline(g)
if ar then b.ink(e-15,Y,30,360-Y);b.cut(e-15,234,30,2)else b.cut(e-15,Y,30,360-Y);for k=0,1 do b.box(e-15+k,Y+k,30-k*2,360-Y-k*2)end;for k=Y+8,352,8 do b.line(e+2,k,e+12,k)end end
if a.on==c and not ar then b.g:polyline({e-8,372,e,364,e+8,372,e-8,372});b.ink(e-2,370,4,12)end
b.hit(e-34,110,68,262,S(function()a.on=c end),'pin '..c)end
for k=0,1 do for e=24,452,12 do b.line(e,234+k,e+7,234+k)end end
b.oy=X
for c=1,n do local e=40+M((c-0.5)*w);if a.on==c then b.box(e-40,394,80,30)end;b.bold(e-42,398,B.lock.word(a,c),84,18,true)end
b.wrap(a.msg or(D.has('eye')or D.s(6)>=7)and a.a[a.on]>a.s[a.on]and d(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or d(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for c,s in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do b.btn(8+(c-1)*156,486,152,76,H(s),S(function()B.lock.push(a,c)end))end
b.btn(8,572,464,56,d(false,'Give up'),S(function()a.quit=1;W(0,d(false,'The lock kept its opinion.'))end))
end
B.safe={name={false,'A safe'},at={440,67}}af.add('safe',B.safe.name,{false,'Find three numbers on the dial quickly and carry out as many bags as you can.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
{false,'The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})local aC,bk=16,6
function B.safe.new(a,aa)a.left,a.i,a.t,a.bags=16-aa+(D.has('pick')and 2 or 0),1,{},0;a.a=u(aC)end
local function cn(l,p)local z=ag(l-p);return Q(z,aC-z)end
B.safe.away=cn
function B.safe.listen(a,c)if a.t[c]then return end
local z=cn(c,a.a);a.left=a.left-1
if z==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and d(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=G(1,a.left);a.msg=d(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+u(aC-5))%aC+1 end
return
end
a.t[c]=z==1 and 3 or z<=3 and 2 or z<=5 and 1 or 4
a.msg=({d(false,'Dull, rather far.'),d(false,'Clear. Somewhere near.'),d(false,'It rings! Right beside.'),d(false,'Silence.')})[a.t[c]]
if a.left<=0 then a.msg=nil;W(0,d(false,'The watchman came to see who turns the dial so patiently.'))end
end
function B.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=bk or a.left<=0 then W(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=bk and d(false,'You carried out everything, even the sign "Till closed".')or d(false,'The watchman was jingling his keys as the last bag went out of the window.'))end
end
local function cN(b7)local e,f=240,294
if b7 then
for c=6-b7,5 do local l,p=176+c%3*62,372-M(c/3)*66;m.path({l-8,p-14,l+8,p-14});m.shape({l-22,p+20,l-26,p,l-14,p-20,l-8,p-28,l+8,p-28,l+14,p-20,l+26,p,l+22,p+20},c%2==0 and 3 or 2,1)end
m.lines(128,396,220,24,3);m.box(124,150,228,272)
m.ball(420,284,10,1,26);m.shape({360,128,452,150,452,424,360,444},4);m.box(112,138,252,296)else
m.ball(e,f,12,1);for c=0,3 do local l=c*aw/2+0.4;m.limb(e,f,5,e+al(l)*46,f+ak(l)*46,4,2);end
m.ball(e,f,56,3);m.ball(e,f,62,2)for c=1,aC do local l=(c-1)/aC*2*aw-aw/2;m.path({e+al(l)*64,f+ak(l)*64,e+al(l)*76,f+ak(l)*76})end
m.ball(e,f,80,2);m.ball(e,f,148,2)for c=0,3 do m.ball(c%2==0 and 60 or 420,c<2 and 142 or 446,8,3)end
end
if not b7 then m.slope(36,124,408,340,9)end
m.box(36,124,408,340);m.box(28,116,424,354)end
function B.safe.draw(a,f)local X=b.oy
if a.open then
b.bold(16,f-4,d(false,'Bags taken: ')..a.bags..d(false,' of ')..bk,400,20)
m.show('vault'..a.bags,8,114,471,472,function()cN(bk-a.bags)end)b.wrap(a.msg or d(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,d(false,'Take a bag · moves left ')..a.left,S(B.safe.take))
b.btn(8,594,464,60,d(false,'Enough, we leave'),S(function()W(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and d(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or d(false,'Opened, looked and closed. An excursion.'))end))
return
end
b.text(16,f-4,d(false,'Number ')..a.i..d(false,' of 3 · tries ')..a.left,400,20)m.show('safe',8,114,471,472,function()cN()end)b.oy=0
for c=1,aC do
local l=(c-1)/aC*2*aw-aw/2;local e,y=A(240+al(l)*114),A(294+ak(l)*114)
local s=a.t[c]if s then
b.cut(e-17,y-15,34,30)if s==4 then b.ink(e-3,y-3,6,6)else for k=1,s do for h=0,1 do local g={};for v=-3,3 do g[#g+1]=A(e-12+al(v*0.3)*(k*8+h));g[#g+1]=A(y+ak(v*0.3)*(k*8+h))end;b.g:polyline(g)end end;b.ink(e-14,y-2,4,4)end
else b.text(e-18,y-10,tostring(c*5),36,18,true)end
b.hit(e-21,y-21,42,42,S(function()B.safe.listen(a,c)end),'mark '..c)end
b.oy=X
b.wrap(a.msg or d(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)b.btn(8,594,464,60,d(false,'Leave while it is quiet'),S(function()a.quit=1;W(0,d(false,'The safe kept the money.'))end))
end
B.shelf={name={false,'The shop'},at={440,67}}af.add('shelf',B.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. The dearer the loot, the better.'})local bm={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local bJ={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}local function bi(a,e,f)local v=bm[a.m][f];return not v or e<1 or e>6 or v:sub(e,e)=='#'or f==6 and v:sub(e,e)~='D'end
local function cO(N)N=(N-1)%18+1;if N<=5 then return N,1 elseif N<=9 then return 6,N-5 elseif N<=14 then return 6-(N-10),5 else return 1,5-(N-15)end end
local function bz(a)local e,f=cO(a.o);local F,x=cO(a.o+a.d);local a5,a6=F-e,x-f;local ai={}if a.blind==0 then for c=1,3+a.seen do local l,p=e+a5*c,f+a6*c;if bi(a,l,p)or p>5 then break end;ai[l*10+p]=true end end
return ai,e,f,a5,a6
end
local function cJ(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local v=u(100);a.nx=v<=6+a.lv*4 and 3 or v<=16+a.lv*6 and 2 or 1
end
B.shelf.sees,B.shelf.wall,B.shelf.THING=bz,bi,bJ
function B.shelf.new(a,aa)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=aa,u(2),5+u(3),1,1,0,{},0,0,0,2+(D.has('soft')and 1 or 0),0
a.x,a.y=bm[a.m][6]:find('D'),6
local cC,ct={13,33,43,63,23,53},{11,61,31,41,21,51}for c=1,2 do a.g[table.remove(cC,u(#cC))]=c end
for c=3,4 do a.g[table.remove(ct,u(#ct))]=c end
end
local function cH(a)local x,e,f=bz(a)if a.y==6 or not(x[a.x*10+a.y]or e==a.x and f==a.y)then return end
if D.hit(V(6+(D.s(3)-5)*4+(D.has('soft')and 12 or 0),0,40))then b.err=d(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;b.err=d(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then b.err=nil;W(0,d(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
function B.shelf.go(a,l,p)if ag(l-a.x)+ag(p-a.y)~=1 or bi(a,l,p)then return end
local U,aV,aM=bz(a)if aV==l and aM==p then b.err=d(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=l,p,a.n+1
local ap=l*10+p;local c=a.g[ap]if c then a.g[ap]=nil;a.bag=a.bag+1;a.sum=a.sum+bJ[c][2];b.err=d(false,'In your pocket now: ')..H(bJ[c][1])..'.'end
if p==6 and a.bag>0 then b.err=nil;W(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,d(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
cJ(a);cH(a)
end
local function dx(c,F,x)local e,f=L.P(F,x,13)if c==1 then m.ball(e-2,f-4,1.4);m.ball(e+5,f-3,1.2);m.shape({e-11,f,e+10,f,e+10,f-8,e-11,f-1},2)elseif c==2 then m.lines(e-6,f-11,12,5,2);m.box(e-7,f-16,14,16);m.solid(e-8,f-18,16,2)elseif c==3 then m.path({e,f-11,e,f-16,e,f-11,e+4,f-10});m.ball(e,f-11,7,2);m.shape({e-11,f,e-10,f-14,e,f-23,e+10,f-14,e+11,f},1)
else m.ball(e,f-6,2);m.shape({e-12,f-9,e-9,f-16,e+9,f-16,e+12,f-9},4);m.box(e-12,f-9,24,9)end
L.flat(F-0.27,x-0.27,F+0.27,x+0.27,13,0);L.walls(F-0.27,x-0.27,F+0.27,x+0.27,0,13,{dark=3})end
local function dw(F,x)for c=1,5 do local s=c/6;L.line({F+s,x+0.08,0,F+s,x+0.92,0})end
end
function m.board(w,O,an)for c=0,w do L.line({c,0,0,c,O,0})end;for c=0,O do L.line({0,c,0,w,c,0})end
local l,p={L.P(0,0,0)},{L.P(w,0,0)};local h={L.P(0,O,0)}m.path({h[1],h[2],h[1],h[2]-an,l[1],l[2]-an,p[1],p[2]-an,p[1],p[2]});m.path({l[1],l[2],l[1],l[2]-an})
L.hatch(l[1],l[2]-an,p[1],p[2]-an,p[1],p[2]-an+6,l[1],l[2]-an+6,5)end
function B.shelf.draw(a,f)local dv,aV,aM,a5,a6=bz(a)b.text(16,f-4,d(false,'Things in pocket: ')..a.bag..d(false,' · seen ')..a.seen..d(false,' of 2'),410,18)
b.bold(16,f+20,a.blind>0 and d(false,'The owner looks for the coin, moves: ')..a.blind or d(false,'The owner will ')..({d(false,'walk on.'),d(false,'stand still.'),d(false,'turn round!')})[a.nx],410,19)
local ap='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for c in pairs(a.g)do ap=ap..','..c end
m.show('shop'..a.n..':'..#ap..ap:sub(1,22),4,134,475,492,function()local ae={}for p=1,6 do for l=1,6 do local c1=bm[a.m][p]:sub(l,l)local aJ=l*10+p
if l==a.x and p==a.y then ae[#ae+1]={l+p+0.2,1,l,p}end
if l==aV and p==aM then ae[#ae+1]={l+p+0.1,2,l,p}end
if p<6 and c1=='#'then ae[#ae+1]={l+p,3,l,p}elseif a.g[aJ]then ae[#ae+1]={l+p,4,l,p,a.g[aJ]}end
end end
table.sort(ae,function(g,k)if g[1]~=k[1]then return g[1]>k[1]end;return g[3]>k[3]end)
for U,s in ipairs(ae)do
local F,x=s[3]-0.5,s[4]-0.5;local e,K=L.P(F,x,0)if s[2]==1 then m.man(e,K+5,50,{coat=1,hat='cap'})elseif s[2]==2 then m.man(e,K+5,54,{coat=2,legs=1,belt=true,face=(a5-a6)<0 and-1 or 1,back=a5+a6<0,arms={22,60,-14,46}})elseif s[2]==3 then
for k=0,2 do L.round(F-0.28+k*0.28,x-0.1+k%2*0.2,5,k%2==0 and 4 or 3,34,44+k%2*5)end
L.flat(F-0.44,x-0.4,F+0.44,x+0.4,34,0)for k=1,2 do L.line({F-0.44,x+0.4,k*11,F+0.44,x+0.4,k*11});for h=0,4 do local l,p=L.P(F-0.36+h*0.18,x+0.4,k*11);m.box(l-2,p-6-h%2*2,4,5+h%2*2)end end
L.walls(F-0.44,x-0.4,F+0.44,x+0.4,0,34,{dark=3})else dx(s[5],F,x)end
end
for c in pairs(dv)do dw(M(c/10)-1,c%10-1)end
local z=bm[a.m][6]:find('D');L.line({z-0.85,5.15,0,z-0.15,5.15,0,z-0.15,5.85,0,z-0.85,5.85,0,z-0.85,5.15,0});for k=1,4 do L.line({z-0.85+k*0.14,5.2,0,z-0.85+k*0.14,5.8,0})end
L.line({z-1,5,0,z-1,6,0,z,6,0,z,5,0})for k=0,2 do local l,p=L.P(1+k*1.8,0,26);local h,q=L.P(2.2+k*1.8,0,26);for v=0,4 do local i,y=l+(h-l)*(v+0.5)/5,p+(q-p)*(v+0.5)/5;m.box(i-3,y-9-v%2*3,6,9+v%2*3)end;m.path({l,p,h,q});m.path({l,p+2,h,q+2})end
for k=0,1 do local l,p=L.P(0,1+k*2.2,20);local h,q=L.P(0,2.3+k*2.2,20);m.path({l,p,h,q,h,q-30,l,p-30,l,p,(l+h)/2,(p+q)/2,(l+h)/2,(p+q)/2-30});m.path({l,p-15,h,q-15})end
m.board(6,5,62)end,{38,23,240,206})local X=b.oy;b.oy=0
for c=1,4 do local l,p=a.x+({1,-1,0,0})[c],a.y+({0,0,1,-1})[c]
if not bi(a,l,p)then local e,y=240+(l-p)*38,206+(l+p-1)*23;b.hit(e-37,y-22,74,44,function(g,k)if g then local i,s=(g-240)/38,(k-206)/23;local h,q=M((i+s)/2)+1,M((s-i)/2)+1;if ag(h-a.x)+ag(q-a.y)==1 and not bi(a,h,q)then l,p=h,q end end
S(function()B.shelf.go(a,l,p)end)()
end,l..':'..p);if not(l==aV and p==aM)then b.g:polyline({e-30,y,e,y-18,e+30,y,e,y+18,e-30,y})end end
end
b.oy=X
b.text(16,480,d(false,'Diamonds show where you may step.'),448,17)b.btn(8,506,228,62,d(false,'Wait'),S(function()a.n=a.n+1;cJ(a);cH(a)end))
b.btn(244,506,228,62,d(false,'Toss a coin · ')..a.coin,S(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=d(false,'The coin rolled under a counter. The owner went to listen to it.')else b.err=d(false,'No coins left.')end end))
b.btn(8,576,464,56,d(false,'Put it all back and leave'),S(function()a.quit=1;W(0,d(false,'You put everything back and bought matches.'))end))end
af.add('till',B.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
B.till.at={440,67}local bF={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function cs(e,f,c,v)local X=b.oy
if c>=6 then local w,O=A(v*1.5),A(v*0.85);b.cut(e-w,f-O,w*2,O*2);b.box(e-w,f-O,w*2,O*2);b.box(e-w+4,f-O+4,w*2-8,O*2-8)
if v>16 then for h=-1,1,2 do for k=0,5 do b.line(e+h*(w-8)-3,f-O+10+k*4,e+h*(w-8)+3,f-O+8+k*4)end end end
b.bold(e-w,f-(v>16 and 13 or 9),bF[c][1],w*2,v>16 and 22 or 15,true);return end
for k=0,1 do local g={};for l=0,20 do g[#g+1]=A(e+al(l*0.31416)*(v-k));g[#g+1]=A(f+ak(l*0.31416)*(v-k)+X)end;b.g:polyline(g)end
if v>16 then
local g={};for l=0,35 do local h=l*aw/18*1;local i=l%2==0 and v-4 or v-1;g[#g+1]=A(e+al(h)*i);g[#g+1]=A(f+ak(h)*i+X)end;b.g:polyline(g)end
b.bold(e-v,f-(v>16 and 12 or 8),bF[c][1],v*2,v>16 and 21 or 15,true)end
local function c3()for c=0,3 do for k=0,2 do m.box(384+c*17,168+k*13,11,8)end end
m.box(388,132,60,18);m.box(380,126,76,28);m.shape({374,220,380,158,456,158,464,220},2);m.lines(364,222,104,12,3);m.box(364,220,104,16)m.shape({182,236,190,222,226,218,234,236},3);m.path({196,221,200,208,216,206,220,219})m.lines(8,238,464,10,2);m.box(8,236,464,13)
for c=0,5 do m.box(16+c*76,340,68,14)end;m.box(8,334,464,26)end
function B.till.draw(a,f)local cS={1,5,10,25,50,100,200}local function b5(n)return'$'..n//100 ..'.'..(n%100<10 and'0'or'')..n%100 end
local k=a.q[a.i];local ay,n=0,#a.put
for U,c in ipairs(a.put)do ay=ay+cS[c]end
m.show('till',8,92,471,362,c3)local X=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..k[3],fem=k[3]==1 or k[3]==5,age=({45,12,33,74,38})[k[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,H(ac.BUYER[k[3]]),224,17)b.text(146,130,d(false,'Price ')..b5(k[1]),220,21);b.text(146,158,d(false,'Given ')..b5(k[2]),220,21)
b.text(16,254,d(false,'On the counter ')..b5(ay),330,19)for c,N in ipairs(a.put)do cs(30+(c-1)%14*32,304,N,N>=6 and 11 or 10+N)end
b.oy=X
f=352
for c=1,7 do local e,y=8+(c-1)%4*117,f+M((c-1)/4)*88;cs(e+56,y+40,c,c>=6 and 34 or 25+c*3);b.hit(e,y,112,82,S(function()if#a.put<14 then a.put[#a.put+1]=c end end),bF[c][1]..(c<6 and d(false,'c')or''))end
b.btn(359,f+92,113,74,d(false,'Undo'),S(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,d(false,'Give the change'),S(function()ac.change(a,ay,n)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,d(false,'Buyer ')..a.i..d(false,' of 3'),448,17,true)end
end
local function dg(e,f,i,c,v)local o=i/2;local P,K=e+o,f+i-10
if c==1 then for k=0,4 do m.tree(A(P+({-18,14,-2,-26,26})[k+1]*i/84),A(K-({0,3,14,22,26})[k+1]*i/84),A((34+(v+k)%3*4)*i/84),(v+k)%3>0)end
elseif c==2 then m.tree(A(e+i*0.82),A(f+i*0.62),A(i*0.3));m.water(P,f+o+4,i*0.38,i*0.24)
elseif c==3 then m.house(P-i*0.06,K,i*0.42);if v%2==0 then m.tree(A(e+i*0.86),A(K),A(i*0.34))end;if i>70 then m.house(P+i*0.08,K-i*0.36,i*0.3)end
elseif c==4 then m.hill(P-8,K,i*0.34,i*0.3);m.hill(P+i*0.14,K-i*0.22,i*0.28,i*0.26)
elseif c==5 then for k=0,5 do m.wheat(e+i*(0.22+k%3*0.28),f+i*(0.46+M(k/3)*0.42))end
else for k=0,2 do local l,p=e+i*(0.25+k*0.24),f+i*(0.4+(k+v)%3*0.2);m.path({l-6,p,l-3,p-7,l,p,l+3,p-8,l+6,p})end end
end
af.add('seek',B.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A 1 means: it is in the next square. Compare two boards and few squares are left.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})B.seek.at={440,67}function B.seek.draw(a,f)local i=M(460/a.w);local aY,Y=240-M(i*a.w/2),118
local dz=a.gig==nil and bl.current and(bl.current.roleId==61 or bl.current.roleId==62 or bl.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+u(50)b.text(16,f-4,d(false,'Tries left: ')..a.left,410,20)m.show('seek'..a.w..':'..a.seed,4,Y-2,475,Y+a.w*i+2,function()
for p=a.w,1,-1 do for l=1,a.w do local v=(l*11+p*17+l*p*5+a.seed)%12
local c=dz and(v<7 and 3 or v<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[v+1]dg(aY+(l-1)*i,Y+(p-1)*i,i,c,v)end end
for c=0,a.w do for k=0,a.w*4-1 do m.path({aY+c*i,Y+k*i/4+3,aY+c*i,Y+k*i/4+11});m.path({aY+k*i/4+3,Y+c*i,aY+k*i/4+11,Y+c*i})end end
end)local X=b.oy;b.oy=0
for p=1,a.w do for l=1,a.w do
local e,y=aY+(l-1)*i,Y+(p-1)*i;local c=l*10+p;local x=a.t[c]if x then local o=e+M(i/2);local O=y+M(i/2)-24;b.cut(o-22,O-4,44,52);b.box(o-20,O,40,34);b.box(o-18,O+2,36,30);b.ink(o-2,O+34,4,14);b.bold(o-20,O+5,tostring(x),40,23,true)
else b.hit(e,y,i,i,S(function()ac.dig(a,l,p)end),l..':'..p)end
end end
b.oy=X
local as=Y-18+a.w*i+12
b.wrap(a.n==0 and d(false,'Start near the middle: that rules out more.')or d(false,'The number on a board: that many steps to the find.'),as,444,22,2)
end
af.add('pipes',B.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
af.add('lathe',B.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
af.add('order',B.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
af.add('truth',B.truth.name,{false,'Find the one who lies.'},{false,'The words of the honest agree. Look for the one whose words keep the rest from fitting, and tap them.'},{false,'Two stories in a row. Accuse the wrong one and the real one walks away.'})
af.add('purse',B.purse.name,{false,'Pull out the purse while the passer-by looks elsewhere.'},{false,'The eyes go round and the round repeats. Watch, remember the order and pull when he is not looking at you.'},{false,'Suspicion is full: you are caught. The tram comes first: the purse is gone.'})
af.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local T={}b.Escape=T
local R=7
T.N=R
local function cK(l,p,s)local n=p-l;s=s%(2*n);return s<=n and l+s or p-(s-n),s<n and 1 or-1 end
function T.light(h,c,s)s=s+h.o[c]if c==1 then s=s%12;if s<3 then return 2+s,2 elseif s<6 then return 5,2+s-3 elseif s<9 then return 5-(s-6),5 else return 2,5-(s-9)end end
return(cK(2,6,s)),h.row
end
function T.guard(h,s)local e,z=cK(1,R,s+h.o[3]);return e,h.gr,z end
function T.seen(h,e,f,s)if not h.box[e*10+f]then for c=1,2 do local l,p=T.light(h,c,s);if ag(l-e)+ag(p-f)<=1 then return c end end end
local l,p,z=T.guard(h,s)return p==f and(l==e or l+z==e)and 3 or nil
end
function T.solve(h)local k,a3,c={{h.x,h.y,h.t,h.up or 0,0}},{},1
while k[c]do
local i=k[c];c=c+1
for z=1,6 do
local e,f,F=i[1]+({1,-1,0,0,0,0})[z],i[2]+({0,0,1,-1,0,0})[z],0
if z==6 then F=i[4]+1 end
if e>=1 and e<=R and f>=1 and f<=R and(z<6 or e==h.gx and f==1)and i[3]+1<=30 then
if F==2 then return i[5]+1 end
local ap=((i[3]+1)*100+e*10+f)*2+F
if not a3[ap]and not T.seen(h,e,f,i[3]+1)then a3[ap]=true;k[#k+1]={e,f,i[3]+1,F,i[5]+1}end
end
end
end
end
function T.new()local h
for c=1,40 do
h={x=1+u(2),y=R,t=0,gx=2+u(4),o={u(12),u(8),u(12)},row=2+u(3),gr=3+u(2),box={},left=0+(D.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if h.row==h.gr then h.row=h.row==3 and 5 or 3 end
for U=1,7-c//10 do local l,p=u(R),1+u(R-2);h.box[l*10+p]=1 end
if not T.seen(h,h.x,h.y,0)then local n=T.solve(h);if n and n>=9 then break end end
b.pause(1)end
return h
end
function T.go(e,f,bN)local h=b.Prison.e
if not h or h.over then return false end
if not bN and(ag(e-h.x)+ag(f-h.y)>1 or e<1 or e>R or f<1 or f>R)then return false end
if bN and not(h.x==h.gx and h.y==1)then b.err=d(false,'First reach the rope at the wall.');return false end
return E.tx(function()local di=T.guard(h,h.t)
local aV,aM=h.x,h.y
h.t=h.t+1;h.x,h.y=e,f;h.say=nil
if bN then h.up=(h.up or 0)+1 else h.up=nil end
if h.up==2 then h.over,h.win=true,true;h.say=d(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local i=T.seen(h,e,f,h.t)local K=T.guard(h,h.t)if aM==h.gr and f==aM and e==di and K==aV then i=3 end
if i then
if h.left>0 then h.left=h.left-1;h.up=nil;h.say=i==3 and d(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or d(false,'The beam passed over you. You became a post and were believed. Not twice.')
else h.over=true;h.say=i==3 and d(false,'"Going somewhere?" The guard sounded almost sorry.')or d(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif h.t>=30 then h.over=true;h.say=d(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
local ce,cf,cj,ck=32,19,240,198
local function dC(h)local ae={}local dh,dj,df=T.guard(h,h.t)for f=1,R do for e=1,R do
if e==h.x and f==h.y and not(h.over and h.win)then ae[#ae+1]={e+f+0.2,1,e,f}end
if e==dh and f==dj then ae[#ae+1]={e+f+0.1,2,e,f}end
if h.box[e*10+f]then ae[#ae+1]={e+f+(0.3),3,e,f}end
end end
table.sort(ae,function(g,k)if g[1]~=k[1]then return g[1]>k[1]end;return g[3]>k[3]end)for U,s in ipairs(ae)do
local F,x=s[3]-0.5,s[4]-0.5;local e,K=L.P(F,x,0)if s[2]==1 then m.man(e,K-(h.up==1 and 26 or-4)-(h.box[s[3]*10+s[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=h.up and{8,100,-8,92}or nil})
elseif s[2]==2 then local z=df;m.man(e,K+4,48,{coat=1,hat='helm',face=z,belt=true,arms={14,60,-14,46},hold=function(cl,cm)m.limb(cl(16*z),cm(48),1,cl(20*z),cm(104),0.7,1)end})else L.line({F-0.1,x+0.42,0,F-0.1,x+0.42,15});L.flat(F-0.42,x+0.02,F+0.2,x+0.42,15,0);L.walls(F-0.42,x+0.02,F+0.2,x+0.42,0,15,{dark=3});L.flat(F+0.06,x-0.3,F+0.42,x+0.02,22,0);L.walls(F+0.06,x-0.3,F+0.42,x+0.02,0,22,{dark=3})end
end
local I={}for c=1,2 do local l,p=T.light(h,c,h.t);I[c]={l,p}end
local function a2(e,f)for c=1,2 do if ag(I[c][1]-e)+ag(I[c][2]-f)<=1 then return true end end end
for f=1,R do for e=1,R do if a2(e,f)then for k=0,1 do local z=0.03+k*0.04
if not a2(e+1,f)then L.line({e-z,f-1,0,e-z,f,0})end;if not a2(e-1,f)then L.line({e-1+z,f-1,0,e-1+z,f,0})end
if not a2(e,f+1)then L.line({e-1,f-z,0,e,f-z,0})end;if not a2(e,f-1)then L.line({e-1,f-1+z,0,e,f-1+z,0})end
end end end end
for f=1,R do for e=1,R do
local cz=false;for c=1,2 do if ag(I[c][1]-e)+ag(I[c][2]-f)<=1 then cz=true end end
if not cz then for k=0,3 do local s=k/4+0.1;L.line({e-1+s,f-1,0,e-1+s,f,0})end end
end end
local bd,be=L.P(h.gx-0.5,0,0);for k=-1,1 do m.path({bd+k,be,bd+k+2,be-30,bd+k,be-64})end;for k=1,5 do m.path({bd-3,be-k*10,bd+5,be-k*10-2})end
local aO,aP=L.P(0,0,0)m.ball(aO,aP-84,5,2);m.box(aO-16,aP-92,32,20);m.shape({aO-24,aP-92,aO,aP-112,aO+24,aP-92},4);m.lines(aO-12,aP-72,24,80,4);m.box(aO-12,aP-72,24,78)
for c=0,27 do for i=1,2 do local s=c/4;local e,f=L.P(i==1 and s or 0,i==1 and 0 or s,56);m.path({e-3,f-6,e+3,f-1});m.path({e+3,f-6,e-3,f-1})end end
for i=1,2 do for y=1,5 do L.line(i==1 and{0,0,y*9,R,0,y*9}or{0,0,y*9,0,R,y*9});for c=0,13 do local s=(c+y%2*0.5)/2;L.line(i==1 and{s,0,y*9-9,s,0,y*9}or{0,s,y*9-9,0,s,y*9})end end end
m.board(R,R,56)end
local function c6()local h=b.Prison.e
if not h then b.screen='prison';return end
if not h.over and af.gate('escape')then return end
b.header(d(false,'The prison yard'),h.over and(h.win and d(false,'freedom')or d(false,'alarm'))or d(false,'moves until dawn: ').. 30-h.t)
m.show('yard'..h.t..':'..h.x..h.y..h.o[1]..h.o[2]..h.gx..(h.up or 0)..(h.over and 1 or 0),8,88,471,486,function()dC(h)end,{ce,cf,cj,ck})if b.dry then return end
if not h.over then
local X=b.oy;b.oy=0
local function as(e,f)return cj+(e-f)*ce,ck+(e+f-1)*cf end
for p=1,R do for l=1,R do if T.seen(h,l,p,h.t+1)then local e,f=as(l,p);for k=0,1 do b.line(e-9,f-5+k,e+9,f+5+k);b.line(e+9,f-5+k,e-9,f+5+k)end end end end
for c=1,4 do local F,x=h.x+({1,-1,0,0})[c],h.y+({0,0,1,-1})[c]if F>=1 and F<=R and x>=1 and x<=R then local e,f=as(F,x);for k=0,1 do b.g:polyline({e-24+k,f,e,f-14+k,e+24-k,f,e,f+14-k,e-24+k,f})end;b.hit(e-31,f-18,62,36,function()T.go(F,x)end,F..':'..x)end end
b.oy=X
end
if h.over then b.wrap(h.say,470,444,28,4);b.btn(8,620,464,70,h.win and d(false,'Run for the river')or d(false,'Hands up'),function()b.Prison.escaped(h.win)end);return end
b.wrap(h.say or h.x==h.gx and h.y==1 and d(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or d(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
af.mark('escape',440,478)b.btn(8,560,464,64,d(false,'Wait a move'),function()T.go(h.x,h.y)end)b.btn(8,632,464,64,(h.up==1 and d(false,'One more pull!')or d(false,'Climb the wall')),function()T.go(h.x,h.y,true)end)
end
E.reg('play',{screens={escape=c6}})af.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. Dodge the heavy ones, be patient or quick against a guard. Heavy blows use up breath, and without it you hit weakly.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function m.hall(aj)m.show('hall'..aj,8,172,471,432,function()if aj~=2 then
for h=-1,1,2 do local e=240+h*222;m.solid(e-9,206,18,12);for c=0,2 do m.box(e-12,224+c*40,24,16)end;m.lines(e-6,218,12,190,3);m.box(e-6,216,12,194)end
for c=0,2 do local f=230+c*40;m.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},c==1 and 2 or 1)end
end
m.solid(8,410,464,4);for c=0,15 do m.path({8+c*31,432,60+c*24,414})end
local cU={'cap','bowler',false,'scarf','cap',false,'top'}for by=0,1 do for c=0,8-by%2 do
local e,y=24+c*54+by%2*27,412-by*44;local n=c*5+by*3
m.man(e,y,128,{coat=n%3==0 and 4 or n%3==1 and 2 or 3,legs=2,hat=cU[n%7+1]or nil,fem=n%7==3,face=e<240 and 1 or-1,arms=n%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for h=-1,1 do local e=240+h*150;m.ball(e,194,6,2);m.shape({e-24,192,e-8,180,e+8,180,e+24,192},1);for c=-2,2 do m.path({e+c*10,200,e+c*17,216})end end
m.mark({8,172,471,172,471,180,8,180})end)end
end
