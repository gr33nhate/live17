local y=L17
do
local a=y.V
local M,I,q,C,Q,br=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local b,ag,P,bZ,ak,N=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local ad,aU,ai,s=ag.G,ag.finish,ag.act,N.dice
local p,aR,bo,bp,bW=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function J(z)return b(z[1],z[2])end
local function G()return a.elapsed or 0 end
local A,H={},{}a.Army,a.Maim=A,H
local aL={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}H.KIND=aL
for f,x in pairs(aL)do a.Story.TRAITS[f]={x[1],x[2]}end
function H.has(c,f)local t=c and c.traits;return t and t[f]or nil end
function H.any(c)for f in pairs(aL)do if H.has(c,f)then return true end end return false end
function H.give(c,f,aE,c4)local t=c.traits
if f=='eye'and t.eye then f='blind'end
if f=='deaf'or f=='shell'or f=='lame'then t[f]=t[f]or true
else
if t[f]then return nil end
t[f]=1
for O,u in ipairs(aL[f][3])do c.stats[u[1]]=q(1,c.stats[u[1]]-u[2])end
end
c.health=q(8,c.health-15);c.mood=Q((c.mood or 60)-25,0,100);c.stress=Q((c.stress or 0)+25,0,100)
if c4 then c.pension=q(c.pension or 0,C((a.Civic.meanWeeklyWage(p.Cities()[p.S(a.hero)or c.startCid or 1])or 20)*0.35))end
local g=(aE and aE..' 'or'')..J(a.Story.TRAITS[f][1])..b(false,': this is for life.')bp.add(g,true);a.log(b(false,'Lasting injury'),g)
local X=a.Jobs.current
if X and not A.f then local ae=H.unfit(c,X.roleId,X.craftId,X.load);if ae then a.Jobs.quit();g=g..' '..b(false,'The job had to go.')end end
if not A.f then N.push('maimed',{n=g})end
return g
end
local cs={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function H.unfit(c,aD,a3,bP)local bt,bO,b3,b0=H.has(c,'arm'),H.has(c,'leg'),H.has(c,'eye'),H.has(c,'blind')if b0 and not(cs[aD]or a3==25 or a3==13 or a3==16 or a3==15)then return b(false,'it needs eyesight')end
if b3 and(a3==19 or aD==60)then return b(false,'nobody with one eye is put at the wheel')end
if bt and(aD==14 or aD==15 or aD==72 or aD==50)then return b(false,'it needs both hands')end
if bt==1 and((bP or 1)>=2 or a3==19 or aD==60)then return b(false,'it cannot be done without an artificial arm')end
if bO==1 and(bP or 1)>=2 then return b(false,'nobody can stand all day without an artificial leg')end
if(bt or bO)and(bP or 1)>=3 then return b(false,'too heavy')end
if(bt or bO or b3 or b0)and aD and aD>=116 and aD<=118 then return b(false,'not taken into the ranks')end
end
function H.noWheel(c)return H.has(c,'blind')and b(false,'You cannot see the road. There are tickets, lifts and friends.')or H.has(c,'arm')==1 and b(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function H.step(c)return(H.has(c,'leg')==2 and 1.3 or H.has(c,'leg')and 2 or 1)*(H.has(c,'blind')and 1.4 or 1)end
function H.price()return q(12,C((a.Civic.meanWeeklyWage(p.Cities()[p.S(a.hero)or 1])or 20)*1.6))end
function H.aid(f)local c,m=a.person,H.price()
local bi=c.vet and true
if not bi and c.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return false end
if not a.Week.spend(180)then return false end
return y.tx(function()if not bi then c.cash=c.cash-m end
c.traits[f]=2;for O,u in ipairs(aL[f][3])do c.stats[u[1]]=I(10,c.stats[u[1]]+1)end
a.Body.msg=f=='arm'and b(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or b(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
function H.sight()local c,m=a.person,H.price()*2
if c.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return false end
if not a.Week.spend(300)then return false end
return y.tx(function()c.cash=c.cash-m
if s(100)<=(a.year>=1970 and 93 or 75)then c.traits.blind,c.cat=nil,nil;c.stats[6]=I(10,c.stats[6]+3);a.Body.msg=b(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');bp.add(b(false,'Sight came back.'),true)
else a.Body.msg=b(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
function H.rows(c,d)for O,f in ipairs({'arm','leg'})do if H.has(c,f)==1 then
a.btn(8,d,464,52,(f=='arm'and b(false,'An artificial arm · ')or b(false,'An artificial leg · '))..(c.vet and b(false,'free for a veteran')or a.dollars(H.price())),function()H.aid(f)end);d=d+58
end end
if H.has(c,'blind')and c.cat and a.year>=1950 then a.btn(8,d,464,52,b(false,'Eye surgery · ')..a.dollars(H.price()*2),H.sight);d=d+58 end
return d
end
N.add({maimed={big=true,must=true,t={false,'Another life'},x={false,'{n} For the first week everybody whispers as if you were asleep. Then both they and you grow tired of it.'},o={
{{false,'Learn everything again'},{mood=8,stress=-8,energy=-12},{false,'On the third day you tied your shoelace. On the tenth, somebody else\'s.'}},{{false,'Find others like you and talk'},{mood=14,stress=-14},{false,'There was a whole café of them. Their jokes make the healthy blush.'}},
{{false,'Draw the curtains'},{mood=-8,stress=6},{false,'A week later a neighbour opened the curtains. Without knocking, with soup.'}}}},pension_first={t={false,'A pension'},x={false,'A paper with three stamps has come: you have a disability pension. In the box "cause" somebody wrote in a fine hand: "The country".'},o={{{false,'Sign for it'},{mood=5},{false,'The money will come every week.'}}}}})
local function bU(c)if not c.alive then return end
if c.pension then c.cash=c.cash+c.pension;if not c.pen1 then c.pen1=1;N.push('pension_first')end end
if a.noEvents then return end
if aR.age(c)>=60 and not c.traits.blind and a.Body.lot(0.045)then
c.cat=1;H.give(c,'blind',b(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
A.week(c)end
local aF,av,aG,az,at,ah=64,44,16,96,7,8
ad.soldier={name={false,'The battlefield'},at={440,480}}bZ.add('soldier',ad.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function aq(i,d)return i+(d-1)*at end
local function cg(e,i,d)for f,S in ipairs(e.ne)do if S[1]==i and d==1 and S[2]==1 then return f end end end
local function ce(e,i,d)for f,k in ipairs(e.fr)do if k[1]==i and k[2]==d then return f end end end
function ad.soldier.aim(e)e.aim,e.sh={},{}for f,S in ipairs(e.ne)do
if S[2]==1 then
if S[3]>0 then S[3]=S[3]-1
else
local bn,cn=e.x,e.y
if s(5)<=2 and#e.fr>0 then local k=e.fr[s(#e.fr)];if k[3]==1 then bn,cn=k[1],k[2]end end
if s(2)==1 then for d=2,ah do e.aim[aq(bn,d)]=f end;if e.lv>1 then local g=bn+(s(2)==1 and 1 or-1);if g>=1 and g<=at then for d=2,ah do e.aim[aq(g,d)]=f end end end
else local w=Q(cn-s(2)+1,2,ah);for i=q(1,bn-2),I(at,bn+2)do e.aim[aq(i,w)]=f end end
end
end
end
for O=1,e.lv do if s(3)>1 then local i,d=Q(e.x+s(5)-3,1,at),Q(e.y+s(4)-3,2,ah-1);e.sh[#e.sh+1]=aq(i,d)end end
end
function ad.soldier.new(e,aX)
e.lv,e.m,e.ne,e.fr,e.gr,e.t,e.hit,e.sv,e.low=aX,{},{},{},2,17-aX,0,0,nil
for d=1,ah do for i=1,at do e.m[aq(i,d)]=d>1 and d<ah and(s(100)<=24 and 1 or s(100)<=13 and 2 or 0)or 0 end end
e.x,e.y=4,ah
local bi={1,2,3,4,5,6,7}for O=1,aX+1 do local f=s(#bi);e.ne[#e.ne+1]={table.remove(bi,f),1,0}end
for f=1,3 do e.fr[f]={({2,3,6})[f],ah,1}end
ad.soldier.aim(e)end
local function cq(e,aE)e.hit=e.hit+1
e.msg=aE
if e.hit>=3 then aU(0,b(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local cv={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function ba(e)
if e.stars then return end
local aj=aq(e.x,e.y)local cd=e.low
for O,g in ipairs(e.sh)do
if g==aj and not e.stars then if s(100)<=(e.m[aj]==1 and 55 or cd and 60 or 85)then if cq(e,b(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for O,k in ipairs(e.fr)do if k[3]==1 and aq(k[1],k[2])==g and s(100)<=65 then k[3]=0 end end
if g>at and g<=at*(ah-1)then e.m[g]=1 end
end
if e.aim[aj]and e.m[aj]~=1 and e.y<ah then
if s(100)<=Q((cd and 32 or 78)-(ak.s(3)-5)*4,10,92)then if cq(e,J(cv[I(2,e.hit+1)]))then return end else e.msg=e.msg or b(false,'The bullets passed close by, with great interest.')end
end
for O,k in ipairs(e.fr)do if k[3]==1 and k[2]>1 then
local r=aq(k[1],k[2])if e.aim[r]and e.m[r]~=1 and k[2]<ah and s(100)<=45 then k[3]=0
else
local ac=k[2]-1
if ac==1 and cg(e,k[1],1)then
elseif not ce(e,k[1],ac)and not(k[1]==e.x and ac==e.y)and s(10)<=(e.m[r]==1 and 5 or 8)and e.m[aq(k[1],ac)]~=2 then k[2]=ac
elseif e.m[aq(k[1],ac)]==2 and s(2)==1 then e.m[aq(k[1],ac)]=0 end
end
end end
e.low=nil;e.t=e.t-1
if e.y==1 then
local ac=0;for O,k in ipairs(e.fr)do if k[3]==1 then ac=ac+1 end end
local m=(e.hit==0 and 2 or e.hit==1 and 1 or 0)+(ac>=2 and 1 or 0)+(e.sv>0 and 1 or 0)aU(m>=3 and 3 or m>=1 and 2 or 1,b(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ac..b(false,' of 3.'));return
end
if e.t<=0 then aU(1,b(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
ad.soldier.aim(e)end
function ad.soldier.tap(e,i,d)
e.msg=nil
local S=cg(e,i,d)if S then
local u=e.ne[S]if q(br(i-e.x),br(d-e.y))<=2 and e.gr>0 then e.gr=e.gr-1
if s(100)<=70+ak.s(3)*3 then u[2]=0;for aj,f in pairs(e.aim)do if f==S then e.aim[aj]=nil end end;e.msg=b(false,'The grenade fell true. The gun fell silent for good.')else e.msg=b(false,'The grenade went over. One could hear their surprise.')end
elseif s(100)<=42+ak.s(6)*5 then u[3]=1;for aj,f in pairs(e.aim)do if f==S then e.aim[aj]=nil end end;e.msg=b(false,'The gunner ducked. A move of silence.')else e.msg=b(false,'Missed. The gunner waved.')end
return ba(e)end
local k=ce(e,i,d)if q(br(i-e.x),br(d-e.y))>1 then a.err=b(false,'Only to a neighbouring square.');return end
if k then
if e.fr[k][3]==0 then e.fr[k][3]=1;e.sv=e.sv+1;e.msg=b(false,'Bandaged. He said he owed you a beer.');return ba(e)end
a.err=b(false,'One of yours is there.');return
end
if i==e.x and d==e.y then e.low=1;return ba(e)end
if e.m[aq(i,d)]==2 then e.m[aq(i,d)]=0;e.msg=b(false,'The wire rang and parted.');return ba(e)end
e.x,e.y=i,d;ba(e)
end
local function b6(i,d,bK,cD)if cD then a.ink(i-13,d+8,26,4);a.box(i-18,d+4,9,8);a.line(i-4,d-8,i+4,d-8);a.line(i,d-12,i,d-4);return end
local c={i-12,d-2,i-10,d-10,i-4,d-15,i+4,d-15,i+10,d-10,i+12,d-2,i-12,d-2}a.cut(i-12,d-15,24,32)if bK then a.ink(i-10,d-10,21,8);a.ink(i-5,d-14,11,4);a.ink(i-9,d+7,19,9)else a.box(i-9,d+7,19,9)end
a.g:polyline(c);a.box(i-6,d-2,13,9)end
function ad.soldier.draw(e,d)local as=a.oy;a.oy=0
a.box(aG-2,az-2,aF*at+4,av*ah+4);a.box(aG-3,az-3,aF*at+6,av*ah+6)for f,am in ipairs({az+av-7,az+av*(ah-1)+4})do
local c={};for u=0,14 do c[#c+1]=aG+u*32;c[#c+1]=am+(u%2)*4 end;a.g:polyline(c);for v=1,#c,2 do c[v+1]=c[v+1]+3 end;a.g:polyline(c)
end
for am=1,ah do for i=1,at do
local aj=aq(i,am);local W,z=aG+(i-0.5)*aF,az+M((am-0.5)*av)if e.aim[aj]and am<ah then for u=0,5 do a.line(W-30+u*10,z+20,W-20+u*10,z-20)end end
if e.m[aj]==1 then local c,w={},{};for u=0,10 do local r=u*0.6283;c[#c+1]=C(W+math.cos(r)*25);c[#c+1]=C(z+3+math.sin(r)*14);w[#w+1]=C(W+math.cos(r)*17);w[#w+1]=C(z+5+math.sin(r)*8)end;a.cut(W-17,z-6,34,18);a.g:polyline(c);a.g:polyline(w)
elseif e.m[aj]==2 then for u=-1,1 do a.line(W+u*18-8,z-8,W+u*18+8,z+8);a.line(W+u*18+8,z-8,W+u*18-8,z+8)end;a.line(W-28,z,W+28,z)end
end end
for O,g in ipairs(e.sh)do local i,am=(g-1)%at+1,M((g-1)/at)+1;local W,z=aG+(i-0.5)*aF,az+M((am-0.5)*av);for w=17,18 do local c={};for u=0,12 do c[#c+1]=C(W+math.cos(u*0.5236)*w);c[#c+1]=C(z+math.sin(u*0.5236)*w)end;a.g:polyline(c)end;a.ink(W-2,z-21,4,8);a.ink(W-2,z+14,4,8);a.ink(W-22,z-2,8,4);a.ink(W+14,z-2,8,4)end
for O,S in ipairs(e.ne)do local W,z=aG+(S[1]-0.5)*aF,az+av/2
if S[2]==1 then a.ink(W-20,z-8,40,14);a.cut(W-12,z-3,24,4);a.ink(W-3,z+4,6,12);if S[3]>0 then a.cut(W-18,z-6,36,3)end else a.line(W-18,z-8,W+18,z+8);a.line(W+18,z-8,W-18,z+8)end
end
for O,k in ipairs(e.fr)do b6(aG+(k[1]-0.5)*aF,az+M((k[2]-0.5)*av),false,k[3]==0)end
b6(aG+(e.x-0.5)*aF,az+M((e.y-0.5)*av),true)for am=1,ah do for i=1,at do a.hit(aG+(i-1)*aF,az+(am-1)*av,aF,av,ai(function()ad.soldier.tap(e,i,am)end),i..':'..am)end end
a.oy=as
a.bold(16,446,b(false,'Wounds: ')..e.hit..b(false,' of 3'),170,18);a.text(186,447,b(false,'until dusk ')..e.t..b(false,' · grenades ')..e.gr,240,17)
a.wrap(e.msg or b(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)a.btn(8,552,228,56,b(false,'Lie down'),ai(function()e.msg=nil;e.low=1;ba(e)end))
a.btn(244,552,228,56,b(false,'Crawl back'),ai(function()aU(0,b(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
local bD={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}ad.command={name={false,'The staff map'},at={440,64}}bZ.add('command',ad.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function ad.command.plan(e)local aS,aY
for f,g in ipairs(e.s)do g.hit=nil;local m=g.e-g.u-(g.p>0 and-1 or 0)-bD[g.t][2]*0.5+s(3);if g.e>=2 and(not aY or m>aY)then aS,aY=f,m end end
if aS and(aY>=1 or s(3)>1)then e.s[aS].hit=1 end
if e.lv==3 and s(2)==1 then local f=s(5);if e.s[f].e>=3 then e.s[f].hit=1 end end
end
function ad.command.new(e,aX)e.lv,e.s,e.r,e.o,e.d,e.gun,e.lost,e.sel,e.log=aX,{},4,3,1,3,0,3,{}for f=1,5 do e.s[f]={u=2,e=2+(s(3)==1 and 1 or 0)-(s(4)==1 and 1 or 0),p=0,t=s(5)}end
for O=1,aX do local g=e.s[s(5)];g.e=g.e+1 end
e.er=1+aX
ad.command.plan(e)
end
local cx={add=function(e,g)if e.r<1 then return b(false,'The reserve is empty.')end;if g.u>=6 then return b(false,'No room for more here.')end;e.r=e.r-1;g.u=g.u+1 end,back=function(e,g)if g.u<1 then return b(false,'Nobody is here.')end;e.r=e.r+1;g.u=g.u-1;g.atk=nil end,
see=function(e,g)if g.see then return b(false,'This has been scouted.')end;g.see=1 end,gun=function(e,g)if e.gun<1 then return b(false,'The shells have run out.')end;e.gun=e.gun-1;g.e=q(0,g.e-1);g.fire=1;g.see=1 end,dig=function(e,g)if g.dig then return b(false,'Trenches are dug here.')end;if g.u<1 then return b(false,'Nobody is here.')end;g.dig=1;g.atk=nil end,
atk=function(e,g)if g.atk then return b(false,'The order is given.')end;if g.u<1 then return b(false,'Nobody is here.')end;g.atk=1 end,}function ad.command.order(e,as)if e.o<1 then a.err=b(false,'No more orders today: let the night come.');return end
local ae=cx[as](e,e.s[e.sel]);if ae then a.err=ae;return end
e.o=e.o-1
end
function ad.command.night(e)local aw={}local function bm(f)return b(false,'Sector ')..f..': 'end
local cb=C((ak.s(4)-5)/3)for f,g in ipairs(e.s)do
local b8=bD[g.t][2]if g.atk then
local r,x=g.u+s(3)-1+(g.fire and 1 or 0)+q(0,cb),g.e+(g.hit and 0 or b8)+s(3)-1
if g.e==0 or r>x then g.p=g.p+1;g.e=q(0,g.e-1);if g.e>0 and s(3)==1 then g.u=g.u-1;e.lost=e.lost+1 end;g.dig=nil;aw[#aw+1]=bm(f)..b(false,'moved forward.')
else local m=x-r>=3 and 2 or 1;m=I(m,g.u);g.u=g.u-m;e.lost=e.lost+m;if r==x then g.e=q(0,g.e-1)end;aw[#aw+1]=bm(f)..b(false,'the attack failed.')end
elseif g.hit then
local r,x=g.e+s(3)-1,g.u>0 and g.u+b8+(g.dig and 1 or 0)+s(3)-1+q(0,cb)or 0
if g.u==0 then g.p=g.p-2;aw[#aw+1]=bm(f)..b(false,'the enemy walked through an empty place.')elseif r>x then g.p=g.p-1;g.u=g.u-1;e.lost=e.lost+1;g.dig=nil;aw[#aw+1]=bm(f)..b(false,'fell back.')else g.e=q(0,g.e-1);aw[#aw+1]=bm(f)..b(false,'the blow was beaten off.')end
end
g.atk,g.fire=nil,nil
end
if e.er>0 and s(3)>1 then e.er=e.er-1;local a7=1;for f,g in ipairs(e.s)do if g.e<e.s[a7].e then a7=f end end;e.s[a7].e=e.s[a7].e+1;if e.s[a7].see then e.s[a7].see=nil end end
local an,cp,cc=0,nil,nil
for O,g in ipairs(e.s)do an=an+g.p;if g.p>=3 then cp=1 elseif g.p<=-3 then cc=1 end end
local aI=b(false,' Battalions that did not return: ')..e.lost..'.'e.log=aw;e.d=e.d+1;e.o=3;e.sum=an
if cc then aU(0,b(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..aI)
elseif cp then aU(e.lost<=3 and 3 or 2,b(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..aI)elseif e.d>6 then aU(an>=3 and 3 or an>=1 and 2 or an>=-1 and 1 or 0,(an>=1 and b(false,'The line moved forward. On the map it is the width of a pencil.')or an>=-1 and b(false,'Everything stayed almost where it was. Except the people.')or b(false,'The line went back. A dry telegram came for you.'))..aI)
else ad.command.plan(e)end
end
local ap,aM,bY,b_=91,12,250,26
local function cJ(t,i,d)if t==2 then for f=0,4 do local r,E=i+({-28,-10,8,26,-1})[f+1],d+({0,-5,2,-3,9})[f+1];P.shape({r-8,E+8,r,E-10,r+8,E+8},3)end
elseif t==3 then for f=0,2 do P.path({i-34+f*8,d+10-f*8,i-14+f*4,d-2-f*6,i+14-f*4,d-2-f*6,i+34-f*8,d+10-f*8})end
elseif t==4 then for v=-1,1,2 do P.path({i-45,d+v*5,i-22,d-5+v*5,i,d+3+v*5,i+22,d-5+v*5,i+45,d+v*5})end
elseif t==5 then P.house(i-18,d+10,18,14);P.house(i+14,d+10,22,16)end
end
local function b9(t,i,d)local aP=pcall(cJ,t,i,d);if not aP and t==5 then for f=0,1 do local r=i-24+f*28;P.shape({r,d+10,r,d-4,r+10,d-12,r+20,d-4,r+20,d+10},3);P.solid(r+7,d+2,6,8)end end end
local function b4(i,d,g,bK)a.cut(i-20,d-13,40,26);a.box(i-20,d-13,40,26);a.box(i-19,d-12,38,24)if bK then a.ink(i-17,d-10,10,20)else a.line(i-18,d-11,i-8,d+11);a.line(i-8,d-11,i-18,d+11);a.line(i-7,d-11,i-7,d+11)end
a.bold(i-6,d-11,g,24,18,true)
end
function ad.command.draw(e,d)local _='';for O,g in ipairs(e.s)do _=_..g.t..':'..g.p..','end
a.text(16,70,b(false,'Day ')..e.d..b(false,' of 6 · orders ')..e.o..b(false,' · reserve ')..e.r..b(false,' · salvoes ')..e.gun,420,17)
P.show('staff'.._,8,112,471,392,function()local c,u={},{}for f,g in ipairs(e.s)do local i,aa=aM+(f-1)*ap,bY-g.p*b_;c[#c+1]=i;c[#c+1]=aa;c[#c+1]=i+ap;c[#c+1]=aa
for v=0,7 do P.path({i+4+v*11,aa-2,i+10+v*11,aa-10})end
b9(g.t,i+ap/2,aa-34);b9(g.t,i+ap/2,aa+72)
end
for v=0,2 do local aa={};for aj=1,#c,2 do aa[aj],aa[aj+1]=c[aj],c[aj+1]+v end;P.path(aa)end
for f=1,4 do for v=0,13 do P.path({aM+f*ap,116+v*20,aM+f*ap,124+v*20})end end
P.box(aM-3,113,ap*5+6,278);P.box(aM-1,115,ap*5+2,274)end)local as=a.oy;a.oy=0
for f,g in ipairs(e.s)do
local i,aa=aM+(f-1)*ap+ap/2,bY-g.p*b_
b4(i,Q(aa-66,130,360),(g.see)and tostring(g.e)or'?',false)b4(i,Q(aa+34,130,374),tostring(g.u),true)if g.dig then for v=0,4 do a.box(i-34+v*14,aa+8,13,7)end end
if g.atk then for v=-2,2 do a.line(i+32+v,aa+30,i+32+v,aa-14)end;for v=0,9 do a.line(i+32-v,aa-14+v,i+32+v,aa-14+v)end end
if g.hit and g.see then for v=-1,1 do a.line(i-32+v,aa-46,i-32+v,aa+4)end;for v=0,9 do a.line(i-32-v,aa+4-v,i-32+v,aa+4-v)end end
if e.sel==f then for v=1,3 do a.box(aM+(f-1)*ap+v,115+v,ap-v*2,274-v*2)end end
a.hit(aM+(f-1)*ap,114,ap,276,ai(function()e.sel=f end),'sector '..f)
end
a.oy=as
local g=e.s[e.sel];local t=bD[g.t]local am=372
a.bold(16,am,b(false,'Sector ')..e.sel..': '..J(t[1])..(t[2]>0 and b(false,', defence +')..t[2]or''),250,18)a.text(266,am+1,g.see and(g.hit and b(false,'the enemy will strike!')or b(false,'the enemy is still'))or b(false,'the enemy is unknown'),200,16)
if#e.log>0 then a.wrap(table.concat(e.log,' '),am+26,444,20,3)else a.wrap(b(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),am+26,444,20,3)end
local cr={{'add',b(false,'Reinforce')},{'back',b(false,'To reserve')},{'see',b(false,'Scout')},{'gun',b(false,'Artillery')},{'dig',b(false,'Dig in')},{'atk',b(false,'Attack')}}
for f,E in ipairs(cr)do a.btn(8+(f-1)%3*156,466+M((f-1)/3)*52,152,46,E[2],ai(function()ad.command.order(e,E[1])end))end
a.btn(8,574,464,60,b(false,'Night: carry out the orders'),ai(function()ad.command.night(e)end))end
local be={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function A.war()local j=p.S(a.hero);for O,af in ipairs(a.Events.list)do if af.k=='war'and(af.co==nil or af.co==p.C(a.hero)or af.cid==j)then return af end end end
function A.inArmy()local X=a.Jobs.current;return X and X.roleId>=116 and X.roleId<=120 and X.roleId or nil end
function A.locked()return A.f~=nil end
local cy={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function A.start(c)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aB=A.inArmy()local ae=not aB and H.unfit(c,116,24,3)or(H.has(c,'blind')or c.traits.lame)and b(false,'not taken into the ranks')
if ae then return b(false,'The medical board looked and sighed: ')..ae..b(false,'. You were sent home.')end
if A.f then return''end
local bj,cX=nil,c.cash
if not aB and a.Jobs.current then bj=a.Jobs.current;a.Jobs.quit();bj.shiftsDone,bj.owed=0,0;c.cash=cX end
A.f={r=aB or c.mil or(c.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bj,debt=c.rentDebt,cid=p.S(a.hero),q=s(3),was=aB}a.screen='front'return b(false,'You were given boots, a spoon and a number. The boots are small.')
end
local function cT(c,ab)local k=A.f
local af=a.noEvents;a.noEvents=true
local Y,X,bf=a.Week.newLedger(c),a.Jobs.current,c.cash
if k.was then a.Jobs.current=nil end
for O=1,ab do
c.satiety=q(c.satiety,60);c.energy=q(c.energy,60);c.illness=0;c.health=q(c.health,45)
Y.stopReason=nil;c.cash,c.rentDebt=q(c.cash,bf),k.debt
if a.Week.passNight(Y,'dorm')=='dead'then break end
end
if k.was then a.Jobs.current=X end
a.noEvents=af
end
function A.fighting()local e=ag.cur;return e and not e.stars and e.gig and e.gig.id=='front'end
function A.battle()local k,c=A.f,a.person
if not k or k.over then return false end
if A.fighting()then a.screen='hands';return true end
return y.tx(function()cT(c,19)if not c.alive then A.f=nil;a.screen='bio_end';return true end
c.energy,c.satiety=90,80
if ag.cur and not ag.cur.stars then ag.cur=nil end
local bR=aR.craftLevel(c,24)return ag.gig(k.r>=119 and'command'or'soldier',{id='front',lv=Q(k.n-(bR>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function b1(c,aE)c.alive=false;c.health=0;c.deathCause='violence';c.deathNote=aE;A.f=nil;bW.checkDeathBio()end
local bX={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}bo.NAMES.front={false,'At the front'}function bo.ENDS.front(e,aK)
local k,c=A.f,a.person
if not k then return''end
local Z={}k.sum=k.sum+aK;k.n=k.n+1;k.q=s(3)c.stress=Q((c.stress or 0)+8,0,100);aR.gainCraft(c,24,5+aK*2)if e.k=='soldier'then
c.health=q(12,c.health-e.hit*14)if e.hit>=3 and s(100)<=(a.year<1943 and 14 or 9)then b1(c,b(false,'Did not come back from the battlefield.'));return b(false,'The doctors did what they could.')end
local ae=e.hit>=3 and 55 or e.hit==2 and 14 or e.hit==1 and 3 or 0
if s(100)<=ae then
local f=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[s(10)]local g=H.give(c,f,b(false,'Wounded at the front.'),true);if g then Z[#Z+1]=g;k.home=1 end
elseif e.hit>=3 then Z[#Z+1]=b(false,'A month in hospital, and you are whole again.');a.Body.hurt(c,s(2)==1 and'cut'or'ribs','')end
if e.sv and e.sv>0 and aK>0 then k.med=q(k.med or 0,2)end
if e.hit>=3 and not k.home and s(2)==1 then k.home=1 end
elseif aK==0 and s(100)<=5 then b1(c,b(false,'A shell hit the headquarters.'));return b(false,'A shell hit the headquarters.')end
if aK==3 then k.med=q(k.med or 0,k.r>=119 and 3 or 1)end
if aK>=2 and k.r~=118 and k.r~=120 and s(100)<=(aK==3 and 75 or 35)then k.r=k.r+1;Z[#Z+1]=b(false,'You are promoted: ')..J(be[k.r])..'.'elseif aK==3 and k.r==118 and(c.edu or 1)>=3 and s(3)==1 then k.r=119;Z[#Z+1]=b(false,'You were given a regiment: you are a colonel.')end
if k.n>3 or k.home then k.over=1 end
local af=A.war();if af then af.tilt=Q((af.tilt or 0)+(aK-1.5)*(k.r>=119 and 6 or 1.5),-25,25)end
return table.concat(Z,' ')end
function A.home()local k,c=A.f,a.person;if not k then return false end
return y.tx(function()c.mil=q(c.mil or 0,k.r);c.cash=c.cash+30+(k.r-115)*15;c.rentDebt=k.debt
c.vet={y=a.year,w=c.vet and not A.war()and c.vet.w or 1,m=k.med and 1 or c.vet and c.vet.m or 0,live=A.war()and 1 or nil}if k.med then aR.gainCraft(c,24,4);if k.cid then a.Politics.addFame(k.cid,k.med*5)end end
local g=b(false,'The front is behind you. Rank: ')..J(be[k.r])..(k.med and b(false,', award: ')..J(bX[k.med])or'')..'.'
bp.add(g,true);a.log(b(false,'The army'),g)if k.job and p.S(a.hero)==k.job.cid and not a.Jobs.current and not H.unfit(c,k.job.roleId,k.job.craftId,k.job.load)then a.Jobs.current=k.job;c.job,c.jobTitle=k.job.roleId,k.job.posTitle..' · '..(k.job.employer or'');a.err=b(false,'Your post was kept for you.')
elseif k.was and a.Jobs.current then
if H.unfit(c,k.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(false,'You were seen off from the service with honours and a pension.')elseif k.r>k.was then A.promote(k.r)end
end
local af=A.war();if af then af.served=1 end
A.f=nil;a.screen=p.S(a.hero)and'place'or'map'local ae;for O,f in ipairs({'blind','leg','arm','eye'})do if not ae and H.has(c,f)and not c.seen1 then ae=f end end
if ae and c.pension then c.seen1=1;N.push('maimed',{n=J(aL[ae][1])..'.'})end
return true
end)end
function A.promote(w)local X=a.Jobs.current;local u=a.Jobs.role(w);if not X or not u then return end
local aZ=a.Jobs.role(X.roleId);local f=u[6]/aZ[6]X.roleId,X.posTitle,X.tier,X.load=w,b(u[4],u[5]),u[3],u[8];X.basePay=C((X.basePay or X.weeklyPay)*f);X.weeklyPay=C(X.weeklyPay*f)
a.person.job,a.person.jobTitle=w,X.posTitle..' · '..(X.employer or'')end
function A.desert()local k,c=A.f,a.person;if not k or k.over then return false end
return y.tx(function()local j=k.cid or c.startCid or 1
if k.was and a.Jobs.current then a.Jobs.quit()end
A.f=nil;a.screen=p.S(a.hero)and'place'or'map'
bp.add(b(false,'Left the front without leave.'),true);c.mil=nil
if ak.hit((ak.sneak(48)))then a.err=b(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');a.Politics.addFame(j,-10)
else a.err=b(false,'A patrol met you at the second barn.');bW.openCase(j,b(false,'Desertion'),60,40,2)end
return true
end)end
local function cE()local k,c=A.f,a.person
if not k then a.screen=p.S(a.hero)and'place'or'map';return end
a.header(b(false,'The front'),b(false,'rank: ')..J(be[k.r])..b(false,' · battles behind ')..k.n-1 ..b(false,' of 3'))P.show('front'..I(3,k.n),8,88,471,330,function()P.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});P.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for w=0,2 do for f=0,6 do P.shape(P.oval(276+f*30+w%2*14,292-w*17,17,9,12),w==1 and 3 or 2)end end
for f=0,3 do local i=262+f*64;P.path({i,246,i+20,206});P.path({i+20,246,i,206});P.path({i-8,232,i+60,222});P.path({i-8,218,i+60,234})end
P.solid(62,224,8,76);P.box(40,252,52,48);P.shape({20,252,66,218,112,252},3)
for f=0,2 do local i=330+f*46;for u=0,3 do P.ball(i+u*5,170-u*15-f*6,7+u*3,u%2==0 and 2 or 4,6+u*2)end end
P.path({8,196,90,182,180,190,280,178,380,188,471,180})P.path({120,120,128,112,136,118,144,112,152,120});P.path({176,138,182,132,188,137,194,132,200,138})
for v=0,2 do P.path({8,301+v,471,301+v})end;P.lines(8,304,463,22,5)end)local d=322
if k.over then
d=a.wrap(k.home and b(false,'The war is over for you: a stretcher, a train, white sheets.')or b(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),d,444,26,4)+8
if k.med then d=a.wrap(b(false,'Going home with you: ')..J(bX[k.med])..'.',d,444,26,2)+6 end
a.btn(8,600,464,70,b(false,'Home'),A.home)return
end
d=a.wrap(J(cy[k.n][k.q]),d,444,26,4)+8
a.wrap(k.r>=119 and b(false,'A battle lies ahead. You command the troops.')or b(false,'The attack is in three weeks. Your part is to reach that trench.'),d,444,24,2)
a.text(16,520,b(false,'Health ')..c.health..b(false,' · drill ')..aR.craftLevel(c,24),448,18)a.btn(8,552,464,70,A.fighting()and b(false,'Back to the battle')or b(false,'Into battle'),A.battle)if A.fighting()then return end
a.btn(8,632,464,54,b(false,'Slip away through the wood at night'),function()a.confirm(b(false,'Desert?'),b(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),A.desert,b(false,'Leave'))end)
end
N.add({army_call={big=true,t={false,'The unit is called out'},x={false,'It is war. Your unit leaves today. The parade ground is unusually quiet, and even the sergeant major speaks in an ordinary voice.'},o={
{{false,'Go with the others'},function(c)return A.start(c)end},{{false,'Resign'},function(c)a.Jobs.quit();a.Politics.addFame(p.S(a.hero)or c.startCid,-8);c.mil=nil;return b(false,'Your paper was taken in silence. They lent you the ink.')end}}}})
function A.week(c)local af=A.war()if af and A.inArmy()and not A.f and not af.served and not N.q[1]and p.S(a.hero)then af.served=1;N.push('army_call',{})end
end
ag.ROLE[116],ag.ROLE[117],ag.ROLE[118],ag.ROLE[119],ag.ROLE[120]='seek','seek','truth','truth','truth'
ag.CALL.soldier,ag.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}ag.THANKS.soldier,ag.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
bo.GAME.soldier,bo.GAME.command={false,'a battle'},{false,'command'}y.reg('army',{reset=function()A.f=nil end,week_end=bU,extra=function()return{f=A.f}end,setExtra=function(i)A.f=i.f end,screens={front=cE},})
end
do
local a=y.V
local b,N,bc=a.L,a.Scene,a.Days
local s,T,bw=N.dice,bc.try,N.fx
local function J(z)return b(z[1],z[2])end
local function bQ(c0,cH,cI,ae,cz)return function(c,r)if s(100)<=c0 then return J(cI)..' '..bw(c,cH,r)end;return J(cz)..' '..bw(c,ae,r)end end
N.add({q_circus={t={false,'An elephant at the corner'},x={false,'The circus has come, and the elephant does not want to get in the van. It blocks the street, and the tamer looks at you as at an expert.'},o={
{{false,'Offer the elephant a bun'},T(6,{mood=16,fame=4},{mood=4,satiety=-5},{false,'The elephant followed you as if you were a bakery.'},{false,'The elephant took the bun. And the hat.'})},
{{false,'Go round by the yards'},{energy=-4,mood=3},{false,'In the yard a giraffe overtook you.'}}}},q_petard={t={false,'The rocket did not fly'},x={false,'At the fair a neighbour\'s boy lit a rocket. It hissed and changed its mind. Everybody looks at you: you are the nearest.'},o={
{{false,'Go up and look'},function(c,r)local w=s(100)if w<=3 and a.Maim then return b(false,'The rocket changed its mind again.')..' '..(a.Maim.give(c,'eye',b(false,'A holiday firework.'))or'')end
if w<=25 then return b(false,'A bang. The eyebrows will grow back.')..' '..bw(c,{health=-7,mood=4,stress=5},r)end
return b(false,'The fuse was damp. The boy was disappointed, his mother hugged you.')..' '..bw(c,{fame=3,mood=6},r)end},
{{false,'Lead everyone away'},{mood=5,fame=3},{false,'It went off in a minute. Only a pumpkin was hurt.'}}}},q_twin={t={false,'Mistaken for someone'},x={false,'A stranger hugs you and weeps: "Stepan! Alive!" A crowd is gathering and somebody has run for wine.'},o={
{{false,'Be Stepan for the evening'},T(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{false,'Stepan, it turns out, sang well. Now so do you.'},{false,'At the height of the party Stepan walked in.'})},
{{false,'Tell the truth'},{mood=4,fame=2},{false,'They hugged you again, for honesty. The wine was drunk all the same.'}}}},q_flat={t={false,'Somebody else\'s letter'},x={false,'A letter not for you has come to your box. The envelope is open. The first line: "If you are reading this, run."'},o={
{{false,'Take it to the address'},{energy=-5,mood=8,fame=2},{false,'It was a recipe for a cake. "Run" meant: for butter.'}},{{false,'Run'},{energy=-14,mood=10,stress=-6},{false,'Nobody knows where to, but the morning was fresh.'}}}},
q_bees={t={false,'A swarm on the balcony'},x={false,'A swarm of bees hangs on your windowsill. They hum in a businesslike way, as if viewing the flat.'},o={{{false,'Take them into a box yourself'},T(3,{cash=8,mood=12},{health=-7,stress=8},{false,'The beekeeper paid and bowed to you. To the bees as well.'},{false,'No agreement was reached. The nose is bigger than before.'})},
{{false,'Shut the window and wait'},{stress=3},{false,'By evening they left. The flat did not suit them.'}}}},q_piano={t={false,'A piano on the stairs'},x={false,'Four men are carrying a piano to the fifth floor. On the third they found out there were three of them.'},o={
{{false,'Lend a shoulder'},T(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{false,'You got it in. The owner played with one hand and paid with the other.'},{false,'The piano went down to the first floor by itself. With music.'})},
{{false,'Offer a saw'},{mood=7},{false,'Only the piano liked the joke.'}}}},q_chess={t={false,'Chess in the square'},x={false,'An old man is playing himself and losing. "Take white, they have worn me out."'},o={
{{false,'Play for two dollars'},T(4,{cash=2,mood=10},{cash=-2,mood=3},{false,'Mate on the thirtieth move. The old man asked for it in writing.'},{false,'He told you the moves and still won.'})},
{{false,'Just watch'},{stress=-8,mood=4},{false,'Black began to respect white. It was a good evening.'}}}},q_ring={t={false,'A ring in the bread'},x={false,'You took a bite and nearly broke a tooth: there is a gold ring in the bun, engraved "For ever. Do not eat".'},o={
{{false,'Give it back to the baker'},{fame=5,satiety=20,mood=8},{false,'The wedding is on. You get free bread, but you still hold it to the light.'}},{{false,'Sell it'},{cash=16,mood=-6},{false,'The baker married another. They say it is for the best. It is the baker who says so.'}}}},
q_vote={t={false,'An argument at the pump'},x={false,'Two men argue whose cock crows first. They want you as a judge at four in the morning.'},o={{{false,'Come at four'},{energy=-12,mood=10,fame=4},{false,'The first to cry out was a neighbour, for silence. A draw.'}},
{{false,'Decide now, by the voice'},T(5,{fame=3,mood=6},{fame=-2,mood=4},{false,'You called both of them tenors. Nobody was hurt.'},{false,'The cocks will remember you.'})}}},
q_ladder={t={false,'A painter and a bucket'},x={false,'Somebody shouted "mind your head" from above. When they shout that, it is usually too late.'},o={{{false,'Jump aside'},T(3,{mood=8},{mood=-6,stress=6},{false,'The bucket fell where you had been. There are green boot marks there now.'},{false,'You jumped exactly under the bucket. Green suits you.'})},
{{false,'Look up'},bQ(50,{mood=6,cash=3},{false,'It was a brush. The painter apologised with three dollars.'},{health=-5,stress=4},{false,'It was the bucket.'})}}},q_film={t={false,'Passer-by number seven'},when=1910,x={false,'They are shooting a picture in the square. The director shouts through a horn: "You! Yes, you! Walk as usual, but better."'},o={
{{false,'Walk'},T(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{false,'You stayed in the picture. Four whole seconds, and all yours.'},{false,'Eighteen takes. They kept the dog.'})},
{{false,'Explain life to the director'},{mood=8,energy=-4},{false,'He wrote it all down and crossed it all out.'}}}},q_swap={t={false,'The wrong suitcase'},x={false,'The suitcase is yours, but inside are three tailcoats, a dove and a saw. The dove is calm, it has been here a while.'},o={
{{false,'Find the conjuror'},{mood=12,energy=-6,fame=2},{false,'He sawed your suitcase in half and gave it back whole. Everything in it was ironed.'}},{{false,'Try the trick yourself'},T(3,{cash=7,mood=12},{mood=4,stress=4},{false,'The dove vanished. The hat is full of coins.'},{false,'The dove vanished. Altogether.'})}}},
q_frost={t={false,'A coat on a snowman'},cold=1,x={false,'Somebody has put a good coat on a snowman with a note: "Take it if you are cold. He is used to it."'},o={
{{false,'Take it and leave your old one'},{health=3,mood=10},{false,'In your old coat the snowman looks like you.'}},{{false,'Hang a scarf beside it'},{mood=12,fame=3,cash=-1},{false,'By morning the snowman had boots, mittens and a kettle.'}}}},
q_heat={t={false,'The fountain is open'},hot=1,x={false,'It is so hot that the judge has allowed himself sandals. Children bathe in the fountain, older children envy them.'},o={
{{false,'Get in with your clothes on'},{stress=-16,mood=14,fame=-1},{false,'In a minute half the town hall stood in the fountain.'}},{{false,'Sell ice'},T(2,{cash=9,energy=-12},{energy=-14,cash=1},{false,'You sold everything, the water too.'},{false,'The ice melted before the demand.'})}}},
q_goat={t={false,'A goat in the shop'},x={false,'A goat walked into the stationer\'s and is eating the account books. For some reason the owner does not mind.'},o={
{{false,'Lead the goat out'},{fame=1,mood=3},{false,'The owner was upset. There is an audit tomorrow.'}},{{false,'Hand her another volume'},{cash=6,mood=8},{false,'The owner shook your hand in silence. There was money in the hand.'}}}},
q_ghost={t={false,'A knock in the wall'},x={false,'For three nights there has been a knock in the wall. At two exactly. Politely, with pauses.'},o={{{false,'Knock back'},{mood=10,stress=-4},{false,'It was the watchmaker next door, checking whether you slept. Now you have tea at two.'}},
{{false,'Call a priest, a plumber and a cat'},{cash=-4,stress=-8},{false,'The cat did it.'}}}},q_match={t={false,'The matchmaker'},x={false,'A lady you do not know looked you over, teeth and shoes, wrote in a little book and said: "You will do. Thursday, six."'},o={
{{false,'Come on Thursday'},bQ(55,{mood=14,stress=-8,satiety=20},{false,'You did not suit the family but you suited the table. They gave you pies to take home.'},{mood=2,stress=6},{false,'It was the wrong address. For two hours they tried to marry you to a chimney.'})},
{{false,'Ask what she wrote'},{mood=8},{false,'"Good ears." That was all.'}}}},q_debtor={t={false,'An old debtor'},x={false,'A man ran across the street to pay you a debt. You never lent him anything.'},o={
{{false,'Take it'},{cash=11,mood=2,stress=4},{false,'For a week you expected another man who would come to collect.'}},{{false,'Refuse'},{fame=4,mood=8,rec=1},{false,'He told everyone. Now people trust you with money.'}}}},
q_lamp={t={false,'The lamp went out'},x={false,'The whole block is dark. Somebody feels for a door, somebody sings not to be afraid. Not a bad voice.'},o={
{{false,'Join in'},{mood=14,stress=-12},{false,'When the light came back nobody wanted to leave.'}},{{false,'Mend it yourself'},T(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{false,'The block is lit. People waved from the windows.'},{false,'Something did light up, briefly, and it was you.'})}}},
q_lost={t={false,'A lost boy'},x={false,'A boy of about five took your hand and said: "I have found you. Now lead the way."'},o={{{false,'Look for his home'},{energy=-10,mood=14,fame=6},{false,'You found the house by the smell of pancakes. You got some too.'}},
{{false,'Take him to the police'},{mood=4,fame=2},{false,'By evening he commanded the whole station.'}}}},q_stamp={t={false,'The stamp is gone'},x={false,'The town hall stamp has vanished. Without it nobody can marry, die or open a bath house. The queue goes round the corner.'},o={
{{false,'Cut one from a potato'},T(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{false,'The eagle came out fat, but nobody noticed.'},{false,'By the third wedding the stamp had sprouted.'})},
{{false,'Look for the real one'},T(6,{raise=4,skl=3},{energy=-12,stress=4},{false,'They were cracking nuts with it in the archive.'},{false,'You found three umbrellas, a set of teeth and a report about losing it. No stamp.'})}}},
q_paint={t={false,'A portrait of the mayor'},x={false,'The client likes the portrait but asks for one ear less and a gaze more.'},o={{{false,'Do as asked'},{bonus=25,mood=-3},{false,'Now he gazes with one ear.'}},
{{false,'Defend the ear'},T(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{false,'A critic called the ear the event of the season.'},{false,'They hung the portrait facing the wall. The wall looks better.'})}}},
q_guard={t={false,'Steps in the warehouse'},x={false,'Night, your shift, and somebody walks behind the crates. Walks and sighs.'},o={{{false,'Go with a lantern'},T(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{false,'The thief was lost and was glad to see you like family.'},{false,'It was the circus bear. It did not expect you either.'})},
{{false,'Read the rule book aloud'},{skl=1,mood=8},{false,'On page three somebody surrendered.'}}}},q_parade={t={false,'The inspection'},x={false,'An inspector has come. He has a monocle and looks for dust on the horses.'},o={
{{false,'Answer loudly and beside the point'},T(5,{raise=5,fame=3},{fine=15,stress=6},{false,'He wrote: "Brisk. Foolish within limits." That is praise.'},{false,'He asked where north was. You pointed at the kitchen.'})},
{{false,'Stand in the back row'},{mood=4,skl=1},{false,'He praised the back row for modesty.'}}}},q_string={t={false,'A string snapped'},x={false,'The middle of a concert, silence, and a string snaps. Somebody in the hall said "oh" for you.'},o={
{{false,'Play on those that are left'},T(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{false,'They wrote it was a new school. Now people ask for it just like that.'},{false,'The tune reached the end, but not all of it, and not alone.'})},
{{false,'Tell a joke'},T(5,{fame=5,mood=10},{mood=-5,stress=6},{false,'They laughed so much that they forgot the music.'},{false,'Only the cloakroom man laughed. A minute later.'})}}},
q_find={t={false,'Something under the spade'},x={false,'The spade rang. There is a chest under your feet, and it belongs to nobody on paper.'},o={{{false,'Open it with everyone'},bQ(50,{bonus=50,mood=10},{false,'Coins. You shared them equally, and the shouting lasted till evening.'},{mood=12},{false,'Inside was another spade and a note: "Dig deeper."'})},
{{false,'Bury it and come back at night'},T(6,{cash=25,stress=8},{health=-5,stress=12},{false,'You came first. The boss came second.'},{false,'At night eleven people were digging there already. Politely, in turn.'})}}},
q_defend={t={false,'The client confessed'},x={false,'A minute before the hearing your client whispers: "Actually, it was me." The judge is already coming in.'},o={
{{false,'Ask for a break'},T(0,{skl=4,raise=3},{stress=8,skl=2},{false,'During the break he gave back what he stole and got half a year instead of five.'},{false,'The judge had lunch and grew kinder. But not to you.'})},
{{false,'Pretend you did not hear'},{bonus=20,stress=12},{false,'You won. He sent you your own briefcase.'}}}},})for O,f in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bc.STREET[#bc.STREET+1]=f end
local a2=bc.TRADE
a2[16],a2[23],a2[24],a2[25],a2[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}a2[14]={'d_case','q_defend'}function bc.fits(f)local x,aJ=N.defs[f],a.heat(a.hero)return not(x.cold and aJ>-1 or x.hot and aJ<22 or x.when and a.year<x.when or f=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local bE=a.Runs.EV
local function K(V,v)if bE[V]then bE[V][#bE[V]+1]=v end end
for O,V in ipairs({'lorry','bus','call'})do
K(V,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
K(V,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
K(V,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
K(V,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local bV=a.Way.EV
local function a_(V,v)bV[V][#bV[V]+1]=v end
a_('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
a_('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
a_('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
a_('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
a_('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
a_('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
a_('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
y.reg('chance',{})
end
do
local a=y.V
local M,I,q,C,Q=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,N=a.L,a.Scene
local p,aR,s=a.World,a.Hero,N.dice
local function G()return a.elapsed or 0 end
local n={last={}}a.Care=n
local a1={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function J(z)return b(z[1],z[2])end
local function bB(c,f)return C(f==1 and c.health or f==2 and c.energy or f==3 and c.satiety or c.stress or 0)end
local function ae(c,f)local z=bB(c,f);if f==4 then return z>=70 end;return z<=({35,18,25})[f]end
local function ai(aW,cP,bf,a5,b2)
return{aW,function()local c=a.person
if c.cash<bf then a.err=b(false,'You need ')..a.dollars(bf)..'.';return end
if not a.Week.spend(cP)then return end
y.tx(function()c.cash=c.cash-bf
c.stress=Q((c.stress or 0)-(a5.n or 0),0,100);c.satiety=Q(c.satiety+(a5.s or 0),0,100)
c.energy=Q(c.energy+(a5.e or 0),0,100);c.mood=Q((c.mood or 60)+(a5.m or 0),0,100)if a5.h then aR.heal(c,a5.h)end
if b2 then b2(c)end
a.err=a.err or b(false,'That helped.')end)end}end
local function aV(aW,g,c2)return{aW,function()a.open(g,c2 or 1)end}end
local function bT(aW)return{aW,function()y.tx(function()a.Week.restDay()end)end}end
local function cj(f)local c,j=a.person,p.S(a.hero)local t=j and p.Cities()[j];if t and t.ghost then j,t=nil,nil end
local Z={}local function K(i)if i and#Z<7 then Z[#Z+1]=i end end
local cl=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()y.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local bj=a.Jobs.current
if f==4 then
K(cl)if t then
K(ai(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))K(ai(b(false,'Bar · 1 h 30 min, $4 · nerves -18'),90,4,{n=18,m=10,s=12}))K(ai(b(false,'Bath house · 2 h, $3 · nerves -15, energy +5'),120,3,{n=15,m=8,e=5,s=-6}))
if t.class>=2 then K(ai(b(false,'Restaurant · 1 h 30 min, $9 · nerves -14'),90,9,{n=14,m=14,s=65}))end
K(aV(b(false,'Talk to people · nerves -3'),'place',3))else K(ai(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
K(bT(b(false,'A day of rest · nerves -12')))elseif f==3 then
if(c.rations or 0)>0 then K({b(false,'Eat a ration · you have ')..c.rations,function()a.UI.eatRation()end})end
if t then
K(ai(b(false,'Canteen · 45 min, $2 · food +42'),45,2,{s=42,m=5}))
if t.class>=2 then K(ai(b(false,'Restaurant · 1 h 30 min, $9 · food +65'),90,9,{s=65,m=14,n=14}))end
K(ai(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if n.guest and G()-n.guest<6 then a.person.satiety=q(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;n.guest=G()end))
K(aV(b(false,'Buy food for the road'),'shop'))end
K(aV(b(false,'Eat more every day: the food plan'),'week_plan'))elseif f==2 then
K(cl)if c.napDay~=G()then K({b(false,'Lie down · 2 h · energy +')..(y.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;y.tx(function()c.napDay=G();c.energy=Q(c.energy+(y.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if t and n.cup~=G()then K(ai(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()n.cup=G()end))end
K({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
K(bT(b(false,'A day of rest, no shift')))if j and c.housing~='own'then K(aV(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(c.meds or 0)>0 and(c.illness or 0)>0 then K({b(false,'Take medicine · you have ')..c.meds,function()a.UI.takeMeds()end})end
K(aV(b(false,'What hurts and how to treat it'),'body'))if t then K(aV(b(false,'See a doctor'),'clinic'))end
if t and n.walk~=G()then K(ai(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()n.walk=G()end))end
K(bT(b(false,'A day in bed')))K(aV(b(false,'Eat better: the food plan'),'week_plan'))end
return Z
end
local function aE(c,f)local O,c_,b5=a.Week.shelterInfo(c)if f==4 then
local m=(c.housing=='own'or c.housing=='relatives')and 8 or c.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..m..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(c.traits and c.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif f==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif f==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(c_))..(type(b5)=='number'and', +'..b5 or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
local function bu()local c=a.person
local f=Q(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),J(a1[f])..': '..bB(c,f)..b(false,' of 100'))a.tabs({J(a1[1]),J(a1[2]),J(a1[3]),J(a1[4])})a.box(8,206,464,18);a.ink(10,208,M(460*Q(bB(c,f),0,100)/100),14)
local d=a.wrap(aE(c,f),232,444,22,4)+8
a.bold(16,d,b(false,'What helps now:'),448,19);d=d+27
for O,w in ipairs(cj(f))do if d+48<=700 then a.btn(8,d,464,48,w[1],w[2]);d=d+53 end end
a.bottom(a.go('hero'))end
local function bR()a.screen='care';a.filter=4;bu()end
local function bs(f)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',f)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function bv(f)return function(c)if s(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if f==4 then c.mood=Q((c.mood or 60)-8,0,100);c.stress=I(100,c.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if f==1 then c.health=q(8,c.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
c.health=q(8,c.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
N.add({care_4={t={false,'Nerves at the limit'},x={false,'The kettle whistled and you jumped. The spoon rattles in the glass by itself. Something must be done before it does itself.'},o={
{{false,'To the bar, among people · $4'},{cash=-4,stress=-20,mood=10,satiety=8},{false,'The third toast was to silence. It was shouted.'}},{{false,'The bath house · $3'},{cash=-3,stress=-18,energy=4},{false,'You came out red, light and owing nothing to anyone.'}},
{{false,'Shrug it off'},bv(4)},bs(4)}},care_3={t={false,'The stomach speaks up'},x={false,'You caught yourself reading the menu in somebody\'s window. Aloud. With feeling.'},o={
{{false,'The canteen · $2'},{cash=-2,satiety=45,mood=5},{false,'Soup, porridge, stewed fruit. Life is back in its place.'}},{{false,'Drop in on friends "for a minute"'},{satiety=26,stress=3},{false,'The minute took three plates.'}},
{{false,'Tighten the belt'},bv(3)},bs(3)}},care_2={t={false,'No strength left'},x={false,'You sat down to tie a shoelace and found that twenty minutes had passed. The lace is not tied.'},o={
{{false,'Ask for leave and sleep'},{energy=34,stress=-6,trust=-2},{false,'You slept so hard that the neighbours knocked to check.'}},{{false,'Coffee, more coffee · $1'},{cash=-1,energy=14,stress=8},{false,'The hands shake, but quickly.'}},
{{false,'Bear it'},bv(2)},bs(2)}},care_1={t={false,'Health is failing'},x={false,'On the second step you stopped to admire the view. There is no view on the stairs.'},o={
{{false,'A doctor at home · $8'},{cash=-8,health=12},{false,'The doctor listened, sighed and prescribed what you knew already.'}},{{false,'Two days in bed with broth'},{health=7,energy=12,mood=-3,trust=-2},{false,'A neighbour brought the broth. It cures loneliness too.'}},
{{false,'It will pass'},bv(1)},bs(1)}},})local function cC(c,Y)if not c.alive or a.noEvents or a.Army and a.Army.f or not p.S(a.hero)or a.EduLaw.prisonDays>0 or N.q[1]or a.Way and a.Way.cur then return end
local t=p.city(a.hero);if not t or t.ghost then return end
for O,f in ipairs({1,4,3,2})do
if ae(c,f)and G()-(n.last[f]or-99)>=12 and G()-(n.any or-99)>=4 then
n.last[f],n.any=G(),G();N.push('care_'..f,{})if Y and not Y.stopReason then Y.stopReason=J(a1[f])..': '..bB(c,f)..'.'end
return
end
end
end
n.remedies=cj
y.reg('care',{reset=function()n.last,n.any,n.guest,n.cup,n.walk={},nil,nil,nil,nil end,day_step=cC,extra=function()return{l=n.last,a=n.any,g=n.guest}end,setExtra=function(i)n.last,n.any,n.guest=i.l or{},i.a,i.g end,screens={care=bu,nerves=bR}})
end
do
local a=y.V
local M,I,q,C,Q=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local p,ct,cw,N,L,bq,R,F=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function J(z)return b(z[1],z[2])end
local function G()return a.elapsed or 0 end
local function s(m)return N.dice(m)end
local h={}a.Purse=h
local U
local function bJ()return{g={},t=0}end
U=bJ()h.short=a.money
local bF={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}h.STAFF=bF
local function by(_)for O,ar in ipairs(R.LINES)do if ar[1]==_ then return ar end end end
function h.staff(j,_,f)local v,aI=bF[_][f],R.cost(j,by(_))local an=aI*v[2]if not v[3]then return nil,nil,C(an)end
local a8=q(1,C(L.flow(j).wage*v[3]))return an>0 and q(1,C(an/a8))or 0,a8,C(an)end
function h.doctors(j)
local t=p.Cities()[j]if(t.d and t.d.doctors or 0)<=0 then return 0 end
return(h.staff(j,'care',1))end
h.sum=0
local function bS(d,bl)h.sum=Q(h.sum,0,q(0,bl))a.box(8,d,464,56);a.bold(16,d+12,a.dollars(h.sum),448,30,true)local function _(e,w,ao,aW,bh)a.btn(8+e*93,d+62+w*54,ao,50,aW,bh)end
local function K(u)return function()h.sum=I(bl,h.sum*(u=='00'and 100 or 10)+(tonumber(u)or 0))end end
for w=0,2 do for e=0,2 do local u=tostring(w*3+e+1);_(e,w,89,u,K(u))end end
_(0,3,89,'0',K('0'));_(1,3,89,'00',K('00'));_(2,3,89,b(false,'Erase'),function()h.sum=M(h.sum/10)end)
_(3,0,182,b(false,'Everything'),function()h.sum=bl end)_(3,1,182,b(false,'Half'),function()h.sum=M(bl/2)end)_(3,2,182,b(false,'One tenth'),function()h.sum=M(bl/10)end)_(3,3,182,b(false,'Clear'),function()h.sum=0 end)
return d+62+4*54+4
end
function h.noise(al,m)return Q(6+C(120*(m/q(1,al))^0.7),7,100)end
function h.steal(j,m)local c=a.person
local O,al=L.ensureCityGov(j)m=M(m)if L.mayorCid~=j or m<1 then return false,b(false,'Name the sum.')end
if m>al then return false,b(false,'The treasury does not hold that much.')end
return y.tx(function()local aC=m/q(1,al)L.treasury[j]=al-m;c.cash=c.cash+m
R.took=R.took+m;R.susp=I(100,R.susp+h.noise(al,m))
c.stress=I(100,(c.stress or 0)+4+M(aC*14))if aC>=0.3 then L.changeApproval(j,-M(aC*20))end
a.err=aC>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or aC>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or aC>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(m)..'.')return true
end)end
function h.term(j,au)return a.Code.term(j,au)end
function h.owed()return U.back and U.back[2]or 0 end
function h.clear()U.back=nil end
function h.owe(j,m)if m>0 then U.back={j,m}end end
function h.seize()local E,c=U.back,a.person
if not E then return 0 end
U.back=nil
local m=I(q(0,c.cash),E[2])if m<1 then return 0 end
c.cash=c.cash-m
if p.Cities()[E[1]]then local O,c3=L.ensureCityGov(E[1]);L.treasury[E[1]]=c3+m end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(m)..'.')return m
end
local bG={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}h.WAY=bG
function h.fare(f,j)if f==1 then return(L.flow(j).wage)*6 elseif f==2 then return q(50,M(a.person.cash/6))end
return 0
end
function h.chance(f)return Q(C((a.Odds.sneak(bG[f][2]))-R.susp*(f==3 and 0.75 or f==1 and 0.35 or 0.2)),5,95)
end
function h.havens(j)local bM,i,d=p.Cities()[j].country,p.xy(p.cityHex(j))local aS={}for f,t in ipairs(p.Cities())do
if t.country~=bM and not t.ghost then
local r,E=p.xy(p.cityHex(f));local x=(r-i)^2+(E-d)^2
local u=aS[t.country]if not u or x<u[2]then aS[t.country]={f,x}end
end
end
local Z={}for O,u in pairs(aS)do Z[#Z+1]=u end
table.sort(Z,function(r,E)return r[2]<E[2]or r[2]==E[2]and r[1]<E[1]end)for f=1,#Z do Z[f]=Z[f][1]end
while#Z>3 do Z[#Z]=nil end
return Z
end
local function cR(ay)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=p.cityHex(ay);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();p.updateRoutes()cw.onArrive(ay);if a.Store.swapActiveTown then a.Store.swapActiveTown(ay)end
end
function h.flee(j,f,ay)local c=a.person
if L.mayorCid~=j or p.S(a.hero)~=j then return false,b(false,'You must flee from your own town.')end
if not p.Cities()[ay or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local a4,cU,au=h.fare(f,j),h.chance(f),R.took
if c.cash<a4 then return false,b(false,'You need ')..a.dollars(a4)..'.'end
if not a.Week.spend(240)then return false,a.err end
return y.tx(function()c.cash=c.cash-a4;c.stress=I(100,(c.stress or 0)+15)local aN=au>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bg,ab=120+M(I(au,4000000)/4),au>0 and h.term(j,au)or 14
local bM=p.Cities()[j].country
if a.Odds.hit(cU)then
h.owe(j,au)cR(ay)local l=F.openCase(j,aN,bg,ab,7);if a.Code.grand(j,au)then l.grand=1 end
R.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
L.addFame(j,-60)if au>0 then U.hunt={bM,au,G()+25+s(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..p.title(p.Cities()[ay])..', '..a.dollars(au)..'.',true)end
a.err=b(false,'The border is behind you. ')..p.title(p.Cities()[ay])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
h.owe(j,au);h.seize()local l=F.openCase(j,aN,bg,ab,3);if a.Code.grand(j,au)then l.grand=1 end
R.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
L.addFame(j,-40)a.err=f==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or f==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
N.add({p_hunt={t={false,'The man in a grey coat'},x={false,'He sits down opposite and puts your photograph on the table. "The town wants {m} back. I want less."'},
o={{{false,'Buy him off with a fifth'},function(c,r)local m=I(q(0,c.cash),M((tonumber(r.s)or 0)/5));c.cash=c.cash-m;if m>=M((tonumber(r.s)or 0)/10)then U.hunt=nil end
if U.hunt then U.hunt[3]=G()+30 end
return a.dollars(m)..(U.hunt and b(false,'. He counted it and winced: "I will be back."')or b(false,'. He tore the photograph up. He took the scraps with him.'))end},
{{false,'Leave through the kitchen'},function(c)c.energy=q(0,c.energy-15)if a.Odds.hit((a.Odds.sneak(62)))then if U.hunt then U.hunt[3]=G()+60+s(60)end;return b(false,'The cook showed you the back door and asked for the recipe of success. In a couple of months they will find you again.')end
local m=h.seize();U.hunt=nil;c.stress=I(100,(c.stress or 0)+25)return b(false,'A second one was waiting at the back door. They took all they found: ')..a.dollars(m)..'.'end},{{false,'Give back all that is left'},function(c)
local m=h.seize();U.hunt=nil;F.legalCase=nil;c.stress=q(0,(c.stress or 0)-20)return b(false,'You gave back ')..a.dollars(m)..b(false,'. The case is closed. Sleep is easier, life is dearer.')end}}},
})local cu={0.8,1,1.3,1.7,2,2.5}local function co(j,m)return 7*math.log(1+m/(2*L.flow(j).wage))/(cu[p.Cities()[j].class or 1]or 1)end
local be={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function h.given(j)return U.g[j]or 0 end
function h.rank(j,m)local w
for O,u in ipairs(be)do if(m or h.given(j))>=u[1]*L.flow(j).wage then w=u end end
return w
end
function h.note(j,m)local aZ=h.given(j)local ac=q(m>=20 and 1 or 0,C(co(j,aZ+m))-C(co(j,aZ)))
if aZ>0 and m<20 then ac=0 end
local cY=h.rank(j,aZ)U.g[j]=aZ+m
L.addFame(j,ac)if L.mayorCid==j then L.changeApproval(j,I(15,C(ac/2)))end
local w=h.rank(j)if w and w~=cY then
a.log(b(false,'Gratitude'),p.title(p.Cities()[j])..': '..J(w[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..p.title(p.Cities()[j])..': '..J(w[2])..'.')end
return ac,w
end
return ac
end
local bC={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}h.GIFT=bC
function h.weeks(j,_,m)local ar=by(_);if not ar then return 0 end
local e=q(1,L.base(j)*0.92*ar[3]*0.1)return I(104,M(m/e))end
function h.give(j,a0,m)local c=a.person
m=M(m)if m<1 then return false,b(false,'Name the sum.')end
if m>c.cash then return false,b(false,'Not enough money.')end
local O,al=L.ensureCityGov(j)return y.tx(function()c.cash=c.cash-m
local g
if a0=='town'then
L.treasury[j]=al+m
if L.mayorCid==j and R.took>0 then
local E=I(m,R.took);R.susp=q(0,R.susp-C(40*E/R.took));R.took=R.took-E
g=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else g=b(false,'The treasury received ')..a.dollars(m)..'.'end
elseif a0=='poor'then
if a.Power then a.Power.honor=a.Power.honor+I(5,1+M(m/200))end
c.mood=I(100,(c.mood or 60)+I(15,3+M(m/100)));c.stress=q(0,(c.stress or 0)-I(12,2+M(m/100)))local cN=M(m/q(0.2,L.flow(j).wage/60))g=b(false,'Enough for meals: ')..a.num(cN)..b(false,'. The queue is polite, the soup is thick.')
else
local ao=h.weeks(j,a0,m)if ao>=1 then
local r=L.acts[j]or{};L.acts[j]=r
local as=r[a0]r[a0]={q(as and as[1]or 0,ao>=26 and 2 or 1),I(104,(as and as[1]>0 and as[2]or 0)+ao)}ct.refresh();bq.touch()g=b(false,'It will last, weeks: ')..r[a0][2]..'.'
else g=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[a0]end
end
local ac,w=h.note(j,m)a.err=g..(ac>0 and b(false,' Fame +')..ac..'.'or'')..(w and b(false,' You now have: ')..J(w[2])..'.'or'')a.log(b(false,'Patron'),p.title(p.Cities()[j])..': '..a.dollars(m)..'. '..g)h.sum=0
return true
end)end
function h.go(cQ,r)h.mode,h.arg,h.sum,h.way,h.to,h.from=cQ,r,0,1,1,a.screen
h.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function bN()local E=h.back or{'politics'};a.screen=E[1];a.filter=E[2]end
local function T(bh)return function()local aP,V=bh();if not aP then a.err=V or b(false,'Not now.')end end end
local function a9(d,r,E,e)a.text(16,d,r,292,18);if E then a.bold(312,d,E,152,19,true)end;if e then a.text(16,d+24,e,448,16)end end
local function ci(m)local g=string.format('%.1f',m):gsub('%.0$','');return b(false,g)..'%'end
local aO={}function aO.flow(j,t)
local k=L.flow(j)local cm,al=L.ensureCityGov(j)local ck,c1,ch=L.cityBudgetNumbers(j)local aB=bq.revenue(j)local bL=ck-q(0,aB)local bI=k.people+k.firms+k.land
a.header(b(false,'The town\'s money'),p.title(t)..b(false,' · treasury ')..h.short(al))
local d=78
a.bold(16,d,b(false,'Comes in a week ')..h.short(ck),448,21);d=d+32
a9(d,b(false,'From wages, ')..ci(cm*0.6),h.short(bL*k.people/bI),a.num(k.work)..b(false,' people earn on average ')..a.dollars(k.wage));d=d+50
a9(d,b(false,'From firms, ')..ci(cm*0.25),h.short(bL*k.firms/bI),b(false,'firms ')..a.num(t.firms or 0)..b(false,', they sell for ')..h.short(k.sales));d=d+50
a9(d,b(false,'From land and houses'),h.short(bL*k.land/bI));d=d+28
if aB>0 then a9(d,b(false,'Town buildings'),h.short(aB));d=d+28 end
a.line(16,d+2,464,d+2);d=d+12
a.bold(16,d,b(false,'Goes out a week ')..h.short(c1),448,21);d=d+32
for O,ar in ipairs(R.LINES)do
a.card(8,d-4,464,38,function()h.mode,h.arg,h.up='line',ar[1],'flow'end)
a.text(18,d+4,J(ar[2]),270,18);a.bold(300,d+4,h.short(R.cost(j,ar)),130,19,true);a.bold(448,d+2,'›',20,22)d=d+42
end
if aB<0 then a9(d,b(false,'Town buildings'),h.short(-aB));d=d+28 end
if R.debt>0 and L.mayorCid==j then a9(d,b(false,'The loan'),h.short(R.debtWk or 0));d=d+28 end
a.bold(16,d+4,b(false,'Result of the week ')..(ch>=0 and'+'or'')..h.short(ch),448,20)end
function aO.line(j,t)local ar=by(h.arg)or R.LINES[1]local _=ar[1]a.header(J(ar[2]),p.title(t)..b(false,' · money ')..R.level(j,_)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(R.cost(j,ar)),448,24)local d=124
if R.cost(j,ar)==0 then d=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),d,444,24)
else for f,v in ipairs(bF[_])do
local m,a8,an=h.staff(j,_,f)a.card(8,d,464,74)a.bold(18,d+9,J(v[1]),300,20);a.bold(322,d+9,h.short(an),140,20,true)a.text(18,d+42,m and(a.num(m)..b(false,' people · ')..a.dollars(a8)..b(false,' a week each'))or b(false,'things, not people'),440,18)
d=d+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(L.flow(j).wage)..b(false,' a week. Cut the money and there will be fewer people.'),d+8,444,24)end
function aO.steal(j,t)
local O,al=L.ensureCityGov(j)al=q(0,al)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(al))local d=a.wrap(R.took>0 and b(false,'You have already taken ')..a.dollars(R.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
d=bS(d,al)local m=h.sum
local aC=m/q(1,al)a.bold(16,d+6,m<1 and' 'or aC>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or aC>=0.15 and b(false,'It will be noticed soon')or aC>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,d+38,464,64,m>0 and b(false,'Take ')..a.dollars(m)or b(false,'Enter the sum'),function()if m<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(m)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(j,R.took+m)..b(false,', and what was stolen is taken back.'),T(function()local aP,V=h.steal(j,m);if aP then h.sum=0 end;return aP,V end),b(false,'Take'))
end)end
function aO.gift(j,t)local c=a.person
local w=h.rank(j)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(c.cash)..(h.given(j)>0 and b(false,' · given so far ')..h.short(h.given(j))or''))
if w then a.text(16,112,b(false,'The town remembers: ')..J(w[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local cf={}for f,S in ipairs(bC)do cf[f]=J(S[2])end
a.tabs(cf)local S=bC[a.filter]local d=a.wrap(J(S[3]),210,444,24,2)+8
d=bS(d,q(0,c.cash))local ao=h.weeks(j,S[1],h.sum)if by(S[1])and h.sum>0 then a.text(16,d+2,ao>=1 and b(false,'Enough for weeks: ')..ao or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,d+30,464,62,h.sum>0 and b(false,'Give ')..a.dollars(h.sum)or b(false,'Enter the sum'),T(function()return h.give(j,S[1],h.sum)end))end
function aO.great(j,t)local ao,c=h.arg,a.person
if not ao or ao.e then bN();return end
a.header(a.Great.name(ao),b(false,'you have ')..a.dollars(c.cash))local d=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(ao.c,ao.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
d=bS(d,q(0,c.cash))a.btn(8,d+20,464,64,h.sum>0 and b(false,'Give ')..a.dollars(h.sum)or b(false,'Enter the sum'),function()if h.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(ao,h.sum)then bN()end
end)end
function aO.flee(j,t)
local c=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(c.cash)..b(false,' · from the treasury ')..h.short(R.took))local d=78
local bz=h.havens(j)if#bz==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),d,444,26);return end
h.to=Q(h.to or 1,1,#bz)a.bold(16,d,b(false,'Where to'),448,20);d=d+30
for f,e in ipairs(bz)do
a.card(8,d,464,54,function()h.to=f end)if h.to==f then a.ink(8,d,8,54)end
a.bold(26,d+5,p.title(p.Cities()[e]),430,19);a.text(26,d+29,p.title(p.Countries()[p.Cities()[e].country]),430,16)
d=d+60
end
a.bold(16,d+4,b(false,'How'),448,20);d=d+34
for f,u in ipairs(bG)do
a.card(8,d,464,92,function()h.way=f end)if h.way==f then a.ink(8,d,8,92)end
local a4=h.fare(f,j)a.bold(26,d+6,J(u[1]),430,19)a.wrapAt(J(u[3]),26,d+29,430,19,2)a.text(26,d+69,b(false,'chance ')..h.chance(f)..'% · '..(a4>0 and a.dollars(a4)or b(false,'free')),430,16)
d=d+98
end
a.btn(8,d+2,464,56,b(false,'Flee'),function()local ay=bz[h.to]a.confirm(b(false,'Flee?'),p.title(p.Cities()[ay])..'. '..b(false,'Chance ')..h.chance(h.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),T(function()return h.flee(j,h.way,ay)end),b(false,'Flee'))
end)end
local function bu()local j=h.mode=='great'and h.arg and h.arg.c or(h.mode=='flow'or h.mode=='line')and(L.mayorCid>0 and L.mayorCid or bq.cid)or p.S(a.hero)if h.mode=='flow'and h.back and h.back[1]=='town_sum'then j=bq.cid or j end
local t=j and p.Cities()[j]
if not t or t.ghost or not aO[h.mode or'']or(h.mode=='steal'or h.mode=='flee')and L.mayorCid~=j then a.screen=a.hero and p.S(a.hero)and'place'or'map';return end
aO[h.mode](j,t)if a.screen~='purse'then return end
a.bottom(function()if h.mode=='line'and h.up then h.mode,h.up=h.up,nil else bN()end end)
end
local function bU(c)if U.back and not U.hunt and not F.legalCase and not a.jailed()then U.back=nil end
local aJ=U.hunt
if aJ and not a.noEvents and not a.jailed()and G()>=aJ[3]and p.S(a.hero)and p.Cities()[p.S(a.hero)].country~=aJ[1]then
if N.push('p_hunt',{c=p.S(a.hero),m=a.dollars(aJ[2]),s=aJ[2]})then aJ[3]=G()+45 end
end
end
y.reg('purse',{reset=function()U=bJ();h.mode,h.sum,h.up,h.back=nil,0,nil,nil end,week_end=bU,extra=function()return U end,setExtra=function(i)U=bJ();for f,z in pairs(i)do U[f]=z end;local S={};for f,z in pairs(U.g or{})do S[tonumber(f)or f]=z end;U.g=S end,
screens={purse=bu},})
end
do
local a=y.V
local M,I,q,C,Q=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local p,F,o,N,ak,L=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local s=N.dice
local function J(z)return b(z[1],z[2])end
local function G()return a.elapsed or 0 end
local n={};a.Code=n
local D,bd=365,99999
n.YEAR,n.EVER=D,bd
function n.law(aH)aH=aH or 1
local function w(u,m)return a.roll(aH*131+17,870+u,m)end
local g=w(1,10)local aA=g<=3 and 1 or g<=7 and 2 or 3
local v=w(2,10)
local a6=v<=2 and 1868+w(3,50)or v<=8 and 1920+w(3,75)or 9999
if aA==3 then a6=a6+25 elseif aA==1 then a6=a6-15 end
local cK=not(aA==1 and a.year>=1975)return{harsh=aA,death=a.year<a6,gone=a6,life=cK,top=aA==1 and 21 or aA==2 and 25 or 30,
k=aA==1 and 0.7 or aA==2 and 1 or 1.4,board=aA==1 and 12 or aA==2 and 18 or 25}end
local function c5(m,r,E,e)local V,f=m%10,m%100;return m..' '..(V==1 and f~=11 and r or V>=2 and V<=4 and(f<12 or f>14)and E or e)end
function n.span(x)if x>=90000 then return b(false,'for life')end
if x<60 then return x..b(false,' days')end
local d=M(x/D);local V=M((x-d*D)/30.5)local g=d>0 and(a.ru and c5(d,'год','года','лет')or d..(d==1 and' year'or' years'))or''if V>0 and d<10 then g=g..(g~=''and' 'or'')..(a.ru and V..' мес.'or V..(V==1 and' month'or' months'))end
return g
end
local aL={{{false,'Murder'},15*D,1},{{false,'Violent felony'},15*D,1},{{false,'Armed raid'},6*D},{{false,'Assault & raid'},2*D},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*D},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*D},
{{false,'Desertion'},2*D,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},D},
}local function bk(g)for O,f in ipairs(aL)do if J(f[1])==g then return f end end end
function n.theft(j,m)local t=p.Cities()[j]local a8=q(500,(a.Civic.meanWeeklyWage(t)or 40)*52)return C(1.2*D*(q(0,m)/a8)^0.5)end
function n.term(j,m)return Q(n.theft(j,m),45,30*D)end
function n.grand(j,m)return m>=L.base(j)*2 end
function n.threat(j,m)local B=n.law(p.Cities()[j].country)if n.grand(j,m)and B.harsh==3 and B.death then return b(false,'the death penalty')end
local x=n.term(j,m)*B.k*1.25
if B.life and x>B.top*D then return b(false,'prison for life')end
x=I(C(x),B.top*D)if not a.ru then return n.span(x)end
local d=M(x/D+0.5)return d>=1 and d..(d%10==1 and d%100~=11 and' года тюрьмы'or' лет тюрьмы')or M(x/30)..' мес. тюрьмы'end
function F.openCase(j,aN,bg,ab,cF)local f=bk(aN)
if f then ab=q(ab,f[2])end
local c=a.person
ab=C(ab*(1+0.25*I(4,o.terms)))if c and(c.probation or 0)>G()then ab=ab+q(10,M(ab/4));c.probation=nil end
if a.Mayor then a.Mayor.onCase(aN,ab)end
local t=p.Cities()[j]local aH=t and t.country or 1
local l=F.legalCase
if l and l.country==aH then
if not l.charge:find(aN,1,true)then l.charge=l.charge..', '..a.lower(aN)end
l.fine=l.fine+bg
l.prisonDays=q(l.prisonDays,ab)+M(I(l.prisonDays,ab)/2)else
l={country=aH,cid=j,charge=aN,dueDay=G()+(cF or 3),fine=bg,prisonDays=ab,hasLawyer=false}
F.legalCase=l
end
if f and f[3]==1 then l.kills=(l.kills or 0)+1 end
if f and f[3]==2 and a.Army and a.Army.war()then l.war=1 end
return l
end
function n.capital(l,B)B=B or n.law(l.country)return B.death and((l.kills or 0)>=2 or B.harsh>=2 and(l.kills or 0)>=1 or l.war==1 or B.harsh==3 and l.grand==1)or false
end
function n.range(l)local B=n.law(l.country)local x=l.prisonDays*B.k*n.soft(l)local r,E=C(x*0.75),C(x*1.25)local cV=E>B.top*D or(l.kills or 0)>=1
return I(r,B.top*D),I(E,B.top*D),n.capital(l,B)and'death'or cV and B.life and(E>B.top*D or(l.kills or 0)>=2 or B.harsh>=2)and'life'or nil
end
function n.soft(l)local f=1
if l.hasLawyer then f=f*(l.star and 0.6 or 0.78)end
if l.speech then f=f*(l.speech>=26 and 0.6 or l.speech>=16 and 0.75 or l.speech>0 and 0.88 or 1.1)end
if l.plea=='guilty'then f=f*0.7 elseif l.plea=='back'then f=f*0.55 end
return f
end
function n.fee(l,ax)return C((35+I(l.prisonDays,25*D)*0.25)/5)*5*(ax and 4 or 1)end
local cO=F.mercy
function F.mercy(l)local m,aE=cO(l)local S=l.prisonDays>10*D and 0.45 or l.prisonDays>2*D and 0.65 or l.prisonDays>200 and 0.85 or 1
if l.plea then S=0 end
return C((m+(l.star and 10 or 0))*S),aE
end
local function aQ(Y,g)a.log(b(false,'Court'),g);if Y then Y.stopReason=g end;a.err=g end
local function bx(c,ab,bk,l)F.prisonDays=ab;F.servedDays=0
c.traits=c.traits or{};c.traits.record=true
F.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.enter(ab)o.kind,o.kills,o.crime,o.co,o.day=bk,l.kills,l.charge,l.country,G()o.kill=bk=='death'and G()+90+s(60)or nil
o.app,o.beg=nil,nil
N.push('law_said',{m=l.charge,s=bk or n.span(ab),d=ab})
if#N.q>1 then table.insert(N.q,1,table.remove(N.q))end
end
n.jail=bx
local function cL(l,B)local m=l.kills or 0;return m>=2 and 50 or m==1 and(B.harsh==3 and 35 or B.harsh==2 and 14)or 0 end
function n.verdict(c,Y)local l=F.legalCase
local B=n.law(l.country)
if ak.hit((F.mercy(l)))then
F.legalCase=nil;ak.xp(6)if a.Purse then a.Purse.clear()end
return aQ(Y,b(false,'The court acquitted you: ')..l.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local x=C(l.prisonDays*B.k*n.soft(l)*(0.75+s(50)/100))local cA=n.capital(l,B)local cG=not c.probation and o.terms==0 and not(c.traits and c.traits.record)if cA and s(100)<=(B.harsh==3 and 60 or 35)*n.soft(l)+((l.kills or 0)>=2 and 20 or 0)then bx(c,bd,'death',l);return aQ(Y,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if B.life and(x>B.top*D or s(100)<=cL(l,B)*n.soft(l))then bx(c,bd,'life',l);return aQ(Y,b(false,'The sentence: prison for life.'))end
x=I(x,B.top*D)if cG and x<=90 and c.cash<l.fine then
F.legalCase=nil;c.probation=G()+180
return aQ(Y,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif c.cash>=l.fine and x<=21 or l.hasLawyer and x<=120 and a.roll(l.cid,G(),10)<=F.countryLaw(l.country).courtIndep then
local m=I(c.cash,x<=21 and l.fine or l.fine+x*4)c.cash=c.cash-m;F.legalCase=nil
return aQ(Y,b(false,'The court was content with a fine: ')..a.dollars(m)..'.')end
bx(c,q(1,x),nil,l)aQ(Y,b(false,'The sentence: ')..n.span(x)..b(false,' in prison.'))
end
function F.hearing(c,Y)local l=F.legalCase
if not l or F.prisonDays>0 then return end
if p.C(a.hero)~=l.country then
if not l.absent and G()>=l.dueDay+30 then
l.absent=G();l.prisonDays=C(l.prisonDays*1.15)+7;l.fine=M(l.fine*1.5)if Y then Y.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif l.absent and not l.kills and G()>(tonumber(l.absent)or l.dueDay)+n.limit(l)then
F.legalCase=nil
aQ(Y,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if G()<l.dueDay then return end
if l.prisonDays>60 and not l.asked and not a.noEvents then
l.asked=1
if N.push('law_day',{c=l.cid,m=l.charge})then return end
end
n.verdict(c,Y)end
function n.limit(l)return Q(l.prisonDays,3*D,15*D)end
N.add({law_day={must=true,t={false,'The day of the trial'},x={false,'The room is full and somebody brought sandwiches. The clerk reads: {m}. The judge looks up: "What does the accused say?" By morning the court will decide.'},
o=function(c)local l=F.legalCase or{prisonDays=1,cid=1,country=1}local as={{{false,'Not guilty. Let the defence speak'},function()if l.speech or l.hasLawyer then return b(false,'They spoke for a long time. One juror wept, another counted flies.')end
l.speech=ak.hit((ak.calc(25,{{k=5,w=5},{k=4,w=3}})))and 8 or-6
return l.speech>0 and b(false,'With no lawyer you spoke yourself. It came out short and human.')or b(false,'With no lawyer you spoke yourself. The judge looked at the clock twice.')end},
{{false,'I am guilty and I am sorry'},function()l.plea='guilty';return b(false,'The room went quiet. There will be no acquittal, but the term will be shorter.')end}}
local bA=a.Purse and a.Purse.owed()or 0
if bA>0 and c.cash>=bA*0.5 then as[3]={{'Вернуть деньги: '..a.dollars(I(c.cash,bA)),'Give the money back: '..a.dollars(I(c.cash,bA))},function()a.Purse.seize();l.plea='back';l.grand=nil;return b(false,'The suitcase went back to the treasury. The judge smiled for the first time that day.')end}end
return as
end},law_said={must=true,jail=true,quiet=true,t={false,'The sentence'},x={false,'{m}. All rose, even those asleep. The judge read evenly, without commas.'},o=function(O,r)
local g=r.s=='death'and b(false,'Death. In three or four months it will be carried out. Before that you may appeal and ask for a pardon. Or leave earlier.')
or r.s=='life'and b(false,'Prison for life. The board will hear you for the first time in many years. You may appeal.')or b(false,'The term: ')..tostring(r.s)..b(false,'. You may appeal within a month.')
return{{{false,'Hear it standing'},function()return g end},{{false,'Ask to hear it again'},function()return g..b(false,' They repeated it. It was the same.')end}}end},law_eve={must=true,jail=true,quiet=true,t={false,'The last evening'},x={false,'The guard brought tea in a glass instead of a mug and stayed a while. Tomorrow morning. Outside somebody is learning the accordion.'},
o={{{false,'Write home'},{stress=-20,mood=10},{false,'The letter came out long. There is not a word in it about tomorrow.'}},{{false,'Listen to the accordion'},{stress=-15},{false,'By night the tune came right.'}}}},
})local function aT(m,g)o.kind,o.kill=nil,nil
o.total=o.served+m;F.prisonDays=q(1,m)a.log(b(false,'Court'),g);a.err=g
end
function n.appeal(ax)local c=a.person
if o.app then return false,b(false,'The appeal has been heard.')end
if not o.kind and G()-(o.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local aI=n.appealFee(ax)if c.cash<aI then return false,b(false,'You need ')..a.dollars(aI)..'.'end
return y.tx(function()
c.cash=c.cash-aI;o.app=1
local m=n.appealOdds(ax)if not ak.hit(m)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local B=n.law(o.co)
if o.kind=='death'and B.life then o.kind,o.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif o.kind then aT(C(B.top*D*0.8),b(false,'The higher court set another term: ')..n.span(C(B.top*D*0.8))..'.')
else local x=q(1,C(F.prisonDays*(0.45+s(30)/100)));aT(x,b(false,'The higher court cut the term. Left: ')..n.span(x)..'.')end
return true
end)end
function n.appealFee(ax)return C((60+I(o.total,25*D)*0.15)/5)*5*(ax and 4 or 1)end
function n.appealOdds(ax)return Q(14+F.countryLaw(o.co).courtIndep*3+(ax and 22 or 0)+ak.s(4)*2,5,80)end
function n.begOdds()local c,d=a.person,o.served/D
return Q(C(6+d*3+ak.fame(p.S(a.hero))/8+(o.guard-50)/5+(c.vet and 8 or 0)-(o.kills or 0)*8+((c.mood or 50)>60 and 2 or 0)),2,70)
end
function n.beg()if o.beg and G()-o.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(G()-o.beg)..'.'end
return y.tx(function()o.beg=G()if not ak.hit(n.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if o.kind=='death'then o.kind,o.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif o.kind=='life'then aT(15*D,b(false,'A pardon: fifteen years left instead of life.'))
else aT(q(1,M(F.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
function n.board()if o.kind=='death'then return bd end
if o.kind=='life'then return n.law(o.co).board*D end
return C(o.total*(o.total>8*D and 0.66 or 0.5))end
function n.day(c,Y)if o.kind then F.prisonDays=bd end
if o.kill then
if G()>=o.kill-1 and not o.eve and not a.noEvents then o.eve=1;N.push('law_eve',{})end
if G()>=o.kill and not(N.q[1]and N.q[1].k=='law_eve')then
o.kill=nil
if s(100)<=8 then o.kind='life';aQ(Y,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
c.alive=false;c.health=0;c.deathCause='verdict';F.prisonDays=0
F.checkDeathBio()return
end
end
if o.served%90==0 and o.served>0 and s(28)==1 and o.kind~='death'then
if o.kind=='life'then aT(20*D,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(o.kills or 0)>0 then aT(q(1,C(F.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else aT(F.prisonDays<D and 1 or C(F.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if Y then Y.stopReason=a.err end
end
end
function n.left()if o.kill then return b(false,'execution in days: ')..q(0,o.kill-G())end
if o.kind=='life'then return b(false,'for life · served ')..n.span(o.served)end
return b(false,'left ')..n.span(F.prisonDays)..b(false,' of ')..n.span(q(o.total,F.prisonDays+o.served))
end
local function bH()a.screen=a.jailed()and'prison'or'law'end
local function cW()if not a.jailed()then bH();return end
a.header(b(false,'Appeals and petitions'),n.left())local d=a.wrap(b(false,'Sentence: ')..(o.crime or b(false,'a debt'))..'. '..(o.kind=='death'and b(false,'Death.')or o.kind=='life'and b(false,'Prison for life.')or n.span(o.total)..'.'),76,444,25,3)+10
local function T(bh)return function()local aP,V=bh();if not aP then a.err=V end end end
a.bold(16,d,b(false,'Appeal'),448,20)local ca=not o.kind and G()-(o.day or-99)>31
d=a.wrap(o.app and b(false,'It has been heard; they do not take a second one.')or ca and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),d+28,444,23)+6
if not o.app and not ca then
a.btn(8,d,464,56,b(false,'An ordinary lawyer · ')..a.dollars(n.appealFee())..' · '..n.appealOdds()..'%',T(function()return n.appeal()end))
a.btn(8,d+62,464,56,b(false,'A famous one · ')..a.dollars(n.appealFee(true))..' · '..n.appealOdds(true)..'%',T(function()return n.appeal(true)end));d=d+128
end
a.bold(16,d,b(false,'Ask for a pardon'),448,20)d=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),d+28,444,23)+6
a.btn(8,d,464,56,b(false,'Write a petition · ')..n.begOdds()..'%',T(n.beg));d=d+70
a.bold(16,d,b(false,'Parole'),448,20)local E=n.board()-o.served
d=a.wrap(o.kind=='death'and b(false,'The board does not hear those sentenced to death.')or E>0 and b(false,'The board will hear you in: ')..n.span(E)..'.'or b(false,'The board is ready to hear you.'),d+28,444,23)+6
if E<=0 then a.btn(8,d,464,56,b(false,'Ask for parole'),T(o.parole))end
a.bottom(bH)end
local function cB()local aH=p.C(a.hero)local B=n.law(aH)a.header(b(false,'The criminal code'),p.title(p.Countries()[aH]or{})or'')
local d=a.wrap((B.harsh==1 and b(false,'The laws are mild. ')or B.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(B.death and b(false,'There is a death penalty: for murder')..(B.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(B.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(B.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..n.span(B.top*D)..'.',74,444,24)+10
local j=p.S(a.hero)or 1
local bb=(a.Civic.meanWeeklyWage(p.Cities()[j])or 40)
local cZ={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*D},{{false,'Murder'},15*D},{{false,'Bribes in office'},2*D},{{false,'Illegal business'},300},{{false,'Desertion'},2*D},
{{'Казна: взять '..a.money(bb*52),'Treasury: taking '..a.money(bb*52)},n.theft(j,bb*52)},{{'Казна: взять '..a.money(bb*5200),'Treasury: taking '..a.money(bb*5200)},n.theft(j,bb*5200)},}for O,w in ipairs(cZ)do
a.text(16,d,J(w[1]),270,18);a.bold(290,d,'~ '..n.span(I(B.top*D,q(1,C(w[2]*B.k)))),182,18);a.line(14,d+25,466,d+25);d=d+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),d+6,444,22)
a.bottom(bH)end
function n.card(l,d)local c=a.person
local r,E,aY=n.range(l)a.card(8,d,464,118)a.bold(16,d+8,b(false,'Case: ')..l.charge,444,19)a.text(16,d+36,b(false,'Term: ')..(r>=E and n.span(E)or n.span(r)..' – '..n.span(E))..(E<=30 and b(false,' or a fine of ')..a.dollars(l.fine)or''),444,17)
a.text(16,d+60,aY=='death'and b(false,'The death penalty is possible')or aY=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local x=l.dueDay-G()
a.text(16,d+86,l.absent and b(false,'convicted in absence, do not go home')or x>0 and b(false,'hearing in ')..x..b(false,' d')or b(false,'the court is waiting'),444,17)d=d+126
if not l.hasLawyer then
local function b7(ax)return function()
local m=n.fee(l,ax)if c.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return end
y.tx(function()c.cash=c.cash-m;l.hasLawyer=true;l.star=ax and 1 or nil end)end end
a.btn(8,d,228,58,b(false,'Lawyer · ')..a.money(n.fee(l)),b7());a.btn(244,d,228,58,b(false,'Famous · ')..a.money(n.fee(l,true)),b7(true))
else a.text(16,d+16,l.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
d=d+64
if F.defend and not l.speech then a.btn(8,d,464,58,b(false,'Prepare your own speech · 2 h'),F.defend);d=d+66 end
local cM,cS=F.mercy(l);a.text(16,d,b(false,'Acquittal: ')..cM..b(false,' of 100 · ')..ak.why(cS,2),448,15)return d+24
end
y.reg('code',{extra=function()return{k=o.kind,n=o.kills,c=o.crime,o=o.co,d=o.day,x=o.kill,a=o.app,b=o.beg,e=o.eve}end,
setExtra=function(i)o.kind,o.kills,o.crime,o.co,o.day,o.kill,o.app,o.beg,o.eve=i.k,i.n,i.c,i.o,i.d,i.x,i.a,i.b,i.e end,reset=function()o.kind,o.kills,o.crime,o.co,o.day,o.kill,o.app,o.beg,o.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=cW,law_code=cB},})
end
