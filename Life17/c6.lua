return{function()
local c=L17
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,H,by,bP,ax=a.L,a.Hands,a.Pen,a.Rules,a.Odds
local Q,a3,bi,t=H.G,H.finish,H.act,a.Scene.dice
local aT,bc=a.Gigs,a.EduLaw
local function C(K)return b(K[1],K[2])end
local at={{{'1mt','1mt'},false,52,1,{'1mu','1mu'},{{{'1mv','1mv'},{'1mw','1mw'}},{{'1mx','1mx'},{'1my','1my'}},
{{'1mz','1mz'},{'1m+','1m+'}},{{'1m-','1m-'},{'1n0','1n0'}}},{{'1n1','1n1'},{{'1n2','1n2'},{'1n3','1n3'},{'1n4','1n4'},{'1n5','1n5'}},3,2,{'1n6','1n6'}},
{{'1n7','1n7'},{{'1n8','1n8'},{'1n9','1n9'},{'1nA','1nA'},{'1nB','1nB'}},2,1,{'1nC','1nC'}}},
{{'1nD','1nD'},true,44,2,{'1nE','1nE'},{{{'1nF','1nF'},{'1nG','1nG'}},{{'1nH','1nH'},{'1nI','1nI'}},
{{'1nJ','1nJ'},{'1nK','1nK'}},{{'1nL','1nL'},{'1nM','1nM'}}},{{'1nN','1nN'},{{'1nO','1nO'},{'1nP','1nP'},{'1nQ','1nQ'},{'1nR','1nR'}},2,2,{'1nS','1nS'}},
{{'1nT','1nT'},{{'1nU','1nU'},{'1nV','1nV'},{'1nW','1nW'},{'1nX','1nX'}},2,1,{'1nY','1nY'}}},
{{'1nZ','1nZ'},false,33,4,{'1na','1na'},{{{'1nb','1nb'},{'1nc','1nc'}},{{'1nd','1nd'},{'1ne','1ne'}},
{{'1nf','1nf'},{'1ng','1ng'}},{{'1nh','1nh'},{'1ni','1ni'}}},{{'1nj','1nj'},{{'1nk','1nk'},{'1nl','1nl'},{'1nm','1nm'},{'1nn','1nn'}},2,1,{'1no','1no'}},
{{'1np','1np'},{{'1nq','1nq'},{'1nr','1nr'},{'1ns','1ns'},{'1nt','1nt'}},2,3,{'1nu','1nu'}}},
{{'1nv','1nv'},true,61,2,{'1nw','1nw'},{{{'1nx','1nx'},{'1ny','1ny'}},{{'1nz','1nz'},{'1n+','1n+'}},
{{'1n-','1n-'},{'1o0','1o0'}},{{'1o1','1o1'},{'1o2','1o2'}}},
{{'1o3','1o3'},{{'1o4','1o4'},{'1o5','1o5'},{'1o6','1o6'},{'1o7','1o7'}},3,1,{'1o8','1o8'}},
{{'1o9','1o9'},{{'1oA','1oA'},{'1oB','1oB'},{'1oC','1oC'},{'1oD','1oD'}},2,2,{'1oE','1oE'}}},
{{'1oF','1oF'},false,27,1,{'1oG','1oG'},{{{'1oH','1oH'},{'1oI','1oI'}},{{'1oJ','1oJ'},{'1oK','1oK'}},
{{'1oL','1oL'},{'1oM','1oM'}},{{'1oN','1oN'},{'1oO','1oO'}}},{{'1oP','1oP'},{{'1oQ','1oQ'},{'1oR','1oR'},{'1oS','1oS'},{'1oT','1oT'}},2,3,{'1oU','1oU'}},
{{'1oV','1oV'},{{'1oW','1oW'},{'1oX','1oX'},{'1oY','1oY'},{'1oZ','1oZ'}},2,4,{'1oa','1oa'}}},
{{'1ob','1ob'},true,38,3,{'1oc','1oc'},{{{'1od','1od'},{'1oe','1oe'}},{{'1of','1of'},{'1og','1og'}},
{{'1oh','1oh'},{'1oi','1oi'}},{{'1oj','1oj'},{'1ok','1ok'}}},{{'1ol','1ol'},{{'1om','1om'},{'1on','1on'},{'1oo','1oo'},{'1op','1op'}},2,1,{'1oq','1oq'}},
{{'1or','1or'},{{'1os','1os'},{'1ot','1ot'},{'1ou','1ou'},{'1ov','1ov'}},2,3,{'1ow','1ow'}}},
}for L,n in ipairs(at)do n[8]=table.remove(n,6)end
H.CASES=at
local dm={{'1ox','1ox'},{'1oy','1oy'},{'1oz','1oz'},{'0+Z','0+Z'},{'1o+','1o+'}}
local eW={{'1o-','1o-'},{'1p0','1p0'},{'1p1','1p1'}}
local eE={{'1p2','1p2'},{'1p3','1p3'},{'1p4','1p4'}}
local es={{'1p5','1p5'},{'1p6','1p6'},{'1p7','1p7'}}local eZ={{'1p8','1p8'},{'1p9','1p9'},{'1pA','1pA'}}
local dy={{'1pB','1pB'},{'1pC','1pC'},{'1pD','1pD'}}
local function e7(n,B,be)a.box(8,B,104,118);a.Face.who(10,B+2,1,{name=C(n[1]),fem=n[2],age=n[3]},be)a.bold(122,B+2,C(n[1]),300,21)end
local function dO(j,aE)j.ev={{j.n,1},{j.n,2},{j.n,3},{j.n,4}}if aE>=2 then local k=j.n%#at+1;j.ev[5],j.ev[6]={k,t(4)},{k%#at+1,t(4)}end
for o=#j.ev,2,-1 do local P=t(o);j.ev[o],j.ev[P]=j.ev[P],j.ev[o]end
end
local function d7(j)j.n=t(#at);if H.lastCase==j.n then j.n=j.n%#at+1 end;H.lastCase=j.n end
local function cs(j,a_,f)local x=at[j.n][a_];if f==x[3]and j.lies==a_ then return x[2][f]end;return f==x[3]and x[5]or x[2][f]end
local function fc(j,a_,f,h)local x,n=at[j.n][a_],j.ev[h];return j.lies==a_ and f==x[3]and n and n[1]==j.n and n[2]==x[4]end
local aO={};H.X=aO
function aO.pick(j,f)j.at=j.at~=f and f or nil end
function aO.ev(j,h)j.e=j.e~=h and h or nil end
function aO.press(j)local a_,f=j.side,j.at;if not f then return end
j.pr=j.pr or{};local az=a_*10+f
if j.pr[az]then return end
if(j.left or 0)<=0 then a.err=b(-7374);return end
j.left=j.left-1
local fO=j.lies==a_ and f==at[j.n][a_][3]
j.pr[az]=t(100)<=(fO and 75 or 25)and 2 or 1
end
local function gb(j,a_,f)local K=j.pr and j.pr[a_*10+f];return K and C((K==2 and eZ or es)[(f+j.n)%3+1])end
function aO.show(j)if not j.at or not j.e then a.err=b(-7375);return end
if fc(j,j.side,j.at,j.e)then j.won=j.side;j.msg=b(-7376)..C(at[j.n][j.side][1])..b(-7377);return true end
j.miss=(j.miss or 0)+1;j.msg=C(dy[t(#dy)]);j.at,j.e=nil,nil
end
local function dH(...)return(c.F[16017]or c.cold(16017,function()return at,b,C,a,aO,bi,R,gb,cs end))(...)end
Q.plead={name={'1pL','1pL'},at={438,64}}bP.add('plead',Q.plead.name,{'1pM','1pM'},
{'1pN','1pN'},
{'1pO','1pO'})
function Q.plead.new(j,aE)d7(j);j.lies,j.side,j.lv,j.left,j.max=6,6,aE,2,aE==3 and 2 or 3;dO(j,aE)end
local function f8(j)local ad=j.miss or 0
if j.won then a3(ad==0 and 3 or ad==1 and 2 or 1,j.msg..' '..b(-7385))
else a3(0,b(-7386)..'«'..C(cs(j,6,at[j.n][6][3]))..'» '..b(-7387)..'«'..C(at[j.n][8][at[j.n][6][4]][1])..'».')end
end
function Q.plead.show(j)aO.show(j);if j.won or(j.miss or 0)>=j.max then f8(j)end end
function Q.plead.draw(j)if not j.ev then Q.plead.new(j,j.lv or 1)end
local n,x=at[j.n],at[j.n][6]a.bold(16,72,C(n[1])..': '..C(x[1]),330,19);a.text(340,74,b(-7388)..(j.miss or 0)..'/'..j.max,126,16,true)
a.wrapAt(j.msg or C(n[5]),16,98,448,19,2)dH(j,6,142,630,Q.plead.show)end
Q.judge={name={'1pT','1pT'},at={438,64}}bP.add('judge',Q.judge.name,{'1pU','1pU'},
{'1pV','1pV'},
{'1pW','1pW'})
function Q.judge.new(j,aE)d7(j);j.g=t(100)<=55 and 1 or 0;j.lies=j.g==1 and 7 or 6;j.side,j.lv,j.left,j.max=6,aE,2,3;dO(j,aE)j.cir=t(5);j.cir=j.cir<=2 and-1 or j.cir<=4 and 1 or 0;j.ct=t(3)end
function Q.judge.right(j)return I(1+at[j.n][4]+j.cir,1,at[j.n][4]==4 and 5 or 4)end
function Q.judge.top()local aD=a.Code.law(a.World.C(a.hero));return aD.death and b(-7393)or aD.life and b(-7394)or b(-7395)..a.Code.span(aD.top*365)end
function Q.judge.show(j)if aO.show(j)or(j.miss or 0)>=j.max then j.vote=1 end end
function Q.judge.rule(...)return(c.F[16018]or c.cold(16018,function()return at,dm,Q,b,C,a,a3,w end))(...)end
function Q.judge.draw(...)return(c.F[16019]or c.cold(16019,function()return at,dm,Q,eE,b,eW,C,a,e7,bi,dH end))(...)end
H.ROLE[18],H.ROLE[114],H.ROLE[115],H.ROLE[19]='plead','plead','judge','judge'H.CALL.judge={'1pt','1pt'}
H.CALL.plead={'1pu','1pu'}H.THANKS.judge={'1pv','1pv'}
H.THANKS.plead={'1pw','1pw'}aT.GAME.judge,aT.GAME.plead={'1px','1px'},{'1py','1py'}
aT.JOB[#aT.JOB+1]={'jury',{'1pz','1pz'},{'1p+','1p+'},'judge',180,8,0.7,14}
aT.NAMES.own_case={'1p-','1p-'}function aT.ENDS.own_case(j,eh)local O=bc.legalCase;if not O then return''end
O.speech=({-6,6,16,26})[eh+1]return eh==0 and b(-7424)or b(-7425)
end
function bc.defend()local O=bc.legalCase
if not O or O.speech then return false end
if a.person.energy<20 then a.err=b(-7426);return false end
if not a.Week.spend(120)then return false end
return c.tx(function()a.person.energy=a.person.energy-10;return H.gig('plead',{id='own_case',lv=O.prisonDays>1500 and 3 or O.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()H.lastCase=nil end})
end
do
local a=c.V
local R,J,w,D,I,e6=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,H,by,bP,ax,v=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local Q,a3,bi,t=H.G,H.finish,H.act,v.dice
local q,ah,aT,ay,bc=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local Z,e={},{}a.Army,a.Maim=Z,e
local am={arm={{'1q3','1q3'},{'1q4','1q4'},{{1,2},{3,2}}},
leg={{'1q5','1q5'},{'1q6','1q6'},{{3,2},{2,1}}},eye={{'1q7','1q7'},{'1q8','1q8'},{{6,2}}},
blind={{'1q9','1q9'},{'1qA','1qA'},{{6,4}}},
}e.KIND=am
for f,F in pairs(am)do a.Story.TRAITS[f]={F[1],F[2]}end
function e.has(g,f)local G=g and g.traits;return G and G[f]or nil end
function e.any(g)for f in pairs(am)do if e.has(g,f)then return true end end return false end
function e.give(...)return(c.F[16020]or c.cold(16020,function()return Z,am,b,e,ay,v,C,a,q,I,w,D end))(...)end
local eq={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function e.unfit(g,a8,bE,c2)local ce,c1,dR,dG=e.has(g,'arm'),e.has(g,'leg'),e.has(g,'eye'),e.has(g,'blind')if dG and not(eq[a8]or bE==25 or bE==13 or bE==16 or bE==15)then return b(-7438)end
if dR and(bE==19 or a8==60)then return b(-7439)end
if ce and(a8==14 or a8==15 or a8==72 or a8==50)then return b(-7440)end
if ce==1 and((c2 or 1)>=2 or bE==19 or a8==60)then return b(-7441)end
if c1==1 and(c2 or 1)>=2 then return b(-7442)end
if(ce or c1)and(c2 or 1)>=3 then return b(-7443)end
if(ce or c1 or dR or dG)and a8 and a8>=116 and a8<=118 then return b(-7444)end
end
function e.noWheel(g)return e.has(g,'blind')and b(-7445)or e.has(g,'arm')==1 and b(-7446)or nil end
function e.step(g)return(e.has(g,'leg')==2 and 1.3 or e.has(g,'leg')and 2 or 1)*(e.has(g,'blind')and 1.4 or 1)end
function e.price()return w(12,D((a.Civic.meanWeeklyWage(q.Cities()[q.S(a.hero)or 1])or 20)*1.6))end
function e.aid(f)local g,i=a.person,e.price()
local aY=g.vet and true
if not aY and g.cash<i then a.err=b(-1073)..a.dollars(i)..'.';return false end
if not a.Week.spend(180)then return false end
return c.tx(function()if not aY then g.cash=g.cash-i end
g.traits[f]=2;for L,n in ipairs(am[f][3])do g.stats[n[1]]=J(10,g.stats[n[1]]+1)end
a.Body.msg=f=='arm'and b(-7447)or b(-7448)
return true
end)end
function e.sight()local g,i=a.person,e.price()*2
if g.cash<i then a.err=b(-1073)..a.dollars(i)..'.';return false end
if not a.Week.spend(300)then return false end
return c.tx(function()g.cash=g.cash-i
if t(100)<=(a.year>=1970 and 93 or 75)then g.traits.blind,g.cat=nil,nil;g.stats[6]=J(10,g.stats[6]+3);a.Body.msg=b(-7449);ay.add(b(-7450),true)
else a.Body.msg=b(-7451)end
return true
end)end
function e.rows(g,B)for L,f in ipairs({'arm','leg'})do if e.has(g,f)==1 then
a.btn(8,B,464,52,(f=='arm'and b(-7452)or b(-7453))..(g.vet and b(-7454)or a.dollars(e.price())),function()e.aid(f)end);B=B+58
end end
if e.has(g,'blind')and g.cat and a.year>=1950 then a.btn(8,B,464,52,b(-7455)..a.dollars(e.price()*2),e.sight);B=B+58 end
return B
end
v.later('maimed:big:must pension_first',117,function()return v end)
local function aw(g)if not g.alive then return end
if g.pension then g.cash=g.cash+g.pension;if not g.pen1 then g.pen1=1;v.push('pension_first')end end
if a.noEvents then return end
if ah.age(g)>=60 and not g.traits.blind and a.Body.lot(0.045)then
g.cat=1;e.give(g,'blind',b(-7468))
end
Z.week(g)end
local ex,eu,e4,e5,bN,bg=64,44,16,96,7,8
Q.soldier={name={'1qj','1qj'},at={440,480}}bP.add('soldier',Q.soldier.name,{'1qk','1qk'},
{'1ql','1ql'},
{'1qm','1qm'})
local function bV(y,B)return y+(B-1)*bN end
local function d6(j,y,B)for f,af in ipairs(j.ne)do if af[1]==y and B==1 and af[2]==1 then return f end end end
local function d4(j,y,B)for f,p in ipairs(j.fr)do if p[1]==y and p[2]==B then return f end end end
function Q.soldier.aim(...)return(c.F[16021]or c.cold(16021,function()return bN,bg,I,t,bV,w,J end))(...)end
function Q.soldier.new(j,aE)j.lv,j.m,j.ne,j.fr,j.gr,j.t,j.hit,j.sv,j.low=aE,{},{},{},2,21-aE,0,0,nil
for B=1,bg do for y=1,bN do j.m[bV(y,B)]=B>1 and B<bg and(t(100)<=24 and 1 or t(100)<=13 and 2 or 0)or 0 end end
j.x,j.y=4,bg
local aY={1,2,3,4,5,6,7}for L=1,J(aE+1,3)do local f=t(#aY);j.ne[#j.ne+1]={table.remove(aY,f),1,0}end
for f=1,3 do j.fr[f]={({2,3,6})[f],bg,1}end
Q.soldier.aim(j)end
local function gK(j,a0)j.hit=j.hit+1
j.msg=a0
if j.hit>=3 then a3(0,b(-7473));return true end
end
local eH={{'1qo','1qo'},{'1qp','1qp'}}local function ek(...)return(c.F[16022]or c.cold(16022,function()return Q,eH,b,bN,bg,ax,C,I,t,a3,bV,d4,J,d6,gK end))(...)end
function Q.soldier.tap(...)return(c.F[16023]or c.cold(16023,function()return b,ax,a,e6,t,bV,d4,w,d6,ek end))(...)end
local function fJ(y,B,cP,fo)if fo then a.ink(y-13,B+8,26,4);a.box(y-18,B+4,9,8);a.line(y-4,B-8,y+4,B-8);a.line(y,B-12,y,B-4);return end
local g={y-12,B-2,y-10,B-10,y-4,B-15,y+4,B-15,y+10,B-10,y+12,B-2,y-12,B-2}a.cut(y-12,B-15,24,32)if cP then a.ink(y-10,B-10,21,8);a.ink(y-5,B-14,11,4);a.ink(y-9,B+7,19,9)else a.box(y-9,B+7,19,9)end
a.g:polyline(g);a.box(y-6,B-2,13,9)end
function Q.soldier.draw(...)return(c.F[16024]or c.cold(16024,function()return eu,ex,Q,b,bN,bg,a,e4,e5,bi,a3,R,fJ,bV,D,ek end))(...)end
local b9={{{'1r9','1r9'},0},{{'1rA','1rA'},1},{{'1rB','1rB'},2},{{'1rC','1rC'},1},{{'1rD','1rD'},2}}Q.command={name={'1rE','1rE'},at={440,64}}bP.add('command',Q.command.name,{'1rF','1rF'},
{'1rG','1rG'},
{'1rH','1rH'})
function Q.command.plan(j)local aK,cu
for f,l in ipairs(j.s)do l.hit=nil;local i=l.e-l.u-(l.p>0 and-1 or 0)-b9[l.t][2]*0.5+t(3);if l.e>=2 and(not cu or i>cu)then aK,cu=f,i end end
if aK and(cu>=1 or t(3)>1)then j.s[aK].hit=1 end
if j.lv==3 and t(2)==1 then local f=t(5);if j.s[f].e>=3 then j.s[f].hit=1 end end
for L,n in ipairs(j.s)do n.lo=w(0,n.e-t(3)+1)end
end
local function d9(j,l,fa)local d3=w(0,D((ax.s(4)-5)/3));local bX=b9[l.t][2]local aP,a5=l.e,l.e;if not l.see then aP=l.lo or l.e;a5=aP+2 end
local Y,aj=0,0
for h=aP,a5 do for m=0,2 do for F=0,2 do aj=aj+1
if fa then if h==0 or l.u+m+(l.fire and 1 or 0)+d3>h+(l.hit and 0 or bX)+F then Y=Y+1 end
elseif l.u>0 and h+m<=l.u+bX+(l.dig and 1 or 0)+F+d3 then Y=Y+1 end
end end end
return D(Y*100/aj),aP,a5
end
Q.command.odds=d9
function Q.command.new(j,aE)j.lv,j.s,j.r,j.o,j.d,j.gun,j.lost,j.sel,j.log=aE,{},4,3,1,3,0,3,{}
for f=1,5 do j.s[f]={u=2,e=2+(t(3)==1 and 1 or 0)-(t(4)==1 and 1 or 0),p=0,t=t(5)}end
for L=1,aE do local l=j.s[t(5)];l.e=l.e+1 end
j.er=1+aE
Q.command.plan(j)end
local eP={add=function(j,l)if j.r<1 then return b(-7506)end;if l.u>=6 then return b(-7507)end;j.r=j.r-1;l.u=l.u+1 end,
back=function(j,l)if l.u<1 then return b(-7508)end;j.r=j.r+1;l.u=l.u-1;l.atk=nil end,see=function(j,l)if l.see then return b(-7509)end;l.see=1 end,gun=function(j,l)if j.gun<1 then return b(-7510)end;j.gun=j.gun-1;l.e=w(0,l.e-1);l.fire=1;l.see=1 end,
dig=function(j,l)if l.dig then return b(-7511)end;if l.u<1 then return b(-7508)end;l.dig=1;l.atk=nil end,atk=function(j,l)if l.atk then return b(-7512)end;if l.u<1 then return b(-7508)end;l.atk=1 end,
}function Q.command.order(j,k)if j.o<1 then a.err=b(-7513);return end
local bC=eP[k](j,j.s[j.sel]);if bC then a.err=bC;return end
j.o=j.o-1
end
function Q.command.night(...)return(c.F[17001]or c.cold(17001,function()return Q,b,b9,ax,t,a3,w,J,D end))(...)end
local eY,eL,eK,eX=91,12,250,26
local function fM(...)return(c.F[17002]or c.cold(17002,function()return by end))(...)end
local function fN(G,y,B)local Y=pcall(fM,G,y,B);if not Y and G==5 then for f=0,1 do local m=y-24+f*28;by.shape({m,B+10,m,B-4,m+10,B-12,m+20,B-4,m+20,B+10},3);by.solid(m+7,B+2,6,8)end end end
local function fD(y,B,l,cP)a.cut(y-20,B-13,40,26);a.box(y-20,B-13,40,26);a.box(y-19,B-12,38,24)if cP then a.ink(y-17,B-10,10,20)else a.line(y-18,B-11,y-8,B+11);a.line(y-8,B-11,y-18,B+11);a.line(y-7,B-11,y-7,B+11)end
if#l>2 then a.bold(y-7,B-9,l,28,15,true)else a.bold(y-6,B-11,l,24,18,true)end
end
function Q.command.draw(...)return(c.F[17003]or c.cold(17003,function()return Q,b,b9,eK,eL,by,eX,eY,C,a,bi,I,R,fD,fN,d9 end))(...)end
local bO={[116]={'1rw','1rw'},[117]={'1rx','1rx'},[118]={'1ry','1ry'},[119]={'1rz','1rz'},[120]={'1r+','1r+'}}
function Z.war()local d=q.S(a.hero);for L,ae in ipairs(a.Events.list)do if ae.k=='war'and(ae.co==nil or ae.co==q.C(a.hero)or ae.cid==d)then return ae end end end
function Z.inArmy()local P=a.Jobs.current;return P and P.roleId>=116 and P.roleId<=120 and P.roleId or nil end
function Z.locked()return Z.f~=nil end
local eQ={{{'1r-','1r-'},{'1s0','1s0'},{'1s1','1s1'}},
{{'1s2','1s2'},{'1s3','1s3'},{'1s4','1s4'}},
{{'1s5','1s5'},{'1s6','1s6'},{'1s7','1s7'}},
}function Z.start(...)return(c.F[17004]or c.cold(17004,function()return Z,b,e,a,q,t end))(...)end
local function fX(...)return(c.F[17005]or c.cold(17005,function()return Z,a,w end))(...)end
function Z.fighting()local j=H.cur;return j and not j.stars and j.gig and j.gig.id=='front'end
function Z.battle(...)return(c.F[17006]or c.cold(17006,function()return Z,c,H,ah,a,I,fX end))(...)end
local function fm(g,a0)g.alive=false;g.health=0;g.deathCause='violence';g.deathNote=a0;Z.f=nil;bc.checkDeathBio()end
local du={{'1sB','1sB'},{'1sC','1sC'},{'1sD','1sD'}}aT.NAMES.front={'1sE','1sE'}function aT.ENDS.front(...)return(c.F[17007]or c.cold(17007,function()return Z,ah,b,e,bO,C,a,I,t,fm,w end))(...)end
function Z.home(...)return(c.F[17008]or c.cold(17008,function()return Z,c,ah,am,b,e,du,ay,bO,v,C,a,q,w end))(...)end
function Z.promote(r)local P=a.Jobs.current;local n=a.Jobs.role(r);if not P or not n then return end
local a9=a.Jobs.role(P.roleId);local f=n[6]/a9[6]P.roleId,P.posTitle,P.tier,P.load=r,b(n[4],n[5]),n[3],n[8];P.basePay=D((P.basePay or P.weeklyPay)*f);P.weeklyPay=D(P.weeklyPay*f)
a.person.job,a.person.jobTitle=r,P.posTitle..' · '..(P.employer or'')end
function Z.desert()local p,g=Z.f,a.person;if not p or p.over then return false end
return c.tx(function()local d=p.cid or g.startCid or 1
if p.was and a.Jobs.current then a.Jobs.quit()end
Z.f=nil;a.screen=q.S(a.hero)and'place'or'map'
ay.add(b(-7579),true);g.mil=nil
if ax.hit((ax.sneak(48)))then a.err=b(-7580);a.Politics.addFame(d,-10)
else a.err=b(-7581);bc.openCase(d,b(-7582),60,40,2)end
return true
end)end
local function fs(...)return(c.F[17009]or c.cold(17009,function()return Z,ah,b,du,eQ,by,bO,C,a,q,J end))(...)end
v.later('army_call:big',118,function()return Z,b,v,a,q end)
function Z.week(g)local ae=Z.war()if ae and Z.inArmy()and not Z.f and not ae.served and not v.q[1]and q.S(a.hero)then ae.served=1;v.push('army_call',{})end
end
H.ROLE[116],H.ROLE[117],H.ROLE[118],H.ROLE[119],H.ROLE[120]='seek','seek','truth','truth','truth'
H.CALL.soldier,H.CALL.command={'1sp','1sp'},{'1sq','1sq'}H.THANKS.soldier,H.THANKS.command={'1sr','1sr'},{'1ss','1ss'}
aT.GAME.soldier,aT.GAME.command={'1st','1st'},{'1su','1su'}c.reg('army',{reset=function()Z.f=nil end,week_end=aw,extra=function()return{f=Z.f}end,setExtra=function(y)Z.f=y.f end,screens={front=fs},})
end
do
local a=c.V
local b,v,bK=a.L,a.Scene,a.Days
local t,aR,cX=v.dice,bK.try,v.fx
local function C(K)return b(K[1],K[2])end
local function fR(aG,cj,fH,bC,fd)return function(g,m)if t(100)<=aG then return C(fH)..' '..cX(g,cj,m)end;return C(fd)..' '..cX(g,bC,m)end end
v.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,v,a,t,cX,fR,aR end)for L,f in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bK.STREET[#bK.STREET+1]=f end
local bA=bK.TRADE
bA[16],bA[23],bA[24],bA[25],bA[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bA[14]={'d_case','q_defend'}function bK.fits(f)local F,A=v.mark(f),a.heat(a.hero)return not(F.cold and A>-1 or F.hot and A<22 or F.when and a.year<F.when or f=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local cF=a.Runs.EV
local function av(ad,h)if cF[ad]then cF[ad][#cF[ad]+1]=h end end
for L,ad in ipairs({'lorry','bus','call'})do
av(ad,{{'1vm','1vm'},{{'1vn','1vn'},{t=20,m=3,z=-6},{'1vo','1vo'}},{{'1vp','1vp'},{t=4,l=-6,z=4},{'1vq','1vq'}}})
av(ad,{{'1vr','1vr'},{{'1vs','1vs'},{t=12,m=10},{'1vt','1vt'}},{{'1vu','1vu'},{t=1,z=2},{'1vv','1vv'}}})
av(ad,{{'1vw','1vw'},{{'1vx','1vx'},{t=18,m=10},{'1vy','1vy'}},{{'1vz','1vz'},{m=-4},{'1v+','1v+'}}})
av(ad,{{'1v-','1v-'},{{'1w0','1w0'},{t=8,m=4},{'1w1','1w1'}},{{'1w2','1w2'},{t=2,l=-4},{'1w3','1w3'}}})
end
local W=a.Way.EV
local function bw(ad,h)W[ad][#W[ad]+1]=h end
bw('foot',{{'1w4','1w4'},{{'0iv','0iv'},{m=10,st=-8},{'1w5','1w5'}},{{'1w6','1w6'},{m=6,t=5},{'1w7','1w7'}}})
bw('foot',{{'1w8','1w8'},{{'1w9','1w9'},{t=40,s=35,m=8},{'1wA','1wA'}},{{'1wB','1wB'},{t=90,e=-14,c=4,m=5},{'1wC','1wC'}}})
bw('foot',{{'1wD','1wD'},{{'1wE','1wE'},{m=10,st=-10},{'1wF','1wF'}},{{'1wG','1wG'},{t=10,h=-1},{'1wH','1wH'}}})
bw('foot',{{'1wI','1wI'},{{'1wJ','1wJ'},{t=20,m=5},{'1wK','1wK'}},{{'1wL','1wL'},{m=8},{'1wM','1wM'}}})
bw('wheels',{{'1wN','1wN'},{{'1wO','1wO'},{t=15,m=8},{'1wP','1wP'}},{{'1gt','1gt'},{t=35,k=-1},{'1wQ','1wQ'}}})
bw('wheels',{{'1wR','1wR'},{{'1wS','1wS'},{c=-3,s=30,m=10,t=25},{'1wT','1wT'}},{{'1wU','1wU'},{t=15},{'1wV','1wV'}}})
bw('wheels',{{'1wW','1wW'},{{'1wX','1wX'},{s=25,m=8,t=8},{'1wY','1wY'}},{{'1wZ','1wZ'},{m=10,t=5},{'1wa','1wa'}}})
c.reg('chance',{})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,v=a.L,a.Scene
local q,ah,t=a.World,a.Hero,v.dice
local function u()return a.elapsed or 0 end
local N={last={}}a.Care=N
local bx={{'007','007'},{'008','008'},{'009','009'},{'00A','00A'}}
local function C(K)return b(K[1],K[2])end
local function cx(g,f)return D(f==1 and g.health or f==2 and g.energy or f==3 and g.satiety or g.stress or 0)end
local function bC(g,f)local K=cx(g,f);if f==4 then return K>=70 end;return K<=({35,18,25})[f]end
local function bi(...)return(c.F[17010]or c.cold(17010,function()return c,ah,b,a,I end))(...)end
local function fG(bq,l,gv)return{bq,function()a.open(l,gv or 1)end}end
local function gj(bq)return{bq,function()c.tx(function()a.Week.restDay()end)end}end
local function ed(...)return(c.F[17011]or c.cold(17011,function()return c,N,b,a,q,bi,I,fG,w,u,gj end))(...)end
local function a0(g,f)local L,gm,ci=a.Week.shelterInfo(g)if f==4 then
local i=(g.housing=='own'or g.housing=='relatives')and 8 or g.housing=='rent'and 5 or 2
return b(-7878)..i..b(-7879)..(g.traits and g.traits.shell and b(-7880)or'')
elseif f==3 then return b(-7881)elseif f==2 then return b(-7882)..a.lower(tostring(gm))..(type(ci)=='number'and', +'..ci or'')..b(-7883)end
return b(-7884)end
local function ap()local g=a.person
local f=I(a.filter or 4,1,4)a.header(b(-7885),C(bx[f])..': '..cx(g,f)..b(-5946))a.tabs({C(bx[1]),C(bx[2]),C(bx[3]),C(bx[4])})a.box(8,206,464,18);a.ink(10,208,R(460*I(cx(g,f),0,100)/100),14)
local B=a.wrap(a0(g,f),232,444,22,4)+8
a.bold(16,B,b(-7886),448,19);B=B+27
for L,r in ipairs(ed(f))do if B+48<=700 then a.btn(8,B,464,48,r[1],r[2]);B=B+53 end end
a.bottom(a.go('hero'))end
local function cm()a.screen='care';a.filter=4;ap()end
local function aj(f)return{{'1xF','1xF'},function()a.Scene.after=function()a.open('care',f)end;return b(-7888)end}end
local function fA(f)return function(g)if t(3)>1 then return b(-7889)end
if f==4 then g.mood=I((g.mood or 60)-8,0,100);g.stress=J(100,g.stress+6);return b(-7890)end
if f==1 then g.health=w(8,g.health-4);return b(-7891)end
g.health=w(8,g.health-3);return b(-7892)end end
v.later('care_4 care_3 care_2 care_1',120,function()return v,aj,fA end)local function cQ(g,ag)if not g.alive or a.noEvents or a.Army and a.Army.f or not q.S(a.hero)or a.EduLaw.prisonDays>0 or v.q[1]or a.Way and a.Way.cur then return end
local G=q.city(a.hero);if not G or G.ghost then return end
for L,f in ipairs({1,4,3,2})do
if bC(g,f)and u()-(N.last[f]or-99)>=12 and u()-(N.any or-99)>=4 then
N.last[f],N.any=u(),u();v.push('care_'..f,{})if ag and not ag.stopReason then ag.stopReason=C(bx[f])..': '..cx(g,f)..'.'end
return
end
end
end
N.remedies=ed
c.reg('care',{reset=function()N.last,N.any,N.guest,N.cup,N.walk={},nil,nil,nil,nil end,day_step=cQ,extra=function()return{l=N.last,a=N.any,g=N.guest}end,setExtra=function(y)N.last,N.any,N.guest=y.l or{},y.a,y.g end,screens={care=ap,nerves=cm}})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,ak,aH,v,ai,U,a2,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local function t(i)return v.dice(i)end
local V={}a.Purse=V
local s
local function aW()return{g={},t=0}end
s=aW()V.short=a.money
local cG={care={{{'1xm','1xm'},0.42,2.2},{{'1xn','1xn'},0.30,0.9},{{'1xo','1xo'},0.16},{{'1xp','1xp'},0.12}},
edu={{{'1xq','1xq'},0.62,1.3},{{'1xr','1xr'},0.12,0.6},{{'1xs','1xs'},0.26}},safe={{{'1xt','1xt'},0.48,1.1},{{'1xu','1xu'},0.26,1},{{'1xv','1xv'},0.26}},
clean={{{'1xw','1xw'},0.28,1.1},{{'1xx','1xx'},0.34,0.65},{{'1xy','1xy'},0.38}},road={{{'1xz','1xz'},0.46,0.9},{{'1x+','1x+'},0.54}},
social={{{'1x-','1x-'},0.72,0.25},{{'1y0','1y0'},0.16,0.8},{{'1y1','1y1'},0.12}},}V.STAFF=cG
local function bd(X)for L,bY in ipairs(a2.LINES)do if bY[1]==X then return bY end end end
function V.staff(d,X,f)local h,bb=cG[X][f],a2.cost(d,bd(X))local aa=bb*h[2]if not h[3]then return nil,nil,D(aa)end
local co=w(1,D(ai.flow(d).wage*h[3]))return aa>0 and w(1,D(aa/co))or 0,co,D(aa)end
function V.doctors(d)
local G=q.Cities()[d]if(G.d and G.d.doctors or 0)<=0 then return 0 end
return(V.staff(d,'care',1))end
V.sum=0
local function c9(...)return(c.F[17012]or c.cold(17012,function()return b,V,a,I,R,w,J end))(...)end
function V.noise(gD,i)return I(6+D(120*(i/w(1,gD))^0.7),7,100)end
function V.steal(...)return(c.F[17013]or c.cold(17013,function()return c,b,a2,V,ai,a,R,w,J end))(...)end
function V.term(d,gz)return a.Code.term(d,gz)end
function V.owed()return s.back and s.back[2]or 0 end
function V.clear()s.back=nil end
function V.owe(d,i)if i>0 then s.back={d,i}end end
function V.seize()local M,g=s.back,a.person
if not M then return 0 end
s.back=nil
local i=J(w(0,g.cash),M[2])if i<1 then return 0 end
g.cash=g.cash-i
if q.Cities()[M[1]]then local L,gB=ai.ensureCityGov(M[1]);ai.treasury[M[1]]=gB+i end
a.log(b(-1008),b(-7951)..a.dollars(i)..'.')return i
end
local cH={{{'1yG','1yG'},66,{'1yH','1yH'}},
{{'1yI','1yI'},84,{'1yJ','1yJ'}},{{'1yK','1yK'},78,{'1yL','1yL'}},
}V.WAY=cH
function V.fare(f,d)if f==1 then return(ai.flow(d).wage)*6 elseif f==2 then return w(50,R(a.person.cash/6))end
return 0
end
function V.chance(f)return I(D((a.Odds.sneak(cH[f][2]))-a2.susp*(f==3 and 0.75 or f==1 and 0.35 or 0.2)),5,95)
end
function V.havens(...)return(c.F[17014]or c.cold(17014,function()return q end))(...)end
local function fU(b6)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=q.cityHex(b6);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();q.updateRoutes()aH.onArrive(b6);if a.Store.swapActiveTown then a.Store.swapActiveTown(b6)end
end
function V.flee(...)return(c.F[17015]or c.cold(17015,function()return c,b,_,a2,V,ai,s,a,q,t,R,J,fU,u end))(...)end
v.later('p_hunt',121,function()return b,_,V,s,v,a,t,R,w,J,u end)local eF={0.8,1,1.3,1.7,2,2.5}local function gH(d,i)return 7*math.log(1+i/(2*ai.flow(d).wage))/(eF[q.Cities()[d].class or 1]or 1)end
local bO={{50,{'1yj','1yj'}},{500,{'1yk','1yk'}},{5000,{'1yl','1yl'}}}
function V.given(d)return s.g[d]or 0 end
function V.rank(d,i)local r
for L,n in ipairs(bO)do if(i or V.given(d))>=n[1]*ai.flow(d).wage then r=n end end
return r
end
function V.note(...)return(c.F[17016]or c.cold(17016,function()return b,V,ai,s,C,a,q,w,J,D,gH end))(...)end
local dn={{'town',{'1yD','1yD'},{'1yo','1yo'}},
{'care',{'09d','09d'},{'1yp','1yp'}},{'edu',{'1yq','1yq'},{'1yr','1yr'}},
{'clean',{'1ys','1ys'},{'1yt','1yt'}},{'poor',{'1yu','1yu'},{'1yv','1yv'}},
}V.GIFT=dn
function V.weeks(d,X,i)local bY=bd(X);if not bY then return 0 end
local j=w(1,ai.base(d)*0.92*bY[3]*0.1)return J(104,R(i/j))end
function V.give(...)return(c.F[17017]or c.cold(17017,function()return c,ak,b,a2,V,ai,C,U,a,q,R,w,J,D end))(...)end
function V.go(fT,m)V.mode,V.arg,V.sum,V.way,V.to,V.from=fT,m,0,1,1,a.screen
V.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function c0()local M=V.back or{'politics'};a.screen=M[1];a.filter=M[2]end
local function aR(bU)return function()local Y,ad=bU();if not Y then a.err=ad or b(-2829)end end end
local function aQ(B,m,M,j)a.text(16,B,m,292,18);if M then a.bold(312,B,M,152,19,true)end;if j then a.text(16,B+24,j,448,16)end end
local function cp(i)local l=string.format('%.1f',i):gsub('%.0$','');return b((l:gsub('%.',',')),l)..'%'end
local bm={}function bm.flow(...)return(c.F[17018]or c.cold(17018,function()return b,a2,V,ai,C,U,a,q,w,cp,aQ end))(...)end
function bm.line(...)return(c.F[17019]or c.cold(17019,function()return b,a2,V,ai,cG,C,a,q,bd end))(...)end
function bm.steal(...)return(c.F[17020]or c.cold(17020,function()return b,a2,V,ai,a,w,c9,aR end))(...)end
function bm.gift(...)return(c.F[17021]or c.cold(17021,function()return dn,b,V,C,a,bd,w,c9,aR end))(...)end
function bm.great(d,G)local x,g=V.arg,a.person
if not x or x.e then c0();return end
a.header(a.Great.name(x),b(-3065)..a.dollars(g.cash))local B=a.wrap(b(-8048)..a.dollars(a.Great.total(x.c,x.k))..b(-8049),80,444,25,3)+8
B=c9(B,w(0,g.cash))a.btn(8,B+20,464,64,V.sum>0 and b(-8050)..a.dollars(V.sum)or b(-8036),function()if V.sum<1 then a.err=b(-8037)elseif a.Great.give(x,V.sum)then c0()end
end)end
function bm.flee(...)return(c.F[17022]or c.cold(17022,function()return b,a2,V,C,a,q,cH,I,aR end))(...)end
local function ap(...)return(c.F[17023]or c.cold(17023,function()return V,ai,U,a,q,bm,c0 end))(...)end
local function aw(g)if s.back and not s.hunt and not _.legalCase and not a.jailed()then s.back=nil end
local A=s.hunt
if A and not a.noEvents and not a.jailed()and u()>=A[3]and q.S(a.hero)and q.Cities()[q.S(a.hero)].country~=A[1]then
if v.push('p_hunt',{c=q.S(a.hero),m=a.dollars(A[2]),s=A[2]})then A[3]=u()+45 end
end
end
c.reg('purse',{reset=function()s=aW();V.mode,V.sum,V.up,V.back=nil,0,nil,nil end,week_end=aw,extra=function()return s end,setExtra=function(y)s=aW();for f,K in pairs(y)do s[f]=K end;local af={};for f,K in pairs(s.g or{})do af[tonumber(f)or f]=K end;s.g=af end,
screens={purse=ap},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,_,T,v,ax,ai=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local N={};a.Code=N
local ab,b8=365,99999
N.YEAR,N.EVER=ab,b8
function N.law(...)return(c.F[17024]or c.cold(17024,function()return a end))(...)end
local function cy(i,m,M,j)local ad,f=i%10,i%100;return i..' '..(ad==1 and f~=11 and m or ad>=2 and ad<=4 and(f<12 or f>14)and M or j)end
function N.span(F)if F>=90000 then return b(-8062)end
if F<60 then return F..b(-867)end
local B=R(F/ab);local ad=R((F-B*ab)/30.5)local l=B>0 and(a.ru and cy(B,'год','года','лет')or B..(B==1 and' year'or' years'))or''if ad>0 and B<10 then l=l..(l~=''and' 'or'')..(a.ru and ad..' мес.'or ad..(ad==1 and' month'or' months'))end
return l
end
local am={{{'1UF','1UF'},15*ab,1},{{'0Ko','0Ko'},15*ab,1},{{'1V8','1V8'},6*ab},{{'0Kp','0Kp'},2*ab},{{'1V1','1V1'},300},{{'1UQ','1UQ'},500},{{'1UJ','1UJ'},120},{{'1WK','1WK'},4*ab},
{{'0Ki','0Ki'},300},{{'1z-','1z-'},240},{{'1kI','1kI'},270},{{'0Il','0Il'},300},{{'11O','11O'},60},{{'13S','13S'},150},{{'10V','10V'},2*ab},
{{'1sU','1sU'},2*ab,2},{{'0Ne','0Ne'},60},{{'0P7','0P7'},90},{{'1V-','1V-'},200},{{'1WG','1WG'},ab},
}local function aI(l)for L,f in ipairs(am)do if C(f[1])==l then return f end end end
function N.theft(d,i)local G=q.Cities()[d]local co=w(500,(a.Civic.meanWeeklyWage(G)or 40)*52)return D(1.2*ab*(w(0,i)/co)^0.5)end
function N.term(d,i)return I(N.theft(d,i),45,30*ab)end
function N.grand(d,i)return i>=ai.base(d)*2 end
function N.threat(d,i)local al=N.law(q.Cities()[d].country)if N.grand(d,i)and al.harsh==3 and al.death then return b(-8064)end
local F=N.term(d,i)*al.k*1.25
if al.life and F>al.top*ab then return b(-8065)end
F=J(D(F),al.top*ab)if not a.ru then return N.span(F)end
local B=R(F/ab+0.5)return B>=1 and B..(B%10==1 and B%100~=11 and' года тюрьмы'or' лет тюрьмы')or R(F/30)..' мес. тюрьмы'end
function _.openCase(...)return(c.F[17025]or c.cold(17025,function()return _,T,a,q,R,aI,w,J,u,D end))(...)end
function N.capital(O,al)al=al or N.law(O.country)return al.death and((O.kills or 0)>=2 or al.harsh>=2 and(O.kills or 0)>=1 or O.war==1 and al.harsh>=2 or al.harsh==3 and O.grand==1)or false
end
function N.range(O)local al=N.law(O.country)local F=O.prisonDays*al.k*N.soft(O)local m,M=D(F*0.75),D(F*1.25)local f2=M>al.top*ab or(O.kills or 0)>=1
return J(m,al.top*ab),J(M,al.top*ab),N.capital(O,al)and'death'or f2 and al.life and(M>al.top*ab or(O.kills or 0)>=2 or al.harsh>=2)and'life'or nil
end
function N.soft(O)local f=1
if O.hasLawyer then f=f*(O.star and 0.6 or 0.78)end
if O.speech then f=f*(O.speech>=26 and 0.6 or O.speech>=16 and 0.75 or O.speech>0 and 0.88 or 1.1)end
if O.plea=='guilty'then f=f*0.7 elseif O.plea=='back'then f=f*0.55 end
return f
end
function N.fee(O,b3)return D((35+J(O.prisonDays,25*ab)*0.25)/5)*5*(b3 and 4 or 1)end
local c4=_.mercy
function _.mercy(O)local i,a0=c4(O)local af=O.prisonDays>10*ab and 0.45 or O.prisonDays>2*ab and 0.65 or O.prisonDays>200 and 0.85 or 1
if O.plea then af=0 end
return D((i+(O.star and 10 or 0))*af),a0
end
local function as(ag,l)a.log(b(-1008),l);if ag then ag.stopReason=l end;a.err=l end
local function d_(...)return(c.F[17026]or c.cold(17026,function()return N,_,T,v,a,t,aI,u end))(...)end
N.jail=d_
local function fP(O,al)local i=O.kills or 0;return i>=2 and 50 or i==1 and(al.harsh==3 and 35 or al.harsh==2 and 14)or 0 end
function N.verdict(...)return(c.F[17027]or c.cold(17027,function()return N,b8,b,_,ax,T,a,ab,t,d_,fP,w,J,u,D,as end))(...)end
function _.hearing(g,ag)local O=_.legalCase
if not O or _.prisonDays>0 then return end
if q.C(a.hero)~=O.country then
if not O.absent and u()>=O.dueDay+30 then
O.absent=u();O.prisonDays=D(O.prisonDays*1.15)+7;O.fine=R(O.fine*1.5)if ag then ag.stopReason=b(-8074)end
elseif O.absent and not O.kills and u()>(tonumber(O.absent)or O.dueDay)+N.limit(O)then
_.legalCase=nil
as(ag,b(-8075))
end
return
end
if u()<O.dueDay then return end
if O.prisonDays>60 and not O.asked and not a.noEvents then
O.asked=1
if v.push('law_day',{c=O.cid,m=O.charge})then return end
end
N.verdict(g,ag)end
function N.limit(O)return I(O.prisonDays,3*ab,15*ab)end
v.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,ax,v,a,J end)local function bl(i,l)T.kind,T.kill=nil,nil
T.total=T.served+i;_.prisonDays=w(1,i)a.log(b(-1008),l);a.err=l
end
function N.appeal(...)return(c.F[17028]or c.cold(17028,function()return c,N,b,_,ax,T,a,ab,bl,t,w,u,D end))(...)end
function N.appealFee(b3)return D((60+J(T.total,25*ab)*0.15)/5)*5*(b3 and 4 or 1)end
function N.appealOdds(b3)return I(14+_.countryLaw(T.co).courtIndep*3+(b3 and 22 or 0)+ax.s(4)*2,5,80)end
function N.begOdds()local g,B=a.person,T.served/ab
return I(D(6+B*3+ax.fame(q.S(a.hero))/8+(T.guard-50)/5+(g.vet and 8 or 0)-(T.kills or 0)*8+((g.mood or 50)>60 and 2 or 0)),2,70)
end
function N.beg()if T.beg and u()-T.beg<180 then return false,b(-8106).. 180-(u()-T.beg)..'.'end
return c.tx(function()T.beg=u()if not ax.hit(N.begOdds())then a.err=b(-8107);return true end
if T.kind=='death'then T.kind,T.kill='life',nil;a.err=b(-8108);a.log(b(-1008),a.err)elseif T.kind=='life'then bl(15*ab,b(-8109))
else bl(w(1,R(_.prisonDays/2)),b(-8110))end
return true
end)end
function N.board()if T.kind=='death'then return b8 end
if T.kind=='life'then return N.law(T.co).board*ab end
return D(T.total*(T.total>8*ab and 0.66 or 0.5))end
function N.day(...)return(c.F[17029]or c.cold(17029,function()return b8,b,_,T,v,a,ab,bl,t,w,u,D,as end))(...)end
function N.left()if T.kill then return b(-8115)..w(0,T.kill-u())end
if T.kind=='life'then return b(-8116)..N.span(T.served)end
return b(-8117)..N.span(_.prisonDays)..b(-466)..N.span(w(T.total,_.prisonDays+T.served))
end
local function dF()a.screen=a.jailed()and'prison'or'law'end
local function f7(...)return(c.F[18001]or c.cold(18001,function()return N,b,T,a,dF,u end))(...)end
local function fk(...)return(c.F[18002]or c.cold(18002,function()return N,b,C,a,q,ab,dF,w,J,D end))(...)end
function N.card(...)return(c.F[18003]or c.cold(18003,function()return c,N,b,_,ax,a,u end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(y)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=y.k,y.n,y.c,y.o,y.d,y.x,y.a,y.b,y.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=f7,law_code=fk},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local q,ak,ah,v,bz,bL,aU,aV,ay=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local function aN(d)return q.title(q.Cities()[d])end
local function bJ(g,be,gs)g.mood=I((g.mood or 60)+be,0,100);g.stress=I((g.stress or 0)+gs,0,100)end
local function bG(d,i)if a.Politics then a.Politics.addFame(d,i)end end
local an
local function cM()return{hits={},plan=nil,met={}}end
an=cM()local z={}a.Doom=z
function z.hits()return an.hits end
local function br(dX,Y,r)local bt,n={[dX]=0},{dX};local f=1
while n[f]do local o=n[f];f=f+1
if Y(o)then return o end
if bt[o]<(r or 1)then for F=1,6 do local P=q.near(o,F);if P and not bt[P]then bt[P]=bt[o]+1;n[#n+1]=P end end end
end
end
local am={tsunami={{'1-g','1-g'},{'1-h','1-h'},150,0.55,45,function(A)return br(A,function(o)return q.W(o)==0 end)end},
quake={{'1-i','1-i'},{'1-j','1-j'},130,0.62,40,function(A)return br(A,function(o)return q.T(o)==3 end,2)end},
volcano={{'1-k','1-k'},{'1-l','1-l'},170,0.5,35,function(A)return br(A,function(o)return q.T(o)==3 end)end},
storm={{'1-m','1-m'},{'1-n','1-n'},60,0.85,25,function()return true end},blaze={{'1-o','1-o'},{'1-p','1-p'},100,0.75,30,function(L,G)return G.class>=2 end},
dam={{'1-q','1-q'},{'1-r','1-r'},110,0.7,35,function(A)return br(A,function(o)return q.W(o)and q.W(o)~=0 or q.T(o)==2 end)end},
stone={{'1-s','1-s'},{'1-t','1-t'},80,0.8,20,function(A)return ar(A,771,4)==1 end},
}local eM={'tsunami','quake','volcano','storm','blaze','dam','stone'}z.KIND=am
local function eg(g,i)if g.energy<i+4 then a.err=b(-8184);return false end;g.energy=g.energy-i;return true end
local eO={{{'1-v','1-v'},function(g,ae)
if not eg(g,30)then return false end
local i=1+t(4);bG(ae.cid,14);bJ(g,12,8);ah.gainCraft(g,12,3)if ay then ay.add(b(-8186)..aN(ae.cid)..b(-8187)..i..'.')end
a.err=b(-8188)..i..b(-8189)end},{{'1-+','1-+'},function(g)an.keep=u();bJ(g,-6,4);a.err=b(-8191)end},
{{'200','200'},function(g)g.satiety=w(10,(g.satiety or 50)-15);bJ(g,-8,6);a.err=b(-8193)end},
}for f,F in pairs(am)do bL.KINDS[f]={weeks=4,care=-1,econ=-4,t=F[1],x=F[2],e={'202','202'},o=eO}end
function z.strike(aI,d)local F,G,g=am[aI],q.Cities()[d],a.person
if not F or not G or G.ghost then return false end
local dW=q.S(a.hero)==d and not(a.jailed and a.jailed())for o=#bz.mods,1,-1 do local ad=bz.mods[o];if ad.cid==d and ad.ruin then table.remove(bz.mods,o)end end
an.hits[d]={k=aI,d=u(),y=a.year,n=G.live or G.pop}bz.mods[#bz.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=F[3],total=F[3],ruin=1}G.basePop=G.basePop or G.pop;G.live=w(40,R((G.live or G.pop)*F[4]));G.pop=G.live;G.children,G.seniors=nil,nil
local bH=aU.ownedHome[d];local cl
if bH then bH.cond=w(1,(bH.cond or 5)-3-t(4));bH.tenant=false;cl=b(-8195)end
for L,p in ipairs(a.Biz.firms)do if p.cid==d then p.cond=w(1,p.cond-4);p.stock=R(p.stock/3);p.idle=2;cl=b(-8196)end end
for L,j in ipairs(a.Know.contacts)do if j.cid==d then j.trust=I((j.trust or 20)+(dW and 8 or 0),0,100)end end
bL.spawn(aI,d)a.layerKey=nil
if cl then a.log(b(-8197),aN(d)..': '..cl)end
if dW then
if aU.lease and aU.lease.cid==d and t(2)==1 then aU.lease=nil;aU.syncHousing()end
local gn=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=F[5]-gn then g.health=w(4,g.health-14-t(16));a.Body.hurt(g,({'ribs','arm','leg','head'})[t(4)],C(F[1])..'.')end
if g.alive and t(100)<=2 then a.Body.die('luck',C(F[1])..b(-8198));return true end
if ay then ay.add(C(F[1])..': '..aN(d)..b(-8199),true)end
end
return true
end
function z.text(d)local A=an.hits[d]if not A or ay.ruinLevel(d)<=0 then return nil end
return C(am[A.k][1])..', '..A.y,v.say(am[A.k][2],{c=d})..b(-3637)..a.num(A.n)..b(-3638)
end
local f0=ay.ruinText
function ay.ruinText(d)local m,M=z.text(d);if m then return m,M end;return f0(d)end
v.later('dm_omen:thing dm_come',123,function()return b,an,v,bz,a,q,t,bG,w,J,u,eg,bJ end)local f_=aU.onHexEnter
function aU.onHexEnter(A)f_(A)
local j=q.S(A);local n=j and an.hits[j]if n and ay.ruinLevel(j)>25 and an.met[j]~=n.d and n.d<u()then an.met[j]=n.d;if v.push('dm_come',{c=j})then an.door=true end end
end
function z.door()if an.door then an.door=nil;return v.q[1]~=nil end end
local function fn(g)
local h=an.plan
if h then
if u()<h.d then return end
an.plan=nil
if h.c==q.S(a.hero)and an.warn then an.warn=nil;bG(h.c,15)end
local fg=g.cash
z.strike(h.k,h.c)if g.alive and h.c==q.S(a.hero)and not(an.keep and u()-an.keep<15)then local i=J(R(fg*0.2),150);if i>0 then g.cash=g.cash-i;a.log(b(-8197),b(-8222)..a.dollars(i))end end
return
end
if u()<60 or t(64)>1 or bL.pending then return end
local aj=q.Cities()local d=t(7)==1 and q.S(a.hero)or t(#aj)local G=aj[d]if G.ghost or ay.ruinLevel(d)>0 then return end
local Y={}for L,f in ipairs(eM)do if am[f][6](G.cells[1],G)then Y[#Y+1]=f end end
if#Y==0 then return end
an.plan={k=Y[t(#Y)],c=d,d=u()+7+t(7)}if d==q.S(a.hero)and t(3)>1 then v.push('dm_omen',{c=d})end
end
local Q={list={},next=90}local e={}a.Great=e
local aJ={rail={{'20V','20V'},90,{'20W','20W'},1840},
road={{'20X','20X'},70,{'20Y','20Y'},1900},dam={{'20Z','20Z'},110,{'20a','20a'},1890},
light={{'20b','20b'},40,{'20c','20c'},0},mast={{'20d','20d'},60,{'20e','20e'},1922},air={{'20f','20f'},100,{'20g','20g'},1925},
stat={{'20h','20h'},35,{'20i','20i'},0},park={{'20j','20j'},45,{'20k','20k'},1880},star={{'20l','20l'},55,{'20m','20m'},0},
}local cE={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=aJ
local eC={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for L,x in ipairs(Q.list)do if x.k=='mast'and x.e then return true end end end
local function cf(d,f)for L,x in ipairs(Q.list)do if x.c==d and(not f or x.k==f)then return x end end end
e.of=cf
local function dd(d,f)local A=q.cityHex(d)if f=='rail'or f=='road'then return A end
local ej={};for L,x in ipairs(Q.list)do ej[x.h]=true end
local function aY(o)if q.S(o)or q.W(o)~=nil or ej[o]then return false end;for F=1,6 do local P=q.near(o,F);if P and q.road(o,P)then return false end end;return true end
local en={light=function(o)return br(o,function(P)return q.W(P)==0 end)end,star=function(o)return q.T(o)>=2 end,dam=function(o)return q.T(o)>=2 or br(o,function(P)return q.W(P)end)end,park=function(o)return q.B(o)==1 or q.T(o)==3 end,air=function(o)return q.T(o)==1 end}
return br(A,function(o)return aY(o)and(not en[f]or en[f](o))end,2)end
local function cn(d,f)return q.roadPath(q.cityHex(d),f=='rail'and function(o)local j=q.S(o);return j and j~=d and q.Cities()[j].station end or function(o)local j=q.S(o);return j and j~=d and q.Cities()[j].class>=J(3,q.Cities()[d].class+1)end)end
function e.fits(d,f)local G,x=q.Cities()[d],aJ[f]if G.ghost or a.year<x[4]or cf(d,f)then return false end
if f=='rail'then return not G.station and cn(d,f)~=nil end
if f=='air'then return not G.air and G.class>=2 and dd(d,f)~=nil end
if f=='road'then return cn(d,f)~=nil end
return dd(d,f)~=nil
end
local function aF(x)return aJ[x.k][2]end
function e.start(d,f,fS)local x={k=f,c=d,h=dd(d,f),p=0,y=a.year,me=0,st=0,my=fS or nil}Q.list[#Q.list+1]=x;a.layerKey=nil
a.log(b(-8241),C(aJ[f][1])..': '..aN(d)..b(-8242))
bL.news=C(aJ[f][1])..': '..aN(d)return x
end
local function dE(x)local G=q.Cities()[x.c]if x.k=='rail'then local n=cn(x.c,'rail');if x.r then n=x.r elseif n then x.r=n end;if n then q.layRail(n)end
elseif x.k=='air'then G.air,G.futureAir=true,nil
elseif x.k=='road'and not x.r then x.r=cn(x.c,'road');if x.r then q.paveRoad(x.r,4)end end
end
function e.name(x)return C(aJ[x.k][1])..(x.nm and' «'..x.nm..'»'or'')end
local function a3(x)x.e=a.year;dE(x)if x.me>=25 then x.nm=a.person.name;bG(x.c,25);bJ(a.person,20,-15);if ay then ay.add(b(-8243)..C(aJ[x.k][1])..', '..aN(x.c)..b(-8244))end end
a.log(b(-8241),e.name(x)..', '..aN(x.c)..b(-8245)..C(aJ[x.k][3])..'.')bL.news=e.name(x)..': '..aN(x.c);a.layerKey=nil;ak.refresh()if q.S(a.hero)==x.c then v.push('gw_open',{n=C(aJ[x.k][1]),c=x.c})end
end
local function au(x,i)x.p=x.p+i;if x.p>=aF(x)and not x.e then a3(x)end end
function e.give(x,i)local g=a.person
if g.cash<i then a.err=b(-1071);return false end
return c.tx(function()g.cash=g.cash-i;x.me=x.me+R(i/40);a.Purse.note(x.c,i);a.err=b(-8246);au(x,i/e.point(x.c));return true end)
end
function e.point(d)return a.Politics.big(d,100)end
function e.total(d,f)return aJ[f][2]*e.point(d)end
function e.work(...)return(c.F[18004]or c.cold(18004,function()return c,ah,b,v,C,a,q,aJ,aV,t,u,au,aN end))(...)end
e.COST=600
function e.propose(...)return(c.F[18005]or c.cold(18005,function()return c,Q,b,e,a,bG,au end))(...)end
local function cO()for L,x in ipairs(Q.list)do if x.c==q.S(a.hero)and not x.e then return x end end end
local function gJ(i)return function()local x=cO();if x then au(x,i)end end end
v.later('gw_open gw_find gw_risk gw_song',124,function()return b,v,a,q,t,bG,w,bJ,gJ end)local dz={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dA={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local di={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local e3={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(f,y,B,bu)for L,n in ipairs(dz[f]or di)do bu(y,B,n)end
for L,n in ipairs(dA[f]or dA.crane)do a.ink(y+n[1],B+n[2],n[3],n[4])end
end
function e.busy(o)for L,x in ipairs(Q.list)do if x.h==o then return true end end end
local function f6(y,B,n)for f=1,#n-3,2 do a.line(y+n[f],B+n[f+1],y+n[f+2],B+n[f+3])end end
function e.mark(o,y,B,bu)for L,x in ipairs(Q.list)do if x.h==o then
local l=not x.e and di or dz[x.k]if l then
local dP,dQ=0,0
if x.k=='rail'or x.k=='road'then dP,dQ=-30,12 else a.cut(y-24,B-20,48,38)end
e.sign(not x.e and'crane'or x.k,y+dP,B+dQ,bu)end
end end
local j=q.S(o)if j and ay.ruinLevel(j)>10 then
for L,n in ipairs(e3)do bu(y,B,n)end
a.cut(y+4,B-14,13,15);bu(y,B,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bu(y,B,{6,2,15,-9});bu(y,B,{8,-8,14,2})end
end
function e.note(o)for L,x in ipairs(Q.list)do if x.h==o and not q.S(o)then return e.name(x)..', '..aN(x.c)..'. '..(x.e and b(-8285)..x.e..b(-8286)..C(aJ[x.k][3])or b(-8287)..J(99,R(x.p/aF(x)*100))..'%')..'.'end end
end
local function aw(g)if not a.noEvents and g.alive then fn(g)end
for L,x in ipairs(Q.list)do if not x.e then au(x,(0.5+q.Cities()[x.c].class*0.22)*(ay.ruinLevel(x.c)>30 and 0.3 or 1))end end
if a.noEvents or u()<Q.next then return end
Q.next=u()+420+t(420)
local a6=0;for L,x in ipairs(Q.list)do if not x.e then a6=a6+1 end end
if a6>=3 or#Q.list>=24 then return end
for L=1,12 do
local d=t(5)<=2 and q.S(a.hero)or t(#q.Cities());local f=cE[t(#cE)]if e.fits(d,f)and not(cf(d)and not cf(d).e)then e.start(d,f);return end
end
end
local function fj(G)for L,x in ipairs(Q.list)do if x.c==G.id then
local af=x.e and eC[x.k]or{econ=7}G.econMod=(G.econMod or 0)+af.econ
for L,y in ipairs({'clean','care','safe'})do if af[y]and G.d[y]then G.d[y]=I(G.d[y]+af[y],1,10)end end
end end
end
local function ap(...)return(c.F[18006]or c.cold(18006,function()return Q,b,e,cE,C,a,q,aJ,R,J,aF,u,f6,aN end))(...)end
c.reg('great',{reset=function()an=cM();Q={list={},next=90};e.sel,e.c=nil,nil end,week_end=aw,city_mod=fj,extra=function()return{q=an,g=Q}end,setExtra=function(y)an=cM();for f,K in pairs(y.q or{})do an[f]=K end
Q=y.g or{list={},next=u()+90};Q.list=Q.list or{};e.sel,e.c=nil,nil
if#q.Cities()>0 then for L,x in ipairs(Q.list)do if x.e then dE(x)end end end
end,deal_cards=function(ao)ao[#ao+1]={b(-8310),function()e.sel=nil;a.open('great',1)end}end,screens={great=ap},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,ah,v=a.World,a.Hero,a.Scene
local t=v.dice
local function C(K)return b(K[1],K[2])end
local cA={{'21t','21t'},
{'21u','21u'},{'21v','21v'},
{'21w','21w'},{'21x','21x'},{'21y','21y'},
{'21z','21z'},{'21+','21+'},{'21-','21-'},
{'220','220'},{'221','221'},
{'222','222'},{'223','223'},
{'224','224'},{'225','225'},
{'226','226'},{'227','227'},
{'228','228'},{'229','229'},
{'22A','22A'},{'22B','22B'},{'22C','22C'},
{'22D','22D'},{'22E','22E'},{'22F','22F'},
{'22G','22G'},{'22H','22H'},
{'22I','22I'},{'22J','22J'},{'22K','22K'},
{'22L','22L'},{'22M','22M'},
{'22N','22N'},{'22O','22O'},{'22P','22P'},
{'22Q','22Q'},{'22R','22R'},{'22S','22S'},
{'22T','22T'},{'22U','22U'},{'22V','22V'},
{'22W','22W'},{'22X','22X'},
{'22Y','22Y'},}local ab={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
{1844,'Морзе передал по проводу первую телеграмму между городами.','Morse sent the first telegram between two cities.'},{1846,'Врачи впервые усыпили больного эфиром перед операцией.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'В Лондоне открыли железную дорогу под землёй.','London opened a railway under the ground.'},{1869,'Менделеев разложил элементы по таблице и оставил пустые места. Их заполнят.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Белл запатентовал телефон.','Bell patented the telephone.'},{1879,'Эдисон показал лампу, которая горит ночь напролёт.','Edison showed a lamp that burns all night.'},{1885,'Пастер впервые привил человека от бешенства.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Бенц получил патент на коляску без лошади.','Benz patented a carriage without a horse.'},{1895,'Рентген увидел кости сквозь кожу. Братья Люмьер показали кино.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Вручили первые Нобелевские премии.','The first Nobel Prizes were awarded.'},{1903,'Братья Райт пролетели двенадцать секунд.','The Wright brothers flew for twelve seconds.'},{1911,'Амундсен дошёл до Южного полюса.','Amundsen reached the South Pole.'},
{1912,'«Титаник» не дошёл до Нью-Йорка.','The Titanic never reached New York.'},{1922,'Инсулин спас первого больного диабетом.','Insulin saved the first patient with diabetes.'},{1927,'Линдберг перелетел океан один. Кино заговорило.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Флеминг забыл вымыть посуду и открыл пенициллин.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'Нашли Плутон. Имя предложила школьница.','Pluto was found. A schoolgirl suggested the name.'},{1937,'Открыли мост Золотые Ворота. Работавших на нём спасала сетка.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'В Венгрии запатентовали шариковую ручку.','The ballpoint pen was patented in Hungary.'},{1947,'Изобрели транзистор. Он меньше спички.','The transistor was invented. It is smaller than a match.'},{1953,'Люди поднялись на Эверест и прочли, как свёрнута молекула жизни.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'Первый спутник пищит над головой. Его слышно по радио.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Гагарин облетел Землю за 108 минут.','Gagarin went round the Earth in 108 minutes.'},{1967,'В Кейптауне впервые пересадили сердце.','The first heart transplant was done in Cape Town.'},
{1969,'Человек наступил на Луну. Следы останутся на миллионы лет.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'По сети отправили первое электронное письмо. Текст его забыли.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Сделали первый звонок с мобильного телефона. Позвонили конкуренту.','The first mobile phone call was made. It was to a rival.'},{1980,'Оспы на Земле больше нет: объявили врачи всего мира.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'Комета Галлея вернулась, как обещала.','Halley\'s comet came back as promised.'},{1989,'Стена в Берлине пала за одну ночь.','The wall in Berlin fell in one night.'},{1990,'На орбиту вывели телескоп «Хаббл». Он близорук, ему сделают очки.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'Открыли первый сайт. На нём написано, что такое сайт.','The first website opened. It explains what a website is.'},{1997,'Компьютер обыграл чемпиона мира по шахматам.','A computer beat the world chess champion.'},{2001,'Начала работу энциклопедия, которую пишут все.','An encyclopedia that everybody writes has started.'},
{2004,'Два марсохода рассчитаны на девяносто дней. Один проработает четырнадцать лет.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'Нашли частицу, которую искали почти полвека.','A particle sought for almost half a century was found.'},
{2015,'Гравитационные волны впервые услышали: две чёрные дыры столкнулись миллиард лет назад.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'Показали первый снимок чёрной дыры. Похоже на бублик.','The first picture of a black hole was shown. It looks like a bagel.'},
}local E={n=0}local e={}a.Facts=e
local function fZ(...)return(c.F[18007]or c.cold(18007,function()return b,a,q,t end))(...)end
function e.take()E.n=E.n%#cA+1;return E.n%4==0 and fZ()or C(cA[(E.n*17+(a.seed or 1))%#cA+1])end
function e.line()local x=R((a.elapsed or 0)/7);if E.w~=x or not E.s then E.w,E.s=x,e.take()end;return E.s end
local s={{{'22k','22k'},{'22l','22l'},true,
{{'22m','22m'},{mood=8,fame=1},{'22n','22n'}},{{'22o','22o'},{cash=-2,mood=4},{'22p','22p'}}},
{{'22q','22q'},{'22r','22r'},nil,
{{'22s','22s'},{mood=8,fame=2},{'22t','22t'}},{{'22u','22u'},{mood=2,stress=3},{'22v','22v'}}},
{{'22w','22w'},{'22x','22x'},nil,
{{'22y','22y'},{cash=-1,mood=12},{'22z','22z'}},{{'22+','22+'},{stress=-2},{'22-','22-'}}},
{{'230','230'},{'231','231'},nil,{{'232','232'},{mood=12,energy=-10,stress=-8},{'233','233'}},{{'234','234'},function(g)if t(3)==1 then g.cash=g.cash+22;return b(-8389)end;g.energy=w(0,g.energy-14);return b(-8390)end}},
{{'237','237'},{'238','238'},nil,
{{'239','239'},{mood=7,stress=-6},{'23A','23A'}},{{'23B','23B'},{cash=-2,mood=3},{'23C','23C'}}},
{{'23D','23D'},{'23E','23E'},nil,{{'23F','23F'},function(g)if g.cash<2 then a.err=b(-8400);return false end;g.cash=g.cash-2;local r=t(10);if r==1 then g.cash=g.cash+45;return b(-8401)elseif r<5 then g.rations=(g.rations or 0)+3;return b(-8402)end;return b(-8403)end},{{'23K','23K'},{mood=5},{'23L','23L'}}},
{{'23M','23M'},{'23N','23N'},nil,
{{'23O','23O'},{mood=10,energy=-6},{'23P','23P'}},{{'23Q','23Q'},{energy=12,stress=-10},{'23R','23R'}}},
{{'23S','23S'},{'23T','23T'},nil,{{'23U','23U'},{energy=15},{'23V','23V'}},{{'23W','23W'},{mood=12,stress=-6},{'23X','23X'}}},
{{'23Y','23Y'},{'23Z','23Z'},nil,{{'23a','23a'},{mood=9,fame=1},{'23b','23b'}},{{'23c','23c'},{stress=-1},{'23d','23d'}}},
{{'23e','23e'},{'23f','23f'},nil,
{{'0yf','0yf'},function(g)if t(12)<=g.stats[4]then g.mood=I((g.mood or 60)+12,0,100);return b(-8426)end;g.mood=I((g.mood or 60)+5,0,100);return b(-8427)end},{{'23i','23i'},{mood=6},{'23j','23j'}}},
{{'23k','23k'},{'23l','23l'},nil,{{'23m','23m'},{mood=5,fame=2},{'23n','23n'}},{{'23o','23o'},{cash=11,stress=2},{'23p','23p'}}},
{{'23q','23q'},{'23r','23r'},'winter',{{'1hE','1hE'},{mood=10},{'23s','23s'}},{{'23t','23t'},{mood=6,health=1},{'23u','23u'}}},
{{'23v','23v'},{'23w','23w'},'august',{{'23x','23x'},function(g)local i=t(12);g.cash=g.cash+i;return b(-8444)..a.dollars(i)..'.'end},{{'23z','23z'},{stress=-20,mood=8},{'23+','23+'}}},
}for f,F in ipairs(s)do v.add({['fc_'..f]={thing=true,t=F[1],x=F[2],o={F[4],F[5]}}})end
local function aw(g)if not g.alive then return end
if a.noEvents or v.q[1]or not q.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(E.next or 20)or a.Trip and a.Trip.away()then return end
E.next=(a.elapsed or 0)+28+t(30)E.seen=E.seen or{}for L=1,8 do
local f=t(#s);local x=s[f][3];local ad=a.current()if not E.seen[f]and(x~='winter'or(ad==12 or ad<=2)and a.heat(a.hero)<=2)and(x~='august'or ad==8)then
local i=0;E.seen[f]=true;for L in pairs(E.seen)do i=i+1 end;if i>=#s-2 then E.seen={[f]=true}end
v.push('fc_'..f,{n=x==true and e.take()or nil});return
end
end
end
local function cQ()if E.y==a.year then return end
if not E.y then E.y=a.year;return end
if a.current()<3 then return end
E.y=a.year
for L,B in ipairs(ab)do if B[1]==a.year then a.log(b(-8447),b(B[2],B[3]));if a.Events then a.Events.news=b(B[2],B[3])end end end
end
c.reg('facts',{reset=function()E={n=0}end,week_end=aw,day_step=cQ,extra=function()return E end,setExtra=function(y)E=y or{};E.n=E.n or 0 end})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local q,ak,ah,v,aV=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local s
local function aW()return{own={},ipo={}}end
s=aW()local e={}a.Stock=e
function e.get()return s end
local er={{'240','240'},{'241','241'},{'242','242'},{'243','243'},{'244','244'},{'245','245'},{'246','246'},{'247','247'},{'248','248'},{'249','249'},{'24A','24A'},{'24B','24B'}}
local dv={{'24C','24C'},{'24D','24D'},{'24E','24E'},{'24F','24F'},{'24G','24G'},{'24H','24H'},{'24I','24I'},{'24J','24J'}}local function dJ(i)return'$'..R(i/100)..'.'..string.format('%02d',i%100)end
function e.name(m)
if m.k=='co'then return'«'..C(er[m.b])..'»'end
if m.k=='fx'then return C(dv[(m.c-1)%#dv+1])..' · '..q.title(q.Countries()[m.c])end
return m.k=='bond'and b(-8468)or m.k=='fund'and b(-8469)or b(-8470)
end
local function dC(m)if m.k=='co'then return q.product(q.Cities()[m.c],m.u)..', '..q.title(q.Cities()[m.c])end
return m.k=='fx'and b(-8471)or m.k=='bond'and b(-8472)or m.k=='fund'and b(-8473)or b(-8474)
end
local function cT()if not s.a then
s.a={{k='bond',p=2500,v=2500,h={2500}}}local bt,i={},#q.Cities()for n=1,i do local j=(ar(n,901,i)+n*7)%i+1;local G=q.Cities()[j]if#s.a<11 and not bt[j]and not G.ghost and G.items and G.items[1]then
bt[j]=true;local K=800+ar(j,902,40)*100
s.a[#s.a+1]={k='co',c=j,u=1,b=#s.a,p=D(K*(70+ar(j,903,70))/100),v=K,h={}}end end
if#s.a>4 then s.a[4].x=u()+250+t(300)end
end
local function cY(f)for L,m in ipairs(s.a)do if m.k==f then return true end end end
local function av(f,j,K)s.a[#s.a+1]={k=f,c=j,p=K,v=K,h={}}end
if a.year>=1971 and not cY('fx')then for j=1,J(6,#q.Countries())do av('fx',j,40+ar(j,905,30)*12)end end
if a.year>=1976 and not cY('fund')then av('fund',nil,5000)end
if a.year>=2010 and not cY('coin')then av('coin',nil,900)end
end
function e.fee()local G=q.city(a.hero)
if a.year>=1998 then return 3 elseif G and not G.ghost and G.class>=3 then return 10 elseif a.year>=1905 and G and not G.ghost then return 25 end end
local eD={{'24R','24R'},{'24S','24S'},{'24T','24T'},{'24U','24U'}}
local ep={{'24V','24V'},{'24W','24W'},{'24X','24X'},{'24Y','24Y'}}
local function gr(g)cT()local dL=t(420)==1
local aa,bD=0,0
for L,m in ipairs(s.a)do
local a9=m.p
if m.k=='co'then
local G=q.Cities()[m.c];local az=ak.econState(G).id
m.v=w(60,D(m.v*(10000+({boom=m.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[az]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[m.c]and u()-a.Doom.hits()[m.c].d<7 then m.v=D(m.v*0.5);m.p=D(m.p*0.6)end
if t(60)==1 then local df=t(2)==1;m.v=D(m.v*(df and 1.2 or 0.8));m.p=D(m.p*(df and 1.1 or 0.88));s.news={d=u(),s=e.name(m)..': '..C((df and eD or ep)[t(4)])}end
if m.x then m.p=D(m.p*1.008)+1
if u()>m.x then m.p,m.v,m.x,m.dead=4,60,nil,true;s.news={d=u(),s=e.name(m)..b(-8483)}end
else m.p=m.p+D((m.v-m.p)*0.05)end
m.p=w(4,D(m.p*(970+t(59))/1000));aa=aa+m.p;bD=bD+1
elseif m.k=='fx'then m.v=I(D(m.v*(995+t(9))/1000),10,4000);if t(220)==1 then m.v=D(m.v*0.6);s.news={d=u(),s=e.name(m)..b(-8484)}end;m.p=w(5,m.p+D((m.v-m.p)*0.3)+t(5)-3)
elseif m.k=='coin'then m.p=I(D(m.p*(860+t(287))/1000),20,900000)end
if dL and m.k~='bond'and m.k~='fx'then m.p=w(4,D(m.p*0.62))end
m.h[#m.h+1]=a9;if#m.h>24 then table.remove(m.h,1)end
end
for L,m in ipairs(s.a)do if m.k=='fund'and bD>0 then local ad=aa/bD;if s.mean then m.p=w(50,D(m.p*I(ad/s.mean,0.5,1.5)))end end end
s.mean=bD>0 and D(aa/bD)or nil
if dL then s.news={d=u(),s=b(-8485)}end
if s.news and s.news.d==u()and next(s.own)then a.log(b(-8486),s.news.s)end
s.q=(s.q or 0)+1
if s.q>=13 then s.q=0;local aM=0
for o,k in pairs(s.own)do local m=s.a[o];if m and k.n>0 then if m.k=='bond'then aM=aM+k.n*25 elseif m.k=='co'and not m.dead and not m.x then aM=aM+k.n*m.v*0.009 elseif m.k=='fund'then aM=aM+k.n*m.p*0.007 end end end
aM=D(aM/100);if aM>0 then g.cash=g.cash+aM;a.log(b(-8486),b(-8487)..a.dollars(aM)..'.')end
end
end
function e.buy(...)return(c.F[18008]or c.cold(18008,function()return c,ah,b,e,s,a,t,R,J end))(...)end
function e.sell(...)return(c.F[18009]or c.cold(18009,function()return c,b,e,s,a,R,w,D end))(...)end
function e.look(o)local m,g=s.a[o],a.person
if q.S(a.hero)~=m.c then a.err=b(-8495)..q.title(q.Cities()[m.c])..'.';return false end
if not aV.spend(120)then return false end
return c.tx(function()m.s=u();m.r=m.x and 0 or D(m.v*100/m.p);g.energy=w(0,g.energy-8);return true end)
end
function e.seen(m)if not m.s or u()-m.s>120 then return b(-8496)end
if m.r==0 then return b(-8497)end
return m.r>=115 and b(-8498)or m.r<=87 and b(-8499)
or b(-8500)end
function e.expose(o)local m,g=s.a[o],a.person
if not(m.x and m.s and u()-m.s<=120)then return false end
return c.tx(function()m.p,m.v,m.x,m.dead=4,60,nil,true;g.cash=g.cash+60;a.Politics.addFame(q.S(a.hero)or m.c,10);a.err=b(-8501);if a.Past then a.Past.add(b(-8502)..e.name(m)..'.')end;return true end)
end
function e.worth(p)return w(0,a.Biz.liquidationValue(p))+w(0,D((s.avg and s.avg[p.id]or p.lastProfit or 0)*45))end
function e.issue(...)return(c.F[18010]or c.cold(18010,function()return c,b,e,s,a,D end))(...)end
function e.buyback(p)local n,g=s.ipo[p.id],a.person;local j=D(e.worth(p)*n.s/100*1.1)if g.cash<j then a.err=b(-1073)..a.dollars(j)..'.';return false end
return c.tx(function()g.cash=g.cash-j;s.ipo[p.id]=nil;return true end)end
local gk=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dZ)local p=a.Biz.firms[dZ];local n=p and s.ipo[p.id];local x=n and a.Biz.liquidationValue(p)local Y,aM=gk(dZ)if Y and n then a.person.cash=w(0,a.person.cash-D(x*n.s/100));s.ipo[p.id]=nil end
return Y,aM
end
local function fK(g,ag)s.avg=s.avg or{}for f=#a.Biz.firms,1,-1 do local p=a.Biz.firms[f]s.avg[p.id]=D((s.avg[p.id]or p.lastProfit or 0)*0.85+(p.lastProfit or 0)*0.15)local n=s.ipo[p.id]if n then
local cg=D(w(0,p.lastProfit or 0)*n.s/100);local m=J(cg,w(0,p.cash));p.cash=p.cash-m;g.cash=w(0,g.cash-(cg-m))
n.m=I(n.m+((p.lastProfit or 0)>0 and 1 or-3),0,100)if n.s>50 and n.m<15 then
local l=p.name..b(-8509);a.Biz.closeAndSellFirm(f);a.log(b(-8486),l);if ag then ag.stopReason=l end
elseif not a.noEvents and not v.q[1]and t(40)==1 and q.S(a.hero)then v.push('sx_meet',{f=p.id,n=p.name})end
end
end
end
local function be(m,i)local n=s.ipo[m.f];if n then n.m=I(n.m+i,0,100)end end
v.later('sx_meet sx_tip',125,function()return b,s,v,a,t,cT,R,w,J,be,D end)local function dK(m,y,B,x,A)local i=#m.h+1;local aP,a5=m.p,m.p
for L,n in ipairs(m.h)do aP,a5=J(aP,n),w(a5,n)end
if a5-aP<m.p*0.06 then aP,a5=aP-m.p*0.05,a5+m.p*0.05 end
local cq,dc
for f=1,i do local n=m.h[f]or m.p;local aO,cI=y+D((f-1)*x/w(1,i-1)),B+A-D((n-aP)*A/w(1,a5-aP));if cq then a.line(cq,dc,aO,cI);a.line(cq,dc+1,aO,cI+1)end;cq,dc=aO,cI end
end
local function cp(m)local k=m.h[w(1,#m.h-3)]or m.p;local i=D((m.p-k)*100/w(1,k));return(i>0 and'+'or'')..i..'%'end
local function fv(...)return(c.F[18011]or c.cold(18011,function()return b,e,s,a,q,dC,dJ,dK,R,u,cp end))(...)end
local function ap(...)return(c.F[18012]or c.cold(18012,function()return b,e,s,a,dC,dJ,dK,fv,cT,R,u,cp,D end))(...)end
c.reg('stock',{reset=function()s=aW()end,week_end=function(g,ag)
if not g.alive then return end
gr(g);fK(g,ag)if next(s.own)and not a.noEvents and not v.q[1]and t(30)==1 and e.fee()and q.S(a.hero)then local o=1+t(J(9,#s.a-1));if s.a[o].k=='co'and not s.a[o].dead then v.push('sx_tip',{i=o,n=e.name(s.a[o])})end end
end,extra=function()return s end,setExtra=function(y)s=aW();for f,K in pairs(y)do s[f]=K end end,deal_cards=function(ao)ao[#ao+1]={b(-8558),function()s.i=nil;a.open('stock',1)end}end,
screens={stock=ap},})
end
do
local a=c.V
local J,w,I=c.math.min,c.math.max,c.math.clamp
local b,ar=a.L,a.roll
local q,ak,U,bB,v=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local Z={log={}}local e={}a.Alive=e
local cD={{'25l','25l'},{'25m','25m'},{'25n','25n'},{'25o','25o'},
{'25p','25p'},{'25q','25q'},{'25r','25r'},{'25s','25s'}}function e.monument(i)return C(cD[(i-1)%#cD+1])end
local dw={flat={'25t','25t'},bc={'25u','25u'},['13']={'25v','25v'},sq={'25w','25w'},['9']={'25x','25x'}}local cc={[13]={'25y','25y'},[19]={'25z','25z'},[20]={'25+','25+'}}
local function b1(d)local r=U.own[d];if not r then r={};U.own[d]=r end;return r end
local function a7(d,cV)local aZ=U.plan(d);local aq={}for o=1,aZ.n do if cV(aZ[o],o)then aq[#aq+1]=o end end
if#aq>0 then local o=aq[t(#aq)];return o,aZ[o]end
end
local function as(d,l)table.insert(Z.log,1,{c=d,d=u(),s=l});Z.log[13]=nil
if d==q.S(a.hero)then a.log(b(-4133),l)end
end
local function cN(d,o,X)local c5=X=='9'and t(#cD)or nil
b1(d)[o]={k='m',s=X,w=({['9']=6,sq=5,flat=14,bc=20})[X]or 16,ci=1,mn=c5}
return c5 and e.monument(c5)or C(dw[X])end
local function dU(k)return k.t=='park'or k.t=='own'and k.o.k=='m'and not k.o.w and(k.o.s=='park'or k.o.s=='sq'or k.o.s=='9')or k.t=='obj'and k.k==9 and k.u>1 end
local function cK(k)return k.t=='free'or k.t=='ruin'or k.t=='field'or k.t=='wood'or k.t=='own'and k.o.k=='clear'end
local function eo(d)local j=q.Cities()[d].class
local aD={'flat'}if j>=2 then aD[2]='13'end
if j>=3 and a.year>=1925 then aD[#aD+1]='bc';aD[#aD+1]='bc'end
return aD[t(#aD)]end
function e.replace(d,o,X)local k=U.plan(d)[o]if not k or not dU(k)then return end
local a9=a.lower(U.nameOf(d,o))bB.drop(d,k);local l=cN(d,o,X)as(d,b(-8575)..a9..b(-8576)..l..'.')U.touch();ak.refresh()end
local a1={}function a1.fix(d)
local o,k=a7(d,function(k)return k.t=='house'and(k.c or 5)<=6 end);if not o then return end
b1(d)[o]={k='alt',tt='house',cc=J(10,(k.c or 5)+3)}return b(-8577)
end
function a1.new(d)local o=a7(d,cK);if o then return b(-8578)..cN(d,o,eo(d))..'.'end end
function a1.mon(d)local o=a7(d,cK);if o then return b(-8579)..cN(d,o,t(2)==1 and'9'or'sq')..'.'end end
function a1.open(d)for f,F in pairs(bB.gone[d]or{})do local i=tonumber(f:match('^(%d+):'))if F~='x'and cc[i]then bB.gone[d][f]=nil;return b(-8580)..C(cc[i])..'.'end end
end
function a1.green(d)local o,k=a7(d,dU);if not o then return end
local X=eo(d)if d==q.S(a.hero)and not a.noEvents and not v.q[1]and not(a.jailed and a.jailed())then v.push('al_green',{c=d,i=o,k=X,m=C(dw[X]),n=U.nameOf(d,o)});return end
e.replace(d,o,X)end
function a1.void(d)local o=a7(d,function(k)return k.t=='house'and(k.c or 5)<=7 end);if not o then return end
b1(d)[o]={k='alt',tt='ruin'}return b(-8581)end
function a1.worn(d)local o,k=a7(d,function(k)return k.t=='house'and(k.c or 5)>=4 end);if not o then return end
b1(d)[o]={k='alt',tt='house',cc=w(1,(k.c or 5)-2)}end
function a1.shut(d)local o,k=a7(d,function(k)return k.t=='obj'and k.open and cc[k.k]and k.u>1 end);if not o then return end
bB.gone[d]=bB.gone[d]or{};bB.gone[d][k.k..':'..k.u]=u()
return b(-8582)..C(cc[k.k])..b(-8583)end
function a1.lose(d)local o,k=a7(d,function(k)return k.t=='own'and k.o.k=='m'and k.o.ci and not k.o.w and(k.o.s=='9'or k.o.s=='sq')end);if not o then return end
local l=a.lower(U.nameOf(d,o));b1(d)[o]={k='clear'}return b(-8584)..l..'.'end
local dp,dh={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,aS)
local G=q.Cities()[d]if not G or G.ghost then return end
local az=ak.econState(G).id
local i=0;for L,k in pairs(U.own[d]or{})do if k.k=='alt'or k.ci then i=i+1 end end
local cj=az=='boom'or az=='stable'and t(3)>1 or az=='stagnant'and t(4)==1
aS=aS or cj and dp[t(#dp)]or not cj and dh[t(#dh)]
if i>=16 and aS~='green'and aS~='lose'and aS~='open'then return end
if aS=='new'or aS=='mon'then
local aY,aZ=0,U.plan(d);for o=1,aZ.n do if cK(aZ[o])then aY=aY+1 end end
if aY<5 then return end
end
local l=a1[aS](d)if l then as(d,l)end
U.touch();if aS=='shut'or aS=='open'then ak.refresh()end
return l
end
function e.news()local h=Z.log[1];if h and u()-h.d<7 then return q.title(q.Cities()[h.c])..': '..h.s end end
function e.last(d)for L,h in ipairs(Z.log)do if h.c==d then return h.s end end end
local function ge(m)e.replace(m.c,m.i,m.k)end
v.later('al_green',126,function()return b,v,a,t,w,J,ge,as end)c.reg('alive',{reset=function()Z={log={}}end,week_end=function(g)
if not g.alive then return end
local d,i=q.S(a.hero),#q.Cities()if d and t(3)==1 then e.change(d)end
for L=1,2 do local j=t(i);if j~=d then e.change(j)end end
end,extra=function()return Z end,setExtra=function(y)Z=y or{};Z.log=Z.log or{}end,})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,ak,U,aU=a.World,a.Civic,a.Town,a.Items
local function C(K)return b(K[1],K[2])end
local e={}a.Block=e
local bQ={{{'26I','26I'},1,0.9,1,0,1},{{'0fq','0fq'},1.9,1.2,0.6,0.06,1},{{'26J','26J'},1.6,1.1,0.85,0.12,2},{{'26K','26K'},1.7,1.2,0.6,0.03,1},
{{'0hK','0hK'},1.5,0.9,1.1,0.07,2},{{'03D','03D'},1.6,1.1,0.4,0.08,1},{{'06w','06w'},1.2,0.8,1.1,0.1,2},{{'26L','26L'},0,1,1,0,1},}e.USE=bQ
local ca=9
local function cv(S)return S==ca and b(-8598)or C(bQ[S][1])end
local cB={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aQ(S)return{S,S,S}end
local dB={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local ey=5
local function cR(k)return k and k.k=='home'and 1.4 or ey end
function e.large(bp)if bp.a=='build'then return bp.key=='rent'or tostring(bp.key):sub(1,2)=='g:'end
local k=bp.a=='floor'and U.own[bp.cid]and U.own[bp.cid][bp.i]return k and k.k~='home'or false
end
local function gg(d)return(aU.weeklyRoomRent(q.Cities()[d])or 6)/5 end
function e.fit(d,S)return(q.Cities()[d].class or 1)>=bQ[S][6]end
function e.grid(d,o)
local k=U.own[d]and U.own[d][o]if not k or k.w then return nil end
if not k.g then
if k.k=='rent'then k.g={aQ(1),aQ(1),aQ(1)}elseif k.k=='home'then local A=a.Works.homeAt(d,o);local i=A and a.Home.shape and#a.Home.shape(A)or 1;k.g={};for p=1,w(1,J(5,i))do k.g[p]=aQ(ca)end
else return nil end
end
return k.g,k
end
local function d2(X)if X=='rent'then return{aQ(1),aQ(1),aQ(1)}end
local S=cB[X:sub(3)]or 1
local af={aQ(S),aQ(S==2 and 1 or S==4 and 1 or S==6 and 5 or S)}if S==5 or S==7 then af[3]=aQ(S)end
return af
end
function e.made(k)k.g=d2(k.k);if k.k~='rent'then k.k='block'end;k.oc,k.q,k.z,k.pr=20,10,nil,nil end
local function cz(d)return aU.homePrice(q.Cities()[d])or 400 end
function e.cost(d,af,k)local i=0
for p,r in ipairs(af)do for L,S in ipairs(r)do i=i+(1+(p-1)*0.12)*(dB[math.abs(S)]or 1)/3 end end
return D(cz(d)*1.1*cR(k)*i)end
function e.name(k)
if k.k~='block'then return b(-8599)..a.lower(cv(cB[k.k:sub(3)]or 1))end
local i,aK={},8
for L,r in ipairs(k.g)do for L,S in ipairs(r)do S=math.abs(S);i[S]=(i[S]or 0)+1;if S~=8 and i[S]>(i[aK]or 0)then aK=S end end end
return b(-8600)..a.lower(cv(aK))
end
local function bk(af)local i={};for L,r in ipairs(af)do for L,S in ipairs(r)do S=math.abs(S);i[S]=(i[S]or 0)+1 end end return i end
e.count=bk
function e.where(d,k)for o,n in pairs(U.own[d]or{})do if n==k then return o end end end
local cC={[-1]={{'26P','26P'},0.8,12},[0]={{'26Q','26Q'},1,0},[1]={{'26R','26R'},1.25,-19}}
function e.level(k,S)return cC[k.pr and k.pr[S]or k.rl or 0]or cC[0]end
function e.busy(k,S)return k.z and k.z[S]or k.oc or 70 end
local function gA(d,S)local i=0
for L,n in pairs(U.own[d]or{})do if n.g and not n.w then for L,r in ipairs(n.g)do for L,y in ipairs(r)do if math.abs(y)==S then i=i+1 end end end end end
return i
end
local et={12,4,3,3,4,4,4}local eB={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bM={{{'26S','26S'},0.7,0,{'26T','26T'}},
{{'26U','26U'},1.2,5,{'26V','26V'}},{{'26W','26W'},2.2,10,{'26X','26X'}},
}e.MGR=bM
local function gC(i)local f=0;for S=2,7 do f=f+(i[S]or 0)end return f end
function e.needsMan(k)return k.k~='home'and gC(bk(k.g))>3 end
function e.manPay(d,G)return w(5,D(a.Works.wage(d)*bM[G][2]))end
function e.fill(...)return(c.F[18013]or c.cold(18013,function()return et,ak,b,e,bM,U,a,q,I,bk,J,gA end))(...)end
function e.take1(d,k,S,da,i)if not e.fit(d,S)then return 0 end
local F,aa=bQ[S],0
for p,r in ipairs(k.g)do for L,y in ipairs(r)do if y==S then aa=aa+F[2]*(p==1 and F[3]or F[4])end end end
if aa==0 then return 0 end
local o=e.where(d,k)return aa*eB[S]*(1+J(8,(i[S]or 1)-1)*F[5])*gg(d)*(ak.econState(q.Cities()[d]).mult or 1)*(o and U.address(d,o)or 1)*da*(k.k=='home'and 0.5 or 1)end
function e.keep(d,k,i)i=i or bk(k.g)local aj=0;for S=1,7 do if i[S]then aj=aj+e.take1(d,k,S,1,i)end end
return D(aj*0.2),k.mg and k.mg.y or 0
end
function e.income(d,k)local i,aa=bk(k.g),0
for S=1,7 do if i[S]then aa=aa+e.take1(d,k,S,e.level(k,S)[2]*e.busy(k,S)/100,i)end end
local m,M=e.keep(d,k,i)return D(aa-m-M)end
function e.fixCost(d,k)return w(4,D(e.cost(d,k.g,k)*0.011*(10-(k.q or 8))))end
function e.fix(d,o)local af,k=e.grid(d,o);local i,g=e.fixCost(d,k),a.person
if(k.q or 8)>=10 then return false end
if g.cash<i then a.err=b(-1073)..a.dollars(i)..'.';return false end
return c.tx(function()g.cash=g.cash-i;k.q=10;U.touch();return true end)
end
function e.value(d,o)local k=U.own[d]and U.own[d][o];if not k then return 0 end
local bX=D(U.land(d,o))if not k.g then return w(6,D(w(k.c or 0,bX+(k.b=='bld'and cz(d)*0.3 or 0))*0.9))end
local h=ak.econState(q.Cities()[d]).id
local bj=w(k.c or 0,bX+e.cost(d,k.g,k)*0.55)return D(bj*(0.55+0.04*(k.q or 8))*(0.85+0.002*(k.oc or 70))*(h=='boom'and 1.1 or h=='decline'and 0.8 or 1))end
function e.live(...)return(c.F[18014]or c.cold(18014,function()return b,cC,e,a,I,bk,R,w,J,D end))(...)end
function e.hire(d,o,G)local L,k=e.grid(d,o);if not k then return false end
return c.tx(function()k.mg=G and{t=G,n=e.man(d,o,G),y=e.manPay(d,G)}or nil;U.touch()if G then a.log(b(-1115),e.name(k)..': '..a.lower(C(bM[G][1]))..', '..k.mg.n..'.')end
return true
end)end
function e.man(d,o,G)return ak.mayor({originId=d*23+o*5+G})end
function e.week(g,ag)local aj=0
for d,bH in pairs(U.own)do for L,k in pairs(bH)do if k.g and not k.w then
aj=aj+e.income(d,k)for L,r in ipairs(k.g)do for f,S in ipairs(r)do if S<0 then r[f]=-S end end end
e.live(d,k,g)local m=k.add
if m and a.Works.tick(d,m,ag)then
k.g[#k.g+1]={8,8,8};k.c=(k.c or 0)+(m.c or 0);k.add=nil;U.touch()local l=e.name(k)..b(-8614)a.log(b(-2846),l);if ag and not ag.stopReason then ag.stopReason=l end
end
end end end
aj=D(aj-w(0,aj-250)*0.4)if aj<0 and g.cash+aj<0 then aj=-w(0,g.cash)end
g.cash=g.cash+aj
if ag and aj>0 then ag.earned=(ag.earned or 0)+aj end
end
function e.fitCost(d,S,k)return w(4,D(cz(d)*cR(k)*(0.02+0.3*w(0,dB[S]-0.5))))end
function e.set(...)return(c.F[18015]or c.cold(18015,function()return c,b,e,ca,U,a,D end))(...)end
function e.floorCost(d,af,k)return D(cz(d)*0.75*cR(k)*(1+#af*0.12))end
function e.maxFloors(d)return J(5,2+(q.Cities()[d].class or 1))end
function e.addFloor(d,o)local af,k=e.grid(d,o)
if not af then return false end
if k.add and k.add.ct then a.err=b(-8618);return false end
if#af>=e.maxFloors(d)then a.err=b(-8619);return false end
a.Works.tender(a.Works.plan(d,o,'floor',nil,'me'));return true
end
local function ef(d,M)local af={};for p=1,J(e.maxFloors(d),M=='bld'and 3 or 2)do af[p]={-8,-8,-8}end;return af end
function e.takeCost(d,M)return D(e.cost(d,ef(d,M))*0.4)end
function e.take(d,o)local k,g=U.own[d][o],a.person
if k.k~='lot'or k.b~='house'and k.b~='bld'then return false end
local bb=e.takeCost(d,k.b)if g.cash<bb then a.err=b(-1073)..a.dollars(bb)..'.';return false end
return c.tx(function()
g.cash=g.cash-bb
U.own[d][o]={k='block',g=ef(d,k.b),c=(k.c or 0)+bb,oc=10,q=7};U.touch();e.open(d,o);return true
end)end
function e.has(d)for L,k in pairs(U.own[d]or{})do if k.g and k.k~='home'and not k.w then return true end end return false end
function e.open(d,o)e.at={d,o};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function fh(...)return(c.F[18016]or c.cold(18016,function()return ca,a,cv end))(...)end
local function ap(...)return(c.F[18017]or c.cold(18017,function()return b,e,C,bQ,a,q,fh,R,J end))(...)end
local dk={{4,{'26s','26s'}},{40,{'26t','26t'}},{30,{'26u','26u'}},{70,{'26v','26v'}},{3,{'26w','26w'}},{7,{'26x','26x'}},{6,{'26y','26y'}}}
function e.figure(S,i,fY)return C(dk[S][2])..D(dk[S][1]*i*fY/100)end
local function ft(...)return(c.F[18018]or c.cold(18018,function()return c,ak,b,e,C,U,a,q,bk,w,J,D,cv end))(...)end
local function fu(...)return(c.F[18019]or c.cold(18019,function()return b,e,bM,C,a end))(...)end
local dt={{'home',{'27N','27N'}},{'rent',{'0iL','0iL'}},{'g:shop',{'27O','27O'}},{'g:rest',{'27P','27P'}},{'g:cafe',{'27Q','27Q'}},
{'g:office',{'27R','27R'}},{'g:work',{'27S','27S'}},{'g:hotel',{'06w','06w'}}}function e.label(X)for L,F in ipairs(dt)do if F[1]==X then return a.lower(C(F[2]))end end return X end
function e.price(d,X)return e.cost(d,d2(X))end
function e.raise(d,o)e.at={d,o};a.screen='raise'end
local function fx(...)return(c.F[18020]or c.cold(18020,function()return cB,b,dt,e,C,U,a end))(...)end
c.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(g,ag)if g.alive then e.week(g,ag)end end,screens={block=ap,raise=fx,lets=ft,letsman=fu}})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local q,ak,U,v,aV,ba,bc,aH=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local e={}a.Owner=e
local function aW()return{o={},j={},v={},gone={}}end
local s=aW()function e.get()return s end
local cd={{'27Z','27Z'},{'27a','27a'},{'27b','27b'},{'27c','27c'}}
local eI={{'27d','27d'},{'27e','27e'},{'27f','27f'},{'0bF','0bF'},{'1QD','1QD'},{'27g','27g'},{'27h','27h'},{'27i','27i'}}local eA={{'27j','27j'},{'27k','27k'},{'27l','27l'},{'0bM','0bM'},{'27m','27m'},{'27n','27n'},{'27o','27o'},{'27p','27p'}}
local function db(d,ee,af)local A=ar(d*97+ee,951+af,960)local aX=A%5<2
local bv=ak.mayor({originId=A}):match('%S+$')or''local aC=C((aX and eA or eI)[A%8+1])..' '..a.Family.surname(bv,aX)return{cid=d,name=aC,trust=ba.findTrust(d,aC),role='',fem=aX,age=30+A%41,slot=6+ee%50,tr=A%6+1,tm=R(A/8)%4+1,craftId=9}
end
local function fL(k,o)return k.t=='obj'and k.k..':'..k.u or'h'..o end
local function fW(k)return k.t=='hall'or k.t=='obj'and(k.k>=5 and k.k<=8 or k.k==14)end
local function gI(d,o,k)if k.t=='own'then return(k.o.k=='m'or k.o.k=='clear')and not k.o.w and'm'or nil end
if k.t=='obj'then return ak.private(k.k)and'p'or'm'end
if k.t=='hall'or k.t=='park'then return'm'end
if k.t=='house'or k.t=='bank'or k.t=='club'or k.t=='church'then return'p'end
if k.t=='free'then return ar(d*31+o,955,2)==1 and'm'or'p'end
if U.LAND[k.t]then return ar(d*31+o,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return w(0,(s.v[d]or 0)-u())end
function e.gone(aC)return w(0,(s.gone[aC]or 0)-u())end
function e.bury(aC)s.gone[aC]=u()+7 end
local dq={bank={'27q','27q'},club={'27r','27r'},church={'27s','27s'},field={'27t','27t'},wood={'27u','27u'},ruin={'27v','27v'},free={'27w','27w'},house={'27x','27x'}}
function e.mayor(d)local G=q.Cities()[d]if not G or G.ghost or a.Politics.mayorCid==d then return nil end
local h=a.Power.epoch(d);local X=d..':mayor';local l=s.o[X]or{}local n=db(d,4000,h)local aC=ak.mayor(G,true)n.name,n.fem,n.trust,n.craftId,n.slot=aC,false,ba.findTrust(d,aC),16,61
n.key,n.s,n.town,n.gone=X,l,true,e.vacant(d)n.role,n.place,n.trait=b(-8700),b(-125),a.Power.known(d)==nil and b(-8701)or a.Power.known(d)and b(-8702)or b(-8703)
return n
end
function e.of(d,o)local k=U.plan(d)[o];local x=k and gI(d,o,k)if not x or q.Cities()[d].ghost then return nil end
local n
if x=='m'then
n=e.mayor(d);if not n then return nil end
local X=d..':t'..o;n.deal=s.o[X]or{};n.dealKey=X
else
local X=d..':'..fL(k,o);local l=s.o[X]or{}
n=db(d,k.t=='obj'and k.k*40+k.u or 2000+o,l.g or 0)n.key,n.s,n.deal,n.dealKey,n.gone=X,l,l,X,w(0,(l.v or 0)-u())n.role=dq[k.t]and C(dq[k.t])or b(-8704)..a.lower(ak.placeName(k.k))n.place,n.trait=b(-8705),C(cd[n.tm]);if k.t~='obj'then n.craftId=ar(d+o,952,8)end
end
n.i,n.o,n.never=o,k,fW(k)return n
end
local function bW(n)s.o[n.key]=n.s;if n.dealKey then s.o[n.dealKey]=n.deal end;return n.s end
local e9=a.Market.homes
function e.notice(...)return(c.F[18021]or c.cold(18021,function()return ak,U,e9,R,u,ar end))(...)end
function a.Market.homes(d)local aA={}for L,A in pairs(e.notice(d))do if A~=true then aA[#aA+1]=A end end
table.sort(aA,function(m,M)return m.price<M.price or m.price==M.price and m.tp<M.tp end)return aA
end
function e.ad(n)return n.o and not n.never and(n.o.t=='free'or n.o.t=='own'and n.o.o.k=='clear'or e.notice(n.cid)[n.i]~=nil)or false end
function e.sells(n)return n.o~=nil and n.gone==0 and(n.deal.a~=nil or e.ad(n))end
function e.worth(...)return(c.F[18022]or c.cold(18022,function()return e,U,a,q,w,D end))(...)end
function e.price(n)return n.deal.a or e.worth(n)end
function e.least(n)local f=e.ad(n)and 1 or n.town and 1.5 or({1.35,1.8,1.1,1.15})[n.tm]f=f*(1-(a.Odds.s(5)-5)*0.03)*(1-I(a.Odds.fame(n.cid),-60,60)/600)*(1-ba.findTrust(n.cid,n.name)/450)*(1-(n.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return w(3,D(e.worth(n)*f*(({0.55,0.3})[n.deal.f or 0]or 1)))end
local function e8(n,i)bW(n);n.deal.a=i;n.s.no=nil end
local function cr(n,bR)if n.key then bW(n).no=u()+bR end end
local function b2(n)if(n.gone or 0)>0 then a.err=b(-8706)..n.gone..'.';return true end
if(n.s.no or 0)>u()then a.err=b(-8707)..n.s.no-u()..'.';return true end
if n.never then e.line=n.o.t=='hall'and b(-8708)or b(-8709);return true end
end
function e.bid(...)return(c.F[18023]or c.cold(18023,function()return c,b,e,a,aV,e8,bW,cr,b2 end))(...)end
function e.coaxOdds(n)return a.Odds.talk(n.cid,({35,18,55,45})[n.tm]-(n.town and 5 or 0),ba.findTrust(n.cid,n.name))end
function e.coax(...)return(c.F[18024]or c.cold(18024,function()return c,b,e,a,aV,t,bW,J,u,cr,b2 end))(...)end
local function dM(n,aC,cU,bR,j)a.Politics.addFame(n.cid,-3)if a.Odds.hit((a.Odds.caught(n.cid,j)))then bc.openCase(n.cid,aC,cU,bR,4);return true end
end
local function dV(n,i)local l=a.Street.get();local aD=q.Cities()[n.cid].country;l.heat[aD]=I((l.heat[aD]or 0)+i,0,100)end
function e.pressOdds(n,fI)return a.Odds.scare(n.cid,22+(fI==2 and 25 or 0)+({0,-18,5,30})[n.tm]-(n.town and 12 or 0))end
function e.press(...)return(c.F[18025]or c.cold(18025,function()return c,b,e,ba,a,aV,dM,dV,bW,J,cr,b2 end))(...)end
function e.kill(...)return(c.F[18026]or c.cold(18026,function()return c,aH,b,e,s,a,aV,I,dM,t,dV,w,J,u,cr,b2 end))(...)end
function e.buy(...)return(c.F[18027]or c.cold(18027,function()return c,b,e,s,U,a end))(...)end
function e.go(d,o)e.at,e.line,e.sum={d,o},nil,nil;a.screen='owner'end
local eG={{'28g','28g'},{'28h','28h'},{'28i','28i'},{'28j','28j'}}
local function dI(aq)for f,M in ipairs(aq)do if M then a.btn(8+(f-1)%2*236,420+R((f-1)/2)*62,228,56,M[1],M[2])end end end
local function cZ(n,gt,gx)a.header(n.name,gt)a.card(8,72,116,132);a.Face.who(11,79,1.1,n,n.s and n.s.f and 2 or nil)a.bold(136,80,n.age..b(-8750),330,19);a.text(136,108,n.trait,330,17)
a.text(136,134,b(-5473)..(n.r or ba.findTrust(n.cid,n.name))..b(-5946),330,17)a.wrap(e.line or gx,220,444,26,5)end
local function d0(n,aS)return function()a.confirm(b(-6199),n.name..b(-8751),function()e.kill(n,aS)end,b(-6201))end end
local function dY(n)local m,M=a.Odds.guess(e.worth(n),n.cid*41+n.i)return m and b(-8752)..a.dollars(m)..b(-4220)..a.dollars(M)..'.'or b(-8753)
end
local function dN()local n=e.at and e.of(e.at[1],e.at[2])if not n or q.S(a.hero)~=n.cid then a.screen=q.S(a.hero)and'town'or'map';return end
return n
end
local function ap(...)return(c.F[18028]or c.cold(18028,function()return eG,b,e,ba,C,U,a,dI,dN,R,cZ,dY,d0,w,J,b2 end))(...)end
local function fq(...)return(c.F[19001]or c.cold(19001,function()return b,e,U,a,I,dN,R,cZ,dY,w end))(...)end
local function fp(...)return(c.F[19002]or c.cold(19002,function()return b,e,C,U,a,q end))(...)end
function e.reporter(d)local G=q.Cities()[d]if not G or G.ghost or G.class<2 then return nil end
local P=s.j[d]or{g=0,r=0}if(P.v or 0)>u()then return nil end
local n=db(d,3000,P.g or 0);n.s,n.j,n.craftId,n.slot={},P,15,60
n.r=I(50+R(P.r/2),0,100);n.honest=n.tm==2 or n.tm==3
n.role,n.place,n.trait=b(-8775),b(-8776),n.honest and b(-8777)or b(-8778)return n
end
local eT={{'29B','29B'},{'29C','29C'},{'29D','29D'},{'29E','29E'}}
local ev={{'29F','29F'},{'29G','29G'},{'29H','29H'},{'29I','29I'}}
local function cJ(...)return(c.F[19003]or c.cold(19003,function()return ev,b,eT,s,C,a,q,I,t,J,u end))(...)end
local function fw(...)return(c.F[19004]or c.cold(19004,function()return c,b,e,s,ba,a,q,aV,cJ,dI,t,cZ,d0,w,J,u end))(...)end
local function aw(g)for f,l in pairs(s.o)do if not l.g and not l.a and not l.f and not l.m and(l.no or 0)<u()then s.o[f]=nil end end
for f,F in pairs(s.gone)do if F<u()-1 then s.gone[f]=nil end end
for f,F in pairs(s.v)do if F<=u()then s.v[f]=nil;if f==q.S(a.hero)then a.log(b(-4188),b(-8813)..ak.mayor(q.Cities()[f])..'.')end end end
local d=q.S(a.hero);local n=d and g.alive and e.reporter(d)
if not n then return end
local P=n.j
if ba.findTrust(d,n.name)>=55 and P.r<25 then P.r=25;s.j[d]=P end
if a.Street.get().rep>=25 and t(3)==1 then P.r=w(-100,P.r-3);s.j[d]=P end
if P.r~=0 and(P.hush or 0)<u()and t(6)==1 then
if(P.paid or 0)>u()or P.r>=25 then cJ(d,P,true)elseif P.r<=-25 then cJ(d,P,false)end end
end
function e.news()if s.last and u()-s.last.d<7 then return b(-8814)..s.last.s end end
c.reg('owner',{reset=function()s=aW();e.at,e.sum,e.line=nil,nil,nil end,week_end=aw,extra=function()return s end,setExtra=function(y)s=aW();for f,K in pairs(y or{})do s[f]=K end end,
deal_cards=function(ao)local d=q.S(a.hero);local G=d and q.Cities()[d];if not G or G.ghost then return end
ao[#ao+1]={b(-8815),a.go('ads')}local n=e.reporter(d);if n then ao[#ao+1]={b(-8816)..n.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=ap,bid=fq,ads=fp,press_man=fw},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local q,ak,aU,U,aB=a.World,a.Civic,a.Items,a.Town,a.Biz
local function C(K)return b(K[1],K[2])end
local cb=36
local z={pick=nil}a.Ward=z
local ds={{'29n','29n'},{'29o','29o'},{'29p','29p'},{'29q','29q'}}local eU={{'29r','29r'},{'29s','29s'},{'29t','29t'},{'29u','29u'},{'29v','29v'},{'29w','29w'}}
local eS={{'29x','29x'},{'29y','29y'},{'29z','29z'},{'29+','29+'},{'29-','29-'},{'2A0','2A0'}}local ez={{'2A1','2A1'},{'2A2','2A2'},{'2A3','2A3'},{'2A4','2A4'},{'2A5','2A5'},{'2A6','2A6'}}
function z.count(d)return U.districts(q.Cities()[d])end
local function b0(d,F)local i=z.count(d)if i<2 then return 0 end
local r=ar(d*37,981,100)<=45 and 1 or 1+ar(d*41,982,i-1)local l=ar(d*43,983,i-1)local g=(r+l-1)%i+1
return F==r and 1 or F==g and-1 or 0
end
function z.name(d,F)local i=z.count(d)if i<2 then return b(-8839)end
if F==1 then return b(-8840)end
local r=b0(d,F)local f9=r>0 and eU or r<0 and eS or ez
return C(f9[(ar(d*47,984,6)+F)%6+1])end
function z.kind(F)return C(ds[F]or ds[4])end
function z.of(o)return R((o-1)/cb)+1 end
function z.base(d,F)local G=q.Cities()[d]local ga=G.d and G.d.poor and G.d.poor/w(1,G.d.pop or 1)or 0.3
local K=4.2+(G.class or 1)*0.6-ga*3+b0(d,F)*3+ar(d*53+F,985,3)-2
return I(D(K),1,10)end
function z.shift(d,F)return b0(d,F)*3 end
local d5={}function z.info(...)return(c.F[19005]or c.cold(19005,function()return z,cb,U,q,I,w,d5,J,D end))(...)end
function z.word(x)return x>=9 and b(-8841)or x>=7 and b(-8842)or x>=5 and b(-8843)or x>=3 and b(-8844)or b(-8845)end
function z.land(d,o)local F=z.of(o);return(0.7+0.06*z.base(d,F))*(F==1 and z.count(d)>1 and 1.1 or 1)end
local function ch(p)for o,k in pairs(U.own[p.cid]or{})do if k.f==p.id and k.k=='firm'then return o end end
end
function z.firm(p)if not p.id then return p.d or 1 end
local o=ch(p)if not o then U.settle(p.cid);o=ch(p)end
return I(o and z.of(o)or 1,1,z.count(p.cid))
end
function z.trade(p)local F=z.firm(p);local o=p.id and ch(p)return(0.8+0.04*z.info(p.cid,F).wealth)*(o and 1+(U.address(p.cid,o)-1)/3 or 1)end
function z.raid(...)return(c.F[19006]or c.cold(19006,function()return z,a,q end))(...)end
function z.open(d,bT,F)local Y,p
if bT==6 and a.Under then Y,p=a.Under.openBookie(d,false,aB.start(6))else Y,p=aB.openNew(d,bT,aB.start(bT))end
if not Y then return false,p end
a.Power.settle(aB.firms[#aB.firms],{d=F})return true
end
function z.moveCost(p)return w(20,D(aB.FORMATS[p.fmt][4]*0.25))end
function z.move(p,F)local g,i=a.person,z.moveCost(p)if g.cash<i then return false,b(-1273)..a.dollars(i-g.cash)..'.'end
local a9=ch(p)return c.tx(function()if a9 then U.own[p.cid][a9]=nil;U.touch()end
if not a.Power.settle(p,{d=F})then if a9 then U.own[p.cid][a9]={k='firm',f=p.id};U.touch()end;a.err=b(-8855);return false end
g.cash=g.cash-i
a.log(b(-1119),p.name..b(-8856)..z.name(p.cid,F)..'.')return true
end)end
local function bo()for i,p in ipairs(aB.firms)do if z.pick and p.id==z.pick.id then return p,i end end end
local function fy(...)return(c.F[19007]or c.cold(19007,function()return aB,z,b,a,q,bo end))(...)end
function z.choose(bT)z.pick={fmt=bT};a.screen='shady'end
function z.risk(p)z.pick={id=p.id};a.screen='shady'end
local function f1(k)if k.t=='own'then return k.o.k=='m'and 3 or(k.o.k=='lot'or k.o.k=='clear')and 99 or 1 end
if k.t=='obj'then return ak.private(k.k)and 4 or 2 end
if k.t=='house'then return 5 end
if k.t=='free'or k.t=='wood'or k.t=='field'or k.t=='ruin'then return 99 end
return 2
end
function z.list(d,F)local aZ,aq=U.plan(d),{}for o=(F-1)*cb+1,J(aZ.n,F*cb)do
local l=f1(aZ[o])if l<99 then aq[#aq+1]={i=o,s=l,c=aZ[o].c or 0,k=aZ[o].k or 0}end
end
table.sort(aq,function(m,M)if m.s~=M.s then return m.s<M.s end;if m.k~=M.k then return m.k<M.k end;if m.c~=M.c then return m.c>M.c end;return m.i<M.i end)return aq
end
local function bd(...)return(c.F[19008]or c.cold(19008,function()return b,U,a end))(...)end
local function fz(...)return(c.F[19009]or c.cold(19009,function()return z,b,U,a,q,bd end))(...)end
function z.show(d,F)U.cid=d;a.open('wards',F or 1)end
c.reg('ward',{reset=function()z.pick,d5=nil,{}end,screens={wards=fz,shady=fy}})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local q,ah,v,aV=a.World,a.Hero,a.Scene,a.Week
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local am={{{'1Pp','1Pp'},160,26,1,0,{{'2Av','2Av'},{'2Aw','2Aw'},{'2Ax','2Ax'},{'2Ay','2Ay'}},9},{{'2Az','2Az'},90,15,1,0,{{'2A+','2A+'},{'2A-','2A-'},{'2B0','2B0'},{'2B1','2B1'}},2},
{{'2B2','2B2'},700,92,2,0,{{'2B3','2B3'},{'2B4','2B4'},{'2B5','2B5'},{'2B6','2B6'}},9},{{'2B7','2B7'},900,120,2,1908,{{'2B8','2B8'},{'2B9','2B9'},{'2BA','2BA'},{'2BB','2BB'}},23},
{{'2BC','2BC'},520,70,2,0,{{'2BD','2BD'},{'2BE','2BE'},{'2BF','2BF'},{'2BG','2BG'}},15},{{'2BH','2BH'},600,80,1,0,{{'2BI','2BI'},{'2BJ','2BJ'},{'2BK','2BK'},{'2BL','2BL'}},19},
{{'2BM','2BM'},350,48,1,0,{{'2BN','2BN'},{'2BO','2BO'},{'2BP','2BP'},{'2BQ','2BQ'}},8},{{'2BR','2BR'},1100,142,3,0,{{'2BS','2BS'},{'2BT','2BT'},{'2BU','2BU'},{'2BV','2BV'}},20},
{{'2BW','2BW'},140,23,1,0,{{'2BX','2BX'},{'2BY','2BY'},{'2BZ','2BZ'},{'2Ba','2Ba'}},20},{{'2Bb','2Bb'},240,37,2,0,{{'2Bc','2Bc'},{'2Bd','2Bd'},{'2Be','2Be'},{'2Bf','2Bf'}},20},
{{'2Bg','2Bg'},320,45,1,0,{{'2Bh','2Bh'},{'2Bi','2Bi'},{'2Bj','2Bj'},{'2Bk','2Bk'}},9},{{'2Bl','2Bl'},1900,225,3,1925,{{'2Bm','2Bm'},{'2Bn','2Bn'},{'2Bo','2Bo'},{'2Bp','2Bp'}},11},
{{'2Bq','2Bq'},220,33,1,0,{{'2Br','2Br'},{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'}},9},}local s={l={}}local e={}a.Serv=e
e.KIND=am
function e.list()return s.l end
function e.has(d,f)for L,A in ipairs(s.l)do if A.c==d and A.k==f then return true end end end
local function b5(A,k)return(ar(A.c*13+A.k*7,861+a.year*12+a.current(),4)+k*(A.c%2==0 and 1 or 3))%4 end
local function ea(A)local i=0;for L,y in ipairs(s.l)do if y~=A and y.k==A.k and y.c~=A.c then i=i+1 end end;return i end
function e.cost(A)return D(am[A.k][2]*0.6*A.v)end
function e.week(...)return(c.F[19010]or c.cold(19010,function()return ah,am,a,q,t,J,ea,D,b5 end))(...)end
function e.open(...)return(c.F[19011]or c.cold(19011,function()return c,am,b,s,C,a,q end))(...)end
function e.stand(...)return(c.F[19012]or c.cold(19012,function()return c,am,b,C,a,q,aV,J,u,b5 end))(...)end
local function cO()return s.l[s.who or 1]end
local function gh(i)local A=cO();if A then A.r=I(A.r+i,5,100)end end
v.ext.hrep=function(L,K)gh(K);return b(-8963)..(K>0 and'+'or'')..K..'.'end
v.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return v end)local dr={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aw(g,ag)if not g.alive then return end
local aa=0
for f=#s.l,1,-1 do local A=s.l[f]local m,M=e.week(A);A.last=m-M;aa=aa+m-M
A.same=(A.was==A.o)and J(5,(A.same or 0)+0.5)or 0;A.was=A.o
local cV=b5(A,A.o)A.r=I(A.r+({-2,0,1,2})[cV+1],5,(q.S(a.hero)==A.c or A.m)and 100 or w(45,A.r-2))if A.m and A.r<80 and t(3)==1 then local aK=1;for k=2,4 do if b5(A,k)>b5(A,aK)then aK=k end end;if t(3)>1 then A.o=aK end end
end
if aa>250 then aa=aa-D((aa-250)*0.35)end
s.sum=aa
if aa>=0 then g.cash=g.cash+aa;if ag and aa>0 then ag.earned=(ag.earned or 0)+aa end
else
local aF=-aa
if g.cash>=aF then g.cash=g.cash-aF
else g.cash=0;local x=1;for f,A in ipairs(s.l)do if(A.last or 0)<(s.l[x].last or 0)then x=f end end
local A=table.remove(s.l,x);local l=C(am[A.k][1])..', '..q.title(q.Cities()[A.c])..b(-9005);a.log(b(-8956),l);if ag then ag.stopReason=l end end
end
if a.noEvents or v.q[1]or u()<(s.next or 0)then return end
for f,A in ipairs(s.l)do if A.c==q.S(a.hero)and t(4)==1 then s.who=f;s.next=u()+28;v.push(dr[t(#dr)],{c=A.c});return end end
end
local function fr(...)return(c.F[19013]or c.cold(19013,function()return am,b,e,s,C,a,q end))(...)end
local function ap(...)return(c.F[19014]or c.cold(19014,function()return c,am,b,e,s,C,a,q,fr,ea,D end))(...)end
c.reg('serv',{reset=function()s={l={}}end,week_end=aw,extra=function()return s end,setExtra=function(y)s=y or{};s.l=s.l or{}end,deal_cards=function(ao)ao[#ao+1]={#s.l>0 and b(-9036)..#s.l..b(-9031)..a.dollars(s.sum or 0)or b(-9037),function()s.i,s.far=nil,nil;a.open('serv',#s.l>0 and 1 or 2)end}end,
screens={serv=ap},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,_,v,ax,ai,ah,ak,aH=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local E={next=120};a.Foe=E
local eN={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function s()return E.e or eN end
local eR={law={{'2DE','2DE'},{'2DF','2DF'},{'2DG','2DG'},{'2DH','2DH'}},
trade={{'2DI','2DI'},{'2DJ','2DJ'},{'2DK','2DK'},{'2DL','2DL'}},power={{'2DM','2DM'},{'2DN','2DN'},{'2DO','2DO'},{'2DP','2DP'}},
street={{'2DQ','2DQ'},{'2DR','2DR'},{'2DS','2DS'},{'2DT','2DT'}},}local eJ={{'1T6','1T6'},{'2DU','2DU'},{'2DV','2DV'},{'2DW','2DW'},{'1QF','1QF'},{'2DX','2DX'},{'27e','27e'},{'2DY','2DY'}}
local e1={{'2DZ','2DZ'},{'2Da','2Da'},{'27o','27o'},{'2Db','2Db'},{'2Dc','2Dc'},{'27n','27n'},{'2Dd','2Dd'},{'2De','2De'}}local function ct(bv,aX)if aX==nil then aX=t(3)==1 end
bv=bv or ak.mayor({originId=400+t(900)}):match('%S+$')or'Орлов'
return C((aX and e1 or eJ)[t(8)])..' '..(aX and a.Family and a.Family.surname(bv,true)or bv),aX
end
E.somebody=ct
function E.title(h)h=h or s();return C(eR[h.p][h.r])end
function E.age(h)return a.year-(h or s()).by end
function E.alive()return E.e and not E.e.st end
local function fe(l)return(l:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function c7(l)local h=E.e;if not h then return end;h.hist[#h.hist+1]={a.year,l};if#h.hist>6 then table.remove(h.hist,1)end end
local function a4(i)local h=s();h.h=I(h.h+i,0,100);return i<0 and b(-9065)or b(-9066)end
v.ext.hate=function(L,K)return a4(K)end
local function aF(g,i)if g.cash<i then a.err=b(-1453)..a.dollars(i);return true end end
local function cL(g,aG,bZ)return w(bZ,J(D(g.cash*aG),50000))end
local function aR(o,bj)return t(100)<=I(bj+((a.person.stats or{})[o]or 5)*6,8,92)end
local function bo()for L,p in ipairs(a.Biz and a.Biz.firms or{})do if not p.illegal and not p.conserved then return p end end end
local function bS(i)local j=q.S(a.hero);if j then ai.addFame(j,i)end end
local e0={post={'2Dh','2Dh'},till={'2Di','2Di'},
share={'2Dj','2Dj'},cards={'2Dk','2Dk'},
truth={'2Dl','2Dl'},lie={'2Dm','2Dm'},shop={'2Dn','2Dn'},
love={'2Do','2Do'},blood={'2Dp','2Dp'},bust={'2Dq','2Dq'},
}local function c3(m,g,A,a0,bv,b0)local j=q.S(a.hero)or a.person.home
E.e={n=m.n,f=m.f and true or false,by=a.year-I(ah.age(a.person)-4+t(9),17,60),p=g,r=b0 or 1,h=A,why=a0,b=u(),d=0,c=j,hist={}}E.next=u()+150+t(120)a.Past.add(b(-9077)..m.n..'.',true)
return b(-9078)end
E.make=c3
local function fE(m)local j=aH.addContact(m.n,b(-9079),q.S(a.hero)or 1,35);E.next=u()+300+t(200);return j.name..b(-9080)end
v.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return E,b,v,a,cL,t,bS,bo,fE,c3,w,J,u,ct,aR end)local function fQ(g,i)i=J(w(0,g.cash),i);g.cash=g.cash-i;return b(-9127)..a.dollars(i)..'.'end
v.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return E,ah,b,_,ax,ai,s,v,a,q,cL,I,t,bS,bo,R,a4,fQ,w,J,aF,u,D,aR end)function E.burn()local p=bo();if p then p.cond=w(1,p.cond-3);return end
local A=a.Items.ownedHome[q.S(a.hero)or 0];if A then A.cond=w(1,(A.cond or 8)-3)end
end
function E.gone(gq)local h=E.e;if not h then return end;h.st=gq;h.end_=u();E.next=u()+1500+t(1200)end
function E.peace(g,c_)local h=E.e;if not h then return b(-9305)end
h.h=0;E.gone(c_ and'kin'or'peace');E.ally=u()+200
aH.addContact(h.n,c_ and b(-9306)or E.title(h),q.S(a.hero)or h.c,50)g.stress=w(0,(g.stress or 0)-20)a.Past.add((c_ and b(-9307)or b(-9308))..h.n..'.',true)
return b(-9309)end
local function au(f,m)local h=s();m=m or{};m.n,m.f,m.c=m.n or h.n,m.f==nil and h.f or m.f,q.S(a.hero);return v.push(f,m)end
local function c6(aG,bZ)local i=cL(a.person,aG,bZ);return{m=a.dollars(i),v=i}end
function E.meet()local ac={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ac[#ac+1]='fo_post';ac[#ac+1]='fo_post'end
if bo()then ac[#ac+1]='fo_shop';ac[#ac+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ac[#ac+1]='fo_love'end
local i,p=ct()if v.push(ac[t(#ac)],{n=i,f=p,c=q.S(a.hero)})then E.next=u()+260+t(200)end
end
function E.options()
local h,g,ac=s(),a.person,{'fo_rumor'}local function av(f,i)if f~=h.last then for L=1,i or 1 do ac[#ac+1]=f end end end
local P,p,bF=a.Jobs.current,bo(),a.Items.ownedHome[q.S(a.hero)or 0]if ai.mayorCid>0 then av('fo_audit',3)end
if P and ai.mayorCid==0 then av('fo_boss')end
if h.p=='law'then av('fo_fine',2);if h.r>=2 then av('fo_search',3)end
elseif h.p=='trade'then if p then if a.Biz.retail(p)then av('fo_price',3)end;av('fo_master',2)elseif P and h.r>=3 then av('fo_owner',3)end
elseif h.p=='power'then if p or bF then av('fo_permit',3)end
else av('fo_night',3);if(p or bF)and h.h>=55 then av('fo_burn',2)end end
return ac
end
function E.act()local h,g=E.e,a.person
E.next=u()+280+t(220)-h.h
local ck;for o,f in ipairs(a.Family and a.Family.kids or{})do if not h.kin and a.Family.kidAge(f)>=19 and not f.away then ck=o end end
if ck and t(3)==1 then h.kin=1;return au('fo_kin',{m=a.Family.kids[ck].n,k=ck})end
if h.h<=18 then return au('fo_peace')end
if h.r==4 and h.h>=60 and u()-h.b>=4000 and not h.fin then h.fin=1;h.used={};return au('fo_end')end
if h.weak then h.weak=nil;return au('fo_down',c6(0.08,12))end
local ac,cw={},h.used or{};h.used=cw
for L,f in ipairs(E.options())do if(cw[f]or 0)<3 then ac[#ac+1]=f end end
if not ac[1]then h.used={};E.next=u()+700+t(400);return au(h.h>=50 and'fo_end'or'fo_peace')end
local f=ac[t(#ac)]cw[f]=(cw[f]or 0)+1;h.last=f;c7(C(v.defs[f].t))
local y=(f=='fo_fine'or f=='fo_permit')and c6(0.03,8)or f=='fo_master'and c6(0.05,20)or nil
return au(f,y)end
local function aw(g)local d=q.S(a.hero)if not g.alive or a.noEvents or not d or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local h=E.e
if E.heir and u()>=E.heir[3]and not E.alive()then
local A=E.heir;E.heir=nil;local i,p=ct(A[1]:match('%S+$'),false)c3({n=i,f=p},A[2],45,'blood',nil,2);E.e.by=a.year-26
au('fo_news',{m=E.title()});return
end
if not h or h.st then
if h and(h.st=='peace'or h.st=='kin')and u()>=(E.ally or 0)and t(4)==1 then E.ally=u()+700+t(500);au('fo_ally');return end
if u()>=E.next and ah.age(g)>=18 and ah.age(g)<68 then E.meet()end
return
end
if(h.away or 0)>u()or(h.quiet or 0)>u()then return end
local j=a.Mayor and a.Mayor.camp
if j and j.cid==d and h.p=='power'and h.voted~=j.day then h.voted=j.day;au('fo_vote');return end
if h.news then h.news=nil;if au('fo_news',{m=E.title()})then return end end
if u()>=E.next and q.C(a.hero)==(q.Cities()[h.c]or{}).country then E.act()end
end
local function gL()local h=E.e
if not h or h.st=='dead'or h.st=='shot'then return end
local m=E.age(h)if m>58 and t(100)<=(m-57)*1.3 then local fB=not h.st;E.gone('dead');a.Past.add(b(-9310)..h.n..'.',true);if fB then au('fo_dead',{m=E.title(h)})end;return end
if h.st or(h.away or 0)>u()then return end
if h.r<4 and t(100)<=30 then h.r=h.r+1;if h.r>(h.top or 1)then h.top=h.r;h.news=1 end;a.log(b(-9311),h.n..b(-9312)..E.title(h)..'.');c7(b(-9313)..E.title(h))
elseif t(100)<=12 then h.weak=1;h.r=w(1,h.r-1)end
h.h=w(0,h.h-1)end
local c4=_.mercy
function _.mercy(O)local i,a0=c4(O);local h=E.e
if h and h.p=='law'and h.r>=3 and h.st~='dead'and h.st~='shot'and(q.Cities()[h.c]or{}).country==O.country then i=h.st and i+12 or(h.away or 0)<=u()and D(i*0.6)or i end
return i,a0
end
local function bb()return w(12,D(a.person.cash*0.02))*s().r end
E.DO={{{'2HY','2HY'},function(h)return I(38+a.person.stats[5]*5-R(h.h/2),5,90)end,nil,function(g,h,Y)return Y and b(-9315)..' '..a4(-16)or b(-9316)..' '..a4(5)end},
{{'2Hb','2Hb'},function()return I(40+a.person.stats[4]*5,20,92)end,bb,function(g,h,Y)local i=Y and 18+t(14)or 4;h.d=J(100,h.d+i);return(Y and b(-9318)or b(-9319))..b(-9320)..i..'.'end},
{{'2Hf','2Hf'},function()return 100 end,nil,function(g,h)h.d=h.d-40;h.r=w(1,h.r-1);bS(4);return b(-9322)..' '..a4(14)end,40},
{{'2Hh','2Hh'},function(h)return I(50+h.d/3,20,90)end,nil,function(g,h,Y)if Y then h.quiet=u()+730;return b(-9324)end;h.d=h.d-20;return b(-9325)..' '..a4(10)end,40},
{{'2Hk','2Hk'},function(h)return I(30+R(h.d/2),20,85)end,nil,function(g,h,Y)h.d=0;if Y then h.away=u()+1095;h.r=w(1,h.r-2);a.Past.add(b(-9327)..h.n..'.',true);return b(-9328)..' '..a4(20)end;return b(-9329)..' '..a4(15)end,80},
{{'2Ho','2Ho'},function(h)return I((ax.sneak(52))-h.r*4,10,85)end,bb,function(g,h,Y)if Y then h.r=w(1,h.r-1);return b(-9331)..' '..a4(20)end;_.openCase(q.S(a.hero)or 1,b(-8063),80,60,7);return b(-9332)..' '..a4(12)end},
}function E.ready()return E.alive()and u()-(s().did or-99)>=28 end
function E.doit(o)local F,h,g=E.DO[o],E.e,a.person
if not E.alive()or not E.ready()or(h.away or 0)>u()or h.d<(F[5]or 0)then return false end
if not q.S(a.hero)then a.err=b(-9333);return false end
local i=F[3]and F[3]()or 0
if aF(g,i)or not a.Week.spend(120)then return false end
return c.tx(function()g.cash=g.cash-i;h.did=u()local l=F[4](g,h,t(100)<=F[2](h));a.log(b(-9311),C(F[1])..'. '..l);c7(C(F[1]));E.say=l
return true
end)end
local function be(h)return h.st=='dead'and b(-9334)or h.st=='shot'and b(-9335)or h.st=='kin'and b(-9336)or h.st and b(-9337)
or(h.away or 0)>u()and b(-9338)or(h.quiet or 0)>u()and b(-9339)or h.h>=75 and b(-9340)or h.h>=45 and b(-9341)or h.h>=20 and b(-9342)or b(-9343)end
local function ap(...)return(c.F[19015]or c.cold(19015,function()return E,b,v,C,a,e0,fe,R,w,be,u,D end))(...)end
c.reg('foe',{reset=function()E.e,E.next,E.heir,E.ally,E.say=nil,90+t(160),nil,nil,nil end,week_end=aw,year_end=gL,extra=function()return{e=E.e,n=E.next,h=E.heir,a=E.ally}end,
setExtra=function(y)E.e,E.next,E.heir,E.ally,E.say=y.e,y.n or u()+120,y.h,y.a,nil;if E.e then E.e.hist=E.e.hist or{}end end,deal_cards=function(ao)local h=E.e;if h then ao[#ao+1]={b(-9353)..h.n..' · '..be(h),function()E.say=nil;a.screen='foe'end}end end,
screens={foe=ap},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,_,v,ai,ah,aH=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function u()return a.elapsed or 0 end
local W={due={},next=150,sown={},n=0};a.Echo=W
local function aR(o,bj)return t(100)<=I(bj+((a.person.stats or{})[o]or 5)*6,8,92)end
local function aF(g,i)if g.cash<i then a.err=b(-1453)..a.dollars(i);return true end end
local function aG(g,da,bZ)return w(bZ,J(D(g.cash*da),60000))end
local function ci(g,i)g.cash=g.cash+i;return a.dollars(i)end
local function bS(i)local j=q.S(a.hero);if j then ai.addFame(j,i)end end
local function gd(f)local P=a.Jobs.current;if not P then return''end
P.basePay=w(4,D((P.basePay or P.weeklyPay)*f));P.weeklyPay=w(4,a.Jobs.effectivePay(a.person,P.basePay,P.craftId or 3))return b(-9354)..a.dollars(P.weeklyPay)..b(-3264)end
local function f4(m,bs,bn,gE)aH.addContact(m.n,b(bs,bn),q.S(a.hero)or 1,gE or 40);return m.n..b(-9080)end
local function ff(bs,bn,cU,bR,cg)_.openCase(q.S(a.hero)or 1,b(bs,bn),cU,bR,cg or 14);return b(-9355)end
local dg={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}W.BACK=dg
function W.remember(X,aC,p)local M=dg[X]if not M or#W.due>=24 then return false end
for L,h in ipairs(W.due)do if h.k==M[1]then return false end end
if W.sown[M[1]]then return false end
if M[4]~=nil then p=M[4]end
if not aC or p==nil or M[4]~=nil then aC,p=a.Foe.somebody(nil,p)end
local B=M[2]+t(M[3]-M[2]+1)-1
W.due[#W.due+1]={k=M[1],d=u()+B*365+t(300),y=a.year,n=aC,f=p and true or false,j=M.job and 1 or nil}return true
end
local fi=v.choose
function v.choose(o)local h=v.q[1]local Y=fi(o)if Y and h then
h.i=o;W.remember(h.k..o,type(h.a.n)=='string'and h.a.n~=''and h.a.f~=nil and h.a.n or nil,h.a.f)
if a.Habit then a.Habit.scene(h,o)end
end
return Y
end
v.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return W,ah,b,_,v,a,ff,t,bS,ci,w,J,aF,f4,gd,D,aG,aR end)local eV={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function aw(g)local d=q.S(a.hero)if not g.alive or a.noEvents or not d or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local j=a.Mayor and a.Mayor.camp
if j and W.voted~=j.day then
W.voted=j.day
local s=a.Street and a.Street.get and a.Street.get()local ac={}if(a.Mayor.took or 0)>0 then ac[#ac+1]='ec_ledger'end
if s and(s.rep or 0)>=6 or g.traits and g.traits.record then ac[#ac+1]='ec_theft'end
if ac[1]then local i,p=a.Foe.somebody();if v.push(ac[t(#ac)],{n=i,f=p,c=d})then return end end
end
for o,h in ipairs(W.due)do
if u()>=h.d then
if h.j and not a.Jobs.current then h.d=u()+180;h.w=(h.w or 0)+1;if h.w>12 then table.remove(W.due,o)end;return end
W.f=h.f
if v.push(h.k,{n=h.n,f=h.f,c=d,m=tostring(h.y)})then
table.remove(W.due,o);W.sown[h.k]=1;W.n=W.n+1
a.Past.add(v.say(v.defs[h.k].t,{})..b(-9585)..h.y..b(-9586),true)end
return
end
end
if W.doc and u()>=(W.docDay or 0)then
W.docDay=u()+365
if g.health<85 or(g.illness or 0)>0 then g.illness=0;ah.heal(g,20);a.log(b(-7),W.doc..b(-9587))end
end
if u()>=W.next then
W.next=u()+260+t(300)local dD,ac=ah.age(g),{}for L,l in ipairs(eV)do if not W.sown[l[1]]and dD>=l[2]and dD<=l[3]then ac[#ac+1]=l[1]end end
local f=ac[1]and ac[t(#ac)]if f then local i,p=a.Foe.somebody();if v.push(f,{n=i,f=p,c=d})then W.sown[f]=1 end end
end
end
c.reg('echo',{reset=function()W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted={},80+t(200),{},0,nil,nil,nil end,week_end=aw,extra=function()return{d=W.due,n=W.next,s=W.sown,k=W.n,o=W.doc,p=W.docDay,v=W.voted}end,setExtra=function(y)W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted=y.d or{},y.n or u()+100,y.s or{},y.k or 0,y.o,y.p,y.v end,
})
end
do
local a=c.V
local J,w,D,I=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,v,ah,bf=a.World,a.Scene,a.Hero,a.Jobs
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local H={on={},seen={},no={},lines={}};a.Habit=H
local e_=3
local bh={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for f=2,13 do bh['fc_'..f]=2 end
for L,f in ipairs(v.names())do if f:match('^q_')or f:match('^d_')then bh[f]=bh[f]or 2 end end
H.ROUTINE=bh
local e2={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function X(h)return h.k=='trip_offer'and'trip_offer:'..h.a.k or h.k=='trip_end'and'trip_end:'..(h.a.g or 1)or h.k end
local function as(l)H.lines[#H.lines+1]={u(),l};if#H.lines>8 then table.remove(H.lines,1)end end
local function bl(l)return(l:gsub(' · .*$',''))end
function H.did(f,o,aN,bq,gy)if H.off or H.no[f]or H.on[f]then return false end
local l=H.seen[f]if l and l[1]==o then l[2]=l[2]+1 else l={o,1};H.seen[f]=l end
if l[2]<(gy or e_)then return false end
H.on[f]={o,aN,bl(bq)};H.seen[f]=nil;a.dirty=true
return true
end
local dx={'2Lq','2Lq'}local function em(h,o)return bh[h.k]and not(h.k=='hand_call'and o==1)and not(h.k:match('^care_')and o==#v.options(h))end
function H.scene(h,o)if H.busy or not em(h,o)then return end
local k=v.options(h)[o]if H.did(X(h),o,v.say(v.defs[h.k].t,h.a),k and v.say(k[1],h.a)or'',bh[h.k])then h.r=h.r..'\n'..C(dx)end
end
function H.button(h,B)if H.off or not h.i or not em(h,h.i)or H.on[X(h)]then return end
local f,l=X(h),v.options(h)[h.i]if not l then return end
a.btn(8,J(B,640),464,54,b(-9589),function()c.tx(function()H.no[f]=nil;H.on[f]={h.i,v.say(v.defs[h.k].t,h.a),bl(v.say(l[1],h.a))};H.seen[f]=nil;h.r=h.r..'\n'..C(dx);return true end)
end)end
function H.trip(...)return(c.F[19016]or c.cold(19016,function()return ah,bf,b,a,q,I,t,w,D end))(...)end
local au=v.push
local function gl(...)return(c.F[19017]or c.cold(19017,function()return H,v,a,as end))(...)end
function v.push(f,m)local A=not H.off and bh[f]and H.on[X({k=f,a=m or{}})]if not A or H.busy then return au(f,m)end
local i=#v.q
if not au(f,m)then return false end
local h=v.q[i+1]if not h then return true end
if f=='trip_offer'and A[1]<=2 then local l=H.trip(h.a,A[1]==2);if l then table.remove(v.q,i+1);as(l);a.log(b(-3449),l)end
else table.remove(v.q,i+1);if not gl(h,A)then table.insert(v.q,i+1,h)end end
return true
end
local go=bf.workShift
function bf.workShift(gw)local m,M=go(gw)local ae=bf.pendingEvent
if ae then
ae.key='shift:'..(bf.lastEventIdx or 0)local A=not H.off and H.on[ae.key];local k=A and ae.opts[A[1]]if k then
local cS=a.err
if k[2]then k[2]()end
bf.pendingEvent=nil;a.err=cS;as(ae.title..': '..a.lower(A[3]))end
end
return m,M
end
local gi=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bU)local ae=bf.pendingEvent
if ae and ae.key then for o,k in ipairs(ae.opts)do if k[2]==bU and bU then
if H.did(ae.key,o,ae.title,k[1]:gsub(' %(.*$',''))then as(ae.title..b(-9593))end
end end end
return gi(bU)end
local gp=a.Events.spawn
function a.Events.spawn(aI,d)local ae=gp(aI,d)local A=not H.off and H.on['world:'..aI]
if A and a.Events.pending==ae and ae then
local f=a.Events.KINDS[aI];local k=f.o[A[1]];local cS=a.err
if k and k[2]and k[2](a.person,{cid=ae.cid or ae.seen or q.S(a.hero)or 1,left=ae.left})==false then k=f.o[#f.o];if k[2]then k=nil end;A={0,'',k and C(k[1])or''}elseif k then k={k[1]}end
if k and(not k[2]or k[2](a.person,{cid=ae.cid or ae.seen or q.S(a.hero)or 1,left=ae.left})~=false)then a.Events.pending=nil;as(C(f.t)..': '..a.lower(A[3]))end
a.err=cS
end
return ae
end
function H.world(aI,o)if not e2[aI]then return end
local f=a.Events.KINDS[aI]
if H.did('world:'..aI,o,C(f.t),(C(f.o[o][1]):gsub(' %(.*$','')))then as(C(f.t)..b(-9593))end
end
function H.friend(el,o,bq)local l=b(-222)..': '..C(a.Social.ASKS[el])
if H.did('friend:'..el,o,l,(bq:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then as(l..b(-9593))end
end
function H.settleFriend()local r=a.Social.pendingReq;local A=not H.off and r and H.on['friend:'..r.tpl]
if not A then return false end
local aC=r.name
if not a.Social.settle(A[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
as(aC..', '..C(a.Social.ASKS[r.tpl])..': '..a.lower(A[3]));return true
end
function H.line()local l={}for L,y in ipairs(H.lines)do if u()-y[1]<=8 then l[#l+1]=y[2]end end
H.lines={}return l[1]and b(-9594)..table.concat(l,'; ')..'.'or nil
end
local function aq()local aA={};for f,A in pairs(H.on)do aA[#aA+1]={f,A}end;table.sort(aA,function(m,M)return m[1]<M[1]end);return aA end
local function ap(...)return(c.F[19018]or c.cold(19018,function()return c,H,b,a,aq end))(...)end
c.reg('habit',{reset=function()H.on,H.seen,H.no,H.lines,H.busy,H.off={},{},{},{},nil,nil end,extra=function()return{o=H.on,s=H.seen,n=H.no,x=H.off and 1 or nil}end,setExtra=function(y)H.on,H.seen,H.no,H.lines=y.o or{},y.s or{},y.n or{},{};H.off=y.x==1 or nil end,
deal_cards=function(ao)local i=#aq();if i>0 or H.off then ao[#ao+1]={H.off and b(-9600)or b(-9601)..i,a.go('habits')}end end,screens={habits=ap},})
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,_,v,ai,ah,aH=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local z={past={}};a.Dream=z
local function s()return z.s end
function z.on()local l=z.s;return l and not l.st and l or nil end
local function aK(g)local M=0;for L,K in pairs(g.crafts or{})do M=w(M,K)end;return M end
local function f5()local i=0;for L,j in ipairs(aH.contacts)do if(j.trust or 0)>=35 then i=i+1 end end;return i end
function z.towns()local i=0;for L,G in ipairs(q.Cities())do if not G.ghost then i=i+1 end end;return i end
local ew={fund=function(l,i)return b(-9602),l.fund,i,true end,fame=function(l,i)return b(-9603)..q.title(q.Cities()[l.home]),w(0,ai.getFame(l.home)),i end,
pals=function(L,i)return b(-9604),f5(),i end,craft=function(L,i)return b(-9605),aK(a.person),i end,fight=function(L,i)return b(-9606),ah.craftLevel(a.person,24),i end,
wins=function(L,i)return b(-9607),a.Ring.get().w,i end,seen=function(L,i)return b(-9608),#aH.visitedCityIds(),J(i,w(2,R(z.towns()*i/18)))end,here=function(l)return b(-9609)..q.title(q.Cities()[l.c]),q.S(a.hero)==l.c and 1 or 0,1 end,
home=function(l)return b(-9609)..q.title(q.Cities()[l.home]),q.S(a.hero)==l.home and 1 or 0,1 end,fit=function(L,i)return b(-7),D(a.person.health),i end,days=function(l,i)return b(-9610),J(i,u()-l.since),i end,
}local b7={{id='th',t={'2MB','2MB'},x={'2MC','2MC'},cost=2500,
w={'2MD','2MD'},b={{'2ME','2ME'},5},ch={{{'2MF','2MF'},{'2MG','2MG'},{{'pals',3},{'fund',80}}},
{{'2MH','2MH'},{'2MI','2MI'},{{'fame',25},{'fund',220}}},{{'2MJ','2MJ'},{'2MK','2MK'},{{'fund',1600}}},
{{'2ML','2ML'},{'2MM','2MM'},{{'fund',600},{'home',1}}}}},
{id='br',t={'2MN','2MN'},x={'2MO','2MO'},cost=190,
w={'2MP','2MP'},b={{'2MQ','2MQ'},5},ch={{{'2MR','2MR'},{'2MS','2MS'},{{'here',1}}},
{{'2MT','2MT'},{'2MU','2MU'},{{'fund',40},{'here',1}}},{{'2MV','2MV'},{'2MW','2MW'},{{'pals',4},{'fund',60}}},
{{'2MX','2MX'},{'2MY','2MY'},{{'fund',90},{'here',1}}}}},{id='ch',t={'2MZ','2MZ'},x={'2Ma','2Ma'},cost=330,last=42,
w={'2Mb','2Mb'},b={{'2Mc','2Mc'},2},ch={{{'2Md','2Md'},{'2Me','2Me'},{{'fight',25},{'fund',20}}},
{{'2Mf','2Mf'},{'2Mg','2Mg'},{{'wins',5},{'fight',40}}},{{'2Mh','2Mh'},{'2Mi','2Mi'},{{'wins',14},{'fund',110}}},
{{'2Mj','2Mj'},{'2Mk','2Mk'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={'2Ml','2Ml'},x={'2Mm','2Mm'},cost=1350,
w={'2Mn','2Mn'},b={{'2Mo','2Mo'},5},ch={{{'2Mp','2Mp'},{'2Mq','2Mq'},{{'fund',50},{'home',1}}},
{{'2Mr','2Mr'},{'2Ms','2Ms'},{{'pals',4},{'fund',150}}},{{'2Mt','2Mt'},{'2Mu','2Mu'},{{'fund',900}}},
{{'2Mv','2Mv'},{'2Mw','2Mw'},{{'fund',250},{'home',1}}}}},{id='ex',t={'2Mx','2Mx'},x={'2My','2My'},cost=1250,
w={'2Mz','2Mz'},b={{'2M+','2M+'},2},ch={{{'2M-','2M-'},{'2N0','2N0'},{{'seen',5},{'fund',60}}},
{{'2N1','2N1'},{'2N2','2N2'},{{'fund',390},{'fit',60}}},{{'2N3','2N3'},{'2N4','2N4'},{{'seen',12},{'craft',35}}},
{{'2N5','2N5'},{'2N6','2N6'},{{'fund',800},{'fit',75}}}}},{id='fo',t={'2N7','2N7'},x={'2N8','2N8'},cost=90,
w={'2N9','2N9'},b={{'2NA','2NA'},5},ch={{{'2NB','2NB'},{'2NC','2NC'},{{'fund',10},{'home',1}}},
{{'2ND','2ND'},{'2NE','2NE'},{{'days',300},{'fund',30}}},{{'2NF','2NF'},{'2NG','2NG'},{{'days',900},{'pals',3}}},
{{'2NH','2NH'},{'2NI','2NI'},{{'fame',15},{'days',900},{'fund',50}}}}},}z.LIST=b7
local function aL(l)l=l or s();return l and b7[l.k]end
function z.title(l)local F=aL(l);return F and C(F.t)end
function z.conds()local l,aA,aj=z.on(),{},true
if not l then return aA,false end
for L,j in ipairs(aL(l).ch[l.ch][3])do local aD,m,M,ad=ew[j[1]](l,j[2]);aA[#aA+1]={aD,m,M,ad};if m<M then aj=false end end
return aA,aj
end
local function fF(g,h,m)local l=s();local aA=''if h.fund then l.fund=w(0,l.fund+h.fund);aA=aA..(h.fund>0 and'+'or'-')..a.dollars(math.abs(h.fund))..b(-9683)end
if h.cut then l.cut=h.cut end
local r={};for f,K in pairs(h)do if f~='fund'and f~='cut'then r[f]=K end end
return aA..v.fx(g,r,m)end
local d8
local function gF(X,G,y,c8)local k={}for o,n in ipairs(c8)do
local r=n[2]k[o]={n[1],function(g,m)local l=s();if not l then return''end
local Y=r[1]==0 or t(100)<=I(r[2]+(g.stats[r[1]]or 5)*6,8,92)l.q=I(l.q+(Y and r[3]or r[4]),0,100)
local cs=v.say((Y or not n[4])and n[3]or n[4],m)local h=Y and r[5]or r[6]return cs..(h and' '..fF(g,h,m)or'')..' '..d8()end}end
v.add({[X]={must=true,t=G,x=y,o=k}})end
v.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:? dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:? dr_fo4:?',201,function()return gF end)local dl={
th={{'2QM','2QM'},{'2QN','2QN'},{'2QO','2QO'}},
br={{'2QP','2QP'},{'2QQ','2QQ'},{'2QR','2QR'}},
ch={{'2QS','2QS'},{'2QT','2QT'},{'2QU','2QU'}},
ho={{'2QV','2QV'},{'2QW','2QW'},{'2QX','2QX'}},
ex={{'2QY','2QY'},{'2QZ','2QZ'},{'2Qa','2Qa'}},
fo={{'2Qb','2Qb'},{'2Qc','2Qc'},{'2Qd','2Qd'}},
}local dj={{'2Qe','2Qe'},{'2Qf','2Qf'},{'2Qg','2Qg'}}for az,h in pairs(dl)do for af=1,3 do
v.add({['dr_'..az..'_'..af]={must=true,quiet=true,t=dj[af],x=h[af],o=af==1 and{
{{'2Qh','2Qh'},{stress=-10,mood=4},{'2Qi','2Qi'}},{{'2Qj','2Qj'},{mood=-15,stress=-15},{'2Qk','2Qk'}}}or{
{{'2Ql','2Ql'},{mood=20,stress=-20,trust=8,satiety=20},{'2Qm','2Qm'}},{{'2Qn','2Qn'},{mood=14,stress=-30},{'2Qo','2Qo'}}}}})
end end
function z.another()if z.s and z.s.st and u()-(z.s.end_ or 0)>=365 then z.past[#z.past+1]={z.s.k,z.s.st};z.s=nil;return true end end
local function dS(...)return(c.F[19019]or c.cold(19019,function()return z,aH,b,ai,s,v,a,aL,u end))(...)end
function d8()local l=s()local f3=l.need or 0
l.fund=w(0,l.fund-f3);l.need=nil
if l.ch>=4 then dS();return b(-9911)end
l.ch,l.pr,l.rest,l.since=l.ch+1,0,u()+(aL(l).last and 200+t(250)or 450+t(600)),u()
if aL(l).id=='br'then l.c=z.far(l.c)end
return b(-9912)..C(aL(l).ch[l.ch][1])..b(-9913)end
function z.far(cW)local aq,gu={},q.Cities()[cW]for d,G in ipairs(q.Cities())do if d~=cW and not G.ghost and G.country==gu.country then aq[#aq+1]=d end end
return aq[1]and aq[t(#aq)]or cW
end
function z.start(f)local bF=q.S(a.hero)or a.person.home
local i,p=a.Foe.somebody(nil,(f~=2)and t(2)==1);if f==2 then i=i:match('^%S+')end
z.s={k=f,ch=1,pr=0,fund=0,q=50,n=i,f=p and true or false,home=bF,c=bF,since=u(),rest=0,did=-99}
if f==2 then z.s.c=z.far(bF)end
z.say=nil
a.Past.add(b(-9914)..z.title()..'.',true)a.log(b(-9915),z.title()..'.')end
function z.work(...)return(c.F[19020]or c.cold(19020,function()return c,z,b,a,aL,t,w,J,u end))(...)end
function z.odds()local F=aL();return I(28+(a.person.stats[F.b[2]]or 5)*6,10,90)end
function z.save(i)local l,g=z.on(),a.person
i=J(i,g.cash);if not l or i<=0 then return false end
return c.tx(function()g.cash=g.cash-i;l.fund=l.fund+i;return true end)
end
function z.drop()local l,g=z.on(),a.person;if not l then return end
c.tx(function()g.cash=g.cash+l.fund;l.fund=0;g.mood=w(0,(g.mood or 60)-10);a.Past.add(b(-9919)..z.title()..'.',true);z.s=nil;z.free=u()+365;return true end)
a.screen='deals'end
v.later('dr_ask dr_dust:must',202,function()return z,b,v,a,w,J,u end)local function aw(g)local l=z.on()
if not g.alive then return end
if z.s and(z.s.st or 0)>1 then g.stress=w(0,(g.stress or 0)-(z.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not l then
if not z.s and not z.asked and not a.noEvents and ah.age(g)>=17 and u()>=60 and not v.q[1]and q.S(a.hero)then z.asked=1;v.push('dr_ask',{})end
return
end
if l.auto and g.energy>=40 then z.work(1,true)end
if v.q[1]or not q.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local d1=aL(l).last
if d1 and ah.age(g)>d1 then l.q=w(0,l.q-40);l.ch=4;a.log(b(-9915),b(-9933));dS();return end
if u()-l.since>1825+(l.ch==1 and 365 or 0)then v.push('dr_dust',{m=z.title()});return end
if l.pr>=100 and u()>=l.rest then z.ripe()end
end
function z.ripe()local l=z.on();if not l or l.pr<100 then return false end
local L,aj=z.conds();if not aj then return false end
local i=0;for L,j in ipairs(aL(l).ch[l.ch][3])do if j[1]=='fund'then i=j[2]end end
l.need=i
return v.push('dr_'..aL(l).id..l.ch,{n=l.n,f=l.f,c=aL(l).id=='br'and l.c or l.home})end
function z.heir()if z.s and(z.s.st or z.s.k==2)then z.s=nil;z.asked=nil end;z.past,z.free={},nil;if z.s then z.s.did=-99;z.s.since=u()end end
local function a7(...)return(c.F[19021]or c.cold(19021,function()return c,z,b7,ah,b,C,a,u end))(...)end
local function ap(...)return(c.F[19022]or c.cold(19022,function()return c,z,dj,dl,b,v,C,a,q,aL,R,w,u,a7 end))(...)end
c.reg('dream',{reset=function()z.s,z.asked,z.free,z.say,z.past=nil,nil,nil,nil,{}end,week_end=aw,extra=function()return{s=z.s,a=z.asked,f=z.free,p=z.past}end,setExtra=function(y)z.s,z.asked,z.free,z.past,z.say=y.s,y.a,y.f,y.p or{},nil end,
deal_cards=function(ao)local l=z.s
table.insert(ao,J(#ao+1,3),{l and b(-9962)..z.title()..(l.st and''or b(-9963)..l.ch)or b(-9964),function()z.say=nil;a.screen='dream'end})end,
screens={dream=ap},})local bd=a.Story.epitaphLine
function a.Story.epitaphLine()local m,l=bd(),z.s
for L,n in ipairs(z.past)do m=(m and m..' 'or'')..b(-9965)..C(b7[n[1]].t)..(n[2]==3 and b(-9966)or n[2]==2 and b(-9967)or b(-9968))end
if not l then return m end
local M=b(-9965)..z.title()..(l.st==3 and b(-9966)or l.st==2 and b(-9967)or l.st and b(-9968)or b(-9969)..l.ch..'.')
return m and m..' '..M or M
end
end
do
local a=c.V
local R,J,w,D,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local q,_,v,ai,aH,aB=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local t=v.dice
local function C(K)return b(K[1],K[2])end
local function u()return a.elapsed or 0 end
local e={r={}};a.Rival=e
local cd={{'2Ro','2Ro'},{'2Rp','2Rp'},{'2Rq','2Rq'},{'2Rr','2Rr'}}e.TEMPER=cd
function e.firm(az)for L,p in ipairs(aB.firms)do if p.id==az then return p end end end
function e.of(p)return p and e.r[p.id]end
function e.turn(p)return w(120,aB.weekNeed(p)*(p.sellPrice or 8))end
local function aa(i)local l=i>=10000 and 500 or i>=1000 and 50 or i>=100 and 10 or 5;return w(5,D(i/l)*l)end
local function gc(p)return w(0,p.cash)+w(0,a.person.cash)end
local function aF(p,i)if gc(p)<i then a.err=b(-1453)..a.dollars(i);return true end end
local function fC(p)return p and not p.illegal and(p.cond or 0)>0 and not p.conserved end
local function b4(o)return a.person.stats[o]or 5 end
local function aR(o,bj)return t(100)<=I(bj+b4(o)*6,8,92)end
local function aG(r,i)r.sh=I(r.sh+i,5,95);return b(-9974)..(i>0 and'+'or'')..i..'%.'end
local function de(r,i)r.s=I(r.s+i,5,95)end
local function cy(r)return r.s>=75 and b(-9975)or r.s>=50 and b(-9976)or r.s>=28 and b(-9977)or b(-9978)end
e.word=cy
function e.make(p,cm)local h=a.Foe.e
local r
if h and h.p=='trade'and not h.st and not h.riv then
h.riv=p.id;r={n=h.n,f=h.f,t=4,s=60+t(15),foe=true}else local i,aX=a.Foe.somebody(nil,t(2)==1);r={n=i,f=aX and true or false,t=t(4),s=I(26+t(30)+(cm or 0)*8,20,85)}end
r.sh,r.l,r.d,r.old=50,u(),-99,cm or 0
e.r[p.id]=r
return r
end
function e.mult(p)local r=e.r[p.id]if not r then return 1,1 end
if r.m=='gone'then return 1,1.06 end
local y=r.sh
local fl=J(1.1,0.36+0.0106*y)local b_=0.71+0.0033*y
if r.m=='war'then b_=b_*0.88 elseif r.m=='pact'then b_=b_*1.1 end
local f=p.fmt==1 and 0.5 or p.fmt==5 and 0.85 or 1
return 1-(1-fl)*f,1-(1-b_)*f
end
function e.pull(p,r)local m=44+(54-r.s)*0.6+((p.cond or 5)-8)*3+(p.hasManager and({0,5,10})[p.mgrTier or 1]or 4)+(p.priceMode==1 and 14 or p.priceMode==3 and-14 or 0)if r.m=='war'then m=m+(r.mine and 20 or-14)end
if r.bw and r.bw>0 then m=m+(r.b or 0)end
return I(m,5,95)end
local function a6(p)return{n=e.r[p.id].n,f=e.r[p.id].f,c=p.cid,id=p.id,m=p.name}end
local function fb(m)local p=e.firm(m.id);return p,p and e.r[p.id]end
local function dT(p,r,gG)r.m,r.u='gone',u()+gG*7;r.sh=80;local h=a.Foe.e;if r.foe and h and not h.st then h.h=J(100,h.h+15);h.riv=nil end end
local function eb(X,G,y,c8,fV)local k={}for o,n in ipairs(c8)do k[o]={n[1],function(g,m)local p,r=fb(m);if not p or not r then return b(-9979)end;local l=n[2](p,r,g,m);if l==false then return false end;return v.say(l,m)end}end
v.add({[X]={quiet=true,must=fV,t=G,x=y,o=k}})end
local function s(bs,bn)return{bs,bn}end
local function ec(K,ei)return{K[1]..ei,K[2]..ei}end
v.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:? rv_fall:?',203,function()return aB,aH,b,_,e,ai,s,a,I,t,dT,w,aF,u,eb,ec,D,aG,b4,de,aa,aR end)
v.later('rv_back:?',204,function()return s,a,t,eb,ec,aG end)
local function gf(...)return(c.F[19023]or c.cold(19023,function()return t,u end))(...)end
local function as(p,bs,bn)a.log(b(-10029),p.name..': '..v.say({bs,bn},a6(p)))end
local function aw(g,ag)if not g.alive then return end
local bI=e.last and u()-e.last<28
for az in pairs(e.r)do local p=e.firm(az);if not p or(p.cond or 0)<=0 then if e.r[az].foe and a.Foe.e then a.Foe.e.riv=nil end;e.r[az]=nil end end
for L,p in ipairs(aB.firms)do if fC(p)then
local r=e.r[p.id]p.age=(p.age or 0)+1
if not r then
if p.age>=8 then e.make(p);if not bI and not v.q[1]and v.push('rv_new',a6(p))then e.last=u();bI=true end end
elseif r.m=='gone'then
if u()>=r.u then local i=(r.old or 0)+1;r=e.make(p,i);if not bI and not v.q[1]and v.push('rv_new',a6(p))then e.last=u();bI=true end end
else
if r.bw then r.bw=r.bw-1;if r.bw<=0 then r.b,r.bw=nil,nil end end
local b6=e.pull(p,r)r.sh=I(r.sh+I((b6-r.sh)*0.12,-4,4)+t(5)-3,5,95)r.s=I(r.s+(50-r.sh)*0.012+(r.m=='war'and-0.9 or 0)+(r.s<45 and 0.3 or r.s<64 and 0.16 or r.s>78 and-0.12 or 0),5,95)
if r.m=='war'and u()>=r.u then r.m,r.mine=nil,nil;as(p,'война цен кончилась. Оба выдохнули и посчитали убытки.','the price war is over. Both sides breathed out and counted their losses.')end
if r.m=='pact'then
if t(1000)<=11 then r.m=nil;r.sh=I(r.sh-4,5,95);_.openCase(p.cid,b(-10030),aa(e.turn(p)*0.9),10,3);as(p,'о сговоре узнали. Кот молчал, заговорил бухгалтер.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif r.t==2 and t(100)<=2 then r.m=nil;r.sh=I(r.sh-12,5,95);as(p,'{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{n} quietly cut the price. So much for the pact.')elseif u()>=r.u then r.m=nil;as(p,'срок уговора вышел, цены снова у каждого свои.','the agreement has run out; each sets his own prices again.')end
end
if not bI and not v.q[1]and u()-(r.l or 0)>(r.s<=12 and 14 or 84)and t(5)==1 then
local f=gf(p,r)if f then local m=a6(p);if f=='rv_buy'then m.sum=aa(e.value(p)*(0.8+r.s/200));m.m=a.dollars(m.sum)end
if v.push(f,m)then r.l,r.last,e.last=u(),f,u();bI=true end end
end
end
end end
end
function e.value(p)local F=aB.FORMATS[p.fmt];return F[4]*(p.cond or 5)/10*(0.6+0.2*(p.level or 1))+(p.stock or 0)*(p.unitCost or 0)end
e.DO={{{'2Sl','2Sl'},function(p)return aa(e.turn(p)*0.2)end,function()return 100 end,
function(p,r)r.b,r.bw=10,10;return s('На каждом столбе ваше имя. Столбы довольны.','Your name is on every post. The posts are pleased.'),aG(r,7)end},{{'2Sm','2Sm'},function()return 0 end,function()return 100 end,
function(p,r)r.m,r.u,r.mine='war',u()+56,true;return s('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(r)return r.m~='war'end},
{{'2Sn','2Sn'},function(p)return aa(e.turn(p)*0.3)end,function()return I(20+b4(5)*6,8,90)end,function(p,r)de(r,-13);r.b,r.bw=8,16;return s('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.','The foreman crossed the street with his hammer. {n} watched from the window.'),aG(r,6)end,
function(p,r)return s('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{'2So','2So'},function()return 0 end,function()return I(16+b4(4)*6,8,88)end,
function(p,r)de(r,-8);r.k=(r.k or 0)-1;return s('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aG(r,8)end,
function(p,r)ai.addFame(p.cid,-5);r.k=(r.k or 0)-1;return s('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aG(r,-7)end},{{'2Sp','2Sp'},function()return 0 end,function(p,r)return I(18+b4(5)*5+(r.k or 0)*8+(r.t==3 and 18 or r.t==4 and-20 or 0),4,92)end,
function(p,r)r.m,r.u,r.mine='pact',u()+364,nil;return s('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(p,r)return s('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aG(r,-2)end,function(r)return not r.m end},}function e.act(...)return(c.F[19024]or c.cold(19024,function()return c,aB,b,e,v,C,a,t,aF,u,a6 end))(...)end
function e.ask(p)local r=e.of(p);return e.turn(p)*(2.5+r.s/10)*({1,1.25,0.95,1.2})[r.t]*w(0.7,1-0.06*(r.k or 0))end
function e.bid(...)return(c.F[19025]or c.cold(19025,function()return c,aB,b,e,ai,s,v,a,t,dT,aF,u,a6 end))(...)end
local function ap(...)return(c.F[19026]or c.cold(19026,function()return aB,b,e,C,cd,a,I,R,w,u,D,aa,cy end))(...)end
function e.show()e.say,e.sum=nil,nil;a.screen='rival'end
function e.button(p)local r=e.of(p);if p.illegal then return b(-10052)end
return r and r.m~='gone'and b(-10053)..D(r.sh)..'%'or b(-10054)end
c.reg('rival',{reset=function()e.r,e.last,e.say,e.sum={},nil,nil,nil end,week_end=aw,
extra=function()local k={};for az,r in pairs(e.r)do r.id=az;k[#k+1]=r end;table.sort(k,function(m,M)return m.id<M.id end);return{r=k,l=e.last}end,setExtra=function(y)e.r={};for L,r in ipairs(y.r or{})do e.r[r.id]=r end;e.last,e.say,e.sum=y.l,nil,nil end,screens={rival=ap}})
end

end}