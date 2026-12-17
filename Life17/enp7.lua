return{[1]=function(E,b,g,ba,a,B,D)
return function()local d,l=a.person,g.price()*2
if d.cash<l then a.err=b(false,'You need ')..a.dollars(l)..'.';return false end
if not a.Week.spend(300)then return false end
return E.tx(function()d.cash=d.cash-l
if B(100)<=(a.year>=1970 and 93 or 75)then d.traits.blind,d.cat=nil,nil;d.stats[6]=D(10,d.stats[6]+3);a.Body.msg=b(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');ba.add(b(false,'Sight came back.'),true)
else a.Body.msg=b(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
end,
[2]=function(aD,as,T,B,au,x,D)
return function(i)i.aim,i.sh={},{}
for h,I in ipairs(i.ne)do
if I[2]==1 then
if I[3]>0 then I[3]=I[3]-1
else
local bZ,dh=i.x,i.y
if B(5)<=(h==1 and 2 or 4)and#i.fr>0 then local k=i.fr[B(#i.fr)];if k[3]==1 then bZ,dh=k[1],k[2]end end
if B(2)==1 then for c=2,as do i.aim[au(bZ,c)]=h end;if i.lv>1 then local j=bZ+(B(2)==1 and 1 or-1);if j>=1 and j<=aD then for c=2,as do i.aim[au(j,c)]=h end end end
else local F=T(dh-B(2)+1,2,as);for q=x(1,bZ-2),D(aD,bZ+2)do i.aim[au(q,F)]=h end end
I[4]=(I[4]or 0)+1;if I[4]>=2 then I[4],I[3]=0,1 end
end
end
end
for V=1,i.lv do if B(3)>1 then local q,c=T(i.x+B(5)-3,1,aD),T(i.y+B(4)-3,2,as-1);i.sh[#i.sh+1]=au(q,c)end end
end
end,
[3]=function(ak,dx,b,aD,as,ap,w,T,B,bf,au,cz,D,cD,dm)
return function(i)
if i.stars then return end
local p=au(i.x,i.y)local c8=i.low
for V,j in ipairs(i.sh)do
if j==p and not i.stars then if B(100)<=(i.m[p]==1 and 55 or c8 and 60 or 85)then if dm(i,b(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for V,k in ipairs(i.fr)do if k[3]==1 and au(k[1],k[2])==j and B(100)<=65 then k[3]=0 end end
if j>aD and j<=aD*(as-1)then i.m[j]=1 end
end
if i.aim[p]and i.m[p]~=1 and i.y<as then
if B(100)<=T((c8 and 32 or 78)-(ap.s(3)-5)*4,10,92)then if dm(i,w(dx[D(2,i.hit+1)]))then return end else i.msg=i.msg or b(false,'The bullets passed close by, with great interest.')end
end
for V,k in ipairs(i.fr)do if k[3]==1 and k[2]>1 then
local t=au(k[1],k[2])if i.aim[t]and i.m[t]~=1 and k[2]<as and B(100)<=45 then k[3]=0
else
local ag=k[2]-1
if ag==1 and cD(i,k[1],1)then
elseif not cz(i,k[1],ag)and not(k[1]==i.x and ag==i.y)and B(10)<=(i.m[t]==1 and 5 or 8)and i.m[au(k[1],ag)]~=2 then k[2]=ag
elseif i.m[au(k[1],ag)]==2 and B(2)==1 then i.m[au(k[1],ag)]=0 end
end
end end
i.low=nil;i.t=i.t-1
if i.y==1 then
local ag=0;for V,k in ipairs(i.fr)do if k[3]==1 then ag=ag+1 end end
local l=(i.hit==0 and 2 or i.hit==1 and 1 or 0)+(ag>=2 and 1 or 0)+(i.sv>0 and 1 or 0)bf(i.hit>=2 and 1 or l>=3 and 3 or l>=1 and 2 or 1,b(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ag..b(false,' of 3.'));return
end
if i.t<=0 then bf(i.y>=as-1 and 0 or 1,b(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
ak.soldier.aim(i)
end
end,
[4]=function(b,ap,a,b1,B,au,cz,x,cD,br)
return function(i,q,c)i.msg=nil
local I=cD(i,q,c)if I then
local e=i.ne[I]if x(b1(q-i.x),b1(c-i.y))<=2 and i.gr>0 then i.gr=i.gr-1
if B(100)<=70+ap.s(3)*3 then e[2]=0;for p,h in pairs(i.aim)do if h==I then i.aim[p]=nil end end;i.msg=b(false,'The grenade fell true. The gun fell silent for good.')else i.msg=b(false,'The grenade went over. One could hear their surprise.')end
elseif B(100)<=42+ap.s(6)*5 then e[3]=1;for p,h in pairs(i.aim)do if h==I then i.aim[p]=nil end end;i.msg=b(false,'The gunner ducked. A move of silence.')else i.msg=b(false,'Missed. The gunner waved.')end
return br(i)end
local k=cz(i,q,c)if x(b1(q-i.x),b1(c-i.y))>1 then a.err=b(false,'Only to a neighbouring square.');return end
if k then
if i.fr[k][3]==0 then i.fr[k][3]=1;i.sv=i.sv+1;i.msg=b(false,'Bandaged. He said he owed you a beer.');return br(i)end
a.err=b(false,'One of yours is there.');return
end
if q==i.x and c==i.y then i.low=1;return br(i)end
if i.m[au(q,c)]==2 then i.m[au(q,c)]=0;i.msg=b(false,'The wire rang and parted.');return br(i)end
i.x,i.y=q,c;br(i)
end
end,
[5]=function(aJ,aY,ak,b,aD,as,a,a_,aQ,ah,bf,H,c_,au,K,br)
return function(i,c)local m=a.oy;a.oy=0
a.box(a_-2,aQ-2,aY*aD+4,aJ*as+4);a.box(a_-3,aQ-3,aY*aD+6,aJ*as+6)for h,ar in ipairs({aQ+aJ-7,aQ+aJ*(as-1)+4})do
local d={};for e=0,14 do d[#d+1]=a_+e*32;d[#d+1]=ar+(e%2)*4 end;a.g:polyline(d);for s=1,#d,2 do d[s+1]=d[s+1]+3 end;a.g:polyline(d)
end
for ar=1,as do for q=1,aD do
local p=au(q,ar);local C,Y=a_+(q-0.5)*aY,aQ+H((ar-0.5)*aJ)if i.aim[p]and ar<as then for e=0,5 do a.line(C-30+e*10,Y+20,C-20+e*10,Y-20)end end
if i.m[p]==1 then local d,F={},{};for e=0,10 do local t=e*0.6283;d[#d+1]=K(C+math.cos(t)*25);d[#d+1]=K(Y+3+math.sin(t)*14);F[#F+1]=K(C+math.cos(t)*17);F[#F+1]=K(Y+5+math.sin(t)*8)end;a.cut(C-17,Y-6,34,18);a.g:polyline(d);a.g:polyline(F)
elseif i.m[p]==2 then for e=-1,1 do a.line(C+e*18-8,Y-8,C+e*18+8,Y+8);a.line(C+e*18+8,Y-8,C+e*18-8,Y+8)end;a.line(C-28,Y,C+28,Y)end
end end
for V,j in ipairs(i.sh)do local q,ar=(j-1)%aD+1,H((j-1)/aD)+1;local C,Y=a_+(q-0.5)*aY,aQ+H((ar-0.5)*aJ);for F=17,18 do local d={};for e=0,12 do d[#d+1]=K(C+math.cos(e*0.5236)*F);d[#d+1]=K(Y+math.sin(e*0.5236)*F)end;a.g:polyline(d)end;a.ink(C-2,Y-21,4,8);a.ink(C-2,Y+14,4,8);a.ink(C-22,Y-2,8,4);a.ink(C+14,Y-2,8,4)end
for V,I in ipairs(i.ne)do local C,Y=a_+(I[1]-0.5)*aY,aQ+aJ/2
if I[2]==1 then a.ink(C-20,Y-8,40,14);a.cut(C-12,Y-3,24,4);a.ink(C-3,Y+4,6,12);if I[3]>0 then a.cut(C-18,Y-6,36,3);a.cut(C-26,Y+9,52,16);a.text(C-26,Y+9,b(false,'belt'),52,14,true)end else a.line(C-18,Y-8,C+18,Y+8);a.line(C+18,Y-8,C-18,Y+8)end
end
for V,k in ipairs(i.fr)do c_(a_+(k[1]-0.5)*aY,aQ+H((k[2]-0.5)*aJ),false,k[3]==0)end
c_(a_+(i.x-0.5)*aY,aQ+H((i.y-0.5)*aJ),true)for ar=1,as do for q=1,aD do a.hit(a_+(q-1)*aY,aQ+(ar-1)*aJ,aY,aJ,ah(function()ak.soldier.tap(i,q,ar)end),q..':'..ar)end end
a.oy=m
a.bold(16,446,b(false,'Wounds: ')..i.hit..b(false,' of 3'),170,18);a.text(186,447,b(false,'until dusk ')..i.t..b(false,' · grenades ')..i.gr,240,17)a.wrap(i.msg or b(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)
a.btn(8,552,228,56,b(false,'Lie down'),ah(function()i.msg=nil;i.low=1;br(i)end))a.btn(244,552,228,56,b(false,'Crawl back'),ah(function()bf(0,b(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))
end
end,
[6]=function(ak,b,bj,ap,B,bf,x,D,K)
return function(i)
local aK={}local function bT(h)return b(false,'Sector ')..h..': 'end
local c4=K((ap.s(4)-5)/3)for h,j in ipairs(i.s)do
local bx=bj[j.t][2]if j.atk then
local t,n=j.u+B(3)-1+(j.fire and 1 or 0)+x(0,c4),j.e+(j.hit and 0 or bx)+B(3)-1
if j.e==0 or t>n then j.p=j.p+1;j.e=x(0,j.e-1);if j.e>0 and B(3)==1 then j.u=j.u-1;i.lost=i.lost+1 end;j.dig=nil;aK[#aK+1]=bT(h)..b(false,'moved forward.')
else local l=n-t>=3 and 2 or 1;l=D(l,j.u);j.u=j.u-l;i.lost=i.lost+l;if t==n then j.e=x(0,j.e-1)end;aK[#aK+1]=bT(h)..b(false,'the attack failed.')end
elseif j.hit then
local t,n=j.e+B(3)-1,j.u>0 and j.u+bx+(j.dig and 1 or 0)+B(3)-1+x(0,c4)or 0
if j.u==0 then j.p=j.p-2;aK[#aK+1]=bT(h)..b(false,'the enemy walked through an empty place.')elseif t>n then j.p=j.p-1;j.u=j.u-1;i.lost=i.lost+1;j.dig=nil;aK[#aK+1]=bT(h)..b(false,'fell back.')else j.e=x(0,j.e-1);aK[#aK+1]=bT(h)..b(false,'the blow was beaten off.')end
end
j.atk,j.fire,j.see=nil,nil,nil
end
if i.er>0 and B(3)>1 then i.er=i.er-1;local by=1;for h,j in ipairs(i.s)do if j.e<i.s[by].e then by=h end end;i.s[by].e=i.s[by].e+1;if i.s[by].see then i.s[by].see=nil end end
local af,dk,c6=0,nil,nil
for V,j in ipairs(i.s)do af=af+j.p;if j.p>=3 then dk=1 elseif j.p<=-3 then c6=1 end end
local aI=b(false,' Battalions that did not return: ')..i.lost..'.'i.log=aK;i.d=i.d+1;i.o=3;i.sum=af
if c6 then bf(0,b(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..aI)
elseif dk then bf(i.lost<=3 and 3 or 2,b(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..aI)elseif i.d>6 then bf(af>=3 and 3 or af>=1 and 2 or af>=-1 and 1 or 0,(af>=1 and b(false,'The line moved forward. On the map it is the width of a pencil.')or af>=-1 and b(false,'Everything stayed almost where it was. Except the people.')or b(false,'The line went back. A dry telegram came for you.'))..aI)
else ak.command.plan(i)end
end
end,
[7]=function(aa)
return function(u,q,c)if u==2 then for h=0,4 do local t,Q=q+({-28,-10,8,26,-1})[h+1],c+({0,-5,2,-3,9})[h+1];aa.shape({t-8,Q+8,t,Q-10,t+8,Q+8},3)end
elseif u==3 then for h=0,2 do aa.path({q-34+h*8,c+10-h*8,q-14+h*4,c-2-h*6,q+14-h*4,c-2-h*6,q+34-h*8,c+10-h*8})end
elseif u==4 then for s=-1,1,2 do aa.path({q-45,c+s*5,q-22,c-5+s*5,q,c+3+s*5,q+22,c-5+s*5,q+45,c+s*5})end
elseif u==5 then aa.house(q-18,c+10,18,14);aa.house(q+14,c+10,22,16)end
end
end,
[8]=function(ak,b,bj,cN,a9,aa,cP,az,w,a,ah,T,H,cX,c3,b8)
return function(i,c)local av='';for V,j in ipairs(i.s)do av=av..j.t..':'..j.p..','end
a.text(16,70,b(false,'Day ')..i.d..b(false,' of 6 · orders ')..i.o..b(false,' · reserve ')..i.r..b(false,' · salvoes ')..i.gun,420,17)
aa.show('staff'..av,8,112,471,392,function()local d,e={},{}for h,j in ipairs(i.s)do local q,ae=a9+(h-1)*az,cN-j.p*cP;d[#d+1]=q;d[#d+1]=ae;d[#d+1]=q+az;d[#d+1]=ae
for s=0,7 do aa.path({q+4+s*11,ae-2,q+10+s*11,ae-10})end
c3(j.t,q+az/2,ae-34);c3(j.t,q+az/2,ae+72)
end
for s=0,2 do local ae={};for p=1,#d,2 do ae[p],ae[p+1]=d[p],d[p+1]+s end;aa.path(ae)end
for h=1,4 do for s=0,13 do aa.path({a9+h*az,116+s*20,a9+h*az,124+s*20})end end
aa.box(a9-3,113,az*5+6,278);aa.box(a9-1,115,az*5+2,274)end)local m=a.oy;a.oy=0
for h,j in ipairs(i.s)do
local q,ae=a9+(h-1)*az+az/2,cN-j.p*cP
cX(q,T(ae-66,130,360),(j.see)and tostring(j.e)or j.lo and(j.lo..'-'..j.lo+2)or'?',false)cX(q,T(ae+34,130,374),tostring(j.u),true)if j.dig then for s=0,4 do a.box(q-34+s*14,ae+8,13,7)end end
if j.atk then for s=-2,2 do a.line(q+32+s,ae+30,q+32+s,ae-14)end;for s=0,9 do a.line(q+32-s,ae-14+s,q+32+s,ae-14+s)end end
if j.hit and j.see then for s=-1,1 do a.line(q-32+s,ae-46,q-32+s,ae+4)end;for s=0,9 do a.line(q-32-s,ae+4-s,q-32+s,ae+4-s)end end
if i.sel==h then for s=1,3 do a.box(a9+(h-1)*az+s,115+s,az-s*2,274-s*2)end end
a.hit(a9+(h-1)*az,114,az,276,ah(function()i.sel=h end),'sector '..h)
end
a.oy=m
local j=i.s[i.sel];local u=bj[j.t]local ar=372
a.bold(16,ar,b(false,'Sector ')..i.sel..': '..w(u[1])..(u[2]>0 and b(false,', defence +')..u[2]or''),250,18)a.text(266,ar+1,j.see and(j.hit and b(false,'the enemy will strike!')or b(false,'the enemy is still'))or b(false,'the enemy is unknown'),200,16)
local ec,cy,c0=b8(i,j,true);local ed=b8(i,j,false)local b6=cy==c0 and tostring(cy)or cy..'-'..c0
a.text(16,ar+26,b(false,'Attack: ')..j.u..(j.fire and'+1'or'')..b(false,' against ')..b6..(j.hit and''or(bj[j.t][2]>0 and('+'..bj[j.t][2])or''))..b(false,', success ≈ ')..ec..'%',448,17)
a.text(16,ar+48,b(false,'If they strike: ')..j.u..(bj[j.t][2]+(j.dig and 1 or 0)>0 and('+'..bj[j.t][2]+(j.dig and 1 or 0))or'')..b(false,' against ')..b6..b(false,', we hold ≈ ')..ed..'%',448,17)a.wrap(#i.log>0 and table.concat(i.log,' ')or b(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),ar+74,444,20,2)
local dn={{'add',b(false,'Reinforce')},{'back',b(false,'To reserve')},{'see',b(false,'Scout')},{'gun',b(false,'Artillery')},{'dig',b(false,'Dig in')},{'atk',b(false,'Attack')}}for h,Q in ipairs(dn)do a.btn(8+(h-1)%3*156,492+H((h-1)/3)*52,152,46,Q[2],ah(function()ak.command.order(i,Q[1])end))end
a.btn(8,598,464,56,b(false,'Night: carry out the orders'),ah(function()ak.command.night(i)end))end
end,
[9]=function(ac,b,g,a,o,B)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aU=ac.inArmy()local a0=not aU and g.unfit(d,116,24,3)or(g.has(d,'blind')or d.traits.lame)and b(false,'not taken into the ranks')
if a0 then return b(false,'The medical board looked and sighed: ')..a0..b(false,'. You were sent home.')end
if ac.f then return''end
local bM,eg=nil,d.cash
if not aU and a.Jobs.current then bM=a.Jobs.current;a.Jobs.quit();bM.shiftsDone,bM.owed=0,0;d.cash=eg end
ac.f={r=aU or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bM,debt=d.rentDebt,cid=o.S(a.hero),q=B(3),was=aU}a.screen='front'return b(false,'You were given boots, a spoon and a number. The boots are small.')
end
end,
[10]=function(ac,a,x)
return function(d,an)local k=ac.f
local bd=a.noEvents;a.noEvents=true
local aF,R,bl=a.Week.newLedger(d),a.Jobs.current,d.cash
if k.was then a.Jobs.current=nil end
for V=1,an do
d.satiety=x(d.satiety,60);d.energy=x(d.energy,60);d.illness=0;d.health=x(d.health,45)
aF.stopReason=nil;d.cash,d.rentDebt=x(d.cash,bl),k.debt
if a.Week.passNight(aF,'dorm')=='dead'then break end
end
if k.was then a.Jobs.current=R end
a.noEvents=bd
end
end,
[11]=function(ac,E,aC,ao,a,T,d8)
return function()local k,d=ac.f,a.person
if not k or k.over then return false end
if ac.fighting()then a.screen='hands';return true end
return E.tx(function()d8(d,19)if not d.alive then ac.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if aC.cur and not aC.cur.stars then aC.cur=nil end
local ea=ao.craftLevel(d,24)return aC.gig(k.r>=119 and'command'or'soldier',{id='front',lv=T(k.n-(ea>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[12]=function(ac,ao,b,g,bE,w,a,T,B,cS,x)
return function(i,a4)
local k,d=ac.f,a.person
if not k then return''end
local X={}k.sum=k.sum+a4;k.n=k.n+1;k.q=B(3)d.stress=T((d.stress or 0)+8,0,100);ao.gainCraft(d,24,5+a4*2)if i.k=='soldier'then
d.health=x(12,d.health-i.hit*14)if i.hit>=3 and B(100)<=(a.year<1943 and 14 or 9)then cS(d,b(false,'Did not come back from the battlefield.'));return b(false,'The doctors did what they could.')end
local a0=i.hit>=3 and 55 or i.hit==2 and 14 or i.hit==1 and 3 or 0
if B(100)<=a0 then
local h=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[B(10)]local j=g.give(d,h,b(false,'Wounded at the front.'),true);if j then X[#X+1]=j;k.home=1 end
elseif i.hit>=3 then X[#X+1]=b(false,'A month in hospital, and you are whole again.');a.Body.hurt(d,B(2)==1 and'cut'or'ribs','')end
if i.sv and i.sv>0 and a4>0 then k.med=x(k.med or 0,2)end
if i.hit>=3 and not k.home and B(2)==1 then k.home=1 end
elseif a4==0 and B(100)<=5 then cS(d,b(false,'A shell hit the headquarters.'));return b(false,'A shell hit the headquarters.')end
if a4==3 then k.med=x(k.med or 0,k.r>=119 and 3 or 1)end
if a4>=2 and k.r~=118 and k.r~=120 and B(100)<=(a4==3 and 75 or 35)then k.r=k.r+1;X[#X+1]=b(false,'You are promoted: ')..w(bE[k.r])..'.'elseif a4==3 and k.r==118 and(d.edu or 1)>=3 and B(3)==1 then k.r=119;X[#X+1]=b(false,'You were given a regiment: you are a colonel.')end
if k.n>3 or k.home then k.over=1 end
local bd=ac.war();if bd then bd.tilt=T((bd.tilt or 0)+(a4-1.5)*(k.r>=119 and 6 or 1.5),-25,25)end
return table.concat(X,' ')end
end,
[13]=function(ac,E,ao,al,b,g,cd,ba,bE,W,w,a,o,x)
return function()local k,d=ac.f,a.person;if not k then return false end
return E.tx(function()d.mil=x(d.mil or 0,k.r);d.cash=d.cash+30+(k.r-115)*15;d.rentDebt=k.debt
d.vet={y=a.year,w=d.vet and not ac.war()and d.vet.w or 1,m=k.med and 1 or d.vet and d.vet.m or 0,live=ac.war()and 1 or nil}if k.med then ao.gainCraft(d,24,4);if k.cid then a.Politics.addFame(k.cid,k.med*5)end end
local j=b(false,'The front is behind you. Rank: ')..w(bE[k.r])..(k.med and b(false,', award: ')..w(cd[k.med])or'')..'.'
ba.add(j,true);a.log(b(false,'The army'),j)if k.job and o.S(a.hero)==k.job.cid and not a.Jobs.current and not g.unfit(d,k.job.roleId,k.job.craftId,k.job.load)then a.Jobs.current=k.job;d.job,d.jobTitle=k.job.roleId,k.job.posTitle..' · '..(k.job.employer or'');a.err=b(false,'Your post was kept for you.')
elseif k.was and a.Jobs.current then
if g.unfit(d,k.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(false,'You were seen off from the service with honours and a pension.')elseif k.r>k.was then ac.promote(k.r)end
end
local bd=ac.war();if bd then bd.served=1 end
ac.f=nil;a.screen=o.S(a.hero)and'place'or'map'local a0;for V,h in ipairs({'blind','leg','arm','eye'})do if not a0 and g.has(d,h)and not d.seen1 then a0=h end end
if a0 and d.pension then d.seen1=1;W.push('maimed',{n=w(al[a0][1])..'.'})end
return true
end)end
end,
[14]=function(ac,E,dt,b,ap,ba,a,o)
return function()local k,d=ac.f,a.person;if not k or k.over then return false end
return E.tx(function()local f=k.cid or d.startCid or 1
if k.was and a.Jobs.current then a.Jobs.quit()end
ac.f=nil;a.screen=o.S(a.hero)and'place'or'map'
ba.add(b(false,'Left the front without leave.'),true);d.mil=nil
if ap.hit((ap.sneak(48)))then a.err=b(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');a.Politics.addFame(f,-10)
else a.err=b(false,'A patrol met you at the second barn.');dt.openCase(f,b(false,'Desertion'),60,40,2)end
return true
end)end
end,
[15]=function(ac,ao,b,cd,dD,aa,bE,w,a,o,D)
return function()local k,d=ac.f,a.person
if not k then a.screen=o.S(a.hero)and'place'or'map';return end
a.header(b(false,'The front'),b(false,'rank: ')..w(bE[k.r])..b(false,' · battles behind ')..k.n-1 ..b(false,' of 3'))aa.show('front'..D(3,k.n),8,88,471,330,function()aa.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});aa.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for F=0,2 do for h=0,6 do aa.shape(aa.oval(276+h*30+F%2*14,292-F*17,17,9,12),F==1 and 3 or 2)end end
for h=0,3 do local q=262+h*64;aa.path({q,246,q+20,206});aa.path({q+20,246,q,206});aa.path({q-8,232,q+60,222});aa.path({q-8,218,q+60,234})end
aa.solid(62,224,8,76);aa.box(40,252,52,48);aa.shape({20,252,66,218,112,252},3)
for h=0,2 do local q=330+h*46;for e=0,3 do aa.ball(q+e*5,170-e*15-h*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
aa.path({8,196,90,182,180,190,280,178,380,188,471,180})aa.path({120,120,128,112,136,118,144,112,152,120});aa.path({176,138,182,132,188,137,194,132,200,138})
for s=0,2 do aa.path({8,301+s,471,301+s})end;aa.lines(8,304,463,22,5)end)local c=322
if k.over then
c=a.wrap(k.home and b(false,'The war is over for you: a stretcher, a train, white sheets.')or b(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),c,444,26,4)+8
if k.med then c=a.wrap(b(false,'Going home with you: ')..w(cd[k.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b(false,'Home'),ac.home)return
end
c=a.wrap(w(dD[k.n][k.q]),c,444,26,4)+8
a.wrap(k.r>=119 and b(false,'A battle lies ahead. You command the troops.')or b(false,'The attack is in three weeks. Your part is to reach that trench.'),c,444,24,2)
a.text(16,520,b(false,'Health ')..d.health..b(false,' · drill ')..ao.craftLevel(d,24),448,18)a.btn(8,552,464,70,ac.fighting()and b(false,'Back to the battle')or b(false,'Into battle'),ac.battle)if ac.fighting()then return end
a.btn(8,632,464,54,b(false,'Slip away through the wood at night'),function()a.confirm(b(false,'Desert?'),b(false,'If you are caught there will be a trial, and a strict country hangs deserters in war. If not, you will remember it yourself.'),ac.desert,b(false,'Leave'))end)
end
end,
[16]=function(E,ao,b,a,T)
return function(cx,cC,bl,aR,cU)
return{cx,function()local d=a.person
if d.cash<bl then a.err=b(false,'You need ')..a.dollars(bl)..'.';return end
if not a.Week.spend(cC)then return end
E.tx(function()d.cash=d.cash-bl
d.stress=T((d.stress or 0)-(aR.n or 0),0,100);d.satiety=T(d.satiety+(aR.s or 0),0,100)
d.energy=T(d.energy+(aR.e or 0),0,100);d.mood=T((d.mood or 60)+(aR.m or 0),0,100)if aR.h then ao.heal(d,aR.h)end
if cU then cU(d)end
a.err=a.err or b(false,'That helped.')end)end}end
end,
[17]=function(E,M,b,a,o,ah,T,bn,x,v,cH)
return function(h)local d,f=a.person,o.S(a.hero)local u=f and o.Cities()[f];if u and u.ghost then f,u=nil,nil end
local X={}local function P(q)if q and#X<7 then X[#X+1]=q end end
local df=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()E.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local bM=a.Jobs.current
if h==4 then
P(df)if u then
P(ah(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))P(ah(b(false,'Bar · 1 h 30 min, ')..a.dollars(a.Civic.at(4))..b(false,' · nerves -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
P(ah(b(false,'Bath house · 2 h, ')..a.dollars(a.Civic.at(3))..b(false,' · nerves -15, energy +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if u.class>=2 then P(ah(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · nerves -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
P(bn(b(false,'Talk to people · nerves -3'),'place',3))else P(ah(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
P(cH(b(false,'A day of rest · nerves -12')))
elseif h==3 then
if(d.rations or 0)>0 then P({b(false,'Eat a ration · you have ')..d.rations,function()a.UI.eatRation()end})end
if u then
P(ah(b(false,'Canteen · 45 min, ')..a.dollars(a.Civic.at(2))..b(false,' · food +42'),45,a.Civic.at(2),{s=42,m=5}))
if u.class>=2 then P(ah(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · food +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
P(ah(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if M.guest and v()-M.guest<6 then a.person.satiety=x(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;M.guest=v()end))
P(bn(b(false,'Buy food for the road'),'shop'))end
P(bn(b(false,'Eat more every day: the food plan'),'week_plan'))elseif h==2 then
P(df)if d.napDay~=v()then P({b(false,'Lie down · 2 h · energy +')..(E.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;E.tx(function()d.napDay=v();d.energy=T(d.energy+(E.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if u and M.cup~=v()then P(ah(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()M.cup=v()end))end
P({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
P(cH(b(false,'A day of rest, no shift')))if f and d.housing~='own'then P(bn(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then P({b(false,'Take medicine · you have ')..d.meds,function()a.UI.takeMeds()end})end
P(bn(b(false,'What hurts and how to treat it'),'body'))if u then P(bn(b(false,'See a doctor'),'clinic'))end
if u and M.walk~=v()then P(ah(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()M.walk=v()end))end
P(cH(b(false,'A day in bed')))P(bn(b(false,'Eat better: the food plan'),'week_plan'))end
return X
end
end,
[18]=function(b,a)
return function(d,h)local V,ep,cY=a.Week.shelterInfo(d)if h==4 then
local l=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..l..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(d.traits and d.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif h==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif h==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(ep))..(type(cY)=='number'and', +'..cY or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
end,
[19]=function(b,bD,w,a,T,H,ej,di,ay)
return function()local d=a.person
local h=T(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),w(bD[h])..': '..di(d,h)..b(false,' of 100'))a.tabs({w(bD[1]),w(bD[2]),w(bD[3]),w(bD[4])})a.box(8,206,464,18);a.ink(10,208,H(460*T(di(d,h),0,100)/100),14)
local c=a.wrap(ay(d,h),232,444,22,4)+8
a.bold(16,c,b(false,'What helps now:'),448,19);c=c+27
for V,F in ipairs(ej(h))do if c+48<=700 then a.btn(8,c,464,48,F[1],F[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[20]=function(b,r,a,T,H,x,D)
return function(c,bP)r.sum=T(r.sum,0,x(0,bP))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(r.sum),448,30,true)local function av(i,F,A,cx,bm)a.btn(8+i*93,c+62+F*54,A,50,cx,bm)end
local function P(e)return function()r.sum=D(bP,r.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for F=0,2 do for i=0,2 do local e=tostring(F*3+i+1);av(i,F,89,e,P(e))end end
av(0,3,89,'0',P('0'));av(1,3,89,'00',P('00'));av(2,3,89,b(false,'Erase'),function()r.sum=H(r.sum/10)end)
av(3,0,182,b(false,'Everything'),function()r.sum=bP end)av(3,1,182,b(false,'Half'),function()r.sum=H(bP/2)end)av(3,2,182,b(false,'One tenth'),function()r.sum=H(bP/10)end)av(3,3,182,b(false,'Clear'),function()r.sum=0 end)
return c+62+4*54+4
end
end,
[21]=function(E,b,Z,r,U,a,H,x,D)
return function(f,l)local d=a.person
local V,aA=U.ensureCityGov(f)l=H(l)if U.mayorCid~=f or l<1 then return false,b(false,'Name the sum.')end
if l>aA then return false,b(false,'The treasury does not hold that much.')end
return E.tx(function()local aG=l/x(1,aA)U.treasury[f]=aA-l;d.cash=d.cash+l
Z.took=Z.took+l;Z.susp=D(100,Z.susp+r.noise(aA,l))
d.stress=D(100,(d.stress or 0)+4+H(aG*14))if aG>=0.3 then U.changeApproval(f,-H(aG*20))end
a.err=aG>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or aG>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or aG>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(l)..'.')return true
end)end
end,
[22]=function(o)
return function(f)local cr,q,c=o.Cities()[f].country,o.xy(o.cityHex(f))local bt={}for h,u in ipairs(o.Cities())do
if u.country~=cr and not u.ghost then
local t,Q=o.xy(o.cityHex(h));local n=(t-q)^2+(Q-c)^2
local e=bt[u.country]if not e or n<e[2]then bt[u.country]={h,n}end
end
end
local X={}for V,e in pairs(bt)do X[#X+1]=e end
table.sort(X,function(t,Q)return t[2]<Q[2]or t[2]==Q[2]and t[1]<Q[1]end)for h=1,#X do X[h]=X[h][1]end
while#X>3 do X[#X]=nil end
return X
end
end,
[23]=function(E,b,_,Z,r,U,z,a,o,B,H,D,bS,v)
return function(f,h,bs)local d=a.person
if U.mayorCid~=f or o.S(a.hero)~=f then return false,b(false,'You must flee from your own town.')end
if not o.Cities()[bs or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local bu,b8,aO=r.fare(h,f),r.chance(h),Z.took
if d.cash<bu then return false,b(false,'You need ')..a.dollars(bu)..'.'end
if not a.Week.spend(240)then return false,a.err end
return E.tx(function()d.cash=d.cash-bu;d.stress=D(100,(d.stress or 0)+15)local bb=aO>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bI,an=120+H(D(aO,4000000)/4),aO>0 and r.term(f,aO)or 14
local cr=o.Cities()[f].country
if a.Odds.hit(b8)then
r.owe(f,aO)bS(bs)local J=_.openCase(f,bb,bI,an,7);if a.Code.grand(f,aO)then J.grand=1 end
Z.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
U.addFame(f,-60)if aO>0 then z.hunt={cr,aO,v()+25+B(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..o.title(o.Cities()[bs])..', '..a.dollars(aO)..'.',true)end
a.err=b(false,'The border is behind you. ')..o.title(o.Cities()[bs])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
r.owe(f,aO);r.seize()local J=_.openCase(f,bb,bI,an,3);if a.Code.grand(f,aO)then J.grand=1 end
Z.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
U.addFame(f,-40)a.err=h==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or h==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
end,
[24]=function(b,r,U,z,w,a,o,x,D,K,dj)
return function(f,l)local aB=r.given(f)local ag=x(l>=20 and 1 or 0,K(dj(f,aB+l))-K(dj(f,aB)))
if aB>0 and l<20 then ag=0 end
local eh=r.rank(f,aB)z.g[f]=aB+l
U.addFame(f,ag)if U.mayorCid==f then U.changeApproval(f,D(15,K(ag/2)))end
local F=r.rank(f)if F and F~=eh then
a.log(b(false,'Gratitude'),o.title(o.Cities()[f])..': '..w(F[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..o.title(o.Cities()[f])..': '..w(F[2])..'.')end
return ag,F
end
return ag
end
end,
[25]=function(E,aZ,b,Z,r,U,w,O,a,o,H,x,D,K)
return function(f,aH,l)local d=a.person
l=H(l)if l<1 then return false,b(false,'Name the sum.')end
if l>d.cash then return false,b(false,'Not enough money.')end
local V,aA=U.ensureCityGov(f)return E.tx(function()d.cash=d.cash-l
local j
if aH=='town'then
U.treasury[f]=aA+l
if U.mayorCid==f and Z.took>0 then
local Q=D(l,Z.took);Z.susp=x(0,Z.susp-K(40*Q/Z.took));Z.took=Z.took-Q
j=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else j=b(false,'The treasury received ')..a.dollars(l)..'.'end
elseif aH=='poor'then
if a.Power then a.Power.honor=a.Power.honor+D(5,1+H(l/200))end
d.mood=D(100,(d.mood or 60)+D(15,3+H(l/100)));d.stress=x(0,(d.stress or 0)-D(12,2+H(l/100)))local d2=H(l/x(0.2,U.flow(f).wage/60))j=b(false,'Enough for meals: ')..a.num(d2)..b(false,'. The queue is polite, the soup is thick.')
else
local A=r.weeks(f,aH,l)if A>=1 then
local t=U.acts[f]or{};U.acts[f]=t
local m=t[aH]t[aH]={x(m and m[1]or 0,A>=26 and 2 or 1),D(104,(m and m[1]>0 and m[2]or 0)+A)}aZ.refresh();O.touch()j=b(false,'It will last, weeks: ')..t[aH][2]..'.'
else j=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[aH]end
end
local ag,F=r.note(f,l)a.err=j..(ag>0 and b(false,' Fame +')..ag..'.'or'')..(F and b(false,' You now have: ')..w(F[2])..'.'or'')a.log(b(false,'Patron'),o.title(o.Cities()[f])..': '..a.dollars(l)..'. '..j)r.sum=0
return true
end)end
end,
[26]=function(b,Z,r,U,w,O,a,o,x,aV,bz)
return function(f,u)
local k=U.flow(f)local dg,aA=U.ensureCityGov(f)local dd,eq,aL=U.cityBudgetNumbers(f)local aU=O.revenue(f)local ax=dd-x(0,aU)local bk=k.people+k.firms+k.land
a.header(b(false,'The town\'s money'),o.title(u)..b(false,' · treasury ')..r.short(aA))
local c=78
a.bold(16,c,b(false,'Comes in a week ')..r.short(dd),448,21);c=c+32
bz(c,b(false,'From wages, ')..aV(dg*0.6),r.short(ax*k.people/bk),a.num(k.work)..b(false,' people earn on average ')..a.dollars(k.wage));c=c+50
bz(c,b(false,'From firms, ')..aV(dg*0.25),r.short(ax*k.firms/bk),b(false,'firms ')..a.num(u.firms or 0)..b(false,', they sell for ')..r.short(k.sales));c=c+50
bz(c,b(false,'From land and houses'),r.short(ax*k.land/bk));c=c+28
if aU>0 then bz(c,b(false,'Town buildings'),r.short(aU));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b(false,'Goes out a week ')..r.short(eq),448,21);c=c+32
for V,bg in ipairs(Z.LINES)do
a.card(8,c-4,464,38,function()r.mode,r.arg,r.up='line',bg[1],'flow'end)
a.text(18,c+4,w(bg[2]),270,18);a.bold(300,c+4,r.short(Z.cost(f,bg)),130,19,true);a.bold(448,c+2,'›',20,22)c=c+42
end
if aU<0 then bz(c,b(false,'Town buildings'),r.short(-aU));c=c+28 end
if Z.debt>0 and U.mayorCid==f then bz(c,b(false,'The loan'),r.short(Z.debtWk or 0));c=c+28 end
a.bold(16,c+4,b(false,'Result of the week ')..(aL>=0 and'+'or'')..r.short(aL),448,20)end
end,
[27]=function(b,Z,r,U,dF,w,a,o,bQ)
return function(f,u)local bg=bQ(r.arg)or Z.LINES[1]local av=bg[1]a.header(w(bg[2]),o.title(u)..b(false,' · money ')..Z.level(f,av)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(Z.cost(f,bg)),448,24)local c=124
if Z.cost(f,bg)==0 then c=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),c,444,24)
else for h,s in ipairs(dF[av])do
local l,aM,af=r.staff(f,av,h)a.card(8,c,464,74)a.bold(18,c+9,w(s[1]),300,20);a.bold(322,c+9,r.short(af),140,20,true)a.text(18,c+42,l and(a.num(l)..b(false,' people · ')..a.dollars(aM)..b(false,' a week each'))or b(false,'things, not people'),440,18)
c=c+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(U.flow(f).wage)..b(false,' a week. Cut the money and there will be fewer people.'),c+8,444,24)end
end,
[28]=function(b,Z,r,U,a,x,bW,aX)
return function(f,u)
local V,aA=U.ensureCityGov(f)aA=x(0,aA)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(aA))local c=a.wrap(Z.took>0 and b(false,'You have already taken ')..a.dollars(Z.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
c=bW(c,aA)local l=r.sum
local aG=l/x(1,aA)a.bold(16,c+6,l<1 and' 'or aG>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or aG>=0.15 and b(false,'It will be noticed soon')or aG>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,c+38,464,64,l>0 and b(false,'Take ')..a.dollars(l)or b(false,'Enter the sum'),function()if l<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(l)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(f,Z.took+l)..b(false,', and what was stolen is taken back.'),aX(function()local ai,G=r.steal(f,l);if ai then r.sum=0 end;return ai,G end),b(false,'Take'))
end)end
end,
[29]=function(cM,b,r,w,a,bQ,x,bW,aX)
return function(f,u)local d=a.person
local F=r.rank(f)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(d.cash)..(r.given(f)>0 and b(false,' · given so far ')..r.short(r.given(f))or''))
if F then a.text(16,112,b(false,'The town remembers: ')..w(F[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local bU={}for h,I in ipairs(cM)do bU[h]=w(I[2])end
a.tabs(bU)local I=cM[a.filter]local c=a.wrap(w(I[3]),210,444,24,2)+8
c=bW(c,x(0,d.cash))local A=r.weeks(f,I[1],r.sum)if bQ(I[1])and r.sum>0 then a.text(16,c+2,A>=1 and b(false,'Enough for weeks: ')..A or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,c+30,464,62,r.sum>0 and b(false,'Give ')..a.dollars(r.sum)or b(false,'Enter the sum'),aX(function()return r.give(f,I[1],r.sum)end))end
end,
[30]=function(b,r,a,b7,x,bW)
return function(f,u)local A,d=r.arg,a.person
if not A or A.e then b7();return end
a.header(a.Great.name(A),b(false,'you have ')..a.dollars(d.cash))local c=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(A.c,A.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
c=bW(c,x(0,d.cash))a.btn(8,c+20,464,64,r.sum>0 and b(false,'Give ')..a.dollars(r.sum)or b(false,'Enter the sum'),function()if r.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(A,r.sum)then b7()end
end)end
end,
[31]=function(b,Z,r,w,a,o,dH,T,aX)
return function(f,u)
local d=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(d.cash)..b(false,' · from the treasury ')..r.short(Z.took))local c=78
local S=r.havens(f)if#S==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),c,444,26);return end
r.to=T(r.to or 1,1,#S)a.bold(16,c,b(false,'Where to'),448,20);c=c+30
for h,i in ipairs(S)do
a.card(8,c,464,54,function()r.to=h end)if r.to==h then a.ink(8,c,8,54)end
a.bold(26,c+5,o.title(o.Cities()[i]),430,19);a.text(26,c+29,o.title(o.Countries()[o.Cities()[i].country]),430,16)
c=c+60
end
a.bold(16,c+4,b(false,'How'),448,20);c=c+34
for h,e in ipairs(dH)do
a.card(8,c,464,92,function()r.way=h end)if r.way==h then a.ink(8,c,8,92)end
local bu=r.fare(h,f)a.bold(26,c+6,w(e[1]),430,19)a.wrapAt(w(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(false,'chance ')..r.chance(h)..'% · '..(bu>0 and a.dollars(bu)or b(false,'free')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b(false,'Flee'),function()local bs=S[r.to]a.confirm(b(false,'Flee?'),o.title(o.Cities()[bs])..'. '..b(false,'Chance ')..r.chance(r.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),aX(function()return r.flee(f,r.way,bs)end),b(false,'Flee'))
end)end
end,
[32]=function(r,U,O,a,o,cT,b7)
return function()local f=r.mode=='great'and r.arg and r.arg.c or(r.mode=='flow'or r.mode=='line')and(U.mayorCid>0 and U.mayorCid or O.cid)or o.S(a.hero)if r.mode=='flow'and r.back and r.back[1]=='town_sum'then f=O.cid or f end
local u=f and o.Cities()[f]
if not u or u.ghost or not cT[r.mode or'']or(r.mode=='steal'or r.mode=='flee')and U.mayorCid~=f then a.screen=a.hero and o.S(a.hero)and'place'or'map';return end
cT[r.mode](f,u)if a.screen~='purse'then return end
a.bottom(function()if r.mode=='line'and r.up then r.mode,r.up=r.up,nil else b7()end end)
end
end,
[33]=function(a)
return function(a1)a1=a1 or 1
local function F(e,l)return a.roll(a1*131+17,870+e,l)end
local j=F(1,10)local aS=j<=3 and 1 or j<=7 and 2 or 3
local s=F(2,10)
local bv=s<=2 and 1868+F(3,50)or s<=8 and 1920+F(3,75)or 9999
if aS==3 then bv=bv+25 elseif aS==1 then bv=bv-15 end
local dZ=not(aS==1 and a.year>=1975)return{harsh=aS,death=a.year<bv,gone=bv,life=dZ,top=aS==1 and 21 or aS==2 and 25 or 30,
k=aS==1 and 0.7 or aS==2 and 1 or 1.4,board=aS==1 and 12 or aS==2 and 18 or 25}end
end,
[34]=function(M,b,a,o,am,H,D,K)
return function(f,l)local ad=M.law(o.Cities()[f].country)if M.grand(f,l)and ad.harsh==3 and ad.death then return b(false,'the death penalty')end
local n=M.term(f,l)*ad.k*1.25
if ad.life and n>ad.top*am then return b(false,'prison for life')end
n=D(K(n),ad.top*am)if not a.ru then return M.span(n)end
local c=H(n/am+0.5)return c>=1 and c..(c%10==1 and c%100~=11 and' года тюрьмы'or' лет тюрьмы')or H(n/30)..' мес. тюрьмы'end
end,
[35]=function(_,L,a,o,H,bw,x,D,v,K)
return function(f,bb,bI,an,dR)local h=bw(bb)
if h then an=x(an,h[2])end
local d=a.person
an=K(an*(1+0.25*D(4,L.terms)))if d and(d.probation or 0)>v()then an=an+x(10,H(an/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bb,an)end
local u=o.Cities()[f]local a1=u and u.country or 1
local J=_.legalCase
if J and J.country==a1 then
if not J.charge:find(bb,1,true)then J.charge=J.charge..', '..a.lower(bb)end
J.fine=J.fine+bI
J.prisonDays=x(J.prisonDays,an)+H(D(J.prisonDays,an)/2)else
J={country=a1,cid=f,charge=bb,dueDay=v()+(dR or 3),fine=bI,prisonDays=an,hasLawyer=false}
_.legalCase=J
end
if h and h[3]==1 then J.kills=(J.kills or 0)+1 end
if h and h[3]==2 and a.Army and a.Army.war()then J.war=1 end
return J
end
end,
[36]=function(M,_,L,W,a,B,bw,v)
return function(d,an,bw,J)_.prisonDays=an;_.servedDays=0
d.traits=d.traits or{};d.traits.record=true
_.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
L.enter(an)L.kind,L.kills,L.crime,L.co,L.day=bw,J.kills,J.charge,J.country,v()L.kill=bw=='death'and v()+90+B(60)or nil
L.app,L.beg=nil,nil
W.push('law_said',{m=J.charge,s=bw or M.span(an),d=an})
if#W.q>1 then table.insert(W.q,1,table.remove(W.q))end
end
end,
[37]=function(M,b_,b,_,ap,L,a,am,B,cs,d_,x,D,v,K,aW)
return function(d,aF)local J=_.legalCase
local ad=M.law(J.country)
if ap.hit((_.mercy(J)))then
_.legalCase=nil;ap.xp(6)if a.Purse then a.Purse.clear()end
return aW(aF,b(false,'The court acquitted you: ')..J.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local n=K(J.prisonDays*ad.k*M.soft(J)*(0.75+B(50)/100))local cl=M.capital(J,ad)local dX=not d.probation and L.terms==0 and not(d.traits and d.traits.record)if cl and B(100)<=(ad.harsh==3 and 60 or 35)*M.soft(J)+((J.kills or 0)>=2 and 20 or 0)then cs(d,b_,'death',J);return aW(aF,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if ad.life and(n>ad.top*am or B(100)<=d_(J,ad)*M.soft(J))then cs(d,b_,'life',J);return aW(aF,b(false,'The sentence: prison for life.'))end
n=D(n,ad.top*am)if dX and n<=90 and d.cash<J.fine then
_.legalCase=nil;d.probation=v()+180
return aW(aF,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif d.cash>=J.fine and n<=21 or J.hasLawyer and n<=120 and a.roll(J.cid,v(),10)<=_.countryLaw(J.country).courtIndep then
local l=D(d.cash,n<=21 and J.fine or J.fine+n*4)d.cash=d.cash-l;_.legalCase=nil
return aW(aF,b(false,'The court was content with a fine: ')..a.dollars(l)..'.')end
cs(d,x(1,n),nil,J)aW(aF,b(false,'The sentence: ')..M.span(n)..b(false,' in prison.'))
end
end,
[38]=function(E,M,b,_,ap,L,a,am,a2,B,x,v,K)
return function(bY)local d=a.person
if L.app then return false,b(false,'The appeal has been heard.')end
if not L.kind and v()-(L.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local aI=M.appealFee(bY)if d.cash<aI then return false,b(false,'You need ')..a.dollars(aI)..'.'end
return E.tx(function()
d.cash=d.cash-aI;L.app=1
local l=M.appealOdds(bY)if not ap.hit(l)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local ad=M.law(L.co)
if L.kind=='death'and ad.life then L.kind,L.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif L.kind then a2(K(ad.top*am*0.8),b(false,'The higher court set another term: ')..M.span(K(ad.top*am*0.8))..'.')
else local n=x(1,K(_.prisonDays*(0.45+B(30)/100)));a2(n,b(false,'The higher court cut the term. Left: ')..M.span(n)..'.')end
return true
end)end
end,
[39]=function(E,M,b,_,ap,L,a,am,a2,H,x,v)
return function()if L.beg and v()-L.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(v()-L.beg)..'.'end
return E.tx(function()L.beg=v()if not ap.hit(M.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if L.kind=='death'then L.kind,L.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif L.kind=='life'then a2(15*am,b(false,'A pardon: fifteen years left instead of life.'))
else a2(x(1,H(_.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
end,
[40]=function(b_,b,_,L,W,a,am,a2,B,x,v,K,aW)
return function(d,aF)if L.kind then _.prisonDays=b_ end
if L.kill then
if v()>=L.kill-1 and not L.eve and not a.noEvents then L.eve=1;W.push('law_eve',{})end
if v()>=L.kill and not(W.q[1]and W.q[1].k=='law_eve')then
L.kill=nil
if B(100)<=8 then L.kind='life';aW(aF,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
d.alive=false;d.health=0;d.deathCause='verdict';_.prisonDays=0
_.checkDeathBio()return
end
end
if L.served%90==0 and L.served>0 and B(28)==1 and L.kind~='death'then
if L.kind=='life'then a2(20*am,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(L.kills or 0)>0 then a2(x(1,K(_.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else a2(_.prisonDays<am and 1 or K(_.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if aF then aF.stopReason=a.err end
end
end
end,
[41]=function(M,b,L,a,b3,v)
return function()if not a.jailed()then b3();return end
a.header(b(false,'Appeals and petitions'),M.left())local c=a.wrap(b(false,'Sentence: ')..(L.crime or b(false,'a debt'))..'. '..(L.kind=='death'and b(false,'Death.')or L.kind=='life'and b(false,'Prison for life.')or M.span(L.total)..'.'),76,444,25,3)+10
local function aX(bm)return function()local ai,G=bm();if not ai then a.err=G end end end
a.bold(16,c,b(false,'Appeal'),448,20)local bO=not L.kind and v()-(L.day or-99)>31
c=a.wrap(L.app and b(false,'It has been heard; they do not take a second one.')or bO and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),c+28,444,23)+6
if not L.app and not bO then
a.btn(8,c,464,56,b(false,'An ordinary lawyer · ')..a.dollars(M.appealFee())..' · '..M.appealOdds()..'%',aX(function()return M.appeal()end))
a.btn(8,c+62,464,56,b(false,'A famous one · ')..a.dollars(M.appealFee(true))..' · '..M.appealOdds(true)..'%',aX(function()return M.appeal(true)end));c=c+128
end
a.bold(16,c,b(false,'Ask for a pardon'),448,20)c=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),c+28,444,23)+6
a.btn(8,c,464,56,b(false,'Write a petition · ')..M.begOdds()..'%',aX(M.beg));c=c+70
a.bold(16,c,b(false,'Parole'),448,20)local Q=M.board()-L.served
c=a.wrap(L.kind=='death'and b(false,'The board does not hear those sentenced to death.')or Q>0 and b(false,'The board will hear you in: ')..M.span(Q)..'.'or b(false,'The board is ready to hear you.'),c+28,444,23)+6
if Q<=0 then a.btn(8,c,464,56,b(false,'Ask for parole'),aX(L.parole))end
a.bottom(b3)end
end,
[42]=function(M,b,w,a,o,am,b3,x,D,K)
return function()local a1=o.C(a.hero)local ad=M.law(a1)a.header(b(false,'The criminal code'),o.title(o.Countries()[a1]or{})or'')
local c=a.wrap((ad.harsh==1 and b(false,'The laws are mild. ')or ad.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(ad.death and b(false,'There is a death penalty: for murder')..(ad.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(ad.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(ad.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..M.span(ad.top*am)..'.',74,444,24)+10
local f=o.S(a.hero)or 1
local bB=(a.Civic.meanWeeklyWage(o.Cities()[f])or 40)
local ek={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*am},{{false,'Murder'},15*am},{{false,'Bribes in office'},2*am},{{false,'Illegal business'},300},{{false,'Desertion'},2*am},
{{'Казна: взять '..a.money(bB*52),'Treasury: taking '..a.money(bB*52)},M.theft(f,bB*52)},{{'Казна: взять '..a.money(bB*5200),'Treasury: taking '..a.money(bB*5200)},M.theft(f,bB*5200)},}for V,F in ipairs(ek)do
a.text(16,c,w(F[1]),270,18);a.bold(290,c,'~ '..M.span(D(ad.top*am,x(1,K(F[2]*ad.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),c+6,444,22)
a.bottom(b3)end
end,
[43]=function(E,M,b,_,ap,a,v)
return function(J,c)local d=a.person
local t,Q,a6=M.range(J)a.card(8,c,464,118)a.bold(16,c+8,b(false,'Case: ')..J.charge,444,19)a.text(16,c+36,b(false,'Term: ')..(t>=Q and M.span(Q)or M.span(t)..' – '..M.span(Q))..(Q<=30 and b(false,' or a fine of ')..a.dollars(J.fine)or''),444,17)
a.text(16,c+60,a6=='death'and b(false,'The death penalty is possible')or a6=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local n=J.dueDay-v()
a.text(16,c+86,J.absent and b(false,'convicted in absence, do not go home')or n>0 and b(false,'hearing in ')..n..b(false,' d')or b(false,'the court is waiting'),444,17)c=c+126
if not J.hasLawyer then
local function c1(bY)return function()
local l=M.fee(J,bY)if d.cash<l then a.err=b(false,'You need ')..a.dollars(l)..'.';return end
E.tx(function()d.cash=d.cash-l;J.hasLawyer=true;J.star=bY and 1 or nil end)end end
a.btn(8,c,228,58,b(false,'Lawyer · ')..a.money(M.fee(J)),c1());a.btn(244,c,228,58,b(false,'Famous · ')..a.money(M.fee(J,true)),c1(true))
local h=a.Kin and a.Kin.lawyer()if h then c=c+64;a.btn(8,c,464,58,(h.f and b(false,'Your daughter defends you, ')or b(false,'Your son defends you, '))..h.n..b(false,' · free'),function()a.Kin.defend(J,h)end)end
elseif J.kin then a.text(16,c+16,J.kin..b(false,' reads the case at night and takes no money.'),448,18)
else a.text(16,c+16,J.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
c=c+64
if _.defend and not J.speech then a.btn(8,c,464,58,b(false,'Prepare your own speech · 2 h'),_.defend);c=c+66 end
local d1,d7=_.mercy(J);a.text(16,c,b(false,'Acquittal: ')..d1..b(false,' of 100 · ')..ap.why(d7,2),448,15)return c+24
end
end,
[44]=function(aZ,du,b,g,ba,W,w,a,o,aP,dL,cw,a5,eu)
return function(A)A.e=a.year;dL(A)if A.me>=25 then A.nm=a.person.name;cw(A.c,25);eu(a.person,20,-15);if ba then ba.add(b(false,'Completed: ')..w(aP[A.k][1])..', '..a5(A.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),g.name(A)..', '..a5(A.c)..b(false,': open. Now there is ')..w(aP[A.k][3])..'.')du.news=g.name(A)..': '..a5(A.c);a.layerKey=nil;aZ.refresh()if o.S(a.hero)==A.c then W.push('gw_open',{n=w(aP[A.k][1]),c=A.c})end
end
end,
[45]=function(E,ao,b,W,w,a,o,aP,aE,B,v,cG,a5)
return function(A)local d=a.person
if o.S(a.hero)~=A.c then a.err=b(false,'The site is in ')..a5(A.c)..'.';return false end
if A.day==v()then a.err=b(false,'You have worked your shift.');return false end
if d.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not aE.spend(300)then return false end
return E.tx(function()A.day=v();d.energy=d.energy-26;local aM=6+o.Cities()[A.c].class;d.cash=d.cash+aM;A.me=A.me+1;ao.gainCraft(d,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(aM)..'. '..w(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[B(3)])
cG(A,1.5);if B(5)==1 then W.push('gw_'..({'find','risk','song'})[B(3)],{c=A.c,n=w(aP[A.k][1])})end
return true
end)end
end,
[46]=function(E,ak,b,g,a,cw,cG)
return function(f,h)local d=a.person
local cA=a.Politics and a.Politics.mayorCid==f
if#ak.list>0 then for V,A in ipairs(ak.list)do if A.c==f and not A.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not cA and a.Politics and a.Politics.getFame(f)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if d.cash<g.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(g.COST)..'.';return false end
return E.tx(function()d.cash=d.cash-g.COST;local A=g.start(f,h,true);A.me=15;cG(A,12);cw(f,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
end,
[47]=function(ak,b,g,dC,w,a,o,aP,H,D,bh,v,ee,a5)
return function()
local f,d=o.S(a.hero),a.person
if f and o.Cities()[f].ghost then f=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for h,A in ipairs({'dam','light','crane','mast','star','stat','park'})do g.sign(A,42+(h-1)*66,122,ee)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if g.sel and ak.list[g.sel]then
local A=ak.list[g.sel]a.bold(16,212,g.name(A),448,22);a.text(16,242,a5(A.c)..(A.e and b(false,' · opened in ')..A.e or b(false,' · begun in ')..A.y),448,18)
a.bar(272,b(false,'Ready'),A.e and 100 or D(99,H(A.p/bh(A)*100)),100)local c=a.wrap(b(false,'Gives: ')..w(aP[A.k][3])..b(false,'. The whole work: ')..a.Purse.short(g.total(A.c,A.k))..b(false,'. Your part: ')..A.me..(A.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not A.e then
a.btn(8,c,464,60,b(false,'Work a shift · 5 h'),function()g.work(A)end)a.btn(8,c+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',A)end)end
a.btn(8,c+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=A.h,A.h,nil;a.screen='map'end)
a.bottom(function()g.sel=nil end);return
end
if a.filter==1 then
if#ak.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local t,Q=a.pager(620,#ak.list,6)for h=t,Q do local A=ak.list[#ak.list+1-h];local c=208+(h-t)*67
a.card(8,c,464,61,function()g.sel=#ak.list+1-h end)a.bold(20,c+7,g.name(A),440,19);a.text(20,c+34,a5(A.c)..' · '..(A.e and b(false,'since ')..A.e or b(false,'ready: ')..D(99,H(A.p/bh(A)*100))..'%'),440,17)end
elseif not f then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local c=a.wrap(a5(f)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
g.c=g.c and g.c.d==v()and g.c.i==f and g.c.n==#ak.list and g.c or(function()local ab={};for V,h in ipairs(dC)do if g.fits(f,h)then ab[#ab+1]=h end end;return{d=v(),i=f,n=#ak.list,l=ab}end)()for V,h in ipairs(g.c.l)do if c<650 then a.btn(8,c,464,44,w(aP[h][1]),function()
a.confirm(w(aP[h][1])..'?',b(false,'The town gets: ')..w(aP[h][3])..b(false,'. The whole work costs ')..a.Purse.short(g.total(f,h))..b(false,'. You pay for the drawings ')..a.dollars(g.COST)..'.',function()if g.propose(f,h)then g.sel=#ak.list end end,b(false,'Propose'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[48]=function(b,a,o,B)
return function()local ab,bG,bX,aq={},nil,nil,0
for h,u in ipairs(o.Cities())do if not u.ghost then ab[#ab+1]=h;aq=aq+u.pop;if not bG or u.pop>o.Cities()[bG].pop then bG=h end;if not bX or u.pop<o.Cities()[bX].pop then bX=h end end end
local function cE(h)return o.title(o.Cities()[h])end
local e=B(6)if e==1 then return b(false,'The largest place on the map: ')..cE(bG)..', '..a.num(o.Cities()[bG].pop)..b(false,' people.')end
if e==2 then return cE(bX)..b(false,': only ')..a.num(o.Cities()[bX].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if e==3 then local l=o.country(a.hero);local i=0;for V,h in ipairs(l.ids)do if a.Prison.has(h)then i=i+1 end end;return b(false,'Prisons in your country: ')..i..b(false,'. Other towns send their convicts there.')end
if e==4 then return b(false,'This whole world holds ')..a.num(aq)..b(false,' people. You are one of them.')end
local t=ab[B(#ab)];local u=o.Cities()[t]if e==5 and u.now>0 then return cE(t)..b(false,' is known for this: ')..a.lower(o.product(u,1))..'.'end
local l=0;for V in pairs(a.Doom.hits())do l=l+1 end
return l>0 and b(false,'Towns that lived through a great disaster in your time: ')..l..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
end,
[49]=function(E,ao,b,g,z,a,B,H,D)
return function(p,d4)local t,d,be=z.a[p],a.person,g.fee()if not be then a.err=b(false,'No broker can be reached from here.');return false end
local db=t.p*(1+be/1000)local m=z.own[p]or{n=0,b=0}local l=D(H(D(d4,d.cash)*100/db),H(800000/t.p)-m.n)
if l<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return E.tx(function()local i=D(d.cash,math.ceil(l*db/100));d.cash=d.cash-i;m.n=m.n+l;m.b=m.b+i;z.own[p]=m
a.err=b(false,'Bought: ')..l..b(false,' for ')..a.dollars(i)..'.';ao.gainCraft(d,11,B(4)==1 and 1 or 0);return true
end)end
end,
[50]=function(E,b,g,z,a,H,x,K)
return function(p,aG)local t,d,m,be=z.a[p],a.person,z.own[p],g.fee()if not be or not m or m.n<1 then a.err=b(false,'Cannot sell now.');return false end
return E.tx(function()local l=aG and x(1,H(m.n*aG))or m.n;local ax=H(l*t.p*(1-be/1000)/100);local bk=K(m.b*l/m.n)d.cash=d.cash+ax;m.n=m.n-l;m.b=m.b-bk;if m.n<1 then z.own[p]=nil end
a.err=b(false,'Sold for ')..a.dollars(ax)..(ax>=bk and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(ax-bk))..'.';return true
end)end
end,
[51]=function(b,v)
return function(t)if not t.s or v()-t.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if t.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return t.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or t.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
end,
[52]=function(E,b,g,z,a,K)
return function(k,cb)local A=g.worth(k)if k.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if A<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(A)..'.';return false end
local e=z.ipo[k.id]or{s=0,m=60}if e.s+cb>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return E.tx(function()local ax=K(A*cb/100*0.92);a.person.cash=a.person.cash+ax;e.s=e.s+cb;z.ipo[k.id]=e
a.err=b(false,'The issue is sold. You get ')..a.dollars(ax)..'.'a.log(b(false,'Exchange'),k.name..b(false,': shares sold ')..e.s..'%.');if a.Past and e.s==cb then a.Past.add(k.name..b(false,' went public.'),true)end;return true
end)end
end,
[53]=function(b,g,z,a,o,cg,cm,cn,H,v,aV)
return function(p)local t,d,be,m=z.a[p],a.person,g.fee(),z.own[p]a.header(g.name(t),cg(t))a.bold(16,82,cm(t.p),200,28);a.text(230,90,b(false,'in a month ')..aV(t),230,18)a.box(14,124,452,130);cn(t,20,132,440,114)a.text(16,264,m and(b(false,'You hold ')..m.n..b(false,' worth ')..a.dollars(H(m.n*t.p/100))..b(false,', paid ')..a.dollars(m.b))or b(false,'You hold none'),448,18)
a.text(16,290,be and b(false,'Broker\'s fee ')..be/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local c=318
if t.k=='co'then c=a.wrap(g.seen(t),c,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()g.look(p)end)if t.x and t.r==0 and t.s and v()-t.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()g.expose(p)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local i=o.cityHex(t.c);a.center,a.sel,a.layerKey=i,i,nil;a.screen='map'end)end
end
for h,G in ipairs({25,100,500})do a.btn(8+(h-1)*156,470,152,54,b(false,'For ')..a.dollars(G),function()g.buy(p,G)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(d.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()g.buy(p,d.cash)end,b(false,'Buy'))end)
if m then a.btn(8,590,228,54,b(false,'Sell half'),function()g.sell(p,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()g.sell(p)end)end
a.bottom(function()z.i=nil end)end
end,
[54]=function(b,g,z,a,cg,cm,cn,dQ,dU,H,v,aV,K)
return function()dU()if z.i and z.a[z.i]then return dQ(z.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local af=0;for p,m in pairs(z.own)do if z.a[p]then af=af+H(m.n*z.a[p].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(af),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local t,Q=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for h=t,Q do local k=a.Biz.firms[h];local e=z.ipo[k.id]a.card(8,c,464,130);a.bold(20,c+8,k.name,440,19)a.text(20,c+36,b(false,'The firm is worth ')..a.dollars(g.worth(k))..(e and b(false,' · sold ')..e.s..b(false,'% · mood ')..e.m or''),440,17)
for R,j in ipairs({10,25,40})do a.btn(16+(R-1)*112,c+70,106,50,j..'%',function()a.confirm(b(false,'Sell shares: ')..j..'%?',b(false,'You get ')..a.dollars(K(g.worth(k)*j/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()g.issue(k,j)end,b(false,'Issue'))end)end
if e then a.btn(352,c+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(K(g.worth(k)*e.s/100*1.1))..'.',function()g.buyback(k)end,b(false,'Buy'))end)end
c=c+138 end
a.bottom(a.back);return
end
local S={}for p,t in ipairs(z.a)do if a.filter==1 or z.own[p]then S[#S+1]=p end end
if#S==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local t,Q=a.pager(628,#S,6)
for h=t,Q do local p=S[h];local e=z.a[p];local c=200+(h-t)*66
a.card(8,c,464,61,function()z.i=p end)a.bold(18,c+7,g.name(e),250,18);a.text(18,c+34,z.own[p]and b(false,'you hold ')..z.own[p].n..' · '..a.dollars(H(z.own[p].n*e.p/100))or cg(e),262,15)
cn(e,286,c+10,76,40);a.bold(374,c+8,cm(e.p),94,17);a.text(374,c+34,aV(e),90,16)end
if z.news and v()-z.news.d<14 then a.text(16,602,z.news.s,448,16)end
a.bottom(a.back)end
end,
[55]=function(dp,aZ,b,g,ce,O,a,o,T,bH,D,es)
return function(f,m,C,l)local u,s,e=o.Cities()[f],nil,m.q or 8
l=l or bH(m.g);s=aZ.econState(u).id
local a7,dl,ay=78,2,nil
local function P(n,el,b6)a7=a7+n;if-n>dl then dl,ay=-n,b(el,b6)end end
P(g.level(m,C)[3],'цена отпугивает','the price scares people')if e>=8 then P(D(8,(e-7)*3))else P((e-8)*6,'здание ветшает','the building is run down')end
if s=='boom'then P(C==1 and 5 or 9)elseif s=='decline'then P(({-6,-15,-24,-12,-19,-14,-22})[C],'в городе спад','the town is in decline')end
local da=es(f,C)-(u.class or 1)*dp[C]if da>0 then P(-D(45,da*(C==1 and 2 or 5)),'столько городу не нужно','more than the town needs')end
local p=g.where(f,m);local bV=p and O.address(f,p)or 1
if C==1 then P(6)elseif C~=6 then P(bV>=1.2 and 4 or bV>1 and 0 or-9,'место глухое','an out-of-the-way place')end
if C==7 then P(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'не сезон','out of season')end
if(l[6]or 0)>0 and(C==1 or C==7)then P(-14,'внизу гремят станки','machines rattle below')end
if m.add then P(-8,'наверху стройка','building work above')end
if C~=1 and not m.mg and m.k~='home'and(g.needsMan(m)or o.S(a.hero)~=f)then P(-24,'некому вести дела','nobody runs the place')end
if m.mg then P(ce[m.mg.t][3])end
return T(a7,5,100),ay
end
end,
[56]=function(b,dA,g,a,T,bH,H,x,D,K)
return function(f,m,d)local l,ae,aq,af=bH(m.g),m.z or{},0,0
for C=1,7 do
if l[C]then
local a7,bi=g.fill(f,m,C,l),ae[C]or(m.z and 10)or m.oc or 70
local n=a7-bi
ae[C]=T(bi+(n>0 and D(n,x(2,H(n/6)))or x(n,-x(2,H(-n/5)))),0,100)aq=aq+l[C];af=af+ae[C]*l[C]else ae[C]=nil end
end
m.z=ae;m.oc=aq>0 and K(af/aq)or 0
if a.Scene.dice(40)==1 then m.q=x(1,(m.q or 8)-1);if m.q==4 then a.log(b(false,'House'),g.name(m)..b(false,': the roof leaks, the tenants grumble. It needs repair.'))end end
local G=m.mg
if not G then return end
if G.t>=2 and(m.q or 8)<=7 then local i=g.fixCost(f,m);if d.cash>=i*2 then d.cash=d.cash-i;m.q=10;a.log(b(false,'House'),g.name(m)..b(false,': the manager had the roof mended and sent the bill, ')..a.dollars(i)..'.')end end
if G.t==1 and a.Scene.dice(45)==1 then local i=x(5,K(x(0,g.income(f,m))*2));d.cash=d.cash-D(x(0,d.cash),i);a.log(b(false,'House'),g.name(m)..b(false,': the till is short of ')..a.dollars(i)..b(false,'. The watchman says it was mice.'))end
if G.t==3 and H((a.elapsed or 0)/7)%4==0 then
m.pr=m.pr or{}for C=1,7 do if l[C]then
local bt,a6=0,-1
for h=-1,1 do m.pr[C]=h;local Y=dA[h][2]*g.fill(f,m,C,l);if Y>a6 then bt,a6=h,Y end end
m.pr[C]=bt
end end
end
end
end,
[57]=function(E,b,g,cf,O,a,K)
return function(f,p,k,h,C,aq)local I,m=g.grid(f,p)if not I or not I[k]then return false end
if not g.fit(f,C)then a.err=b(false,'The town is too small for it.');return false end
if C==6 and k>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local l,cB=0,0
for e,F in ipairs(I)do for R,q in ipairs(F)do local c2=e==k and(aq or R==h);if c2 and math.abs(q)~=C then l=l+1 end;if q==cf and not c2 then cB=cB+1 end end end
if l==0 then return false end
if m.k=='home'and cB==0 then a.err=b(false,'Keep one room: you live here.');return false end
local aI=l*g.fitCost(f,C,m)if a.person.cash<aI then a.err=b(false,'You need ')..a.dollars(aI)..'.';return false end
return E.tx(function()a.person.cash=a.person.cash-aI
for R=1,3 do if aq or R==h then if math.abs(I[k][R])~=C then I[k][R]=-C end end end
m.c=(m.c or 0)+K(aI/2);O.touch();return true
end)end
end,
[58]=function(cf,a,cL)
return function(q,c,A,y,C,ev)a.box(q,c,A,y)local t=math.abs(C)if C<0 then for e=1,5 do a.line(q+e*22,c+y,q+e*22+18,c)end;a.cut(q+6,c+y/2-13,A-12,26)elseif t==1 or t==7 or t==cf then for e=0,2 do a.box(q+16+e*42,c+6,22,15);a.line(q+27+e*42,c+6,q+27+e*42,c+21)end
elseif t==5 then a.box(q+8,c+5,A-16,16);for e=1,7 do a.line(q+8+e*16,c+5,q+8+e*16,c+21)end
elseif t==6 then for e=0,3 do a.line(q+10+e*32,c+21,q+10+e*32,c+6);a.line(q+10+e*32,c+6,q+42+e*32,c+21)end
elseif t<8 then for e=0,7 do if e%2==0 then a.ink(q+8+e*16,c+5,16,8)else a.box(q+8+e*16,c+5,17,8)end end;a.line(q+8,c+21,q+A-8,c+21)end
a.text(q+3,c+y-25,cL(t),A-6,16,true)end
end,
[59]=function(b,g,w,dG,a,o,dO,H,D)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local I,m=nil,nil
if f then I,m=g.grid(f,p)end
if not I then a.screen='town';return end
g.f=D(g.f or 1,#I)a.header(m.k=='home'and b(false,'Your house by floors')or m.k=='rent'and b(false,'Tenement')or g.name(m),o.title(o.Cities()[f])..b(false,' · a week ')..a.dollars(g.income(f,m)))
local y=58;local a6=96+(5-#I)*y/2
a.ink(16,a6-8,448,5)for k=#I,1,-1 do local c=a6+(#I-k)*y
for h=1,3 do local q=20+(h-1)*147
dO(q,c,146,y,I[k][h],k==1)if g.f==k and(g.all or g.k==h)then a.box(q+2,c+2,142,y-4);a.box(q+3,c+3,140,y-6)end
a.hit(q,c,146,y,function()if g.f==k and g.k==h then g.all=not g.all end;g.f,g.k=k,h end,b(false,'Floor ')..k)
end
end
a.ink(6,a6+#I*y,468,4)a.text(16,398,(g.all and b(false,'Floor ')..g.f or b(false,'Floor ')..g.f..b(false,', room ')..g.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for C=1,8 do local q,c=8+(C-1)%2*236,424+H((C-1)/2)*50
a.btn(q,c,228,45,w(dG[C][1])..' · '..a.dollars(g.fitCost(f,C,m)*(g.all and 3 or 1)),function()g.set(f,p,g.f,g.k,C,g.all)end)end
local t=m.add
a.btn(8,628,228,50,t and t.ct and b(false,'Floor: ')..t.w..b(false,' wk')or t and b(false,'Floor: find builders')or#I>=g.maxFloors(f)and b(false,'No higher here')or b(false,'Floor · about ')..a.dollars(g.floorCost(f,I,m)),function()g.addFloor(f,p)end)
a.btn(244,628,228,50,b(false,'Income and tenants'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[60]=function(E,aZ,b,g,w,O,a,o,bH,x,D,K,cL)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local I,m=nil,nil
if f then I,m=g.grid(f,p)end
if not I then a.screen='town';return end
local u,l,e=o.Cities()[f],bH(I),m.q or 8
local dY,aM=g.keep(f,m,l)a.header(g.name(m),b(false,'a week ')..a.dollars(g.income(f,m))..b(false,', costs are taken off'))local c,cv=70,0;for C=1,7 do if l[C]then cv=cv+1 end end
local cK=cv<=5
for C=1,7 do if l[C]then
local bi,c7=g.busy(m,C),g.level(m,C)local a7,ay=g.fill(f,m,C,l)local y,dT=cK and 78 or 56,g.figure(C,l[C],bi)local bS=a7>bi+1 and b(false,'rising')or a7<bi-1 and b(false,'falling')or nil
ay=ay and a7<80 and ay or nil
a.card(8,c,464,y)a.bold(18,c+4,cL(C)..' · '..a.dollars(K(g.take1(f,m,C,c7[2]*bi/100,l))),318,18)
a.text(18,c+29,b(false,'taken ')..bi..'% · '..dT..(not cK and ay and' · '..ay or''),318,16)if cK then a.text(18,c+51,(bS and(bS..(ay and', 'or''))or'')..(ay or not bS and b(false,'all is well')or''),318,16)end
a.btn(342,c+5,124,46,b(false,'price ')..w(c7[1]),function()E.tx(function()
local h=m.pr and m.pr[C]or m.rl or 0;m.pr=m.pr or{};if m.rl then for q=1,7 do m.pr[q]=m.pr[q]or m.rl end;m.rl=nil end
m.pr[C]=h==1 and-1 or h+1;return true end)end)c=c+y+4
end end
if c==70 then c=a.wrap(b(false,'All the rooms are empty so far. Decide what they will be on the plan of the floors.'),80,444,24)+8 end
local bV,s=K((O.address(f,p)-1)*100),aZ.econState(u).id
c=a.wrap(b(false,'Heating, janitor, tax: ')..a.dollars(dY)..(aM>0 and b(false,', manager: ')..a.dollars(aM)or'')..b(false,'. Empty rooms cost it too. ')..(bV>0 and b(false,'The centre gives +')..bV..'%'or b(false,'The place is on the outskirts'))..b(false,', the town: ')..(s=='boom'and b(false,'boom')or s=='decline'and b(false,'decline')or b(false,'ordinary times'))..'.',c+2,448,20,3)+6
c=D(x(c,500),566)local G=m.mg
a.btn(8,c,228,52,G and G.n or g.needsMan(m)and b(false,'A manager is needed')or b(false,'Hire a manager'),function()a.screen='letsman'end)a.btn(244,c,228,52,b(false,'Walls ')..e..'/10'..(e<10 and b(false,' · repair ')..a.dollars(g.fixCost(f,m))or''),function()g.fix(f,p)end)
if m.k~='home'then
local Y=g.value(f,p)a.text(16,c+58,b(false,'Put in ')..a.dollars(m.c or 0)..b(false,'. Full and sound sells for more than empty.'),448,16)if not m.add and c+80+46<=694 then a.btn(8,c+80,464,46,b(false,'Sell · ')..a.dollars(Y),function()O.askSell(f,p)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[61]=function(b,g,ce,w,a)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local I,m=nil,nil
if f then I,m=g.grid(f,p)end
if not I then a.screen='town';return end
a.header(b(false,'Manager'),g.name(m))local c=a.wrap(b(false,'Nobody manages more than three rooms of trade alone, and not even one from another town. Flats look after themselves.'),74,444,23)+8
for u,n in ipairs(ce)do
a.card(8,c,464,122)a.bold(18,c+6,g.man(f,p,u),310,20)a.text(18,c+33,w(n[1])..' · '..a.dollars(g.manPay(f,u))..b(false,' a week'),310,17)a.wrap(w(n[4]),c+60,440,21,2)if m.mg and m.mg.t==u then a.text(340,c+16,b(false,'works here'),124,18,true)
else a.btn(340,c+6,124,46,b(false,'Hire'),function()g.hire(f,p,u);a.screen='lets'end)end
c=c+128
end
if m.mg then a.btn(8,c+4,464,54,b(false,'Dismiss'),function()g.hire(f,p,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[62]=function(dz,b,dB,g,w,O,a)
return function()local f,p=g.at and g.at[1],g.at and g.at[2]local m=f and O.own[f]and O.own[f][p]if not m or m.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for e,n in ipairs(dB)do local cW=n[1]:sub(1,2)~='g:'or g.fit(f,dz[n[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,w(n[2])..(cW and b(false,' · about ')..a.dollars(a.Works.usual(f,a.Works.plan(f,p,'build',n[1],'me')))or b(false,' · small town')),function()
if not cW then a.err=b(false,'The town is too small for it.');return end
local ai,G=O.canBuild(f,p,n[1]);if ai then a.Works.tender(a.Works.plan(f,p,'build',n[1],'me'))else a.err=G end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()g.want={f,p};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[63]=function(aZ,O,dK,H,v,de)
return function(f)local X,bA,aw={},{},O.plan(f)for h,y in ipairs(dK(f))do
local j=de(f*7+y.tp,953+H(v()/28),aw.n)for R=0,aw.n-1 do local p=(j+R*5-1)%aw.n+1;if not bA[p]and aw[p].t=='house'and not(O.own[f]or{})[p]then bA[p]=y;y.at=p;break end end
end
for p=1,aw.n do local m=aw[p];if m.t=='obj'and aZ.private(m.k)and de(f*19+p,954+H(v()/56),5)==1 then bA[p]=true;X[#X+1]=p end end
return bA,X
end
end,
[64]=function(g,O,a,o,x,K)
return function(e)local m,f,p=e.o,e.cid,e.i
local y=g.notice(f)[p]if type(y)=='table'then return y.price end
if m.t=='obj'then return a.Power.buyPrice(f,p)end
local l=O.landPrice(f,p)
if l then return x(10,K(l*(m.t=='house'and 1.6 or 1)))end
local bx=a.Items.homePrice(o.Cities()[f])or 400
return x(10,K(O.land(f,p)+bx*(m.t=='bank'and 3 or m.t=='club'and 1.6 or m.t=='church'and 1.4 or m.t=='own'and(m.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[65]=function(b,g,a,v)
return function(e)if(e.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..e.gone..'.';return true end
if(e.s.no or 0)>v()then a.err=b(false,'The door is closed. Try again in days: ')..e.s.no-v()..'.';return true end
if e.never then g.line=e.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
end,
[66]=function(E,b,g,a,aE,dJ,bN,bq,a3)
return function(e,l)if a3(e)then return false end
if a.person.cash<l then a.err=b(false,'You do not have that much.');return false end
if not aE.spend(20)then return false end
return E.tx(function()local bh=g.least(e);local F=l/bh
if F>=1 then
dJ(e,l);a.Odds.xp(8);g.line=F>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or e.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(l)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(l)..b(false,'."')
return true
end
e.deal.t=(e.deal.t or 0)+1;bN(e)local aT=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if F<0.4 then aT=aT-1;e.deal.t=e.deal.t+1 end
g.line=F<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or F<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if aT<=0 then e.deal.t=0;bq(e,10);g.line=g.line..b(false,' The talk is over for ten days.')else g.line=g.line..b(false,' You may name another sum, times: ')..aT..'.'end
return true
end)end
end,
[67]=function(E,b,g,a,aE,B,bN,D,v,bq,a3)
return function(e)if a3(e)then return false end
if e.deal.day==v()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(e.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not aE.spend(60)then return false end
return E.tx(function()e.deal.day=v();bN(e)if a.Odds.hit(g.coaxOdds(e))then e.deal.m=D(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);g.line=e.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else g.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[e.tm];if B(4)==1 then bq(e,5)end end
return true
end)end
end,
[68]=function(E,b,g,bF,a,aE,b5,cp,bN,D,bq,a3)
return function(e,bo)local aN=a.Street.get()if a3(e)then return false end
if bo==2 and#aN.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(e.deal.f or 0)>=bo then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not aE.spend(60)then return false end
return E.tx(function()cp(e,bo*6+(e.town and 10 or 0));bF.bond(e,-40)
if a.Odds.hit((g.pressOdds(e,bo)))then e.deal.a=nil;e.deal.f=bo;bN(e);a.Odds.xp(5);aN.rep=D(100,aN.rep+1);a.Politics.addFame(e.cid,-2)g.line=bo==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bq(e,30);local b4=b5(e,b(false,'Threats and extortion'),60,12+bo*6,26+(e.town and 15 or 0))g.line=a.Odds.fame(e.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or e.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if b4 then g.line=g.line..b(false,' There will be a trial.')end end
return true
end)end
end,
[69]=function(E,a8,b,g,z,a,aE,T,b5,B,cp,x,D,v,bq,a3)
return function(e,aH)local aN,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a3(e)and false end
if d.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not aE.spend(180)then return false end
return E.tx(function()d.energy=d.energy-26;cp(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=x(4,d.health-30);g.line=b(false,'The house was awake. You left through the window, and not an open one.');bq(e,60);b5(e,b(false,'Attempted murder'),120,50,45);return true end
aN.kills=aN.kills+1;aN.rep=D(100,aN.rep+8);aN.ghost=v()+8+B(20)d.stress=T(d.stress+35,0,100);d.mood=T((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;g.bury(e.name)for h=#a8.contacts,1,-1 do if a8.contacts[h].name==e.name and a8.contacts[h].cid==e.cid then table.remove(a8.contacts,h)end end
local b4=b5(e,b(false,'Murder'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,b4 and-35 or-8)if aH=='j'then local R=z.j[e.cid]or{};z.j[e.cid]={g=(R.g or 0)+1,r=-30,v=v()+7}elseif e.town then a.Power.unseat(e.cid);z.v[e.cid]=v()+7;for h in pairs(z.o)do if h:find('^'..e.cid..':t')or h==e.key then z.o[h]=nil end end
else z.o[e.key]={g=(e.s.g or 0)+1,v=v()+7}end
if a.Past then a.Past.add(e.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..e.name..'.')
g.line=(aH=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or e.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(b4 and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
end,
[70]=function(E,b,g,z,O,a)
return function(e,ca)local d,l,f=a.person,g.price(e),e.cid
if d.cash<l then a.err=b(false,'You are short of ')..a.dollars(l-d.cash)..'.';return false end
return E.tx(function()local ai
if ca then ai=a.Biz.acquireExisting(f,e.o.k,e.o.u,l)else d.cash=d.cash-l;ai=a.Power.take(f,e.i,l)end
if not ai then return false end
if e.town then local V,et=a.Politics.ensureCityGov(f);a.Politics.treasury[f]=(et or 0)+l;if e.o.t~='free'and e.o.t~='own'and not O.LAND[e.o.t]then a.Politics.addFame(f,-6)end end
z.o[e.dealKey]=nil;a.Town.touch();O.settle(f)
a.log(b(false,'Purchase'),e.name..b(false,': sold to you for ')..a.dollars(l)..'.');a.screen='town';return true
end)end
end,
[71]=function(dw,b,g,bF,w,O,a,ck,co,H,bK,bL,ct,x,D,a3)
return function()local e=co();if not e then return end
local aH=O.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aH,e.role)a.wrap(g.line or(e.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bK(e,e.role..' · '..aH,e.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or w(dw[e.tm]))
local cR,bc=g.ad(e),e.deal.a
a.bold(16,340,bc and b(false,'Agreed: will sell to you for ')..a.dollars(bc)or cR and b(false,'Advertised for sale: ')..a.dollars(g.price(e))or e.deal.f and b(false,'Frightened, waits for your price')or(e.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(false,': persuading ')..g.coaxOdds(e)..b(false,' of 100, a threat ')..g.pressOdds(e,1),448,16)local ca=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local S={}local function P(t,Q,bm)S[#S+1]={b(t,Q),bm}end
if bc or cR then
if ca then P('Купить и вести дело','Buy and run it',function()g.buy(e,ca)end);P('Купить только стены','Buy the walls only',function()g.buy(e)end)else P('Купить за эту цену','Buy at this price',function()g.buy(e)end)end
end
if not bc then P('Назвать свою цену','Name your price',function()g.sum,g.line=g.sum or x(5,H(D(a.person.cash,(a.Odds.guess(g.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bc then P('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()g.coax(e)end)end
P('Просто поговорить','Just talk',function()bF.openTalk(e)end)if e.town and not bc then P('Дать взятку мэру','Bribe the mayor',function()if not a3(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bc and#S<7 then P('Угрожать, чтобы продал','Threaten: sell it to me',function()g.press(e,1)end)end
if not bc and#S<7 then P('Прислать банду','Send the gang',function()g.press(e,2)end)end
a.wrap(bL(e),362,444,17,1)S[#S+1]={b(false,'Kill...'),ct(e)}
ck(S)a.bottom(function()a.screen='town'end)end
end,
[72]=function(b,g,O,a,T,co,H,bK,bL,x)
return function()local e=co();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bK(e,b(false,'Buying: ')..O.nameOf(e.cid,e.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(bL(e),332,444,22,2)g.sum=T(g.sum or 50,1,x(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(g.sum),448,30,true)local h=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for R=0,2 do local l=h*10^R//1
l=H(l)a.btn(8+R*156,452,152,56,'+'..l,function()g.sum=g.sum+l end)
a.btn(8+R*156,512,152,56,'-'..l,function()g.sum=x(1,g.sum-l)end)end
a.text(16,574,b(false,'You have ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(g.sum)..b(false,' for this place'),function()if g.bid(e,g.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[73]=function(b,g,w,O,a,o)
return function()local f=o.S(a.hero);local u=f and o.Cities()[f]if not u or u.ghost then a.screen='map';return end
a.header(b(false,'Notices'),o.title(u)..b(false,' · the plan shows the same'))
local S,aw={},O.plan(f)local bA,dN=g.notice(f)for p,y in pairs(bA)do if y~=true then S[#S+1]={p,w(y.h[1]),a.dollars(y.price)}end end
for V,p in ipairs(dN)do local e=g.of(f,p);S[#S+1]={p,O.nameOf(f,p),e and a.dollars(g.price(e))or''}end
for p=1,aw.n do if aw[p].t=='free'then local e=g.of(f,p);S[#S+1]={p,b(false,'A plot to build on'),a.dollars(e and g.price(e)or O.landPrice(f,p)or 0)}end end
table.sort(S,function(t,Q)return t[1]<Q[1]end)if#S==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local t,Q=a.pager(628,#S,9)for h=t,Q do local s=S[h];local c=76+(h-t)*60
a.card(8,c,464,55,function()O.show(f,s[1])end);a.bold(20,c+7,s[2],330,18);a.text(20,c+31,b(false,'district ')..a.Ward.name(f,a.Ward.of(s[1])),300,15);a.bold(356,c+16,s[3],106,19)end
a.bottom(a.back)end
end,
[74]=function(dq,b,dE,z,w,a,o,T,B,D,v)
return function(f,R,bJ)local d=a.person
local j=w((bJ and dE or dq)[B(4)]):gsub('{n}',d.name)a.Politics.addFame(f,bJ and 4 or-4)if not bJ then
if a.Politics.mayorCid==f then a.Politics.changeApproval(f,-3)end
if a.Street.get().rep>=20 then local y=a.Street.get().heat;local ab=o.Cities()[f].country;y[ab]=D(100,(y[ab]or 0)+8)end
end
for V,y in ipairs(a.Serv.list())do if y.c==f then y.r=T(y.r+(bJ and 4 or-4),5,100)end end
a.log(b(false,'The paper'),j..(bJ and b(false,'. Fame +4.')or b(false,'. Fame -4.')))z.last={d=v(),s=j}return j
end
end,
[75]=function(E,b,g,z,bF,a,o,aE,ch,ck,B,bK,ct,x,D,v)
return function()
local f,d=o.S(a.hero),a.person;local e=f and g.reporter(f)if not e then a.screen=f and'place'or'map';return end
local R=e.j
local function em()z.j[f]=R end
bK(e,b(false,'journalist of the town paper'),R.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or R.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(R.hush or 0)>v()and b(false,'Silent: writes nothing about you.')or(R.paid or 0)>v()and b(false,'Bought: writes good things.')or R.r>=25 and b(false,'Writes of you warmly.')or R.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function ah(cC,bm)return function()if R.day==v()then a.err=b(false,'Enough talk for today.');return end;if aE.spend(cC)then E.tx(function()R.day=v();bm();em();return true end)end end end
local aM=25+o.Cities()[f].class*20
ck({{b(false,'Have tea · 1 h'),ah(60,function()local l=5+B(5);R.r=D(100,R.r+l);g.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()bF.openTalk(e)end},{b(false,'Give an interview'),function()if v()-(R.int or-99)<30 then a.err=b(false,'One interview a month.');return end;ah(90,function()R.int=v();g.line=b(false,'Tomorrow in print: ')..ch(f,R,R.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(aM),function()if d.cash<aM then a.err=b(false,'Not enough money.');return end;ah(60,function()if e.honest then R.r=x(-100,R.r-35);g.line=b(false,'The envelope was photographed and returned. ')..ch(f,R,false)else d.cash=d.cash-aM;R.paid=v()+120;R.r=x(R.r,20);g.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),ah(60,function()if a.Odds.hit((a.Odds.scare(f,20+(e.tm==4 and 30 or 0))))then R.hush=v()+180;R.r=D(R.r,-20);g.line=b(false,'For half a year the column will be about the weather.')else R.r=x(-100,R.r-40);g.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..ch(f,R,false)end end)},
{b(false,'Remove...'),function()z.j[f]=R;ct(e,'j')()end}})a.bottom(a.back)end
end,
[76]=function(N,cO,O,o,T,x,c9,D,K)
return function(f,n)local aw=O.plan(f)local G=c9[f..':'..n]if G and G.plan==aw then return G end
G={plan=aw,houses=0,works=0,land=0,police=false,smoke=0,green=0}c9[f..':'..n]=G
local af,l,b9=0,0,0
for p=(n-1)*cO+1,D(aw.n,n*cO)do
local m=aw[p]local e=m.t=='own'and m.o
local h=m.t=='obj'and m.open and m.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or m.t
if m.t=='house'then G.houses=G.houses+1;af=af+(m.c or 5);l=l+1
elseif m.t=='obj'then G.works=G.works+1;af=af+(m.open and O.grade(f,m.k,m.u)or 2);l=l+1
elseif m.t=='ruin'then b9=b9+1;G.land=G.land+1;af=af+1.5;l=l+0.5
elseif m.t=='free'or m.t=='wood'or m.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then G.land=G.land+1
else G.works=G.works+1 end
if h==4 then G.police=true elseif h==13 or h==15 or h==18 then G.smoke=G.smoke+1 elseif h=='park'or h=='sq'or h==12 or h==9 then G.green=G.green+1 end
if e and e.k=='shop'then G.smoke=G.smoke+1 end
end
G.cond=T(K(af/x(1,l)),1,10)G.wealth=T(N.base(f,n)+D(1,G.green)-(G.smoke>=3 and 1 or 0)-(b9>=12 and 2 or b9>=8 and 1 or 0),1,10)local u=o.Cities()[f]G.safe=T(K((u.d and u.d.safe or 5)+(G.wealth-5)*0.5+(G.police and 1 or 0)),1,10)
return G
end
end,
[77]=function(N,a,o)
return function(k,n)local f=k.cid
local u=o.Cities()[f]local G=N.info(f,n or N.firm(k))local aN=a.Street and a.Street.get()or{cop={},turf={}}
local r=a.Power
return a.Odds.calc(8,{{(G.wealth-5)*3,G.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((u.d and u.d.safe or 5)-5)*2,{false,'order in the town'}},{(r.law(f)-5)*0.8,r.law(f)>5 and{false,'a strict country'}or{false,'weak laws'}},
{G.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(f)/6 or 0,{false,'you are wanted'}},{r.paid(f)and-12 or 0,{false,'the police chief is bought'}},{r.roofed(f)and-9 or 0,{false,'the mayor covers you'}},
{-(aN.turf[f]or 0)/12,{false,'the streets are yours'}},{((k.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[78]=function(E,N,b,O,a,dV)
return function(k,n)local d,l=a.person,N.moveCost(k)if d.cash<l then return false,b(false,'You are short of ')..a.dollars(l-d.cash)..'.'end
local aB=dV(k)return E.tx(function()if aB then O.own[k.cid][aB]=nil;O.touch()end
if not a.Power.settle(k,{d=n})then if aB then O.own[k.cid][aB]={k='firm',f=k.id};O.touch()end;a.err=b(false,'No room there.');return false end
d.cash=d.cash-l
a.log(b(false,'Business'),k.name..b(false,': moved by night, ')..N.name(k.cid,n)..'.')return true
end)end
end,
[79]=function(bC,N,b,a,o,dW)
return function()
local e=N.pick
local k=e and e.id and dW()local cq=o.S(a.hero)local f=k and k.cid or cq
local u=f and o.Cities()[f]if not e or e.id and not k or not u or u.ghost then a.screen='business';return end
local at=bC.FORMATS[k and k.fmt or e.fmt]local ci=k and N.firm(k)a.header(k and b(false,'The risk of a raid')or b(false,'In which district?'),(k and k.name or b(at[2],at[3])..' · '..a.dollars(at[4]+bC.start(at[1])))..' · '..o.title(u))
local l,c=N.count(f),76
for n=1,l do
local G=N.info(f,n)local aV,ay=N.raid(k or{cid=f,level=1},n)a.card(8,c,464,88,function()if not k then
a.confirm(b(false,'Open an illegal business?'),b(at[2],at[3])..', '..N.name(f,n)..'. '..b(false,'Weekly raid risk ')..aV..b(false,'%. Price ')..a.dollars(at[4]+bC.start(at[1]))..'.',function()
local ai,s=N.open(f,e.fmt,n)if ai then a.open('business',1)else a.err=s end
end,b(false,'Open'))elseif n==ci then a.err=b(false,'The business is already here.')elseif cq~=f then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),N.name(f,n)..b(false,', raid risk ')..aV..b(false,'% a week. A cart, a night and silence: ')..a.dollars(N.moveCost(k))..'.',function()local ai,s=N.move(k,n);if not ai then a.err=a.err or s end end,b(false,'Move'))end
end)if n==ci then a.ink(8,c+6,6,76)end
a.bold(22,c+7,N.name(f,n)..(l>1 and n>1 and' · '..N.kind(n)or'')..(n==ci and b(false,' · here')or''),330,20)a.bold(360,c+5,aV..'%',102,26,true)a.text(22,c+35,b(false,'Wealth ')..G.wealth..b(false,' · houses ')..G.cond..b(false,' · order ')..G.safe,440,17)
a.text(22,c+60,#ay>0 and a.Odds.why(ay,3)or'',440,16)c=c+94
end
c=c+6
local r=a.Power
local cA=a.Politics.mayorCid==f
if cq==f then
a.btn(8,c,464,54,b(false,'Police chief: ')..(r.paid(f)and b(false,'on your side')or r.knownChief(f)==false and b(false,'honest')or b(false,'have a talk')),function()r.go({k='chief',back='shady'})end)
if not cA then a.btn(8,c+60,464,54,b(false,'Mayor: ')..(r.roofed(f)and b(false,'covers you, days left ')..r.roofed(f)or r.known(f)==false and b(false,'honest')or b(false,'have a talk')),function()r.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),c,444,22,3)end
a.bottom(function()if k then a.open('business',1)else a.open('business',3)end end)
end
end,
[80]=function(b,O,a)
return function(f,p,m,b2)local j
if m.t=='obj'then
if not m.open then j=b(false,'closed')else local I=O.grade(f,m.k,m.u);j=b(false,'condition ')..O.word(I)..', '..I..'/10'end
elseif m.t=='house'then j=b(false,'condition ')..O.word(m.c or 5)..', '..(m.c or 5)..'/10'elseif m.t=='own'then j=m.o.w and b(false,'works, weeks ')..m.o.w or m.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else j=m.t~='hall'and m.t~='park'and m.t~='church'and b(false,'private')or b(false,'of the town')end
if b2[p]then j=j..b(false,' · for sale')end
local e=m.t~='own'and a.Owner.of(f,p)if e and not e.town then j=j..' · '..e.name end
return j
end
end,
[81]=function(N,b,O,a,o,bQ)
return function()local f=O.cid or o.S(a.hero)local u=f and o.Cities()[f]if not u then a.screen='map';return end
O.settle(f)local l=N.count(f)a.header(o.title(u)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local bU={}for n=1,l do bU[n]=N.name(f,n)end
a.tabs(bU)local n=a.filter
O.d=n
if u.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local G=N.info(f,n)a.bold(16,212,b(false,'District: ')..N.word(G.wealth)..(l>1 and', '..N.kind(n)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),G.wealth);a.bar(272,b(false,'Houses'),G.cond);a.bar(298,b(false,'Order'),G.safe)a.text(16,327,b(false,'Dwellings ')..G.houses..b(false,' · other buildings ')..G.works..b(false,' · empty plots ')..G.land,448,16)
local S=N.list(f,n)local aw,b2=O.plan(f),{}if f==o.S(a.hero)then b2=a.Owner.notice(f)end
local t,Q=a.pager(718,#S,6)for h=t,Q do
local p=S[h].i
local c=352+(h-t)*60
a.card(8,c,464,55,function()O.show(f,p);O.back=nil end)a.bold(18,c+6,O.nameOf(f,p),420,19)
a.text(18,c+31,bQ(f,p,aw[p],b2),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
end,
[82]=function(ao,al,a,o,B,D,cF,K,cc)
return function(y,er)local n,u=al[y.k],o.Cities()[y.c]local bR=D(1.5,0.55+u.class*0.17+((u.d and u.d.care or 5)-5)*0.03)local d3=a.Civic.econState(u).id
if d3=='decline'then bR=bR*0.7 end
if a.Past and a.Past.ruinLevel(y.c)>20 then bR=bR*0.45 end
local d0=({0.6,0.9,1.15,1.4})[cc(y,y.o)+1]*(1-D(5,y.same or 0)*0.07)local eo=y.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ax=n[3]*0.85*(0.75+y.v*0.25)*bR*d0*eo*(0.4+y.r/100)*(1+D(4,cF(y))*0.12)*(1+ao.craftLevel(a.person,n[7])/400)
if not er then ax=ax*(80+B(40))/100 end
local X=n[3]*0.7*(0.8+y.v*0.2)+(y.m and 6+n[3]*0.1 or 0)if a.Block.has(y.c)then X=X*0.85 end
return K(ax),K(X)end
end,
[83]=function(E,al,b,z,w,a,o)
return function(h,cV)local d,f=a.person,cV or o.S(a.hero);local n=al[h];local u=o.Cities()[f]
if u.class<n[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for V,y in ipairs(z.l)do if y.c==f and y.k==h then a.err=b(false,'You already have one here.');return false end end
if#z.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if d.cash<n[2]then a.err=b(false,'You are short of ')..a.dollars(n[2]-d.cash)..'.';return false end
return E.tx(function()d.cash=d.cash-n[2];z.l[#z.l+1]={k=h,c=f,v=1,r=40,o=1,same=0,y=a.year,m=cV and true or nil}
a.log(b(false,'Business'),w(n[1])..', '..o.title(u)..b(false,': the doors are open.'));if a.Past then a.Past.add(w(n[1])..b(false,': your own business in ')..o.title(u)..'.')end
z.i=#z.l;return true
end)end
end,
[84]=function(E,al,b,w,a,o,aE,D,v,cc)
return function(y)
local d=a.person
if o.S(a.hero)~=y.c then a.err=b(false,'The house is in ')..o.title(o.Cities()[y.c])..'.';return false end
if y.day==v()then a.err=b(false,'You have been here today.');return false end
if d.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not aE.spend(120)then return false end
return E.tx(function()y.day=v();d.energy=d.energy-12;y.r=D(100,y.r+3)local Q=1;for m=2,4 do if cc(y,m)>cc(y,Q)then Q=m end end
y.hint={m=a.year*12+a.current(),o=Q}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(w(al[y.k][6][Q]))..'.'
return true
end)end
end,
[85]=function(al,b,g,z,w,a,o)
return function()local d,aL=a.person,z.net
a.header(w(al[aL][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local l={};for V,q in ipairs(z.l)do l[q.k]=(l[q.k]or 0)+1 end;for R=1,#al do local h=(aL+R-1)%#al+1;if(l[h]or 0)>=2 then z.net=h;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local S,bx={},o.C(a.hero)for i,u in ipairs(o.Cities())do if not u.ghost and u.country==bx and u.class>=al[aL][4]then local cZ;for V,q in ipairs(z.l)do if q.c==i and q.k==aL then cZ=true end end;if not cZ then S[#S+1]=i end end end
local t,Q=a.pager(628,#S,7)
if#S==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for e=t,Q do local i=S[e];local u=o.Cities()[i];local c=166+(e-t)*64
a.btn(8,c,464,58,o.title(u)..' · '..a.Civic.econState(u).tag..' · '..a.dollars(al[aL][2]),function()a.confirm(b(false,'Open a branch?'),w(al[aL][1])..', '..o.title(u)..'. '..a.dollars(al[aL][2])..'.',function()g.open(aL,i);z.i=nil end,b(false,'Open'))end)end
a.bottom(function()z.far=nil end)end
end,
[86]=function(E,al,b,g,z,w,a,o,dP,cF,K)
return function()if z.far and z.net then return dP()end
local d,f=a.person,o.S(a.hero);local u=f and o.Cities()[f]if u and u.ghost then f=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(z.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local y=z.i and z.l[z.i]if a.filter==1 and y then
local n=al[y.k];local t,Q=g.week(y,true)a.bold(16,210,w(n[1])..', '..o.title(o.Cities()[y.c]),448,21)a.bar(240,b(false,'Good name'),y.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(t)..b(false,', costs ')..a.dollars(Q)..(y.last and b(false,', last ')..a.dollars(y.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for m=1,4 do local bL=y.hint and y.hint.m==a.year*12+a.current()and y.hint.o==m
a.btn(8,324+(m-1)*52,464,47,(y.o==m and'● 'or'○ ')..w(n[6][m])..(bL and b(false,' · wanted now')or''),function()E.tx(function()y.o=m;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()g.stand(y)end)a.btn(8,591,228,46,y.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(g.cost(y)),function()if y.v>=4 then return end;if d.cash<g.cost(y)then a.err=b(false,'Not enough money.');return end
E.tx(function()d.cash=d.cash-g.cost(y);y.v=y.v+1;return true end)end)a.btn(244,591,228,46,y.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()E.tx(function()y.m=not y.m or nil;return true end)end)local cI=K(al[y.k][2]*(0.35+y.v*0.2)*(0.5+y.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(cI),function()a.confirm(b(false,'Sell the house?'),w(n[1])..'. '..b(false,'They offer ')..a.dollars(cI)..'.',function()E.tx(function()d.cash=d.cash+cI;table.remove(z.l,z.i);z.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()z.i=nil end);return
end
if a.filter==1 then
if#z.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local l={};for V,q in ipairs(z.l)do l[q.k]=(l[q.k]or 0)+1;if l[q.k]==2 then z.net=z.net and l[z.net]and l[z.net]>=2 and z.net or q.k end end
local t,Q=a.pager(628,#z.l,6)if next(l)and z.net and(l[z.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()z.far=true;a.page=1 end)end
for h=t,Q do local q=z.l[h];local c=208+(h-t)*58
a.card(8,c,464,53,function()z.i=h end)a.bold(20,c+5,w(al[q.k][1])..', '..o.title(o.Cities()[q.c]),440,18);a.text(20,c+29,b(false,'name ')..q.r..b(false,' · week ')..a.dollars(q.last or 0)..(cF(q)>0 and b(false,' · chain')or''),440,16)end
elseif not f then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local c,S=208,{}for h,n in ipairs(al)do if a.year>=n[5]then S[#S+1]=h end end
local t,Q=a.pager(628,#S,6)for e=t,Q do local h=S[e];local n=al[h];do
a.btn(8,c,464,56,w(n[1])..' · '..a.dollars(n[2])..(u.class<n[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(n[3])..b(false,'/wk')),function()if u.class<n[4]then g.open(h);return end
a.confirm(b(false,'Open: ')..w(n[1])..'?',o.title(u)..'. '..b(false,'Price ')..a.dollars(n[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if g.open(h)then a.filter=1 end end,b(false,'Open'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[87]=function(aj,a8,b,a,o,x,v)
return function(d,cu)local s=aj.e;if not s then return b(false,'Peace.')end
s.h=0;aj.gone(cu and'kin'or'peace');aj.ally=v()+200
a8.addContact(s.n,cu and b(false,'a relative')or aj.title(s),o.S(a.hero)or s.c,50)d.stress=x(0,(d.stress or 0)-20)a.Past.add((cu and b(false,'An enemy became a relative: ')or b(false,'Reconciled after a long feud: '))..s.n..'.',true)
return b(false,'The feud is over. Now you have someone who owes you and someone to talk to.')end
end,
[88]=function(E,aj,b,w,a,o,B,bh,d9,v)
return function(p)local n,s,d=aj.DO[p],aj.e,a.person
if not aj.alive()or not aj.ready()or(s.away or 0)>v()or s.d<(n[5]or 0)then return false end
if not o.S(a.hero)then a.err=b(false,'This is done in a town.');return false end
local l=n[3]and n[3]()or 0
if bh(d,l)or not a.Week.spend(120)then return false end
return E.tx(function()d.cash=d.cash-l;s.did=v()local j=n[4](d,s,B(100)<=n[2](s));a.log(b(false,'Enemy'),w(n[1])..'. '..j);d9(w(n[1]));aj.say=j
return true
end)end
end,
[89]=function(aj,b,W,w,a,cQ,cl,H,x,d5,v,K)
return function()local s=aj.e;if not s then a.screen='deals';return end
a.header(b(false,'Enemy'),d5(s))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=s.n,cid=s.c,fem=s.f,age=aj.age(s)})a.bold(136,74,s.n,330,22);a.wrapAt(cl(aj.title(s))..', '..aj.age(s)..b(false,' y'),136,102,330,21,2)
a.text(136,148,b(false,'Feud ')..s.h..'/100',160,18);a.text(300,148,b(false,'Dirt ')..s.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,H(s.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,H(s.d*1.5),12)local c=a.wrap(W.say(cQ[s.why]or cQ.blood,{f=s.f,n=s.n}),202,444,22,2)+4
if aj.say then c=a.wrap(aj.say,c,444,22,4)+6
else for h=#s.hist,x(1,#s.hist-2),-1 do a.bold(16,c,tostring(s.hist[h][1]),56,17);a.text(78,c,s.hist[h][2],384,17);c=c+23 end end
if s.st then a.bottom(a.go('deals'));return end
c=x(c+6,330)if(s.away or 0)>v()then a.wrap(b(false,'Your enemy is behind bars and will be back in ')..(a.year+H((s.away-v())/365))..b(false,' or a bit later.'),c,444,24);a.bottom(a.go('deals'));return end
if not aj.ready()then a.text(16,c,b(false,'Your next move in days: ').. 28-v()+s.did,448,18);a.bottom(function()aj.say=nil;a.screen='deals'end);return end
a.text(16,c,b(false,'Your move, once in four weeks:'),448,18);c=c+26
for p,n in ipairs(aj.DO)do
local c5=s.d<(n[5]or 0)local j=c5 and b(false,'dirt needed ')..n[5]or(n[3]and a.dollars(n[3]())..' · 'or'')..(n[2](s)<100 and b(false,'odds ')..K(n[2](s))..'%'or b(false,'for sure'))if c5 then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()aj.doit(p)end)end
a.bold(18,c+4,w(n[1]),444,18);a.text(18,c+25,j,444,16);c=c+53
end
a.bottom(function()aj.say=nil;a.screen='deals'end)end
end,
[90]=function(ao,dy,b,a,o,T,B,x,K)
return function(t,dM)local R,d=dy.current,a.person
if not R then return nil end
local G=t.m
if dM and B(12)<=(d.stats[5]or 5)+1 then G=G+x(1,K(G*0.6))end
local I=B(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or B(6)==1 and 1 or 2
local l=G*t.n+K(R.weeklyPay*({0,0.1,0.25})[I])
local ag=({0,1,3})[I]+(t.k=='study'and I>1 and 3 or 0)d.cash=d.cash+l;d.energy=x(0,d.energy-12);d.mood=T((d.mood or 60)+I,0,100)if ag>0 then ao.gainCraft(d,R.craftId or 3,ag)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(false,'a trip to ')..o.title(o.Cities()[t.c])..', '..t.n..b(false,' d: ')..'+'..a.dollars(l)..(ag>0 and b(false,', skill +')..ag or'')..(I==1 and b(false,', nothing special')or'')
end
end,
[91]=function(aC,W,a,aW)
return function(s,y)local at=W.defs[s.k]local m=W.options(s)[y[1]]if not m then return false end
local aR,d=m[2],a.person
if type(aR)=='table'and(aR.cash or 0)<0 and-aR.cash>d.cash*0.25 then return false end
local e,en,dS,dI=W.q,a.screen,a.err,W.after
local bl=d.cash
W.q,aC.busy={s},true
local ai,F=pcall(W.choose,y[1])local d6=W.q;W.q,aC.busy=e,nil
for V,q in ipairs(d6)do if q~=s then e[#e+1]=q end end
a.screen,a.err,W.after=en,dS,dI
if not ai or not F or not s.r then return false end
local n=d.cash-bl
aW(W.say(at.t,s.a)..': '..a.lower(y[3])..(n~=0 and not y[3]:find('$',1,true)and' ('..(n>0 and'+'or'-')..a.dollars(math.abs(n))..')'or''))return true
end
end,
[92]=function(E,aC,b,a,S)
return function()a.header(b(false,'Habits'))
local c=a.wrap(b(false,'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'),74,444,22,3)+8
local aq=S()if not aq[1]then a.wrap(b(false,'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'),c,444,24)end
local t,Q=a.pager(528,#aq,6)for p=t,Q do
local h,y=aq[p][1],aq[p][2]a.btn(8,c,464,56,'',function()E.tx(function()aC.on[h]=nil;aC.no[h]=1;return true end)end)a.bold(18,c+6,y[2],440,18);a.text(18,c+29,y[3],440,17);c=c+61
end
a.btn(8,600,464,54,aC.off and b(false,'Habits are off: ask about everything')or b(false,'Habits are on'),function()E.tx(function()aC.off=not aC.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[93]=function(N,a8,b,U,z,W,a,at,v)
return function()local j,d=z(),a.person
local I=j.q>=75 and 3 or j.q>=42 and 2 or 1
j.st=I;j.end_=v();local bp=at(j).id
d.cash=d.cash+j.fund;j.fund=0
a.Past.add((I==3 and b(false,'A dream came true: ')or I==2 and b(false,'A dream almost came true: ')or b(false,'A dream did not come true: '))..N.title()..'.',true)if I>1 then
local A=I-1
if bp=='th'or bp=='ex'or bp=='fo'then U.addFame(j.home,20*A)end
if bp=='ch'then U.addFame(j.home,15*A);if I==3 then d.cash=d.cash+600;a.Ring.get().ch[1]=true end end
if bp=='br'then a8.addContact(j.n,b(false,'your brother'),j.c,45*A)end
if bp=='ho'then local b0=a.Items;if not b0.ownedHome[j.home]then b0.ownedHome[j.home]={cond=6+A*2,upkeep=5,tenant=false,rentRate=25}end;if b0.syncHousing then b0.syncHousing()end end
end
W.push('dr_'..bp..'_'..I,{n=j.n,f=j.f,c=j.home})end
end,
[94]=function(E,N,b,a,at,B,x,D,v)
return function(p,dc)local j,d=N.on(),a.person
if not j or v()<j.rest or v()-j.did<10 or j.pr>=100 then return false end
local s=p==1 and 10 or 18
if d.energy<s+6 then if not dc then a.err=b(false,'Not enough energy.')end;return false end
if not dc and not a.Week.spend(p==1 and 120 or 180)then return false end
return E.tx(function()j.did=v();d.energy=d.energy-s
local n=at(j)
if p==1 then j.pr=D(100,j.pr+12);N.say=b(false,'It moves on: +12.')elseif B(100)<=N.odds()then j.pr=D(100,j.pr+30);j.q=D(100,j.q+1);N.say=b(false,'It worked! +30.')else j.pr=x(0,j.pr-4);d.stress=D(100,(d.stress or 0)+6);N.say=b(false,'It did not work: -4, stress +6.')end
return true
end)end
end,
[95]=function(E,N,dr,ao,b,w,a,v)
return function()a.header(b(false,'The big dream'),b(false,'one at a time'))local c=a.wrap(b(false,'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.'),74,444,22,3)+6
if N.free and v()<N.free then a.wrap(b(false,'The old dream still aches. Days until a new one: ')..N.free-v()..'.',c,444,24);a.bottom(a.go('deals'));return end
for h,n in ipairs(dr)do
local aB;for V,e in ipairs(N.past)do if e[1]==h then aB=true end end
local bO=aB or n.last and ao.age(a.person)>n.last-8
if bO then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(w(n.t)..'?',w(n.x)..' '..b(false,'In all it takes about ')..a.dollars(n.cost)..'.',function()E.tx(function()N.start(h);return true end);a.screen='dream'end,b(false,'Yes, this is my dream'))end)end
a.bold(18,c+6,w(n.t)..(aB and b(false,' · lived')or bO and b(false,' · too late')or''),330,19);a.text(350,c+7,b(false,'about ')..a.dollars(n.cost),114,16)a.wrapAt(w(n.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[96]=function(E,N,ds,dv,b,W,w,a,o,at,H,x,v,ef)
return function()local j=N.s
if not j then return ef()end
local n=at(j)a.header(w(n.t),j.st and w(ds[j.st])or b(false,'chapter ')..j.ch..b(false,' of 4'))if j.st then a.wrap(W.say(dv[n.id][j.st],{n=j.n,f=j.f}),84,444,28)local aT=365-(v()-(j.end_ or 0))
if aT>0 then a.wrap(b(false,'You can choose a new dream in days: ')..aT..'.',560,444,22)else a.btn(8,596,464,54,b(false,'Dream on'),function()E.tx(N.another)end)end
a.bottom(a.go('deals'));return end
local i,t=n.ch[j.ch],{n=j.n,f=j.f,c=j.home}a.bold(16,74,w(i[1]),448,22)local c=a.wrap(W.say(i[2],t),104,444,23,4)+6
if v()<j.rest then
a.line(14,c,466,c);a.wrap(b(false,'All quiet: things are ripening. The chapter opens in days: ')..j.rest-v()..b(false,'. You can already put money aside.'),c+10,444,23);c=c+84
else
a.text(16,c,b(false,'Done ')..j.pr..b(false,' of 100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,H(240*j.pr/100),11);c=c+28
end
for V,e in ipairs((N.conds()))do
local ai=e[2]>=e[3]a.box(16,c+4,14,14);if ai then a.ink(19,c+7,8,8)end
a.text(40,c,e[1],290,18);a.text(336,c,e[3]==1 and(ai and b(false,'yes')or b(false,'no'))or(e[4]and a.dollars(e[2])..' / '..a.dollars(e[3])or a.num(H(e[2]))..' / '..e[3]),130,18);c=c+26
end
if N.say then c=a.wrap(N.say,c+2,444,22,2)end
c=x(c+4,330)local ei=v()>=j.rest and j.pr<100
if ei then
local aT=10-(v()-j.did)if aT>0 then a.text(16,c+8,b(false,'The next step in days: ')..aT,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()N.work(1)end);a.bold(18,c+4,w(n.w),440,18);a.text(18,c+25,b(false,'2 hours, energy -10 · for sure +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()N.work(2)end);a.bold(18,c+4,w(n.b[1]),440,18);a.text(18,c+25,b(false,'3 hours, energy -18 · odds ')..N.odds()..b(false,'%: +30, otherwise -4'),440,16);c=c+53
end
elseif j.pr>=100 and v()>=j.rest then
local V,aq=N.conds()if aq then a.btn(8,c,464,56,b(false,'It is time'),function()if N.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b(false,'The work is done. What is left is unmarked above.'),c,444,22)+6 end
end
a.text(16,c+4,b(false,'Put aside from your wallet:'),440,17);c=c+27
for p,l in ipairs({10,100,1000})do a.btn(8+(p-1)*156,c,150,44,a.dollars(l),function()if not N.save(l)then a.err=b(false,'Your wallet is empty.')end end)end
c=c+50
a.btn(8,c,464,44,j.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()E.tx(function()j.auto=not j.auto or nil;return true end)end);c=c+50
if c<=610 then
local cj=n.id=='br'and o.S(a.hero)~=j.c
if cj then a.btn(8,c,228,44,b(false,'Show on the map'),function()a.sel=o.cityHex(j.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(cj and 244 or 8,c,cj and 228 or 464,44,b(false,'Give up the dream'),function()a.confirm(b(false,'Give up the dream?'),b(false,'The money comes back. No new dream for a year.'),N.drop,b(false,'Give up'))end)
end
a.bottom(function()N.say=nil;a.screen='deals'end)end
end,
[97]=function(B,v)
return function(k,F)local ab={}if F.m=='gone'then return end
if F.owe and v()>=F.due then return'rv_back'end
if F.s<=12 then return'rv_fall'end
if F.m~='war'then ab[1]='rv_price';if F.t==4 then ab[2]='rv_price'end end
ab[#ab+1]='rv_poach';ab[#ab+1]='rv_order'if(F.k or 0)<2 and F.t~=1 then ab[#ab+1]='rv_dirt'end
if not F.m and(F.t~=4)then ab[#ab+1]='rv_pact'end
if F.s>=60 and F.sh<45 and k.acqK==0 then ab[#ab+1]='rv_buy'end
if B(4)==1 then ab[#ab+1]='rv_fire'end
for p=#ab,1,-1 do if ab[p]==F.last then table.remove(ab,p)end end
return ab[B(#ab)]end
end,
[98]=function(E,bC,b,g,W,w,a,B,bh,v,eb)
return function(k,p)
local F,n=g.of(k),g.DO[p]if not F or not n or F.m=='gone'or v()-(F.d or-99)<14 then return false end
local ai=n[6]or n[5];if p==2 then ai=n[5]end
if(p==2 or p==5)and ai and not ai(F)then a.err=b(false,'Not possible now.');return false end
local l=n[2](k)
if bh(k,l)or not a.Week.spend(90)then return false end
return E.tx(function()F.d=v();bC.payFrom(k,l)local u,cJ;if B(100)<=n[3](k,F)then u,cJ=n[4](k,F)else u,cJ=n[5](k,F)end
g.say=W.say(u,eb(k))..(cJ or'');a.log(b(false,'The rival'),w(n[1])..'. '..g.say)
return true
end)end
end}