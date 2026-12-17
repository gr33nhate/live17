return{[1]=function(aD,aw,T,C,as,y,E)
return function(i)i.aim,i.sh={},{}for h,J in ipairs(i.ne)do
if J[2]==1 then
if J[3]>0 then J[3]=J[3]-1
else
local bY,de=i.x,i.y
if C(5)<=2 and#i.fr>0 then local j=i.fr[C(#i.fr)];if j[3]==1 then bY,de=j[1],j[2]end end
if C(2)==1 then for c=2,aw do i.aim[as(bY,c)]=h end;if i.lv>1 then local l=bY+(C(2)==1 and 1 or-1);if l>=1 and l<=aD then for c=2,aw do i.aim[as(l,c)]=h end end end
else local B=T(de-C(2)+1,2,aw);for q=y(1,bY-2),E(aD,bY+2)do i.aim[as(q,B)]=h end end
end
end
end
for W=1,i.lv do if C(3)>1 then local q,c=T(i.x+C(5)-3,1,aD),T(i.y+C(4)-3,2,aw-1);i.sh[#i.sh+1]=as(q,c)end end
end
end,
[2]=function(ak,du,b,aD,aw,ap,w,T,C,bf,as,cw,E,cA,dj)
return function(i)
if i.stars then return end
local p=as(i.x,i.y)local c5=i.low
for W,l in ipairs(i.sh)do
if l==p and not i.stars then if C(100)<=(i.m[p]==1 and 55 or c5 and 60 or 85)then if dj(i,b(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for W,j in ipairs(i.fr)do if j[3]==1 and as(j[1],j[2])==l and C(100)<=65 then j[3]=0 end end
if l>aD and l<=aD*(aw-1)then i.m[l]=1 end
end
if i.aim[p]and i.m[p]~=1 and i.y<aw then
if C(100)<=T((c5 and 32 or 78)-(ap.s(3)-5)*4,10,92)then if dj(i,w(du[E(2,i.hit+1)]))then return end else i.msg=i.msg or b(false,'The bullets passed close by, with great interest.')end
end
for W,j in ipairs(i.fr)do if j[3]==1 and j[2]>1 then
local r=as(j[1],j[2])if i.aim[r]and i.m[r]~=1 and j[2]<aw and C(100)<=45 then j[3]=0
else
local ag=j[2]-1
if ag==1 and cA(i,j[1],1)then
elseif not cw(i,j[1],ag)and not(j[1]==i.x and ag==i.y)and C(10)<=(i.m[r]==1 and 5 or 8)and i.m[as(j[1],ag)]~=2 then j[2]=ag
elseif i.m[as(j[1],ag)]==2 and C(2)==1 then i.m[as(j[1],ag)]=0 end
end
end end
i.low=nil;i.t=i.t-1
if i.y==1 then
local ag=0;for W,j in ipairs(i.fr)do if j[3]==1 then ag=ag+1 end end
local k=(i.hit==0 and 2 or i.hit==1 and 1 or 0)+(ag>=2 and 1 or 0)+(i.sv>0 and 1 or 0)bf(k>=3 and 3 or k>=1 and 2 or 1,b(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ag..b(false,' of 3.'));return
end
if i.t<=0 then bf(1,b(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
ak.soldier.aim(i)end
end,
[3]=function(b,ap,a,b0,C,as,cw,y,cA,br)
return function(i,q,c)
i.msg=nil
local J=cA(i,q,c)if J then
local e=i.ne[J]if y(b0(q-i.x),b0(c-i.y))<=2 and i.gr>0 then i.gr=i.gr-1
if C(100)<=70+ap.s(3)*3 then e[2]=0;for p,h in pairs(i.aim)do if h==J then i.aim[p]=nil end end;i.msg=b(false,'The grenade fell true. The gun fell silent for good.')else i.msg=b(false,'The grenade went over. One could hear their surprise.')end
elseif C(100)<=42+ap.s(6)*5 then e[3]=1;for p,h in pairs(i.aim)do if h==J then i.aim[p]=nil end end;i.msg=b(false,'The gunner ducked. A move of silence.')else i.msg=b(false,'Missed. The gunner waved.')end
return br(i)end
local j=cw(i,q,c)if y(b0(q-i.x),b0(c-i.y))>1 then a.err=b(false,'Only to a neighbouring square.');return end
if j then
if i.fr[j][3]==0 then i.fr[j][3]=1;i.sv=i.sv+1;i.msg=b(false,'Bandaged. He said he owed you a beer.');return br(i)end
a.err=b(false,'One of yours is there.');return
end
if q==i.x and c==i.y then i.low=1;return br(i)end
if i.m[as(q,c)]==2 then i.m[as(q,c)]=0;i.msg=b(false,'The wire rang and parted.');return br(i)end
i.x,i.y=q,c;br(i)
end
end,
[4]=function(aJ,aZ,ak,b,aD,aw,a,a0,aQ,ah,bf,H,cY,as,K,br)
return function(i,c)local m=a.oy;a.oy=0
a.box(a0-2,aQ-2,aZ*aD+4,aJ*aw+4);a.box(a0-3,aQ-3,aZ*aD+6,aJ*aw+6)for h,av in ipairs({aQ+aJ-7,aQ+aJ*(aw-1)+4})do
local d={};for e=0,14 do d[#d+1]=a0+e*32;d[#d+1]=av+(e%2)*4 end;a.g:polyline(d);for t=1,#d,2 do d[t+1]=d[t+1]+3 end;a.g:polyline(d)
end
for av=1,aw do for q=1,aD do
local p=as(q,av);local D,ab=a0+(q-0.5)*aZ,aQ+H((av-0.5)*aJ)if i.aim[p]and av<aw then for e=0,5 do a.line(D-30+e*10,ab+20,D-20+e*10,ab-20)end end
if i.m[p]==1 then local d,B={},{};for e=0,10 do local r=e*0.6283;d[#d+1]=K(D+math.cos(r)*25);d[#d+1]=K(ab+3+math.sin(r)*14);B[#B+1]=K(D+math.cos(r)*17);B[#B+1]=K(ab+5+math.sin(r)*8)end;a.cut(D-17,ab-6,34,18);a.g:polyline(d);a.g:polyline(B)
elseif i.m[p]==2 then for e=-1,1 do a.line(D+e*18-8,ab-8,D+e*18+8,ab+8);a.line(D+e*18+8,ab-8,D+e*18-8,ab+8)end;a.line(D-28,ab,D+28,ab)end
end end
for W,l in ipairs(i.sh)do local q,av=(l-1)%aD+1,H((l-1)/aD)+1;local D,ab=a0+(q-0.5)*aZ,aQ+H((av-0.5)*aJ);for B=17,18 do local d={};for e=0,12 do d[#d+1]=K(D+math.cos(e*0.5236)*B);d[#d+1]=K(ab+math.sin(e*0.5236)*B)end;a.g:polyline(d)end;a.ink(D-2,ab-21,4,8);a.ink(D-2,ab+14,4,8);a.ink(D-22,ab-2,8,4);a.ink(D+14,ab-2,8,4)end
for W,J in ipairs(i.ne)do local D,ab=a0+(J[1]-0.5)*aZ,aQ+aJ/2
if J[2]==1 then a.ink(D-20,ab-8,40,14);a.cut(D-12,ab-3,24,4);a.ink(D-3,ab+4,6,12);if J[3]>0 then a.cut(D-18,ab-6,36,3)end else a.line(D-18,ab-8,D+18,ab+8);a.line(D+18,ab-8,D-18,ab+8)end
end
for W,j in ipairs(i.fr)do cY(a0+(j[1]-0.5)*aZ,aQ+H((j[2]-0.5)*aJ),false,j[3]==0)end
cY(a0+(i.x-0.5)*aZ,aQ+H((i.y-0.5)*aJ),true)for av=1,aw do for q=1,aD do a.hit(a0+(q-1)*aZ,aQ+(av-1)*aJ,aZ,aJ,ah(function()ak.soldier.tap(i,q,av)end),q..':'..av)end end
a.oy=m
a.bold(16,446,b(false,'Wounds: ')..i.hit..b(false,' of 3'),170,18);a.text(186,447,b(false,'until dusk ')..i.t..b(false,' · grenades ')..i.gr,240,17)
a.wrap(i.msg or b(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)a.btn(8,552,228,56,b(false,'Lie down'),ah(function()i.msg=nil;i.low=1;br(i)end))
a.btn(244,552,228,56,b(false,'Crawl back'),ah(function()bf(0,b(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
end,
[5]=function(ak,b,ca,ap,C,bf,y,E,K)
return function(i)local aK={}local function bS(h)return b(false,'Sector ')..h..': 'end
local c1=K((ap.s(4)-5)/3)for h,l in ipairs(i.s)do
local bx=ca[l.t][2]if l.atk then
local r,n=l.u+C(3)-1+(l.fire and 1 or 0)+y(0,c1),l.e+(l.hit and 0 or bx)+C(3)-1
if l.e==0 or r>n then l.p=l.p+1;l.e=y(0,l.e-1);if l.e>0 and C(3)==1 then l.u=l.u-1;i.lost=i.lost+1 end;l.dig=nil;aK[#aK+1]=bS(h)..b(false,'moved forward.')
else local k=n-r>=3 and 2 or 1;k=E(k,l.u);l.u=l.u-k;i.lost=i.lost+k;if r==n then l.e=y(0,l.e-1)end;aK[#aK+1]=bS(h)..b(false,'the attack failed.')end
elseif l.hit then
local r,n=l.e+C(3)-1,l.u>0 and l.u+bx+(l.dig and 1 or 0)+C(3)-1+y(0,c1)or 0
if l.u==0 then l.p=l.p-2;aK[#aK+1]=bS(h)..b(false,'the enemy walked through an empty place.')elseif r>n then l.p=l.p-1;l.u=l.u-1;i.lost=i.lost+1;l.dig=nil;aK[#aK+1]=bS(h)..b(false,'fell back.')else l.e=y(0,l.e-1);aK[#aK+1]=bS(h)..b(false,'the blow was beaten off.')end
end
l.atk,l.fire=nil,nil
end
if i.er>0 and C(3)>1 then i.er=i.er-1;local by=1;for h,l in ipairs(i.s)do if l.e<i.s[by].e then by=h end end;i.s[by].e=i.s[by].e+1;if i.s[by].see then i.s[by].see=nil end end
local af,dh,c3=0,nil,nil
for W,l in ipairs(i.s)do af=af+l.p;if l.p>=3 then dh=1 elseif l.p<=-3 then c3=1 end end
local aI=b(false,' Battalions that did not return: ')..i.lost..'.'i.log=aK;i.d=i.d+1;i.o=3;i.sum=af
if c3 then bf(0,b(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..aI)
elseif dh then bf(i.lost<=3 and 3 or 2,b(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..aI)elseif i.d>6 then bf(af>=3 and 3 or af>=1 and 2 or af>=-1 and 1 or 0,(af>=1 and b(false,'The line moved forward. On the map it is the width of a pencil.')or af>=-1 and b(false,'Everything stayed almost where it was. Except the people.')or b(false,'The line went back. A dry telegram came for you.'))..aI)
else ak.command.plan(i)end
end
end,
[6]=function(_)
return function(v,q,c)if v==2 then for h=0,4 do local r,Q=q+({-28,-10,8,26,-1})[h+1],c+({0,-5,2,-3,9})[h+1];_.shape({r-8,Q+8,r,Q-10,r+8,Q+8},3)end
elseif v==3 then for h=0,2 do _.path({q-34+h*8,c+10-h*8,q-14+h*4,c-2-h*6,q+14-h*4,c-2-h*6,q+34-h*8,c+10-h*8})end
elseif v==4 then for t=-1,1,2 do _.path({q-45,c+t*5,q-22,c-5+t*5,q,c+3+t*5,q+22,c-5+t*5,q+45,c+t*5})end
elseif v==5 then _.house(q-18,c+10,18,14);_.house(q+14,c+10,22,16)end
end
end,
[7]=function(ak,b,ca,cL,ba,_,cN,az,w,a,ah,T,H,cV,c0)
return function(i,c)local at='';for W,l in ipairs(i.s)do at=at..l.t..':'..l.p..','end
a.text(16,70,b(false,'Day ')..i.d..b(false,' of 6 · orders ')..i.o..b(false,' · reserve ')..i.r..b(false,' · salvoes ')..i.gun,420,17)
_.show('staff'..at,8,112,471,392,function()local d,e={},{}for h,l in ipairs(i.s)do local q,ae=ba+(h-1)*az,cL-l.p*cN;d[#d+1]=q;d[#d+1]=ae;d[#d+1]=q+az;d[#d+1]=ae
for t=0,7 do _.path({q+4+t*11,ae-2,q+10+t*11,ae-10})end
c0(l.t,q+az/2,ae-34);c0(l.t,q+az/2,ae+72)
end
for t=0,2 do local ae={};for p=1,#d,2 do ae[p],ae[p+1]=d[p],d[p+1]+t end;_.path(ae)end
for h=1,4 do for t=0,13 do _.path({ba+h*az,116+t*20,ba+h*az,124+t*20})end end
_.box(ba-3,113,az*5+6,278);_.box(ba-1,115,az*5+2,274)end)local m=a.oy;a.oy=0
for h,l in ipairs(i.s)do
local q,ae=ba+(h-1)*az+az/2,cL-l.p*cN
cV(q,T(ae-66,130,360),(l.see)and tostring(l.e)or'?',false)cV(q,T(ae+34,130,374),tostring(l.u),true)if l.dig then for t=0,4 do a.box(q-34+t*14,ae+8,13,7)end end
if l.atk then for t=-2,2 do a.line(q+32+t,ae+30,q+32+t,ae-14)end;for t=0,9 do a.line(q+32-t,ae-14+t,q+32+t,ae-14+t)end end
if l.hit and l.see then for t=-1,1 do a.line(q-32+t,ae-46,q-32+t,ae+4)end;for t=0,9 do a.line(q-32-t,ae+4-t,q-32+t,ae+4-t)end end
if i.sel==h then for t=1,3 do a.box(ba+(h-1)*az+t,115+t,az-t*2,274-t*2)end end
a.hit(ba+(h-1)*az,114,az,276,ah(function()i.sel=h end),'sector '..h)
end
a.oy=m
local l=i.s[i.sel];local v=ca[l.t]local av=372
a.bold(16,av,b(false,'Sector ')..i.sel..': '..w(v[1])..(v[2]>0 and b(false,', defence +')..v[2]or''),250,18)a.text(266,av+1,l.see and(l.hit and b(false,'the enemy will strike!')or b(false,'the enemy is still'))or b(false,'the enemy is unknown'),200,16)
if#i.log>0 then a.wrap(table.concat(i.log,' '),av+26,444,20,3)else a.wrap(b(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),av+26,444,20,3)end
local dk={{'add',b(false,'Reinforce')},{'back',b(false,'To reserve')},{'see',b(false,'Scout')},{'gun',b(false,'Artillery')},{'dig',b(false,'Dig in')},{'atk',b(false,'Attack')}}
for h,Q in ipairs(dk)do a.btn(8+(h-1)%3*156,466+H((h-1)/3)*52,152,46,Q[2],ah(function()ak.command.order(i,Q[1])end))end
a.btn(8,574,464,60,b(false,'Night: carry out the orders'),ah(function()ak.command.night(i)end))end
end,
[8]=function(ac,b,g,a,o,C)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aV=ac.inArmy()local a1=not aV and g.unfit(d,116,24,3)or(g.has(d,'blind')or d.traits.lame)and b(false,'not taken into the ranks')
if a1 then return b(false,'The medical board looked and sighed: ')..a1..b(false,'. You were sent home.')end
if ac.f then return''end
local bL,ec=nil,d.cash
if not aV and a.Jobs.current then bL=a.Jobs.current;a.Jobs.quit();bL.shiftsDone,bL.owed=0,0;d.cash=ec end
ac.f={r=aV or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bL,debt=d.rentDebt,cid=o.S(a.hero),q=C(3),was=aV}a.screen='front'return b(false,'You were given boots, a spoon and a number. The boots are small.')
end
end,
[9]=function(ac,a,y)
return function(d,an)local j=ac.f
local bd=a.noEvents;a.noEvents=true
local aF,R,bl=a.Week.newLedger(d),a.Jobs.current,d.cash
if j.was then a.Jobs.current=nil end
for W=1,an do
d.satiety=y(d.satiety,60);d.energy=y(d.energy,60);d.illness=0;d.health=y(d.health,45)
aF.stopReason=nil;d.cash,d.rentDebt=y(d.cash,bl),j.debt
if a.Week.passNight(aF,'dorm')=='dead'then break end
end
if j.was then a.Jobs.current=R end
a.noEvents=bd
end
end,
[10]=function(ac,F,aC,ao,a,T,d6)
return function()local j,d=ac.f,a.person
if not j or j.over then return false end
if ac.fighting()then a.screen='hands';return true end
return F.tx(function()d6(d,19)if not d.alive then ac.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if aC.cur and not aC.cur.stars then aC.cur=nil end
local d9=ao.craftLevel(d,24)return aC.gig(j.r>=119 and'command'or'soldier',{id='front',lv=T(j.n-(d9>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[11]=function(ac,ao,b,g,bD,w,a,T,C,cQ,y)
return function(i,a5)
local j,d=ac.f,a.person
if not j then return''end
local X={}j.sum=j.sum+a5;j.n=j.n+1;j.q=C(3)d.stress=T((d.stress or 0)+8,0,100);ao.gainCraft(d,24,5+a5*2)if i.k=='soldier'then
d.health=y(12,d.health-i.hit*14)if i.hit>=3 and C(100)<=(a.year<1943 and 14 or 9)then cQ(d,b(false,'Did not come back from the battlefield.'));return b(false,'The doctors did what they could.')end
local a1=i.hit>=3 and 55 or i.hit==2 and 14 or i.hit==1 and 3 or 0
if C(100)<=a1 then
local h=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[C(10)]local l=g.give(d,h,b(false,'Wounded at the front.'),true);if l then X[#X+1]=l;j.home=1 end
elseif i.hit>=3 then X[#X+1]=b(false,'A month in hospital, and you are whole again.');a.Body.hurt(d,C(2)==1 and'cut'or'ribs','')end
if i.sv and i.sv>0 and a5>0 then j.med=y(j.med or 0,2)end
if i.hit>=3 and not j.home and C(2)==1 then j.home=1 end
elseif a5==0 and C(100)<=5 then cQ(d,b(false,'A shell hit the headquarters.'));return b(false,'A shell hit the headquarters.')end
if a5==3 then j.med=y(j.med or 0,j.r>=119 and 3 or 1)end
if a5>=2 and j.r~=118 and j.r~=120 and C(100)<=(a5==3 and 75 or 35)then j.r=j.r+1;X[#X+1]=b(false,'You are promoted: ')..w(bD[j.r])..'.'elseif a5==3 and j.r==118 and(d.edu or 1)>=3 and C(3)==1 then j.r=119;X[#X+1]=b(false,'You were given a regiment: you are a colonel.')end
if j.n>3 or j.home then j.over=1 end
local bd=ac.war();if bd then bd.tilt=T((bd.tilt or 0)+(a5-1.5)*(j.r>=119 and 6 or 1.5),-25,25)end
return table.concat(X,' ')end
end,
[12]=function(ac,F,ao,al,b,g,cb,bt,bD,U,w,a,o,y)
return function()local j,d=ac.f,a.person;if not j then return false end
return F.tx(function()d.mil=y(d.mil or 0,j.r);d.cash=d.cash+30+(j.r-115)*15;d.rentDebt=j.debt
d.vet={y=a.year,w=d.vet and not ac.war()and d.vet.w or 1,m=j.med and 1 or d.vet and d.vet.m or 0,live=ac.war()and 1 or nil}if j.med then ao.gainCraft(d,24,4);if j.cid then a.Politics.addFame(j.cid,j.med*5)end end
local l=b(false,'The front is behind you. Rank: ')..w(bD[j.r])..(j.med and b(false,', award: ')..w(cb[j.med])or'')..'.'
bt.add(l,true);a.log(b(false,'The army'),l)if j.job and o.S(a.hero)==j.job.cid and not a.Jobs.current and not g.unfit(d,j.job.roleId,j.job.craftId,j.job.load)then a.Jobs.current=j.job;d.job,d.jobTitle=j.job.roleId,j.job.posTitle..' · '..(j.job.employer or'');a.err=b(false,'Your post was kept for you.')
elseif j.was and a.Jobs.current then
if g.unfit(d,j.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(false,'You were seen off from the service with honours and a pension.')elseif j.r>j.was then ac.promote(j.r)end
end
local bd=ac.war();if bd then bd.served=1 end
ac.f=nil;a.screen=o.S(a.hero)and'place'or'map'local a1;for W,h in ipairs({'blind','leg','arm','eye'})do if not a1 and g.has(d,h)and not d.seen1 then a1=h end end
if a1 and d.pension then d.seen1=1;U.push('maimed',{n=w(al[a1][1])..'.'})end
return true
end)end
end,
[13]=function(ac,F,dq,b,ap,bt,a,o)
return function()local j,d=ac.f,a.person;if not j or j.over then return false end
return F.tx(function()local f=j.cid or d.startCid or 1
if j.was and a.Jobs.current then a.Jobs.quit()end
ac.f=nil;a.screen=o.S(a.hero)and'place'or'map'
bt.add(b(false,'Left the front without leave.'),true);d.mil=nil
if ap.hit((ap.sneak(48)))then a.err=b(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');a.Politics.addFame(f,-10)
else a.err=b(false,'A patrol met you at the second barn.');dq.openCase(f,b(false,'Desertion'),60,40,2)end
return true
end)end
end,
[14]=function(ac,ao,b,cb,dA,_,bD,w,a,o,E)
return function()local j,d=ac.f,a.person
if not j then a.screen=o.S(a.hero)and'place'or'map';return end
a.header(b(false,'The front'),b(false,'rank: ')..w(bD[j.r])..b(false,' · battles behind ')..j.n-1 ..b(false,' of 3'))_.show('front'..E(3,j.n),8,88,471,330,function()_.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});_.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for B=0,2 do for h=0,6 do _.shape(_.oval(276+h*30+B%2*14,292-B*17,17,9,12),B==1 and 3 or 2)end end
for h=0,3 do local q=262+h*64;_.path({q,246,q+20,206});_.path({q+20,246,q,206});_.path({q-8,232,q+60,222});_.path({q-8,218,q+60,234})end
_.solid(62,224,8,76);_.box(40,252,52,48);_.shape({20,252,66,218,112,252},3)
for h=0,2 do local q=330+h*46;for e=0,3 do _.ball(q+e*5,170-e*15-h*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
_.path({8,196,90,182,180,190,280,178,380,188,471,180})_.path({120,120,128,112,136,118,144,112,152,120});_.path({176,138,182,132,188,137,194,132,200,138})
for t=0,2 do _.path({8,301+t,471,301+t})end;_.lines(8,304,463,22,5)end)local c=322
if j.over then
c=a.wrap(j.home and b(false,'The war is over for you: a stretcher, a train, white sheets.')or b(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),c,444,26,4)+8
if j.med then c=a.wrap(b(false,'Going home with you: ')..w(cb[j.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b(false,'Home'),ac.home)return
end
c=a.wrap(w(dA[j.n][j.q]),c,444,26,4)+8
a.wrap(j.r>=119 and b(false,'A battle lies ahead. You command the troops.')or b(false,'The attack is in three weeks. Your part is to reach that trench.'),c,444,24,2)
a.text(16,520,b(false,'Health ')..d.health..b(false,' · drill ')..ao.craftLevel(d,24),448,18)a.btn(8,552,464,70,ac.fighting()and b(false,'Back to the battle')or b(false,'Into battle'),ac.battle)if ac.fighting()then return end
a.btn(8,632,464,54,b(false,'Slip away through the wood at night'),function()a.confirm(b(false,'Desert?'),b(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),ac.desert,b(false,'Leave'))end)
end
end,
[15]=function(F,ao,b,a,T)
return function(cv,cz,bl,aR,cS)
return{cv,function()local d=a.person
if d.cash<bl then a.err=b(false,'You need ')..a.dollars(bl)..'.';return end
if not a.Week.spend(cz)then return end
F.tx(function()d.cash=d.cash-bl
d.stress=T((d.stress or 0)-(aR.n or 0),0,100);d.satiety=T(d.satiety+(aR.s or 0),0,100)
d.energy=T(d.energy+(aR.e or 0),0,100);d.mood=T((d.mood or 60)+(aR.m or 0),0,100)if aR.h then ao.heal(d,aR.h)end
if cS then cS(d)end
a.err=a.err or b(false,'That helped.')end)end}end
end,
[16]=function(F,M,b,a,o,ah,T,bn,y,u,cF)
return function(h)local d,f=a.person,o.S(a.hero)local v=f and o.Cities()[f];if v and v.ghost then f,v=nil,nil end
local X={}local function P(q)if q and#X<7 then X[#X+1]=q end end
local dc=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()F.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local bL=a.Jobs.current
if h==4 then
P(dc)if v then
P(ah(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))P(ah(b(false,'Bar · 1 h 30 min, ')..a.dollars(a.Civic.at(4))..b(false,' · nerves -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
P(ah(b(false,'Bath house · 2 h, ')..a.dollars(a.Civic.at(3))..b(false,' · nerves -15, energy +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if v.class>=2 then P(ah(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · nerves -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
P(bn(b(false,'Talk to people · nerves -3'),'place',3))else P(ah(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
P(cF(b(false,'A day of rest · nerves -12')))
elseif h==3 then
if(d.rations or 0)>0 then P({b(false,'Eat a ration · you have ')..d.rations,function()a.UI.eatRation()end})end
if v then
P(ah(b(false,'Canteen · 45 min, ')..a.dollars(a.Civic.at(2))..b(false,' · food +42'),45,a.Civic.at(2),{s=42,m=5}))
if v.class>=2 then P(ah(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · food +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
P(ah(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if M.guest and u()-M.guest<6 then a.person.satiety=y(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;M.guest=u()end))
P(bn(b(false,'Buy food for the road'),'shop'))end
P(bn(b(false,'Eat more every day: the food plan'),'week_plan'))elseif h==2 then
P(dc)if d.napDay~=u()then P({b(false,'Lie down · 2 h · energy +')..(F.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;F.tx(function()d.napDay=u();d.energy=T(d.energy+(F.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if v and M.cup~=u()then P(ah(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()M.cup=u()end))end
P({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
P(cF(b(false,'A day of rest, no shift')))if f and d.housing~='own'then P(bn(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then P({b(false,'Take medicine · you have ')..d.meds,function()a.UI.takeMeds()end})end
P(bn(b(false,'What hurts and how to treat it'),'body'))if v then P(bn(b(false,'See a doctor'),'clinic'))end
if v and M.walk~=u()then P(ah(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()M.walk=u()end))end
P(cF(b(false,'A day in bed')))P(bn(b(false,'Eat better: the food plan'),'week_plan'))end
return X
end
end,
[17]=function(b,a)
return function(d,h)local W,el,cW=a.Week.shelterInfo(d)if h==4 then
local k=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..k..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(d.traits and d.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif h==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif h==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(el))..(type(cW)=='number'and', +'..cW or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
end,
[18]=function(b,bC,w,a,T,H,ef,df,ay)
return function()local d=a.person
local h=T(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),w(bC[h])..': '..df(d,h)..b(false,' of 100'))a.tabs({w(bC[1]),w(bC[2]),w(bC[3]),w(bC[4])})a.box(8,206,464,18);a.ink(10,208,H(460*T(df(d,h),0,100)/100),14)
local c=a.wrap(ay(d,h),232,444,22,4)+8
a.bold(16,c,b(false,'What helps now:'),448,19);c=c+27
for W,B in ipairs(ef(h))do if c+48<=700 then a.btn(8,c,464,48,B[1],B[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[19]=function(b,s,a,T,H,y,E)
return function(c,bO)s.sum=T(s.sum,0,y(0,bO))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(s.sum),448,30,true)local function at(i,B,A,cv,bm)a.btn(8+i*93,c+62+B*54,A,50,cv,bm)end
local function P(e)return function()s.sum=E(bO,s.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for B=0,2 do for i=0,2 do local e=tostring(B*3+i+1);at(i,B,89,e,P(e))end end
at(0,3,89,'0',P('0'));at(1,3,89,'00',P('00'));at(2,3,89,b(false,'Erase'),function()s.sum=H(s.sum/10)end)
at(3,0,182,b(false,'Everything'),function()s.sum=bO end)at(3,1,182,b(false,'Half'),function()s.sum=H(bO/2)end)at(3,2,182,b(false,'One tenth'),function()s.sum=H(bO/10)end)at(3,3,182,b(false,'Clear'),function()s.sum=0 end)
return c+62+4*54+4
end
end,
[20]=function(F,b,Y,s,V,a,H,y,E)
return function(f,k)local d=a.person
local W,aA=V.ensureCityGov(f)k=H(k)if V.mayorCid~=f or k<1 then return false,b(false,'Name the sum.')end
if k>aA then return false,b(false,'The treasury does not hold that much.')end
return F.tx(function()local aG=k/y(1,aA)V.treasury[f]=aA-k;d.cash=d.cash+k
Y.took=Y.took+k;Y.susp=E(100,Y.susp+s.noise(aA,k))
d.stress=E(100,(d.stress or 0)+4+H(aG*14))if aG>=0.3 then V.changeApproval(f,-H(aG*20))end
a.err=aG>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or aG>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or aG>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(k)..'.')return true
end)end
end,
[21]=function(o)
return function(f)local cp,q,c=o.Cities()[f].country,o.xy(o.cityHex(f))local bu={}for h,v in ipairs(o.Cities())do
if v.country~=cp and not v.ghost then
local r,Q=o.xy(o.cityHex(h));local n=(r-q)^2+(Q-c)^2
local e=bu[v.country]if not e or n<e[2]then bu[v.country]={h,n}end
end
end
local X={}for W,e in pairs(bu)do X[#X+1]=e end
table.sort(X,function(r,Q)return r[2]<Q[2]or r[2]==Q[2]and r[1]<Q[1]end)for h=1,#X do X[h]=X[h][1]end
while#X>3 do X[#X]=nil end
return X
end
end,
[22]=function(F,b,Z,Y,s,V,x,a,o,C,H,E,bR,u)
return function(f,h,bs)local d=a.person
if V.mayorCid~=f or o.S(a.hero)~=f then return false,b(false,'You must flee from your own town.')end
if not o.Cities()[bs or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local bv,d8,aO=s.fare(h,f),s.chance(h),Y.took
if d.cash<bv then return false,b(false,'You need ')..a.dollars(bv)..'.'end
if not a.Week.spend(240)then return false,a.err end
return F.tx(function()d.cash=d.cash-bv;d.stress=E(100,(d.stress or 0)+15)local bb=aO>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bH,an=120+H(E(aO,4000000)/4),aO>0 and s.term(f,aO)or 14
local cp=o.Cities()[f].country
if a.Odds.hit(d8)then
s.owe(f,aO)bR(bs)local I=Z.openCase(f,bb,bH,an,7);if a.Code.grand(f,aO)then I.grand=1 end
Y.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
V.addFame(f,-60)if aO>0 then x.hunt={cp,aO,u()+25+C(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..o.title(o.Cities()[bs])..', '..a.dollars(aO)..'.',true)end
a.err=b(false,'The border is behind you. ')..o.title(o.Cities()[bs])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
s.owe(f,aO);s.seize()local I=Z.openCase(f,bb,bH,an,3);if a.Code.grand(f,aO)then I.grand=1 end
Y.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
V.addFame(f,-40)a.err=h==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or h==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
end,
[23]=function(b,s,V,x,w,a,o,y,E,K,dg)
return function(f,k)local aB=s.given(f)local ag=y(k>=20 and 1 or 0,K(dg(f,aB+k))-K(dg(f,aB)))
if aB>0 and k<20 then ag=0 end
local ed=s.rank(f,aB)x.g[f]=aB+k
V.addFame(f,ag)if V.mayorCid==f then V.changeApproval(f,E(15,K(ag/2)))end
local B=s.rank(f)if B and B~=ed then
a.log(b(false,'Gratitude'),o.title(o.Cities()[f])..': '..w(B[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..o.title(o.Cities()[f])..': '..w(B[2])..'.')end
return ag,B
end
return ag
end
end,
[24]=function(F,a_,b,Y,s,V,w,O,a,o,H,y,E,K)
return function(f,aH,k)local d=a.person
k=H(k)if k<1 then return false,b(false,'Name the sum.')end
if k>d.cash then return false,b(false,'Not enough money.')end
local W,aA=V.ensureCityGov(f)return F.tx(function()d.cash=d.cash-k
local l
if aH=='town'then
V.treasury[f]=aA+k
if V.mayorCid==f and Y.took>0 then
local Q=E(k,Y.took);Y.susp=y(0,Y.susp-K(40*Q/Y.took));Y.took=Y.took-Q
l=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else l=b(false,'The treasury received ')..a.dollars(k)..'.'end
elseif aH=='poor'then
if a.Power then a.Power.honor=a.Power.honor+E(5,1+H(k/200))end
d.mood=E(100,(d.mood or 60)+E(15,3+H(k/100)));d.stress=y(0,(d.stress or 0)-E(12,2+H(k/100)))local d0=H(k/y(0.2,V.flow(f).wage/60))l=b(false,'Enough for meals: ')..a.num(d0)..b(false,'. The queue is polite, the soup is thick.')
else
local A=s.weeks(f,aH,k)if A>=1 then
local r=V.acts[f]or{};V.acts[f]=r
local m=r[aH]r[aH]={y(m and m[1]or 0,A>=26 and 2 or 1),E(104,(m and m[1]>0 and m[2]or 0)+A)}a_.refresh();O.touch()l=b(false,'It will last, weeks: ')..r[aH][2]..'.'
else l=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[aH]end
end
local ag,B=s.note(f,k)a.err=l..(ag>0 and b(false,' Fame +')..ag..'.'or'')..(B and b(false,' You now have: ')..w(B[2])..'.'or'')a.log(b(false,'Patron'),o.title(o.Cities()[f])..': '..a.dollars(k)..'. '..l)s.sum=0
return true
end)end
end,
[25]=function(b,Y,s,V,w,O,a,o,y,aW,bz)
return function(f,v)
local j=V.flow(f)local dd,aA=V.ensureCityGov(f)local da,em,aL=V.cityBudgetNumbers(f)local aV=O.revenue(f)local ax=da-y(0,aV)local bk=j.people+j.firms+j.land
a.header(b(false,'The town\'s money'),o.title(v)..b(false,' · treasury ')..s.short(aA))
local c=78
a.bold(16,c,b(false,'Comes in a week ')..s.short(da),448,21);c=c+32
bz(c,b(false,'From wages, ')..aW(dd*0.6),s.short(ax*j.people/bk),a.num(j.work)..b(false,' people earn on average ')..a.dollars(j.wage));c=c+50
bz(c,b(false,'From firms, ')..aW(dd*0.25),s.short(ax*j.firms/bk),b(false,'firms ')..a.num(v.firms or 0)..b(false,', they sell for ')..s.short(j.sales));c=c+50
bz(c,b(false,'From land and houses'),s.short(ax*j.land/bk));c=c+28
if aV>0 then bz(c,b(false,'Town buildings'),s.short(aV));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b(false,'Goes out a week ')..s.short(em),448,21);c=c+32
for W,bh in ipairs(Y.LINES)do
a.card(8,c-4,464,38,function()s.mode,s.arg,s.up='line',bh[1],'flow'end)
a.text(18,c+4,w(bh[2]),270,18);a.bold(300,c+4,s.short(Y.cost(f,bh)),130,19,true);a.bold(448,c+2,'›',20,22)c=c+42
end
if aV<0 then bz(c,b(false,'Town buildings'),s.short(-aV));c=c+28 end
if Y.debt>0 and V.mayorCid==f then bz(c,b(false,'The loan'),s.short(Y.debtWk or 0));c=c+28 end
a.bold(16,c+4,b(false,'Result of the week ')..(aL>=0 and'+'or'')..s.short(aL),448,20)end
end,
[26]=function(b,Y,s,V,dC,w,a,o,bP)
return function(f,v)local bh=bP(s.arg)or Y.LINES[1]local at=bh[1]a.header(w(bh[2]),o.title(v)..b(false,' · money ')..Y.level(f,at)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(Y.cost(f,bh)),448,24)local c=124
if Y.cost(f,bh)==0 then c=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),c,444,24)
else for h,t in ipairs(dC[at])do
local k,aM,af=s.staff(f,at,h)a.card(8,c,464,74)a.bold(18,c+9,w(t[1]),300,20);a.bold(322,c+9,s.short(af),140,20,true)a.text(18,c+42,k and(a.num(k)..b(false,' people · ')..a.dollars(aM)..b(false,' a week each'))or b(false,'things, not people'),440,18)
c=c+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(V.flow(f).wage)..b(false,' a week. Cut the money and there will be fewer people.'),c+8,444,24)end
end,
[27]=function(b,Y,s,V,a,y,bV,aY)
return function(f,v)
local W,aA=V.ensureCityGov(f)aA=y(0,aA)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(aA))local c=a.wrap(Y.took>0 and b(false,'You have already taken ')..a.dollars(Y.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
c=bV(c,aA)local k=s.sum
local aG=k/y(1,aA)a.bold(16,c+6,k<1 and' 'or aG>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or aG>=0.15 and b(false,'It will be noticed soon')or aG>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,c+38,464,64,k>0 and b(false,'Take ')..a.dollars(k)or b(false,'Enter the sum'),function()if k<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(k)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(f,Y.took+k)..b(false,', and what was stolen is taken back.'),aY(function()local ai,G=s.steal(f,k);if ai then s.sum=0 end;return ai,G end),b(false,'Take'))
end)end
end,
[28]=function(cK,b,s,w,a,bP,y,bV,aY)
return function(f,v)local d=a.person
local B=s.rank(f)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(d.cash)..(s.given(f)>0 and b(false,' · given so far ')..s.short(s.given(f))or''))
if B then a.text(16,112,b(false,'The town remembers: ')..w(B[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local bT={}for h,J in ipairs(cK)do bT[h]=w(J[2])end
a.tabs(bT)local J=cK[a.filter]local c=a.wrap(w(J[3]),210,444,24,2)+8
c=bV(c,y(0,d.cash))local A=s.weeks(f,J[1],s.sum)if bP(J[1])and s.sum>0 then a.text(16,c+2,A>=1 and b(false,'Enough for weeks: ')..A or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,c+30,464,62,s.sum>0 and b(false,'Give ')..a.dollars(s.sum)or b(false,'Enter the sum'),aY(function()return s.give(f,J[1],s.sum)end))end
end,
[29]=function(b,s,a,b5,y,bV)
return function(f,v)local A,d=s.arg,a.person
if not A or A.e then b5();return end
a.header(a.Great.name(A),b(false,'you have ')..a.dollars(d.cash))local c=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(A.c,A.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
c=bV(c,y(0,d.cash))a.btn(8,c+20,464,64,s.sum>0 and b(false,'Give ')..a.dollars(s.sum)or b(false,'Enter the sum'),function()if s.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(A,s.sum)then b5()end
end)end
end,
[30]=function(b,Y,s,w,a,o,dE,T,aY)
return function(f,v)
local d=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(d.cash)..b(false,' · from the treasury ')..s.short(Y.took))local c=78
local S=s.havens(f)if#S==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),c,444,26);return end
s.to=T(s.to or 1,1,#S)a.bold(16,c,b(false,'Where to'),448,20);c=c+30
for h,i in ipairs(S)do
a.card(8,c,464,54,function()s.to=h end)if s.to==h then a.ink(8,c,8,54)end
a.bold(26,c+5,o.title(o.Cities()[i]),430,19);a.text(26,c+29,o.title(o.Countries()[o.Cities()[i].country]),430,16)
c=c+60
end
a.bold(16,c+4,b(false,'How'),448,20);c=c+34
for h,e in ipairs(dE)do
a.card(8,c,464,92,function()s.way=h end)if s.way==h then a.ink(8,c,8,92)end
local bv=s.fare(h,f)a.bold(26,c+6,w(e[1]),430,19)a.wrapAt(w(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(false,'chance ')..s.chance(h)..'% · '..(bv>0 and a.dollars(bv)or b(false,'free')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b(false,'Flee'),function()local bs=S[s.to]a.confirm(b(false,'Flee?'),o.title(o.Cities()[bs])..'. '..b(false,'Chance ')..s.chance(s.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),aY(function()return s.flee(f,s.way,bs)end),b(false,'Flee'))
end)end
end,
[31]=function(s,V,O,a,o,cR,b5)
return function()local f=s.mode=='great'and s.arg and s.arg.c or(s.mode=='flow'or s.mode=='line')and(V.mayorCid>0 and V.mayorCid or O.cid)or o.S(a.hero)if s.mode=='flow'and s.back and s.back[1]=='town_sum'then f=O.cid or f end
local v=f and o.Cities()[f]
if not v or v.ghost or not cR[s.mode or'']or(s.mode=='steal'or s.mode=='flee')and V.mayorCid~=f then a.screen=a.hero and o.S(a.hero)and'place'or'map';return end
cR[s.mode](f,v)if a.screen~='purse'then return end
a.bottom(function()if s.mode=='line'and s.up then s.mode,s.up=s.up,nil else b5()end end)
end
end,
[32]=function(a)
return function(a2)a2=a2 or 1
local function B(e,k)return a.roll(a2*131+17,870+e,k)end
local l=B(1,10)local aS=l<=3 and 1 or l<=7 and 2 or 3
local t=B(2,10)
local bg=t<=2 and 1868+B(3,50)or t<=8 and 1920+B(3,75)or 9999
if aS==3 then bg=bg+25 elseif aS==1 then bg=bg-15 end
local dX=not(aS==1 and a.year>=1975)return{harsh=aS,death=a.year<bg,gone=bg,life=dX,top=aS==1 and 21 or aS==2 and 25 or 30,
k=aS==1 and 0.7 or aS==2 and 1 or 1.4,board=aS==1 and 12 or aS==2 and 18 or 25}end
end,
[33]=function(M,b,a,o,am,H,E,K)
return function(f,k)local ad=M.law(o.Cities()[f].country)if M.grand(f,k)and ad.harsh==3 and ad.death then return b(false,'the death penalty')end
local n=M.term(f,k)*ad.k*1.25
if ad.life and n>ad.top*am then return b(false,'prison for life')end
n=E(K(n),ad.top*am)if not a.ru then return M.span(n)end
local c=H(n/am+0.5)return c>=1 and c..(c%10==1 and c%100~=11 and' года тюрьмы'or' лет тюрьмы')or H(n/30)..' мес. тюрьмы'end
end,
[34]=function(Z,L,a,o,H,bw,y,E,u,K)
return function(f,bb,bH,an,dO)local h=bw(bb)
if h then an=y(an,h[2])end
local d=a.person
an=K(an*(1+0.25*E(4,L.terms)))if d and(d.probation or 0)>u()then an=an+y(10,H(an/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bb,an)end
local v=o.Cities()[f]local a2=v and v.country or 1
local I=Z.legalCase
if I and I.country==a2 then
if not I.charge:find(bb,1,true)then I.charge=I.charge..', '..a.lower(bb)end
I.fine=I.fine+bH
I.prisonDays=y(I.prisonDays,an)+H(E(I.prisonDays,an)/2)else
I={country=a2,cid=f,charge=bb,dueDay=u()+(dO or 3),fine=bH,prisonDays=an,hasLawyer=false}
Z.legalCase=I
end
if h and h[3]==1 then I.kills=(I.kills or 0)+1 end
if h and h[3]==2 and a.Army and a.Army.war()then I.war=1 end
return I
end
end,
[35]=function(M,Z,L,U,a,C,bw,u)
return function(d,an,bw,I)Z.prisonDays=an;Z.servedDays=0
d.traits=d.traits or{};d.traits.record=true
Z.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
L.enter(an)L.kind,L.kills,L.crime,L.co,L.day=bw,I.kills,I.charge,I.country,u()L.kill=bw=='death'and u()+90+C(60)or nil
L.app,L.beg=nil,nil
U.push('law_said',{m=I.charge,s=bw or M.span(an),d=an})
if#U.q>1 then table.insert(U.q,1,table.remove(U.q))end
end
end,
[36]=function(M,bZ,b,Z,ap,L,a,am,C,cq,dY,y,E,u,K,aX)
return function(d,aF)local I=Z.legalCase
local ad=M.law(I.country)
if ap.hit((Z.mercy(I)))then
Z.legalCase=nil;ap.xp(6)if a.Purse then a.Purse.clear()end
return aX(aF,b(false,'The court acquitted you: ')..I.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local n=K(I.prisonDays*ad.k*M.soft(I)*(0.75+C(50)/100))local cj=M.capital(I,ad)local dV=not d.probation and L.terms==0 and not(d.traits and d.traits.record)if cj and C(100)<=(ad.harsh==3 and 60 or 35)*M.soft(I)+((I.kills or 0)>=2 and 20 or 0)then cq(d,bZ,'death',I);return aX(aF,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if ad.life and(n>ad.top*am or C(100)<=dY(I,ad)*M.soft(I))then cq(d,bZ,'life',I);return aX(aF,b(false,'The sentence: prison for life.'))end
n=E(n,ad.top*am)if dV and n<=90 and d.cash<I.fine then
Z.legalCase=nil;d.probation=u()+180
return aX(aF,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif d.cash>=I.fine and n<=21 or I.hasLawyer and n<=120 and a.roll(I.cid,u(),10)<=Z.countryLaw(I.country).courtIndep then
local k=E(d.cash,n<=21 and I.fine or I.fine+n*4)d.cash=d.cash-k;Z.legalCase=nil
return aX(aF,b(false,'The court was content with a fine: ')..a.dollars(k)..'.')end
cq(d,y(1,n),nil,I)aX(aF,b(false,'The sentence: ')..M.span(n)..b(false,' in prison.'))
end
end,
[37]=function(F,M,b,Z,ap,L,a,am,a3,C,y,u,K)
return function(bX)local d=a.person
if L.app then return false,b(false,'The appeal has been heard.')end
if not L.kind and u()-(L.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local aI=M.appealFee(bX)if d.cash<aI then return false,b(false,'You need ')..a.dollars(aI)..'.'end
return F.tx(function()
d.cash=d.cash-aI;L.app=1
local k=M.appealOdds(bX)if not ap.hit(k)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local ad=M.law(L.co)
if L.kind=='death'and ad.life then L.kind,L.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif L.kind then a3(K(ad.top*am*0.8),b(false,'The higher court set another term: ')..M.span(K(ad.top*am*0.8))..'.')
else local n=y(1,K(Z.prisonDays*(0.45+C(30)/100)));a3(n,b(false,'The higher court cut the term. Left: ')..M.span(n)..'.')end
return true
end)end
end,
[38]=function(F,M,b,Z,ap,L,a,am,a3,H,y,u)
return function()if L.beg and u()-L.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(u()-L.beg)..'.'end
return F.tx(function()L.beg=u()if not ap.hit(M.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if L.kind=='death'then L.kind,L.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif L.kind=='life'then a3(15*am,b(false,'A pardon: fifteen years left instead of life.'))
else a3(y(1,H(Z.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
end,
[39]=function(bZ,b,Z,L,U,a,am,a3,C,y,u,K,aX)
return function(d,aF)if L.kind then Z.prisonDays=bZ end
if L.kill then
if u()>=L.kill-1 and not L.eve and not a.noEvents then L.eve=1;U.push('law_eve',{})end
if u()>=L.kill and not(U.q[1]and U.q[1].k=='law_eve')then
L.kill=nil
if C(100)<=8 then L.kind='life';aX(aF,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
d.alive=false;d.health=0;d.deathCause='verdict';Z.prisonDays=0
Z.checkDeathBio()return
end
end
if L.served%90==0 and L.served>0 and C(28)==1 and L.kind~='death'then
if L.kind=='life'then a3(20*am,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(L.kills or 0)>0 then a3(y(1,K(Z.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else a3(Z.prisonDays<am and 1 or K(Z.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if aF then aF.stopReason=a.err end
end
end
end,
[40]=function(M,b,L,a,b2,u)
return function()if not a.jailed()then b2();return end
a.header(b(false,'Appeals and petitions'),M.left())local c=a.wrap(b(false,'Sentence: ')..(L.crime or b(false,'a debt'))..'. '..(L.kind=='death'and b(false,'Death.')or L.kind=='life'and b(false,'Prison for life.')or M.span(L.total)..'.'),76,444,25,3)+10
local function aY(bm)return function()local ai,G=bm();if not ai then a.err=G end end end
a.bold(16,c,b(false,'Appeal'),448,20)local bN=not L.kind and u()-(L.day or-99)>31
c=a.wrap(L.app and b(false,'It has been heard; they do not take a second one.')or bN and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),c+28,444,23)+6
if not L.app and not bN then
a.btn(8,c,464,56,b(false,'An ordinary lawyer · ')..a.dollars(M.appealFee())..' · '..M.appealOdds()..'%',aY(function()return M.appeal()end))
a.btn(8,c+62,464,56,b(false,'A famous one · ')..a.dollars(M.appealFee(true))..' · '..M.appealOdds(true)..'%',aY(function()return M.appeal(true)end));c=c+128
end
a.bold(16,c,b(false,'Ask for a pardon'),448,20)c=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),c+28,444,23)+6
a.btn(8,c,464,56,b(false,'Write a petition · ')..M.begOdds()..'%',aY(M.beg));c=c+70
a.bold(16,c,b(false,'Parole'),448,20)local Q=M.board()-L.served
c=a.wrap(L.kind=='death'and b(false,'The board does not hear those sentenced to death.')or Q>0 and b(false,'The board will hear you in: ')..M.span(Q)..'.'or b(false,'The board is ready to hear you.'),c+28,444,23)+6
if Q<=0 then a.btn(8,c,464,56,b(false,'Ask for parole'),aY(L.parole))end
a.bottom(b2)end
end,
[41]=function(M,b,w,a,o,am,b2,y,E,K)
return function()local a2=o.C(a.hero)local ad=M.law(a2)a.header(b(false,'The criminal code'),o.title(o.Countries()[a2]or{})or'')
local c=a.wrap((ad.harsh==1 and b(false,'The laws are mild. ')or ad.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(ad.death and b(false,'There is a death penalty: for murder')..(ad.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(ad.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(ad.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..M.span(ad.top*am)..'.',74,444,24)+10
local f=o.S(a.hero)or 1
local bB=(a.Civic.meanWeeklyWage(o.Cities()[f])or 40)
local eg={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*am},{{false,'Murder'},15*am},{{false,'Bribes in office'},2*am},{{false,'Illegal business'},300},{{false,'Desertion'},2*am},
{{'Казна: взять '..a.money(bB*52),'Treasury: taking '..a.money(bB*52)},M.theft(f,bB*52)},{{'Казна: взять '..a.money(bB*5200),'Treasury: taking '..a.money(bB*5200)},M.theft(f,bB*5200)},}for W,B in ipairs(eg)do
a.text(16,c,w(B[1]),270,18);a.bold(290,c,'~ '..M.span(E(ad.top*am,y(1,K(B[2]*ad.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),c+6,444,22)
a.bottom(b2)end
end,
[42]=function(F,M,b,Z,ap,a,u)
return function(I,c)local d=a.person
local r,Q,a7=M.range(I)a.card(8,c,464,118)a.bold(16,c+8,b(false,'Case: ')..I.charge,444,19)a.text(16,c+36,b(false,'Term: ')..(r>=Q and M.span(Q)or M.span(r)..' – '..M.span(Q))..(Q<=30 and b(false,' or a fine of ')..a.dollars(I.fine)or''),444,17)
a.text(16,c+60,a7=='death'and b(false,'The death penalty is possible')or a7=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local n=I.dueDay-u()
a.text(16,c+86,I.absent and b(false,'convicted in absence, do not go home')or n>0 and b(false,'hearing in ')..n..b(false,' d')or b(false,'the court is waiting'),444,17)c=c+126
if not I.hasLawyer then
local function cZ(bX)return function()
local k=M.fee(I,bX)if d.cash<k then a.err=b(false,'You need ')..a.dollars(k)..'.';return end
F.tx(function()d.cash=d.cash-k;I.hasLawyer=true;I.star=bX and 1 or nil end)end end
a.btn(8,c,228,58,b(false,'Lawyer · ')..a.money(M.fee(I)),cZ());a.btn(244,c,228,58,b(false,'Famous · ')..a.money(M.fee(I,true)),cZ(true))
local h=a.Kin and a.Kin.lawyer()if h then c=c+64;a.btn(8,c,464,58,(h.f and b(false,'Your daughter defends you, ')or b(false,'Your son defends you, '))..h.n..b(false,' · free'),function()a.Kin.defend(I,h)end)end
elseif I.kin then a.text(16,c+16,I.kin..b(false,' reads the case at night and takes no money.'),448,18)
else a.text(16,c+16,I.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
c=c+64
if Z.defend and not I.speech then a.btn(8,c,464,58,b(false,'Prepare your own speech · 2 h'),Z.defend);c=c+66 end
local d_,d5=Z.mercy(I);a.text(16,c,b(false,'Acquittal: ')..d_..b(false,' of 100 · ')..ap.why(d5,2),448,15)return c+24
end
end,
[43]=function(a_,dr,b,g,bt,U,w,a,o,aP,dI,cu,a6,eq)
return function(A)A.e=a.year;dI(A)if A.me>=25 then A.nm=a.person.name;cu(A.c,25);eq(a.person,20,-15);if bt then bt.add(b(false,'Completed: ')..w(aP[A.k][1])..', '..a6(A.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),g.name(A)..', '..a6(A.c)..b(false,': open. Now there is ')..w(aP[A.k][3])..'.')dr.news=g.name(A)..': '..a6(A.c);a.layerKey=nil;a_.refresh()if o.S(a.hero)==A.c then U.push('gw_open',{n=w(aP[A.k][1]),c=A.c})end
end
end,
[44]=function(F,ao,b,U,w,a,o,aP,aE,C,u,cE,a6)
return function(A)local d=a.person
if o.S(a.hero)~=A.c then a.err=b(false,'The site is in ')..a6(A.c)..'.';return false end
if A.day==u()then a.err=b(false,'You have worked your shift.');return false end
if d.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not aE.spend(300)then return false end
return F.tx(function()A.day=u();d.energy=d.energy-26;local aM=6+o.Cities()[A.c].class;d.cash=d.cash+aM;A.me=A.me+1;ao.gainCraft(d,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(aM)..'. '..w(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[C(3)])
cE(A,1.5);if C(5)==1 then U.push('gw_'..({'find','risk','song'})[C(3)],{c=A.c,n=w(aP[A.k][1])})end
return true
end)end
end,
[45]=function(F,ak,b,g,a,cu,cE)
return function(f,h)local d=a.person
local cx=a.Politics and a.Politics.mayorCid==f
if#ak.list>0 then for W,A in ipairs(ak.list)do if A.c==f and not A.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not cx and a.Politics and a.Politics.getFame(f)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if d.cash<g.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(g.COST)..'.';return false end
return F.tx(function()d.cash=d.cash-g.COST;local A=g.start(f,h,true);A.me=15;cE(A,12);cu(f,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
end,
[46]=function(ak,b,g,dz,w,a,o,aP,H,E,aU,u,ea,a6)
return function()
local f,d=o.S(a.hero),a.person
if f and o.Cities()[f].ghost then f=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for h,A in ipairs({'dam','light','crane','mast','star','stat','park'})do g.sign(A,42+(h-1)*66,122,ea)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if g.sel and ak.list[g.sel]then
local A=ak.list[g.sel]a.bold(16,212,g.name(A),448,22);a.text(16,242,a6(A.c)..(A.e and b(false,' · opened in ')..A.e or b(false,' · begun in ')..A.y),448,18)
a.bar(272,b(false,'Ready'),A.e and 100 or E(99,H(A.p/aU(A)*100)),100)local c=a.wrap(b(false,'Gives: ')..w(aP[A.k][3])..b(false,'. The whole work: ')..a.Purse.short(g.total(A.c,A.k))..b(false,'. Your part: ')..A.me..(A.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not A.e then
a.btn(8,c,464,60,b(false,'Work a shift · 5 h'),function()g.work(A)end)a.btn(8,c+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',A)end)end
a.btn(8,c+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=A.h,A.h,nil;a.screen='map'end)
a.bottom(function()g.sel=nil end);return
end
if a.filter==1 then
if#ak.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local r,Q=a.pager(620,#ak.list,6)for h=r,Q do local A=ak.list[#ak.list+1-h];local c=208+(h-r)*67
a.card(8,c,464,61,function()g.sel=#ak.list+1-h end)a.bold(20,c+7,g.name(A),440,19);a.text(20,c+34,a6(A.c)..' · '..(A.e and b(false,'since ')..A.e or b(false,'ready: ')..E(99,H(A.p/aU(A)*100))..'%'),440,17)end
elseif not f then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local c=a.wrap(a6(f)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
g.c=g.c and g.c.d==u()and g.c.i==f and g.c.n==#ak.list and g.c or(function()local aa={};for W,h in ipairs(dz)do if g.fits(f,h)then aa[#aa+1]=h end end;return{d=u(),i=f,n=#ak.list,l=aa}end)()for W,h in ipairs(g.c.l)do if c<650 then a.btn(8,c,464,44,w(aP[h][1]),function()
a.confirm(w(aP[h][1])..'?',b(false,'The town gets: ')..w(aP[h][3])..b(false,'. The whole work costs ')..a.Purse.short(g.total(f,h))..b(false,'. You pay for the drawings ')..a.dollars(g.COST)..'.',function()if g.propose(f,h)then g.sel=#ak.list end end,b(false,'Propose'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[47]=function(b,a,o,C)
return function()local aa,bF,bW,aq={},nil,nil,0
for h,v in ipairs(o.Cities())do if not v.ghost then aa[#aa+1]=h;aq=aq+v.pop;if not bF or v.pop>o.Cities()[bF].pop then bF=h end;if not bW or v.pop<o.Cities()[bW].pop then bW=h end end end
local function cB(h)return o.title(o.Cities()[h])end
local e=C(6)if e==1 then return b(false,'The largest place on the map: ')..cB(bF)..', '..a.num(o.Cities()[bF].pop)..b(false,' people.')end
if e==2 then return cB(bW)..b(false,': only ')..a.num(o.Cities()[bW].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if e==3 then local k=o.country(a.hero);local i=0;for W,h in ipairs(k.ids)do if a.Prison.has(h)then i=i+1 end end;return b(false,'Prisons in your country: ')..i..b(false,'. Other towns send their convicts there.')end
if e==4 then return b(false,'This whole world holds ')..a.num(aq)..b(false,' people. You are one of them.')end
local r=aa[C(#aa)];local v=o.Cities()[r]if e==5 and v.now>0 then return cB(r)..b(false,' is known for this: ')..a.lower(o.product(v,1))..'.'end
local k=0;for W in pairs(a.Doom.hits())do k=k+1 end
return k>0 and b(false,'Towns that lived through a great disaster in your time: ')..k..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
end,
[48]=function(F,ao,b,g,x,a,C,H,E)
return function(p,d2)local r,d,be=x.a[p],a.person,g.fee()if not be then a.err=b(false,'No broker can be reached from here.');return false end
local c8=r.p*(1+be/1000)local m=x.own[p]or{n=0,b=0}local k=E(H(E(d2,d.cash)*100/c8),H(800000/r.p)-m.n)
if k<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return F.tx(function()local i=E(d.cash,math.ceil(k*c8/100));d.cash=d.cash-i;m.n=m.n+k;m.b=m.b+i;x.own[p]=m
a.err=b(false,'Bought: ')..k..b(false,' for ')..a.dollars(i)..'.';ao.gainCraft(d,11,C(4)==1 and 1 or 0);return true
end)end
end,
[49]=function(F,b,g,x,a,H,y,K)
return function(p,aG)local r,d,m,be=x.a[p],a.person,x.own[p],g.fee()if not be or not m or m.n<1 then a.err=b(false,'Cannot sell now.');return false end
return F.tx(function()local k=aG and y(1,H(m.n*aG))or m.n;local ax=H(k*r.p*(1-be/1000)/100);local bk=K(m.b*k/m.n)d.cash=d.cash+ax;m.n=m.n-k;m.b=m.b-bk;if m.n<1 then x.own[p]=nil end
a.err=b(false,'Sold for ')..a.dollars(ax)..(ax>=bk and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(ax-bk))..'.';return true
end)end
end,
[50]=function(b,u)
return function(r)if not r.s or u()-r.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if r.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return r.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or r.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
end,
[51]=function(F,b,g,x,a,K)
return function(j,b8)local A=g.worth(j)if j.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if A<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(A)..'.';return false end
local e=x.ipo[j.id]or{s=0,m=60}if e.s+b8>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return F.tx(function()local ax=K(A*b8/100*0.92);a.person.cash=a.person.cash+ax;e.s=e.s+b8;x.ipo[j.id]=e
a.err=b(false,'The issue is sold. You get ')..a.dollars(ax)..'.'a.log(b(false,'Exchange'),j.name..b(false,': shares sold ')..e.s..'%.');if a.Past and e.s==b8 then a.Past.add(j.name..b(false,' went public.'),true)end;return true
end)end
end,
[52]=function(b,g,x,a,o,ce,ck,cl,H,u,aW)
return function(p)local r,d,be,m=x.a[p],a.person,g.fee(),x.own[p]a.header(g.name(r),ce(r))a.bold(16,82,ck(r.p),200,28);a.text(230,90,b(false,'in a month ')..aW(r),230,18)a.box(14,124,452,130);cl(r,20,132,440,114)a.text(16,264,m and(b(false,'You hold ')..m.n..b(false,' worth ')..a.dollars(H(m.n*r.p/100))..b(false,', paid ')..a.dollars(m.b))or b(false,'You hold none'),448,18)
a.text(16,290,be and b(false,'Broker\'s fee ')..be/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local c=318
if r.k=='co'then c=a.wrap(g.seen(r),c,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()g.look(p)end)if r.x and r.r==0 and r.s and u()-r.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()g.expose(p)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local i=o.cityHex(r.c);a.center,a.sel,a.layerKey=i,i,nil;a.screen='map'end)end
end
for h,G in ipairs({25,100,500})do a.btn(8+(h-1)*156,470,152,54,b(false,'For ')..a.dollars(G),function()g.buy(p,G)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(d.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()g.buy(p,d.cash)end,b(false,'Buy'))end)
if m then a.btn(8,590,228,54,b(false,'Sell half'),function()g.sell(p,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()g.sell(p)end)end
a.bottom(function()x.i=nil end)end
end,
[53]=function(b,g,x,a,ce,ck,cl,dN,dS,H,u,aW,K)
return function()dS()if x.i and x.a[x.i]then return dN(x.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local af=0;for p,m in pairs(x.own)do if x.a[p]then af=af+H(m.n*x.a[p].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(af),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local r,Q=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for h=r,Q do local j=a.Biz.firms[h];local e=x.ipo[j.id]a.card(8,c,464,130);a.bold(20,c+8,j.name,440,19)a.text(20,c+36,b(false,'The firm is worth ')..a.dollars(g.worth(j))..(e and b(false,' · sold ')..e.s..b(false,'% · mood ')..e.m or''),440,17)
for R,l in ipairs({10,25,40})do a.btn(16+(R-1)*112,c+70,106,50,l..'%',function()a.confirm(b(false,'Sell shares: ')..l..'%?',b(false,'You get ')..a.dollars(K(g.worth(j)*l/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()g.issue(j,l)end,b(false,'Issue'))end)end
if e then a.btn(352,c+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(K(g.worth(j)*e.s/100*1.1))..'.',function()g.buyback(j)end,b(false,'Buy'))end)end
c=c+138 end
a.bottom(a.back);return
end
local S={}for p,r in ipairs(x.a)do if a.filter==1 or x.own[p]then S[#S+1]=p end end
if#S==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local r,Q=a.pager(628,#S,6)
for h=r,Q do local p=S[h];local e=x.a[p];local c=200+(h-r)*66
a.card(8,c,464,61,function()x.i=p end)a.bold(18,c+7,g.name(e),250,18);a.text(18,c+34,x.own[p]and b(false,'you hold ')..x.own[p].n..' · '..a.dollars(H(x.own[p].n*e.p/100))or ce(e),262,15)
cl(e,286,c+10,76,40);a.bold(374,c+8,ck(e.p),94,17);a.text(374,c+34,aW(e),90,16)end
if x.news and u()-x.news.d<14 then a.text(16,602,x.news.s,448,16)end
a.bottom(a.back)end
end,
[54]=function(dl,a_,b,g,cc,O,a,o,T,bG,E,eo)
return function(f,m,D,k)local v,t,e=o.Cities()[f],nil,m.q or 8
k=k or bG(m.g);t=a_.econState(v).id
local a8,di,ay=78,2,nil
local function P(n,eh,dP)a8=a8+n;if-n>di then di,ay=-n,b(eh,dP)end end
P(g.level(m,D)[3],'цена отпугивает','the price scares people')if e>=8 then P(E(8,(e-7)*3))else P((e-8)*6,'здание ветшает','the building is run down')end
if t=='boom'then P(D==1 and 5 or 9)elseif t=='decline'then P(({-6,-15,-24,-12,-19,-14,-22})[D],'в городе спад','the town is in decline')end
local c7=eo(f,D)-(v.class or 1)*dl[D]if c7>0 then P(-E(45,c7*(D==1 and 2 or 5)),'столько городу не нужно','more than the town needs')end
local p=g.where(f,m);local bU=p and O.address(f,p)or 1
if D==1 then P(6)elseif D~=6 then P(bU>=1.2 and 4 or bU>1 and 0 or-9,'место глухое','an out-of-the-way place')end
if D==7 then P(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'не сезон','out of season')end
if(k[6]or 0)>0 and(D==1 or D==7)then P(-14,'внизу гремят станки','machines rattle below')end
if m.add then P(-8,'наверху стройка','building work above')end
if D~=1 and not m.mg and m.k~='home'and(g.needsMan(m)or o.S(a.hero)~=f)then P(-24,'некому вести дела','nobody runs the place')end
if m.mg then P(cc[m.mg.t][3])end
return T(a8,5,100),ay
end
end,
[55]=function(b,dx,g,a,T,bG,H,y,E,K)
return function(f,m,d)local k,ae,aq,af=bG(m.g),m.z or{},0,0
for D=1,7 do
if k[D]then
local a8,bi=g.fill(f,m,D,k),ae[D]or(m.z and 10)or m.oc or 70
local n=a8-bi
ae[D]=T(bi+(n>0 and E(n,y(2,H(n/6)))or y(n,-y(2,H(-n/5)))),0,100)aq=aq+k[D];af=af+ae[D]*k[D]else ae[D]=nil end
end
m.z=ae;m.oc=aq>0 and K(af/aq)or 0
if a.Scene.dice(40)==1 then m.q=y(1,(m.q or 8)-1);if m.q==4 then a.log(b(false,'House'),g.name(m)..b(false,': the roof leaks, the tenants grumble. It needs repair.'))end end
local G=m.mg
if not G then return end
if G.t>=2 and(m.q or 8)<=7 then local i=g.fixCost(f,m);if d.cash>=i*2 then d.cash=d.cash-i;m.q=10;a.log(b(false,'House'),g.name(m)..b(false,': the manager had the roof mended and sent the bill, ')..a.dollars(i)..'.')end end
if G.t==1 and a.Scene.dice(45)==1 then local i=y(5,K(y(0,g.income(f,m))*2));d.cash=d.cash-E(y(0,d.cash),i);a.log(b(false,'House'),g.name(m)..b(false,': the till is short of ')..a.dollars(i)..b(false,'. The watchman says it was mice.'))end
if G.t==3 and H((a.elapsed or 0)/7)%4==0 then
m.pr=m.pr or{}for D=1,7 do if k[D]then
local bu,a7=0,-1
for h=-1,1 do m.pr[D]=h;local ab=dx[h][2]*g.fill(f,m,D,k);if ab>a7 then bu,a7=h,ab end end
m.pr[D]=bu
end end
end
end
end,
[56]=function(F,b,g,cd,O,a,K)
return function(f,p,j,h,D,aq)local J,m=g.grid(f,p)if not J or not J[j]then return false end
if not g.fit(f,D)then a.err=b(false,'The town is too small for it.');return false end
if D==6 and j>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local k,cy=0,0
for e,B in ipairs(J)do for R,q in ipairs(B)do local c_=e==j and(aq or R==h);if c_ and math.abs(q)~=D then k=k+1 end;if q==cd and not c_ then cy=cy+1 end end end
if k==0 then return false end
if m.k=='home'and cy==0 then a.err=b(false,'Keep one room: you live here.');return false end
local aI=k*g.fitCost(f,D,m)if a.person.cash<aI then a.err=b(false,'You need ')..a.dollars(aI)..'.';return false end
return F.tx(function()a.person.cash=a.person.cash-aI
for R=1,3 do if aq or R==h then if math.abs(J[j][R])~=D then J[j][R]=-D end end end
m.c=(m.c or 0)+K(aI/2);O.touch();return true
end)end
end,
[57]=function(cd,a,cJ)
return function(q,c,A,z,D,er)a.box(q,c,A,z)local r=math.abs(D)if D<0 then for e=1,5 do a.line(q+e*22,c+z,q+e*22+18,c)end;a.cut(q+6,c+z/2-13,A-12,26)elseif r==1 or r==7 or r==cd then for e=0,2 do a.box(q+16+e*42,c+6,22,15);a.line(q+27+e*42,c+6,q+27+e*42,c+21)end
elseif r==5 then a.box(q+8,c+5,A-16,16);for e=1,7 do a.line(q+8+e*16,c+5,q+8+e*16,c+21)end
elseif r==6 then for e=0,3 do a.line(q+10+e*32,c+21,q+10+e*32,c+6);a.line(q+10+e*32,c+6,q+42+e*32,c+21)end
elseif r<8 then for e=0,7 do if e%2==0 then a.ink(q+8+e*16,c+5,16,8)else a.box(q+8+e*16,c+5,17,8)end end;a.line(q+8,c+21,q+A-8,c+21)end
a.text(q+3,c+z-25,cJ(r),A-6,16,true)end
end,
[58]=function(b,g,w,dD,a,o,dL,H,E)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local J,m=nil,nil
if f then J,m=g.grid(f,p)end
if not J then a.screen='town';return end
g.f=E(g.f or 1,#J)a.header(m.k=='home'and b(false,'Your house by floors')or m.k=='rent'and b(false,'Tenement')or g.name(m),o.title(o.Cities()[f])..b(false,' · a week ')..a.dollars(g.income(f,m)))
local z=58;local a7=96+(5-#J)*z/2
a.ink(16,a7-8,448,5)for j=#J,1,-1 do local c=a7+(#J-j)*z
for h=1,3 do local q=20+(h-1)*147
dL(q,c,146,z,J[j][h],j==1)if g.f==j and(g.all or g.k==h)then a.box(q+2,c+2,142,z-4);a.box(q+3,c+3,140,z-6)end
a.hit(q,c,146,z,function()if g.f==j and g.k==h then g.all=not g.all end;g.f,g.k=j,h end,b(false,'Floor ')..j)
end
end
a.ink(6,a7+#J*z,468,4)a.text(16,398,(g.all and b(false,'Floor ')..g.f or b(false,'Floor ')..g.f..b(false,', room ')..g.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for D=1,8 do local q,c=8+(D-1)%2*236,424+H((D-1)/2)*50
a.btn(q,c,228,45,w(dD[D][1])..' · '..a.dollars(g.fitCost(f,D,m)*(g.all and 3 or 1)),function()g.set(f,p,g.f,g.k,D,g.all)end)end
local r=m.add
a.btn(8,628,228,50,r and r.ct and b(false,'Floor: ')..r.w..b(false,' wk')or r and b(false,'Floor: find builders')or#J>=g.maxFloors(f)and b(false,'No higher here')or b(false,'Floor · about ')..a.dollars(g.floorCost(f,J,m)),function()g.addFloor(f,p)end)
a.btn(244,628,228,50,b(false,'Income and tenants'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[59]=function(F,a_,b,g,w,O,a,o,bG,y,E,K,cJ)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local J,m=nil,nil
if f then J,m=g.grid(f,p)end
if not J then a.screen='town';return end
local v,k,e=o.Cities()[f],bG(J),m.q or 8
local dW,aM=g.keep(f,m,k)a.header(g.name(m),b(false,'a week ')..a.dollars(g.income(f,m))..b(false,', costs are taken off'))local c,ct=70,0;for D=1,7 do if k[D]then ct=ct+1 end end
local cI=ct<=5
for D=1,7 do if k[D]then
local bi,c4=g.busy(m,D),g.level(m,D)local a8,ay=g.fill(f,m,D,k)local z,dR=cI and 78 or 56,g.figure(D,k[D],bi)local bR=a8>bi+1 and b(false,'rising')or a8<bi-1 and b(false,'falling')or nil
ay=ay and a8<80 and ay or nil
a.card(8,c,464,z)a.bold(18,c+4,cJ(D)..' · '..a.dollars(K(g.take1(f,m,D,c4[2]*bi/100,k))),318,18)
a.text(18,c+29,b(false,'taken ')..bi..'% · '..dR..(not cI and ay and' · '..ay or''),318,16)if cI then a.text(18,c+51,(bR and(bR..(ay and', 'or''))or'')..(ay or not bR and b(false,'all is well')or''),318,16)end
a.btn(342,c+5,124,46,b(false,'price ')..w(c4[1]),function()F.tx(function()
local h=m.pr and m.pr[D]or m.rl or 0;m.pr=m.pr or{};if m.rl then for q=1,7 do m.pr[q]=m.pr[q]or m.rl end;m.rl=nil end
m.pr[D]=h==1 and-1 or h+1;return true end)end)c=c+z+4
end end
if c==70 then c=a.wrap(b(false,'All the rooms are empty so far. Decide what they will be on the plan of the floors.'),80,444,24)+8 end
local bU,t=K((O.address(f,p)-1)*100),a_.econState(v).id
c=a.wrap(b(false,'Heating, janitor, tax: ')..a.dollars(dW)..(aM>0 and b(false,', manager: ')..a.dollars(aM)or'')..b(false,'. Empty rooms cost it too. ')..(bU>0 and b(false,'The centre gives +')..bU..'%'or b(false,'The place is on the outskirts'))..b(false,', the town: ')..(t=='boom'and b(false,'boom')or t=='decline'and b(false,'decline')or b(false,'ordinary times'))..'.',c+2,448,20,3)+6
c=E(y(c,500),566)local G=m.mg
a.btn(8,c,228,52,G and G.n or g.needsMan(m)and b(false,'A manager is needed')or b(false,'Hire a manager'),function()a.screen='letsman'end)a.btn(244,c,228,52,b(false,'Walls ')..e..'/10'..(e<10 and b(false,' · repair ')..a.dollars(g.fixCost(f,m))or''),function()g.fix(f,p)end)
if m.k~='home'then
local ab=g.value(f,p)a.text(16,c+58,b(false,'Put in ')..a.dollars(m.c or 0)..b(false,'. Full and sound sells for more than empty.'),448,16)if not m.add and c+80+46<=694 then a.btn(8,c+80,464,46,b(false,'Sell · ')..a.dollars(ab),function()O.askSell(f,p)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[60]=function(b,g,cc,w,a)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local J,m=nil,nil
if f then J,m=g.grid(f,p)end
if not J then a.screen='town';return end
a.header(b(false,'Manager'),g.name(m))local c=a.wrap(b(false,'Nobody manages more than three rooms of trade alone, and not even one from another town. Flats look after themselves.'),74,444,23)+8
for v,n in ipairs(cc)do
a.card(8,c,464,122)a.bold(18,c+6,g.man(f,p,v),310,20)a.text(18,c+33,w(n[1])..' · '..a.dollars(g.manPay(f,v))..b(false,' a week'),310,17)a.wrap(w(n[4]),c+60,440,21,2)if m.mg and m.mg.t==v then a.text(340,c+16,b(false,'works here'),124,18,true)
else a.btn(340,c+6,124,46,b(false,'Hire'),function()g.hire(f,p,v);a.screen='lets'end)end
c=c+128
end
if m.mg then a.btn(8,c+4,464,54,b(false,'Dismiss'),function()g.hire(f,p,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[61]=function(dw,b,dy,g,w,O,a)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local m=f and O.own[f]and O.own[f][p]if not m or m.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for e,n in ipairs(dy)do local cU=n[1]:sub(1,2)~='g:'or g.fit(f,dw[n[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,w(n[2])..(cU and b(false,' · about ')..a.dollars(a.Works.usual(f,a.Works.plan(f,p,'build',n[1],'me')))or b(false,' · small town')),function()
if not cU then a.err=b(false,'The town is too small for it.');return end
local ai,G=O.canBuild(f,p,n[1]);if ai then a.Works.tender(a.Works.plan(f,p,'build',n[1],'me'))else a.err=G end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()g.want={f,p};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[62]=function(a_,O,dH,H,u,db)
return function(f)local X,bA,au={},{},O.plan(f)for h,z in ipairs(dH(f))do
local l=db(f*7+z.tp,953+H(u()/28),au.n)for R=0,au.n-1 do local p=(l+R*5-1)%au.n+1;if not bA[p]and au[p].t=='house'and not(O.own[f]or{})[p]then bA[p]=z;z.at=p;break end end
end
for p=1,au.n do local m=au[p];if m.t=='obj'and a_.private(m.k)and db(f*19+p,954+H(u()/56),5)==1 then bA[p]=true;X[#X+1]=p end end
return bA,X
end
end,
[63]=function(g,O,a,o,y,K)
return function(e)local m,f,p=e.o,e.cid,e.i
local z=g.notice(f)[p]if type(z)=='table'then return z.price end
if m.t=='obj'then return a.Power.buyPrice(f,p)end
local k=O.landPrice(f,p)
if k then return y(10,K(k*(m.t=='house'and 1.6 or 1)))end
local bx=a.Items.homePrice(o.Cities()[f])or 400
return y(10,K(O.land(f,p)+bx*(m.t=='bank'and 3 or m.t=='club'and 1.6 or m.t=='church'and 1.4 or m.t=='own'and(m.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[64]=function(b,g,a,u)
return function(e)if(e.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..e.gone..'.';return true end
if(e.s.no or 0)>u()then a.err=b(false,'The door is closed. Try again in days: ')..e.s.no-u()..'.';return true end
if e.never then g.line=e.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
end,
[65]=function(F,b,g,a,aE,dG,bM,bq,a4)
return function(e,k)if a4(e)then return false end
if a.person.cash<k then a.err=b(false,'You do not have that much.');return false end
if not aE.spend(20)then return false end
return F.tx(function()local aU=g.least(e);local B=k/aU
if B>=1 then
dG(e,k);a.Odds.xp(8);g.line=B>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or e.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(k)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(k)..b(false,'."')
return true
end
e.deal.t=(e.deal.t or 0)+1;bM(e)local aT=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if B<0.4 then aT=aT-1;e.deal.t=e.deal.t+1 end
g.line=B<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or B<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if aT<=0 then e.deal.t=0;bq(e,10);g.line=g.line..b(false,' The talk is over for ten days.')else g.line=g.line..b(false,' You may name another sum, times: ')..aT..'.'end
return true
end)end
end,
[66]=function(F,b,g,a,aE,C,bM,E,u,bq,a4)
return function(e)if a4(e)then return false end
if e.deal.day==u()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(e.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not aE.spend(60)then return false end
return F.tx(function()e.deal.day=u();bM(e)if a.Odds.hit(g.coaxOdds(e))then e.deal.m=E(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);g.line=e.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else g.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[e.tm];if C(4)==1 then bq(e,5)end end
return true
end)end
end,
[67]=function(F,b,g,bE,a,aE,b4,cn,bM,E,bq,a4)
return function(e,bo)local aN=a.Street.get()if a4(e)then return false end
if bo==2 and#aN.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(e.deal.f or 0)>=bo then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not aE.spend(60)then return false end
return F.tx(function()cn(e,bo*6+(e.town and 10 or 0));bE.bond(e,-40)
if a.Odds.hit((g.pressOdds(e,bo)))then e.deal.a=nil;e.deal.f=bo;bM(e);a.Odds.xp(5);aN.rep=E(100,aN.rep+1);a.Politics.addFame(e.cid,-2)g.line=bo==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bq(e,30);local b3=b4(e,b(false,'Threats and extortion'),60,12+bo*6,26+(e.town and 15 or 0))g.line=a.Odds.fame(e.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or e.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if b3 then g.line=g.line..b(false,' There will be a trial.')end end
return true
end)end
end,
[68]=function(F,a9,b,g,x,a,aE,T,b4,C,cn,y,E,u,bq,a4)
return function(e,aH)local aN,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a4(e)and false end
if d.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not aE.spend(180)then return false end
return F.tx(function()d.energy=d.energy-26;cn(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=y(4,d.health-30);g.line=b(false,'The house was awake. You left through the window, and not an open one.');bq(e,60);b4(e,b(false,'Attempted murder'),120,50,45);return true end
aN.kills=aN.kills+1;aN.rep=E(100,aN.rep+8);aN.ghost=u()+8+C(20)d.stress=T(d.stress+35,0,100);d.mood=T((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;g.bury(e.name)for h=#a9.contacts,1,-1 do if a9.contacts[h].name==e.name and a9.contacts[h].cid==e.cid then table.remove(a9.contacts,h)end end
local b3=b4(e,b(false,'Murder'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,b3 and-35 or-8)if aH=='j'then local R=x.j[e.cid]or{};x.j[e.cid]={g=(R.g or 0)+1,r=-30,v=u()+7}elseif e.town then a.Power.unseat(e.cid);x.v[e.cid]=u()+7;for h in pairs(x.o)do if h:find('^'..e.cid..':t')or h==e.key then x.o[h]=nil end end
else x.o[e.key]={g=(e.s.g or 0)+1,v=u()+7}end
if a.Past then a.Past.add(e.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..e.name..'.')
g.line=(aH=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or e.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(b3 and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
end,
[69]=function(F,b,g,x,O,a)
return function(e,b7)local d,k,f=a.person,g.price(e),e.cid
if d.cash<k then a.err=b(false,'You are short of ')..a.dollars(k-d.cash)..'.';return false end
return F.tx(function()local ai
if b7 then ai=a.Biz.acquireExisting(f,e.o.k,e.o.u,k)else d.cash=d.cash-k;ai=a.Power.take(f,e.i,k)end
if not ai then return false end
if e.town then local W,ep=a.Politics.ensureCityGov(f);a.Politics.treasury[f]=(ep or 0)+k;if e.o.t~='free'and e.o.t~='own'and not O.LAND[e.o.t]then a.Politics.addFame(f,-6)end end
x.o[e.dealKey]=nil;a.Town.touch();O.settle(f)
a.log(b(false,'Purchase'),e.name..b(false,': sold to you for ')..a.dollars(k)..'.');a.screen='town';return true
end)end
end,
[70]=function(dt,b,g,bE,w,O,a,ci,cm,H,bJ,bK,cr,y,E,a4)
return function()local e=cm();if not e then return end
local aH=O.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aH,e.role)a.wrap(g.line or(e.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bJ(e,e.role..' · '..aH,e.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or w(dt[e.tm]))
local cP,bc=g.ad(e),e.deal.a
a.bold(16,340,bc and b(false,'Agreed: will sell to you for ')..a.dollars(bc)or cP and b(false,'Advertised for sale: ')..a.dollars(g.price(e))or e.deal.f and b(false,'Frightened, waits for your price')or(e.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(false,': persuading ')..g.coaxOdds(e)..b(false,' of 100, a threat ')..g.pressOdds(e,1),448,16)local b7=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local S={}local function P(r,Q,bm)S[#S+1]={b(r,Q),bm}end
if bc or cP then
if b7 then P('Купить и вести дело','Buy and run it',function()g.buy(e,b7)end);P('Купить только стены','Buy the walls only',function()g.buy(e)end)else P('Купить за эту цену','Buy at this price',function()g.buy(e)end)end
end
if not bc then P('Назвать свою цену','Name your price',function()g.sum,g.line=g.sum or y(5,H(E(a.person.cash,(a.Odds.guess(g.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bc then P('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()g.coax(e)end)end
P('Просто поговорить','Just talk',function()bE.openTalk(e)end)if e.town and not bc then P('Дать взятку мэру','Bribe the mayor',function()if not a4(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bc and#S<7 then P('Угрожать, чтобы продал','Threaten: sell it to me',function()g.press(e,1)end)end
if not bc and#S<7 then P('Прислать банду','Send the gang',function()g.press(e,2)end)end
a.wrap(bK(e),362,444,17,1)S[#S+1]={b(false,'Kill...'),cr(e)}
ci(S)a.bottom(function()a.screen='town'end)end
end,
[71]=function(b,g,O,a,T,cm,H,bJ,bK,y)
return function()local e=cm();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bJ(e,b(false,'Buying: ')..O.nameOf(e.cid,e.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(bK(e),332,444,22,2)g.sum=T(g.sum or 50,1,y(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(g.sum),448,30,true)local h=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for R=0,2 do local k=h*10^R//1
k=H(k)a.btn(8+R*156,452,152,56,'+'..k,function()g.sum=g.sum+k end)
a.btn(8+R*156,512,152,56,'-'..k,function()g.sum=y(1,g.sum-k)end)end
a.text(16,574,b(false,'You have ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(g.sum)..b(false,' for this place'),function()if g.bid(e,g.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[72]=function(b,g,w,O,a,o)
return function()local f=o.S(a.hero);local v=f and o.Cities()[f]if not v or v.ghost then a.screen='map';return end
a.header(b(false,'Notices'),o.title(v)..b(false,' · the plan shows the same'))
local S,au={},O.plan(f)local bA,dK=g.notice(f)for p,z in pairs(bA)do if z~=true then S[#S+1]={p,w(z.h[1]),a.dollars(z.price)}end end
for W,p in ipairs(dK)do local e=g.of(f,p);S[#S+1]={p,O.nameOf(f,p),e and a.dollars(g.price(e))or''}end
for p=1,au.n do if au[p].t=='free'then local e=g.of(f,p);S[#S+1]={p,b(false,'A plot to build on'),a.dollars(e and g.price(e)or O.landPrice(f,p)or 0)}end end
table.sort(S,function(r,Q)return r[1]<Q[1]end)if#S==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local r,Q=a.pager(628,#S,9)for h=r,Q do local t=S[h];local c=76+(h-r)*60
a.card(8,c,464,55,function()O.show(f,t[1])end);a.bold(20,c+7,t[2],330,18);a.text(20,c+31,b(false,'district ')..a.Ward.name(f,a.Ward.of(t[1])),300,15);a.bold(356,c+16,t[3],106,19)end
a.bottom(a.back)end
end,
[73]=function(dm,b,dB,x,w,a,o,T,C,E,u)
return function(f,R,bI)local d=a.person
local l=w((bI and dB or dm)[C(4)]):gsub('{n}',d.name)a.Politics.addFame(f,bI and 4 or-4)if not bI then
if a.Politics.mayorCid==f then a.Politics.changeApproval(f,-3)end
if a.Street.get().rep>=20 then local z=a.Street.get().heat;local aa=o.Cities()[f].country;z[aa]=E(100,(z[aa]or 0)+8)end
end
for W,z in ipairs(a.Serv.list())do if z.c==f then z.r=T(z.r+(bI and 4 or-4),5,100)end end
a.log(b(false,'The paper'),l..(bI and b(false,'. Fame +4.')or b(false,'. Fame -4.')))x.last={d=u(),s=l}return l
end
end,
[74]=function(F,b,g,x,bE,a,o,aE,cf,ci,C,bJ,cr,y,E,u)
return function()
local f,d=o.S(a.hero),a.person;local e=f and g.reporter(f)if not e then a.screen=f and'place'or'map';return end
local R=e.j
local function ei()x.j[f]=R end
bJ(e,b(false,'journalist of the town paper'),R.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or R.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(R.hush or 0)>u()and b(false,'Silent: writes nothing about you.')or(R.paid or 0)>u()and b(false,'Bought: writes good things.')or R.r>=25 and b(false,'Writes of you warmly.')or R.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function ah(cz,bm)return function()if R.day==u()then a.err=b(false,'Enough talk for today.');return end;if aE.spend(cz)then F.tx(function()R.day=u();bm();ei();return true end)end end end
local aM=25+o.Cities()[f].class*20
ci({{b(false,'Have tea · 1 h'),ah(60,function()local k=5+C(5);R.r=E(100,R.r+k);g.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()bE.openTalk(e)end},{b(false,'Give an interview'),function()if u()-(R.int or-99)<30 then a.err=b(false,'One interview a month.');return end;ah(90,function()R.int=u();g.line=b(false,'Tomorrow in print: ')..cf(f,R,R.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(aM),function()if d.cash<aM then a.err=b(false,'Not enough money.');return end;ah(60,function()if e.honest then R.r=y(-100,R.r-35);g.line=b(false,'The envelope was photographed and returned. ')..cf(f,R,false)else d.cash=d.cash-aM;R.paid=u()+120;R.r=y(R.r,20);g.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),ah(60,function()if a.Odds.hit((a.Odds.scare(f,20+(e.tm==4 and 30 or 0))))then R.hush=u()+180;R.r=E(R.r,-20);g.line=b(false,'For half a year the column will be about the weather.')else R.r=y(-100,R.r-40);g.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..cf(f,R,false)end end)},
{b(false,'Remove...'),function()x.j[f]=R;cr(e,'j')()end}})a.bottom(a.back)end
end,
[75]=function(N,cM,O,o,T,y,c6,E,K)
return function(f,n)local au=O.plan(f)local G=c6[f..':'..n]if G and G.plan==au then return G end
G={plan=au,houses=0,works=0,land=0,police=false,smoke=0,green=0}c6[f..':'..n]=G
local af,k,b6=0,0,0
for p=(n-1)*cM+1,E(au.n,n*cM)do
local m=au[p]local e=m.t=='own'and m.o
local h=m.t=='obj'and m.open and m.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or m.t
if m.t=='house'then G.houses=G.houses+1;af=af+(m.c or 5);k=k+1
elseif m.t=='obj'then G.works=G.works+1;af=af+(m.open and O.grade(f,m.k,m.u)or 2);k=k+1
elseif m.t=='ruin'then b6=b6+1;G.land=G.land+1;af=af+1.5;k=k+0.5
elseif m.t=='free'or m.t=='wood'or m.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then G.land=G.land+1
else G.works=G.works+1 end
if h==4 then G.police=true elseif h==13 or h==15 or h==18 then G.smoke=G.smoke+1 elseif h=='park'or h=='sq'or h==12 or h==9 then G.green=G.green+1 end
if e and e.k=='shop'then G.smoke=G.smoke+1 end
end
G.cond=T(K(af/y(1,k)),1,10)G.wealth=T(N.base(f,n)+E(1,G.green)-(G.smoke>=3 and 1 or 0)-(b6>=12 and 2 or b6>=8 and 1 or 0),1,10)local v=o.Cities()[f]G.safe=T(K((v.d and v.d.safe or 5)+(G.wealth-5)*0.5+(G.police and 1 or 0)),1,10)
return G
end
end,
[76]=function(N,a,o)
return function(j,n)local f=j.cid
local v=o.Cities()[f]local G=N.info(f,n or N.firm(j))local aN=a.Street and a.Street.get()or{cop={},turf={}}
local s=a.Power
return a.Odds.calc(8,{{(G.wealth-5)*3,G.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((v.d and v.d.safe or 5)-5)*2,{false,'order in the town'}},{(s.law(f)-5)*0.8,s.law(f)>5 and{false,'a strict country'}or{false,'weak laws'}},
{G.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(f)/6 or 0,{false,'you are wanted'}},{s.paid(f)and-12 or 0,{false,'the police chief is bought'}},{s.roofed(f)and-9 or 0,{false,'the mayor covers you'}},
{-(aN.turf[f]or 0)/12,{false,'the streets are yours'}},{((j.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[77]=function(F,N,b,O,a,dT)
return function(j,n)local d,k=a.person,N.moveCost(j)if d.cash<k then return false,b(false,'You are short of ')..a.dollars(k-d.cash)..'.'end
local aB=dT(j)return F.tx(function()if aB then O.own[j.cid][aB]=nil;O.touch()end
if not a.Power.settle(j,{d=n})then if aB then O.own[j.cid][aB]={k='firm',f=j.id};O.touch()end;a.err=b(false,'No room there.');return false end
d.cash=d.cash-k
a.log(b(false,'Business'),j.name..b(false,': moved by night, ')..N.name(j.cid,n)..'.')return true
end)end
end,
[78]=function(bj,N,b,a,o,dU)
return function()
local e=N.pick
local j=e and e.id and dU()local co=o.S(a.hero)local f=j and j.cid or co
local v=f and o.Cities()[f]if not e or e.id and not j or not v or v.ghost then a.screen='business';return end
local ar=bj.FORMATS[j and j.fmt or e.fmt]local cg=j and N.firm(j)a.header(j and b(false,'The risk of a raid')or b(false,'In which district?'),(j and j.name or b(ar[2],ar[3])..' · '..a.dollars(ar[4]+bj.start(ar[1])))..' · '..o.title(v))
local k,c=N.count(f),76
for n=1,k do
local G=N.info(f,n)local aW,ay=N.raid(j or{cid=f,level=1},n)a.card(8,c,464,88,function()if not j then
a.confirm(b(false,'Open an illegal business?'),b(ar[2],ar[3])..', '..N.name(f,n)..'. '..b(false,'Weekly raid risk ')..aW..b(false,'%. Price ')..a.dollars(ar[4]+bj.start(ar[1]))..'.',function()
local ai,t=N.open(f,e.fmt,n)if ai then a.open('business',1)else a.err=t end
end,b(false,'Open'))elseif n==cg then a.err=b(false,'The business is already here.')elseif co~=f then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),N.name(f,n)..b(false,', raid risk ')..aW..b(false,'% a week. A cart, a night and silence: ')..a.dollars(N.moveCost(j))..'.',function()local ai,t=N.move(j,n);if not ai then a.err=a.err or t end end,b(false,'Move'))end
end)if n==cg then a.ink(8,c+6,6,76)end
a.bold(22,c+7,N.name(f,n)..(k>1 and n>1 and' · '..N.kind(n)or'')..(n==cg and b(false,' · here')or''),330,20)a.bold(360,c+5,aW..'%',102,26,true)a.text(22,c+35,b(false,'Wealth ')..G.wealth..b(false,' · houses ')..G.cond..b(false,' · order ')..G.safe,440,17)
a.text(22,c+60,#ay>0 and a.Odds.why(ay,3)or'',440,16)c=c+94
end
c=c+6
local s=a.Power
local cx=a.Politics.mayorCid==f
if co==f then
a.btn(8,c,464,54,b(false,'Police chief: ')..(s.paid(f)and b(false,'on your side')or s.knownChief(f)==false and b(false,'honest')or b(false,'have a talk')),function()s.go({k='chief',back='shady'})end)
if not cx then a.btn(8,c+60,464,54,b(false,'Mayor: ')..(s.roofed(f)and b(false,'covers you, days left ')..s.roofed(f)or s.known(f)==false and b(false,'honest')or b(false,'have a talk')),function()s.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),c,444,22,3)end
a.bottom(function()if j then a.open('business',1)else a.open('business',3)end end)
end
end,
[79]=function(b,O,a)
return function(f,p,m,b1)local l
if m.t=='obj'then
if not m.open then l=b(false,'closed')else local J=O.grade(f,m.k,m.u);l=b(false,'condition ')..O.word(J)..', '..J..'/10'end
elseif m.t=='house'then l=b(false,'condition ')..O.word(m.c or 5)..', '..(m.c or 5)..'/10'elseif m.t=='own'then l=m.o.w and b(false,'works, weeks ')..m.o.w or m.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else l=m.t~='hall'and m.t~='park'and m.t~='church'and b(false,'private')or b(false,'of the town')end
if b1[p]then l=l..b(false,' · for sale')end
local e=m.t~='own'and a.Owner.of(f,p)if e and not e.town then l=l..' · '..e.name end
return l
end
end,
[80]=function(N,b,O,a,o,bP)
return function()local f=O.cid or o.S(a.hero)local v=f and o.Cities()[f]if not v then a.screen='map';return end
O.settle(f)local k=N.count(f)a.header(o.title(v)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local bT={}for n=1,k do bT[n]=N.name(f,n)end
a.tabs(bT)local n=a.filter
O.d=n
if v.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local G=N.info(f,n)a.bold(16,212,b(false,'District: ')..N.word(G.wealth)..(k>1 and', '..N.kind(n)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),G.wealth);a.bar(272,b(false,'Houses'),G.cond);a.bar(298,b(false,'Order'),G.safe)a.text(16,327,b(false,'Dwellings ')..G.houses..b(false,' · other buildings ')..G.works..b(false,' · empty plots ')..G.land,448,16)
local S=N.list(f,n)local au,b1=O.plan(f),{}if f==o.S(a.hero)then b1=a.Owner.notice(f)end
local r,Q=a.pager(718,#S,6)for h=r,Q do
local p=S[h].i
local c=352+(h-r)*60
a.card(8,c,464,55,function()O.show(f,p);O.back=nil end)a.bold(18,c+6,O.nameOf(f,p),420,19)
a.text(18,c+31,bP(f,p,au[p],b1),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
end,
[81]=function(ao,al,a,o,C,E,cD,K,b9)
return function(z,en)local n,v=al[z.k],o.Cities()[z.c]local bQ=E(1.5,0.55+v.class*0.17+((v.d and v.d.care or 5)-5)*0.03)local d1=a.Civic.econState(v).id
if d1=='decline'then bQ=bQ*0.7 end
if a.Past and a.Past.ruinLevel(z.c)>20 then bQ=bQ*0.45 end
local dZ=({0.6,0.9,1.15,1.4})[b9(z,z.o)+1]*(1-E(5,z.same or 0)*0.07)local ek=z.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ax=n[3]*0.85*(0.75+z.v*0.25)*bQ*dZ*ek*(0.4+z.r/100)*(1+E(4,cD(z))*0.12)*(1+ao.craftLevel(a.person,n[7])/400)
if not en then ax=ax*(80+C(40))/100 end
local X=n[3]*0.7*(0.8+z.v*0.2)+(z.m and 6+n[3]*0.1 or 0)if a.Block.has(z.c)then X=X*0.85 end
return K(ax),K(X)end
end,
[82]=function(F,al,b,x,w,a,o)
return function(h,cT)local d,f=a.person,cT or o.S(a.hero);local n=al[h];local v=o.Cities()[f]
if v.class<n[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for W,z in ipairs(x.l)do if z.c==f and z.k==h then a.err=b(false,'You already have one here.');return false end end
if#x.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if d.cash<n[2]then a.err=b(false,'You are short of ')..a.dollars(n[2]-d.cash)..'.';return false end
return F.tx(function()d.cash=d.cash-n[2];x.l[#x.l+1]={k=h,c=f,v=1,r=40,o=1,same=0,y=a.year,m=cT and true or nil}
a.log(b(false,'Business'),w(n[1])..', '..o.title(v)..b(false,': the doors are open.'));if a.Past then a.Past.add(w(n[1])..b(false,': your own business in ')..o.title(v)..'.')end
x.i=#x.l;return true
end)end
end,
[83]=function(F,al,b,w,a,o,aE,E,u,b9)
return function(z)
local d=a.person
if o.S(a.hero)~=z.c then a.err=b(false,'The house is in ')..o.title(o.Cities()[z.c])..'.';return false end
if z.day==u()then a.err=b(false,'You have been here today.');return false end
if d.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not aE.spend(120)then return false end
return F.tx(function()z.day=u();d.energy=d.energy-12;z.r=E(100,z.r+3)local Q=1;for m=2,4 do if b9(z,m)>b9(z,Q)then Q=m end end
z.hint={m=a.year*12+a.current(),o=Q}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(w(al[z.k][6][Q]))..'.'
return true
end)end
end,
[84]=function(al,b,g,x,w,a,o)
return function()local d,aL=a.person,x.net
a.header(w(al[aL][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local k={};for W,q in ipairs(x.l)do k[q.k]=(k[q.k]or 0)+1 end;for R=1,#al do local h=(aL+R-1)%#al+1;if(k[h]or 0)>=2 then x.net=h;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local S,bx={},o.C(a.hero)for i,v in ipairs(o.Cities())do if not v.ghost and v.country==bx and v.class>=al[aL][4]then local cX;for W,q in ipairs(x.l)do if q.c==i and q.k==aL then cX=true end end;if not cX then S[#S+1]=i end end end
local r,Q=a.pager(628,#S,7)
if#S==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for e=r,Q do local i=S[e];local v=o.Cities()[i];local c=166+(e-r)*64
a.btn(8,c,464,58,o.title(v)..' · '..a.Civic.econState(v).tag..' · '..a.dollars(al[aL][2]),function()a.confirm(b(false,'Open a branch?'),w(al[aL][1])..', '..o.title(v)..'. '..a.dollars(al[aL][2])..'.',function()g.open(aL,i);x.i=nil end,b(false,'Open'))end)end
a.bottom(function()x.far=nil end)end
end,
[85]=function(F,al,b,g,x,w,a,o,dM,cD,K)
return function()if x.far and x.net then return dM()end
local d,f=a.person,o.S(a.hero);local v=f and o.Cities()[f]if v and v.ghost then f=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(x.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local z=x.i and x.l[x.i]if a.filter==1 and z then
local n=al[z.k];local r,Q=g.week(z,true)a.bold(16,210,w(n[1])..', '..o.title(o.Cities()[z.c]),448,21)a.bar(240,b(false,'Good name'),z.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(r)..b(false,', costs ')..a.dollars(Q)..(z.last and b(false,', last ')..a.dollars(z.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for m=1,4 do local bK=z.hint and z.hint.m==a.year*12+a.current()and z.hint.o==m
a.btn(8,324+(m-1)*52,464,47,(z.o==m and'● 'or'○ ')..w(n[6][m])..(bK and b(false,' · wanted now')or''),function()F.tx(function()z.o=m;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()g.stand(z)end)a.btn(8,591,228,46,z.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(g.cost(z)),function()if z.v>=4 then return end;if d.cash<g.cost(z)then a.err=b(false,'Not enough money.');return end
F.tx(function()d.cash=d.cash-g.cost(z);z.v=z.v+1;return true end)end)a.btn(244,591,228,46,z.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()F.tx(function()z.m=not z.m or nil;return true end)end)local cG=K(al[z.k][2]*(0.35+z.v*0.2)*(0.5+z.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(cG),function()a.confirm(b(false,'Sell the house?'),w(n[1])..'. '..b(false,'They offer ')..a.dollars(cG)..'.',function()F.tx(function()d.cash=d.cash+cG;table.remove(x.l,x.i);x.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()x.i=nil end);return
end
if a.filter==1 then
if#x.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local k={};for W,q in ipairs(x.l)do k[q.k]=(k[q.k]or 0)+1;if k[q.k]==2 then x.net=x.net and k[x.net]and k[x.net]>=2 and x.net or q.k end end
local r,Q=a.pager(628,#x.l,6)if next(k)and x.net and(k[x.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()x.far=true;a.page=1 end)end
for h=r,Q do local q=x.l[h];local c=208+(h-r)*58
a.card(8,c,464,53,function()x.i=h end)a.bold(20,c+5,w(al[q.k][1])..', '..o.title(o.Cities()[q.c]),440,18);a.text(20,c+29,b(false,'name ')..q.r..b(false,' · week ')..a.dollars(q.last or 0)..(cD(q)>0 and b(false,' · chain')or''),440,16)end
elseif not f then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local c,S=208,{}for h,n in ipairs(al)do if a.year>=n[5]then S[#S+1]=h end end
local r,Q=a.pager(628,#S,6)for e=r,Q do local h=S[e];local n=al[h];do
a.btn(8,c,464,56,w(n[1])..' · '..a.dollars(n[2])..(v.class<n[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(n[3])..b(false,'/wk')),function()if v.class<n[4]then g.open(h);return end
a.confirm(b(false,'Open: ')..w(n[1])..'?',o.title(v)..'. '..b(false,'Price ')..a.dollars(n[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if g.open(h)then a.filter=1 end end,b(false,'Open'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[86]=function(aj,a9,b,a,o,y,u)
return function(d,cs)local t=aj.e;if not t then return b(false,'Peace.')end
t.h=0;aj.gone(cs and'kin'or'peace');aj.ally=u()+200
a9.addContact(t.n,cs and b(false,'a relative')or aj.title(t),o.S(a.hero)or t.c,50)d.stress=y(0,(d.stress or 0)-20)a.Past.add((cs and b(false,'An enemy became a relative: ')or b(false,'Reconciled after a long feud: '))..t.n..'.',true)
return b(false,'The feud is over. Now you have someone who owes you and someone to talk to.')end
end,
[87]=function(F,aj,b,w,a,o,C,aU,d7,u)
return function(p)local n,t,d=aj.DO[p],aj.e,a.person
if not aj.alive()or not aj.ready()or(t.away or 0)>u()or t.d<(n[5]or 0)then return false end
if not o.S(a.hero)then a.err=b(false,'This is done in a town.');return false end
local k=n[3]and n[3]()or 0
if aU(d,k)or not a.Week.spend(120)then return false end
return F.tx(function()d.cash=d.cash-k;t.did=u()local l=n[4](d,t,C(100)<=n[2](t));a.log(b(false,'Enemy'),w(n[1])..'. '..l);d7(w(n[1]));aj.say=l
return true
end)end
end,
[88]=function(aj,b,U,w,a,cO,cj,H,y,d3,u,K)
return function()local t=aj.e;if not t then a.screen='deals';return end
a.header(b(false,'Enemy'),d3(t))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=t.n,cid=t.c,fem=t.f,age=aj.age(t)})a.bold(136,74,t.n,330,22);a.wrapAt(cj(aj.title(t))..', '..aj.age(t)..b(false,' y'),136,102,330,21,2)
a.text(136,148,b(false,'Feud ')..t.h..'/100',160,18);a.text(300,148,b(false,'Dirt ')..t.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,H(t.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,H(t.d*1.5),12)local c=a.wrap(U.say(cO[t.why]or cO.blood,{f=t.f,n=t.n}),202,444,22,2)+4
if aj.say then c=a.wrap(aj.say,c,444,22,4)+6
else for h=#t.hist,y(1,#t.hist-2),-1 do a.bold(16,c,tostring(t.hist[h][1]),56,17);a.text(78,c,t.hist[h][2],384,17);c=c+23 end end
if t.st then a.bottom(a.go('deals'));return end
c=y(c+6,330)if(t.away or 0)>u()then a.wrap(b(false,'Your enemy is behind bars and will be back in ')..(a.year+H((t.away-u())/365))..b(false,' or a bit later.'),c,444,24);a.bottom(a.go('deals'));return end
if not aj.ready()then a.text(16,c,b(false,'Your next move in days: ').. 28-u()+t.did,448,18);a.bottom(function()aj.say=nil;a.screen='deals'end);return end
a.text(16,c,b(false,'Your move, once in four weeks:'),448,18);c=c+26
for p,n in ipairs(aj.DO)do
local c2=t.d<(n[5]or 0)local l=c2 and b(false,'dirt needed ')..n[5]or(n[3]and a.dollars(n[3]())..' · 'or'')..(n[2](t)<100 and b(false,'odds ')..K(n[2](t))..'%'or b(false,'for sure'))if c2 then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()aj.doit(p)end)end
a.bold(18,c+4,w(n[1]),444,18);a.text(18,c+25,l,444,16);c=c+53
end
a.bottom(function()aj.say=nil;a.screen='deals'end)end
end,
[89]=function(ao,dv,b,a,o,T,C,y,K)
return function(r,dJ)local R,d=dv.current,a.person
if not R then return nil end
local G=r.m
if dJ and C(12)<=(d.stats[5]or 5)+1 then G=G+y(1,K(G*0.6))end
local J=C(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or C(6)==1 and 1 or 2
local k=G*r.n+K(R.weeklyPay*({0,0.1,0.25})[J])
local ag=({0,1,3})[J]+(r.k=='study'and J>1 and 3 or 0)d.cash=d.cash+k;d.energy=y(0,d.energy-12);d.mood=T((d.mood or 60)+J,0,100)if ag>0 then ao.gainCraft(d,R.craftId or 3,ag)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(false,'a trip to ')..o.title(o.Cities()[r.c])..', '..r.n..b(false,' d: ')..'+'..a.dollars(k)..(ag>0 and b(false,', skill +')..ag or'')..(J==1 and b(false,', nothing special')or'')
end
end,
[90]=function(aC,U,a,aX)
return function(t,z)local ar=U.defs[t.k]local m=U.options(t)[z[1]]if not m then return false end
local aR,d=m[2],a.person
if type(aR)=='table'and(aR.cash or 0)<0 and-aR.cash>d.cash*0.25 then return false end
local e,ej,dQ,dF=U.q,a.screen,a.err,U.after
local bl=d.cash
U.q,aC.busy={t},true
local ai,B=pcall(U.choose,z[1])local d4=U.q;U.q,aC.busy=e,nil
for W,q in ipairs(d4)do if q~=t then e[#e+1]=q end end
a.screen,a.err,U.after=ej,dQ,dF
if not ai or not B or not t.r then return false end
local n=d.cash-bl
aX(U.say(ar.t,t.a)..': '..a.lower(z[3])..(n~=0 and not z[3]:find('$',1,true)and' ('..(n>0 and'+'or'-')..a.dollars(math.abs(n))..')'or''))return true
end
end,
[91]=function(F,aC,b,a,S)
return function()a.header(b(false,'Habits'))
local c=a.wrap(b(false,'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'),74,444,22,3)+8
local aq=S()if not aq[1]then a.wrap(b(false,'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'),c,444,24)end
local r,Q=a.pager(528,#aq,6)for p=r,Q do
local h,z=aq[p][1],aq[p][2]a.btn(8,c,464,56,'',function()F.tx(function()aC.on[h]=nil;aC.no[h]=1;return true end)end)a.bold(18,c+6,z[2],440,18);a.text(18,c+29,z[3],440,17);c=c+61
end
a.btn(8,600,464,54,aC.off and b(false,'Habits are off: ask about everything')or b(false,'Habits are on'),function()F.tx(function()aC.off=not aC.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[92]=function(N,a9,b,V,x,U,a,ar,u)
return function()local l,d=x(),a.person
local J=l.q>=75 and 3 or l.q>=42 and 2 or 1
l.st=J;l.end_=u();local bp=ar(l).id
d.cash=d.cash+l.fund;l.fund=0
a.Past.add((J==3 and b(false,'A dream came true: ')or J==2 and b(false,'A dream almost came true: ')or b(false,'A dream did not come true: '))..N.title()..'.',true)if J>1 then
local A=J-1
if bp=='th'or bp=='ex'or bp=='fo'then V.addFame(l.home,20*A)end
if bp=='ch'then V.addFame(l.home,15*A);if J==3 then d.cash=d.cash+600;a.Ring.get().ch[1]=true end end
if bp=='br'then a9.addContact(l.n,b(false,'your brother'),l.c,45*A)end
if bp=='ho'then local b_=a.Items;if not b_.ownedHome[l.home]then b_.ownedHome[l.home]={cond=6+A*2,upkeep=5,tenant=false,rentRate=25}end;if b_.syncHousing then b_.syncHousing()end end
end
U.push('dr_'..bp..'_'..J,{n=l.n,f=l.f,c=l.home})end
end,
[93]=function(F,N,b,a,ar,C,y,E,u)
return function(p,c9)local l,d=N.on(),a.person
if not l or u()<l.rest or u()-l.did<10 or l.pr>=100 then return false end
local t=p==1 and 10 or 18
if d.energy<t+6 then if not c9 then a.err=b(false,'Not enough energy.')end;return false end
if not c9 and not a.Week.spend(p==1 and 120 or 180)then return false end
return F.tx(function()l.did=u();d.energy=d.energy-t
local n=ar(l)
if p==1 then l.pr=E(100,l.pr+12);N.say=b(false,'It moves on: +12.')elseif C(100)<=N.odds()then l.pr=E(100,l.pr+30);l.q=E(100,l.q+1);N.say=b(false,'It worked! +30.')else l.pr=y(0,l.pr-4);d.stress=E(100,(d.stress or 0)+6);N.say=b(false,'It did not work: -4, stress +6.')end
return true
end)end
end,
[94]=function(F,N,dn,ao,b,w,a,u)
return function()a.header(b(false,'The big dream'),b(false,'one at a time'))local c=a.wrap(b(false,'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.'),74,444,22,3)+6
if N.free and u()<N.free then a.wrap(b(false,'The old dream still aches. Days until a new one: ')..N.free-u()..'.',c,444,24);a.bottom(a.go('deals'));return end
for h,n in ipairs(dn)do
local aB;for W,e in ipairs(N.past)do if e[1]==h then aB=true end end
local bN=aB or n.last and ao.age(a.person)>n.last-8
if bN then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(w(n.t)..'?',w(n.x)..' '..b(false,'In all it takes about ')..a.dollars(n.cost)..'.',function()F.tx(function()N.start(h);return true end);a.screen='dream'end,b(false,'Yes, this is my dream'))end)end
a.bold(18,c+6,w(n.t)..(aB and b(false,' · lived')or bN and b(false,' · too late')or''),330,19);a.text(350,c+7,b(false,'about ')..a.dollars(n.cost),114,16)a.wrapAt(w(n.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[95]=function(F,N,dp,ds,b,U,w,a,o,ar,H,y,u,eb)
return function()local l=N.s
if not l then return eb()end
local n=ar(l)a.header(w(n.t),l.st and w(dp[l.st])or b(false,'chapter ')..l.ch..b(false,' of 4'))if l.st then a.wrap(U.say(ds[n.id][l.st],{n=l.n,f=l.f}),84,444,28)local aT=365-(u()-(l.end_ or 0))
if aT>0 then a.wrap(b(false,'You can choose a new dream in days: ')..aT..'.',560,444,22)else a.btn(8,596,464,54,b(false,'Dream on'),function()F.tx(N.another)end)end
a.bottom(a.go('deals'));return end
local i,r=n.ch[l.ch],{n=l.n,f=l.f,c=l.home}a.bold(16,74,w(i[1]),448,22)local c=a.wrap(U.say(i[2],r),104,444,23,4)+6
if u()<l.rest then
a.line(14,c,466,c);a.wrap(b(false,'All quiet: things are ripening. The chapter opens in days: ')..l.rest-u()..b(false,'. You can already put money aside.'),c+10,444,23);c=c+84
else
a.text(16,c,b(false,'Done ')..l.pr..b(false,' of 100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,H(240*l.pr/100),11);c=c+28
end
for W,e in ipairs((N.conds()))do
local ai=e[2]>=e[3]a.box(16,c+4,14,14);if ai then a.ink(19,c+7,8,8)end
a.text(40,c,e[1],290,18);a.text(336,c,e[3]==1 and(ai and b(false,'yes')or b(false,'no'))or(e[4]and a.dollars(e[2])..' / '..a.dollars(e[3])or a.num(H(e[2]))..' / '..e[3]),130,18);c=c+26
end
if N.say then c=a.wrap(N.say,c+2,444,22,2)end
c=y(c+4,330)local ee=u()>=l.rest and l.pr<100
if ee then
local aT=10-(u()-l.did)if aT>0 then a.text(16,c+8,b(false,'The next step in days: ')..aT,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()N.work(1)end);a.bold(18,c+4,w(n.w),440,18);a.text(18,c+25,b(false,'2 hours, energy -10 · for sure +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()N.work(2)end);a.bold(18,c+4,w(n.b[1]),440,18);a.text(18,c+25,b(false,'3 hours, energy -18 · odds ')..N.odds()..b(false,'%: +30, otherwise -4'),440,16);c=c+53
end
elseif l.pr>=100 and u()>=l.rest then
local W,aq=N.conds()if aq then a.btn(8,c,464,56,b(false,'It is time'),function()if N.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b(false,'The work is done. What is left is unmarked above.'),c,444,22)+6 end
end
a.text(16,c+4,b(false,'Put aside from your wallet:'),440,17);c=c+27
for p,k in ipairs({10,100,1000})do a.btn(8+(p-1)*156,c,150,44,a.dollars(k),function()if not N.save(k)then a.err=b(false,'Your wallet is empty.')end end)end
c=c+50
a.btn(8,c,464,44,l.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()F.tx(function()l.auto=not l.auto or nil;return true end)end);c=c+50
if c<=610 then
local ch=n.id=='br'and o.S(a.hero)~=l.c
if ch then a.btn(8,c,228,44,b(false,'Show on the map'),function()a.sel=o.cityHex(l.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(ch and 244 or 8,c,ch and 228 or 464,44,b(false,'Give up the dream'),function()a.confirm(b(false,'Give up the dream?'),b(false,'The money comes back. No new dream for a year.'),N.drop,b(false,'Give up'))end)
end
a.bottom(function()N.say=nil;a.screen='deals'end)end
end,
[96]=function(C,u)
return function(j,B)local aa={}if B.m=='gone'then return end
if B.owe and u()>=B.due then return'rv_back'end
if B.s<=12 then return'rv_fall'end
if B.m~='war'then aa[1]='rv_price';if B.t==4 then aa[2]='rv_price'end end
aa[#aa+1]='rv_poach';aa[#aa+1]='rv_order'if(B.k or 0)<2 and B.t~=1 then aa[#aa+1]='rv_dirt'end
if not B.m and(B.t~=4)then aa[#aa+1]='rv_pact'end
if B.s>=60 and B.sh<45 and j.acqK==0 then aa[#aa+1]='rv_buy'end
if C(4)==1 then aa[#aa+1]='rv_fire'end
for p=#aa,1,-1 do if aa[p]==B.last then table.remove(aa,p)end end
return aa[C(#aa)]end
end,
[97]=function(F,bj,b,g,U,w,a,C,aU,u,cC)
return function(j,p)
local B,n=g.of(j),g.DO[p]if not B or not n or B.m=='gone'or u()-(B.d or-99)<14 then return false end
local ai=n[6]or n[5];if p==2 then ai=n[5]end
if(p==2 or p==5)and ai and not ai(B)then a.err=b(false,'Not possible now.');return false end
local k=n[2](j)
if aU(j,k)or not a.Week.spend(90)then return false end
return F.tx(function()B.d=u();bj.payFrom(j,k)local v,cH;if C(100)<=n[3](j,B)then v,cH=n[4](j,B)else v,cH=n[5](j,B)end
g.say=U.say(v,cC(j))..(cH or'');a.log(b(false,'The rival'),w(n[1])..'. '..g.say)
return true
end)end
end,
[98]=function(F,bj,b,g,V,x,U,a,C,bg,aU,u,cC)
return function(j,k)local B,d=g.of(j),a.person
if not B or B.m=='gone'or u()-(B.d or-99)<14 then return false end
if k<=0 or aU(j,k)or not a.Week.spend(60)then return false end
return F.tx(function()B.d=u();local e=k/g.ask(j);local r=cC(j)if B.foe then g.say=U.say(x('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),r);return true end
if e>=1 then
bj.payFrom(j,k);bg(j,B,130+C(80));V.addFame(j.cid,4)g.say=U.say(x('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),r)
a.Past.add(b(false,'Bought out a rival: ')..B.n..', '..a.dollars(k)..'.')elseif e>=0.75 then g.say=U.say(x('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),r)
elseif e>=0.4 then g.say=U.say(x('«Это за витрину? Витрина продаётся отдельно».','"Is that for the window? The window is sold separately."'),r)else B.k=(B.k or 0)-1;g.say=U.say(x('{n} смеётся так, что приходит кот посмотреть.','{n} laughs so hard that the cat comes to see.'),r)end
a.log(b(false,'The rival'),a.dollars(k)..'. '..g.say)return true
end)end
end}