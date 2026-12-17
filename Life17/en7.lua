return function()
local d=L17
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,aa=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local n=y.dice
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local z={next=60};a.Pal=z
local dy={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function G()return z.e or dy end
local a5={doc={{false,'orderly'},{false,'medical assistant'},{false,'doctor'},{false,'head doctor'}},
law={{false,'copying clerk'},{false,'lawyer\'s assistant'},{false,'lawyer'},{false,'famous lawyer'}},sea={{false,'ship\'s hand'},{false,'sailor'},{false,'navigator'},{false,'captain'}},
stage={{false,'prompter'},{false,'small-part actor'},{false,'actor on the bill'},{false,'film star'}},}local dx={'doc','law','sea','stage'}function z.title(g)g=g or G();return w(a5[g.k][g.r])end
function z.age(g)return a.year-(g or G()).by end
function z.alive()return z.e and not z.e.st end
local function aj()return q.S(a.hero)==G().c end
local function aJ(b)local U=G().hist;U[#U+1]={a.year,b};if#U>6 then table.remove(U,1)end end
local function aE(i)local g=G();g.cl=E(g.cl+(i>0 and g.cl>60 and v(1,L(i*(105-g.cl)/45))or i),0,100);return i>=8 and c(false,' The friendship is stronger.')or i<=-8 and c(false,' There is a chill between you.')or''end
local function cc(e,i)if e.cash<i then a.err=c(false,'Not enough money: ')..a.dollars(i)..'.';return true end end
local function a_(a0,b9,aG)return v(b9,D(L(a.person.cash*a0),aG or 20000))end
local function bn(o,aT)return n(100)<=E(aT+((a.person.stats or{})[o]or 5)*6,8,93)end
local function bu(e,bb,fk)e.mood=E((e.mood or 60)+bb,0,100);e.stress=E((e.stress or 0)+(fk or 0),0,100)end
local function b6()local g=G();return({40,120,350,900})[g.r]end
z.lend=b6
function z.make(i,C,bY)local u=q.S(a.hero)or a.person.home
z.e={n=i,f=C and true or false,by=a.year-E(F.age(a.person)-3+n(5),16,70),k=dx[n(4)],r=1,cl=bY,b=j(),c=u,hist={},used={}}z.next=j()+170+n(150);aJ(c(false,'You met'))a.Past.add(c(false,'A friend was made: ')..i..'.',true)
end
local function V(az,I,s,cd,cb)local ao={}for o,p in ipairs(cd)do ao[o]={p[1],function(e,m)m.v=m.v or 20;local b=p[2];if type(b)=='function'then b=b(e,m)end
if b==false then return false end
if p[4]then bu(e,p[4],p[5])end
local fo=p[3]and aE(p[3])or''
return(type(b)=='table'and y.say(b,m)or b)..fo end}end
y.add({[az]={must=cb,t=I,x=s,o=ao}})end
local function eZ(bY,b)return function(N,m)z.make(m.n,m.f,bY);return y.say(b,m)..' '..c(false,'You have a friend now: Affairs, Friend.')end end
local function eU(b)return function(N,m)z.next=j()+200+n(200);return y.say(b,m)end end
y.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:?',209,function()return c,P,z,G,y,a,q,bu,E,n,eU,v,eZ,aE,cc,j,V,a_,L,bn end)y.later('pl_god:? pl_fish:? pl_word:? pl_jail:? pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:?',210,function()return c,P,z,G,y,a,q,E,n,v,D,cc,j,V,L,bn end)y.later('pl_last:? pl_dead:? pl_son:?',211,function()return aa,c,z,y,a,q,v,V end)
local function av(f,r)local g=G();return y.push(f,{n=g.n,f=g.f,c=g.c,v=r,m=r and a.dollars(r)or nil})end
function z.gone()local g=z.e;if not g or g.st=='dead'then return end
g.st,g.end_='dead',a.year;z.next=j()+1100+n(700);aJ(c(false,'Farewell'))
a.Past.add(c(false,'The best friend has died: ')..g.n..'.',true)end
function z.options()local g,e,aq=G(),a.person,{}local aC=F.age(e)local function K(f,i,aG)if f~=g.last and(g.used[f]or 0)<(aG or 2)then for N=1,i do aq[#aq+1]=f end end end
K('pl_fish',2,3);K('pl_home',1,1);K('pl_drink',g.r>=2 and 2 or 1);K('pl_blood',1,1);K('pl_alibi',aC<50 and 2 or 1,1)if not g.owe then K('pl_money',3)end
if g.r<4 then K('pl_show',3)end
if not g.wed and aC>=22 and aC<50 then K('pl_wed',3,1)end
if e.cash>=60 then K('pl_bet',2,1)end
if e.cash>=2000 or aC>=35 then K('pl_word',1,3)end
local aW=a.Family
if aW and aW.p and aW.p.st>=2 and j()-g.b>1400 then K('pl_love',1,1)end
if aW and aW.kids[1]and aW.kidAge(aW.kids[1])<12 then K('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then K('pl_foe',3,1)end
if aC>=58 then K('pl_bench',4)end
return aq
end
local dJ={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function _(e)if not e.alive or a.noEvents or y.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local g=z.e
if(P.prisonDays or 0)>0 then
if z.alive()and g.cl>=25 and(g.jail or-999)<j()-300 and n(3)==1 then g.jail=j();av('pl_jail');aJ(c(false,'A prison visit'))end
return
end
local af=q.S(a.hero);if not af then return end
if z.left then local U=z.left;z.left=nil;y.push('pl_son',U);return end
if not g or g.st=='dead'then
if j()>=z.next and F.age(e)>=17 and F.age(e)<(g and 45 or 62)then
local i,C=a.Foe.somebody(nil,n(2)==1)if y.push(({'pl_rain','pl_dog','pl_tick'})[n(3)],{n=i,f=C,c=af})then z.next=j()+200 end
end
return
end
if g.st=='lost'then if j()>=z.next and(g.far or 0)<3 then g.far=(g.far or 0)+1;z.next=j()+1500;av('pl_far',20)end;return end
if g.cl>=35 and j()-(g.aid or-999)>420 then
if e.cash<8 and not g.me then g.aid=j();av('pl_poor',10+10*g.r);aJ(c(false,'Help with money'));return end
if e.health<35 and g.c==af then g.aid=j();av('pl_ill');aJ(c(false,'Broth in illness'));return end
end
if g.owe and j()>=(g.od or 0)then local i=g.owe;g.owe,g.od=nil,nil;av(n(100)<=45+g.r*8+x(g.cl/5)and'pl_repay'or'pl_late',i);return end
if g.me and j()>=(g.md or 0)then g.md=j()+200;av('pl_mine',g.me);return end
if j()<z.next or g.c~=af then return end
g.told=(g.told or 0)+1;z.next=j()+200+n(240)+D(g.told,18)*24
local aq=z.options();if not aq[1]then return end
local f=aq[n(#aq)]g.used[f]=(g.used[f]or 0)+1;g.last=f;if f=='pl_wed'then g.wed=a.year end
local b=dJ[f]if av(f,b and a_(b[1],b[2])or nil)then aJ(w(y.defs[f].t))end
end
local function cp()local g,e=z.e,a.person
if not g or g.st=='dead'then return end
local m=z.age(g)if m>57 and n(1000)<=(m-56)*11 then
local bJ=g.st
if not bJ and e.alive and q.S(a.hero)==g.c and g.cl>=45 and not a.noEvents and(P.prisonDays or 0)==0 and av('pl_last')then return end
z.gone();if not bJ and e.alive then av('pl_dead')end
return
end
if g.st then return end
if g.r<4 and n(100)<=16 then g.r=g.r+1;aJ(c(false,'Now ')..z.title(g));a.log(c(false,'A friend'),g.n..c(false,': now ')..z.title(g)..'.')elseif g.r>1 and n(100)<=7 then g.r=g.r-1;aJ(c(false,'A bad patch'))end
g.cl=v(0,g.cl-(j()-(g.did or g.b)>300 and 9 or 4)-x(g.cl/12))if g.cl>12 and g.cl<28 then a.log(c(false,'A friend'),g.n..c(false,' writes less and less. High time to turn up.'))end
if g.cl<=12 then g.st='lost';z.next=j()+1000+n(1200);aJ(c(false,'You drifted apart'));a.log(c(false,'A friend'),g.n..c(false,' does not write any more. Nobody quarrelled, it just happened.'));a.Past.add(c(false,'Drifted apart from a friend: ')..g.n..'.')end
end
function z.heir(aY)local g=z.e
z.left=z.alive()and g.cl>=35 and{n=g.n,f=g.f,m=aY,v=a_(0.05,60,3000)}or nil
z.e=nil;z.next=j()+120+n(200)end
local eY=P.mercy
function P.mercy(as)local i,aw=eY(as);local g=z.e
if z.alive()and g.k=='law'and g.r>=2 and g.cl>=35 and(q.Cities()[g.c]or{}).country==as.country then i=i+4+g.r*3 end
return i,aw
end
local b7=a.Story.epitaphLine
function a.Story.epitaphLine()local b,g=b7(),z.e
if not z.alive()or g.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..c(false,'The last to leave the grave was a friend: ')..g.n..'.'
end
local bP={doc={{false,'Ask to be treated'},function(e,g)if e.health>=90 then return nil,c(false,'You are well, and were shown out of the surgery.')end;e.health=D(100,e.health+8+g.r*5);if g.r>=3 then a.Body.heal()end;return c(false,'Your heart was listened to, your knee was tapped, and you were scolded for everything at once. Your health is better.')end},
law={{false,'Ask for help with a trial'},function(e,g)local as=P.legalCase;if not as or as.helped then return nil,as and c(false,'All that can be done in this case has been done.')or c(false,'You have no trial, thank heaven.')end;as.helped=1;local f=0.9-g.r*0.1;as.fine=L(as.fine*f);as.prisonDays=L(as.prisonDays*f);return c(false,'Three mistakes were found in the papers, and one love letter of the prosecutor\'s. The term and the fine are smaller.')end},
sea={{false,'Ask for a curiosity to sell'},function(e,g)local i=L(12*g.r*g.r*(0.5+n(100)/70));e.cash=e.cash+i;return c(false,'You got a parrot that swears in three languages. A priest bought it for ')..a.dollars(i)..'.'end},
stage={{false,'Ask to be mentioned from the stage'},function(e,g)local u=q.S(a.hero)or g.c;if ad.getFame(u)>=75 then return nil,c(false,'You are known already, and the audience asks for quiet.')end;ad.addFame(u,2+g.r*2);return c(false,'Hamlet thanked you before dying. The house turned round. Your fame has grown.')end},
}z.FAVOUR=bP
z.DO={{{false,'Spend an evening together'},true,nil,function(e,g)aE(9);bu(e,10,-12);local b={{false,'You played draughts for flicks on the forehead. Yours is red.'},{false,'You mended a stool. Now it is two stools, each with a leg too few.'},{false,'You argued which is stronger, a whale or a locomotive. You asked a passer-by, and he stayed until midnight.'},{false,'You cooked by the book. The book suffered too.'}};return w(b[n(#b)])end},
{{false,'Write a letter'},false,nil,function(e,g)aE(6);bu(e,4,-6);return c(false,'You wrote about the weather and it came out about life. The answer came in a week, with a jam stain.')end},
{{false,'Give a present'},true,function()return a_(0.02,5,2000)end,function(e,g,i)aE(e.cash+i<100 and 14 or 10);return c(false,'It was the very thing nobody had dared mention for five years. It stands in full view, and no one may touch it.')end},
{{false,'Ask for a loan'},false,nil,function(e,g)if g.me then return nil,c(false,'The last debt is still in the notebook.')elseif g.owe then return nil,c(false,'Your friend already owes you.')elseif g.cl<30 then return nil,c(false,'You are not close enough for such a request.')end
local i=b6();e.cash=e.cash+i;g.me,g.md=i,j()+365;aE(-3);return c(false,'It was given at once, with the face turned away so that you would not say thanks. For a year: ')..a.dollars(i)..'.'end},
{nil,false,nil,function(e,g)if g.cl<40 then return nil,c(false,'One asks this of a close friend.')elseif j()-(g.fav or-999)<180 then return nil,c(false,'You asked not long ago. A friendship is not a shop.')end
local b,aw=bP[g.k][2](e,g);if not b then return nil,aw end;g.fav=j();aE(-2);return b end},{{false,'Pay back the debt'},false,function()return G().me or 0 end,function(e,g)g.me,g.md=nil,nil;aE(8);return c(false,'You paid early. You were looked over in case you were ill.')end},
}function z.name(o)return w(z.DO[o][1]or bP[G().k][1])end
function z.ready()return z.alive()and j()-(G().did or-99)>=14 end
function z.doit(...)return(d.F[8019]or d.cold(8019,function()return d,c,P,z,a,q,aj,cc,j end))(...)end
local function bb(g)return g.st=='dead'and c(false,'in loving memory')or g.st and c(false,'out of touch')or g.cl>=80 and c(false,'like family')or g.cl>=55 and c(false,'a close friend')or g.cl>=30 and c(false,'a good friend')or c(false,'drifting away')end
local function al(...)return(d.F[8020]or d.cold(8020,function()return c,z,a,q,x,aj,b6,v,bb,j end))(...)end
d.reg('friend',{reset=function()z.e,z.next,z.left,z.say=nil,20+n(70),nil,nil end,week_end=_,year_end=cp,extra=function()return{e=z.e,n=z.next,l=z.left}end,
setExtra=function(s)z.e,z.next,z.left,z.say=s.e,s.n or j()+40,s.l,nil;if z.e then z.e.hist,z.e.used=z.e.hist or{},z.e.used or{}end end,deal_cards=function(ai)local g=z.e;if g then table.insert(ai,D(#ai+1,3),{c(false,'Friend: ')..g.n..' · '..bb(g),function()z.say=nil;a.screen='friend'end})end end,
screens={friend=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,aa,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local n=y.dice
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local l={last=-99};a.Tale=l
function l.page(az,I,s,cd,cb)local ao={}for o,p in ipairs(cd)do ao[o]={p[1],function(e,m)local b=p[2];if type(b)=='function'then b=b(e,m)end
if b==false then return false end
b=type(b)=='table'and y.say(b,m)or b
return b..(p[3]and y.fx(e,p[3],m)or'')end}end
y.add({[az]={must=cb,t=I,x=s,o=ao}})end
local V=l.page
local bR={}function l.menu(an)bR[#bR+1]=an end
function l.free(eN)return not a.noEvents and not y.q[1]and a.person.alive and j()-l.last>=(eN or 24)and q.S(a.hero)and(P.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function l.push(f,m)m=m or{};m.c=m.c or q.S(a.hero);if y.push(f,m)then l.last=j();return true end end
function l.part(a0,b9,aG)return v(b9,D(L(a.person.cash*a0),aG or 20000))end
function l.need(e,i)if e.cash<i then a.err=c(false,'Not enough money: ')..a.dollars(i)..'.';return true end end
function l.try(o,aT)return n(100)<=E(aT+ac.s(o)*6,8,93)end
function l.fame(i)local u=q.S(a.hero);if u then ad.addFame(u,i)end end
function l.case(r,eJ,d3)P.openCase(q.S(a.hero)or a.person.home or 1,w(r),eJ,d3,10)end
function l.gain(i)a.person.cash=a.person.cash+i;return a.dollars(i)end
local at={thrift={{false,'Thrift'},{false,'food lasts longer, but nobody calls you generous: persuading -3'},{talk=-3}},
brave={{false,'Fearlessness'},{false,'fights +8, threats +5, flight -5: you always start running too late'},{fight=8,scare=5,run=-5}},kind={{false,'A kind heart'},{false,'persuading +8, threats -8, you are attacked more often'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{false,'A hard heart'},{false,'threats +8, persuading -6, stronger nerves'},{scare=8,talk=-6},{stress=-2},'kind'},jail={{false,'Prison temper'},{false,'fights +6, threats +6, caught less often, persuading -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{false,'Dust of the road'},{false,'flight +6, persuading +3, but staying put is dreary'},{run=6,talk=3}},wary={{false,'Distrust'},{false,'attacked and robbed less often, persuading -5'},{prey=-25,caught=-3,talk=-5}},
merry={{false,'A merry temper'},{false,'persuading +6, the mood rises by itself, threats -5: nobody believes you'},{talk=6,scare=-5},{mood=2},'grump'},grump={{false,'Grumpiness'},{false,'threats +5, persuading -4, grumbling heals the nerves'},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{false,'Golden hands'},{false,'the neighbours bring things to mend: a little money every week, and a little less rest'},{},{energy=-2}},work={{false,'Workaholism'},{false,'a bonus for zeal on top of the pay; energy and mood drain away'},{},{energy=-2,mood=-1}},
lone={{false,'Used to being alone'},{false,'stealth +6, stronger nerves, persuading -4'},{sneak=6,talk=-4},{stress=-2}},light={{false,'Light fingers'},{false,'stealth +6, caught less often, but things jump into your pocket by themselves'},{sneak=6,caught=-5}},
ill={{false,'Hypochondria'},{false,'you take care of your health, not of your nerves'},{},{health=1,stress=1}},star={{false,'Used to fame'},{false,'persuading +7, stealth -6: you are recognised everywhere'},{talk=7,sneak=-6,caught=4}},
risk={{false,'A taste for risk'},{false,'fights +3, flight +3, a quiet life is annoying'},{fight=3,run=3,prey=8}},}local a4={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local h={s={c={},have={},no={}}};a.Temper=h
h.KIND,h.ORDER,h.TOP=at,a4,5
function h.has(f)return h.s.have[f]end
function h.count()local i=0;for N in pairs(h.s.have)do i=i+1 end;return i end
function h.give(f)local U=h.s.have;U[f]=a.year;local bc=at[f][5];if bc then U[bc]=nil end
a.log(c(false,'Character'),c(false,'This is you now: ')..a.lower(w(at[f][1]))..'.')a.Past.add(c(false,'Life left its mark: ')..a.lower(w(at[f][1]))..'.')end
h.more={}local dQ={false,'who you are'}
local function cf(aP)local i=0
for f in pairs(h.s.have)do i=i+(at[f]and at[f][3][aP]or 0)end
for N,an in ipairs(h.more)do i=i+(an(aP)or 0)end
return L(i)end
h.points=cf
for N,aY in ipairs({'talk','scare','caught','fight','run','sneak'})do
local au=ac[aY]
ac[aY]=function(...)local i,aw=au(...);local B=cf(aY)if B==0 then return i,aw end
aw=aw or{};aw[#aw+1]={B,dQ,#aw+1}return E(i+B,2,95),aw
end
end
local e6=ac.prey
function ac.prey()return E(e6()+cf('prey'),15,220)end
local function aO(e,m)h.give(m.q or'merry');return{false,'So be it. There is no arguing with oneself, only haggling.'}end
local function eI(e,m)local f=m.q or'merry'if l.try(4,12)then h.s.no[f]=1;return{false,'For a month you watched yourself like a detective. The habit took offence and left.'}end
h.give(f);return{false,'You fought fairly. The one you have known longest won.'}
end
local dA={{{false,'Yes, that is me'},aO,{mood=3}},{{false,'Fight it'},eI,{stress=5}}}y.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',212,function()return l,c,dA,n,V end)local aM={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}h.NEED=aM
local function K(f,fB,i)if fB then local u=h.s.c;u[f]=(u[f]or 0)+(i or 1)end end
local function aG(e)local O=0;for o,r in pairs(e.crafts or{})do if o~=24 and r>O then O=r end end;return O end
local function d2(e)local b=h.s;local u,J=b.c,b.was
local bj=(P.prisonDays or 0)>0
K('poor',e.cash<15);K('cell',bj);K('glad',(e.mood or 60)>=78 and not bj);K('sad',(e.mood or 60)<35);K('sick',(e.illness or 0)>0)K('toil',a.Jobs.current and e.energy<60)
K('alone',not bj and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))K('fame',q.S(a.hero)and ad.getFame(q.S(a.hero))>=50)if J then K('hurt',e.health<=J.h-14 and e.health<70);K('robbed',J.c>=25 and e.cash<J.c*0.45 and(b.bought or 0)<j()-7);K('swing',J.c>=100 and(e.cash>J.c*1.6 or e.cash<J.c*0.5))end
u.towns=#aa.visitedCityIds();u.craft=aG(e);u.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=e.health,c=e.cash}end
local bX=y.choose
function y.choose(o)local e,u=a.person,q.S(a.hero);local g=y.q[1]local m,O,b=e.cash,u and ad.getFame(u)or 0,e.stress or 0
local R=bX(o)if R and g and e==a.person then
local B,S=e.cash-m,(u and ad.getFame(u)or 0)-O
if S>=3 and B<=0 then K('good',true)elseif S<=-3 and B>=0 then K('bad',true)end
if B<0 then h.s.bought=j()end
end
return R
end
function h.ripe()local b=h.s;if h.count()>=h.TOP then return end
local A={}for N,f in ipairs(a4)do local p=aM[f];if not b.have[f]and not b.no[f]and(b.c[p[1]]or 0)>=p[2]then local bc=at[f][5]if not(bc and b.have[bc]and(b.c[p[1]]or 0)<(b.c[aM[bc][1]]or 0)*1.3)then A[#A+1]=f end end end
return A[1]and A[n(#A)]end
local function _(e)
if not e.alive then return end
d2(e)local b=h.s
for f in pairs(b.have)do local J=at[f]and at[f][4];if J then for C,i in pairs(J)do e[C]=E((e[C]or 50)+i,C=='health'and 1 or 0,C=='health'and F.healthCap(e)or 100)end end end
if b.have.thrift and n(4)==1 then e.rations=D(20,(e.rations or 0)+1)end
if b.have.hands and q.S(a.hero)and(P.prisonDays or 0)==0 then e.cash=e.cash+2+n(5)end
if b.have.work and a.Jobs.current then e.cash=e.cash+v(1,L((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==q.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then e.mood=v(0,(e.mood or 60)-2)end else b.at,b.stay=q.S(a.hero),0 end
if not l.free(28)or n(3)>1 then return end
local f=j()-(b.d or-999)>=120 and h.ripe()if f then b.d=j();l.push('te_'..f,{q=f})elseif b.have.light and not b.u1 and n(30)==1 then b.u1=1;l.push('te_urge')elseif b.have.risk and n(40)==1 and e.cash>=10 and j()-(b.u2 or-999)>900 then b.u2=j();local i=l.part(0.1,5,2000);l.push('te_idle',{v=i,m=a.dollars(i)})end
end
function h.lines()local Y={};for N,f in ipairs(a4)do if h.s.have[f]then Y[#Y+1]={w(at[f][1]),w(at[f][2]),h.s.have[f]}end end;return Y end
function h.heir()h.s={c={},have={},no={}}end
local function al(...)return(d.F[8021]or d.cold(8021,function()return c,h,a end))(...)end
l.menu(function()return c(false,'Character: traits ')..h.count()..c(false,' of 5'),a.go('temper')end)
local function ex()a.header(c(false,'About me'),a.person.name)local t=84
for N,an in ipairs(bR)do local b,eO=an();if b then a.btn(8,t,464,66,'',eO);a.text(20,t+21,b,440,21);t=t+74 end end
a.bottom(a.go('deals'))end
d.reg('temper',{reset=function()h.s={c={},have={},no={}};l.last=-99 end,week_end=_,
extra=function()return{s=h.s,l=l.last}end,setExtra=function(s)local b=s.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};h.s=b;l.last=s.l or-99 end,deal_cards=function(ai)ai[#ai+1]={c(false,'About me: character, secret, life\'s work'),a.go('self')}end,
screens={temper=al,self=ex},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local T={s={m={},heads={},hon=0,used={}}};a.Clan=T
local at={mayor={false,'mayor'},opus={false,'maker'},rich={false,'rich person'},crook={false,'terror of the district'},star={false,'darling of the public'},poor={false,'person without a cent'},plain={false,'quiet person'}}
T.KIND=at
function T.hall()if not T.l then T.l=Z.kept('hall');local A={};for o=1,40 do if T.l[o]then A[#A+1]=T.l[o]end end;T.l=A end;return T.l end
function T.kind()local ab,e=T.s.m,a.person
local aK=a.Street and a.Street.get().rep or 0
return ab.mayor and'mayor'or ab.opus and'opus'or(ab.top or 0)>=50000 and'rich'or((ab.cell or 0)>=52 or aK>=50)and'crook'or(ab.fame or 0)>=60 and'star'or e.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function T.bury()local e,A=a.person,T.hall();local bm=T.kind();T.s.k0=bm
for o=#A,1,-1 do if A[o].n==e.name and A[o].d==a.year and A[o].b==(e.birthY or 1900)then table.remove(A,o)end end
A[#A+1]={n=e.name,f=e.sex==2,b=e.birthY or 1900,d=a.year,k=bm,c=q.shortPlace(a.hero),w=T.s.m.opus,g=a.gid or 0}
while#A>14 do table.remove(A,1)end
T.l=A;Z.keep('hall',A)end
local bw=P.checkDeathBio
function P.checkDeathBio(...)local bJ=P.bioSaved;local R=bw(...)if not bJ and P.bioSaved then T.bury()end
return R
end
y.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:?',213,function()return T,F,l,c,a,n,D,V end)
y.later('dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',214,function()return T,l,c,a,q,n,v,V end)
local function fl(d_)local i=d_*3;local b=i>=1e5 and 10000 or i>=1e4 and 1000 or 100;return D(1e6,L(i/b)*b)end
local function dT(i)return i<0 and-i or i end
function T.honour(i)T.s.hon=E((T.s.hon or 0)+i,-100,100)end
local cw={watch={{false,'the watch that runs fast'},{talk=5}},ring={{false,'the heavy ring'},{scare=7}},boots={{false,'the worn-down boots'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aP)local b=T.s;local R=b.relic and cw[b.relic];local i=R and R[2][aP]or 0
if#b.heads>0 then if aP=='talk'then i=i+b.hon/12 elseif aP=='scare'and b.hon<0 then i=i-b.hon/12 end end
return i
end
local dP={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function T.heir(au)local b=T.s;local bm=b.k0 or'plain'b.heads[#b.heads+1]={n=au.name,f=au.sex==2,b=au.birthY or 1900,d=a.year,k=bm,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
T.honour(dP[bm]);b.m,b.will,b.k0={},nil,nil
local u=a.person.startCid;if u then ad.addFame(u,L(b.hon/4))end
b.due=j()+5;b.r2=j()+60;b.seen=nil
end
local function eH()local A=T.s.heads;return A[#A]end
local function de(J,e)if J.k=='rich'then return e.cash>=J.n elseif J.k=='fame'then return q.S(a.hero)and ad.getFame(q.S(a.hero))>=J.n end
if P.legalCase or(P.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>J.n then return nil end
return a.year>=J.by
end
T.willDone=de
local dl={false,'A light temper and long legs'}function T.pick()local A,Y=T.hall(),{}local e,a2=a.person,T.s.used
for o=1,#A do local g=A[o]if g.n~=e.name and not(a2[g.n]and a2[g.n]>=2)then
local aq={}local function K(f)if not a2[f]then aq[#aq+1]=f end end
if a.year<(g.b or 0)then K('wo_seer')elseif a.year>=(g.d or 0)then
if g.k=='mayor'or g.k=='star'or g.k=='opus'then K('wo_street')end
if g.k=='mayor'or g.k=='rich'then K('wo_bust')end
if g.k=='rich'then K('wo_chest')end
if g.k=='crook'then K('wo_thief')end
if g.k=='opus'and g.w then K('wo_work')end
if g.k=='poor'then K('wo_debt')end
if g.k~='plain'and g.k~='poor'then K('wo_book')end
if a.year-g.d<55 and a.year-g.d>=3 then K('wo_old')end
K('wo_ghost');if g.k=='plain'then K('wo_debt')end
end
for N,f in ipairs(aq)do Y[#Y+1]={f,g}end
end
end
return Y[1]and Y[n(#Y)]end
local function _(e)local b=T.s;local ab=b.m
if not e.alive then return end
ab.top=v(ab.top or 0,x(e.cash));if(P.prisonDays or 0)>0 then ab.cell=(ab.cell or 0)+1 end
if ad.mayorCid>0 then ab.mayor=1 end
local u=q.S(a.hero);if u then ab.fame=v(ab.fame or 0,ad.getFame(u))end
local C=eH()if C and b.due and j()>=b.due and l.free(0)then
local i=v(2000,fl(e.cash));if l.push('dy_will',{n=C.n,f=C.f,v=i,m=a.dollars(i)})then b.due=nil end;return
end
if C and b.r2 and j()>=b.r2 and not b.due and l.free(7)then if l.push('dy_relic',{n=C.n,f=C.f})then b.r2=nil end;return end
local J=b.will
if J and C then
local ag=de(J,e)if ag and l.free(7)then if l.push('dy_done',{n=C.n,f=C.f})then b.will=nil;a.Past.add(c(false,'The family wish is fulfilled.'),true)end;return
elseif(ag==nil or a.year>J.by)and l.free(7)then if l.push('dy_fail',{n=C.n,f=C.f})then b.will=nil end;return end
end
if not l.free(35)or j()<150 or n(6)>1 then return end
if C and j()-(b.fd or-999)>500 then
local A={};for N,f in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[f]then A[#A+1]=f end end
if A[1]then
local f=A[n(#A)];local i,cK=C.n,C.f;if f=='dy_cousin'or f=='dy_rumble'then i,cK=a.Foe.somebody(nil,n(2)==1)end
local r=l.part(0.03,12,2500);if l.push(f,{n=i,f=cK and true or false,v=r,m=a.dollars(r)})then b.fd,b.used[f]=j(),1 end;return
end
end
if j()-(b.wd or-999)>420 then
local p=T.pick()if p then
local g=p[2];local r=p[1]=='wo_chest'and 90+n(200)or l.part(0.02,6,300)
if l.push(p[1],{n=g.n,f=g.f and true or false,v=r,m=p[1]=='wo_work'and tostring(g.w)or p[1]=='wo_seer'and w(dl)or a.dollars(r)})then b.wd=j();b.used[p[1]]=1;b.used[g.n]=(b.used[g.n]or 0)+1;a.Past.add(c(false,'A trace of a past life: ')..g.n..'.')end
end
end
end
local dR={rich={false,'The wish: save up '},fame={false,'The wish: fame 50 in your town'},pure={false,'The wish: ten years with no trial and no night work'}}
local function eg(...)return(d.F[8022]or d.cold(8022,function()return T,at,c,cw,w,a,dR,dT,x,v,D end))(...)end
l.menu(function()if#T.s.heads>0 then return c(false,'The house of ')..a.Family.surname(a.person.name,false)..c(false,' · honour ')..T.s.hon,a.go('house_tree')end end)
d.reg('clan',{reset=function()T.s={m={},heads={},hon=0,used={}};T.l=nil end,week_end=_,extra=function()return{s=T.s}end,setExtra=function(s)local b=s.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;T.s=b end,screens={house_tree=eg},
})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={}};a.Secret=h
local function cS(i)h.s.q=E((h.s.q or 0)+i,0,100);return i>0 and c(false,' It is clearer now.')or''end
local function da()return(h.s.q or 0)>=55 end
local function cR(fd,eF,I)a.Know.addContact(h.s.p or'?',c(fd,eF),q.S(a.hero)or 1,I or 60)end
local X={med={{false,'Half a locket'},{false,'Since childhood you have worn half a locket. Mother says she bought it at a fair, and drops a cup every time.'},{false,'Ask the jewellers'}},
doc={{false,'Somebody else\'s name'},{false,'One letter in your birth certificate has been scraped out. The ink is different, the stamp has slipped. The clerk, they say, was in a great hurry that day.'},{false,'Dig in the archive'}},
twin={{false,'Somebody with your face'},{false,'In a nearby town people greeted you, paid you back a debt and called you by another name. You had never been there.'},{false,'Question the travellers'}},
pay={{false,'An unknown benefactor'},{false,'Every autumn a money order comes without a name. The form always says one word: "Live." The hand shakes more each year.'},{false,'Watch the post office'}},
}local a4={'med','doc','twin','pay'}h.LIST,h.ORDER=X,a4
y.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:?',215,function()return l,c,h,n,cR,cS,v,D,V,da end)
y.later('sq_pay3:? sq_pay:?',216,function()return l,c,h,a,cR,cS,V,da end)
local function av(f)local b=h.s;local r=b.k=='pay'and(f=='sq_pay'and 900+n(12)*100 or 10+n(20))or nil;return l.push(f,{n=b.p,f=b.f and true or false,v=r,m=r and a.dollars(r)or nil})end
local function dW(e)local i,C=a.Foe.somebody(nil,n(2)==1);local f=a4[n(4)]
if f=='pay'then i,C=a.Foe.somebody(nil,false)elseif f=='med'then i,C=a.Foe.somebody(nil,true)elseif f=='doc'then i,C=a.Foe.somebody(nil,false)elseif f=='twin'then i,C=a.Foe.somebody(nil,e.sex==2)end
h.s={k=f,n=0,q=0,p=i,f=C,next=j()+250+n(300)}a.log(c(false,'A secret'),w(X[f][1])..'. '..w(X[f][2]))
end
function h.advance()local b=h.s
if not av('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=j()+420+n(500);return true
end
local function _(e)local b=h.s
if not e.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not y.q[1]then b.n=3 end
if not b.k then if j()>=(b.wait or 60)and l.free(20)then dW(e)end;return end
if j()>=b.next and l.free(24)and b.n<4 then h.advance()end
end
function h.search(...)return(d.F[8023]or d.cold(8023,function()return d,l,c,P,h,w,a,q,n,D,j end))(...)end
function h.heir()h.s={none=n(2)==1 or nil,wait=j()+500}end
local dp={{false,'The secret left without a goodbye.'},{false,'You learned the truth and stayed yourself.'},{false,'The truth was found, and you are glad of it.'}}
local function al(...)return(d.F[8024]or d.cold(8024,function()return dp,c,X,h,y,w,a,x,D,j end))(...)end
local b7=a.Story.epitaphLine
function a.Story.epitaphLine()local m,b=b7(),h.s;if not b.k then return m end
local O=c(false,'The secret "')..w(X[b.k][1])..(b.fin and b.fin>=2 and c(false,'" was solved.')or c(false,'" remained a secret.'))return m and m..' '..O or O
end
a.Tale.menu(function()local b=h.s;if b.k then return c(false,'A secret: ')..a.lower(w(X[b.k][1]))..(b.fin and''or' · '..D(3,b.n)..'/3'),function()h.say=nil;a.screen='secret'end end end)
d.reg('secret',{reset=function()h.s,h.say={wait=40+n(120)},nil end,week_end=_,extra=function()return{s=h.s}end,setExtra=function(s)h.s,h.say=s.s or{wait=j()+60},nil end,screens={secret=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={did={},due={}}};a.Fork=h
local function eE(f,t,m)local B=h.s.due;B[#B+1]={k=f,d=j()+t*365+n(700),n=m.n,f=m.f and true or false}end
local function fi(o,i)local e=a.person;e.stats[o]=E((e.stats[o]or 5)+i,1,10)end
local function eX(b)a.Past.add(b,true)end
y.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:?',217,function()return F,l,c,ad,a,q,n,eE,eX,v,D,V,fi end)
y.later('fk_door1:? fk_door2:?',218,function()return F,c,a,q,V end)
local function fA(f)return function()h.s.w={k=f,y=a.year+20,b=a.year,c=a.person.cash};return{false,'The envelope is sealed and the address is simple: yourself, in twenty years. The postman asked whether it would not be easier to wait.'}end end
y.later('le_write:? le_yes:? le_no:?',219,function()return c,h,a,V,fA end)
local dg={rich={false,'"Do not die poor"'},love={false,'"Do not end up alone"'},road={false,'"See the world"'},pure={false,'"Stay decent"'}}function h.kept(...)return(d.F[8025]or d.cold(8025,function()return a end))(...)end
local cr={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}h.FORKS=cr
local function _(e)local b=h.s
if not e.alive then return end
local aC=F.age(e)if not l.free(24)then return end
if not b.w and not b.wrote and aC>=16 and aC<=34 and j()>=60 and n(8)==1 then if l.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local J=b.w;b.w,b.w0=nil,J;l.push(h.kept(J)and'le_yes'or'le_no',{m=w(dg[J.k])});return end
for o,g in ipairs(b.due)do if j()>=g.d then
local r=l.part(0.05,60,4000);if l.push(g.k,{n=g.n,f=g.f,v=r,m=a.dollars(r)})then table.remove(b.due,o)end;return
end end
local i=0;for N in pairs(b.did)do i=i+1 end
if i<3 and aC>=19 and aC<=62 and j()-(b.fd or-2000)>=2200 and j()>=400 and n(20)==1 then
local A={}for N,f in ipairs(cr)do if not b.did[f]and not((f=='fk_fire'or f=='fk_card')and e.cash<60)then A[#A+1]=f end end
local f=A[1]and A[n(#A)];if not f then return end
local r=f=='fk_fire'and v(40,x(e.cash*0.7))or f=='fk_card'and v(30,x(e.cash*0.6))or f=='fk_sign'and l.part(0.6,200,15000)or l.part(0.15,80,3000)local m,C=a.Foe.somebody(nil,n(2)==1)if l.push(f,{n=m,f=C and true or false,v=r,m=a.dollars(r)})then b.did[f],b.fd=a.year,j()end
end
end
function h.heir()h.s={did={},due={}}end
d.reg('fork',{reset=function()h.s={did={},due={}}end,week_end=_,extra=function()return{s=h.s}end,setExtra=function(s)local b=s.s or{};b.did,b.due=b.did or{},b.due or{};h.s=b end,})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={}};a.Opus=h
local X={{id='book',c={15,13},t={false,'A novel about rain'},x={false,'A book they will read on trains and put under their heads.'},
s={{false,'The first sentence'},{false,'A hero who will not obey'},{false,'The middle, where everybody gets stuck'},{false,'Cross out the best parts'},{false,'The last full stop'}}},
{id='clock',c={7,3},t={false,'A clock with a dancing bear'},x={false,'A tower clock. At noon a bear comes out and dances; at midnight he only bows.'},
s={{false,'A drawing on the tablecloth'},{false,'Seven hundred cogs'},{false,'The bear'},{false,'A chime that startles nobody'},{false,'Up the tower'}}},{id='cure',c={12,13},t={false,'A cure for the fog cough'},x={false,'Half the country coughs with it. Incurable, they say. So say those who have not tried.'},
s={{false,'Forty jars of mould'},{false,'The mouse survived'},{false,'The mouse bit the professor'},{false,'A hundred volunteers'},{false,'The factory and the first batch'}}},
{id='bridge',c={21,4},t={false,'The bridge that sings'},x={false,'Over the river where three bridges have drowned. This one will sing in the wind, if the cables are right.'},
s={{false,'Ask the river'},{false,'The piers'},{false,'The cables'},{false,'March an elephant across'},{false,'The first note'}}},{id='song',c={25,23},t={false,'An opera for one saucepan'},x={false,'All in earnest: love, death, a chorus. The saucepan has the leading part.'},
s={{false,'A tune from the kitchen'},{false,'Find the right saucepan'},{false,'The chorus does not laugh'},{false,'Rehearsal with no light'},{false,'Opening night'}}},{id='tree',c={8,20},t={false,'An apple tree that blooms in winter'},x={false,'A variety that does not exist. You saw it in a dream and remember the taste.'},
s={{false,'Two hundred grafts'},{false,'The first winter'},{false,'Goats'},{false,'One blossom'},{false,'An apple'}}},}h.LIST=X
local function a7()return X[h.s.k or 0]end
local function a1(B)local e=a.person;return v(F.craftLevel(e,B.c[1]),x(F.craftLevel(e,B.c[2])*0.8))end
h.skill=a1
local aM=35
local function ci(i)h.s.q=E((h.s.q or 40)+i,0,100);return i>0 and c(false,' The work is better for it.')or i<0 and c(false,' The work has suffered.')or''end
y.later('op_doubt:? op_fire:? op_rival:? op_money:?',220,function()return l,c,h,a,q,n,v,V,ci end)
local cx={book={{false,'Eleven people bought it. Nine of them to prop up a wardrobe. Two read it, and come to see you on Thursdays.'},{false,'A critic wrote: "One gets wet." It was praise.'},{false,'On the day it came out it rained, and nobody opened an umbrella. On trains people miss their stops.'}},
clock={{false,'The bear came out at noon and got stuck. Now the pigeons dance, around him.'},{false,'The bear dances, with a slight limp. That is exactly why the town loves him.'},{false,'The whole town stood gaping. The bear danced, bowed and, the children swear, winked.'}},
cure={{false,'The cough stayed, but the hiccups are gone. Grateful hiccuppers write to you.'},{false,'It helps seven out of ten. The other three say it tastes good.'},{false,'For the first time in a hundred years it is quiet in the fog. People go out at night to listen.'}},
bridge={{false,'The bridge stands and keeps silent. In a strong wind it grumbles a little.'},{false,'The bridge sings one note. The piano tuner says it is an A, and comes to listen.'},{false,'The wind rose and the bridge began to sing. A cabman stopped his horse, took off his hat and put it on the horse.'}},
song={{false,'The audience laughed in the third act, where the death is. The saucepan bore up best of all.'},{false,'A standing ovation. There were no seats, to be sure.'},{false,'After the last stroke there was a minute of silence. Then the whole house went home and hugged their saucepans.'}},
tree={{false,'The tree blooms in May, like any other. But you talk to it, and it listens.'},{false,'In January a single blossom opened. They guarded it with lanterns.'},{false,'Snow, the moon, and a white tree that smelled of summer. People walked to it all night.'}},
}y.later('op_last:?',221,function()return h,V end)function h.finish(...)return(d.F[8026]or d.cold(8026,function()return c,h,ad,cx,w,a,q,E,a7,n,x,a1 end))(...)end
local function c1()local b=h.s;return b.k and not b.fin and not b.turn and j()-(b.did or-99)>=7 end
function h.start(...)return(d.F[8027]or d.cold(8027,function()return d,c,X,h,aM,w,a,x,j,a1 end))(...)end
local function aG(B)return 42+x(a1(B)*0.45)end
local function c8(i,p)local b,B=h.s,a7();b.did=j();b.pr=b.pr+i;if p<0 or b.q<aG(B)then ci(D(p,p<0 and p or aG(B)-b.q))end
F.gainCraft(a.person,B.c[1],1)if b.pr>=100 then b.pr=100;b.turn=j()+1 end
end
function h.work(...)return(d.F[8028]or d.cold(8028,function()return d,l,c,P,h,a,a7,n,x,D,j,ci,c1,a1,c8 end))(...)end
function h.fee()return l.part(0.02,6,400)end
local dN={'op_doubt','op_fire','op_rival','op_money'}local function _(e,aI)local b=h.s;if not e.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;e.cash=e.cash+(b.inc or 0)end
local B=a7();if not B or b.fin then return end
if b.auto and c1()and(P.prisonDays or 0)==0 and q.S(a.hero)and e.energy>=45 then e.energy=e.energy-10;c8(4+x(a1(B)/40),n(3)==1 and 1 or 0)end
if b.turn and j()>=b.turn and(b.st==5 and not y.q[1]and q.S(a.hero)and(P.prisonDays or 0)==0 or l.free(14))then
local r=b.st==4 and l.part(0.5,250,20000)or l.part(0.05,15,1500);local i,C=a.Foe.somebody(nil,n(2)==1)local f=b.st==5 and'op_last'or dN[b.st]if l.push(f,{n=i,f=C and true or false,m=w(B.t),v=r,s2=a.dollars(r)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c(false,'A life\'s work'),w(B.s[b.st])..'.')end end
end
end
function h.heir()local b=h.s;h.s={inc=b.inc,left=b.left}end
local function ce(...)return(d.F[8029]or d.cold(8029,function()return F,c,X,h,aM,w,a,a1 end))(...)end
local function al(...)return(d.F[8030]or d.cold(8030,function()return d,c,h,cx,w,a,E,a7,x,v,j,ce end))(...)end
l.menu(function()local b,B=h.s,a7()return B and c(false,'A life\'s work: ')..a.lower(w(B.t))..(b.fin and''or' · '..b.st..'/5')or c(false,'A life\'s work: choose'),function()h.say=nil;a.screen='opus'end end)
d.reg('opus',{reset=function()h.s,h.say={},nil end,week_end=_,extra=function()return{s=h.s}end,setExtra=function(s)h.s,h.say=s.s or{},nil end,screens={opus=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local n=y.dice
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local X={{id='zero',t={false,'From nothing'},x={false,'Give away every cent and have $3,000 within five years.'},go=function(e)e.cash=0 end,f=function(e,m)if e.cash>=3000 then return true end;if j()-m.d>1826 then return false end end},
{id='pure',t={false,'Clean hands'},x={false,'Twenty years with no trial, no prison and no night work.'},f=function(N,m)if P.legalCase or(P.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>m.j then return false end;if j()-m.d>=7305 then return true end end},
{id='home',t={false,'Stay-at-home'},x={false,'Fifteen years without leaving the town you are in now.'},f=function(N,m)if q.S(a.hero)~=m.c then return false end;if j()-m.d>=5479 then return true end end},
{id='road',t={false,'Tumbleweed'},x={false,'See twelve settlements within ten years.'},f=function(N,m)if#a.Know.visitedCityIds()>=D(12,m.n)then return true end;if j()-m.d>3652 then return false end end},
{id='kids',t={false,'A big table'},x={false,'Raise four children.'},f=function(e)if#a.Family.kids>=4 then return true end;if F.age(e)>60 then return false end end},{id='mayor',t={false,'The young mayor'},x={false,'Become mayor before you are thirty-six.'},f=function(e)if ad.mayorCid>0 then return true end;if F.age(e)>=36 then return false end end},
{id='free',t={false,'Free as a bird'},x={false,'Twelve years with no boss and no wages.'},f=function(N,m)if a.Jobs.current then return false end;if j()-m.d>=4383 then return true end end},{id='ace',t={false,'A hundred out of a hundred'},x={false,'Bring one craft to a hundred.'},f=function(e)for f,r in pairs(e.crafts or{})do if f~=24 and r>=100 then return true end end;if F.age(e)>70 then return false end end},
{id='rich',t={false,'A quarter of a million'},x={false,'Have $250,000 in your wallet.'},f=function(e)if e.cash>=250000 then return true end end},{id='old',t={false,'The old oak'},x={false,'Live to eighty-five.'},f=function(e)if F.age(e)>=85 then return true end end},
}local h={s={}};a.Dare=h
h.LIST=X
function h.stars()if not h.st then h.st=Z.kept('dares')end;return h.st end
function h.open()return not h.s.k and j()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function h.take(o)local B=X[o];if not h.open()then return false end
return d.tx(function()local i=0;for N,I in ipairs(q.Cities())do if not I.ghost then i=i+1 end end
h.s={k=o,d=j(),c=q.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=v(3,i-1)}if B.go then B.go(a.person)end
a.log(c(false,'A challenge'),w(B.t)..'. '..w(B.x));return true
end)end
local function e2(...)return(d.F[8031]or d.cold(8031,function()return c,X,h,ad,Z,w,a,q end))(...)end
local function bw(aI)local b,e=h.s,a.person;if not b.k or b.st or not e.alive then return end
local R=X[b.k].f(e,b);if R==nil then return end
e2(R);if aI then aI.stopReason=R and c(false,'Challenge met: ')..w(X[b.k].t)or c(false,'The challenge is lost')end
end
h.check=bw
function h.heir()h.s={}end
local function c7(s,t,R,eM)
local ak={}for o=0,10 do local m=-math.pi/2+o*math.pi/5;local p=o%2==0 and R or R*0.42;ak[#ak+1]=s+p*math.cos(m);ak[#ak+1]=t+p*math.sin(m)end
if eM then for f=1,#ak-2,2 do for k=0,3 do local C=k/4;a.line(s+(ak[f]-s)*(1-C),t+(ak[f+1]-t)*(1-C),s+(ak[f+2]-s)*(1-C),t+(ak[f+3]-t)*(1-C))end end
else for f=1,#ak-2,2 do a.line(ak[f],ak[f+1],ak[f+2],ak[f+3])end end
end
local function ea(...)return(d.F[8032]or d.cold(8032,function()return c,X,h,w,a,c7 end))(...)end
local dv={mayor={{false,'The town takes off its hat'},{false,'The office is empty, the clock goes on'}},opus={{false,'The thing remains'},{false,'The maker has stepped out for a minute'}},
rich={{false,'The fortune stayed at home'},{false,'There are no pockets there'}},crook={{false,'The whole town sleeps soundly'},{false,'The police sent a wreath'}},star={{false,'Curtain'},{false,'The audience will not leave'}},
poor={{false,'Nothing is left but kind words'},{false,'Gone, with a hole in the pocket'}},plain={{false,'The neighbours noticed the silence'},{false,'The kettle has gone cold'}},
}local dE={mayor={false,'"The potholes were the same, but each was known by name," says the street sweeper.'},opus={false,'"I asked how much was left. A little more, I was told. Twenty years," says a neighbour.'},
rich={false,'"The tips were exact, to the cent. We respected that," says a waiter.'},crook={false,'"My watch came back by post. With a note that it was fast," says the judge.'},
star={false,'"I was at every performance. Even the ones that were just buying bread," says an admirer.'},poor={false,'"I was given the last pie. Only later did I understand it was the last," says a boy.'},
plain={false,'"Every morning we nodded to each other. Today I nodded to the door," says the postman.'},}local ac={};a.Obit=ac
function ac.score(...)return(d.F[8033]or d.cold(8033,function()return F,h,a,E,x,v,D end))(...)end
function ac.came()
local i=1;for N,u in ipairs(a.Know.contacts)do if(u.trust or 0)>=30 then i=i+1 end end
local C=q.S(a.hero)and ad.getFame(q.S(a.hero))or 0
return i+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+v(0,C)*4+(a.Foe and a.Foe.e and 1 or 0)end
local dO={{85,{false,'A life they write books about'}},{65,{false,'A great life'}},{45,{false,'A good life'}},{25,{false,'An ordinary life, and those are hard to find'}},{0,{false,'A short draft'}}}
function ac.verdict(i)for N,r in ipairs(dO)do if i>=r[1]then return w(r[2])end end end
local function fv(...)return(d.F[8034]or d.cold(8034,function()return c,w,a end))(...)end
local function al(...)return(d.F[8035]or d.cold(8035,function()return dv,F,c,X,P,h,ac,dE,w,a,q,x,v,c7,fv end))(...)end
l.menu(function()local b=h.s;return b.k and c(false,'Challenge: ')..a.lower(w(X[b.k].t))..(b.st==2 and c(false,' · met')or b.st==1 and c(false,' · lost')or'')or c(false,'Challenges'),a.go('dares')end)
d.reg('obit',{reset=function()h.s,h.st={},nil end,week_end=function(N,aI)bw(aI)end,extra=function()return{s=h.s}end,setExtra=function(s)h.s=s.s or{}end,deal_cards=function(ai)if h.open()then table.insert(ai,D(#ai+1,3),{c(false,'Challenges: take one for a life'),a.go('dares')})end end,
screens={obit=al,dares=ea},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={crew={},plan={}}};a.Heist=h
local bg={{false,'The safe-cracker'},{false,'The talker'},{false,'The muscle'},{false,'The driver'}}local bt={{{false,'whistles when scared'}},{{false,'is afraid of the dark'}},{{false,'never without a sandwich'}},{{false,'believes in dreams'}},
{{false,'gets the hiccups'}},{{false,'writes poems on receipts'}},{{false,'feeds every dog'}},{{false,'never lies on Fridays'}},}local a5={{{false,'quietly'},1,3},{{false,'by cunning'},2,5},{{false,'by force'},3,1}}
local X={{id='train',t={false,'The mail train'},x={false,'Once a month it carries the wages of the whole district. The guards play dominoes.'},loot=7000,base=46,gear=400,
a={{false,'The station'},{false,'The safe car'},{false,'The bridge'}}},{id='casino',t={false,'The Fortuna casino'},x={false,'The money is counted in the basement, under the stage. The louder the song, the bigger the take.'},loot=11000,base=40,gear=900,
a={{false,'The hall'},{false,'The basement'},{false,'The back door'}}},{id='museum',t={false,'The Commandant\'s Tear'},x={false,'A diamond the size of a pigeon\'s egg under glass, six watchmen and one very attentive cat.'},loot=17000,base=33,gear=1500,
a={{false,'The roof'},{false,'The diamond room'},{false,'The cat'}}},{id='mint',t={false,'The mint'},x={false,'They make money there. Literally. Nobody has ever left with a sack, and everybody remembers why.'},loot=32000,base=22,gear=3500,
a={{false,'The gatehouse'},{false,'The press room'},{false,'The wall'}}},}h.LIST,h.ROLE,h.WAY,h.QUIRK=X,bg,a5,bt
local function cP(e,i)e.health=v(6,e.health-i)end
local function ap()return X[h.s.k or 0]end
local function fg(I)return D(q.Cities()[I]and q.Cities()[I].class or 1,5)end
function h.able()return F.age(a.person)>=18 and j()-(h.s.last or-9999)>=1800 end
function h.close(eP)local b=h.s;h.s={open=b.open,n=b.n,last=eP and j()or b.last,due=b.due,crew={},plan={}}end
function h.chance(...)return(d.F[8036]or d.cold(8036,function()return h,ac,a5,ap end))(...)end
local dt={{{false,'The lock sighed and opened. The watchman said "thank you" in his sleep.'},{false,'You went through so quietly that later you doubted you had been there.'},{false,'Not a sound. Only somebody\'s stomach, in time with the clock.'}},
{{false,'They took you for inspectors and complained about the boss. You promised to look into it.'},{false,'In five minutes the guard was holding the door for you and showing pictures of his children.'},{false,'"Are you from Simon?" "We are." Nobody knows who Simon is, but he was a great help.'}},
{{false,'The door came out with its frame. The guards looked at it and decided not to interfere.'},{false,'It took nine seconds. Eight of them went on finding the light switch.'},{false,'Three were tied up with their own scarves. One asked for it tighter: warmer that way.'}},
}local dh={{{false,'Quiet it was not: a bucket fell. It fell for a long time, down every step.'},{false,'The pick broke. You opened the door by the handle: it was not locked. But they heard.'}},
{{false,'"Simon died last year," said the guard, and reached for the bell.'},{false,'The pass turned out to be a bathhouse ticket. They let you through, but remembered you.'}},
{{false,'The wall was stronger. It rang like a bell for about three minutes.'},{false,'You won, but very loudly. In the house next door they lit the lamps and applauded.'}},
}local function aS(o,J)return function()local b=h.s;if not ap()then return{false,'The night is already over.'}end
local ag=n(100)<=h.chance(o,J);local ca=b.crew[a5[J][2]]local aF=w(ag and dt[J][n(3)]or dh[J][n(2)])if ag then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(J==3 and 2 or 1);if ca and n(2)==1 then aF=aF..' '..ca.n..': '..w(bt[ca.q][1])..'.'end end
b.act=o+1
if o<3 then h.next('he_'..ap().id..(o+1))elseif(b.al or 0)>=1 then h.next('he_run')else h.next('he_split')end
return aF
end end
local function fy(o,m,O,u,b2)return{{m,aS(o,1),b2},{O,aS(o,2),b2},{u,aS(o,3),b2}}end
local ds={stress=4,energy=-5}
y.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',222,function()return ds,V,fy end)
local function cF(e)local b=h.s;local B=ap()or X[1]l.case({false,'The heist of the century'},500,({1300,1700,2000,2900})[b.k or 1]);if P.legalCase then P.legalCase.dueDay=j()+4 end
e.stress=D(100,(e.stress or 0)+25);a.Past.add(c(false,'The great heist failed: ')..w(B.t)..'.',true);h.close(true)
end
local function eK(aT,aO,cB)return function(e)local b=h.s;if not ap()then return{false,'The chase left without you.'}end
local bA=b.crew[4];local i=E(aT+ac.s(3)*2+ac.s(2)*2+(bA and bA.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if n(100)<=i then b.keep=aO;h.next('he_split');return bA and c(false,'The sirens fell behind at the river. At the wheel: ')..bA.n..c(false,'; it was much like flying.')or{false,'You ran so fast that you overtook your own shadow.'}end
if cB then cP(e,cB)end
cF(e);return{false,'Lights on every side. The detective said "Beautiful", and asked for your hands. There will be a trial.'}end end
y.later('he_run:?',223,function()return c,X,h,ac,a,q,cF,n,x,eK,j,V end)
function h.take()local b,B=h.s,ap();return B and L(B.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function bl(...)return(d.F[8037]or d.cold(8037,function()return c,X,h,ac,w,a,q,n,x,D,j,ap end))(...)end
y.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',224,function()return l,c,h,ac,a,n,bl,x,cP,D,j,V end)
function h.next(f)local b=h.s;b.at=f;b.atd=j();return h.show()end
function h.show()local b=h.s;local m={c=q.S(a.hero)or b.cid or 1}if b.at=='he_split'then m.v=h.take();m.m,m.s2=a.dollars(m.v),tostring(b.cut or 40)end
if y.push(b.at,m)then b.at=nil;a.screen='scene';return true end
end
local function aj()local b=h.s;if(P.prisonDays or 0)>0 or q.S(a.hero)~=b.cid then a.err=c(false,'You have to be in the town of ')..q.title(q.Cities()[b.cid or 1])..'.';return false end;return true end
function h.start(...)return(d.F[8038]or d.cold(8038,function()return d,c,X,P,h,w,a,q,n,j,fg end))(...)end
function h.cut(i)local b=h.s;b.cut=E((b.cut or 40)+i,b.low or 10,80);if i<0 and b.low and b.cut<=b.low then a.err=c(false,'No lower: this much was already promised to the crew.')end end
function h.hire(...)return(d.F[8039]or d.cold(8039,function()return d,c,h,ac,bt,w,a,E,n,x,aj,v,j end))(...)end
function h.fire(R)local b=h.s;if b.crew[R]then d.tx(function()h.say=b.crew[R].n..c(false,' leaves and promises to keep quiet.');b.crew[R]=nil;return true end)end end
function h.scout(...)return(d.F[8040]or d.cold(8040,function()return d,c,h,ac,w,a,q,n,x,aj,v,D,j end))(...)end
function h.way(o)local b=h.s;b.plan[o]=(b.plan[o]or 0)%3+1 end
function h.ready()local b=h.s;local i=0;for N in pairs(b.crew)do i=i+1 end;return b.k and i>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,i end
function h.go(...)return(d.F[8041]or d.cold(8041,function()return d,l,c,h,a,aj,ap end))(...)end
local function _(e)local b=h.s;if not e.alive then return end
if b.at and not y.q[1]and q.S(a.hero)and(P.prisonDays or 0)==0 then h.show();return end
if b.k and(b.act or 0)>0 and not b.at and not y.q[1]then h.close(true);return end
local g=b.due;if g and j()>=g.d and(l.free(10))then if l.push(g.k,{n=g.n,f=g.f,v=g.v,m=a.dollars(g.v)})then b.due=nil;b.who=g.n end;return end
if b.k and j()-b.since>540 then a.log(c(false,'Big work'),c(false,'You waited too long, and the crew broke up.'));h.close();return end
local aK=a.Street and a.Street.get()if not b.open and not b.asked and F.age(e)>=20 and e.cash>=300 and l.free(40)and n(((aK and aK.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local i,C=a.Foe.somebody(nil,n(2)==1);l.push('he_call',{n=i,f=C and true or false})end
end
function h.heir()h.s={crew={},plan={}}end
local function bX(...)return(d.F[8042]or d.cold(8042,function()return c,X,h,w,a end))(...)end
local function al(...)return(d.F[8043]or d.cold(8043,function()return c,h,bt,bg,w,a,q,a5,bX,x,ap end))(...)end
d.reg('heist',{reset=function()h.s,h.say={crew={},plan={}},nil end,week_end=_,extra=function()return{s=h.s}end,setExtra=function(s)local b=s.s or{};b.crew,b.plan=b.crew or{},b.plan or{};h.s,h.say=b,nil end,
deal_cards=function(ai)local b=h.s;local aK=a.Street and a.Street.get()if b.k or b.open or aK and(aK.jobs or 0)>=5 then ai[#ai+1]={b.k and c(false,'Big work: ')..a.lower(w(ap().t))or c(false,'Big work'),function()h.say=nil;a.screen='heist'end}end end,
screens={heist=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={done={}}};a.Riddle=h
local aH={{id='bell',t={false,'The bell is gone'},x={false,'In the night a bell weighing half a ton vanished from the tower. Nobody heard a thing, which is what hurts most.'},
p={{false,'The belfry'},{false,'The rope'},{false,'Tracks in the yard'},{false,'The bell-ringer'},{false,'The night baker'}},e={false,'{n}: "It woke me for forty years. I wanted to sleep in, once." The bell was found in a haystack, also asleep.'}},
{id='statue',t={false,'The statue has left'},x={false,'On the square there is an empty pedestal and a note: "Out. Back by lunch." Lunch was yesterday.'},p={{false,'The pedestal'},{false,'The note'},{false,'A cart in the bushes'},{false,'The flower seller'},{false,'The pigeon keeper'}},
e={false,'{n}: "I only meant to wash him. A hundred years in the dirt, and people looking." The statue was sitting in the bathhouse, clean and pink.'}},
{id='pies',t={false,'The night pie-eater'},x={false,'Every night pies vanish from the window sills. A clean plate is left, and a coin, always a cent short.'},
p={{false,'The sill'},{false,'The clean plate'},{false,'Crumbs to the fence'},{false,'The pie widow'},{false,'The boy in the tree'}},e={false,'{n}: "At home they put me on cabbage." Everybody wept, and a pie was put on the sill. A cabbage one.'}},
{id='mill',t={false,'The ghost of the mill'},x={false,'At night there is a light in the old mill and somebody sings bass. The miller has been dead for twenty years, and he was a tenor.'},
p={{false,'The millstones'},{false,'A candle end'},{false,'Flour on the floor'},{false,'The dam keeper'},{false,'The angler'}},e={false,'{n}: "They will not let me sing at home." Next week the whole town came to the mill with stools. There were not enough tickets.'}},
{id='post',t={false,'Letters with no stamps'},x={false,'The whole town is getting unsigned letters: "You are a good person." People are in a panic. Three have already confessed to being good.'},
p={{false,'The handwriting'},{false,'The envelope'},{false,'The letter box'},{false,'The postman'},{false,'The chemist'}},e={false,'{n}: "Nobody ever wrote to me, so I began myself." Next day the post brought {n} a sack of letters. With no stamps.'}},
{id='goat',t={false,'A goat on the council'},x={false,'The election was won by a goat called Margaret. A hundred and twelve votes are in one hand. The goat is already asking for an office.'},
p={{false,'The ballots'},{false,'The ballot box'},{false,'The inkwell'},{false,'The election clerk'},{false,'Margaret herself'}},e={false,'{n}: "At least she makes no promises." The council conferred and left the goat a voice, an advisory one. The roads were mended within a week.'}},
}local bM={{{false,'left-handed'},{false,'right-handed'},{false,'The knot and the scratches were made by a left hand.'},{false,'The knot was pulled tight by a right hand, like everybody\'s.'},{false,'"The left hand it was, I saw it!"'},{false,'"It was the right hand that waved, for sure."'}},
{{false,'tall'},{false,'short'},{false,'Marks at a height no short person could reach.'},{false,'Everything was touched low, close to the ground.'},{false,'"A huge shadow, up to the lamp!"'},{false,'"A tiny figure, I took it for a child."'}},
{{false,'smokes a pipe'},{false,'does not smoke'},{false,'Ash, warm and smelling of cherry.'},{false,'No ash, no smell of smoke, but a mint wrapper.'},{false,'"There was a smell of smoke, a nice one."'},{false,'"No smoke at all. I have a nose, you know."'}},
{{false,'walks with a limp'},{false,'walks evenly'},{false,'One footprint is deeper than the other.'},{false,'The footprints are even, as if along a ruler.'},{false,'"The steps went: tap, shuffle. Tap, shuffle."'},{false,'"The walk was light and even, with a skip in it."'}},
{{false,'in a yellow scarf'},{false,'in a grey coat'},{false,'A yellow thread on a nail.'},{false,'A grey thread on a nail, from a coat.'},{false,'"The scarf was like a lantern."'},{false,'"A grey figure, lost in the night."'}},
{{false,'cannot stand dogs'},{false,'loves dogs'},{false,'The dog was shut in the shed, with a bone thrown from afar.'},{false,'The dog did not bark; its belly has been scratched.'},{false,'"They went three yards round to avoid my dog."'},{false,'"My dog was wagging its tail. The traitor."'}},
}h.CASES,h.ATTR=aH,bM
local bg={{false,'the chemist\'s'},{false,'the school'},{false,'the bathhouse'},{false,'the undertaker\'s'},{false,'the band'},{false,'the tax office'},{false,'a retired circus act'},{false,'the pawnshop'},{false,'the choir'},{false,'the beehives'}}
local bN={{false,'"Better ask the neighbours. The things they will tell you about me!"'},{false,'"I was asleep that night. The pillow will confirm it."'},{false,'"Me? Never. And how much does one get for it?"'},{false,'"You ask well. Tea?"'},{false,'"If you find out who it was, shake their hand. I mean, arrest them."'}}
y.later('rd_call:?',225,function()return h,j,V end)function h.fits(o,a9)local b=h.s;local p=b.who[o];local bF=0
for f,u in ipairs(b.cl)do if not a9 or u[3]then if p.a[u[1]]~=u[2]then if f<=3 then return false end;bF=bF+1 end end end
return bF<=1 and(a9 or bF==1)end
function h.open(...)return(d.F[8044]or d.cold(8044,function()return aH,bN,c,h,bg,w,a,q,n,j end))(...)end
local function aj()if(P.prisonDays or 0)>0 or q.S(a.hero)~=h.s.c then a.err=c(false,'That is in another town: ')..q.title(q.Cities()[h.s.c or 1])..'.';return false end;return true end
function h.talk(o)local b=h.s;local p=b.k and b.who[o];if not p or not aj()or(p.met or 0)>=2 or not a.Week.spend(30)then return false end
return d.tx(function()p.met=(p.met or 0)+(ac.s(5)>=7 and 2 or 1);p.met=D(2,p.met);b.say=p.n..': '..y.say(bN[(p.h+p.met)%#bN+1],p);return true end)
end
function h.look(o)local b=h.s;local u=b.k and b.cl[o];if not u or u[3]or not aj()or not a.Week.spend(45)then return false end
return d.tx(function()u[3]=1;b.say=nil;return true end)end
function h.clue(o)local u=h.s.cl[o];return w(bM[h.s.at[u[1]]][(o<=3 and 3 or 5)+1-u[2]])end
function h.trait(p,k)return w(bM[h.s.at[k]][2-p.a[k]])end
function h.accuse(...)return(d.F[8045]or d.cold(8045,function()return d,aH,c,h,ac,ad,y,w,a,q,n,aj,D,j end))(...)end
local function _(e)local b=h.s;if not e.alive then return end
if b.k and j()>b.by then b.done[aH[b.k].id]=1;b.last=j();a.log(c(false,'A mystery'),c(false,'Time ran out, the trail is cold: ')..a.lower(w(aH[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or j()<90 or j()-(b.last or-999)<300 or not l.free(24)or n(14)>1 then return end
local A={};for o,u in ipairs(aH)do if not b.done[u.id]then A[#A+1]=o end end
if A[1]then local f=A[n(#A)];b.last=j();l.push('rd_call',{k=f,m=w(aH[f].t)})end
end
function h.heir()local b=h.s;if not b.k then b.done,b.fin={},nil end end
local function al(...)return(d.F[8046]or d.cold(8046,function()return aH,c,h,bg,w,a,q,v,j end))(...)end
d.reg('riddle',{reset=function()h.s={done={}}end,week_end=_,
extra=function()return{s=h.s}end,setExtra=function(s)local b=s.s or{};b.done=b.done or{};h.s=b end,deal_cards=function(ai)local b=h.s;if b.k then ai[#ai+1]={c(false,'A mystery: ')..a.lower(w(aH[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,P,y,ad,F,l,ac,bp=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local h={s={done={}}};a.Era=h
local X={{id='steam',y=1900,t={false,'The age of steam'},r={{false,'Food is 10% cheaper'},{false,'The police go on foot: caught less by 4'},{false,'Everybody coughs: nerves are strong'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={false,'Jazz and the dry law'},r={{false,'Shadow firms bring in half as much again'},{false,'Ordinary trade +8%'},{false,'The police are fiercer: caught more by 4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={false,'The great crash'},r={{false,'Trade -12%, towns grow poor'},{false,'Goods are 15% cheaper'},{false,'More robberies in the streets'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={false,'Ration cards and blackout'},r={{false,'Food is 30% dearer, goods 15%'},{false,'It is dark: stealth +6'},{false,'Strangers are trusted less: persuading -3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={false,'The great rebuilding'},r={{false,'Towns grow, trade +10%'},{false,'People are kinder: persuading +4'},{false,'Fewer attacks'}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={false,'Everybody looks up'},r={{false,'The mood rises by itself'},{false,'Trade +6%'},{false,'The police have radios: caught more by 3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={false,'The time of queues'},r={{false,'Goods are 20% dearer'},{false,'Trade -6%, shadow trade +25%'},{false,'It is all about whom you know: persuading +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={false,'Shoulder pads and money'},r={{false,'Trade +15%'},{false,'Goods are 10% dearer'},{false,'Threats +4: people talk like that now'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={false,'The wired world'},r={{false,'Cameras on poles: caught more by 7, stealth -5'},{false,'Goods are 10% cheaper'},{false,'Fewer attacks, more boredom'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}h.LIST=X
function h.no(t)local i=1;for o,g in ipairs(X)do if(t or a.year)>=g.y then i=o end end;return i end
function h.now()return X[h.no()]end
local e7,dX=bp.priceMult,bp.bizMult
function bp.priceMult(I,am)local g=h.now();return e7(I,am)*(am==1 and(g.food or 1)or am~=2 and(g.goods or 1)or 1)end
function bp.bizMult(C)local g=h.now();return dX(C)*(C.illegal and(g.dark or 1)or not C.illegal and(g.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aP)local g=h.now().pts;return g and g[aP]or 0 end
local cv={steam={{false,'The world hums and smells of coal. Everything has been invented, say the papers; it only remains to wipe the windows. At the station a lady asks whether the speed will blow off her hat.'}},
jazz={{false,'Wine has been banned, and everybody has started to drink it. Behind a door marked "Coffins" a trumpet is playing. Dresses are shorter, nights are longer.'}},
bust={{false,'On Tuesday everybody was rich. On Wednesday a stockbroker asked you for an apple. He had something to sit on: a sack of shares.'}},
ration={{false,'Windows are crossed with tape, the lamps are out. Bread is rationed, and jokes are served in small portions too. Neighbours who have not spoken for ten years are sharing potatoes.'}},
build={{false,'Scaffolding, mortar and whistling everywhere. A bricklayer gives every brick a name. "This is Zoe. She will hold the window."'}},
space={{false,'A little star beeps on the radio, and the whole street stands on the roofs with binoculars. The sweeper says somebody will have to clean up there, too.'}},
queue={{false,'The queue goes round the corner. In front they do not know what is being sold; behind they do not know it has run out. In the middle two people got married.'}},
boom={{false,'Everybody talks on a telephone the size of an iron. A neighbour has bought a pager and waits for it to beep. It does not. The neighbour is happy.'}},
net={{false,'You can write to somebody at the other end of the world. You wrote: "Hello." The answer came in a second: "Who is this?" It made you think.'}},
}local function eR(m,O,u)return{{{false,'Put on your best and go out'},m,{mood=8,fame=1}},{{false,'Sit it out at home, with tea'},O,{stress=-10}},u}end
y.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',226,function()return X,cv,eR,V end)
local cq={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function e8(am)return function(e,m)local i=m.v or 50;if h.s.lend then return{false,'You have already put money into one wonder. The second can wait.'}end;if l.need(e,i)then return false end;e.cash=e.cash-i;h.s.lend={v=i,d=j()+200+n(300),e=am};return{false,'They gave you a receipt with a flourish. The flourish cost more than the paper. Expect news in half a year or a year.'}end end
y.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',227,function()return F,l,c,ac,a,n,x,V,e8 end)
local function _(e)local b=h.s;if not e.alive then return end
local f=h.no();local g=X[f]if g.wk and(P.prisonDays or 0)==0 and n(2)==1 then for C,i in pairs(g.wk)do e[C]=E((e[C]or 50)+i,0,100)end end
local A=b.lend
if A and j()>=A.d and l.free(0)then
local u=cq[A.e]or cq.jazz;local df=n(100)<=u[1];local r=df and L(A.v*u[2])or A.v
if l.push(df and'er_pay'or'er_lost',{v=r,m=a.dollars(r),s2=w(y.defs['ea_'..A.e].t)})then b.lend=nil end;return
end
if b.e~=f then if not b.e and a.year>g.y+2 and j()<400 and n(6)>1 then return end;if l.free(7)then if l.push('er_'..g.id,{})then b.e,b.ed=f,j();a.Past.add(c(false,'A new age: ')..w(g.t)..'.')end end;return end
if not b.done[g.id]and not b.lend and j()-(b.ed or 0)>240 and l.free(30)and n(30)==1 then
local i=l.part(0.12,15,8000);if l.push('ea_'..g.id,{v=i,m=a.dollars(i)})then b.done[g.id]=1 end
end
end
function h.heir()h.s.lend=nil end
local function al(...)return(d.F[8047]or d.cold(8047,function()return c,X,h,cv,w,a end))(...)end
l.menu(function()return c(false,'The times: ')..a.lower(w(h.now().t)),a.go('era')end)d.reg('era',{reset=function()h.s={done={}}end,week_end=_,city_mod=function(I)local g=h.now();if g.econ then I.econMod=(I.econMod or 0)+g.econ end end,
extra=function()return{s=h.s}end,setExtra=function(s)local b=s.s or{};b.done=b.done or{};h.s=b end,screens={era=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ar,y,F,aa,ct,l,W=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Items,a.Tale,a.Family
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local M={s={}};a.Kin=M
local function b4(b)local U=7;for o=1,#b do U=(U*31+b:byte(o))%100003 end;return U end
local dj={'brave','kind','merry','lone','risk','work'}local dk={brave={false,'fears nothing'},kind={false,'pities everyone, geese included'},merry={false,'makes even the teacher laugh'},lone={false,'plays best in silence'},risk={false,'bets on everything, lunch included'},work={false,'will not get up until it is done'}}
function M.mate(p)local U,Y=b4(p.n),{}for k=1,6 do Y[k]=3+x(U/(k*13+5))%6 end
return Y
end
function M.fit(f)if not f.st then
local m,O=a.person.stats or{},W.p and M.mate(W.p)local U=b4(f.n)+x(f.b or 0)%997
f.st={}for k=1,6 do f.st[k]=E(L(((m[k]or 5)+(O and O[k]or 3+x(U/(k*7+2))%5))/4+2)+x(U/(k*5+3))%4-1,2,8)end
f.ch=dj[U%6+1]end
f.up=f.up or{0,0,0,0,0,0}return f
end
function M.lift(f,k)M.fit(f);if f.st[k]<9 and(f.up[k]or 0)<3 then f.st[k],f.up[k]=f.st[k]+1,(f.up[k]or 0)+1;return true end end
function M.trait(f)M.fit(f);return w(dk[f.ch])end
local dD={{false,'helper'},{false,'skilled hand'},{false,'chief'},{false,'person of weight'}}
function M.job(f)M.fit(f);return F.craftName(f.craft or({4,2,5,11,9,14})[M.best(f)])..', '..w(dD[f.r or 1])end
function M.best(f)local O=1;for k=2,6 do if f.st[k]>f.st[O]then O=k end end;return O end
local function ay(i)return v(1,L(i*ar.here()))end
M.cost1=ay
M.PRICE={nan=9,priv=14,board=24,tut=8,uni=180,dear=1900,gift=6000}local function cV()for N,f in ipairs(W.kids)do if not f.away and W.kidAge(f)<12 then return true end end end
function M.cost()local u,z=0,M.PRICE
if M.s.nan then u=u+ay(z.nan)end
for N,f in ipairs(W.kids)do u=u+(f.sch==2 and ay(z.priv)or f.sch==3 and ay(z.board)or 0)+(f.tut and ay(z.tut)or 0)end
return u
end
local aT=W.weekCost
function W.weekCost()local u=aT();return(u>0 and v(1,L(u*ar.here()))or 0)+M.cost()end
local function aF(f,b)a.err=f.n..': '..b end
function M.hire(...)return(d.F[8048]or d.cold(8048,function()return d,l,c,M,a,ay,cV,j end))(...)end
function M.school(...)return(d.F[8049]or d.cold(8049,function()return d,W,l,c,M,a,ay,v,aF end))(...)end
function M.tutor(f)local m=W.kidAge(f)if not f.tut and(m<6 or m>18 or f.away)then aF(f,c(false,'a tutor is for ages six to eighteen.'));return false end
if not f.tut and l.need(a.person,ay(M.PRICE.tut)*2)then return false end
d.tx(function()f.tut=not f.tut and 1 or nil end)aF(f,f.tut and c(false,'the tutor is strict and eats the biscuits.')or c(false,'the tutor is gone, the biscuits are safe.'));return true
end
function M.canUni(f)local m=W.kidAge(f);return m>=17 and m<=27 and(f.edu or 1)>=2 and(f.edu or 1)<4 and not f.uni end
function M.study(...)return(d.F[8050]or d.cold(8050,function()return d,l,c,M,a,ay,D,aF end))(...)end
function M.give(f)local e=a.person;local i=l.part(0.1,10,50000)if(f.gift or-99)>j()-60 then aF(f,c(false,'there was money not long ago. You will spoil them.'));return false end
if l.need(e,i)then return false end
d.tx(function()e.cash=e.cash-i;f.cash=(f.cash or 0)+i;f.gift=j();f.bond=D(100,f.bond+7)end)aF(f,c(false,'the money has arrived, ')..a.dollars(i)..c(false,'. It stays in the family.'));return true
end
local function bD(m)return W.kids[m.k or 0]or{n=m.n or'?',bond=50,st={5,5,5,5,5,5}}end
local function aE(m,i)local f=bD(m);f.bond=E((f.bond or 50)+i,0,100)end
local function e3(e,i)if l.need(e,i)then return false end;e.cash=e.cash-i;return true end
y.later('kn_nan:? kn_spoon:? kn_snob:? kn_night:? kn_gift:? kn_fight:? kn_talk:? kn_wed:? kn_grand:? kn_loan:? kn_firm:? kn_proud:? kn_share:?',228,function()return l,aa,c,M,a,q,n,x,bD,v,D,aE,V,e3 end)
y.later('kn_widow:? kn_far:?',229,function()return a,V end)
local function av(f,o,ao)local p=W.kids[o];local m={n=p.n,f=p.f and true or false,k=o}for s,r in pairs(ao or{})do m[s]=r end
if m.v then m.m=a.dollars(m.v)end
if l.push(f,m)then M.s.last=f;return true end
end
local dF={70,200,620,2200}local function cp(...)return(d.F[8051]or d.cold(8051,function()return W,c,M,dF,a,n,v,D,j,L end))(...)end
local function _(e)if not e.alive then return end
local b=M.s
if b.nan and not cV()then b.nan=nil;a.log(c(false,'Family'),c(false,'The nanny looked at the children, said "done" and left.'))end
for N,f in ipairs(W.kids)do
if f.sch and(W.kidAge(f)>17 or f.away)then f.sch=nil end
if f.tut and(W.kidAge(f)>18 or f.away)then f.tut=nil end
if b.nan and not f.away and f.bond<45 then f.bond=f.bond+1 end
end
if M.cost()>0 and e.cash<1 then b.bad=(b.bad or 0)+1 else b.bad=nil end
if(b.bad or 0)>=3 then b.bad,b.nan=nil,nil;for N,f in ipairs(W.kids)do f.sch,f.tut=nil,nil end;a.log(c(false,'Family'),c(false,'There is no money for the nanny and the school. The children came home together with the bills.'))end
if b.share then local p=b.share;if l.push('kn_share',{n=p.n,f=p.f and true or false,v=v(5,x(e.cash/p.d)),m=a.dollars(v(5,x(e.cash/p.d)))})then b.share=nil end;return end
if b.hello then local p=b.hello;if l.push(p[1],{s2=p[2]})then b.hello=nil end;return end
if#W.kids==0 or not l.free(18)then return end
if b.due then local p=b.due;b.due=nil;if W.kids[p[2]]then local r=p[1]=='kn_wed'and l.part(0.08,25,20000)or l.part(0.04,15,10000);av(p[1],p[2],{s2=p[3],v=r})end;return end
if j()<(b.next or 0)or n(3)>1 then return end
local aq={}local function K(f,o,ao)if f~=b.last then aq[#aq+1]={f,o,ao}end end
for o,f in ipairs(W.kids)do
M.fit(f);local m=W.kidAge(f)if b.nan and m>=3 and m<12 and not f.away then K('kn_nan',o);if m<9 then K('kn_spoon',o)end end
if f.sch==2 then K('kn_snob',o,{v=ay(26)})elseif f.sch==3 then K('kn_night',o)end
if m>=8 and m<=16 and not f.away then K('kn_gift',o,{v=ay(20)});K('kn_fight',o);K('kn_talk',o)end
if m>=20 and f.away and not f.uni then
if e.cash>=60 then K('kn_loan',o,{v=l.part(0.12,20,30000)})end
if m>=23 and e.cash>=200 and a.Stake.room()and not f.firm then K('kn_firm',o,{v=l.part(0.3,100,60000)})end
if(f.r or 1)>=3 then K('kn_proud',o)end
end
end
local g=aq[1]and aq[n(#aq)]if g and av(g[1],g[2],g[3])then b.next=j()+70+n(90);if g[1]=='kn_firm'then W.kids[g[2]].firm=1 end end
end
function W.next()local Y=W.heirs()local p=W.p;if p and p.st>=2 and a.year-p.by<82 then Y[#Y+1]='sp'end
if#Y==0 then Y[1]='far'end
return Y
end
local function bZ(au)local U=b4(au.name)+a.year;local C=U%2==0
return{n=W.freeName(C,U%8+1),f=C,age=18+U%12,st=M.mate({n=au.name..U}),craft=U%20+1}end
M.distant=bZ
function W.continueAs(...)return(d.F[8052]or d.cold(8052,function()return d,W,ct,aa,c,M,y,a,q,E,n,bZ,x,v,D,j end))(...)end
local dn={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local du={{false,'no school'},{false,'school'},{false,'college'},{false,'university'}}
function M.learning(f)if f.uni then return f.uni.k==2 and c(false,'a dear university, until ')..f.uni.y or c(false,'university, until ')..f.uni.y end
if f.sch then return f.sch==2 and c(false,'a private school')or c(false,'a boarding school')end
return w((f.away or W.kidAge(f)>=18)and du[f.edu or 1]or dn[f.edu or 1])end
local function fj(f,t)local e_=F.statNames()for k=1,6 do
local s,bK=16+(k-1)%2*232,t+x((k-1)/2)*26
a.text(s,bK,e_[k],136,16);a.box(s+138,bK+5,62,10);a.ink(s+140,bK+7,x(58*f.st[k]/10),6);a.bold(s+206,bK,tostring(f.st[k]),20,16)
end
return t+84
end
local function bC()local e=a.person;return e.housing~='none'and e.homeCid==q.S(a.hero)end
local function em(...)return(d.F[8053]or d.cold(8053,function()return d,W,F,l,c,M,a,E,n,x,bC,v,D,j,fj end))(...)end
local function ce(s,t,J,e0,m,O,an)a.btn(s,t,J,66,'',an);a.text(s+6,t+10,m,J-12,18,true);a.text(s+6,t+36,O,J-12,16,true);if e0 then a.box(s+4,t+4,J-8,58);a.box(s+5,t+5,J-10,56)end end
local function eu(...)return(d.F[8054]or d.cold(8054,function()return W,c,M,a,ay,ce end))(...)end
local function ed(...)return(d.F[8055]or d.cold(8055,function()return W,F,c,M,a,bZ end))(...)end
local function bj(s,t,J,U,m,O,an)if an then a.card(s,t,J,U,an)else a.box(s,t,J,U)end
a.bold(s+5,t+3,m,J-10,17);if O then a.text(s+5,t+24,O,J-10,15)end
end
function M.tree(...)return(d.F[8056]or d.cold(8056,function()return W,F,c,M,a,bj,x,v,D end))(...)end
function M.lawyer()for N,f in ipairs(W.kids)do
if W.kidAge(f)>=22 and(f.craft==14 or(f.uni or(f.edu or 1)>=4)and M.fit(f).st[4]>=7)then return f end
end
end
function M.defend(as,f)if(f.bond or 50)<30 then a.err=f.n..c(false,': "You will manage. You always did."');f.bond=D(100,(f.bond or 50)+3);return end
d.tx(function()as.hasLawyer,as.kin=true,f.n;as.star=(f.r or 1)>=3 and 1 or nil;f.bond=D(100,(f.bond or 50)+8)end)end
d.reg('kin',{reset=function()M.s={}end,week_end=_,year_end=function()for o,f in ipairs(W.kids)do cp(f,o)end end,extra=function()return{s=M.s}end,setExtra=function(s)M.s=s.s or{}end,
screens={kid=em,upbring=eu,heir=ed},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ar,y,aa,l=a.World,a.Civic,a.Scene,a.Know,a.Tale
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local ah={s={run=0}};a.Feast=ah
local bS={[1]={{false,'Bread and tea'},{false,'Cheap. After a month your health begins to go.'}},[2]={{false,'Frugal'},{false,'Porridge, cabbage, porridge. Enough if you carry no sacks.'}},
[4]={{false,'Hearty'},{false,'Soup, bread and butter, a pie on Sundays.'}},[7]={{false,'Plentiful'},{false,'Meat every day and a second helping. A better mood.'}},
[15]={{false,'Refined'},{false,'A tablecloth and three forks. Calmer nerves, and people talk.'}},[40]={{false,'Your own cook'},{false,'The cook shouts in French. Guests, fame and, in the end, gout.'}},
}local dm={[1]={{false,'Willow-herb tea and a crust. The crust was a present.'},{false,'A stale roll and tea that remembers yesterday.'},{false,'Tea from a machine and a view of somebody else\'s dinner.'}},
[2]={{false,'Potatoes from your own patch. The patch is the neighbour\'s.'},{false,'Porridge; upstairs it smells of cutlets.'},{false,'Soup of the day. They do not say which day.'}},
[4]={{false,'Eggs, milk, a cabbage pie. The cow is called Lucy.'},{false,'Beetroot soup, a cutlet, stewed fruit. All of it hot.'},{false,'A hot dinner of three courses and a napkin.'}},
[7]={{false,'A goose, sour cream, honey. The village knows about the goose.'},{false,'A roast, fish on Thursdays, jam without counting.'},{false,'Meat, cheese and fruit out of season.'}},
[15]={{false,'The best fish in the river. The fisherman now greets you first.'},{false,'Pate, game and a wine that has a surname.'},{false,'Oysters. You pretend to know how one eats them.'}},
[40]={{false,'The cook weeps: the village has no truffles. He found chanterelles and all are happy.'},{false,'Ten courses. The cook took offence and carried the eleventh away.'},{false,'A lobster, ice from overseas, an orchestra in the kitchen.'}},
}function ah.name(e)return w((bS[e]or bS[4])[1])end
function ah.joy(aA)local i=aA>=40 and 8 or aA>=15 and 6 or 4;return ah.s.run>=9 and x(i/2)or i end
y.later('fd_bread:? fd_queue:? fd_egg:? fd_cook:? fd_gout:?',230,function()return ah,l,aa,c,a,q,v,V end)local function aD(e,eL,bb,aK)e.satiety=E(e.satiety+eL,0,100);e.mood=E((e.mood or 60)+bb,0,100);e.stress=E((e.stress or 0)-aK,0,100)end
local bT={{false,'a banker'},{false,'a factory owner'},{false,'a shipowner'},{false,'a publisher\'s widow'},{false,'a retired minister'},{false,'a theatre owner'}}local function ba(d1,fs)
if n(100)>d1 then return''end
local C=n(2)==1;local i=a.Foe.somebody(nil,C);local R=n(#bT)if R==4 then i=a.Foe.somebody(nil,true)end
aa.addContact(i,w(bT[R]),q.S(a.hero),fs)return' '..c(false,'A new acquaintance: ')..i..', '..w(bT[R])..'.'
end
local bq={{{false,'An inn with a tablecloth'},{false,'food +65, a little fame'},1,0,9999,9,90,function(e)aD(e,65,14,14);if e.dineDay~=j()then l.fame(2);e.dineDay=j()end;return c(false,'The cloth is white but for a stain shaped like Italy. They remembered you.')end},
{{false,'An expensive restaurant'},{false,'food, nerves, useful acquaintances'},3,0,9999,60,150,function(e)aD(e,80,22,24);l.fame(4)return({c(false,'The head waiter called you by name. You had not introduced yourself.'),c(false,'The bill came in a velvet folder, so that you would fall softly.'),c(false,'The portion would fit on a fingernail. A very tasty fingernail.')})[n(3)]..ba(45,38)end},
{{false,'A box at the opera'},{false,'intellect, nerves, high society'},3,1600,9999,45,200,function(e)aD(e,0,16,20);a.Odds.read(2);l.fame(3)return({c(false,'The hero took forty minutes to die. The third row managed to nap and wake up.'),c(false,'The tenor took a note and would not give it back. They clapped to make him let go.')})[n(2)]..ba(40,36)end},
{{false,'A day at the races'},{false,'a bet: you may win six times over'},2,1700,9999,40,240,function(e,i)aD(e,10,8,8)if n(100)<=13+a.Odds.s(6)then e.cash=e.cash+i*6;return c(false,'Your horse was frightened by a hat and came first. You won ')..a.dollars(i*6)..'.'end
return c(false,'Your horse ran beautifully, thinking of other things. It arrived, but later.')..ba(25,34)end},{{false,'Three days at a spa'},{false,'nerves to nothing, health +6'},2,1750,9999,110,0,function(e)
for N=1,3 do if e.alive then a.Week.restDay()end end
if not e.alive then return''end
aD(e,20,20,80);e.health=D(100,e.health+6);e.energy=100
return c(false,'The water smelt of eggs and the neighbours of generals. For three days nobody wanted anything from you.')..ba(35,40)end},
{{false,'A portrait in oils'},{false,'once in five years, the family honour'},2,1500,9999,300,180,function(e)if(e.oilY or-9)>a.year-5 then return nil,c(false,'The paint on the last one is still wet.')end
e.oilY=a.year;aD(e,0,14,4);a.Clan.honour(6);l.fame(5)return c(false,'The painter removed the double chin and added a horse. You have no horse, but nobody asks.')end},
{{false,'A balloon flight'},{false,'a view of all you own, and a risk'},2,1784,9999,150,180,function(e)aD(e,0,26,26);l.fame(8)if n(100)<=8 then e.health=v(1,e.health-12);return c(false,'You landed in the mayor\'s pond. The mayor was there with a rod. Health -12, but you got acquainted.')end
return c(false,'From above the town is small, and debts cannot be seen at all.')end},{{false,'A ball at your house'},{false,'needs a house of your own · fame +15'},1,0,9999,500,300,function(e)
if e.housing~='own'then return nil,c(false,'A ball is given in a house of one\'s own, not in a rented room.')end
if(e.ballD or-99)>j()-60 then return nil,c(false,'The parquet has not forgiven the last ball yet.')end
e.ballD=j();aD(e,40,24,10);l.fame(15);a.Clan.honour(4)for N,u in ipairs(aa.contacts)do if u.cid==q.S(a.hero)then u.trust=D(100,(u.trust or 14)+6)end end
return c(false,'They danced until morning. Two spoons and a count went missing; the count was found. Everyone you know in town is closer now.')..ba(90,48)end},
{{false,'A fountain with your name'},{false,'one for a town · family honour +25'},2,1600,9999,12000,120,function(e)ah.s.font=ah.s.font or{};local u=tostring(q.S(a.hero))if ah.s.font[u]then return nil,c(false,'Your fountain is already here. The pigeons are pleased.')end
ah.s.font[u]=a.year;aD(e,0,30,10);l.fame(40);a.Clan.honour(25)a.log(c(false,'The town'),c(false,'A fountain was opened, named after ')..e.name..'.')return c(false,'A band, a ribbon, a speech. The water came at the third attempt, straight at the mayor.')end},
{{false,'A two-week cruise'},{false,'big company, big cards, a big rest'},3,1850,9999,900,0,function(e)for N=1,14 do if e.alive then a.Week.restDay()end end
if not e.alive then return''end
aD(e,60,40,100);e.health=D(100,e.health+10);e.energy=100
if a.Family.p and n(2)==1 then local p=a.Family.p;p.love=D(100,(p.love or 50)+20)end
return c(false,'An iceberg was seen, but from afar. The captain let you hold the wheel, and regretted it.')..ba(80,50)end},
}ah.LUX=bq
function ah.open()local I,Y=q.city(a.hero),{};if I then for o,p in ipairs(bq)do if I.class>=p[3]and a.year>=p[4]and a.year<=p[5]then Y[#Y+1]=o end end end;return Y end
function ah.go(...)return(d.F[8057]or d.cold(8057,function()return d,ar,ah,l,bq,y,a,q,n,v,j end))(...)end
y.later('lx_soup:? lx_glove:? lx_twin:? lx_tip:?',231,function()return ar,l,aa,c,a,q,n,D,V end)
local function _(e,aI)if not e.alive then return end
local b,aA=ah.s,aI and aI.plan or a.Week.foodPlan
b.run=aA>=7 and(b.run or 0)+1 or 0
b.thin=aA==1 and(b.thin or 0)+1 or 0
if b.thin>4 and b.thin%2==0 then e.health=v(1,e.health-1)end
if aA>=15 and q.S(a.hero)then
if n(3)==1 then l.fame(aA==40 and 2 or 1)end
if a.Family.p and a.Family.p.cid==q.S(a.hero)and n(3)==1 then a.Family.p.love=D(100,(a.Family.p.love or 50)+1)end
end
if not l.free(20)or j()<(b.next or 0)then return end
local f=b.thin>=6 and'fd_bread'or aA==40 and b.run>8 and n(8)==1 and'fd_cook'or aA>=15 and b.run>50 and n(8)==1 and'fd_gout'or aA<=2 and n(30)==1 and'fd_queue'or aA>=2 and aA<=7 and n(50)==1 and'fd_egg'
if f and l.push(f,{v=l.part(0.03,20,3000),m=a.dollars(l.part(0.03,20,3000))})then b.next=j()+150 end
end
local function eA(...)return(d.F[8058]or d.cold(8058,function()return ar,dm,c,bS,w,a,q,L end))(...)end
local function eo(...)return(d.F[8059]or d.cold(8059,function()return ar,ah,c,bq,w,a,q,x,v end))(...)end
d.reg('feast',{reset=function()ah.s={run=0}end,week_end=_,extra=function()return{s=ah.s}end,setExtra=function(s)ah.s=s.s or{run=0};ah.s.run=ah.s.run or 0;ah.msg=nil end,screens={table=eA,luxe=eo},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ar,y,F,aa,aQ,l,bs,P=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Jobs,a.Tale,a.Odds,a.EduLaw
local n,V=y.dice,l.page
local function j()return a.elapsed or 0 end
local ae={s={st=0,shut={}}};a.Axe=ae
local aM={10,32,52,68}local function a8()return aQ.current end
local function az(k)return k.cid..':'..k.employer end
local function ck()ae.s.stu=j()end
local fa=bs.read
function bs.read(i)ck();return fa(i)end
function ae.fit(...)return(d.F[8060]or d.cold(8060,function()return ae,F,aM,bs,a,E,x,a8,v,D,j end))(...)end
function ae.line(...)return(d.F[8061]or d.cold(8061,function()return ae,c,a8 end))(...)end
local cU=aQ.listVacancies
function aQ.listVacancies(af,d0,e9)local Y,A=nil,cU(af,d0,e9)for o,r in ipairs(A)do
if(ae.s.shut[af..':'..r.employer]or 0)>j()then if not Y then Y={};for f=1,o-1 do Y[f]=A[f]end end
elseif Y then Y[#Y+1]=r end
end
return Y or A
end
local function c6(k,J)return v(1,L(k.weeklyPay*(J or D(8,1+x((k.weeksWorked or 0)/26)))))end
local function b8(aw)local k=a8();if not k then return end;a.log(c(false,'Job'),aw..' '..k.employer..'.');aQ.quit();ae.s.st,ae.s.rum=0,nil end
ae.lose=b8
local function c2(k,ab)k.basePay=v(3,L((k.basePay or k.weeklyPay)*ab));k.weeklyPay=aQ.effectivePay(a.person,k.basePay,k.craftId or 3)end
local function d4(k)k.tier=v(1,(k.tier or 1)-1);c2(k,0.72)local c0=c(false,'assistant: ');if not(k.posTitle or''):find(c0,1,true)then k.posTitle=c0..(k.posTitle or'')end
a.person.jobTitle=k.posTitle..' · '..k.employer
end
local function bx()local k=a8();return k and F.craftLevel(a.person,k.craftId or 3)or 20 end
y.later('ax_rum:? ax_saved:? ax_shut:? ax_son:? ax_mach:? ax_weak:? ax_out:? ax_poach:? ax_old:?',232,function()return ae,ar,F,aQ,l,aa,c,bs,a,q,E,bx,d4,n,x,a8,az,b8,v,D,j,V,c2,c6,ck end)
y.later('ax_pens:?',233,function()return V end)
local dG={boom=1,stable=2,stagnant=4,decline=8}local function c_(k)for N,r in ipairs(cU(k.cid,3,true))do if r.employer==k.employer then return true end end end
local function bd(k)return a.noEvents or(k.roleId or 1)>=116 or(P.prisonDays or 0)>0 or a.Army and a.Army.f end
function ae.rumour(k)ae.s.rum={e=k.employer,cid=k.cid,w=j()+21+n(35),save=35};return l.push('ax_rum',{s2=k.employer})end
local function fw(...)return(d.F[8062]or d.cold(8062,function()return ae,l,c,a,n,az,b8,j,c6 end))(...)end
local function _(e)local b=ae.s;if not e.alive then return end
if not b.stu then b.stu=j()end
if P.course then ck()end
if(P.lastSelfStudyDay or-1)>b.stu then b.stu=P.lastSelfStudyDay end
for f,B in pairs(b.shut)do if B<=j()then b.shut[f]=nil end end
local k=a8()if not k then
b.rum=nil
if e.age>=65 and not e.pension and a.year>=1890 and(e.weeksExp or 0)>=400 and l.free(10)then local i=ar.at(7+x(D(e.weeksExp,2000)/250));l.push('ax_pens',{v=i,m=a.dollars(i)})end
return
end
if bd(k)then return end
if a.Hands and a.Hands.three>(b.h3 or 0)then b.st=v(0,(b.st or 0)-1)end
b.h3=a.Hands and a.Hands.three or 0
if b.rum then if j()>=b.rum.w and not y.q[1]then fw(k)end;return end
if not l.free(14)or(k.weeksWorked or 0)<10 then return end
if e.age>=63 and j()>=(b.old3 or 0)and(e.weeksExp or 0)>=200 then local i=v(2,L(k.weeklyPay*0.45));b.old3=j()+1095;l.push('ax_old',{v=i,m=a.dollars(i)});return end
local bB=ae.fit(k)if bB<0 and j()>=(b.nx or 0)then
if n(100)<=D(45,8-bB)then
b.st=(b.st or 0)+1;b.nx=j()+40
if b.st>=3 then l.push('ax_out')else l.push('ax_weak',{s2=tostring(b.st)})end
end
return
elseif bB>=15 and(b.st or 0)>0 and n(12)==1 then b.st=b.st-1 end
if j()<(b.next or 0)then return end
local I=q.Cities()[k.cid];local eD=I and ar.econState(I).id or'stable'if n(1000)<=(dG[eD]or 2)*(c_(k)and 0.3 or 1)then b.next=j()+300;ae.rumour(k);return end
local R=n(1000)if R<=3 and(k.tier or 1)>=2 and not c_(k)then
if l.push('ax_son',{n=(a.Foe.somebody(nil,false)),f=false})then b.next=j()+400 end
elseif R<=6 and a.year>=1880 and(k.load or 1)>=2 and(k.tier or 1)<=2 then if l.push('ax_mach')then b.next=j()+400 end
elseif R<=14 and bB>=25 and(k.weeksWorked or 0)>=30 then
local g;for N,r in ipairs(aQ.listVacancies(k.cid,nil,true))do if r.employer~=k.employer and r.craftId==k.craftId then g=r.employer end end
if l.push('ax_poach',{s2=g or c(false,'Friends of Progress')})then b.next=j()+300 end
end
end
ae.week=_
function ae.heir()ae.s={st=0,shut=ae.s.shut,stu=j()}end
d.reg('axe',{reset=function()ae.s={st=0,shut={}}end,week_end=_,extra=function()return{s=ae.s}end,setExtra=function(s)local b=s.s or{};b.st,b.shut=b.st or 0,b.shut or{};ae.s=b end,
})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,y,aa,l=a.World,a.Scene,a.Know,a.Tale
local n,V=y.dice,l.page
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local G={s={l={}}};a.Stake=G
local aR={{{false,'A workers\' company'},0,9999},{{false,'A cafe with a piano'},1700,9999},{{false,'A button factory'},1800,9999},{{false,'An ostrich farm'},1850,1960},
{{false,'A mill on a stream'},0,1930},{{false,'A pepper caravan'},0,1800},{{false,'A cinema in a stable'},1900,1990},{{false,'A bicycle workshop'},1880,9999},{{false,'The flying post'},1912,1960},{{false,'A radio works'},1922,1985},{{false,'Dandelion jam'},0,9999},{{false,'Lifts for houses'},1870,9999},
{{false,'Computing machines'},1955,9999},{{false,'A shop on the net'},1996,9999},{{false,'A hotel in a lighthouse'},1780,9999},{{false,'Rain-scented soap'},1750,9999},}G.WHAT=aR
local function cQ()for N=1,40 do local o=n(#aR);if o>1 and a.year>=aR[o][2]and a.year<=aR[o][3]then local a2;for N,p in ipairs(G.s.l)do a2=a2 or p.w==o end;if not a2 then return o end end end;return 11 end
function G.room()return#G.s.l<4 end
function G.found(i,C,r,e4,p,bD,J)local A=G.s.l;if#A>=4 then return false end
A[#A+1]={n=i,f=C and true or false,w=J or cQ(),p=r,v=r,pct=e4 or 50,q=E(L(p or 50),5,95),t=j()+182,dv=0,kid=bD,d=j()}a.log(c(false,'Business'),c(false,'A share: ')..w(aR[A[#A].w][1])..', '..a.dollars(r)..'.');return A[#A]
end
function G.worth()local i=0;for N,p in ipairs(G.s.l)do i=i+p.v end;return i end
function G.title(p)return w(aR[p.w][1])end
local function dV(m)return G.s.l[m.i or 0]end
local function b_(o)return table.remove(G.s.l,o)end
local function dY(e,m,a_,p)if not G.room()then a.err=c(false,'You have four shares already: you could not keep an eye on more.');return false end
local i=v(5,x((m.v or 50)*a_));if l.need(e,i)then return false end
e.cash=e.cash-i;G.found(m.n,m.f,i,a_==1 and 50 or 25,p or 50,nil,m.w);G.s.ask=nil
for N,u in ipairs(aa.contacts)do if u.name==m.n then u.trust=D(100,(u.trust or 20)+10)end end
return true
end
local dS={{false,'You shook hands, then again, then embraced. The contract was written on a napkin and the napkin was insured.'},{false,'{n} dropped half of the money on the table from excitement. You picked it up together. The share is under Affairs.'}}
local dU={{false,'{n} has come in a tie. It is a bad sign or a very good one. "{s}! I need {m}. Half of it will be yours."'}}y.later('ve_ask:? ve_ask2:? ve_bust:? ve_big:? ve_more:? ve_off:? ve_buy:?',234,function()return l,aa,c,G,a,dS,dU,dV,dY,n,b_,x,v,D,j,V end)function G.step(...)return(d.F[8063]or d.cold(8063,function()return E,n,x,v,L end))(...)end
local cs={{{false,'You checked it all: the figures add up, which is frightening. It looks excellent.'},{false,'A business like any other: half dream, half arithmetic.'},{false,'The estimate counts the watchman twice and the taxes never. It smells of trouble.'}},{false,'You fell asleep on page three. The flower is pretty.'}}
local function fz()local A={}for N,u in ipairs(aa.contacts)do if(u.trust or 0)>=36 and u.name~=G.s.lastn then A[#A+1]=u end end
local u=A[1]and A[n(#A)];if not u then return end
return u.name,u.fem,u.trust
end
local function _(e)local b=G.s;if not e.alive then return end
for o=#b.l,1,-1 do
local p=b.l[o]if j()>=p.t then
local f,B=G.step(p)if(B or 0)>0 then e.cash=e.cash+B;a.log(c(false,'Business'),G.title(p)..c(false,': your part of the profit ')..a.dollars(B)..'.')end
if f=='bust'then
b_(o);a.log(c(false,'Business'),G.title(p)..c(false,': closed, invested ')..a.dollars(p.p)..'.')
l.push('ve_bust',{n=p.n,f=p.f,v=p.p,s2=G.title(p)})elseif f=='big'then l.push('ve_big',{n=p.n,f=p.f,i=o,s2=G.title(p),v=p.v,m=a.dollars(p.v)})end
break
end
end
if b.ask and j()>=b.ask.d and not y.q[1]then
local m=b.ask;b.ask=nil
l.push('ve_ask2',{n=m.n,f=m.f,v=(m.v or 50),m=a.dollars((m.v or 50)),w=m.w,q=m.q,s2=w(m.seen==1 and cs[1][m.q>=62 and 1 or m.q>=38 and 2 or 3]or cs[2])});return
end
if not l.free(18)or j()<(b.next or 90)or n(3)>1 then return end
if#b.l>0 and n(2)==1 then
local o=n(#b.l);local p=b.l[o];local R=n(10)if j()-p.d<100 then return end
local m={n=p.n,f=p.f,i=o,s2=G.title(p)}local f
if R<=5 and e.cash>=p.v*0.4 then f,m.v='ve_more',v(5,x(p.v*0.3))elseif R<=7 and not p.kid then f='ve_off'else f,m.v='ve_buy',L(p.v*(1.05+n(35)/100))end
if(m.v or 50)then m.m=a.dollars((m.v or 50))end
if l.push(f,m)then b.next=j()+120+n(90)end
return
end
if G.room()and e.cash>=60 then
local i,C,fr=fz();if not i then return end
local r,J=l.part(0.2,30,40000),cQ()if l.push('ve_ask',{n=i,f=C and true or false,v=r,m=a.dollars(r),w=J,s2=w(aR[J][1]),q=22+n(52)+x((fr or 40)/10)})then b.lastn=i;b.next=j()+90+n(90)end
end
end
function G.heir()G.s={l=G.s.l,next=j()+120}end
function G.help(...)return(d.F[8064]or d.cold(8064,function()return d,l,c,G,a,D,j end))(...)end
function G.sell(o)local p=G.s.l[o];if not p then return{false,'You no longer hold that share.'}end
return d.tx(function()local i=x(p.v*0.85);b_(o);a.person.cash=a.person.cash+i;a.log(c(false,'Business'),G.title(p)..c(false,': the share was sold for ')..a.dollars(i)..'.');a.err=c(false,'The share is sold: ')..a.dollars(i)..'.';return true end)
end
local function al(...)return(d.F[8065]or d.cold(8065,function()return c,G,a,x,v,j end))(...)end
d.reg('stake',{reset=function()G.s={l={}}end,week_end=_,extra=function()return{s=G.s}end,setExtra=function(s)G.s=s.s or{};G.s.l=G.s.l or{}end,deal_cards=function(ai)if a.person.cash>=60 or#G.s.l>0 then ai[#ai+1]={c(false,'Shares in other firms')..(#G.s.l>0 and': '..a.money(G.worth())or''),a.go('stakes')}end end,
screens={stakes=al},})
end
do
local a=d.V
local x,D,v,L,E=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,F,ct=a.World,a.Hero,a.Items
local function w(r)return c(r[1],r[2])end
local function j()return a.elapsed or 0 end
local H={s={l={},d={}}};a.Goal=H
local function cl()return v(800,L(3000*a.Civic.here()/100)*100)end
local function cN()local i=0;for N,f in ipairs(a.Family.kids)do if a.Family.kidAge(f)>=18 then i=i+1 end end;return i end
local function bx(e)local O=0;for u=1,F.craftCount()do O=v(O,F.craftLevel(e,u))end;return O end
local function cJ()local O=0;for N,C in pairs(a.Politics.fame or{})do O=v(O,C)end;return O end
local function db()local i=0;for N in pairs(a.Know.visited or{})do i=i+1 end;return i end
local function a0()local O=0;for N,p in ipairs(a.Stake and a.Stake.s.l or{})do O=v(O,(p.dv+p.v)/v(1,p.p))end;return v(O,H.s.sb or 0)end
H.LIST={{id='cap',t={false,'Capital'},x={false,'Hold in your wallet '},st=6,f=function(e)local i=H.s.cap or cl();return e.cash/i,a.money(e.cash)..' / '..a.money(i)end,sum=true},{id='home',t={false,'A house of your own'},x={false,'Buy a house and live in it.'},st=2,f=function(e)return e.housing=='own'and 1 or 0 end},
{id='firm',t={false,'A business of your own'},x={false,'Keep a business of your own for a year.'},st=5,f=function()return(H.s.fw or 0)/52,(H.s.fw or 0)..c(false,' of 52 wk')end},{id='uni',t={false,'A diploma'},x={false,'Graduate from a university.'},st=4,f=function(e)return(e.edu or 1)>=4 and 1 or((e.edu or 1)-1)/3 end},
{id='kids',t={false,'Two on their feet'},x={false,'Raise two children to eighteen.'},st=5,f=function()return cN()/2,cN()..' / 2'end},{id='ace',t={false,'A master'},x={false,'Bring a craft to sixty.'},st=3,f=function(e)return bx(e)/60,bx(e)..' / 60'end},
{id='boss',t={false,'In charge'},x={false,'Become an executive or a mayor.'},st=5,f=function()local k=a.Jobs.current;return(a.Politics.mayorCid or 0)>0 and 1 or k and(k.tier or 1)/4 or 0 end},{id='road',t={false,'The road'},x={false,'Visit ten settlements.'},st=2,f=function()return db()/10,db()..' / 10'end},
{id='fame',t={false,'A name'},x={false,'Fame of 50 in at least one town.'},st=6,f=function()return cJ()/50,cJ()..' / 50'end},{id='old',t={false,'A long life'},x={false,'Live to seventy.'},st=1,f=function(e)return F.age(e)/70,a.years(F.age(e))end},
{id='bet',t={false,'A sound bet'},x={false,'Have a share in another firm pay back twice.'},st=6,f=function()return a0()/2,string.format('×%.1f',a0())end},{id='clean',t={false,'A clean name'},x={false,'Reach fifty without prison.'},st=4,f=function(e)if H.s.dirty then return 0,c(false,'jailed')end;return F.age(e)/50,a.years(F.age(e))end},
}local bo={};for o,S in ipairs(H.LIST)do bo[S.id]=o end
function H.text(S)return w(S.x)..(S.sum and a.money(H.s.cap or cl())..'.'or'')end
function H.chosen()return#H.s.l end
function H.done(am)return H.s.d[am]end
function H.take(o)local S=H.LIST[o]if not S or#H.s.l>=3 then return false end
for N,am in ipairs(H.s.l)do if am==S.id then return false end end
return d.tx(function()H.s.l[#H.s.l+1]=S.id
if S.sum then H.s.cap=cl()end
if(S.f(a.person))>=1 then H.s.l[#H.s.l]=nil;a.err=c(false,'That is done already: take a harder goal.');return false end
a.log(c(false,'A life goal'),w(S.t)..': '..H.text(S))return true
end)end
local function _(e)if not e or not e.alive then return end
if a.Biz and#a.Biz.firms>0 then H.s.fw=(H.s.fw or 0)+1 end
if(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then H.s.dirty=true end
H.s.sb=a0()
for N,am in ipairs(H.s.l)do
local S=H.LIST[bo[am]]if S and not H.s.d[am]and S.f(e)>=1 then
H.s.d[am]=a.year
local cZ=F.statNames()[S.st]a.log(c(false,'Goal reached'),w(S.t)..'. '..c(false,'For the heir: ')..cZ..' +1.')a.err=c(false,'A life goal reached: ')..w(S.t)..'. '..c(false,'Whoever goes on is born stronger: ')..a.lower(cZ)..' +1.'
end
end
end
function H.gifts()local ao={}for N,am in ipairs(H.s.l)do local S=H.LIST[bo[am]];if S and H.s.d[am]then ao[#ao+1]=S end end
return ao
end
function H.heir()local e,ao=a.person,{}for N,S in ipairs(H.gifts())do
e.stats[S.st]=D(10,e.stats[S.st]+1)ao[#ao+1]=a.lower(F.statNames()[S.st])..' +1 ('..a.lower(w(S.t))..')'
end
H.s={l={},d={}}if ao[1]then a.log(c(false,'Legacy'),c(false,'Goals of the last life: ')..table.concat(ao,', ')..'.')end
end
local function al(...)return(d.F[8066]or d.cold(8066,function()return bo,H,F,c,w,a,E,x,v end))(...)end
d.reg('goal',{reset=function()H.s={l={},d={}}end,week_end=_,
extra=function()return{s=H.s}end,setExtra=function(s)H.s=s.s or{l={},d={}};H.s.l,H.s.d=H.s.l or{},H.s.d or{}end,deal_cards=function(ai)local i,B=#H.s.l,0;for N in pairs(H.s.d)do B=B+1 end
table.insert(ai,D(#ai+1,1),{i<3 and c(false,'Life goals: choose ')..(3-i)or c(false,'Life goals: reached ')..B..c(false,' of 3'),a.go('aims')})
end,screens={aims=al},})
end
do
local a=d.V
local x,ax,D,v,L,E=d.math.fl,d.math.abs,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ar,aa,F,Z=a.World,a.Civic,a.Know,a.Hero,a.Store
local Q={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=Q
local function aj()return q.S(a.hero)end
local function bC()a.screen=aj()and'place'or'map'end
function Q.topBar(e1)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for o=0,2 do a.ink(15,46+o*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c(false,'Menu'))
local dd=a.weekday()a.bold(68,39,a.weekdays()[dd],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c(false,'Calendar'))if e1 and a.sel~=a.hero and q.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c(false,'Set off'),138,19,true)
elseif a.Week then
local cu=a.Jobs and a.Jobs.current
local m,O=c(false,'Shift'),c(false,'ahead')if a.Trip and a.Trip.away()then m,O=c(false,'Away'),c(false,'week plan')elseif a.Runs and a.Runs.away()then m,O=c(false,'On a run'),c(false,'the way home')
elseif not cu then m,O=c(false,'No job'),c(false,'week plan')elseif dd>5 then m,O=c(false,'Day off'),c(false,'week plan')elseif cu.lastShiftDay==a.elapsed then O=c(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,O,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c(false,'Week plan'))end
Q.skips(77)end
function Q.live(i)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then Q.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(i)
end
function Q.resume()local C=Q.from
Q.from=nil
if C and d.screens[C[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=C[1],C[2],C[3],true
else a.screen=aj()and'place'or'map'end
end
local dC={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function a.pic(aY,s,t,aO)local B=dC[aY]if not B then return end
s,t=L(s)-B[1],L(t+a.oy)-B[2]if aO and B.x==s and B.y==t then for f=1,#B.p do a.g:polyline(B.p[f])end;return end
if aO then B.x,B.y,B.p=s,t,{}end
for J in B[3]:gmatch('%S+')do
local I={J:byte(1,-1)}
for f=1,#I do I[f]=I[f]-(I[f]>92 and 41 or 40)+(f%2==1 and s or t)end
if aO then B.p[#B.p+1]=I end
if#I==4 and not aO then a.g:line(I[1],I[2],I[3],I[4])else a.g:polyline(I)end
end
end
function Q.dock()local cm=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local cn={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for o=1,5 do
local s=(o-1)*96
local cz=(a.screen==cn[o])or(o==1 and a.screen=='world')a.hit(s,706,96,94,function()a.open(cn[o],1);a.layerKey=nil end,cm[o])
if cz then a.ink(s+8,706,80,6)end
a.pic(o==3 and a.person and a.person.sex==2 and'lady'or cn[o],s+48,743,a.g.polyline~=nil)if cz then a.bold(s,774,cm[o],96,16,true)else a.text(s,774,cm[o],96,16,true)end
end
end
function Q.skips(U)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,U-35)for o,i in ipairs({1,7})do
local s=352+(o-1)*64
a.ink(s,35,2,U-35)a.hit(s,35,64,U-35,function()Q.live(i)end,o==1 and c(false,'Day')or c(false,'Week'))local ab=x((35+U)/2)-9
for f=1,o do
local p,I=s+33-o*7+(f-1)*13,{}for R=0,10 do local J=1+D(R,10-R)*2;local A,g=p,p+J;if R%2==1 then A,g=g,A end;I[#I+1]=A;I[#I+1]=ab-6+R;I[#I+1]=g;I[#I+1]=ab-6+R end
a.g:polyline(I)end
a.bold(s+2,ab+8,o==1 and c(false,'Day')or c(false,'Week'),61,15,true)end
return true
end
local function cH()local aN=Z and Z.loadIndex()a.header('LIFE 17   /   '..d.ver)a.icon(240,160,2)a.bold(8,258,c(false,'Life Simulator'),464,29,true)
local bE=aN and aN.slots[aN.lastSlot or 0]local t=308
if bE then
a.btn(8,t,464,76,c(false,'Continue: ')..bE.heroName..' · '..bE.dateStr,function()Z.loadSlot(bE.sid)end)t=t+86
end
a.btn(8,t,464,70,c(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,t+78,464,62,c(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,d.cfg.defaultStartYear or 1932,''a.candidate=nil;F.reroll()local G=a.Story
a.originPick=G and(1+x(a.now()/7)%#G.ORIGINS)or 1
a.screen=G and'origin'or'creator'
end)a.btn(8,t+148,228,62,c(false,'Saves'),a.go('slots'))a.btn(244,t+148,228,62,c(false,'Worlds and lives'),function()a.open('roster',2)end)if aN and aN.hasLegacy11 then
a.btn(8,t+218,464,56,c(false,'Import 1.1 save (#')..tostring(aN.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,c(false,'Exit'),a.quit)a.btn(165,722,150,64,c(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function eh()a.header(c(false,'A world from 1.1'))
a.wrap(c(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,c(false,'Live in this world'),function()Z.importLegacy11(true,1)end)
a.btn(8,328,464,72,c(false,'Open as an atlas'),function()Z.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function ez(...)return(d.F[8067]or d.cold(8067,function()return c,Z,a end))(...)end
local function ev(...)return(d.F[8068]or d.cold(8068,function()return c,Z,Q,a end))(...)end
local function d6()local ft=Q.bio and Z.readCompletedBio(Q.bio)a.header(c(false,'A finished life'))a.wrap(ft or c(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local dM={2,3,5,7,9}local dq={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function fh(...)return(d.F[8069]or d.cold(8069,function()return a,x,L end))(...)end
local function fm(s,t)for f=0,15 do
local m,R=f*math.pi/8,f%2==0 and 21 or 17
a.line(s+12*math.cos(m),t+12*math.sin(m),s+R*math.cos(m),t+R*math.sin(m))end
local ak={}for f=0,16 do local m=f*math.pi/8;ak[#ak+1],ak[#ak+2]=L(s+9*math.cos(m)),L(t+a.oy+9*math.sin(m))end
a.g:polyline(ak)for f=-2,6,2 do local p=math.sqrt(81-f*f);a.line(s+f*0.4,t+f,s+p,t+f)end
end
local function eq(...)return(d.F[8070]or d.cold(8070,function()return d,dq,F,c,dM,Q,a,q,E,x,v,D,fh,fm end))(...)end
local function d8(...)return(d.F[8071]or d.cold(8071,function()return c,a,x end))(...)end
local function d9(...)return(d.F[8072]or d.cold(8072,function()return F,c,Z,Q,a,E,v end))(...)end
function Q.createLife()local e=a.candidate or F.reroll()local j=x(a.now())d.resetState()a.seed=tonumber(a.draft)or(1+(j*7+74219)%999983)if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+j)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
Q.arch,Q.walkMsg={},nil
Z.newGame()a.inGame=true
q.resize(a.pending or 1)q.gen()F.spawn(e)a.candidate=nil
q.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)Z.saveSlot(0,true)if a.Story and a.Story.pending then a.screen='story'end
end
local function cC()Q.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function Q.startLife()local aN=Z.loadIndex()local b=aN.slots[0]if b then
a.confirm(c(false,'Start a new life?'),b.heroName..', '..b.dateStr..c(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),cC,c(false,'Start the new one'))
else cC()end
end
local function ek(...)return(d.F[8073]or d.cold(8073,function()return c,Q,a,x end))(...)end
local function cG()local bW=(a.screen=='world')q.prepare()q.showmap(bW)Q.topBar(true)local bQ=a.ink
local ff={
{function(s,t)a.pic('flag',s,t)end,a.go('spots'),c(false,'My places')},{function(s,t)a.pic('layers',s,t)end,a.go('layers'),c(false,'Map layers')},{function(s,t)bQ(s-10,t-1,21,3);bQ(s-1,t-10,3,21)end,function()if bW then a.screen='map';return end
local af=q.S(a.sel)if af and not q.Cities()[af].ghost and a.Town then a.Town.show(af);a.Town.back='map'else a.err=c(false,'Only towns can be seen closer: tap one of them first.')end
end,c(false,'Closer')},
{function(s,t)bQ(s-10,t-1,21,3)end,a.go('world'),c(false,'Farther')},{function(s,t)a.pic('aim',s,t)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c(false,'To me')}}for f,O in ipairs(ff)do
local t=327+49*(f-1)a.cut(422,t,52,45);a.card(422,t,51,44);a.hit(422,t,51,44,O[2],O[3])
O[1](448,t+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if q.drawMiniIcon then q.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local I=q.city(a.sel)local af=q.S(a.sel)a.bold(78,588,I and q.title(I)or q.name(a.sel),222,22)local aB=I and af and aa.publicSummary(af)or nil
a.text(78,620,aB and(aB.popStr..' · '..aB.econTag)or q.temp(a.sel),222,17)local c9=q.routeSteps(a.sel)local bV=(aB and aB.badge and aB.badge~='')and(' · '..(aB.badge:match('^[^·]+ ·[^·]+')or aB.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c(false,'You are here')..bV)
or(c9 and c9>0)and(c(false,'on foot ')..math.ceil((q.routeCost(a.sel)or 5)/5)..c(false,' h')..bV)or(c(false,'no way on foot')..bV),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,aj()and c(false,'Enter')or c(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,I and c(false,'About')or c(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,c(false,'Route'),a.go('trip'))end
Q.dock()if not bW then q.askMore()end
end
local function c5(...)return(d.F[8074]or d.cold(8074,function()return aa,Q,a,q end))(...)end
local function d7(...)return(d.F[8075]or d.cold(8075,function()return d,aa,c,Q,a,q,E,aj,bC,v end))(...)end
local function ei(...)return(d.F[8076]or d.cold(8076,function()return aa,c,a,q,c5 end))(...)end
local function eC(...)return(d.F[8077]or d.cold(8077,function()return d,ar,F,aa,c,Q,a,q,E,x,aj,bC,v,L end))(...)end
local function dZ(...)return(d.F[8078]or d.cold(8078,function()return d,F,c,Q,a,q,E,x end))(...)end
function Q.eatRation()local e=a.person
if(e.rations or 0)<1 then a.err=c(false,'No rations left.');return end
if e.satiety>=95 then a.err=c(false,'You are full.');return end
d.tx(function()e.rations=e.rations-1;e.satiety=E(e.satiety+40,0,100)end)end
function Q.takeMeds()local e=a.person
if(e.meds or 0)<1 then a.err=c(false,'No medicine left.');return end
if(e.illness or 0)==0 then a.err=c(false,'You are healthy. Keep it for later.');return end
d.tx(function()e.meds=e.meds-1;e.illness=e.illness-1;F.heal(e,8)end)a.err=e.illness==0 and c(false,'You are healthy.')or c(false,'You feel better.')
end
local function et()Q.topBar(false)local e=a.person
local af=aj()local I=q.city(a.hero)if not I or I.ghost then dZ(e);Q.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
aa.onArrive(af)local aB=aa.publicSummary(af)
local cI=a.Events and a.Events.here(af)[1]a.bold(16,84,q.title(I),448,24)a.text(16,118,aB.popStr..' · '..aB.econTag..' · '..q.temp(a.hero)..(cI and(' · '..a.Events.title(cI))or''),448,18)a.tabs({c(false,'Places'),c(false,'The town'),c(false,'People'),c(false,'Plan')},{[4]=function()a.Town.show(af)end})
if a.filter==1 then
local k,bf,be=a.Jobs and a.Jobs.current,a.Items,a.Biz
local fb=bf and bf.weeklyRoomRent(I)or 8
local eS=e.housing=='hotel'and c(false,'a hotel')or e.housing=='relatives'and c(false,'you live with relatives')or e.housing=='own'and c(false,'your own house')
or bf and bf.lease and('$'..bf.lease.weekly..c(false,' a week'))or(c(false,'no roof! from $')..v(3,L(fb*0.65)))local a3=a.EduLaw
local eQ={{c(false,'Every day'),{c(false,'Going out'),c(false,'food, rest, people'),'go_walk'},
{c(false,'Shops'),c(false,'food, clothes, presents'),'shop'},{c(false,'Housing'),eS,'housing'},{c(false,'Clinic'),(e.illness or 0)>0 and c(false,'you are ill: go')or c(false,'from $6'),'clinic'}},
{c(false,'Work and money'),a.Trip and a.Trip.cur and{c(false,'Business trip'),c(false,'done ')..a.Trip.cur.p..c(false,' of ')..a.Trip.cur.n,'mission'}or{c(false,'Work'),k and('$'..k.weeklyPay..c(false,' a week'))or c(false,'vacancies'),'jobs'},
{c(false,'Odd jobs'),c(false,'for a few hours'),'gigs'},{c(false,'Business'),be and#be.firms>0 and(c(false,'cash ')..a.dollars(be.firms[1].cash))or c(false,'from a stall to a plant'),'business',be and#be.firms>0 and 1 or 2},
{c(false,'Bank'),a3 and#a3.loans>0 and c(false,'you have a loan')or c(false,'borrow or pay back'),'bank'}},{c(false,'The town'),{c(false,'Study'),a3 and a3.course and c(false,'course in progress')or c(false,'courses, diplomas'),'edu_law'},
{c(false,'Court and law'),a3 and a3.legalCase and c(false,'a case against you!')or c(false,'what is allowed here'),'law'},{c(false,'Town Hall'),a.Politics and a.Politics.mayorCid==af and c(false,'your office')or c(false,'mayor, elections'),'politics'},
{c(false,'Station'),c(false,'tickets, lifts, cars'),'transit',1},{c(false,'Newspaper'),a.Press.fresh()and c(false,'new issue, $1')or c(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
{c(false,'Club'),c(false,'bets, loans, risk'),'underworld',1}},}local t=204
for N,S in ipairs(eQ)do
a.bold(12,t,S[1],300,16);a.line(12+(S[1]and#S[1]>0 and 150 or 0),t+11,470,t+11);t=t+22
local f=0
for p=2,#S do
local bI=S[p];local ap=bI[3]
if type(ap)=='function'or d.screens[ap]then
local s=8+f%2*234;local r=t+x(f/2)*60
f=f+1
a.card(s,r,230,56,type(ap)=='function'and ap or function()a.open(ap,bI[4]or 1)end)a.bold(s+12,r+5,bI[1],208,20)a.text(s+12,r+31,bI[2],210,16)
end
end
t=t+x((f+1)/2)*60+4
end
elseif a.filter==2 then
c5(af,207,61)else
local e5=a.Social and a.Social.townPeople(af)or{}for o,aZ in ipairs(e5)do
local t=208+(o-1)*82
a.card(8,t,464,76,function()a.Social.openTalk(aZ)end)a.Face.who(13,t+4,0.62,aZ)
a.bold(84,t+8,aZ.name,238,20)a.text(84,t+34,aZ.role..' · '..a.lower(aZ.place),356,17)a.box(330,t+14,90,12);a.ink(332,t+16,x(86*E(aZ.trust,0,100)/100),8)a.text(84,t+54,a.Social.friendTier(aZ.trust),290,16)a.bold(446,t+22,'›',22,28)end
a.btn(8,624,464,62,c(false,'Mayor: ')..ar.mayor(I),function()aa.record(af,'mayor',ar.mayor(I),c(false,'town hall'),true)if d.screens.politics then a.screen='politics'end
end)end
Q.dock()end
local function ef(...)return(d.F[8079]or d.cold(8079,function()return F,c,Q,a,q,E,x,aj,v end))(...)end
local function eb(...)return(d.F[8080]or d.cold(8080,function()return d,c,Q,a end))(...)end
local bO={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}local function eG(f)if bO[f]then return c(bO[f][1],bO[f][2])end
local am=tonumber(tostring(f):match('^item_(%d+)$'))local B=am and a.Items and a.Items.def(am)return B and c(B[2],B[3])or tostring(f)end
local function eW(i)local cD,cg=a.logbook or{},Z.pageSize
local au=(a.logPages or 0)*cg
local S=au+#cD-i+1
if S>au then return cD[S-au]end
local bG=x((S-1)/cg)+1
if Q.arch.n~=bG or Q.arch.g~=a.gid then Q.arch={n=bG,g=a.gid,e=Z.readArchivePage('lg',bG)}end
return Q.arch.e[S-(bG-1)*cg]or'—'end
local function ej(...)return(d.F[8081]or d.cold(8081,function()return aa,c,Z,Q,a,q,E,eG,x,aj,eW end))(...)end
function Q.walkTo(ap)local ag,ab=a.Way.start('foot',ap);if not ag and ab then a.err=ab end;return ag end
local function eB(...)return(d.F[8082]or d.cold(8082,function()return d,F,c,Q,a,q,x,aj,v end))(...)end
local function en(...)return(d.F[8083]or d.cold(8083,function()return c,Z,a end))(...)end
local function ew(...)return(d.F[8084]or d.cold(8084,function()return c,Q,a,q,x end))(...)end
local function ep(...)return(d.F[8085]or d.cold(8085,function()return d,c,Z,a end))(...)end
local function ey(...)return(d.F[8086]or d.cold(8086,function()return c,Z,a end))(...)end
local function ec(...)return(d.F[8087]or d.cold(8087,function()return d,c,Z,a,x end))(...)end
d.reg('ui_shell',{drawFallback=cH,dock=Q.dock,startLife=Q.startLife,createLife=Q.createLife,screens={start=cH,import11=eh,slots=ez,roster=ev,bio=d6,
new=eq,code=d8,creator=d9,letter=ek,map=cG,world=cG,place=et,go_walk=eC,city_item=d7,hero=ef,deals=eb,journal=ej,
trip=eB,inspect=ei,layers=en,season=ew,menu=ep,settings=ey,diagnostics=ec,}})
end
do
local a=d.V
local x,D,v,E=d.math.fl,d.math.min,d.math.max,d.math.clamp
local c=a.L
local q,F,Z=a.World,a.Hero,a.Store
local function w(r)return c(r[1],r[2])end
local H={topic=nil}a.Guide=H
local cy={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(e)return e.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(e)return(e.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(e)return e.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(e)return(e.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'Affairs, Life goals: choose three. For each one reached the heir is born stronger.'},function(e)return a.Goal and a.Goal.chosen()>=3 or e.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function H.nextStep()for f,b in ipairs(cy)do if not b[3](a.person)then return f,b end end end
local dL={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack.'},{false,'A village pays less and costs less, a capital the other way round. Plants close, and those who stop learning fall behind: the line under your post tells how you stand.'},
{false,'Pay grows with skill; after a couple of months comes Promotion. A town in decline lays people off more often.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Managers are sent on trips. At the Town Hall you may be honest or take money: Affairs, Service.'}}},
{{false,'House and land'},{false,'rooms, plots, demolition'},{{false,'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
{false,'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},{false,'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
{false,'Contractors build: cheap ones are late and vanish, dear ones are on time.'}}},{{false,'Your own business'},{false,'a stall, a shop, a factory'},{
{false,'Begin with a stall for $350: it needs no workers. Look in once a week: stock, cash, price.'},{false,'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
{false,'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},{false,'With more than two workshops you need a manager. He also works while you are away. Short of money for a big one? Two fifths of your own, the rest from the bank, but for missed payments it sells the business.'}}},
{{false,'The road'},{false,'the map, tickets, trips'},{{false,'Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'},
{false,'Before a long way take two or three rations and medicine.'},{false,'Away for long: the room goes to others and the job is lost. Leave is taken in Work.'}}},
{{false,'Growth and games'},{false,'level, skills, fights, odd jobs'},{{false,'Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'},
{false,'A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'},
{false,'Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'},
{false,'Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'}}},{{false,'Stage and tours'},{false,'songs, a band, fame'},{
{false,'Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'},{false,'A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'}}},
{{false,'Trade and shares'},{false,'cafés, chains, shares, currency'},{{false,'Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'},
{false,'A café, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'},
{false,'The taste changes every month. A day behind the counter will tell you.'}}},{{false,'Owners and buildings'},{false,'notices, floors, the paper'},{
{false,'The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'},{false,'You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'},
{false,'Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'},
{false,'Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'},
{false,'The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'}}},{{false,'The street and the law'},{false,'robbers, a gang, prison'},{
{false,'In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'},
{false,'You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'},
{false,'Prisons are few. You are taken to the nearest one and released there.'}}},{{false,'Disasters and great works'},{false,'ruins, roads, dams'},{
{false,'The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'},
{false,'Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'}}},
{{false,'People and family'},{false,'friends, love, children'},{{false,'Trust grows with meetings and help and fades if a person is forgotten.'},{false,'You may live with somebody close and marry. Children have figures of their own: a nanny, schools, a tutor and a university raise them.'},
{false,'After death any child, the spouse or a distant relation goes on. Friends with trust from 36 ask you to invest in their ventures.'}}},
{{false,'The town and the mayor'},{false,'elections, treasury, bribes'},{{false,'To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'},
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'}}},
{{false,'The court and the code'},{false,'terms, pardon, death'},{{false,'Every country has its own code: Affairs, Court and law, The code. The term depends on the crime, the sum and how often you were caught.'},
{false,'A lawyer, your own speech, a confession or giving the money back make it shorter. After a confession nobody is acquitted.'},
{false,'Murder may bring prison for life or, where it exists, the death penalty. There are about three months before it: an appeal, a petition or an escape.'},
{false,'In prison you can live a month or a year at once. Parole comes after half the term, later for a long one.'}}},{{false,'The town\'s money'},{false,'budget, flight, patrons'},{
{false,'The town lives on a share of wages, of what firms sell and of land. In Budget tap a line to see how many people it pays and how much each gets.'},
{false,'Any sum may be taken from the treasury. The bigger the part, the sooner the audit. You may flee abroad with the money: then there is no way home, and you will be looked for.'},
{false,'Anybody may give to the town, at the Town Hall. The town remembers all you gave: first a plaque, then honorary citizen, then a street.'}}},
{{false,'Districts'},{false,'rich, poor, raids'},{{false,'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
{false,'In a rich district land costs more, and shops and illegal firms sell more.'},{false,'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
{false,'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function ee(...)return(d.F[8088]or d.cold(8088,function()return d,H,c,cy,w,dL,a,x,D end))(...)end
function H.newGame()a.draft='';a.candidate=nil;a.originPick=1;H.hid=nil;a.screen='pick'end
local function es(...)return(d.F[8089]or d.cold(8089,function()return H,F,c,Z,a,x end))(...)end
local function bd(i)return function()a.UI.live(i)end end
local bL={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},bd(1)},{'week',{false,'Live a week'},bd(7)},{'month',{false,'Live a month'},bd(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return bd(1)()end;local aI;d.tx(function()a.Week.restDay()end);a.err=c(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch'},function()local e=a.person
if q.S(a.hero)and e.cash>=a.Civic.at(2)then if e.satiety>=92 then a.err=c(false,'You are full.')elseif a.Week.spend(45)then d.tx(function()e.cash=e.cash-a.Civic.at(2);e.satiety=D(100,e.satiety+42)end);a.err=c(false,'You ate. Food ')..e.satiety..'.'end
elseif(e.rations or 0)>0 then a.UI.eatRation()else a.err=c(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if Z.saveSlot(0,true)then a.err=c(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local u=q.S(a.hero);if u then a.Town.show(u)else a.err=c(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}H.ACT=bL
function H.press(f)
local m=bL[a.keys[f]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function el(...)return(d.F[8090]or d.cold(8090,function()return bL,H,c,Z,w,a end))(...)end
d.reg('guide',{screens={help=ee,pick=es,keys=el}})
end
local a=d.V
local x,ax,v,L,E=d.math.fl,d.math.abs,d.math.max,d.math.round,d.math.clamp
local c=a.L
function a.stop()local k=a.task
a.task=nil
if k and k.building then
a.report={peak=k.peak,slow=k.slow,auto=k.auto,taps=k.taps,code=a.seed}
end
if k and k.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bv)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bv and 3 or 1)if a.paints>=12 or(bv and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bv)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bv or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local ag,d5=pcall(a.Store.saveSlot,0,false)if not ag or not d5 then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(k)if k.pending or k.ticking then return end
if ctx and ctx.after and not k.tryTick then
k.pending=true
local ag,cj,g=pcall(function()
return ctx:after(k.hush and 1 or 25,function()if a.task==k and k.pending then k.pending=false;k.auto=k.auto+1;a.step()end
end)end)if ag and cj~=false and not g then return end
k.pending=false
end
if ctx and ctx.set_tick then
local ag,cj,g=pcall(ctx.set_tick,ctx,50)k.ticking=ag and cj~=false and not g
end
end
function a.tidy(j)local ab=a.mem()if not ab or ab<(a.gcBase or 0)*(j and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or ab else a.gcBase=1e9 end
end
function a.clean()if d.mods.townart then d.mods.townart.reset()end
if a.House then a.House.forget()end
if a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
if a.Scene then a.Scene.shut()end
d.coldShut();d.coldDrop()a.bigNow,a.gcBase=nil,0
a.tidy()end
function a.full(g)return tostring(g):find('memory',1,true)~=nil end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=c(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function cE()if not a.leaving or a.task then return end
a.leaving=nil
local function bn(I)return I and(pcall(function()I:quit()end)or pcall(function()I.quit()end))end
local N=bn(ctx)or bn(ctx and ctx.system)end
function a.step(cX)local k=a.task
if not k then return end
k.started=a.now();k.left=cX and 220 or 110
local ag,c3=coroutine.resume(k.co)local j=a.now()k.slow=v(k.slow,j-k.started)local cY=a.mem()if cY then k.peak=v(cY,k.peak or 0);a.tidy()end
if not ag or coroutine.status(k.co)=='dead'then
a.stop();d.coldShut()
if not ag then
a.failure=tostring(c3);a.resetHits()elseif not k.loading then
a.autosave(k.from~=a.screen)end
a.repaint(k.from~=a.screen)cE()return c3
end
a.schedule(k)if cX and not k.hush or(not k.pending and not k.ticking)or(j-k.paint>=(k.hush and 1500 or 350))then
k.paint=j
a.repaint()end
return true
end
function a.run(an,cW)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cM=a.screen
local R=an()if not cW then a.autosave(cM~=a.screen)end
a.repaint(cM~=a.screen)cE()return R
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(an),phase=1,loading=cW,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aX)a.g=aX;aX:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local k=a.task
if a.failure then
a.header(c(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,c(false,'Tap screen to return to start'),448,20,true)return
end
local dI={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local dH={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not k.building and not k.hush and a.person then
local e=a.person
a.bold(16,150,a.cancel and c(false,'Stopping…')or c(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c(false,'Money'),150,21);a.bold(198,262,a.dollars(e.cash or 0),240,22)a.bar(304,c(false,'Health'),e.health or 0,100)a.bar(346,c(false,'Energy'),e.energy or 0,100)
a.bar(388,c(false,'Food'),e.satiety or 0,100)a.bar(430,c(false,'Peace'),100-(e.stress or 0),100)a.btn(40,560,400,76,c(false,'Stop'))a.text(16,650,c(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..d.ver)
if k.hush then a.text(10,340,c(false,'Drawing…'),460,30,true);return end
a.text(10,200,k.building and c(false,'Building world')or c(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and dI or dH)[k.phase]or'...',456,23,true)
for f=1,10 do
local s=35+41*(f-1)if f<=(k.phase or 1)then a.ink(s,350,36,18)else a.box(s,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();d.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dB={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local br={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local bh={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local dK={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
d.screens.confirm=function()local B=a.dlg
if not B then a.screen=a.playing()and'place'or'start';return end
a.header(B.title)local t=a.wrap(B.text,120,444,28)t=v(t+30,320)a.btn(8,t,464,76,B.yes or c(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,t+92,464,76,c(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,t+186,c(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local dr={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cL(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local C=a.Way.force(b);if C then return C end end
if dr[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return d.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function er()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cL(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dB[b]and a.playing())or nil
a.frameModal=br[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=dK[b]~=nil
local an=d.screens[b]if an then
an()elseif d.mods.ui_shell and d.mods.ui_shell.drawFallback then
d.mods.ui_shell.drawFallback()else
a.header('Life17  '..d.ver)a.info(2,c(false,'Screen not loaded: ')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and d.mods.ui_shell then d.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local t=bh[b]and b~='start'and 79 or 4
a.cut(6,t,468,46);a.toast(t,46)end
a.frameOn=nil
return true
end
local function eV(b)if b==a.lastScreen then return end
local au=a.lastScreen;a.lastScreen=b
if not au then return end
if b~='town'and d.mods.townart then d.mods.townart.reset()end
if a.Iso then a.Iso.out={}end
if a.Pen then a.Pen.forget()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
a.tidy(true)end
local function bk()eV(a.screen)for N=1,4 do if er()then return end end
end
a.redraw=bk
function a.back()local g=a.nav[#a.nav]
if g then a.screen=g[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'else a.screen='start'end
end
local function fn(aU,a6,bi)local b=a.screen
local dc=a.navFilter
a.navFilter=nil
if b==aU or b=='confirm'then return end
for f=#a.nav,1,-1 do
local g=a.nav[f]if g[1]==b then
for k=#a.nav,f,-1 do a.nav[k]=nil end
if not dc and a.filter==a6 then a.filter,a.page=g[2],g[3]end
if bh[b]then a.nav={}end
return
end
end
if bh[b]then a.nav={}elseif not br[aU]then a.nav[#a.nav+1]={aU,a6,bi}end
if not dc and a.filter==a6 then a.filter=1 end
if a.page==bi then a.page=1 end
end
local function aS(an)local aU,a6,bi=a.screen,a.filter,a.page
if aU=='confirm'and a.dlg then aU,a6,bi=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local R=an()fn(aU,a6,bi)
return R
end
a.act=aS
local function cO(f)local aV=(f=='up'or f=='left')and-1 or(f=='down'or f=='right')and 1 or 0
a.err=nil
if f=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if br[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if bh[a.screen]then return false end
a.back()return true
end
if aV==0 then
if f=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aV==1);return true end
if not br[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aV==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=E((a.page or 1)+aV,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local i=(a.filter-1+aV)%a.tabCount+1
if a.tabActions and a.tabActions[i]then a.tabActions[i]()else a.filter=i;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local by=a.World.Cities()local bz=a.World.S(a.sel)or(aV==1 and 0 or#by+1)for N=1,#by do
bz=(bz-1+aV)%#by+1
local o=by[bz]and a.World.cityHex and a.World.cityHex(bz)if o then a.sel,a.center,a.layerKey=o,o,nil;return true end
end
return true
end
return false
end
local b0,b1
local function b3(g)local s,t=g.x or 0,g.y or 0
if g.phase=='down'then b0,b1=s,t;return true end
if g.phase~='up'then return true end
a.err=nil
local aL,r=s-(b0 or g.down_x or s),t-(b1 or g.down_y or t)b0,b1=nil,nil
if ax(aL)+ax(r)>30 and a.screen=='map'and a.World then
local m,O=a.World.xy(a.center)if ax(aL)>=ax(r)and ax(aL)<40 then aL=aL<0 and-80 or 80 end
a.center=1+E(E(m,2,a.cols-3)-L(aL/80),2,a.cols-3)+a.cols*E(E(O,3,a.rows-4)-L(r/69),3,a.rows-4)a.layerKey=nil
return true
end
if ax(aL)+ax(r)>90 and(a.pageMax or 1)>1 then
local B=(ax(aL)>ax(r)and aL or r)<0 and 1 or-1
a.page=E((a.page or 1)+B,1,a.pageMax)return true
end
for o=1,a.hitCount do
local U=a.hits[o]if s>=U[1]and t>=U[2]and s<U[1]+U[3]and t<U[2]+U[4]then
U[5](s,t)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for f=1,a.tileCount do
local ch=a.tiles[f]local co,fu,fp=ch&0x1FF,(ch>>9)&0x3FF,(ch>>19)&0xFFF
local bU,cA=ax(s-co),ax(t-fu)if(a.screen=='world'and bU<=230/a.cols and cA<=226/a.rows)or(a.screen=='map'and bU<=40 and cA<=46-bU*23/40)then
a.sel=fp
if a.screen=='world'or co<36 or co>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local c4,cT,b5={},nil,-1000
local function eT(g)local bH=g.phase or g.state
if bH==nil or bH=='down'or bH=='press'then c4[g.key or'']=true
elseif bH~='up'or c4[g.key or'']then return false end
local j=a.now()if j>0 and g.key==cT and j-b5<250 and j>=b5 then return false end
cT,b5=g.key,j
return true
end
function on_load(u)ctx=u or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(u)ctx=u or ctx;local k=a.task;if k and k.ticking then k.auto=k.auto+1;a.step()end end
function on_resume(u)ctx=u or ctx;if a.task then a.step()end end
function on_draw(u,aX)ctx=u or ctx
if a.task or a.failure then a.busy(aX);return end
if a.mapGo then a.mapGo=nil;if a.World.drawMore(aX)then return end end
a.g=aX
local ag,g=pcall(bk)if not ag and a.full(g)then a.clean();ag,g=pcall(bk)end
a.oy,a.frameOn=0,nil
d.coldShut()a.mem()if not ag then
a.resetHits();aX:clear(0)a.text(14,12,c(false,'Screen error: ')..tostring(a.screen),450,22)a.wrap(tostring(g),80,440,24)a.btn(8,500,464,70,c(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dz=setmetatable({},{__index=function()return function()end end})local dw={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function fx()local k=a.task
if not k then return end
local C=cL(a.screen);if C then a.screen=C end
local a9=d.seenScreens or{};d.seenScreens=a9
if not dw[a.screen]and(not d.shelf or a9[a.screen])then return end
a9[a.screen]=true
local b,S=a.screen,a.g
k.hush,a.dry,a.g=true,true,dz
local ag,g=pcall(bk)if not ag and a.full(g)then a.clean();a.screen=b;pcall(bk)end
a.g,a.dry,k.hush=S,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local di={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function fe()local b=a.screen
if not di[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and d.mods.townart then d.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
d.coldDrop(40)a.gcBase=0
end
local function bl(R)if a.swapTo then local fq=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(fq);return R end
if R and a.World and a.playing()then
fe()local k=a.task;if k then k.hush=true end
a.rest()a.World.prepare()if k then k.hush=nil end
if a.inGame then fx()end
end
return R
end
a.ready=bl
function on_input(u,g)ctx=u or ctx
a.mapGo,a.mapMore=nil,nil
local az=g.type=='key'if az and not eT(g)then return true end
if a.failure then
if az or g.phase=='up'then a.home()end
return true
end
if a.task then
if az or(g.type=='pointer'and g.phase=='up')then
local k=a.task
local t=g.y or 0
if k.hush then a.step(true);return true end
if az or(k.building and t>=706)or(not k.building and t>=545 and t<700)then
if k.building then a.home()else a.cancel=true;a.step(true)end
else
k.taps=k.taps+1;a.step(true)
end
end
return true
end
if az then
local fc=bh[a.screen]and a.screen~='world'if g.key=='back'and fc then a.err=nil;return false end
return a.run(function()return bl(aS(function()return cO(g.key)end))end,false)end
if g.type~='pointer'then return false end
if g.phase~='up'then return b3(g)end
return a.run(function()return bl(aS(function()return b3(g)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)
end
end
if _G.__TEST then _G.App=d;d.handlePointer=b3;d.handleKey=cO end

end