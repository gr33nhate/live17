return{[1]=function(aP,b,ao,au,v,aY,o,z,N)
return function(j)
local V={}local function aK(i)return b(-7514)..i..': 'end
local bh=N((au.s(4)-5)/3)for i,f in ipairs(j.s)do
local bf=ao[f.t][2]if f.atk then
local J,F=f.u+v(3)-1+(f.fire and 1 or 0)+o(0,bh),f.e+(f.hit and 0 or bf)+v(3)-1
if f.e==0 or J>F then f.p=f.p+1;f.e=o(0,f.e-1);if f.e>0 and v(3)==1 then f.u=f.u-1;j.lost=j.lost+1 end;f.dig=nil;V[#V+1]=aK(i)..b(-7515)
else local k=F-J>=3 and 2 or 1;k=z(k,f.u);f.u=f.u-k;j.lost=j.lost+k;if J==F then f.e=o(0,f.e-1)end;V[#V+1]=aK(i)..b(-7516)end
elseif f.hit then
local J,F=f.e+v(3)-1,f.u>0 and f.u+bf+(f.dig and 1 or 0)+v(3)-1+o(0,bh)or 0
if f.u==0 then f.p=f.p-2;V[#V+1]=aK(i)..b(-7517)elseif J>F then f.p=f.p-1;f.u=f.u-1;j.lost=j.lost+1;f.dig=nil;V[#V+1]=aK(i)..b(-7518)else f.e=o(0,f.e-1);V[#V+1]=aK(i)..b(-7519)end
end
f.atk,f.fire,f.see=nil,nil,nil
end
if j.er>0 and v(3)>1 then j.er=j.er-1;local aD=1;for i,f in ipairs(j.s)do if f.e<j.s[aD].e then aD=i end end;j.s[aD].e=j.s[aD].e+1;if j.s[aD].see then j.s[aD].see=nil end end
local aa,bs,bi=0,nil,nil
for ah,f in ipairs(j.s)do aa=aa+f.p;if f.p>=3 then bs=1 elseif f.p<=-3 then bi=1 end end
local ap=b(-7520)..j.lost..'.'j.log=V;j.d=j.d+1;j.o=3;j.sum=aa
if bi then aY(0,b(-7521)..ap)
elseif bs then aY(j.lost<=3 and 3 or 2,b(-7522)..ap)elseif j.d>6 then aY(aa>=3 and 3 or aa>=1 and 2 or aa>=-1 and 1 or 0,(aa>=1 and b(-7523)or aa>=-1 and b(-7524)or b(-7525))..ap)
else aP.command.plan(j)end
end
end,
[2]=function(u)
return function(q,m,d)if q==2 then for i=0,4 do local J,P=m+({-28,-10,8,26,-1})[i+1],d+({0,-5,2,-3,9})[i+1];u.shape({J-8,P+8,J,P-10,J+8,P+8},3)end
elseif q==3 then for i=0,2 do u.path({m-34+i*8,d+10-i*8,m-14+i*4,d-2-i*6,m+14-i*4,d-2-i*6,m+34-i*8,d+10-i*8})end
elseif q==4 then for p=-1,1,2 do u.path({m-45,d+p*5,m-22,d-5+p*5,m,d+3+p*5,m+22,d-5+p*5,m+45,d+p*5})end
elseif q==5 then u.house(m-18,d+10,18,14);u.house(m+14,d+10,22,16)end
end
end,
[3]=function(aP,b,ao,a7,af,u,a8,Q,x,a,R,M,K,bd,bg,aT)
return function(j,d)local O='';for ah,f in ipairs(j.s)do O=O..f.t..':'..f.p..','end
a.text(16,70,b(-7526)..j.d..b(-7527)..j.o..b(-7528)..j.r..b(-7529)..j.gun,420,17)
u.show('staff'..O,8,112,471,392,function()local c,G={},{}for i,f in ipairs(j.s)do local m,H=af+(i-1)*Q,a7-f.p*a8;c[#c+1]=m;c[#c+1]=H;c[#c+1]=m+Q;c[#c+1]=H
for p=0,7 do u.path({m+4+p*11,H-2,m+10+p*11,H-10})end
bg(f.t,m+Q/2,H-34);bg(f.t,m+Q/2,H+72)
end
for p=0,2 do local H={};for aR=1,#c,2 do H[aR],H[aR+1]=c[aR],c[aR+1]+p end;u.path(H)end
for i=1,4 do for p=0,13 do u.path({af+i*Q,116+p*20,af+i*Q,124+p*20})end end
u.box(af-3,113,Q*5+6,278);u.box(af-1,115,Q*5+2,274)end)local ar=a.oy;a.oy=0
for i,f in ipairs(j.s)do
local m,H=af+(i-1)*Q+Q/2,a7-f.p*a8
bd(m,M(H-66,130,360),(f.see)and tostring(f.e)or f.lo and(f.lo..'-'..f.lo+2)or'?',false)bd(m,M(H+34,130,374),tostring(f.u),true)if f.dig then for p=0,4 do a.box(m-34+p*14,H+8,13,7)end end
if f.atk then for p=-2,2 do a.line(m+32+p,H+30,m+32+p,H-14)end;for p=0,9 do a.line(m+32-p,H-14+p,m+32+p,H-14+p)end end
if f.hit and f.see then for p=-1,1 do a.line(m-32+p,H-46,m-32+p,H+4)end;for p=0,9 do a.line(m-32-p,H+4-p,m-32+p,H+4-p)end end
if j.sel==i then for p=1,3 do a.box(af+(i-1)*Q+p,115+p,Q-p*2,274-p*2)end end
a.hit(af+(i-1)*Q,114,Q,276,R(function()j.sel=i end),'sector '..i)
end
a.oy=ar
local f=j.s[j.sel];local q=ao[f.t]local aN=372
a.bold(16,aN,b(-7514)..j.sel..': '..x(q[1])..(q[2]>0 and b(-7530)..q[2]or''),250,18)a.text(266,aN+1,f.see and(f.hit and b(-7531)or b(-7532))or b(-7533),200,16)
local bO,a3,be=aT(j,f,true);local bQ=aT(j,f,false)local bb=a3==be and tostring(a3)or a3..'-'..be
a.text(16,aN+26,b(-7534)..f.u..(f.fire and'+1'or'')..b(-3624)..bb..(f.hit and''or(ao[f.t][2]>0 and('+'..ao[f.t][2])or''))..b(-7535)..bO..'%',448,17)
a.text(16,aN+48,b(-7536)..f.u..(ao[f.t][2]+(f.dig and 1 or 0)>0 and('+'..ao[f.t][2]+(f.dig and 1 or 0))or'')..b(-3624)..bb..b(-7537)..bQ..'%',448,17)a.wrap(#j.log>0 and table.concat(j.log,' ')or b(-7538),aN+74,444,20,2)
local bt={{'add',b(-7539)},{'back',b(-7540)},{'see',b(-7541)},{'gun',b(-7542)},{'dig',b(-7543)},{'atk',b(-7544)}}for i,P in ipairs(bt)do a.btn(8+(i-1)%3*156,492+K((i-1)/3)*52,152,46,P[2],R(function()aP.command.order(j,P[1])end))end
a.btn(8,598,464,56,b(-7545),R(function()aP.command.night(j)end))end
end,
[4]=function(y,b,ae,a,l,v)
return function(c)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(-3807);return false end
local Z=y.inArmy()local ac=not Z and ae.unfit(c,116,24,3)or(ae.has(c,'blind')or c.traits.lame)and b(-7444)
if ac then return b(-7560)..ac..b(-7561)end
if y.f then return''end
local aI,bR=nil,c.cash
if not Z and a.Jobs.current then aI=a.Jobs.current;a.Jobs.quit();aI.shiftsDone,aI.owed=0,0;c.cash=bR end
y.f={r=Z or c.mil or(c.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=aI,debt=c.rentDebt,cid=l.S(a.hero),q=v(3),was=Z}a.screen='front'return b(-7562)
end
end,
[5]=function(y,a,o)
return function(c,I)local h=y.f
local aj=a.noEvents;a.noEvents=true
local T,bE,aG=a.Week.newLedger(c),a.Jobs.current,c.cash
if h.was then a.Jobs.current=nil end
for ah=1,I do
c.satiety=o(c.satiety,60);c.energy=o(c.energy,60);c.illness=0;c.health=o(c.health,45)
T.stopReason=nil;c.cash,c.rentDebt=o(c.cash,aG),h.debt
if a.Week.passNight(T,'dorm')=='dead'then break end
end
if h.was then a.Jobs.current=bE end
a.noEvents=aj
end
end,
[6]=function(y,L,aQ,ab,a,M,bM)
return function()local h,c=y.f,a.person
if not h or h.over then return false end
if y.fighting()then a.screen='hands';return true end
return L.tx(function()bM(c,19)if not c.alive then y.f=nil;a.screen='bio_end';return true end
c.energy,c.satiety=90,80
if aQ.cur and not aQ.cur.stars then aQ.cur=nil end
local bN=ab.craftLevel(c,24)return aQ.gig(h.r>=119 and'command'or'soldier',{id='front',lv=M(h.n-(bN>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[7]=function(y,ab,b,ae,aF,x,a,M,v,a9,o)
return function(j,ad)
local h,c=y.f,a.person
if not h then return''end
local B={}h.sum=h.sum+ad;h.n=h.n+1;h.q=v(3)c.stress=M((c.stress or 0)+8,0,100);ab.gainCraft(c,24,5+ad*2)if j.k=='soldier'then
c.health=o(12,c.health-j.hit*14)if j.hit>=3 and v(100)<=(a.year<1943 and 14 or 9)then a9(c,b(-7567));return b(-7568)end
local ac=j.hit>=3 and 55 or j.hit==2 and 14 or j.hit==1 and 3 or 0
if v(100)<=ac then
local i=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[v(10)]local f=ae.give(c,i,b(-7569),true);if f then B[#B+1]=f;h.home=1 end
elseif j.hit>=3 then B[#B+1]=b(-7570);a.Body.hurt(c,v(2)==1 and'cut'or'ribs','')end
if j.sv and j.sv>0 and ad>0 then h.med=o(h.med or 0,2)end
if j.hit>=3 and not h.home and v(2)==1 then h.home=1 end
elseif ad==0 and v(100)<=5 then a9(c,b(-7571));return b(-7571)end
if ad==3 then h.med=o(h.med or 0,h.r>=119 and 3 or 1)end
if ad>=2 and h.r~=118 and h.r~=120 and v(100)<=(ad==3 and 75 or 35)then h.r=h.r+1;B[#B+1]=b(-7572)..x(aF[h.r])..'.'elseif ad==3 and h.r==118 and(c.edu or 1)>=3 and v(3)==1 then h.r=119;B[#B+1]=b(-7573)end
if h.n>3 or h.home then h.over=1 end
local aj=y.war();if aj then aj.tilt=M((aj.tilt or 0)+(ad-1.5)*(h.r>=119 and 6 or 1.5),-25,25)end
return table.concat(B,' ')end
end,
[8]=function(y,L,ab,bv,b,ae,aU,bx,aF,X,x,a,l,o)
return function()local h,c=y.f,a.person;if not h then return false end
return L.tx(function()c.mil=o(c.mil or 0,h.r);c.cash=c.cash+30+(h.r-115)*15;c.rentDebt=h.debt
c.vet={y=a.year,w=c.vet and not y.war()and c.vet.w or 1,m=h.med and 1 or c.vet and c.vet.m or 0,live=y.war()and 1 or nil}if h.med then ab.gainCraft(c,24,4);if h.cid then a.Politics.addFame(h.cid,h.med*5)end end
local f=b(-7574)..x(aF[h.r])..(h.med and b(-7575)..x(aU[h.med])or'')..'.'
bx.add(f,true);a.log(b(-7576),f)if h.job and l.S(a.hero)==h.job.cid and not a.Jobs.current and not ae.unfit(c,h.job.roleId,h.job.craftId,h.job.load)then a.Jobs.current=h.job;c.job,c.jobTitle=h.job.roleId,h.job.posTitle..' · '..(h.job.employer or'');a.err=b(-7577)
elseif h.was and a.Jobs.current then
if ae.unfit(c,h.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(-7578)elseif h.r>h.was then y.promote(h.r)end
end
local aj=y.war();if aj then aj.served=1 end
y.f=nil;a.screen=l.S(a.hero)and'place'or'map'local ac;for ah,i in ipairs({'blind','leg','arm','eye'})do if not ac and ae.has(c,i)and not c.seen1 then ac=i end end
if ac and c.pension then c.seen1=1;X.push('maimed',{n=x(bv[ac][1])..'.'})end
return true
end)end
end,
[9]=function(y,ab,b,aU,bw,u,aF,x,a,l,z)
return function()local h,c=y.f,a.person
if not h then a.screen=l.S(a.hero)and'place'or'map';return end
a.header(b(-7583),b(-7584)..x(aF[h.r])..b(-7585)..h.n-1 ..b(-1745))u.show('front'..z(3,h.n),8,88,471,330,function()u.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});u.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for C=0,2 do for i=0,6 do u.shape(u.oval(276+i*30+C%2*14,292-C*17,17,9,12),C==1 and 3 or 2)end end
for i=0,3 do local m=262+i*64;u.path({m,246,m+20,206});u.path({m+20,246,m,206});u.path({m-8,232,m+60,222});u.path({m-8,218,m+60,234})end
u.solid(62,224,8,76);u.box(40,252,52,48);u.shape({20,252,66,218,112,252},3)
for i=0,2 do local m=330+i*46;for G=0,3 do u.ball(m+G*5,170-G*15-i*6,7+G*3,G%2==0 and 2 or 4,6+G*2)end end
u.path({8,196,90,182,180,190,280,178,380,188,471,180})u.path({120,120,128,112,136,118,144,112,152,120});u.path({176,138,182,132,188,137,194,132,200,138})
for p=0,2 do u.path({8,301+p,471,301+p})end;u.lines(8,304,463,22,5)end)local d=322
if h.over then
d=a.wrap(h.home and b(-7586)or b(-7587),d,444,26,4)+8
if h.med then d=a.wrap(b(-7588)..x(aU[h.med])..'.',d,444,26,2)+6 end
a.btn(8,600,464,70,b(-7589),y.home)return
end
d=a.wrap(x(bw[h.n][h.q]),d,444,26,4)+8
a.wrap(h.r>=119 and b(-7590)or b(-7591),d,444,24,2)
a.text(16,520,b(-1011)..c.health..b(-7592)..ab.craftLevel(c,24),448,18)a.btn(8,552,464,70,y.fighting()and b(-7593)or b(-7594),y.battle)if y.fighting()then return end
a.btn(8,632,464,54,b(-7595),function()a.confirm(b(-7596),b(-7597),y.desert,b(-6052))end)
end
end,
[10]=function(L,ab,b,a,M)
return function(a1,bK,aG,az,bc)
return{a1,function()local c=a.person
if c.cash<aG then a.err=b(-1073)..a.dollars(aG)..'.';return end
if not a.Week.spend(bK)then return end
L.tx(function()c.cash=c.cash-aG
c.stress=M((c.stress or 0)-(az.n or 0),0,100);c.satiety=M(c.satiety+(az.s or 0),0,100)
c.energy=M(c.energy+(az.e or 0),0,100);c.mood=M((c.mood or 60)+(az.m or 0),0,100)if az.h then ab.heal(c,az.h)end
if bc then bc(c)end
a.err=a.err or b(-7845)end)end}end
end,
[11]=function(L,E,b,a,l,R,M,aq,o,D,a5)
return function(i)local c,g=a.person,l.S(a.hero)local q=g and l.Cities()[g];if q and q.ghost then g,q=nil,nil end
local B={}local function w(m)if m and#B<7 then B[#B+1]=m end end
local bo=a.Week.tempo=='hard'and{b(-7846),function()L.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(-7847)end}local aI=a.Jobs.current
if i==4 then
w(bo)if q then
w(R(b(-7848),60,0,{n=10,m=6,s=-2}))w(R(b(-7849)..a.dollars(a.Civic.at(4))..b(-7850),90,a.Civic.at(4),{n=18,m=10,s=12}))
w(R(b(-7851)..a.dollars(a.Civic.at(3))..b(-7852),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if q.class>=2 then w(R(b(-7853)..a.dollars(a.Civic.at(9))..b(-7854),90,a.Civic.at(9),{n=14,m=14,s=65}))end
w(aq(b(-7855),'place',3))else w(R(b(-7856),60,0,{n=7,m=4}))end
w(a5(b(-7857)))
elseif i==3 then
if(c.rations or 0)>0 then w({b(-7858)..c.rations,function()a.UI.eatRation()end})end
if q then
w(R(b(-7859)..a.dollars(a.Civic.at(2))..b(-7860),45,a.Civic.at(2),{s=42,m=5}))
if q.class>=2 then w(R(b(-7853)..a.dollars(a.Civic.at(9))..b(-7861),90,a.Civic.at(9),{s=65,m=14,n=14}))end
w(R(b(-7862),120,0,{s=25,n=-3},function()if E.guest and D()-E.guest<6 then a.person.satiety=o(0,a.person.satiety-25);a.err=b(-7863)else a.err=b(-7864)end;E.guest=D()end))
w(aq(b(-7865),'shop'))end
w(aq(b(-7866),'week_plan'))elseif i==2 then
w(bo)if c.napDay~=D()then w({b(-7867)..(L.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;L.tx(function()c.napDay=D();c.energy=M(c.energy+(L.cfg.napEnergy or 12),0,100)end);a.err=b(-7868)end})end
if q and E.cup~=D()then w(R(b(-7869),15,1,{e=8,n=-4},function()E.cup=D()end))end
w({b(-7870),function()a.Week.advanceTurn(1)end})
w(a5(b(-7871)))if g and c.housing~='own'then w(aq(b(-7872),'housing'))end
else
if(c.meds or 0)>0 and(c.illness or 0)>0 then w({b(-7873)..c.meds,function()a.UI.takeMeds()end})end
w(aq(b(-7874),'body'))if q then w(aq(b(-471),'clinic'))end
if q and E.walk~=D()then w(R(b(-7875),60,0,{h=2,n=4},function()E.walk=D()end))end
w(a5(b(-7876)))w(aq(b(-7877),'week_plan'))end
return B
end
end,
[12]=function(b,e,a,M,K,o,z)
return function(d,aJ)e.sum=M(e.sum,0,o(0,aJ))a.box(8,d,464,56);a.bold(16,d+12,a.dollars(e.sum),448,30,true)local function O(j,C,an,a1,bD)a.btn(8+j*93,d+62+C*54,an,50,a1,bD)end
local function w(G)return function()e.sum=z(aJ,e.sum*(G=='00'and 100 or 10)+(tonumber(G)or 0))end end
for C=0,2 do for j=0,2 do local G=tostring(C*3+j+1);O(j,C,89,G,w(G))end end
O(0,3,89,'0',w('0'));O(1,3,89,'00',w('00'));O(2,3,89,b(-7938),function()e.sum=K(e.sum/10)end)
O(3,0,182,b(-7939),function()e.sum=aJ end)O(3,1,182,b(-7940),function()e.sum=K(aJ/2)end)O(3,2,182,b(-7941),function()e.sum=K(aJ/10)end)O(3,3,182,b(-7942),function()e.sum=0 end)
return d+62+4*54+4
end
end,
[13]=function(L,b,s,e,t,a,K,o,z)
return function(g,k)local c=a.person
local ah,S=t.ensureCityGov(g)k=K(k)if t.mayorCid~=g or k<1 then return false,b(-7943)end
if k>S then return false,b(-7944)end
return L.tx(function()local _=k/o(1,S)t.treasury[g]=S-k;c.cash=c.cash+k
s.took=s.took+k;s.susp=z(100,s.susp+e.noise(S,k))
c.stress=z(100,(c.stress or 0)+4+K(_*14))if _>=0.3 then t.changeApproval(g,-K(_*20))end
a.err=_>=0.8 and b(-7945)
or _>=0.3 and b(-7946)or _>=0.05 and b(-7947)
or b(-7948)a.log(b(-7949),b(-7950)..a.dollars(k)..'.')return true
end)end
end,
[14]=function(l)
return function(g)local a_,m,d=l.Cities()[g].country,l.xy(l.cityHex(g))local aX={}for i,q in ipairs(l.Cities())do
if q.country~=a_ and not q.ghost then
local J,P=l.xy(l.cityHex(i));local F=(J-m)^2+(P-d)^2
local G=aX[q.country]if not G or F<G[2]then aX[q.country]={i,F}end
end
end
local B={}for ah,G in pairs(aX)do B[#B+1]=G end
table.sort(B,function(J,P)return J[2]<P[2]or J[2]==P[2]and J[1]<P[1]end)for i=1,#B do B[i]=B[i][1]end
while#B>3 do B[#B]=nil end
return B
end
end,
[15]=function(L,b,A,s,e,t,aV,a,l,v,K,z,bL,D)
return function(g,i,as)local c=a.person
if t.mayorCid~=g or l.S(a.hero)~=g then return false,b(-7958)end
if not l.Cities()[as or 0]then return false,b(-7959)end
local ay,aT,W=e.fare(i,g),e.chance(i),s.took
if c.cash<ay then return false,b(-1073)..a.dollars(ay)..'.'end
if not a.Week.spend(240)then return false,a.err end
return L.tx(function()c.cash=c.cash-ay;c.stress=z(100,(c.stress or 0)+15)local ai=W>0 and b(-4126)or b(-7960)local aH,I=120+K(z(W,4000000)/4),W>0 and e.term(g,W)or 14
local a_=l.Cities()[g].country
if a.Odds.hit(aT)then
e.owe(g,W)bL(as)local n=A.openCase(g,ai,aH,I,7);if a.Code.grand(g,W)then n.grand=1 end
s.fall(b(-7961))
t.addFame(g,-60)if W>0 then aV.hunt={a_,W,D()+25+v(40)}end
if a.Past then a.Past.add(b(-7962)..l.title(l.Cities()[as])..', '..a.dollars(W)..'.',true)end
a.err=b(-7963)..l.title(l.Cities()[as])..b(-7964)
a.log(b(-7965),a.err)a.screen='place'else
e.owe(g,W);e.seize()local n=A.openCase(g,ai,aH,I,3);if a.Code.grand(g,W)then n.grand=1 end
s.fall(b(-7966))
t.addFame(g,-40)a.err=i==1 and b(-7967)
or i==2 and b(-7968)or b(-7969)
a.log(b(-7965),a.err)a.screen='place'end
return true
end)end
end,
[16]=function(b,e,t,aV,x,a,l,o,z,N,br)
return function(g,k)local aM=e.given(g)local am=o(k>=20 and 1 or 0,N(br(g,aM+k))-N(br(g,aM)))
if aM>0 and k<20 then am=0 end
local bS=e.rank(g,aM)aV.g[g]=aM+k
t.addFame(g,am)if t.mayorCid==g then t.changeApproval(g,z(15,N(am/2)))end
local C=e.rank(g)if C and C~=bS then
a.log(b(-7984),l.title(l.Cities()[g])..': '..x(C[2])..'.')
if a.Past then a.Past.add(b(-7985)..l.title(l.Cities()[g])..': '..x(C[2])..'.')end
return am,C
end
return am
end
end,
[17]=function(L,bu,b,s,e,t,x,av,a,l,K,o,z,N)
return function(g,at,k)local c=a.person
k=K(k)if k<1 then return false,b(-7943)end
if k>c.cash then return false,b(-1071)end
local ah,S=t.ensureCityGov(g)return L.tx(function()c.cash=c.cash-k
local f
if at=='town'then
t.treasury[g]=S+k
if t.mayorCid==g and s.took>0 then
local P=z(k,s.took);s.susp=o(0,s.susp-N(40*P/s.took));s.took=s.took-P
f=b(-7994)else f=b(-7995)..a.dollars(k)..'.'end
elseif at=='poor'then
if a.Power then a.Power.honor=a.Power.honor+z(5,1+K(k/200))end
c.mood=z(100,(c.mood or 60)+z(15,3+K(k/100)));c.stress=o(0,(c.stress or 0)-z(12,2+K(k/100)))local bJ=K(k/o(0.2,t.flow(g).wage/60))f=b(-7996)..a.num(bJ)..b(-7997)
else
local an=e.weeks(g,at,k)if an>=1 then
local J=t.acts[g]or{};t.acts[g]=J
local ar=J[at]J[at]={o(ar and ar[1]or 0,an>=26 and 2 or 1),z(104,(ar and ar[1]>0 and ar[2]or 0)+an)}bu.refresh();av.touch()f=b(-7998)..J[at][2]..'.'
else f=({care=b(-7999),edu=b(-8000),clean=b(-8001)})[at]end
end
local am,C=e.note(g,k)a.err=f..(am>0 and b(-8002)..am..'.'or'')..(C and b(-8003)..x(C[2])..'.'or'')a.log(b(-8004),l.title(l.Cities()[g])..': '..a.dollars(k)..'. '..f)e.sum=0
return true
end)end
end,
[18]=function(b,s,e,t,x,av,a,l,o,bm,aE)
return function(g,q)
local h=t.flow(g)local bq,S=t.ensureCityGov(g)local bn,bT,bk=t.cityBudgetNumbers(g)local Z=av.revenue(g)local aZ=bn-o(0,Z)local aW=h.people+h.firms+h.land
a.header(b(-8005),l.title(q)..b(-8006)..e.short(S))
local d=78
a.bold(16,d,b(-8007)..e.short(bn),448,21);d=d+32
aE(d,b(-8008)..bm(bq*0.6),e.short(aZ*h.people/aW),a.num(h.work)..b(-8009)..a.dollars(h.wage));d=d+50
aE(d,b(-8010)..bm(bq*0.25),e.short(aZ*h.firms/aW),b(-8011)..a.num(q.firms or 0)..b(-8012)..e.short(h.sales));d=d+50
aE(d,b(-8013),e.short(aZ*h.land/aW));d=d+28
if Z>0 then aE(d,b(-8014),e.short(Z));d=d+28 end
a.line(16,d+2,464,d+2);d=d+12
a.bold(16,d,b(-8015)..e.short(bT),448,21);d=d+32
for ah,ak in ipairs(s.LINES)do
a.card(8,d-4,464,38,function()e.mode,e.arg,e.up='line',ak[1],'flow'end)
a.text(18,d+4,x(ak[2]),270,18);a.bold(300,d+4,e.short(s.cost(g,ak)),130,19,true);a.bold(448,d+2,'›',20,22)d=d+42
end
if Z<0 then aE(d,b(-8014),e.short(-Z));d=d+28 end
if s.debt>0 and t.mayorCid==g then aE(d,b(-8016),e.short(s.debtWk or 0));d=d+28 end
a.bold(16,d+4,b(-8017)..(bk>=0 and'+'or'')..e.short(bk),448,20)end
end,
[19]=function(b,s,e,t,by,x,a,l,a2)
return function(g,q)local ak=a2(e.arg)or s.LINES[1]local O=ak[1]a.header(x(ak[2]),l.title(q)..b(-8018)..s.level(g,O)..'%')
a.bold(16,80,b(-8019)..a.dollars(s.cost(g,ak)),448,24)local d=124
if s.cost(g,ak)==0 then d=a.wrap(b(-8020),d,444,24)
else for i,p in ipairs(by[O])do
local k,bP,aa=e.staff(g,O,i)a.card(8,d,464,74)a.bold(18,d+9,x(p[1]),300,20);a.bold(322,d+9,e.short(aa),140,20,true)a.text(18,d+42,k and(a.num(k)..b(-8021)..a.dollars(bP)..b(-8022))or b(-8023),440,18)
d=d+82
end end
a.wrap(b(-8024)..a.dollars(t.flow(g).wage)..b(-8025),d+8,444,24)end
end,
[20]=function(b,s,e,t,a,o,a4,aL)
return function(g,q)
local ah,S=t.ensureCityGov(g)S=o(0,S)a.header(b(-8026),b(-8027)..a.dollars(S))local d=a.wrap(s.took>0 and b(-8028)..a.dollars(s.took)..'. '..b(-8029)or b(-8030),80,444,25,3)+8
d=a4(d,S)local k=e.sum
local _=k/o(1,S)a.bold(16,d+6,k<1 and' 'or _>=0.5 and b(-8031)or _>=0.15 and b(-8032)or _>=0.03 and b(-8033)or b(-8034),448,19)
a.btn(8,d+38,464,64,k>0 and b(-8035)..a.dollars(k)or b(-8036),function()if k<1 then a.err=b(-8037);return end
a.confirm(b(-8035)..a.dollars(k)..'?',b(-8038)..a.Code.threat(g,s.took+k)..b(-8039),aL(function()local bl,bI=e.steal(g,k);if bl then e.sum=0 end;return bl,bI end),b(-8040))
end)end
end,
[21]=function(a6,b,e,x,a,a2,o,a4,aL)
return function(g,q)local c=a.person
local C=e.rank(g)a.header(b(-8041),b(-3065)..a.dollars(c.cash)..(e.given(g)>0 and b(-8042)..e.short(e.given(g))or''))
if C then a.text(16,112,b(-8043)..x(C[2]),448,19)else a.text(16,112,b(-8044),448,19)end
local bj={}for i,aA in ipairs(a6)do bj[i]=x(aA[2])end
a.tabs(bj)local aA=a6[a.filter]local d=a.wrap(x(aA[3]),210,444,24,2)+8
d=a4(d,o(0,c.cash))local an=e.weeks(g,aA[1],e.sum)if a2(aA[1])and e.sum>0 then a.text(16,d+2,an>=1 and b(-8045)..an or b(-8046),448,18)end
a.btn(8,d+30,464,62,e.sum>0 and b(-8047)..a.dollars(e.sum)or b(-8036),aL(function()return e.give(g,aA[1],e.sum)end))end
end,
[22]=function(b,s,e,x,a,l,bz,M,aL)
return function(g,q)
local c=a.person
a.header(b(-4163),b(-8051)..a.dollars(c.cash)..b(-8052)..e.short(s.took))local d=78
local aS=e.havens(g)if#aS==0 then a.wrap(b(-8053),d,444,26);return end
e.to=M(e.to or 1,1,#aS)a.bold(16,d,b(-8054),448,20);d=d+30
for i,j in ipairs(aS)do
a.card(8,d,464,54,function()e.to=i end)if e.to==i then a.ink(8,d,8,54)end
a.bold(26,d+5,l.title(l.Cities()[j]),430,19);a.text(26,d+29,l.title(l.Countries()[l.Cities()[j].country]),430,16)
d=d+60
end
a.bold(16,d+4,b(-8055),448,20);d=d+34
for i,G in ipairs(bz)do
a.card(8,d,464,92,function()e.way=i end)if e.way==i then a.ink(8,d,8,92)end
local ay=e.fare(i,g)a.bold(26,d+6,x(G[1]),430,19)a.wrapAt(x(G[3]),26,d+29,430,19,2)a.text(26,d+69,b(-8056)..e.chance(i)..'% · '..(ay>0 and a.dollars(ay)or b(-8057)),430,16)
d=d+98
end
a.btn(8,d+2,464,56,b(-8058),function()local as=aS[e.to]a.confirm(b(-8059),l.title(l.Cities()[as])..'. '..b(-8060)..e.chance(e.way)..b(-8061),aL(function()return e.flee(g,e.way,as)end),b(-8058))
end)end
end,
[23]=function(e,t,av,a,l,ba,bF)
return function()local g=e.mode=='great'and e.arg and e.arg.c or(e.mode=='flow'or e.mode=='line')and(t.mayorCid>0 and t.mayorCid or av.cid)or l.S(a.hero)if e.mode=='flow'and e.back and e.back[1]=='town_sum'then g=av.cid or g end
local q=g and l.Cities()[g]
if not q or q.ghost or not ba[e.mode or'']or(e.mode=='steal'or e.mode=='flee')and t.mayorCid~=g then a.screen=a.hero and l.S(a.hero)and'place'or'map';return end
ba[e.mode](g,q)if a.screen~='purse'then return end
a.bottom(function()if e.mode=='line'and e.up then e.mode,e.up=e.up,nil else bF()end end)
end
end,
[24]=function(a)
return function(aw)aw=aw or 1
local function C(G,k)return a.roll(aw*131+17,870+G,k)end
local f=C(1,10)local Y=f<=3 and 1 or f<=7 and 2 or 3
local p=C(2,10)
local aB=p<=2 and 1868+C(3,50)or p<=8 and 1920+C(3,75)or 9999
if Y==3 then aB=aB+25 elseif Y==1 then aB=aB-15 end
local bG=not(Y==1 and a.year>=1975)return{harsh=Y,death=a.year<aB,gone=aB,life=bG,top=Y==1 and 21 or Y==2 and 25 or 30,
k=Y==1 and 0.7 or Y==2 and 1 or 1.4,board=Y==1 and 12 or Y==2 and 18 or 25}end
end,
[25]=function(A,r,a,l,K,aC,o,z,D,N)
return function(g,ai,aH,I,bB)local i=aC(ai)
if i then I=o(I,i[2])end
local c=a.person
I=N(I*(1+0.25*z(4,r.terms)))if c and(c.probation or 0)>D()then I=I+o(10,K(I/4));c.probation=nil end
if a.Mayor then a.Mayor.onCase(ai,I)end
local q=l.Cities()[g]local aw=q and q.country or 1
local n=A.legalCase
if n and n.country==aw then
if not n.charge:find(ai,1,true)then n.charge=n.charge..', '..a.lower(ai)end
n.fine=n.fine+aH
n.prisonDays=o(n.prisonDays,I)+K(z(n.prisonDays,I)/2)else
n={country=aw,cid=g,charge=ai,dueDay=D()+(bB or 3),fine=aH,prisonDays=I,hasLawyer=false}
A.legalCase=n
end
if i and i[3]==1 then n.kills=(n.kills or 0)+1 end
if i and i[3]==2 and a.Army and a.Army.war()then n.war=1 end
return n
end
end,
[26]=function(E,A,r,X,a,v,aC,D)
return function(c,I,aC,n)A.prisonDays=I;A.servedDays=0
c.traits=c.traits or{};c.traits.record=true
A.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
r.enter(I)r.kind,r.kills,r.crime,r.co,r.day=aC,n.kills,n.charge,n.country,D()r.kill=aC=='death'and D()+90+v(60)or nil
r.app,r.beg=nil,nil
X.push('law_said',{m=n.charge,s=aC or E.span(I),d=I})
if#X.q>1 then table.insert(X.q,1,table.remove(X.q))end
end
end,
[27]=function(E,aO,b,A,au,r,a,ag,v,a0,bH,o,z,D,N,al)
return function(c,T)local n=A.legalCase
local U=E.law(n.country)
if au.hit((A.mercy(n)))then
A.legalCase=nil;au.xp(6)if a.Purse then a.Purse.clear()end
return al(T,b(-8066)..n.charge..b(-8067))
end
local F=N(n.prisonDays*U.k*E.soft(n)*(0.75+v(50)/100))local bA=E.capital(n,U)local bC=not c.probation and r.terms==0 and not(c.traits and c.traits.record)if bA and v(100)<=(U.harsh==3 and 60 or 35)*E.soft(n)+((n.kills or 0)>=2 and 20 or 0)then a0(c,aO,'death',n);return al(T,b(-8068))end
if U.life and(F>U.top*ag or v(100)<=bH(n,U)*E.soft(n))then a0(c,aO,'life',n);return al(T,b(-8069))end
F=z(F,U.top*ag)if bC and F<=90 and c.cash<n.fine then
A.legalCase=nil;c.probation=D()+180
return al(T,b(-8070))elseif c.cash>=n.fine and F<=21 or n.hasLawyer and F<=120 and a.roll(n.cid,D(),10)<=A.countryLaw(n.country).courtIndep then
local k=z(c.cash,F<=21 and n.fine or n.fine+F*4)c.cash=c.cash-k;A.legalCase=nil
return al(T,b(-8071)..a.dollars(k)..'.')end
a0(c,o(1,F),nil,n)al(T,b(-8072)..E.span(F)..b(-8073))
end
end,
[28]=function(L,E,b,A,au,r,a,ag,ax,v,o,D,N)
return function(bp)local c=a.person
if r.app then return false,b(-8100)end
if not r.kind and D()-(r.day or-99)>31 then return false,b(-8101)end
local ap=E.appealFee(bp)if c.cash<ap then return false,b(-1073)..a.dollars(ap)..'.'end
return L.tx(function()
c.cash=c.cash-ap;r.app=1
local k=E.appealOdds(bp)if not au.hit(k)then a.err=b(-8102);a.log(b(-1008),a.err);return true end
local U=E.law(r.co)
if r.kind=='death'and U.life then r.kind,r.kill='life',nil;a.err=b(-8103);a.log(b(-1008),a.err)elseif r.kind then ax(N(U.top*ag*0.8),b(-8104)..E.span(N(U.top*ag*0.8))..'.')
else local F=o(1,N(A.prisonDays*(0.45+v(30)/100)));ax(F,b(-8105)..E.span(F)..'.')end
return true
end)end
end,
[29]=function(aO,b,A,r,X,a,ag,ax,v,o,D,N,al)
return function(c,T)if r.kind then A.prisonDays=aO end
if r.kill then
if D()>=r.kill-1 and not r.eve and not a.noEvents then r.eve=1;X.push('law_eve',{})end
if D()>=r.kill and not(X.q[1]and X.q[1].k=='law_eve')then
r.kill=nil
if v(100)<=8 then r.kind='life';al(T,b(-8111));return end
c.alive=false;c.health=0;c.deathCause='verdict';A.prisonDays=0
A.checkDeathBio()return
end
end
if r.served%90==0 and r.served>0 and v(28)==1 and r.kind~='death'then
if r.kind=='life'then ax(20*ag,b(-8112))
elseif(r.kills or 0)>0 then ax(o(1,N(A.prisonDays*0.8)),b(-8113))else ax(A.prisonDays<ag and 1 or N(A.prisonDays*0.6),b(-8114))end
if T then T.stopReason=a.err end
end
end
end}