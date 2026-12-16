local H=L17
do
local a=H.V
local aq=a.Iso
local ag,L,t,am,dL=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.abs
local c=a.L
local ac,a5=aq.path,aq.mark
local _={}a.Pen=_
local ao,ay,be=math.sin,math.cos,math.pi
local bD,bo={},{}
function _.show(aa,dI,dJ,aW,aX,a2,bj)local P=bD[aa]if not P then
bj=bj or{0.5,0.5,0,0}aq.begin(dI,dJ,aW,aX,bj[1],bj[2],bj[3],bj[4]);aq.at(0,0)local dl=aq.lod;aq.lod=0
a2()aq.lod=dl
P=aq.tidy(14);aq.out={}bD[aa]=P;bo[#bo+1]=aa
if#bo>4 then bD[table.remove(bo,1)]=nil end
end
if a.dry then return end
aq.show(P)end
function _.forget()bD,bo={},{}end
local function by(f,d,K,G)ac({f,d,f+K,d,f+K,d+G,f,d+G,f,d});a5({f,d,f+K,d,f+K,d+G,f,d+G})end
local function cg(b,dB)
for R=1,dB or 2 do
local x,u={},#b
for g=1,u,2 do
local e,m=b[g],b[g+1];local k,y=b[g+2]or b[1],b[g+3]or b[2]local V=#x;x[V+1],x[V+2],x[V+3],x[V+4]=e*0.75+k*0.25,m*0.75+y*0.25,e*0.25+k*0.75,m*0.25+y*0.75
end
b=x
end
return b
end
local function an(b,bg,cO,ai)
local cb,b6=1e9,-1e9
for g=2,#b,2 do cb=L(cb,b[g]);b6=t(b6,b[g])end
local aR,b3,cv={},false,0
local function P()if#aR>=4 then ac(aR)end;aR={}end
for d=ag(cb)+1,ag(b6),bg do
local aL,u={},#b
for g=1,u,2 do
local e,m,k,y=b[g],b[g+1],b[g+2]or b[1],b[g+3]or b[2]
if(m<=d)~=(y<=d)then aL[#aL+1]=e+(k-e)*(d-m)/(y-m)end
end
table.sort(aL)if#aL~=cv then P()end
cv=#aL
for g=1,#aL-1,2 do
local e,m=aL[g],aL[g+1]if cO then e=e+(m-e)*(1-cO)*(1+(d*7%5-2)*0.12);if ai then m=m-(m-e)*ai end end
if m-e>=1 then
if b3 then e,m=m,e end;b3=not b3
if#aL>2 then ac({e,d,m,d})else local V=#aR;aR[V+1],aR[V+2],aR[V+3],aR[V+4]=e,d,m,d end
end
end
end
P()end
local function Z(b,ab,cT)if cT then b=cg(b,cT)end
if ab==1 then an(b,1)elseif ab==3 then an(b,3,0.45)elseif ab==4 then an(b,3)end
local x={};for g=1,#b do x[g]=b[g]end;x[#x+1]=b[1];x[#x+1]=b[2]ac(x);a5(b)end
local function cM(f,d,e,m,u)local b={};u=u or 14;for g=0,u-1 do local h=g/u*2*be;b[#b+1]=f+e*ay(h);b[#b+1]=d+(m or e)*ao(h)end;return b end
local function a0(f,d,E,ab,m)Z(cM(f,d,E,m,E>60 and 44 or E>12 and 20 or 12),ab or 1)end
local function ca(aW,aX,aS,a9,ba,aG,ab)local y=t(1,((a9-aW)^2+(ba-aX)^2)^0.5);local e,m=(a9-aW)/y,(ba-aX)/y
Z({aW-e*aS*0.6-m*aS,aX-m*aS*0.6+e*aS,a9+e*aG*0.6-m*aG,ba+m*aG*0.6+e*aG,a9+e*aG-0,ba+m*aG,a9+e*aG*0.6+m*aG,ba+m*aG*0.6-e*aG,aW-e*aS*0.6+m*aS,aX-m*aS*0.6-e*aS},ab)
end
local function dv(f,d,K,G,bg)for e=bg,K+G-1,bg do ac({f+L(e,K),d+t(0,e-K),f+t(0,e-G),d+L(e,G)})end
end
local function dj(f,d,K,G,bg)aq.hatch(f,d,f,d+G,f+K,d+G,f+K,d,bg or 3)end
_.box,_.shape,_.ball,_.limb,_.slope,_.lines,_.oval,_.soft,_.path,_.mark=by,Z,a0,ca,dv,dj,cM,cg,ac,a5
function _.solid(f,d,K,G)Z({f,d,f+K,d,f+K,d+G,f,d+G},1)end
function _.tree(f,d,p,dd)aq.tree(f+d,d-f,p,dd)end
function _.man(f,w,G,F)F=F or{}local g=G/100
local function n(e)return f+e*g end
local function o(m)return w-m*g end
local y,a1=F.face or 1,F.coat or 1
local bx=F.arms or{15,46,-15,46}local function cP(ci,bC,v,ab)local cH,cI=(ci+bC)/2+(bC>=ci and 3 or-3),(74+v)/2-5
a0(n(bC),o(v),t(1,3.4*g),2);ca(n(cH),o(cI),3.8*g,n(bC),o(v),3*g,ab);ca(n(ci),o(73),4.8*g,n(cH),o(cI),4*g,ab)end
if F.hold then F.hold(n,o,g)end
cP(9*y,bx[1]*y,bx[2],a1)local v=89
if F.hat=='cap'then Z({n(-8),o(v+3),n(-7),o(v+9),n(0),o(v+11),n(7),o(v+9),n(8),o(v+4),n(8+5*y),o(v+3),n(-8+5*L(0,y)),o(v+3)},1)elseif F.hat=='bowler'then Z({n(-12),o(v+3),n(12),o(v+3),n(12),o(v+5),n(7),o(v+5),n(6),o(v+11),n(-6),o(v+11),n(-7),o(v+5),n(-12),o(v+5)},1)
elseif F.hat=='top'then Z({n(-12),o(v+3),n(12),o(v+3),n(12),o(v+5),n(7),o(v+5),n(7),o(v+18),n(-7),o(v+18),n(-7),o(v+5),n(-12),o(v+5)},1)elseif F.hat=='helm'then Z({n(-9),o(v+2),n(9),o(v+2),n(8),o(v+8),n(1),o(v+12),n(0),o(v+16),n(-1),o(v+12),n(-8),o(v+8)},3)
elseif F.hat=='scarf'then Z({n(-8),o(v-8),n(-9),o(v+4),n(0),o(v+10),n(9),o(v+4),n(8),o(v-8),n(5),o(v-2),n(5),o(v+3),n(-5),o(v+3),n(-5),o(v-2)},4)elseif F.fem then Z({n(-9),o(v-6),n(-9),o(v+5),n(-3),o(v+10),n(4),o(v+10),n(9),o(v+5),n(9),o(v-6),n(6),o(v-2),n(5),o(v+4),n(-5),o(v+4),n(-6),o(v-2)},1)
else Z({n(-8),o(v),n(-7),o(v+7),n(0),o(v+10),n(7),o(v+7),n(8),o(v),n(5),o(v+4),n(-5),o(v+4)},1)end
if F.back then a0(n(0),o(v),7.4*g,1)else
if G>=60 then ac({n(2*y-3),o(v),n(2*y-1),o(v)});ac({n(2*y+2),o(v),n(2*y+4),o(v)});ac({n(2*y),o(v-4),n(2*y+3),o(v-4)})end
a0(n(0),o(v),7.4*g,2,8*g)end
if a1~=2 and G>=56 and not F.back then Z({n(-3),o(80),n(3),o(80),n(1),o(66),n(0),o(64)},2)end
if F.belt then Z({n(-9),o(53),n(9),o(53),n(9),o(50),n(-9),o(50)},a1==1 and 2 or 1)end
if F.fem then Z({n(-9),o(78),n(9),o(78),n(8),o(60),n(15),o(16),n(-15),o(16),n(-8),o(60)},a1)
else Z({n(-10),o(78),n(10),o(78),n(11),o(60),n(11),o(44),n(-11),o(44),n(-11),o(60)},a1)end
local dk=F.legs or(a1==1 and 4 or 1)local dz=F.step and 7 or 0
for p=-1,1,2 do local as=p*(5+dz)Z({n(as-3),o(3),n(as+3+4*t(0,y)),o(3),n(as+3+4*t(0,y)),o(0),n(as-3-4*t(0,-y)),o(0),n(as-3-4*t(0,-y)),o(3)},1)
Z({n(p*5-4.4),o(F.fem and 17 or 45),n(p*5+4.4),o(F.fem and 17 or 45),n(as+3.4),o(3),n(as-3.4),o(3)},F.fem and 2 or dk)end
cP(-9*y,bx[3]*y,bx[4],a1)end
function _.house(f,w,p,ae)local K,y,G,E=p,p*0.6,p*(ae and 0.9 or 0.45),p*0.42
Z({f-K*0.24,w-G*0.2-1,f-K*0.24,w,f-K*0.08,w,f-K*0.08,w-G*(ae and 0.35 or 0.7),f-K*0.24,w-G*(ae and 0.35 or 0.7)},1)
for O=0,ae and 2 or 0 do for g=0,1 do local e,m=f-K*0.5+K*(0.12+g*0.5),w-G*(ae and 0.42+O*0.2 or 0.75);if not(O==0 and g==0 and not ae)then by(e,m,K*0.16,p*0.13)end end end
by(f+K*0.2,w-G-E-p*0.16,p*0.1,E*0.7)local e,m,k=f-K*0.56,f+K*0.5,w-G
Z({e,k,e+y*0.35,k-E,m+y*0.1,k-E,m,k},4)
aq.hatch(m,k,m+y*0.5,k-3,m+y*0.5,w-3,m,w,3);ac({m,w,m+y*0.5,w-4,m+y*0.5,k-4,m+y*0.1,k-E});a5({m,w,m+y*0.5,w-4,m+y*0.5,k-4,m+y*0.1,k-E,m,k})by(f-K*0.5,k,K,G)end
function _.water(f,d,e,m)for g=-1,1 do ac({f-e*0.5+g*5,d+g*m*0.42,f+e*0.4+g*4,d+g*m*0.42})end;Z(cg({f-e,d+2,f-e*0.5,d-m,f+e*0.4,d-m*0.8,f+e,d-2,f+e*0.6,d+m,f-e*0.5,d+m*0.8}),2)end
function _.wheat(f,d)local b={};for g=-1,1 do local e=f+g*8;for x,z in ipairs({e,d,e,d-15,e-3,d-19,e,d-12,e+3,d-18,e,d-9,e-4,d-14,e,d-7,e,d})do b[#b+1]=z end end;ac(b)end
function _.hill(f,d,K,G)local b={};for g=0,8 do local B=g/8;b[#b+1]=f-K+2*K*B;b[#b+1]=d-G*ao(be*B)end;for g=5,7 do local B=g/8;local e,m=f-K+2*K*B,d-G*ao(be*B);ac({e,m+2,e+4,m+G*0.55});ac({e-5,m+1,e,m+G*0.6})end;ac(b);a5(b)end
function _.lamp(f,w,G)Z({f-7,w-G,f+7,w-G,f+5,w-G+14,f-5,w-G+14},2);Z({f-9,w-G,f,w-G-7,f+9,w-G},1)for g=0,6 do local e=be*(0.1+g*0.8/6);ac({f+ay(e)*14,w-G+8+ao(e)*12,f+ay(e)*30,w-G+8+ao(e)*26})end
_.solid(f-1.5,w-G+14,3,G-14);_.solid(f-5,w-5,10,5)
end
local cs={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function _.seal(a8,dH)local f,d=240,190
_.show('seal'..a8,60,92,420,290,function()if a8==0 then
for h=-1,1,2 do local e=f+h*40
for g=0,4 do ac({e-24,d-46+g*20+h*3,e+24,d-46+g*20+h*3})end
local a4,cL=f+h*9,f+h*78
Z({cL,d-72+h*4,a4+h*4,d-72-h*4,a4-4,d-50,a4+5,d-30,a4-5,d-8,a4+6,d+14,a4-4,d+36,a4+3,d+66,cL,d+70+h*4},h>0 and 3 or 2)
end
return
end
for x=0,5 do ac({f-19,d-8+x,f-6,d+8+x,f+22,d-22+x})end
a5({f-20,d-8,f-6,d+14,f+23,d-22,f+22,d-16});a5({f-20,d-9,f-5,d+6,f-6,d+14})a0(f,d-2,33,2);a0(f,d-2,37,1)if a8==3 then a0(f,d-2,43,2)end
if a8>=2 then for h=-1,1,2 do for g=0,8 do
local e=be*(0.42-g*0.12);local aO,aP=f+h*ay(e)*60,d-2+ao(e)*60
local dD,z=-ao(e)*h,-ay(e)*-1
local aA,aB=h*(ay(e)*0.55+ao(e)*0.85),ao(e)*0.55-ay(e)*0.85
Z({aO,aP,aO+aA*9-aB*5,aP+aB*9+aA*5,aO+aA*21,aP+aB*21,aO+aA*9+aB*5,aP+aB*9-aA*5},h*(dD+z)>0 and 1 or 3,1)
aA,aB=h*(-ay(e)*0.5+ao(e)*0.8),-ao(e)*0.5-ay(e)*0.8
Z({aO,aP,aO+aA*7-aB*4,aP+aB*7+aA*4,aO+aA*15,aP+aB*15,aO+aA*7+aB*4,aP+aB*7-aA*4},1,1)end end end
for h=-1,1,2 do Z({f+h*4,d+36,f+h*26,d+30,f+h*40,d+84,f+h*27,d+78,f+h*20,d+90},h>0 and 4 or 2)end
if a8==3 then for g=0,35 do local e=g*be/18;local E,p=g%2==0 and 92 or 100,g%2==0 and 112 or 106;if ao(e)<0.75 then ac({f+ay(e)*E,d+ao(e)*E*0.9,f+ay(e)*p,d+ao(e)*p*0.9})end end end
end)a.bold(10,296-a.oy,dH or c(cs[a8+1][1],cs[a8+1][2]),460,30,true)
end
local af={over=nil,seen={}}a.Rules=af
local bt={}af.PAGE=bt
function af.add(aa,dn,...)bt[aa]={dn,...}end
function af.page(aa,d)local cp={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}
local E=bt[aa]for g=2,#E do
a.bold(16,d,c(cp[g-1][1],cp[g-1][2]),448,22);a.ink(16,d+30,60,2)d=a.wrap(c(E[g][1],E[g][2]),d+36,444,24)+12
end
return d
end
function af.gate(aa)local E=bt[aa]if af.seen[aa]and af.over~=aa then return false end
a.header(c(E[1][1],E[1][2]),c(false,'the rules'))af.page(aa,84)a.btn(8,600,464,70,c(false,'I see'),function()af.seen[aa]=1;af.over=nil;a.dirty=true end)return true
end
function af.mark(aa,f,d,a2)f,d=f or 440,d or 67
a.cut(f,d,30,28);a.box(f,d,30,28);a.bold(f,d+3,'?',30,20,true)
a.hit(f,d,30,28,a2 or function()af.over=aa end,'?')end
H.reg('art',{reset=function()af.over,af.seen=nil,{}end,extra=function()return af.seen end,setExtra=function(f)af.over,af.seen=nil,f or{}end,})
end
do
local a=H.V
local C,au,bv,c0=a.Scene,a.Jobs,a.Transit,a.Week
if not(C and au and bv)then return end
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c=a.L
local s,aH,aZ,T=a.World,a.Civic,a.Know,a.Hero
local J=C.dice
local function S(z)return c(z[1],z[2])end
local function D()return a.elapsed or 0 end
local r={cur=nil,next=21,no=0,road=0,work=14,count=0}a.Trip=r
function r.away()local k=r.cur;return k~=nil and s.S(a.hero)==k.c end
function r.hotel(j)local k=r.cur;if a.Runs and a.Runs.cur and a.Runs.cur.at and j==a.Runs.cur.to then return true end;return k~=nil and j~=nil and j==k.c and D()<=k.e+1 end
local function ak()local k=r.cur;return k and t(0,k.e-D())or 0 end
local aN={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}r.KIND=aN
local cZ={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bP={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
{{false,'Tea with the local foremen'},2,6,2,5,'pal',{false,'By the third glass they told you what the drawings leave out.'},{mood=4},{false,'They talked about fishing. Useful too.'},'work'},
{{false,'Stay for the night shift'},6,34,3,0,{stress=8},{false,'A plant is more honest at night. You found where the steam escapes.'},nil,nil,'work'},{{false,'Argue with the chief engineer'},2,10,4,4,{fame=2,mood=6},{false,'He took off his glasses, wiped them and said: "Do it."'},{stress=10,p=-1},{false,'He was right. All three shifts heard about it.'},'work'},
{{false,'Write everything down'},5,14,2,0,{craft=2},{false,'The notebook ran out, so you went on writing on your cuff.'},nil,nil,'study'},{{false,'An evening in the reading room'},4,12,2,4,{craft=2},{false,'The right book was in the wrong place. A better one stood next to it.'},{energy=-4},{false,'You fell asleep on the contents page. The librarian covered you with a newspaper.'},'study'},
{{false,'Ask the professor a question'},1,6,3,4,{fame=1,mood=6},{false,'The professor paused and said: "Now that is the subject."'},{stress=6},{false,'The answer was on page four. Everybody else was on page ninety.'},'study'},
{{false,'Help the one at the next desk'},3,8,2,5,'pal',{false,'You explained it and finally understood it yourself.'},{mood=4},{false,'Now you both do not understand.'},'study'},
{{false,'Walk round every pavilion'},4,18,2,0,{mood=8},{false,'You saw a machine that peels potatoes, and potatoes running away from it.'},nil,nil,'fair'},
{{false,'Stand at your own stall'},5,20,3,5,{fame=2},{false,'By noon there is a crowd. Somebody even bought the sample and the chair.'},{stress=5},{false,'Two people came up. They asked where the beer was.'},'fair'},
{{false,'Hand out cards'},2,8,2,5,'pal',{false,'One card came back with an address on the other side.'},{mood=-2},{false,'Children played a game with your cards. It was a high-scoring one.'},'fair'},
{{false,'Peek at the neighbours\' novelty'},2,8,4,6,{craft=3},{false,'The wind lifted the cover for exactly a minute. It was enough.'},{p=-2,stress=8},{false,'You were asked to leave. Very politely, by two men.'},'fair'},
{{false,'Go through every invoice'},5,16,2,4,{craft=2},{false,'The same sack was bought six times.'},{stress=6},{false,'Dust, sneezing, nothing. At least the shelf is tidy now.'},'audit'},
{{false,'Count the sacks in the store'},4,22,2,0,{mood=2},{false,'Two hundred on paper, a hundred and forty in the store and one surprised cat.'},nil,nil,'audit'},
{{false,'Get the storekeeper talking'},2,6,3,5,'pal',{false,'He had waited four years for that question.'},{stress=4},{false,'He is deaf. Or very clever.'},'audit'},{{false,'Take the envelope and see nothing'},1,2,-4,0,'bribe',{false,'The envelope is light, the heart is heavy.'},nil,nil,'audit'},
{{false,'See the whole queue'},6,28,3,0,{fame=3,craft=2},{false,'The last one in was the watchman. Just to talk.'},nil,nil,'aid'},{{false,'Visit the far farms'},5,22,3,2,{trust=3,mood=6},{false,'They paid in eggs, honey and their word.'},{health=-4},{false,'The road was washed out. The patients helped you back.'},'aid'},
{{false,'Teach the local nurses'},3,12,2,5,'pal',{false,'A day later they were correcting you.'},{mood=2},{false,'They knew it all. What they lacked was bandages.'},'aid'},
{{false,'Wander about the strange town'},2,6,0,0,{stress=-12,mood=8},{false,'You got lost exactly as much as you wanted to.'},nil,nil},{{false,'Postcards and presents for home · $4'},1,2,0,0,'gift',{false,'The shopkeeper chose for you. His taste is better.'},nil,nil},
}r.ACT=bP
local cq={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function bY(e,m)local aW,aX=s.xy(s.Cities()[e].cells[1]);local a9,ba=s.xy(s.Cities()[m].cells[1])
return t(1,math.abs(aW-a9)+math.abs(aX-ba))end
local function b8(e,m)local aC
for R,bK in ipairs(bv.listTickets(e,m))do if bK.hours>0 and bK.seats>=0 and(not aC or bK.hours<aC)then aC=bK.hours end end
return ah(aC or am(bY(e,m)*0.6),2,30)
end
r.hours=b8
function r.place(ai,ab)local df=s.Cities()[ai]local al={}for j,B in ipairs(s.Cities())do
if j~=ai and not B.ghost and B.country==df.country then
local A=ab=='work'and(B.now or 0)>0 or ab=='study'and B.services and B.services[2]and B.services[2].open>0
or ab=='fair'and B.class>=2 or ab=='audit'or ab=='aid'if A then al[#al+1]={j,bY(ai,j)-B.class*(ab=='fair'and 14 or 3)+J(16)}end
end
end
if#al==0 then return nil end
table.sort(al,function(e,m)return e[2]<m[2]end)return al[J(L(3,#al))][1]
end
local function dp()local Q,b=au.current,a.person
if not Q or r.cur or D()<r.next or(Q.weeksWorked or 0)<3 or(b.illness or 0)>0 or s.S(a.hero)~=Q.cid then return false end
if(a.Politics and a.Politics.mayorCid>0)or(Q.tier or 1)<2 and J(4)>1 then return false end
local b9=cZ[au.role(Q.roleId)[2]]if not b9 then return false end
local g=b9[J(#b9)]local j=r.place(Q.cid,g)if not j then return false end
r.next=D()+75+J(60)return C.push('trip_offer',{c=j,k=g,m=t(2,am(Q.weeklyPay*0.06)),n=aN[g][3]+J(3)})
end
local function bB(j,ab,az,c6,b1)local ai=s.S(a.hero)local G=b8(ai,j)r.cur={c=j,h=ai,k=ab,s=D(),e=D()+az+ag(G/20),p=0,n=5+ag(az/2),d=-1,u={},f=b1,m=c6}local Q=au.current
if Q and not b1 then Q.leaveUntil=r.cur.e+4 end
r.quiet=true
local A=bv.ride(G,'ride',s.Cities()[j].cells[1])r.quiet=nil
if not A then r.cur=nil;return false end
r.cur.e=D()+az
if Q and not b1 then Q.leaveUntil=r.cur.e+4 end
a.Items.syncHousing()a.log(c(false,'Business trip'),s.title(s.Cities()[j])..', '..S(aN[ab][1])..c(false,', days: ')..az..'.')
return true
end
r.go=bB
function r.shift()local k,Q,b=r.cur,au.current,a.person
if not k or D()>k.e then return 0 end
if Q and not k.f then Q.lastShiftDay=D();Q.shiftsDone=(Q.shiftsDone or 0)+1 end
if k.d~=D()then k.p=k.p+1;b.energy=t(0,b.energy-14)end
b.cash=b.cash+(k.m or 0)return 1
end
function r.act(W)local k,e,b=r.cur,bP[W],a.person
if not k or not r.away()or k.u[W]then return false end
if D()>k.e then a.err=c(false,'Time is up, go home.');return false end
if b.energy<e[3]+4 then a.err=c(false,'Not enough energy. Sleep on it.');return false end
if e[6]=='gift'and b.cash<4 then a.err=c(false,'You need $4.');return false end
if not c0.spend(e[2]*60)then return false end
return H.tx(function()k.u[W]=1
b.energy=t(0,b.energy-e[3])local A=e[5]==0 or J(12)<=(b.stats[e[5]]or 5)+2
local as,cj,a7=A and e[6]or e[8],A and e[7]or e[9],A and e[4]or 0
local p=S(cj)local c5=au.current and au.current.craftId or 11
if as=='pal'then
local u=aH.mayor({originId=k.c*31+W*7+D()})aZ.addContact(u,S(cq[J(#cq)]),k.c,14)p=p..c(false,' A new acquaintance: ')..u..'.'elseif as=='bribe'then
local u=8+J(10);b.cash=b.cash+u;b.mood=t(0,(b.mood or 60)-8);p=p..' +$'..u..'.'if J(100)<=25 and a.EduLaw then a.EduLaw.openCase(k.c,c(false,'A bribe at an inspection'),90,14,3);p=p..c(false,' You were seen.')end
elseif as=='gift'then b.cash=b.cash-4;k.g=1
elseif as then
local h={}for g,z in pairs(as)do if g=='p'then a7=z elseif g=='craft'then h.craft={c5,z}else h[g]=z end end
p=p..' '..C.fx(b,h,{})end
if a7~=0 then k.p=t(0,k.p+a7);if a7>0 then k.d=D()end end
r.msg=p..(a7~=0 and c(false,' Task: ')..(a7>0 and'+'or'')..a7..'.'or'')
return true
end)end
function r.grade()local k=r.cur;local x=k.p/k.n;return x<0.6 and 1 or x<1 and 2 or x<1.5 and 3 or 4 end
local function dc()local k,Q,b=r.cur,au.current,a.person
local w=r.grade()r.cur,r.msg=nil,nil
r.count=r.count+1
local p=''
if k.g then
for R,g in ipairs(aZ.contacts)do if g.cid==k.h then g.trust=ah((g.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=L(100,(a.Family.p.love or 50)+6)end
b.mood=ah((b.mood or 60)+4,0,100)p=c(false,' The presents were welcome.')
end
if k.f then
for R,O in ipairs(a.Biz.firms)do if O.id==k.f then
local V=({1,1.12,1.25,1.4})[w]if V>1 then O.deal={m=V,w=8};p=p..c(false,' Orders: sales +')..am((V-1)*100)..c(false,'% for eight weeks.')end
end end
elseif Q then
local ce=am(Q.weeklyPay*({0,0.1,0.25,0.45})[w])if ce>0 then b.cash=b.cash+ce;p=p..c(false,' Bonus $')..ce..'.'end
local ck=({0,1,3,6})[w]+(k.k=='study'and w>1 and 3 or 0)if ck>0 then T.gainCraft(b,Q.craftId or 3,ck);p=p..' '..T.craftName(Q.craftId or 3)..' +'..ck..'.'end
if w==4 or w==3 and k.k=='study'then
b.hasRec=true
if(Q.raises or 0)<6 then Q.basePay=(Q.basePay or Q.weeklyPay)+(w==4 and 3 or 2);Q.raises=(Q.raises or 0)+1;Q.weeklyPay=au.effectivePay(b,Q.basePay,Q.craftId or 3);p=p..c(false,' Your pay is now $')..Q.weeklyPay..c(false,' a week.')end
elseif w==1 then b.stress=L(100,(b.stress or 0)+10);r.next=D()+90 end
Q.leaveUntil=0
end
a.log(c(false,'Business trip'),({c(false,'Back with nothing.'),c(false,'It went as usual.'),c(false,'The job is done.'),c(false,'A brilliant trip.')})[w])
C.push('trip_end',{c=k.c,g=w,m=p})end
function r.back()local k=r.cur
if not k then return false end
return H.tx(function()local j=s.S(a.hero)r.quiet=true
local A=j==k.h or bv.ride(b8(j or k.c,k.h),'ride',s.Cities()[k.h].cells[1])r.quiet=nil
if not A then return true end
dc();a.Items.syncHousing()a.screen=C.q[1]and'scene'or'place'return true
end)end
function r.owner(O)local ai,b=s.S(a.hero),a.person
if r.cur then a.err=c(false,'You are on a trip already.');return false end
if not ai or ai~=O.cid then a.err=c(false,'The samples are in the firm\'s store: go there first.');return false end
if O.deal then a.err=c(false,'Orders from the last fair are not done yet.');return false end
local j=r.place(ai,'fair')if not j then a.err=c(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local bA=14+am(bY(ai,j)*1.2)+4*aN.fair[3]
a.confirm(c(false,'Take the goods to a trade fair?'),s.title(s.Cities()[j])..c(false,', days: ')..aN.fair[3]..c(false,'. Tickets, a stall and a hotel: ')..a.dollars(bA)..c(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if b.cash+t(0,O.cash)<bA then a.err=c(false,'You need ')..a.dollars(bA)..'.';return end
au.guardLeaveTown(s.Cities()[j].cells[1],function()H.tx(function()a.Biz.payFrom(O,bA);if bB(j,'fair',aN.fair[3],0,O.id)then a.screen='mission'end;return true end)end)
end,c(false,'Go'))end
C.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(R,e)local g=aN[e.k]return{{{'Ехать '..S(g[1])..' · дней '..e.n..', по $'..e.m,'Go '..(g[1][2]or'')..' · '..e.n..' days, $'..e.m..' each'},function()r.no=0;if not bB(e.c,e.k,e.n,e.m)then return false end;if a.person.alive then a.screen='scene'end;return S(g[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(b)if J(12)<=(b.stats[5]or 5)+1 then e.m=e.m+t(1,am(e.m*0.6))else b.stress=L(100,(b.stress or 0)+4)end
if not bB(e.c,e.k,e.n,e.m)then return false end;if b.alive then a.screen='scene'end;return c(false,'The allowance: $')..e.m..'. '..S(g[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(b)r.no=r.no+1;r.next=D()+45*r.no;b.stress=L(100,(b.stress or 0)+3);return r.no>1 and c(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(R,e)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[e.g],{mood=e.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[e.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(b,e)local A=J(12)<=(b.stats[4]or 5)+1;return C.fx(b,{mood=A and 10 or 5,stress=-8},e)..(A and c(false,' You took the thimble. The old man raised his hat.')or c(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(b,e)if b.cash<6 then a.err=c(false,'You need $6.');return false end;local A=J(10)<=2;return C.fx(b,{cash=A and 14 or-6},e)..(A and c(false,' They did not expect it. You got off early.')or c(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(b,e)return C.fx(b,J(2)==1 and{mood=8,trust=3}or{stress=4},e)..c(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(b,e)if b.cash<1 then a.err=c(false,'You need $1.');return false end;local A=J(12)<=(b.stats[3]or 5)+3;return C.fx(b,A and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},e)..(A and c(false,' You made it. The whole carriage envies you.')or c(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(b,e)local A=J(12)<=(b.stats[4]or 5)+2;return C.fx(b,A and{fame=3,cash=6,energy=-14}or{stress=10},e)..(A and c(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or c(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(b,e)local Q=au.current;return C.fx(b,{energy=-10,trust=5,craft={Q and Q.craftId or 3,2}},e)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(b,e)local A=J(12)<=(b.stats[5]or 5)+2;return C.fx(b,A and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},e)..(A and c(false,' Even the accounts office laughed.')or c(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local bu={'chess','cards','child','stop','case','song','buffet','talk'}function r.met(G)if r.quiet or a.Runs and a.Runs.quiet or G<3 or D()<r.road or J(100)>55 or not a.person.alive then return end
local g=bu[J(#bu)]if g==r.last then g=bu[J(#bu)]end
if C.push('road_'..g,{c=s.S(a.hero)})then r.last=g;r.road=D()+6;a.screen='scene'end
end
local ct={'job_boss','job_new','job_idea','job_feast'}local function dF()if dp()then return end
local Q=au.current
if Q and not r.cur and D()>=r.work and(Q.weeksWorked or 0)>=2 and J(3)==1 then
local g=ct[J(#ct)]if g~=r.lastw and C.push(g,{f=J(2)==1})then r.lastw=g;r.work=D()+40+J(30)end
end
end
local function bn(R,ax)local k=r.cur
if not k then return end
local aw=s.S(a.hero)if D()==k.e and aw==k.c and ax and not ax.stopReason then ax.stopReason=c(false,'The business trip is over. Time to go home.')end
if D()>k.e+4 then
r.cur=nil
a.log(c(false,'Business trip'),c(false,'You did not come back in time.'))if aw~=k.h then a.Items.onHexEnter(a.hero)end
end
end
local function dt()local k=r.cur
if not k then a.screen=s.S(a.hero)and'place'or'map';return end
local cN=D()>=k.e
a.header(c(false,'Business trip'),s.title(s.Cities()[k.c])..c(false,' · days left ')..ak())a.bold(16,76,c(false,'Done'),100,19)for g=1,k.n do local K=ag(300/k.n);local f=120+(g-1)*K;if g<=k.p then a.ink(f,80,K-5,14)else a.box(f,80,K-5,14)end end
a.bold(424,76,k.p..'/'..k.n,50,19)local d=a.wrap(r.msg or S(aN[k.k][2])..c(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if r.away()then
for W,e in ipairs(bP)do
if(not e[10]or e[10]==k.k)and d<560 then
local cB=k.u[W]a.card(8,d,464,58,not cB and not cN and function()r.act(W)end or nil)a.bold(18,d+6,S(e[1]),440,18)a.text(18,d+31,cB and c(false,'done')or e[2]..c(false,' h · energy -')..e[3]..(e[4]>0 and c(false,' · task +')..e[4]or e[4]<0 and c(false,' · task ')..e[4]or'')..(e[5]>0 and c(false,' · with luck')or''),440,16)
d=d+64
end
end
else a.wrap(c(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),d,444,24);d=d+80 end
local w=r.grade()a.btn(8,622,464,58,c(false,'Go home · ')..({c(false,'failed'),c(false,'so-so'),c(false,'good'),c(false,'brilliant')})[w],function()
if cN or w>=3 then r.back()else a.confirm(c(false,'Go home early?'),c(false,'The job is not done: there will be hardly any bonus.'),r.back,c(false,'Go home'))end
end)a.bottom(a.go('place'))
end
H.reg('trips',{reset=function()r.cur,r.msg,r.next,r.no,r.road,r.work,r.count=nil,nil,21,0,0,14,0 end,week_end=dF,day_step=bn,extra=function()return{c=r.cur,n=r.next,o=r.no,r=r.road,w=r.work,k=r.count}end,
setExtra=function(f)r.msg=nil;r.cur,r.next,r.no,r.road,r.work,r.count=f.c,f.n or D()+21,f.o or 0,f.r or 0,f.w or D()+14,f.k or 0;if r.cur then a.Items.syncHousing()end end,deal_cards=function(bm)local k=r.cur
if k then bm[#bm+1]={c(false,'Business trip, ')..s.title(s.Cities()[k.c])..': '..k.p..'/'..k.n..c(false,', days ')..ak(),a.go('mission')}end
end,screens={mission=dt},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c,ad=a.L,a.roll
local s,aH,aZ,T,cY,C,bS=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local J=C.dice
local function S(z)return c(z[1],z[2])end
local q={own={},before={},life={},seen={},ruin=nil}a.Past=q
local bX,cy
local function D()return a.elapsed or 0 end
local function aJ(u)local k=s.Countries()[u];return k and s.title(k)or'?'end
local function b4(b,V,O)return b.sex==2 and O or V end
local bU={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local at={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function q.world()local aa=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bX and cy==aa then return bX end
local P,aM={},s.Countries()local u=#aM
for g=1,4 do
local d=a.base-84+(g-1)*20+ad(g,901,13)if ad(g,902,100)<=(g==4 and 85 or 72)and u>0 then
local e,m=ad(g,903,u),nil
for Q=0,u-1 do local f=(e+Q+ad(g,904,u))%u+1;if f~=e and(not m or aM[e].adj and aM[e].adj[f])then m=f;if aM[e].adj and aM[e].adj[f]then break end end end
local h=L(a.base-1,d+1+ad(g,905,5))if d<a.base-1 then P[#P+1]={k='war',y=d,e=h,a=e,b=m,w=m and(ad(g,906,2)==1 and e or m)or e,why=ad(g,907,#bU)}end
end
end
for g=1,3 do
if ad(g,911,100)<=80 then local d=a.base-76+(g-1)*25+ad(g,912,18);if d<a.base then P[#P+1]={k='flu',y=d,e=L(a.base-1,d+ad(g,913,2)-1),nm=ad(g,914,#at)}end end
if ad(g,915,100)<=70 then local d=a.base-70+(g-1)*24+ad(g,916,16);if d<a.base then P[#P+1]={k='slump',y=d,e=L(a.base-1,d+1+ad(g,917,3))}end end
end
for k=1,u do
for g=1,2 do if ad(k*10+g,921,100)<=45 then local d=a.base-66+(g-1)*32+ad(k*10+g,922,26);if d<a.base then P[#P+1]={k='hunger',y=d,e=d,a=k}end end end
end
table.sort(P,function(f,d)if f.y==d.y then return f.k<d.k end;return f.y<d.y end)bX,cy=P,aa
return P
end
local function dx(h)return h.y==h.e and tostring(h.y)or h.y..'-'..h.e end
function q.eventText(h)if h.k=='war'then
if not h.b then return c(false,'Civil war, ')..aJ(h.a)end
return c(false,'War: ')..aJ(h.a)..c(false,' against ')..aJ(h.b)..', '..S(bU[h.why or 1])..c(false,'. Winner: ')..aJ(h.w)elseif h.k=='flu'then return S(at[h.nm])..c(false,', an epidemic in every country')
elseif h.k=='slump'then return c(false,'World crisis, the factories stand idle')end
return c(false,'Crop failure and hunger, ')..aJ(h.a)end
local function aw(h,k)return h.k=='war'and(h.a==k or h.b==k)or h.k=='hunger'and h.a==k or h.k=='flu'or h.k=='slump'end
function q.recentWar(k,dK)local aC
for R,al in ipairs({q.world(),q.own})do for R,h in ipairs(al)do if h.k=='war'and aw(h,k)and a.year-h.e<=dK then aC=h end end end
return aC
end
local cm={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local cX={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function q.makeRuin(j)local B=s.Cities()[j]local cl=q.recentWar(B.country,9)local g=cl and'war'or({'quake','fire','flood'})[ad(j,931,3)]q.ruin={cid=j,k=g,y=cl and cl.e or a.base-1,n=B.pop}local aw=#q.before+1;while aw>1 and q.before[aw-1][1]>q.ruin.y do aw=aw-1 end
table.insert(q.before,aw,{q.ruin.y,s.title(B)..': '..S(cm[g])})B.basePop=B.basePop or B.pop
B.live=t(60,ag(B.pop*0.42));B.children,B.seniors=nil,nil
end
function q.ruinText(j)local E=q.ruin
if not E or E.cid~=j or q.ruinLevel(j)<=0 then return nil end
return S(cX[E.k])..', '..E.y,S(cm[E.k])..c(false,' Before that ')..a.num(E.n)..c(false,' people lived here.')end
function q.ruinLevel(j)for R,V in ipairs(bS.mods)do if V.cid==j and V.ruin and V.left>0 then return ag(100*V.left/V.total)end end
return 0
end
local function ds(B,y)local Y=q.ruinLevel(B.id or 0)if Y<=0 or B.ghost then return end
for g,w in pairs(B.services)do
local dg=g==1 and Y<85 or g==10 or g==4 and Y<70 or g==3 and Y<55 or g==16 or Y<25
aH.setOpen(B,g,dg and t(1,w.open-ag(w.open*Y/130))or 0)
end
end
local c_={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local bQ={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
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
}local co={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function q.noDad(aQ)return bQ[aQ]and bQ[aQ].noDad~=nil end
function q.compose(b,j,aQ)local aE,ch,U=aQ=='plain',aQ=='soldier',bQ[aQ]or{}
if U.fam then b.familyTier=U.fam end
if U.only then b.edu=U.only elseif U.edu or b.familyTier==3 then b.edu=t(U.edu or 2,b.edu or 1)end
q.before,b.vet,b.noDad={},nil,nil
local P=q.before
local b7=s.Cities()[b.home]local aM=b7.country
local N=b.birthY
local du=N*13+(b.day or 1)*31+(b.m or 7)*7+b.stats[1]*3+b.stats[4]+(a.hr or 1)%997
local g=0
local function E(u)g=g+1;return ad(du+g*17,940+g%37,u)end
local function M(d,dr,da)P[#P+1]={d,c(dr,da)}end
local K=b4(b,'','а')local function w(V,O)return b4(b,V,O)end
local cC=b.familyTier or 2
local bL=cC==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[E(3)]or cC==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[E(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[E(3)]
bL=U.who or bL
M(N,'Родил'..w('ся','ась')..' в г. '..s.title(b7)..', в семье '..S(bL)..'.','Born in '..s.title(b7)..', the child of '..tostring(bL[2])..'.')local a6,a3,aD,bb=U.orphan~=nil,false,nil,nil
local bf=0
local function bG(z)local p=S(z);if a.ru then p=p:gsub('{a}',K):gsub('{им}',w('им','ей'))end;return p end
if U.child then P[#P+1]={N+U.child[1],bG(U.child[2])}end
if a6 then M(N+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local al={}for R,h in ipairs(q.world())do if aw(h,aM)and h.e>=N and h.y<a.year then al[#al+1]=h end end
local function dm(h)return h.k=='war'and h.b~=nil and h.w~=aM end
local cR=false
local function cQ(d)if cR then return end
cR=true
if(b.edu or 1)>=2 then M(L(d,N+16),'Окончил'..K..' школу.','Finished school.')else M(L(d,N+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function dC(h,av)a3=true
local p,O=t(h.y,N+18),h.e
aD,bb=p,O
local aI=E(5)if b.sex==2 and aI<=2 then aI=3 end
local aF=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[aI]
if b.sex==2 and aI==3 then aF={false,'as a nurse'}end
if(b.edu or 1)>=3 and not U.edu and p<=N+22 and E(100)<=70 then
b.edu=2
M(p,'Учил'..w('ся','ась')..' в колледже, но война не дала закончить: фронт, '..S(aF)..'.','Was at college, but the war cut it short: the front, '..tostring(aF[2])..'.')
else M(p,'Война: '..aJ(h.a)..(h.b and' и '..aJ(h.b)or'')..'. Уш'..w('ёл','ла')..' на фронт, '..S(aF)..'.','War: '..aJ(h.a)..(h.b and' and '..aJ(h.b)or'')..'. Went to the front, '..tostring(aF[2])..'.')end
local bs=t(1,O-p+1)T.gainCraft(b,24,L(46,16+bs*6+(aI==2 and 8 or 0)))
if aI==3 then T.gainCraft(b,12,14)elseif aI==4 then T.gainCraft(b,6,12);T.gainCraft(b,19,12)elseif aI==5 then T.gainCraft(b,17,14)end
b.stats[2]=L(10,b.stats[2]+1)local b_=ch and 60 or E(100)if b_<=28 then
M(L(O,p+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if aE then b.health=84 end
elseif b_<=38 and aE then
M(L(O,p+1),'Контузия под обстрелом. С тех пор плохо спит'..w('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');b.traits.shell=true;b.stress=26
elseif b_<=44 and aE then
M(L(O,p+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');b.traits.lame=true
end
local cV=not dm(h)local bd=E(100)<=24+(aI==2 and 14 or 0)b.vet={y=O,w=cV and 1 or 0,m=bd and 1 or 0}if cV then M(O,'Победа. Вернул'..w('ся','ась')..(bd and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(bd and' with a medal: people greet you first.'or': veterans are respected here.'))
else M(O,'Война проиграна. Вернул'..w('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..w('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for R,h in ipairs(al)do
local av=h.y-N
local cu=h.e-N
if h.k=='war'then
local bI=b.familyTier==3
if cu<16 then
local x=E(100)if bI and(x>40 or not aE)then M(t(N+1,h.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif aE and x<=12 and not a6 then
a6=true;M(t(N,h.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif aE and x<=40 then M(t(N,h.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');b.noDad=true;b.familyTier=t(1,b.familyTier-1)
elseif x<=70 then M(t(N+1,h.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');b.stats[2]=L(10,b.stats[2]+1)else M(t(N+1,h.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not a3 and cu>=18 and av<=42 and b.age>h.e-N-1 then
cQ(h.y)local x=ch and(h.e>=a.year-3 and 1 or 75)or E(100)if U.unfit then M(t(h.y,N+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif x<=(b.sex==2 and 38 or 62)then dC(h,av)elseif bI and x<=88 then M(t(h.y,N+16),'Войну прове'..w('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');T.gainCraft(b,11,14)
elseif bI then M(t(h.y,N+18),'На фронт не попал'..K..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif x<=88 and U.jobs then M(t(h.y,N+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif x<=88 then M(t(h.y,N+16),'Войну проработал'..K..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');T.gainCraft(b,3,16);b.stress=18
else M(t(h.y,N+18),'От призыва скрыл'..w('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');T.gainCraft(b,4,14)end
elseif not a3 and av>17 then M(h.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not a3 and bI then M(t(h.y,N+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not a3 then M(t(h.y,N+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');T.gainCraft(b,3,8)end
elseif h.k=='flu'then
local x=E(100)if av<=15 and aE and x<=26 and not a6 then a6=true;M(t(N+1,h.y),S(at[h.nm])..' унесла родителей. Детский дом, койка у окна.',S(at[h.nm])..' took both parents. An orphanage, a bed by the window.')
elseif x<=50 and aE and x>42 then M(t(N+1,h.y),S(at[h.nm])..': болел'..K..' тяжело, лёгкие остались слабыми.',S(at[h.nm])..': a hard illness that left weak lungs.');b.traits.lungs=true
elseif x<=75 and av>17 then M(t(N+1,h.y),S(at[h.nm])..'. Повязки, пустые улицы, работа через день.',S(at[h.nm])..'. Masks, empty streets, work every other day.')
elseif x<=75 then M(t(N+1,h.y),S(at[h.nm])..'. Полгода без школы и гостей.',S(at[h.nm])..'. Half a year without school or visitors.')elseif av>=16 then M(h.y,S(at[h.nm])..': помогал'..K..' в больнице, носил'..K..' вёдра и письма.',S(at[h.nm])..': helped in the hospital, carrying buckets and letters.');T.gainCraft(b,12,10)end
elseif h.k=='slump'then
if av<=16 and aE and E(100)<=55 then M(t(N+1,h.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');b.familyTier=t(1,b.familyTier-1)elseif av>16 and bf>=1 then bf=bf+1;if bf==2 then M(h.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif av>16 and b.familyTier==3 then bf=1;M(h.y,'Кризис. Отец продал '..(h.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(h.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif av>16 then bf=1;M(h.y,'Кризис. Брал'..w('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');T.gainCraft(b,10,8)end
elseif h.k=='hunger'and E(100)<=70 then
if b.familyTier==3 then M(t(N+1,h.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif b.familyTier==2 then M(t(N+1,h.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else M(t(N+1,h.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if av<=14 and b.familyTier<3 then b.stats[1]=t(2,b.stats[1]-1);b.stats[2]=L(10,b.stats[2]+1)end
end
end
if N+16<a.year then cQ(N+16)end
if ch and not a3 then
aD,bb=a.year-2,a.year-1
M(a.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');T.gainCraft(b,24,24)
elseif b.age>=20 and not a3 and not U.unfit and not a6 and b.sex~=2 and E(100)<=45 then M(N+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');T.gainCraft(b,24,10)end
local bc=N+((b.edu or 1)>=4 and 22 or 19)
if aD and aD<=bc and bb>=N+17 then bc=L(a.year-1,t(bc,bb+2))end
if(b.edu or 1)>=4 then M(bc,'Диплом университета.','A university degree.')elseif b.edu==3 then M(bc,'Окончил'..K..' колледж.','Finished college.')end
if a6 then
b.noKin,b.familyTier=true,1
b.edu=L(b.edu or 1,2)b.stats[2]=L(10,b.stats[2]+1)if E(100)<=45 then M(N+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');T.gainCraft(b,24,6);T.gainCraft(b,3,6)end
b.cash=12+E(14)if b.housing=='relatives'then b.housing,b.homeCid='none',0 end
elseif aE and b.familyTier==1 and b.cash>24 then b.cash=14+E(10)end
local d=b.edu>=3 and bc+1 or N+16
local aj,bE={},a.year-(U.stop or 0)for R,x in ipairs(U.jobs or{})do aj[#aj+1]=x end
if not U.jobs then for R,x in ipairs(c_)do if not(b.familyTier==3 and co[x[1]])and(b.edu or 1)>=x[3]and(x[4]or 0)<=a.year-4 and not(x[5]==1 and b.sex==2 and N<1935)then aj[#aj+1]=x end end end
if b.edu>=3 and not U.jobs then for cE=#aj,1,-1 do if aj[cE][3]<2 and E(3)~=1 then table.remove(aj,cE)end end end
local ai=d
while d<bE-1 and#aj>0 and#P<15 do
if aD and d>=aD and d<=bb then d=bb+1;if d>=bE-1 then break end end
local bH=U.jobs and 1 or E(#aj);for R=1,6 do if not U.jobs and(aj[bH][4]or 0)>d then bH=bH%#aj+1 end end
local x=table.remove(aj,bH);if not U.jobs and(x[4]or 0)>d then break end
local u=L(bE-d,(d==ai and 1 or 2)+E(b.edu>=3 and 11 or 8))if U.jobs and#aj==0 then u=bE-d end
local cw=aD and d<aD and d+u>aD
if cw then u=aD-d;if U.jobs and#aj==0 then aj[1]=x end end
local Y=ah(am(u*4+E(7)-t(0,a.year-d-u)*0.5),4,62)T.gainCraft(b,x[1],Y)
local ak=not U.jobs and not cw and d+u<a.year-1
local br=ak and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..w('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},co[x[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[E(5)]or nil
local bs=u==1 and c(false,'a year')or a.years(u)if U.jobs and x[4]then P[#P+1]={d,bG(x[2])..', '..bs..'.'}else M(d,'Работал'..K..' '..bG(x[2])..', '..bs..'.'..(br and' '..S(br)or''),'Worked '..tostring(x[2][2])..', '..bs..'.'..(br and' '..tostring(br[2])or''))end
b.lastCraft=not ak and x[1]or b.lastCraft
d=d+u+(E(3)==1 and 1 or 0)end
b.weeksExp=t(b.weeksExp or 0,L(10,t(0,b.age-18)))if U.last then P[#P+1]={t(N+17,a.year-U.last[1]),bG(U.last[2])}end
if b.startCid~=b.home and aQ~='refugee'and aQ~='exile'then M(a.year,'Переезд в г. '..s.title(s.Cities()[j])..'.','Moved to '..s.title(s.Cities()[j])..'.')end
local bV={};for W,h in ipairs(P)do bV[h]=W end
table.sort(P,function(e,m)if e[1]==m[1]then return bV[e]<bV[m]end;return e[1]<m[1]end)for W=2,#P do if P[W][1]==N and P[W][2]:find(c(false,'Born'),1,true)then table.insert(P,1,table.remove(P,W))end end
q.add(c(false,'Independent life begins: ')..s.title(s.Cities()[j])..'.',true)end
function q.hero(b)local z=b and b.vet;return z and z.w==1 and(z.m==1 and 14 or 8)or 0 end
function q.vetText(b)local z=b and b.vet
if not z then return nil end
return z.w==1 and(z.m==1 and c(false,'War hero, a medal')or c(false,'Veteran of the winning side'))or c(false,'Veteran of a lost war')end
function q.add(cj,ae)q.life[#q.life+1]={D(),a.year,cj,ae and 1 or nil}
if#q.life>60 then for W=2,#q.life do if not q.life[W][4]then table.remove(q.life,W);return end end;table.remove(q.life,2)end
a.dirty=true
end
function q.standing(dM)local b=a.person
local cn,a_,U,bR=a.EduLaw,a.Politics,a.Biz,a.Jobs
if cn and(cn.prisonDays or 0)>0 then return c(false,'Prisoner')end
if a_ and a_.mayorCid>0 then return c(false,'Mayor of ')..s.title(s.Cities()[a_.mayorCid])end
local ae,u,cz
for R,O in ipairs(U and U.firms or{})do if O.illegal then cz=true else u=(u or 0)+1;if not ae or O.fmt*10+(O.level or 1)>ae.fmt*10+(ae.level or 1)then ae=O end end end
if ae then
local dG=ae.fmt==9 and c(false,'Department store owner')or ae.fmt>=5 and((ae.level or 1)>=3 and c(false,'Plant owner')or c(false,'Factory owner'))or ae.fmt>=3 and c(false,'Workshop owner')or c(false,'Business owner')
return dG..(u>1 and c(false,', firms: ')..u or'')end
if cz then return c(false,'Shadow dealer')end
if bR and bR.current then return bR.current.posTitle or b.jobTitle or''end
if b.traits and b.traits.record and q.freed then return c(false,'Former prisoner')end
return q.vetText(b)or bS.originTitle()end
local function dw()local b=a.person
local b2,Y=0,0
for R,O in ipairs(a.Biz and a.Biz.firms or{})do if not O.illegal then b2=b2+1;Y=t(Y,not a.Biz.retail(O)and(O.level or 1)or 0)end end
local aY=a.Family
local cF=0
for k,z in pairs(b.crafts or{})do if z>=75 then cF=k end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=b2,l=Y,h=#cY.allProps(),e=b.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aY and aY.p and aY.p.st or 0,k=aY and#aY.kids or 0,n=aY and#aY.kin or 0,r=b.cash>=2000 and 1 or 0,w=cF,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function dE(b)local p,F=dw(),q.seen
local bk=a.Family
if F.m then
if p.m~=F.m then
if p.m>0 then q.add(c(false,'Elected mayor of ')..s.title(s.Cities()[p.m])..'.',true);C.push('fate_mayor',{c=p.m})else q.add(c(false,'No longer mayor of ')..s.title(s.Cities()[F.m])..'.',true)end
end
if p.f>F.f and not F.f1 then p.f1=1;q.add(c(false,'A business of my own: became')..(a.ru and b4(b,'','а')or'')..c(false,' an entrepreneur.'),true);C.push('fate_firm',{c=s.S(a.hero)})elseif p.f>F.f then q.add(c(false,'One more business, total: ')..p.f..'.')end
if p.f==0 and F.f>0 then q.add(c(false,'The last business is closed.'),true)end
if p.l>=3 and(F.l or 0)<3 and not F.l3 then p.l3=1;q.add(c(false,'The plant grew to three workshops.'),true);C.push('fate_plant',{c=s.S(a.hero)})end
if p.h>F.h then q.add(p.h==1 and c(false,'Bought a home.')or c(false,'More property: ')..p.h..'.',p.h==1)end
if p.e>F.e then q.add(p.e==4 and c(false,'A university degree.')or p.e==3 and c(false,'Finished college.')or c(false,'A school certificate.'),true)end
if p.j>F.j then q.add(c(false,'Sentenced to prison: ')..a.EduLaw.prisonDays..c(false,' days.'),true)elseif p.j<F.j then q.freed=D();q.add(c(false,'Free again.'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then C.push('fate_free',{c=s.S(a.hero)})end end
if p.s>F.s and bk.p then q.add(p.s==3 and c(false,'Wedding: ')..bk.p.n..'.'or p.s==2 and c(false,'Living together: ')..bk.p.n..'.'or c(false,'In love: ')..bk.p.n..'.',p.s==3)elseif p.s<F.s then q.add(c(false,'On your own again.'),true)end
if p.k>F.k then q.add(c(false,'A child was born: ')..bk.kids[p.k].n..'.',true)end
if p.n<F.n then q.add(c(false,'Someone close has died.'),true)end
if p.r>F.r and not F.r1 then p.r1=1;q.add(c(false,'The first $2000 in hand.'),true);C.push('fate_rich',{c=s.S(a.hero)})end
if p.w>0 and F.w==0 then q.add(c(false,'Master of the trade: ')..T.craftName(p.w)..'.',true)end
if p.v>F.v and not F.v1 then p.v1=1;q.add(c(false,'A senior post: ')..(a.Jobs.current.posTitle or'')..'.',true)end
if p.u>F.u then q.add(c(false,'Promoted in the shadows: ')..a.Under.rankTitle()..'.',true)end
end
for R,g in ipairs({'f1','l3','r1','v1'})do p[g]=p[g]or F[g]end
q.seen=p
end
C.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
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
o={{{false,'Go to the front (two months)'},function(b)return q.serve(b,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function q.serve(b,az)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c(false,'A mayor is not called up.');return false end
local aK,cf,cA=a.Jobs and a.Jobs.current,b.cash,b.rentDebt
if aK then a.Jobs.quit();aK.shiftsDone,aK.owed,cf=0,0,b.cash end
local ar=a.noEvents;a.noEvents=true
local ax=a.Week.newLedger(b)for R=1,az do
b.satiety=t(b.satiety,60);b.energy=t(b.energy,60);b.illness=0;b.health=t(b.health,45)ax.stopReason=nil;b.cash,b.rentDebt=t(b.cash,cf),cA
if a.Week.passNight(ax,'dorm')=='dead'then break end
end
a.noEvents=ar
if not b.alive then return''end
T.gainCraft(b,24,18);b.cash=t(b.cash,cf)+45;b.rentDebt=cA
b.stress=ah((b.stress or 0)+28,0,100)local P,x='',J(100)local bd=J(100)<=25+T.craftLevel(b,24)/4
if x<=5 then b.alive=false;b.health=0;b.deathCause='violence';a.EduLaw.checkDeathBio();return c(false,'You did not come back.')
elseif x<=30 then b.health=t(20,b.health-30);P=c(false,'Wounded: a month in hospital. ')end
if aK and s.S(a.hero)==aK.cid then a.Jobs.current=aK;b.job,b.jobTitle=aK.roleId,aK.posTitle..' · '..(aK.employer or'');P=P..c(false,'Your post was kept for you. ')end
b.vet={y=a.year,w=1,m=bd and 1 or 0,live=1}q.add(c(false,'The front. ')..P,true)return c(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..P..(bd and c(false,'A medal on your chest. ')or'')..c(false,'How the war ends will be decided without you.')
end
function q.warStart(ar)local k=ar.co
local u=#s.Countries()ar.foe=u>1 and(k+J(u-1)-1)%u+1 or nil
ar.y0=a.year
end
function q.warEnd(ar)local bN=J(100)<=55
local h={k='war',y=ar.y0 or a.year,e=a.year,a=ar.co,b=ar.foe,w=(bN or not ar.foe)and ar.co or ar.foe,why=1+(ar.y0 or 0)%#bU}
q.own[#q.own+1]=h
local b=a.person
if b and b.vet and b.vet.live then
b.vet.live=nil;b.vet.w=bN and 1 or 0
q.add(bN and c(false,'The war is won: the town greets you as a hero.')or c(false,'The war is lost. People avoid the subject.'),true)
if bN and s.S(a.hero)then a.Politics.addFame(s.S(a.hero),b.vet.m==1 and 25 or 14)end
end
a.log(c(false,'Peace'),q.eventText(h)..'.')end
local function c8()local b=a.person
a.header(c(false,'Fate'),q.standing())a.tabs({c(false,'My life'),c(false,'Before'),c(false,'The world')})
local an={}if a.filter==1 then for W=#q.life,1,-1 do local h=q.life[W];an[#an+1]={h[2],h[3],h[4]}end
elseif a.filter==2 then for R,h in ipairs(q.before)do an[#an+1]={h[1],h[2]}end
else
for R,dh in ipairs({q.world(),q.own})do for R,h in ipairs(dh)do an[#an+1]={dx(h),q.eventText(h)..'.',aw(h,s.C(a.hero))and h.k~='slump'and h.k~='flu'and 1 or nil}end end
table.sort(an,function(e,m)return tostring(e[1])>tostring(m[1])end)end
if#an==0 then a.wrap(a.filter==2 and c(false,'No old papers have survived about this hero.')or c(false,'Empty so far.'),216,444,26)end
local cd=D()==0 and bS.pending
local e,m=a.pager(cd and 640 or 716,#an,cd and 6 or 7)if cd then a.btn(8,700,464,64,c(false,'Go on: the first day'),a.go('story'))end
for g=e,m do
local d,h=208+(g-e)*71,an[g]local bM=#tostring(h[1])>4
a.bold(16,d+2,tostring(h[1]),bM and 96 or 56,bM and 17 or 20)a.ink(bM and 116 or 78,d+2,h[3]and 6 or 2,60)local f=bM and 130 or 94
a.wrapAt(h[2],f,d,470-f,21,3)end
a.bottom(a.go('hero'))end
local function aT()q.own,q.before,q.life,q.seen,q.ruin,q.freed={},{},{},{},nil,nil end
H.reg('past',{reset=aT,city_mod=ds,day_step=function(b)if b.alive then dE(b)end end,extra=function()return{w=q.own,b=q.before,l=q.life,s=q.seen,r=q.ruin,f=q.freed,v=a.person and a.person.vet}end,setExtra=function(f)aT()
q.own,q.before,q.life,q.seen,q.ruin,q.freed=f.w or{},f.b or{},f.l or{},f.s or{},f.r,f.f
if a.person then a.person.vet=f.v end
if q.ruin and#s.Cities()>0 then aH.refresh()end
end,screens={life=c8},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c=a.L
local s,aZ,T,C,ap=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local J=C.dice
local function S(z)return c(z[1],z[2])end
local i={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=i
local function D()return a.elapsed or 0 end
function a.jailed()return(ap.prisonDays or 0)>0 end
local cW={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: +20 days'}},}C.ext.resp=function(R,z)i.resp=ah(i.resp+z,0,100);return c(false,'Respect ')..(z>0 and'+'or'')..z..'.'end
C.ext.guard=function(R,z)i.guard=ah(i.guard+z,0,100);return c(false,'Guards ')..(z>0 and'+'or'')..z..'.'end
C.ext.days=function(R,z)if not a.jailed()then return end;ap.prisonDays=t(1,ap.prisonDays+z);return(z>0 and c(false,'Term +')or c(false,'Term '))..z..c(false,' days.')end
local function b0(b,e,de,c1)local A=J(100)<=30+b.stats[1]*4+T.craftLevel(b,24)/2
return C.fx(b,A and de or c1,e)..(A and c(false,' You held your ground.')or c(false,' It went badly.'))end
C.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(b,e)return b0(b,e,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(b,e)return b0(b,e,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(b,e)local A=J(12)<=b.stats[4];return C.fx(b,A and{guard=16,resp=8}or{guard=8,mood=4},e)..(A and c(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or c(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(b,e)local A=J(2)==1;return C.fx(b,A and{resp=8,satiety=12}or{satiety=-8,stress=4},e)..(A and c(false,' You won the queen of spades and ate her.')or c(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})C.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(b,e)local A=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return C.fx(b,A and{resp=14,stress=-6}or{resp=2,satiety=-6},e)..(A and c(false,' The pillow came back, and a blanket with it.')or c(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(b,e)local A=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return C.fx(b,A and{resp=16,mood=6}or{mood=2},e)..(A and c(false,' The post is running. She charges cheese.')or c(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(b,e)local A=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if A then i.dig=L(100,i.dig+12)end;return A and c(false,'"Third brick from the left." The brick is indeed loose.')or c(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(b,e)return b0(b,e,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(b,e)local A=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return C.fx(b,A and{health=10,stress=-12}or{guard=-5,stress=3},e)..(A and c(false,' A week by the river. The steamers hooted for you personally.')or c(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(b,e)i.dig=L(100,i.dig+10);return C.fx(b,{mood=4},e)..c(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local bT={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function i.has(j)local B=s.Cities()[j]return B and not B.ghost and(s.Countries()[B.country].cap==j or B.class>=3 and a.roll(j,611,3)==1)or false
end
function i.town(j)if not j or i.has(j)then return j end
local f,d=s.xy(s.cityHex(j));local aC,bW
for g,B in ipairs(s.Cities())do if B.country==s.Cities()[j].country and i.has(g)then local e,m=s.xy(s.cityHex(g));local y=(e-f)^2+(m-d)^2;if not bW or y<bW then aC,bW=g,y end end end
return aC or j
end
function i.enter(az)local j=s.S(a.hero)local bi=az>7 and i.town(j)or j
i.from=nil
if bi and bi~=j then
i.from=j
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=s.cityHex(bi);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();s.updateRoutes()aZ.onArrive(bi);if a.Store.swapActiveTown then a.Store.swapActiveTown(bi)end
a.log(c(false,'Court'),c(false,'Your town has no prison. A barred railway car took you to ')..s.title(s.Cities()[bi])..'.')end
i.act,i.resp,i.guard,i.dig,i.total,i.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,az,0
i.terms,i.asked,i.next=i.terms+1,-99,D()+8+J(4)C.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local a_=a.Politics
if a_ then
for j,O in pairs(a_.fame)do a_.fame[j]=O<0 and O or ag(O*0.45)end
if a.Mayor then a.Mayor.fall(c(false,'The sentence is in force: you are no longer mayor.'))end
end
for R,k in ipairs(aZ.contacts)do k.trust=t(5,ag((k.trust or 14)*0.75))end
if i.terms<=2 then C.push(i.terms==2 and'jail_back'or'jail_first',{})else i.next=D()+3 end
end
function i.parole()local b=a.person
if i.served*2<i.total then return false,c(false,'You may ask after half of the term.')end
if D()-i.asked<14 then return false,c(false,'The board meets every two weeks.')end
return H.tx(function()i.asked=D()local c2=ah(i.guard-10+b.stats[5]*2+ag(T.craftLevel(b,14)/3)-i.terms*8,3,92)if J(100)<=c2 then
ap.prisonDays=1
a.err=c(false,'The board agreed: you are free tomorrow.')else a.err=c(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function i.escape()return H.tx(function()i.e=a.Escape.new();a.screen='escape';return true end)end
function i.escaped(A)local b=a.person
return H.tx(function()i.e=nil
if A then
local ak=ap.prisonDays
ap.prisonDays=0
local j=s.S(a.hero)or 1
ap.openCase(j,c(false,'Escape'),200,L(120,ak+40),10)if a.Past then a.Past.add(c(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=c(false,'You are out. Better cross the border within ten days.')
a.screen=s.S(a.hero)and'place'or'map'else
i.dig=20;i.guard=t(0,i.guard-30)ap.prisonDays=L(160,ap.prisonDays+25);i.total=i.total+25;b.health=t(8,b.health-10)a.err=c(false,'Caught in the yard. Term +25 days.');a.screen='prison'
end
return true
end)end
local function bn(b)if not a.jailed()then
if i.from and i.total>0 then local u=8;b.cash=b.cash+u;a.err=c(false,'You are free. This is ')..s.title(s.city(a.hero))..c(false,'; you were given $8 for the way home.');a.log(c(false,'Prison'),a.err);i.from=nil end
return
end
i.served=i.served+1
local e=i.act
local function bh(u)b.stress=ah((b.stress or 0)+u,0,100)end
if e=='quiet'then bh(-4);if i.served%3==0 then i.guard=L(100,i.guard+1)end
elseif e=='work'then b.cash=b.cash+1;bh(-1);i.guard=L(100,i.guard+1);if i.served%4==0 then T.gainCraft(b,3,1)end
elseif e=='books'then bh(-3);if i.served%3==0 then T.gainCraft(b,i.served%2==0 and 14 or 13,1)end
elseif e=='gym'then bh(-2);T.heal(b,1);if i.served%4==0 then T.gainCraft(b,24,1)end;a.Odds.grow(1,3)elseif e=='gang'then
i.resp=L(100,i.resp+1);if i.served%2==0 then i.guard=t(0,i.guard-1)end
if i.served%5==0 then T.gainCraft(b,24,1)end
elseif e=='dig'then
i.dig=L(100,i.dig+4+ag(b.stats[1]/4));bh(1)if J(100)<=(i.guard<35 and 5 or 3)then
ap.prisonDays=L(160,ap.prisonDays+20);i.total=i.total+20;i.dig,i.guard,i.act=0,t(0,i.guard-25),'quiet'
a.log(c(false,'Prison'),c(false,'The tunnel was found. Term +20 days.'))end
end
if i.resp<12 and J(12)==1 then b.health=t(8,b.health-6);bh(6);a.log(c(false,'Prison'),c(false,'At night they took your blanket and parcel.'))end
if D()>=i.next and ap.prisonDays>2 and not C.q[1]then
i.told=i.told or{}local ak={};for W,x in ipairs(bT)do if not i.told[W]then ak[#ak+1]=W end end
if#ak==0 then i.told={};for W=1,#bT do ak[W]=W end end
local W=ak[J(#ak)];local g=bT[W]
if C.push(g,{})then i.told[W]=1;i.last=g;i.next=D()+7+J(6)end
end
end
local function c7()local b=a.person
if not a.jailed()then a.screen=s.S(a.hero)and'place'or'map';return end
if i.e then a.screen='escape';return end
local y=ap.prisonDays
a.header(c(false,'Prison of ')..s.title(s.city(a.hero)),c(false,'left ')..y..c(false,' days of ')..t(i.total,y+i.served)..(i.terms>1 and c(false,' · sentence number ')..i.terms or''))
a.bar(70,c(false,'Health'),b.health,100)a.bar(102,c(false,'Stress'),b.stress or 0,100)a.bar(134,c(false,'Respect'),i.resp,100)a.bar(166,c(false,'Guards'),i.guard,100)a.bold(16,202,c(false,'How the days are spent'),448,19)
for W,e in ipairs(cW)do
local d=230+(W-1)*60
local cK=i.act==e[1]a.card(8,d,464,55,function()H.tx(function()i.act=e[1]end)end)if cK then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(cK and'● 'or'')..S(e[2])..(e[1]=='dig'and i.dig>0 and' · '..i.dig..'%'or''),440,19)
a.text(20,d+30,S(e[3]),440,16)end
a.btn(8,598,228,56,c(false,'One day'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,y>7 and c(false,'A week')or c(false,'Serve the rest'),function()a.Week.advanceTurn(L(7,y))end)
if i.dig>=100 then a.btn(8,660,228,56,c(false,'Escape!'),function()a.confirm(c(false,'Escape tonight?'),c(false,'If caught, 25 more days. If you get away, this country will be looking for you.'),i.escape,c(false,'Run'))end)
else a.btn(8,660,228,56,c(false,'Ask for parole'),function()local A,V=i.parole();if not A then a.err=V end end)end
a.btn(244,660,228,56,c(false,'Menu'),a.go('menu'))a.text(16,728,c(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,c(false,'and public service for three years.'),448,17)end
local function aT()i.from,i.e=nil,nil;i.act,i.resp,i.guard,i.dig,i.total,i.served,i.terms,i.asked,i.next,i.last='quiet',15,50,0,0,0,0,-99,0,nil end
H.reg('prison',{reset=aT,day_step=bn,extra=function()return{a=i.act,r=i.resp,g=i.guard,d=i.dig,t=i.total,s=i.served,n=i.terms,k=i.asked,x=i.next,l=i.last,f=i.from,e=i.e}end,setExtra=function(f)aT();i.from,i.e=f.f,f.e;i.act,i.resp,i.guard,i.dig,i.total,i.served,i.terms,i.asked,i.next,i.last=f.a or'quiet',f.r or 15,f.g or 50,f.d or 0,f.t or 0,f.s or 0,f.n or 0,f.k or-99,f.x or 0,f.l end,
screens={prison=c7},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c,ad=a.L,a.roll
local s,aH,aZ,T,C,I=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local J=C.dice
local function S(z)return c(z[1],z[2])end
local function D()return a.elapsed or 0 end
local l={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=l
local bl={{'care',{false,'Hospitals'},0.24,{3,22},3,'care'},{'edu',{false,'Schools'},0.20,{1,2},2,nil},
{'safe',{false,'Police and fire'},0.18,{4,11},2,'safe'},{'clean',{false,'Water and streets'},0.16,{16,17,18},2,'clean'},{'road',{false,'Roads'},0.10,nil,1,'road'},{'social',{false,'Benefits and shelters'},0.12,{23},3,nil},
}l.LINES=bl
function l.level(j,aa)local m=l.budget[j];return m and m[aa]or 100 end
local function bZ(B,X)if not X[4]or X[1]=='social'then return true end
for R,g in ipairs(X[4])do local w=B.services[g];if w and w.count>0 then return true end end
return false
end
function l.cost(j,X,Y)local B=s.Cities()[j]if not bZ(B,X)then return 0 end
local aU,u=0,0
for R,g in ipairs(X[4]or{})do if B.services[g]then u=u+1;aU=aU+a.Works.loss(j,g)end end
return am(I.potential(j)*0.92*X[3]*(Y or l.level(j,X[1]))/100*(u>0 and 1-0.8*aU/u or 1))
end
function l.spending(j)local u=0;for R,X in ipairs(bl)do u=u+l.cost(j,X)end;return u+(l.debt>0 and I.mayorCid==j and 24 or 0)end
function l.change(j,aa,y)if I.mayorCid~=j then return false end
local cU=l.level(j,aa)local Y=ah(cU+y,0,150)
if Y==cU then return false end
return H.tx(function()l.budget[j]=l.budget[j]or{}l.budget[j][aa]=Y~=100 and Y or nil
if y<0 then I.changeApproval(j,-2)end
aH.refresh();a.Town.touch()if Y==0 then a.log(c(false,'Mayor'),c(false,'Funding stopped: ')..aa..'.')end
return true
end)end
function l.mood(j)local u,B=0,s.Cities()[j]for R,X in ipairs(bl)do
if bZ(B,X)then u=u+X[5]*(l.level(j,X[1])-100)/100
elseif X[1]=='care'or X[1]=='edu'then u=u-0.5 end
end
return u+a.Works.mood(j)end
local function c3(B,y)
local m=l.budget[B.id or 0]if not m or B.ghost then return end
for R,X in ipairs(bl)do
local Y=m[X[1]]if Y then
local O=X[6]if O then y[O]=ah((y[O]or 5)+am((Y-100)/25*(O=='care'and 0.9 or 0.7)),0,10)end
if Y<50 and X[4]then for R,g in ipairs(X[4])do local w=B.services[g];if w then aH.setOpen(B,g,Y==0 and 0 or math.ceil(w.open/2))end end end
end
end
end
function l.deposit(j)return 50+(s.Cities()[j].class or 1)*35 end
function l.checks(j)local b=a.person
local b5=a.Past and a.Past.hero(b)or 0
local cJ=b5>0 and 35 or 45
local c4=not(b.traits and b.traits.record)or D()-(a.Past and a.Past.freed or 0)>=1095
return{{c(false,'school certificate'),(b.edu or 1)>=2},{c(false,'fame ')..I.getFame(j)..c(false,' of ')..cJ,I.getFame(j)>=cJ},{c(false,'half a year of work')..(b5>0 and c(false,' (not for a war hero)')or''),b5>0 or(b.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c(false,'you live in this town'),b.housing~='none'and b.homeCid==j},{c(false,'no record in the last 3 years'),c4},{c(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(false,'deposit ')..a.dollars(l.deposit(j)),b.cash>=l.deposit(j)},}end
function l.nominate(j)for R,k in ipairs(l.checks(j))do if not k[2]then return false,c(false,'Condition not met: ')..k[1]..'.'end end
if I.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if D()-I.lastRunDay<182 then return false,c(false,'Next election in ')..(182-D()+I.lastRunDay)..c(false,' days')end
return H.tx(function()local b=a.person
b.cash=b.cash-l.deposit(j)I.lastRunDay=D()l.camp={cid=j,day=D()+28,pts=0,deb=D()+12}
a.log(c(false,'Election'),c(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..aH.mayor(s.Cities()[j])..'.')return true
end)end
C.ext.appr=function(R,z)local k=I.mayorCid;if k>0 then I.changeApproval(k,z);return c(false,'Approval ')..(z>0 and'+'or'')..z..'%.'end end
C.ext.treas=function(R,z)local k=I.mayorCid;if k>0 then I.ensureCityGov(k);I.treasury[k]=I.treasury[k]+z;return c(false,'Treasury ')..(z>0 and'+$'or'-$')..math.abs(z)..'.'end end
C.ext.susp=function(R,z)l.susp=ah(l.susp+z,0,100);return z>0 and c(false,'People may find out.')or nil end
C.ext.votes=function(R,z)if l.camp then l.camp.pts=l.camp.pts+z;return c(false,'Votes ')..(z>0 and'+'or'')..z..'.'end end
C.add({debate={t={false,'The debate'},x={false,'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
o={{{false,'Quote the figures'},function(b,e)local A=J(12)<=b.stats[4];return C.fx(b,{votes=A and 8 or-3,stress=5},e)..(A and c(false,' The knitters put down their needles.')or c(false,' At the third figure somebody yawned.'))end},
{{false,'Make a joke'},function(b,e)local A=J(12)<=b.stats[5];return C.fx(b,{votes=A and 9 or-4},e)..(A and c(false,' Even your rival laughed. Then regretted it.')or c(false,' The joke was taken literally.'))end},
{{false,'Dig up his past'},{votes=4,fame=-3,stress=8},{false,'He dug up yours in reply. The hall was pleased with both.'}},{{false,'Speak of the war'},function(b,e)local G=a.Past and a.Past.hero(b)or 0;return C.fx(b,{votes=G>0 and 11 or b.vet and-5 or-6},e)..(G>0 and c(false,' The hall stood up.')or b.vet and c(false,' Nobody wants to hear about a lost war.')or c(false,' They asked where you served. It was awkward.'))end}}},
m_bribe={t={false,'An envelope'},x={false,'A contractor praises the view and forgets an envelope on the desk. Inside are $120 and an estimate for a bridge priced as two.'},
o={{{false,'Take it'},{cash=120,susp=28,treas=-70},{false,'The bridge will be built. One. Probably.'}},{{false,'Return it before witnesses'},{appr=7,stress=4},{false,'The contractor said it was photographs. The witnesses wrote that down.'}},{{false,'Hand it to the treasury'},{treas=120,appr=3,susp=4},{false,'The accountant searched for a name for it. He chose "other".'}}}},
m_nurse={t={false,'White coats'},x={false,'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
o={{{false,'Give $60 from the treasury'},{treas=-60,appr=8},{false,'They left you a flask. The tea was excellent.'}},{{false,'Promise by spring'},{appr=-3,stress=4},{false,'They wrote your promise down. With the date.'}},{{false,'Dismiss the leaders'},{appr=-12,treas=15},{false,'A week later there was nobody to give injections.'}}}},
m_smoke={t={false,'Black snow'},x={false,'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
o={{{false,'Make them fit filters'},{appr=9,treas=-30},{false,'The snow turned white. So did the director.'}},{{false,'Take $80 for the treasury'},{treas=80,appr=-5},{false,'It is now called an "ecology fee".'}},{{false,'Buy everyone soap'},{treas=-12,appr=-1,mood=4},{false,'The soap ran out sooner than the smoke.'}}}},
m_dogs={t={false,'The dog question'},x={false,'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
o={{{false,'Build a shelter · $40'},{treas=-40,appr=6},{false,'The woman who knows them all by name was made director.'}},{{false,'Give them to households'},{appr=4,energy=-8},{false,'You took one yourself. Temporarily. She disagrees.'}},{{false,'Do nothing'},{appr=-4},{false,'The leader of the pack now greets you at the hall as an equal.'}}}},
m_press={t={false,'The journalist'},x={false,'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
o={{{false,'Show him all the bills'},function(b,e)return C.fx(b,l.susp>20 and{appr=-10,susp=12}or{appr=8},e)..(l.susp>20 and c(false,' He found something extra in them.')or c(false,' The article was dull and honest. People believed you.'))end},{{false,'Throw him out'},{appr=-6,stress=4},{false,'The next day the fountain was on the front page.'}},{{false,'Offer him a post'},{susp=8,treas=-15},{false,'He accepted. And began to write noticeably worse.'}}}},
m_evict={t={false,'A house to be pulled down'},x={false,'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
o={{{false,'Bend the street around it'},{treas=-35,appr=8},{false,'The street came out crooked and the prettiest in town.'}},{{false,'Move her somewhere better'},{treas=-20,appr=4},{false,'The geraniums rode in the front seat.'}},{{false,'Pull it down'},{appr=-10,treas=20},{false,'The street is straight. For some reason people walk it fast.'}}}},
m_party={t={false,'A guest from the capital'},x={false,'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
o={{{false,'Take him fishing'},{treas=90,energy=-10,mood=8},{false,'He caught a boot and was happy. The money came on Friday.'}},{{false,'Show him the hospital and the potholes'},{treas=50,appr=6},{false,'He honestly fell into a pothole. It helped.'}},{{false,'A parade and speeches'},{treas=-20,appr=2},{false,'He slept with his eyes open. A man of experience.'}}}},
})local cr={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function l.fall(cG)l.camp=nil
if I.mayorCid<=0 then return end
I.mayorCid=0;I.lastRunDay=D()a.person.jobTitle=nil
I.lastActionMsg=cG
l.susp,l.took,l.terms,l.debt=0,0,0,0
a.log(c(false,'Dismissed'),cG)end
function l.onCase(cx,az)if l.camp then
l.camp=nil
a.log(c(false,'Election'),c(false,'You were struck off the ballot because of the criminal case.'))end
local j=I.mayorCid
if j<=0 then return end
I.changeApproval(j,-25)a.log(c(false,'Scandal'),c(false,'The papers: a case against the mayor, ')..a.lower(cx)..c(false,'. Approval -25%.'))if az>=21 or I.approval[j]<35 then l.fall(c(false,'The council dismissed you pending trial: ')..a.lower(cx)..'.')end
end
function l.reelect(b,j)local R,R,bw=I.ensureCityGov(j)local aU=ah(am(bw*0.82+8-l.susp/4)+J(9)-5,5,92)l.terms=l.terms+1
if l.terms>=3 then l.fall(c(false,'Three terms are the legal limit. The town thanks you.'));return end
if aU>=51 then
I.termWeeksLeft=52
a.log(c(false,'Election'),c(false,'Re-elected with ')..aU..'%.')if a.Past then a.Past.add(c(false,'Re-elected mayor: ')..aU..'%.')end
else l.fall(c(false,'The term is over and the election lost: ')..aU..'%.')end
end
local function bn(b,ax)local k=l.camp
if not k then return end
if D()>=k.deb and not k.done and s.S(a.hero)==k.cid then k.done=1;C.push('debate',{c=k.cid})end
if D()>=k.day then
l.camp=nil
I.campPts=k.pts
if s.S(a.hero)~=k.cid then I.lastActionMsg=c(false,'You were not in town on election day and lost.');a.log(c(false,'Election'),I.lastActionMsg)
else I.runForMayor(k.cid,true)end
I.campPts=nil
if ax then ax.stopReason=I.lastActionMsg end
end
end
function l.week(b,j,ax)local u=l.mood(j)if I.approval[j]>65 then u=u-1 end
if s.S(a.hero)~=j then l.away=l.away+1;if l.away>=2 then u=u-4 end else l.away=0 end
if l.debt>0 then l.debt=t(0,l.debt-21)end
l.susp=t(0,l.susp-1)if l.susp>8 and J(100)<=l.susp/4 then
a.EduLaw.openCase(j,c(false,'Bribery'),120+l.took*2,45,7)if ax then ax.stopReason=c(false,'Auditors found traces of bribes. A trial is set.')end
l.susp=0
return 0
end
if D()>=l.next and s.S(a.hero)==j and I.mayorCid==j then
local g=cr[J(#cr)]if g~=l.last and C.push(g,{c=j})then l.last=g;l.next=D()+12+J(12)end
end
return u
end
local function c9()local j=I.mayorCid
local b=a.person
if j<=0 or s.S(a.hero)~=j then a.screen='politics';return end
local B=s.Cities()[j]local dA,bq,bw=I.ensureCityGov(j)local dq,dy,bF=I.cityBudgetNumbers(j)local function aV(a2)return function()local A,V=a2();if not A then a.err=V or c(false,'Not now.')end end end
a.header(c(false,'Town Hall: ')..s.title(B),c(false,'treasury ')..a.dollars(bq)..(bF>=0 and' +'or' ')..bF..c(false,'/wk · approval ')..bw..'%')a.tabs({c(false,'Budget'),c(false,'Works'),c(false,'Affairs'),c(false,'The town')})
if a.filter==1 then
local d=206
for R,X in ipairs(bl)do
local Y,db=l.level(j,X[1]),bZ(B,X)a.bold(14,d+4,S(X[2]),226,19)if db then
for g=1,6 do local f=14+(g-1)*26;if Y>=g*25 then a.ink(f,d+33,22,12)else a.box(f,d+33,22,12)end end
a.text(176,d+29,Y..'%',64,18)
a.bold(240,d+16,'$'..l.cost(j,X),74,20,true)a.btn(318,d+4,74,48,'-',aV(function()return l.change(j,X[1],-25)end))a.btn(398,d+4,74,48,'+',aV(function()return l.change(j,X[1],25)end))else
a.text(14,d+30,c(false,'none in town, people travel'),296,16)
a.btn(318,d+4,154,48,c(false,'Build'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,c(false,'Tax ')..dA..'%',226,20)a.btn(244,d+4,110,48,'-2%',aV(function()return I.adjustTax(j,-2)end))a.btn(362,d+4,110,48,'+2%',aV(function()return I.adjustTax(j,2)end))
d=d+60
a.text(14,d,c(false,'taxes $')..dq..c(false,' · spending $')..dy..c(false,' · result ')..(bF>=0 and'+'or'')..bF..c(false,' a week'),452,18)local cc=l.mood(j)a.wrap(c(false,'Mood from the budget: ')..(cc==0 and'0'or(cc>0 and'+'or'')..string.format('%.1f',cc))..c(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local al,e,m=a.Town.menu(j,0,7,606)local cS=a.Town.site(j)for x=e,m do
local V=al[x]local p=V[1]local w=type(p)=='number'and(B.services[p]or B.business[p])local bz,bO=0,nil
for R,F in pairs(a.Town.own[j]or{})do if F.k=='m'and F.s==tostring(p)then if F.w then bO=L(bO or 99,F.w)else bz=bz+1 end end end
local cD=p=='park'and bz+((B.class or 1)>=2 and not(a.Works.gone[j]or{})['park:1']and 1 or 0)or t(w and w.open or 0,bz)a.bold(14,d+3,S(V[2]),300,19)a.text(14,d+28,(bO and(c(false,'building, weeks: ')..bO)or(cD>0 and c(false,'have: ')..cD or c(false,'none')))..' · '..S(V[5]),316,16)
local aF=cS and a.Works.plan(j,cS,'build',tostring(p),'city')a.btn(336,d+2,136,48,aF and a.dollars(a.Works.usual(j,aF))or c(false,'no land'),function()if aF then a.Works.tender(aF)else a.err=c(false,'There is no free land left: something must go.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,c(false,'Plan: raze, repair'),function()a.Town.show(j)end)a.btn(244,664,228,56,c(false,'All buildings'),function()a.Town.cid=j;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c(false,'Approval'),bw,100)a.text(16,246,c(false,'Weeks to the election: ')..I.termWeeksLeft..c(false,' · salary $')..I.mayorSalary()..c(false,'/wk · term ')..(l.terms+1)..c(false,' of 3'),448,17)
local d=276
local function m(di,a2)a.btn(8,d,464,54,di,a2);d=d+60 end
m(c(false,'Receive citizens · 3 h · approval +4'),aV(function()if D()-l.meet<7 then return false,c(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()l.meet=D();I.changeApproval(j,4);T.gainCraft(b,16,2);b.stress=L(100,(b.stress or 0)+5);a.err=c(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))m(c(false,'Ask the capital for money · 2 h'),aV(function()if D()-l.grant<90 then return false,c(false,'Once in three months. Wait ')..(90-D()+l.grant)..c(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()l.grant=D()local A=J(100)<=35+ag(T.craftLevel(b,16)/2)+b.stats[5]*2
local u=120+(B.class or 1)*110
if A then I.treasury[j]=bq+u;a.err=c(false,'The capital gave ')..a.dollars(u)..'.'else a.err=c(false,'The capital replied: "Hold on."')end
return true
end)end))m(l.debt>0 and c(false,'Town loan: left ')..a.dollars(l.debt)or c(false,'Take a town loan of $600'),aV(function()if l.debt>0 then return false,c(false,'Repaid at $24 a week.')end
return H.tx(function()l.debt=690;I.treasury[j]=bq+600;a.err=c(false,'The treasury is refilled. Repay $24 a week.');return true end)end))m(c(false,'Take $60 from the treasury for yourself'),function()
a.confirm(c(false,'Dip into the treasury?'),c(false,'The money is yours, but auditors may find the trail. Then a trial, dismissal and up to a month and a half in jail.'),aV(function()
if bq<60 then return false,c(false,'The treasury is empty.')end
return H.tx(function()I.treasury[j]=bq-60;b.cash=b.cash+60;l.took=l.took+60;l.susp=L(100,l.susp+22);a.err=c(false,'Nobody noticed. It seems.');return true end)
end),c(false,'Take'))end)m(c(false,'Resign'),function()a.confirm(c(false,'Resign as mayor?'),c(false,'No election for half a year.'),function()H.tx(function()l.fall(c(false,'You resigned of your own accord.'))end);a.screen='politics'end,c(false,'Resign'))
end)if I.lastActionMsg then d=a.wrap(I.lastActionMsg,d+6,444,22,3)end
a.wrap(c(false,'Below 22% approval or -$300 the council removes you. Two weeks out of town cost votes too.'),t(d+6,660),444,21,3)
else
local y=B.d
local d=212
local function bJ(u,z)a.bold(16,d,u,170,19);for g=1,10 do local f=190+(g-1)*22;if g<=z then a.ink(f,d+4,18,14)else a.box(f,d+4,18,14)end end;a.bold(416,d,tostring(z),50,20,true);d=d+36 end
bJ(c(false,'Health care'),y.care);bJ(c(false,'Cleanliness'),y.clean);bJ(c(false,'Safety'),y.safe);bJ(c(false,'Roads'),y.road)
d=d+6
local function bp(e,m)a.text(16,d,e,270,18);a.bold(280,d,tostring(m),186,19,true);d=d+30 end
bp(c(false,'People'),a.num(y.pop));bp(c(false,'Looking for work'),a.num(y.seek));bp(c(false,'Poor'),a.num(y.poor));bp(c(false,'Firms'),a.num(B.firms))
bp(c(false,'Born and died a year'),a.num(y.births)..' / '..a.num(y.deaths))local E,br=a.Past.ruinText(j)if E then d=a.wrap(c(false,'The town is recovering: ')..E..'.',d+4,444,22,2)end
a.btn(8,648,228,60,c(false,'Town plan'),function()a.Town.show(j)end)
a.btn(244,648,228,60,c(false,'All figures'),function()a.Town.cid=j;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function aT()l.budget,l.camp,l.susp,l.took,l.terms,l.next,l.meet,l.grant,l.debt,l.away,l.last={},nil,0,0,0,0,-99,-99,0,0,nil end
H.reg('mayor',{reset=aT,day_step=bn,city_mod=c3,extra=function()return{b=l.budget,c=l.camp,s=l.susp,t=l.took,n=l.terms,x=l.next,m=l.meet,g=l.grant,d=l.debt,a=l.away,l=l.last}end,setExtra=function(f)aT()l.budget,l.camp,l.susp,l.took,l.terms,l.next,l.meet,l.grant,l.debt,l.away,l.last=f.b or{},f.c,f.s or 0,f.t or 0,f.n or 0,f.x or 0,f.m or-99,f.g or-99,f.d or 0,f.a or 0,f.l
if next(l.budget)and#s.Cities()>0 then aH.refresh()end
end,deal_cards=function(bm)if l.camp then bm[#bm+1]={c(false,'Mayoral election in ')..t(0,l.camp.day-D())..c(false,' days · for you ')..I.pollSupport(l.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=c9},})
end
