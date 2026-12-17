return{[1]=function(ab,b,a)
return function(g,c,a3)if g.tried then c=a.wrap(b(false,'You did not manage it yourself. The mechanic is left.'),c,444,22,2)+4 end
local av=560
if not g.tried then a.btn(8,av,464,56,g.broken=='wheel'and b(false,'Change the wheel yourself')or b(false,'Look for the fault yourself'),function()ab.self(g,a3)end)end
a.btn(8,av+62,464,56,b(false,'Call a mechanic · 50 min, ')..a.dollars(ab.price(g,a3)),function()ab.hire(g,a3)end)a.btn(8,av+124,464,56,b(false,'Wait for a kind soul · 2.5 h'),function()ab.wait(g,a3)end)
end
end,
[2]=function(E,ab,b,a,D,y)
return function(T)local d=a.person
if T.cond>=9 then a.err=b(false,'Nothing to mend.');return false end
if ab.day==y()then a.err=b(false,'You have lain under the car today already.');return false end
if d.energy<22 then a.err=b(false,'You need 22 energy.');return false end
if not a.Week.spend(120)then return false end
return E.tx(function()ab.day=y();d.energy=d.energy-12;return ab.begin(T.kind=='car'and D(3)>1 and'motor'or'wheel','fix_home','transit',{v=T.id})end)end
end,
[3]=function(bi,b,u,a,ci,Y,G,eg,em)
return function(g,bW,c,av,er)local z=bi[g.n][bW]for i=1,4 do
local ak=c+(i-1)*64
a.card(8,ak,464,60,Y(function()ci.pick(g,i);g.side=bW end))if g.at==i and g.side==bW then a.ink(8,ak,9,60)end
local d=eg(g,bW,i)a.wrapAt('«'..u(em(g,bW,i))..'»',24,ak+4,438,19,d and 1 or 2)
if d then a.text(24,ak+36,d,438,15,true)end
end
c=c+260
a.text(16,c,b(false,'Evidence: tap to read'),448,16)for q=1,#g.ev do
local p,ak=8+(q-1)%2*234,c+22+G((q-1)/2)*44
local e=bi[g.ev[q][1]][8][g.ev[q][2]]a.card(p,ak,230,40,Y(function()ci.ev(g,q)end))
if g.e==q then a.ink(p,ak,7,40)end
a.text(p+14,ak+10,u(e[1]),210,17,true)end
c=c+22+G((#g.ev+1)/2)*44
if g.e then local e=bi[g.ev[g.e][1]][8][g.ev[g.e][2]];a.wrapAt(u(e[1])..': '..u(e[2]),16,c+2,444,19,2)end
a.btn(8,av,228,48,b(false,'Press · ')..(g.left or 0),Y(function()ci.press(g)end))
a.btn(244,av,228,48,b(false,'Present'),Y(function()er(g)end))end
end,
[4]=function(bi,b0,X,b,u,a,aF)
return function(g,T)local o=T>0 and math.abs(T-X.judge.right(g))or 0
local cc=' '..b(false,'In truth: ')..(g.g==1 and b(false,'guilty')or b(false,'innocent'))..b(false,', the liar was ')..a.lower(u(bi[g.n][g.lies][1]))..'.'
if g.g==1 and T==0 then aF(0,b(false,'You let the guilty one go. In the evening flowers came from them, which is the worst part.')..cc)elseif g.g==0 and T>0 then aF(0,b(false,'You convicted an innocent person. A week later the real culprit was found.')..cc)
elseif T==0 then aF(3,b(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))else aF(o==0 and 3 or o==1 and 2 or 1,o==0 and b(false,'Guilty, and the sentence fits. The room rose in silence.')or(T>X.judge.right(g)and b(false,'Guilty, but you were too harsh.')or b(false,'Guilty, but got off lightly.'))..' '..b(false,'The fitting sentence: ')..a.lower(X.judge.right(g)==5 and X.judge.top()or u(b0[X.judge.right(g)]))..'.')end
end
end,
[5]=function(bi,b0,X,du,b,dE,u,a,dI,Y,dP)
return function(g)if not g.ev then X.judge.new(g,g.lv or 1)end
local e=bi[g.n]if g.vote then
dI(e,72,2)a.wrapAt(g.msg or u(e[5]),122,102,346,21,4)a.wrap((g.won==6 and b(false,'The prosecution\'s witness lied. ')or g.won==7 and b(false,'The defence\'s witness lied. ')or b(false,'You did not find the liar. '))
..b(false,'The law suggests: ')..a.lower(u(b0[1+e[4]]))..'. '..(g.cir<0 and u(dE[g.ct])or g.cir>0 and u(du[g.ct])or b(false,'There are no special circumstances.')),196,444,22,4)a.btn(8,296,464,52,b(false,'Not guilty'),Y(function()X.judge.rule(g,0)end))
a.text(16,356,b(false,'Guilty:'),448,19)for i=1,5 do a.btn(8,380+(i-1)*48,464,44,i==5 and X.judge.top()or u(b0[i]),Y(function()X.judge.rule(g,i)end))end
return
end
a.btn(8,70,228,44,'',Y(function()g.side,g.at=6,nil end));a.text(14,82,u(e[6][1]),216,17,true)
a.btn(244,70,228,44,'',Y(function()g.side,g.at=7,nil end));a.text(250,82,u(e[7][1]),216,17,true)a.ink(g.side==6 and 12 or 248,108,220,4)a.wrapAt(g.msg or u(e[5])..b(false,' Mistakes ')..(g.miss or 0)..'/3.',16,120,448,18,1)dP(g,g.side,142,630,X.judge.show)
end
end,
[6]=function(_,aj,b,h,aS,ae,u,a,n,R,w,H)
return function(d,i,ap,ew)local v=d.traits
if i=='eye'and v.eye then i='blind'end
if i=='deaf'or i=='shell'or i=='lame'then v[i]=v[i]or true
else
if v[i]then return nil end
v[i]=1
for W,e in ipairs(aj[i][3])do d.stats[e[1]]=w(1,d.stats[e[1]]-e[2])end
end
d.health=w(8,d.health-15);d.mood=R((d.mood or 60)-25,0,100);d.stress=R((d.stress or 0)+25,0,100)
if ew then d.pension=w(d.pension or 0,H((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or d.startCid or 1])or 20)*0.35))end
local m=(ap and ap..' 'or'')..u(a.Story.TRAITS[i][1])..b(false,': this is for life.')aS.add(m,true);a.log(b(false,'Lasting injury'),m)
local L=a.Jobs.current
if L and not _.f then local aL=h.unfit(d,L.roleId,L.craftId,L.load);if aL then a.Jobs.quit();m=m..' '..b(false,'The job had to go.')end end
if not _.f then ae.push('maimed',{n=m})end
return m
end
end,
[7]=function(E,aj,b,h,a,B)
return function(i)local d,l=a.person,h.price()
local cY=d.vet and true
if not cY and d.cash<l then a.err=b(false,'You need ')..a.dollars(l)..'.';return false end
if not a.Week.spend(180)then return false end
return E.tx(function()if not cY then d.cash=d.cash-l end
d.traits[i]=2;for W,e in ipairs(aj[i][3])do d.stats[e[1]]=B(10,d.stats[e[1]]+1)end
a.Body.msg=i=='arm'and b(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or b(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
end,
[8]=function(E,b,h,aS,a,D,B)
return function()local d,l=a.person,h.price()*2
if d.cash<l then a.err=b(false,'You need ')..a.dollars(l)..'.';return false end
if not a.Week.spend(300)then return false end
return E.tx(function()d.cash=d.cash-l
if D(100)<=(a.year>=1970 and 93 or 75)then d.traits.blind,d.cat=nil,nil;d.stats[6]=B(10,d.stats[6]+3);a.Body.msg=b(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');aS.add(b(false,'Sight came back.'),true)
else a.Body.msg=b(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
end,
[9]=function(aD,aw,R,D,ar,w,B)
return function(g)g.aim,g.sh={},{}for i,I in ipairs(g.ne)do
if I[2]==1 then
if I[3]>0 then I[3]=I[3]-1
else
local bZ,dh=g.x,g.y
if D(5)<=2 and#g.fr>0 then local j=g.fr[D(#g.fr)];if j[3]==1 then bZ,dh=j[1],j[2]end end
if D(2)==1 then for c=2,aw do g.aim[ar(bZ,c)]=i end;if g.lv>1 then local m=bZ+(D(2)==1 and 1 or-1);if m>=1 and m<=aD then for c=2,aw do g.aim[ar(m,c)]=i end end end
else local Q=R(dh-D(2)+1,2,aw);for p=w(1,bZ-2),B(aD,bZ+2)do g.aim[ar(p,Q)]=i end end
end
end
end
for W=1,g.lv do if D(3)>1 then local p,c=R(g.x+D(5)-3,1,aD),R(g.y+D(4)-3,2,aw-1);g.sh[#g.sh+1]=ar(p,c)end end
end
end,
[10]=function(X,dw,b,aD,aw,ao,u,R,D,aF,ar,cA,B,cE,dm)
return function(g)
if g.stars then return end
local r=ar(g.x,g.y)local c8=g.low
for W,m in ipairs(g.sh)do
if m==r and not g.stars then if D(100)<=(g.m[r]==1 and 55 or c8 and 60 or 85)then if dm(g,b(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for W,j in ipairs(g.fr)do if j[3]==1 and ar(j[1],j[2])==m and D(100)<=65 then j[3]=0 end end
if m>aD and m<=aD*(aw-1)then g.m[m]=1 end
end
if g.aim[r]and g.m[r]~=1 and g.y<aw then
if D(100)<=R((c8 and 32 or 78)-(ao.s(3)-5)*4,10,92)then if dm(g,u(dw[B(2,g.hit+1)]))then return end else g.msg=g.msg or b(false,'The bullets passed close by, with great interest.')end
end
for W,j in ipairs(g.fr)do if j[3]==1 and j[2]>1 then
local t=ar(j[1],j[2])if g.aim[t]and g.m[t]~=1 and j[2]<aw and D(100)<=45 then j[3]=0
else
local ai=j[2]-1
if ai==1 and cE(g,j[1],1)then
elseif not cA(g,j[1],ai)and not(j[1]==g.x and ai==g.y)and D(10)<=(g.m[t]==1 and 5 or 8)and g.m[ar(j[1],ai)]~=2 then j[2]=ai
elseif g.m[ar(j[1],ai)]==2 and D(2)==1 then g.m[ar(j[1],ai)]=0 end
end
end end
g.low=nil;g.t=g.t-1
if g.y==1 then
local ai=0;for W,j in ipairs(g.fr)do if j[3]==1 then ai=ai+1 end end
local l=(g.hit==0 and 2 or g.hit==1 and 1 or 0)+(ai>=2 and 1 or 0)+(g.sv>0 and 1 or 0)aF(l>=3 and 3 or l>=1 and 2 or 1,b(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ai..b(false,' of 3.'));return
end
if g.t<=0 then aF(1,b(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
X.soldier.aim(g)end
end,
[11]=function(b,ao,a,b2,D,ar,cA,w,cE,bq)
return function(g,p,c)
g.msg=nil
local I=cE(g,p,c)if I then
local e=g.ne[I]if w(b2(p-g.x),b2(c-g.y))<=2 and g.gr>0 then g.gr=g.gr-1
if D(100)<=70+ao.s(3)*3 then e[2]=0;for r,i in pairs(g.aim)do if i==I then g.aim[r]=nil end end;g.msg=b(false,'The grenade fell true. The gun fell silent for good.')else g.msg=b(false,'The grenade went over. One could hear their surprise.')end
elseif D(100)<=42+ao.s(6)*5 then e[3]=1;for r,i in pairs(g.aim)do if i==I then g.aim[r]=nil end end;g.msg=b(false,'The gunner ducked. A move of silence.')else g.msg=b(false,'Missed. The gunner waved.')end
return bq(g)end
local j=cA(g,p,c)if w(b2(p-g.x),b2(c-g.y))>1 then a.err=b(false,'Only to a neighbouring square.');return end
if j then
if g.fr[j][3]==0 then g.fr[j][3]=1;g.sv=g.sv+1;g.msg=b(false,'Bandaged. He said he owed you a beer.');return bq(g)end
a.err=b(false,'One of yours is there.');return
end
if p==g.x and c==g.y then g.low=1;return bq(g)end
if g.m[ar(p,c)]==2 then g.m[ar(p,c)]=0;g.msg=b(false,'The wire rang and parted.');return bq(g)end
g.x,g.y=p,c;bq(g)
end
end,
[12]=function(aK,a0,X,b,aD,aw,a,a2,aU,Y,aF,G,c0,ar,H,bq)
return function(g,c)local k=a.oy;a.oy=0
a.box(a2-2,aU-2,a0*aD+4,aK*aw+4);a.box(a2-3,aU-3,a0*aD+6,aK*aw+6)for i,ak in ipairs({aU+aK-7,aU+aK*(aw-1)+4})do
local d={};for e=0,14 do d[#d+1]=a2+e*32;d[#d+1]=ak+(e%2)*4 end;a.g:polyline(d);for q=1,#d,2 do d[q+1]=d[q+1]+3 end;a.g:polyline(d)
end
for ak=1,aw do for p=1,aD do
local r=ar(p,ak);local C,T=a2+(p-0.5)*a0,aU+G((ak-0.5)*aK)if g.aim[r]and ak<aw then for e=0,5 do a.line(C-30+e*10,T+20,C-20+e*10,T-20)end end
if g.m[r]==1 then local d,Q={},{};for e=0,10 do local t=e*0.6283;d[#d+1]=H(C+math.cos(t)*25);d[#d+1]=H(T+3+math.sin(t)*14);Q[#Q+1]=H(C+math.cos(t)*17);Q[#Q+1]=H(T+5+math.sin(t)*8)end;a.cut(C-17,T-6,34,18);a.g:polyline(d);a.g:polyline(Q)
elseif g.m[r]==2 then for e=-1,1 do a.line(C+e*18-8,T-8,C+e*18+8,T+8);a.line(C+e*18+8,T-8,C+e*18-8,T+8)end;a.line(C-28,T,C+28,T)end
end end
for W,m in ipairs(g.sh)do local p,ak=(m-1)%aD+1,G((m-1)/aD)+1;local C,T=a2+(p-0.5)*a0,aU+G((ak-0.5)*aK);for Q=17,18 do local d={};for e=0,12 do d[#d+1]=H(C+math.cos(e*0.5236)*Q);d[#d+1]=H(T+math.sin(e*0.5236)*Q)end;a.g:polyline(d)end;a.ink(C-2,T-21,4,8);a.ink(C-2,T+14,4,8);a.ink(C-22,T-2,8,4);a.ink(C+14,T-2,8,4)end
for W,I in ipairs(g.ne)do local C,T=a2+(I[1]-0.5)*a0,aU+aK/2
if I[2]==1 then a.ink(C-20,T-8,40,14);a.cut(C-12,T-3,24,4);a.ink(C-3,T+4,6,12);if I[3]>0 then a.cut(C-18,T-6,36,3)end else a.line(C-18,T-8,C+18,T+8);a.line(C+18,T-8,C-18,T+8)end
end
for W,j in ipairs(g.fr)do c0(a2+(j[1]-0.5)*a0,aU+G((j[2]-0.5)*aK),false,j[3]==0)end
c0(a2+(g.x-0.5)*a0,aU+G((g.y-0.5)*aK),true)for ak=1,aw do for p=1,aD do a.hit(a2+(p-1)*a0,aU+(ak-1)*aK,a0,aK,Y(function()X.soldier.tap(g,p,ak)end),p..':'..ak)end end
a.oy=k
a.bold(16,446,b(false,'Wounds: ')..g.hit..b(false,' of 3'),170,18);a.text(186,447,b(false,'until dusk ')..g.t..b(false,' · grenades ')..g.gr,240,17)
a.wrap(g.msg or b(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)a.btn(8,552,228,56,b(false,'Lie down'),Y(function()g.msg=nil;g.low=1;bq(g)end))
a.btn(244,552,228,56,b(false,'Crawl back'),Y(function()aF(0,b(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
end,
[13]=function(X,b,ce,ao,D,aF,w,B,H)
return function(g)local aN={}local function bS(i)return b(false,'Sector ')..i..': 'end
local c4=H((ao.s(4)-5)/3)for i,m in ipairs(g.s)do
local bw=ce[m.t][2]if m.atk then
local t,o=m.u+D(3)-1+(m.fire and 1 or 0)+w(0,c4),m.e+(m.hit and 0 or bw)+D(3)-1
if m.e==0 or t>o then m.p=m.p+1;m.e=w(0,m.e-1);if m.e>0 and D(3)==1 then m.u=m.u-1;g.lost=g.lost+1 end;m.dig=nil;aN[#aN+1]=bS(i)..b(false,'moved forward.')
else local l=o-t>=3 and 2 or 1;l=B(l,m.u);m.u=m.u-l;g.lost=g.lost+l;if t==o then m.e=w(0,m.e-1)end;aN[#aN+1]=bS(i)..b(false,'the attack failed.')end
elseif m.hit then
local t,o=m.e+D(3)-1,m.u>0 and m.u+bw+(m.dig and 1 or 0)+D(3)-1+w(0,c4)or 0
if m.u==0 then m.p=m.p-2;aN[#aN+1]=bS(i)..b(false,'the enemy walked through an empty place.')elseif t>o then m.p=m.p-1;m.u=m.u-1;g.lost=g.lost+1;m.dig=nil;aN[#aN+1]=bS(i)..b(false,'fell back.')else m.e=w(0,m.e-1);aN[#aN+1]=bS(i)..b(false,'the blow was beaten off.')end
end
m.atk,m.fire=nil,nil
end
if g.er>0 and D(3)>1 then g.er=g.er-1;local bx=1;for i,m in ipairs(g.s)do if m.e<g.s[bx].e then bx=i end end;g.s[bx].e=g.s[bx].e+1;if g.s[bx].see then g.s[bx].see=nil end end
local ah,dk,c6=0,nil,nil
for W,m in ipairs(g.s)do ah=ah+m.p;if m.p>=3 then dk=1 elseif m.p<=-3 then c6=1 end end
local aJ=b(false,' Battalions that did not return: ')..g.lost..'.'g.log=aN;g.d=g.d+1;g.o=3;g.sum=ah
if c6 then aF(0,b(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..aJ)
elseif dk then aF(g.lost<=3 and 3 or 2,b(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..aJ)elseif g.d>6 then aF(ah>=3 and 3 or ah>=1 and 2 or ah>=-1 and 1 or 0,(ah>=1 and b(false,'The line moved forward. On the map it is the width of a pencil.')or ah>=-1 and b(false,'Everything stayed almost where it was. Except the people.')or b(false,'The line went back. A dry telegram came for you.'))..aJ)
else X.command.plan(g)end
end
end,
[14]=function(ad)
return function(v,p,c)if v==2 then for i=0,4 do local t,P=p+({-28,-10,8,26,-1})[i+1],c+({0,-5,2,-3,9})[i+1];ad.shape({t-8,P+8,t,P-10,t+8,P+8},3)end
elseif v==3 then for i=0,2 do ad.path({p-34+i*8,c+10-i*8,p-14+i*4,c-2-i*6,p+14-i*4,c-2-i*6,p+34-i*8,c+10-i*8})end
elseif v==4 then for q=-1,1,2 do ad.path({p-45,c+q*5,p-22,c-5+q*5,p,c+3+q*5,p+22,c-5+q*5,p+45,c+q*5})end
elseif v==5 then ad.house(p-18,c+10,18,14);ad.house(p+14,c+10,22,16)end
end
end,
[15]=function(X,b,ce,cN,bb,ad,cP,ay,u,a,Y,R,G,cX,c3)
return function(g,c)local as='';for W,m in ipairs(g.s)do as=as..m.t..':'..m.p..','end
a.text(16,70,b(false,'Day ')..g.d..b(false,' of 6 · orders ')..g.o..b(false,' · reserve ')..g.r..b(false,' · salvoes ')..g.gun,420,17)
ad.show('staff'..as,8,112,471,392,function()local d,e={},{}for i,m in ipairs(g.s)do local p,ag=bb+(i-1)*ay,cN-m.p*cP;d[#d+1]=p;d[#d+1]=ag;d[#d+1]=p+ay;d[#d+1]=ag
for q=0,7 do ad.path({p+4+q*11,ag-2,p+10+q*11,ag-10})end
c3(m.t,p+ay/2,ag-34);c3(m.t,p+ay/2,ag+72)
end
for q=0,2 do local ag={};for r=1,#d,2 do ag[r],ag[r+1]=d[r],d[r+1]+q end;ad.path(ag)end
for i=1,4 do for q=0,13 do ad.path({bb+i*ay,116+q*20,bb+i*ay,124+q*20})end end
ad.box(bb-3,113,ay*5+6,278);ad.box(bb-1,115,ay*5+2,274)end)local k=a.oy;a.oy=0
for i,m in ipairs(g.s)do
local p,ag=bb+(i-1)*ay+ay/2,cN-m.p*cP
cX(p,R(ag-66,130,360),(m.see)and tostring(m.e)or'?',false)cX(p,R(ag+34,130,374),tostring(m.u),true)if m.dig then for q=0,4 do a.box(p-34+q*14,ag+8,13,7)end end
if m.atk then for q=-2,2 do a.line(p+32+q,ag+30,p+32+q,ag-14)end;for q=0,9 do a.line(p+32-q,ag-14+q,p+32+q,ag-14+q)end end
if m.hit and m.see then for q=-1,1 do a.line(p-32+q,ag-46,p-32+q,ag+4)end;for q=0,9 do a.line(p-32-q,ag+4-q,p-32+q,ag+4-q)end end
if g.sel==i then for q=1,3 do a.box(bb+(i-1)*ay+q,115+q,ay-q*2,274-q*2)end end
a.hit(bb+(i-1)*ay,114,ay,276,Y(function()g.sel=i end),'sector '..i)
end
a.oy=k
local m=g.s[g.sel];local v=ce[m.t]local ak=372
a.bold(16,ak,b(false,'Sector ')..g.sel..': '..u(v[1])..(v[2]>0 and b(false,', defence +')..v[2]or''),250,18)a.text(266,ak+1,m.see and(m.hit and b(false,'the enemy will strike!')or b(false,'the enemy is still'))or b(false,'the enemy is unknown'),200,16)
if#g.log>0 then a.wrap(table.concat(g.log,' '),ak+26,444,20,3)else a.wrap(b(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),ak+26,444,20,3)end
local dn={{'add',b(false,'Reinforce')},{'back',b(false,'To reserve')},{'see',b(false,'Scout')},{'gun',b(false,'Artillery')},{'dig',b(false,'Dig in')},{'atk',b(false,'Attack')}}
for i,P in ipairs(dn)do a.btn(8+(i-1)%3*156,466+G((i-1)/3)*52,152,46,P[2],Y(function()X.command.order(g,P[1])end))end
a.btn(8,574,464,60,b(false,'Night: carry out the orders'),Y(function()X.command.night(g)end))end
end,
[16]=function(_,b,h,a,n,D)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aX=_.inArmy()local aL=not aX and h.unfit(d,116,24,3)or(h.has(d,'blind')or d.traits.lame)and b(false,'not taken into the ranks')
if aL then return b(false,'The medical board looked and sighed: ')..aL..b(false,'. You were sent home.')end
if _.f then return''end
local bL,eh=nil,d.cash
if not aX and a.Jobs.current then bL=a.Jobs.current;a.Jobs.quit();bL.shiftsDone,bL.owed=0,0;d.cash=eh end
_.f={r=aX or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bL,debt=d.rentDebt,cid=n.S(a.hero),q=D(3),was=aX}a.screen='front'return b(false,'You were given boots, a spoon and a number. The boots are small.')
end
end,
[17]=function(_,a,w)
return function(d,am)local j=_.f
local be=a.noEvents;a.noEvents=true
local aG,L,bk=a.Week.newLedger(d),a.Jobs.current,d.cash
if j.was then a.Jobs.current=nil end
for W=1,am do
d.satiety=w(d.satiety,60);d.energy=w(d.energy,60);d.illness=0;d.health=w(d.health,45)
aG.stopReason=nil;d.cash,d.rentDebt=w(d.cash,bk),j.debt
if a.Week.passNight(aG,'dorm')=='dead'then break end
end
if j.was then a.Jobs.current=L end
a.noEvents=be
end
end,
[18]=function(_,E,aC,an,a,R,eb)
return function()local j,d=_.f,a.person
if not j or j.over then return false end
if _.fighting()then a.screen='hands';return true end
return E.tx(function()eb(d,19)if not d.alive then _.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if aC.cur and not aC.cur.stars then aC.cur=nil end
local ee=an.craftLevel(d,24)return aC.gig(j.r>=119 and'command'or'soldier',{id='front',lv=R(j.n-(ee>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[19]=function(_,an,b,h,bD,u,a,R,D,cS,w)
return function(g,a7)
local j,d=_.f,a.person
if not j then return''end
local Z={}j.sum=j.sum+a7;j.n=j.n+1;j.q=D(3)d.stress=R((d.stress or 0)+8,0,100);an.gainCraft(d,24,5+a7*2)if g.k=='soldier'then
d.health=w(12,d.health-g.hit*14)if g.hit>=3 and D(100)<=(a.year<1943 and 14 or 9)then cS(d,b(false,'Did not come back from the battlefield.'));return b(false,'The doctors did what they could.')end
local aL=g.hit>=3 and 55 or g.hit==2 and 14 or g.hit==1 and 3 or 0
if D(100)<=aL then
local i=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[D(10)]local m=h.give(d,i,b(false,'Wounded at the front.'),true);if m then Z[#Z+1]=m;j.home=1 end
elseif g.hit>=3 then Z[#Z+1]=b(false,'A month in hospital, and you are whole again.');a.Body.hurt(d,D(2)==1 and'cut'or'ribs','')end
if g.sv and g.sv>0 and a7>0 then j.med=w(j.med or 0,2)end
if g.hit>=3 and not j.home and D(2)==1 then j.home=1 end
elseif a7==0 and D(100)<=5 then cS(d,b(false,'A shell hit the headquarters.'));return b(false,'A shell hit the headquarters.')end
if a7==3 then j.med=w(j.med or 0,j.r>=119 and 3 or 1)end
if a7>=2 and j.r~=118 and j.r~=120 and D(100)<=(a7==3 and 75 or 35)then j.r=j.r+1;Z[#Z+1]=b(false,'You are promoted: ')..u(bD[j.r])..'.'elseif a7==3 and j.r==118 and(d.edu or 1)>=3 and D(3)==1 then j.r=119;Z[#Z+1]=b(false,'You were given a regiment: you are a colonel.')end
if j.n>3 or j.home then j.over=1 end
local be=_.war();if be then be.tilt=R((be.tilt or 0)+(a7-1.5)*(j.r>=119 and 6 or 1.5),-25,25)end
return table.concat(Z,' ')end
end,
[20]=function(_,E,an,aj,b,h,cf,aS,bD,ae,u,a,n,w)
return function()local j,d=_.f,a.person;if not j then return false end
return E.tx(function()d.mil=w(d.mil or 0,j.r);d.cash=d.cash+30+(j.r-115)*15;d.rentDebt=j.debt
d.vet={y=a.year,w=d.vet and not _.war()and d.vet.w or 1,m=j.med and 1 or d.vet and d.vet.m or 0,live=_.war()and 1 or nil}if j.med then an.gainCraft(d,24,4);if j.cid then a.Politics.addFame(j.cid,j.med*5)end end
local m=b(false,'The front is behind you. Rank: ')..u(bD[j.r])..(j.med and b(false,', award: ')..u(cf[j.med])or'')..'.'
aS.add(m,true);a.log(b(false,'The army'),m)if j.job and n.S(a.hero)==j.job.cid and not a.Jobs.current and not h.unfit(d,j.job.roleId,j.job.craftId,j.job.load)then a.Jobs.current=j.job;d.job,d.jobTitle=j.job.roleId,j.job.posTitle..' · '..(j.job.employer or'');a.err=b(false,'Your post was kept for you.')
elseif j.was and a.Jobs.current then
if h.unfit(d,j.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(false,'You were seen off from the service with honours and a pension.')elseif j.r>j.was then _.promote(j.r)end
end
local be=_.war();if be then be.served=1 end
_.f=nil;a.screen=n.S(a.hero)and'place'or'map'local aL;for W,i in ipairs({'blind','leg','arm','eye'})do if not aL and h.has(d,i)and not d.seen1 then aL=i end end
if aL and d.pension then d.seen1=1;ae.push('maimed',{n=u(aj[aL][1])..'.'})end
return true
end)end
end,
[21]=function(_,E,ds,b,ao,aS,a,n)
return function()local j,d=_.f,a.person;if not j or j.over then return false end
return E.tx(function()local f=j.cid or d.startCid or 1
if j.was and a.Jobs.current then a.Jobs.quit()end
_.f=nil;a.screen=n.S(a.hero)and'place'or'map'
aS.add(b(false,'Left the front without leave.'),true);d.mil=nil
if ao.hit((ao.sneak(48)))then a.err=b(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');a.Politics.addFame(f,-10)
else a.err=b(false,'A patrol met you at the second barn.');ds.openCase(f,b(false,'Desertion'),60,40,2)end
return true
end)end
end,
[22]=function(_,an,b,cf,dC,ad,bD,u,a,n,B)
return function()local j,d=_.f,a.person
if not j then a.screen=n.S(a.hero)and'place'or'map';return end
a.header(b(false,'The front'),b(false,'rank: ')..u(bD[j.r])..b(false,' · battles behind ')..j.n-1 ..b(false,' of 3'))ad.show('front'..B(3,j.n),8,88,471,330,function()ad.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});ad.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for Q=0,2 do for i=0,6 do ad.shape(ad.oval(276+i*30+Q%2*14,292-Q*17,17,9,12),Q==1 and 3 or 2)end end
for i=0,3 do local p=262+i*64;ad.path({p,246,p+20,206});ad.path({p+20,246,p,206});ad.path({p-8,232,p+60,222});ad.path({p-8,218,p+60,234})end
ad.solid(62,224,8,76);ad.box(40,252,52,48);ad.shape({20,252,66,218,112,252},3)
for i=0,2 do local p=330+i*46;for e=0,3 do ad.ball(p+e*5,170-e*15-i*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
ad.path({8,196,90,182,180,190,280,178,380,188,471,180})ad.path({120,120,128,112,136,118,144,112,152,120});ad.path({176,138,182,132,188,137,194,132,200,138})
for q=0,2 do ad.path({8,301+q,471,301+q})end;ad.lines(8,304,463,22,5)end)local c=322
if j.over then
c=a.wrap(j.home and b(false,'The war is over for you: a stretcher, a train, white sheets.')or b(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),c,444,26,4)+8
if j.med then c=a.wrap(b(false,'Going home with you: ')..u(cf[j.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b(false,'Home'),_.home)return
end
c=a.wrap(u(dC[j.n][j.q]),c,444,26,4)+8
a.wrap(j.r>=119 and b(false,'A battle lies ahead. You command the troops.')or b(false,'The attack is in three weeks. Your part is to reach that trench.'),c,444,24,2)
a.text(16,520,b(false,'Health ')..d.health..b(false,' · drill ')..an.craftLevel(d,24),448,18)a.btn(8,552,464,70,_.fighting()and b(false,'Back to the battle')or b(false,'Into battle'),_.battle)if _.fighting()then return end
a.btn(8,632,464,54,b(false,'Slip away through the wood at night'),function()a.confirm(b(false,'Desert?'),b(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),_.desert,b(false,'Leave'))end)
end
end,
[23]=function(E,an,b,a,R)
return function(cz,cD,bk,aV,cU)
return{cz,function()local d=a.person
if d.cash<bk then a.err=b(false,'You need ')..a.dollars(bk)..'.';return end
if not a.Week.spend(cD)then return end
E.tx(function()d.cash=d.cash-bk
d.stress=R((d.stress or 0)-(aV.n or 0),0,100);d.satiety=R(d.satiety+(aV.s or 0),0,100)
d.energy=R(d.energy+(aV.e or 0),0,100);d.mood=R((d.mood or 60)+(aV.m or 0),0,100)if aV.h then an.heal(d,aV.h)end
if cU then cU(d)end
a.err=a.err or b(false,'That helped.')end)end}end
end,
[24]=function(E,M,b,a,n,Y,R,bm,w,y,cI)
return function(i)local d,f=a.person,n.S(a.hero)local v=f and n.Cities()[f];if v and v.ghost then f,v=nil,nil end
local Z={}local function O(p)if p and#Z<7 then Z[#Z+1]=p end end
local df=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()E.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local bL=a.Jobs.current
if i==4 then
O(df)if v then
O(Y(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))O(Y(b(false,'Bar · 1 h 30 min, ')..a.dollars(a.Civic.at(4))..b(false,' · nerves -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
O(Y(b(false,'Bath house · 2 h, ')..a.dollars(a.Civic.at(3))..b(false,' · nerves -15, energy +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if v.class>=2 then O(Y(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · nerves -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
O(bm(b(false,'Talk to people · nerves -3'),'place',3))else O(Y(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
O(cI(b(false,'A day of rest · nerves -12')))
elseif i==3 then
if(d.rations or 0)>0 then O({b(false,'Eat a ration · you have ')..d.rations,function()a.UI.eatRation()end})end
if v then
O(Y(b(false,'Canteen · 45 min, ')..a.dollars(a.Civic.at(2))..b(false,' · food +42'),45,a.Civic.at(2),{s=42,m=5}))
if v.class>=2 then O(Y(b(false,'Restaurant · 1 h 30 min, ')..a.dollars(a.Civic.at(9))..b(false,' · food +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
O(Y(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if M.guest and y()-M.guest<6 then a.person.satiety=w(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;M.guest=y()end))
O(bm(b(false,'Buy food for the road'),'shop'))end
O(bm(b(false,'Eat more every day: the food plan'),'week_plan'))elseif i==2 then
O(df)if d.napDay~=y()then O({b(false,'Lie down · 2 h · energy +')..(E.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;E.tx(function()d.napDay=y();d.energy=R(d.energy+(E.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if v and M.cup~=y()then O(Y(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()M.cup=y()end))end
O({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
O(cI(b(false,'A day of rest, no shift')))if f and d.housing~='own'then O(bm(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then O({b(false,'Take medicine · you have ')..d.meds,function()a.UI.takeMeds()end})end
O(bm(b(false,'What hurts and how to treat it'),'body'))if v then O(bm(b(false,'See a doctor'),'clinic'))end
if v and M.walk~=y()then O(Y(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()M.walk=y()end))end
O(cI(b(false,'A day in bed')))O(bm(b(false,'Eat better: the food plan'),'week_plan'))end
return Z
end
end,
[25]=function(b,a)
return function(d,i)local W,eq,cZ=a.Week.shelterInfo(d)if i==4 then
local l=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..l..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(d.traits and d.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif i==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif i==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(eq))..(type(cZ)=='number'and', +'..cZ or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
end,
[26]=function(b,bC,u,a,R,G,ej,di,ap)
return function()local d=a.person
local i=R(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),u(bC[i])..': '..di(d,i)..b(false,' of 100'))a.tabs({u(bC[1]),u(bC[2]),u(bC[3]),u(bC[4])})a.box(8,206,464,18);a.ink(10,208,G(460*R(di(d,i),0,100)/100),14)
local c=a.wrap(ap(d,i),232,444,22,4)+8
a.bold(16,c,b(false,'What helps now:'),448,19);c=c+27
for W,Q in ipairs(ej(i))do if c+48<=700 then a.btn(8,c,464,48,Q[1],Q[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[27]=function(b,s,a,R,G,w,B)
return function(c,bO)s.sum=R(s.sum,0,w(0,bO))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(s.sum),448,30,true)local function as(g,Q,z,cz,bl)a.btn(8+g*93,c+62+Q*54,z,50,cz,bl)end
local function O(e)return function()s.sum=B(bO,s.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for Q=0,2 do for g=0,2 do local e=tostring(Q*3+g+1);as(g,Q,89,e,O(e))end end
as(0,3,89,'0',O('0'));as(1,3,89,'00',O('00'));as(2,3,89,b(false,'Erase'),function()s.sum=G(s.sum/10)end)
as(3,0,182,b(false,'Everything'),function()s.sum=bO end)as(3,1,182,b(false,'Half'),function()s.sum=G(bO/2)end)as(3,2,182,b(false,'One tenth'),function()s.sum=G(bO/10)end)as(3,3,182,b(false,'Clear'),function()s.sum=0 end)
return c+62+4*54+4
end
end,
[28]=function(E,b,aa,s,V,a,G,w,B)
return function(f,l)local d=a.person
local W,aA=V.ensureCityGov(f)l=G(l)if V.mayorCid~=f or l<1 then return false,b(false,'Name the sum.')end
if l>aA then return false,b(false,'The treasury does not hold that much.')end
return E.tx(function()local aH=l/w(1,aA)V.treasury[f]=aA-l;d.cash=d.cash+l
aa.took=aa.took+l;aa.susp=B(100,aa.susp+s.noise(aA,l))
d.stress=B(100,(d.stress or 0)+4+G(aH*14))if aH>=0.3 then V.changeApproval(f,-G(aH*20))end
a.err=aH>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or aH>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or aH>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(l)..'.')return true
end)end
end,
[29]=function(n)
return function(f)local ct,p,c=n.Cities()[f].country,n.xy(n.cityHex(f))local bs={}for i,v in ipairs(n.Cities())do
if v.country~=ct and not v.ghost then
local t,P=n.xy(n.cityHex(i));local o=(t-p)^2+(P-c)^2
local e=bs[v.country]if not e or o<e[2]then bs[v.country]={i,o}end
end
end
local Z={}for W,e in pairs(bs)do Z[#Z+1]=e end
table.sort(Z,function(t,P)return t[2]<P[2]or t[2]==P[2]and t[1]<P[1]end)for i=1,#Z do Z[i]=Z[i][1]end
while#Z>3 do Z[#Z]=nil end
return Z
end
end,
[30]=function(E,b,ac,aa,s,V,A,a,n,D,G,B,bR,y)
return function(f,i,br)local d=a.person
if V.mayorCid~=f or n.S(a.hero)~=f then return false,b(false,'You must flee from your own town.')end
if not n.Cities()[br or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local bt,ed,aR=s.fare(i,f),s.chance(i),aa.took
if d.cash<bt then return false,b(false,'You need ')..a.dollars(bt)..'.'end
if not a.Week.spend(240)then return false,a.err end
return E.tx(function()d.cash=d.cash-bt;d.stress=B(100,(d.stress or 0)+15)local bc=aR>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bH,am=120+G(B(aR,4000000)/4),aR>0 and s.term(f,aR)or 14
local ct=n.Cities()[f].country
if a.Odds.hit(ed)then
s.owe(f,aR)bR(br)local J=ac.openCase(f,bc,bH,am,7);if a.Code.grand(f,aR)then J.grand=1 end
aa.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
V.addFame(f,-60)if aR>0 then A.hunt={ct,aR,y()+25+D(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..n.title(n.Cities()[br])..', '..a.dollars(aR)..'.',true)end
a.err=b(false,'The border is behind you. ')..n.title(n.Cities()[br])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
s.owe(f,aR);s.seize()local J=ac.openCase(f,bc,bH,am,3);if a.Code.grand(f,aR)then J.grand=1 end
aa.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
V.addFame(f,-40)a.err=i==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or i==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
end,
[31]=function(b,s,V,A,u,a,n,w,B,H,dj)
return function(f,l)local aB=s.given(f)local ai=w(l>=20 and 1 or 0,H(dj(f,aB+l))-H(dj(f,aB)))
if aB>0 and l<20 then ai=0 end
local ei=s.rank(f,aB)A.g[f]=aB+l
V.addFame(f,ai)if V.mayorCid==f then V.changeApproval(f,B(15,H(ai/2)))end
local Q=s.rank(f)if Q and Q~=ei then
a.log(b(false,'Gratitude'),n.title(n.Cities()[f])..': '..u(Q[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..n.title(n.Cities()[f])..': '..u(Q[2])..'.')end
return ai,Q
end
return ai
end
end,
[32]=function(E,a1,b,aa,s,V,u,N,a,n,G,w,B,H)
return function(f,aI,l)local d=a.person
l=G(l)if l<1 then return false,b(false,'Name the sum.')end
if l>d.cash then return false,b(false,'Not enough money.')end
local W,aA=V.ensureCityGov(f)return E.tx(function()d.cash=d.cash-l
local m
if aI=='town'then
V.treasury[f]=aA+l
if V.mayorCid==f and aa.took>0 then
local P=B(l,aa.took);aa.susp=w(0,aa.susp-H(40*P/aa.took));aa.took=aa.took-P
m=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else m=b(false,'The treasury received ')..a.dollars(l)..'.'end
elseif aI=='poor'then
if a.Power then a.Power.honor=a.Power.honor+B(5,1+G(l/200))end
d.mood=B(100,(d.mood or 60)+B(15,3+G(l/100)));d.stress=w(0,(d.stress or 0)-B(12,2+G(l/100)))local d5=G(l/w(0.2,V.flow(f).wage/60))m=b(false,'Enough for meals: ')..a.num(d5)..b(false,'. The queue is polite, the soup is thick.')
else
local z=s.weeks(f,aI,l)if z>=1 then
local t=V.acts[f]or{};V.acts[f]=t
local k=t[aI]t[aI]={w(k and k[1]or 0,z>=26 and 2 or 1),B(104,(k and k[1]>0 and k[2]or 0)+z)}a1.refresh();N.touch()m=b(false,'It will last, weeks: ')..t[aI][2]..'.'
else m=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[aI]end
end
local ai,Q=s.note(f,l)a.err=m..(ai>0 and b(false,' Fame +')..ai..'.'or'')..(Q and b(false,' You now have: ')..u(Q[2])..'.'or'')a.log(b(false,'Patron'),n.title(n.Cities()[f])..': '..a.dollars(l)..'. '..m)s.sum=0
return true
end)end
end,
[33]=function(b,aa,s,V,u,N,a,n,w,aY,bz)
return function(f,v)
local j=V.flow(f)local dg,aA=V.ensureCityGov(f)local dd,es,aO=V.cityBudgetNumbers(f)local aX=N.revenue(f)local ax=dd-w(0,aX)local bj=j.people+j.firms+j.land
a.header(b(false,'The town\'s money'),n.title(v)..b(false,' · treasury ')..s.short(aA))
local c=78
a.bold(16,c,b(false,'Comes in a week ')..s.short(dd),448,21);c=c+32
bz(c,b(false,'From wages, ')..aY(dg*0.6),s.short(ax*j.people/bj),a.num(j.work)..b(false,' people earn on average ')..a.dollars(j.wage));c=c+50
bz(c,b(false,'From firms, ')..aY(dg*0.25),s.short(ax*j.firms/bj),b(false,'firms ')..a.num(v.firms or 0)..b(false,', they sell for ')..s.short(j.sales));c=c+50
bz(c,b(false,'From land and houses'),s.short(ax*j.land/bj));c=c+28
if aX>0 then bz(c,b(false,'Town buildings'),s.short(aX));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b(false,'Goes out a week ')..s.short(es),448,21);c=c+32
for W,bg in ipairs(aa.LINES)do
a.card(8,c-4,464,38,function()s.mode,s.arg,s.up='line',bg[1],'flow'end)
a.text(18,c+4,u(bg[2]),270,18);a.bold(300,c+4,s.short(aa.cost(f,bg)),130,19,true);a.bold(448,c+2,'›',20,22)c=c+42
end
if aX<0 then bz(c,b(false,'Town buildings'),s.short(-aX));c=c+28 end
if aa.debt>0 and V.mayorCid==f then bz(c,b(false,'The loan'),s.short(aa.debtWk or 0));c=c+28 end
a.bold(16,c+4,b(false,'Result of the week ')..(aO>=0 and'+'or'')..s.short(aO),448,20)end
end,
[34]=function(b,aa,s,V,dF,u,a,n,bP)
return function(f,v)local bg=bP(s.arg)or aa.LINES[1]local as=bg[1]a.header(u(bg[2]),n.title(v)..b(false,' · money ')..aa.level(f,as)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(aa.cost(f,bg)),448,24)local c=124
if aa.cost(f,bg)==0 then c=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),c,444,24)
else for i,q in ipairs(dF[as])do
local l,aP,ah=s.staff(f,as,i)a.card(8,c,464,74)a.bold(18,c+9,u(q[1]),300,20);a.bold(322,c+9,s.short(ah),140,20,true)a.text(18,c+42,l and(a.num(l)..b(false,' people · ')..a.dollars(aP)..b(false,' a week each'))or b(false,'things, not people'),440,18)
c=c+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(V.flow(f).wage)..b(false,' a week. Cut the money and there will be fewer people.'),c+8,444,24)end
end,
[35]=function(b,aa,s,V,a,w,bV,a_)
return function(f,v)
local W,aA=V.ensureCityGov(f)aA=w(0,aA)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(aA))local c=a.wrap(aa.took>0 and b(false,'You have already taken ')..a.dollars(aa.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
c=bV(c,aA)local l=s.sum
local aH=l/w(1,aA)a.bold(16,c+6,l<1 and' 'or aH>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or aH>=0.15 and b(false,'It will be noticed soon')or aH>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,c+38,464,64,l>0 and b(false,'Take ')..a.dollars(l)or b(false,'Enter the sum'),function()if l<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(l)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(f,aa.took+l)..b(false,', and what was stolen is taken back.'),a_(function()local at,F=s.steal(f,l);if at then s.sum=0 end;return at,F end),b(false,'Take'))
end)end
end,
[36]=function(cM,b,s,u,a,bP,w,bV,a_)
return function(f,v)local d=a.person
local Q=s.rank(f)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(d.cash)..(s.given(f)>0 and b(false,' · given so far ')..s.short(s.given(f))or''))
if Q then a.text(16,112,b(false,'The town remembers: ')..u(Q[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local bT={}for i,I in ipairs(cM)do bT[i]=u(I[2])end
a.tabs(bT)local I=cM[a.filter]local c=a.wrap(u(I[3]),210,444,24,2)+8
c=bV(c,w(0,d.cash))local z=s.weeks(f,I[1],s.sum)if bP(I[1])and s.sum>0 then a.text(16,c+2,z>=1 and b(false,'Enough for weeks: ')..z or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,c+30,464,62,s.sum>0 and b(false,'Give ')..a.dollars(s.sum)or b(false,'Enter the sum'),a_(function()return s.give(f,I[1],s.sum)end))end
end,
[37]=function(b,s,a,b6,w,bV)
return function(f,v)local z,d=s.arg,a.person
if not z or z.e then b6();return end
a.header(a.Great.name(z),b(false,'you have ')..a.dollars(d.cash))local c=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(z.c,z.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
c=bV(c,w(0,d.cash))a.btn(8,c+20,464,64,s.sum>0 and b(false,'Give ')..a.dollars(s.sum)or b(false,'Enter the sum'),function()if s.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(z,s.sum)then b6()end
end)end
end,
[38]=function(b,aa,s,u,a,n,dH,R,a_)
return function(f,v)
local d=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(d.cash)..b(false,' · from the treasury ')..s.short(aa.took))local c=78
local S=s.havens(f)if#S==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),c,444,26);return end
s.to=R(s.to or 1,1,#S)a.bold(16,c,b(false,'Where to'),448,20);c=c+30
for i,g in ipairs(S)do
a.card(8,c,464,54,function()s.to=i end)if s.to==i then a.ink(8,c,8,54)end
a.bold(26,c+5,n.title(n.Cities()[g]),430,19);a.text(26,c+29,n.title(n.Countries()[n.Cities()[g].country]),430,16)
c=c+60
end
a.bold(16,c+4,b(false,'How'),448,20);c=c+34
for i,e in ipairs(dH)do
a.card(8,c,464,92,function()s.way=i end)if s.way==i then a.ink(8,c,8,92)end
local bt=s.fare(i,f)a.bold(26,c+6,u(e[1]),430,19)a.wrapAt(u(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(false,'chance ')..s.chance(i)..'% · '..(bt>0 and a.dollars(bt)or b(false,'free')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b(false,'Flee'),function()local br=S[s.to]a.confirm(b(false,'Flee?'),n.title(n.Cities()[br])..'. '..b(false,'Chance ')..s.chance(s.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),a_(function()return s.flee(f,s.way,br)end),b(false,'Flee'))
end)end
end,
[39]=function(s,V,N,a,n,cT,b6)
return function()local f=s.mode=='great'and s.arg and s.arg.c or(s.mode=='flow'or s.mode=='line')and(V.mayorCid>0 and V.mayorCid or N.cid)or n.S(a.hero)if s.mode=='flow'and s.back and s.back[1]=='town_sum'then f=N.cid or f end
local v=f and n.Cities()[f]
if not v or v.ghost or not cT[s.mode or'']or(s.mode=='steal'or s.mode=='flee')and V.mayorCid~=f then a.screen=a.hero and n.S(a.hero)and'place'or'map';return end
cT[s.mode](f,v)if a.screen~='purse'then return end
a.bottom(function()if s.mode=='line'and s.up then s.mode,s.up=s.up,nil else b6()end end)
end
end,
[40]=function(a)
return function(a4)a4=a4 or 1
local function Q(e,l)return a.roll(a4*131+17,870+e,l)end
local m=Q(1,10)local aW=m<=3 and 1 or m<=7 and 2 or 3
local q=Q(2,10)
local bu=q<=2 and 1868+Q(3,50)or q<=8 and 1920+Q(3,75)or 9999
if aW==3 then bu=bu+25 elseif aW==1 then bu=bu-15 end
local d1=not(aW==1 and a.year>=1975)return{harsh=aW,death=a.year<bu,gone=bu,life=d1,top=aW==1 and 21 or aW==2 and 25 or 30,
k=aW==1 and 0.7 or aW==2 and 1 or 1.4,board=aW==1 and 12 or aW==2 and 18 or 25}end
end,
[41]=function(M,b,a,n,al,G,B,H)
return function(f,l)local af=M.law(n.Cities()[f].country)if M.grand(f,l)and af.harsh==3 and af.death then return b(false,'the death penalty')end
local o=M.term(f,l)*af.k*1.25
if af.life and o>af.top*al then return b(false,'prison for life')end
o=B(H(o),af.top*al)if not a.ru then return M.span(o)end
local c=G(o/al+0.5)return c>=1 and c..(c%10==1 and c%100~=11 and' года тюрьмы'or' лет тюрьмы')or G(o/30)..' мес. тюрьмы'end
end,
[42]=function(ac,K,a,n,G,bv,w,B,y,H)
return function(f,bc,bH,am,dT)local i=bv(bc)
if i then am=w(am,i[2])end
local d=a.person
am=H(am*(1+0.25*B(4,K.terms)))if d and(d.probation or 0)>y()then am=am+w(10,G(am/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bc,am)end
local v=n.Cities()[f]local a4=v and v.country or 1
local J=ac.legalCase
if J and J.country==a4 then
if not J.charge:find(bc,1,true)then J.charge=J.charge..', '..a.lower(bc)end
J.fine=J.fine+bH
J.prisonDays=w(J.prisonDays,am)+G(B(J.prisonDays,am)/2)else
J={country=a4,cid=f,charge=bc,dueDay=y()+(dT or 3),fine=bH,prisonDays=am,hasLawyer=false}
ac.legalCase=J
end
if i and i[3]==1 then J.kills=(J.kills or 0)+1 end
if i and i[3]==2 and a.Army and a.Army.war()then J.war=1 end
return J
end
end,
[43]=function(M,ac,K,ae,a,D,bv,y)
return function(d,am,bv,J)ac.prisonDays=am;ac.servedDays=0
d.traits=d.traits or{};d.traits.record=true
ac.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
K.enter(am)K.kind,K.kills,K.crime,K.co,K.day=bv,J.kills,J.charge,J.country,y()K.kill=bv=='death'and y()+90+D(60)or nil
K.app,K.beg=nil,nil
ae.push('law_said',{m=J.charge,s=bv or M.span(am),d=am})
if#ae.q>1 then table.insert(ae.q,1,table.remove(ae.q))end
end
end,
[44]=function(M,b_,b,ac,ao,K,a,al,D,cu,d2,w,B,y,H,aZ)
return function(d,aG)local J=ac.legalCase
local af=M.law(J.country)
if ao.hit((ac.mercy(J)))then
ac.legalCase=nil;ao.xp(6)if a.Purse then a.Purse.clear()end
return aZ(aG,b(false,'The court acquitted you: ')..J.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local o=H(J.prisonDays*af.k*M.soft(J)*(0.75+D(50)/100))local cn=M.capital(J,af)local d_=not d.probation and K.terms==0 and not(d.traits and d.traits.record)if cn and D(100)<=(af.harsh==3 and 60 or 35)*M.soft(J)+((J.kills or 0)>=2 and 20 or 0)then cu(d,b_,'death',J);return aZ(aG,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if af.life and(o>af.top*al or D(100)<=d2(J,af)*M.soft(J))then cu(d,b_,'life',J);return aZ(aG,b(false,'The sentence: prison for life.'))end
o=B(o,af.top*al)if d_ and o<=90 and d.cash<J.fine then
ac.legalCase=nil;d.probation=y()+180
return aZ(aG,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif d.cash>=J.fine and o<=21 or J.hasLawyer and o<=120 and a.roll(J.cid,y(),10)<=ac.countryLaw(J.country).courtIndep then
local l=B(d.cash,o<=21 and J.fine or J.fine+o*4)d.cash=d.cash-l;ac.legalCase=nil
return aZ(aG,b(false,'The court was content with a fine: ')..a.dollars(l)..'.')end
cu(d,w(1,o),nil,J)aZ(aG,b(false,'The sentence: ')..M.span(o)..b(false,' in prison.'))
end
end,
[45]=function(E,M,b,ac,ao,K,a,al,a5,D,w,y,H)
return function(bY)local d=a.person
if K.app then return false,b(false,'The appeal has been heard.')end
if not K.kind and y()-(K.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local aJ=M.appealFee(bY)if d.cash<aJ then return false,b(false,'You need ')..a.dollars(aJ)..'.'end
return E.tx(function()
d.cash=d.cash-aJ;K.app=1
local l=M.appealOdds(bY)if not ao.hit(l)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local af=M.law(K.co)
if K.kind=='death'and af.life then K.kind,K.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif K.kind then a5(H(af.top*al*0.8),b(false,'The higher court set another term: ')..M.span(H(af.top*al*0.8))..'.')
else local o=w(1,H(ac.prisonDays*(0.45+D(30)/100)));a5(o,b(false,'The higher court cut the term. Left: ')..M.span(o)..'.')end
return true
end)end
end,
[46]=function(E,M,b,ac,ao,K,a,al,a5,G,w,y)
return function()if K.beg and y()-K.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(y()-K.beg)..'.'end
return E.tx(function()K.beg=y()if not ao.hit(M.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if K.kind=='death'then K.kind,K.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif K.kind=='life'then a5(15*al,b(false,'A pardon: fifteen years left instead of life.'))
else a5(w(1,G(ac.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
end,
[47]=function(b_,b,ac,K,ae,a,al,a5,D,w,y,H,aZ)
return function(d,aG)if K.kind then ac.prisonDays=b_ end
if K.kill then
if y()>=K.kill-1 and not K.eve and not a.noEvents then K.eve=1;ae.push('law_eve',{})end
if y()>=K.kill and not(ae.q[1]and ae.q[1].k=='law_eve')then
K.kill=nil
if D(100)<=8 then K.kind='life';aZ(aG,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
d.alive=false;d.health=0;d.deathCause='verdict';ac.prisonDays=0
ac.checkDeathBio()return
end
end
if K.served%90==0 and K.served>0 and D(28)==1 and K.kind~='death'then
if K.kind=='life'then a5(20*al,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(K.kills or 0)>0 then a5(w(1,H(ac.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else a5(ac.prisonDays<al and 1 or H(ac.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if aG then aG.stopReason=a.err end
end
end
end,
[48]=function(M,b,K,a,a3,y)
return function()if not a.jailed()then a3();return end
a.header(b(false,'Appeals and petitions'),M.left())local c=a.wrap(b(false,'Sentence: ')..(K.crime or b(false,'a debt'))..'. '..(K.kind=='death'and b(false,'Death.')or K.kind=='life'and b(false,'Prison for life.')or M.span(K.total)..'.'),76,444,25,3)+10
local function a_(bl)return function()local at,F=bl();if not at then a.err=F end end end
a.bold(16,c,b(false,'Appeal'),448,20)local bN=not K.kind and y()-(K.day or-99)>31
c=a.wrap(K.app and b(false,'It has been heard; they do not take a second one.')or bN and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),c+28,444,23)+6
if not K.app and not bN then
a.btn(8,c,464,56,b(false,'An ordinary lawyer · ')..a.dollars(M.appealFee())..' · '..M.appealOdds()..'%',a_(function()return M.appeal()end))
a.btn(8,c+62,464,56,b(false,'A famous one · ')..a.dollars(M.appealFee(true))..' · '..M.appealOdds(true)..'%',a_(function()return M.appeal(true)end));c=c+128
end
a.bold(16,c,b(false,'Ask for a pardon'),448,20)c=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),c+28,444,23)+6
a.btn(8,c,464,56,b(false,'Write a petition · ')..M.begOdds()..'%',a_(M.beg));c=c+70
a.bold(16,c,b(false,'Parole'),448,20)local P=M.board()-K.served
c=a.wrap(K.kind=='death'and b(false,'The board does not hear those sentenced to death.')or P>0 and b(false,'The board will hear you in: ')..M.span(P)..'.'or b(false,'The board is ready to hear you.'),c+28,444,23)+6
if P<=0 then a.btn(8,c,464,56,b(false,'Ask for parole'),a_(K.parole))end
a.bottom(a3)end
end,
[49]=function(M,b,u,a,n,al,a3,w,B,H)
return function()local a4=n.C(a.hero)local af=M.law(a4)a.header(b(false,'The criminal code'),n.title(n.Countries()[a4]or{})or'')
local c=a.wrap((af.harsh==1 and b(false,'The laws are mild. ')or af.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(af.death and b(false,'There is a death penalty: for murder')..(af.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(af.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(af.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..M.span(af.top*al)..'.',74,444,24)+10
local f=n.S(a.hero)or 1
local bB=(a.Civic.meanWeeklyWage(n.Cities()[f])or 40)
local ek={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*al},{{false,'Murder'},15*al},{{false,'Bribes in office'},2*al},{{false,'Illegal business'},300},{{false,'Desertion'},2*al},
{{'Казна: взять '..a.money(bB*52),'Treasury: taking '..a.money(bB*52)},M.theft(f,bB*52)},{{'Казна: взять '..a.money(bB*5200),'Treasury: taking '..a.money(bB*5200)},M.theft(f,bB*5200)},}for W,Q in ipairs(ek)do
a.text(16,c,u(Q[1]),270,18);a.bold(290,c,'~ '..M.span(B(af.top*al,w(1,H(Q[2]*af.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),c+6,444,22)
a.bottom(a3)end
end,
[50]=function(E,M,b,ac,ao,a,y)
return function(J,c)local d=a.person
local t,P,av=M.range(J)a.card(8,c,464,118)a.bold(16,c+8,b(false,'Case: ')..J.charge,444,19)a.text(16,c+36,b(false,'Term: ')..(t>=P and M.span(P)or M.span(t)..' – '..M.span(P))..(P<=30 and b(false,' or a fine of ')..a.dollars(J.fine)or''),444,17)
a.text(16,c+60,av=='death'and b(false,'The death penalty is possible')or av=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local o=J.dueDay-y()
a.text(16,c+86,J.absent and b(false,'convicted in absence, do not go home')or o>0 and b(false,'hearing in ')..o..b(false,' d')or b(false,'the court is waiting'),444,17)c=c+126
if not J.hasLawyer then
local function c1(bY)return function()
local l=M.fee(J,bY)if d.cash<l then a.err=b(false,'You need ')..a.dollars(l)..'.';return end
E.tx(function()d.cash=d.cash-l;J.hasLawyer=true;J.star=bY and 1 or nil end)end end
a.btn(8,c,228,58,b(false,'Lawyer · ')..a.money(M.fee(J)),c1());a.btn(244,c,228,58,b(false,'Famous · ')..a.money(M.fee(J,true)),c1(true))
else a.text(16,c+16,J.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
c=c+64
if ac.defend and not J.speech then a.btn(8,c,464,58,b(false,'Prepare your own speech · 2 h'),ac.defend);c=c+66 end
local d4,ea=ac.mercy(J);a.text(16,c,b(false,'Acquittal: ')..d4..b(false,' of 100 · ')..ao.why(ea,2),448,15)return c+24
end
end,
[51]=function(a1,dt,b,h,aS,ae,u,a,n,aT,dM,cy,a8,ev)
return function(z)z.e=a.year;dM(z)if z.me>=25 then z.nm=a.person.name;cy(z.c,25);ev(a.person,20,-15);if aS then aS.add(b(false,'Completed: ')..u(aT[z.k][1])..', '..a8(z.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),h.name(z)..', '..a8(z.c)..b(false,': open. Now there is ')..u(aT[z.k][3])..'.')dt.news=h.name(z)..': '..a8(z.c);a.layerKey=nil;a1.refresh()if n.S(a.hero)==z.c then ae.push('gw_open',{n=u(aT[z.k][1]),c=z.c})end
end
end,
[52]=function(E,an,b,ae,u,a,n,aT,aE,D,y,cH,a8)
return function(z)local d=a.person
if n.S(a.hero)~=z.c then a.err=b(false,'The site is in ')..a8(z.c)..'.';return false end
if z.day==y()then a.err=b(false,'You have worked your shift.');return false end
if d.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not aE.spend(300)then return false end
return E.tx(function()z.day=y();d.energy=d.energy-26;local aP=6+n.Cities()[z.c].class;d.cash=d.cash+aP;z.me=z.me+1;an.gainCraft(d,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(aP)..'. '..u(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[D(3)])
cH(z,1.5);if D(5)==1 then ae.push('gw_'..({'find','risk','song'})[D(3)],{c=z.c,n=u(aT[z.k][1])})end
return true
end)end
end,
[53]=function(E,X,b,h,a,cy,cH)
return function(f,i)local d=a.person
local cB=a.Politics and a.Politics.mayorCid==f
if#X.list>0 then for W,z in ipairs(X.list)do if z.c==f and not z.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not cB and a.Politics and a.Politics.getFame(f)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if d.cash<h.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(h.COST)..'.';return false end
return E.tx(function()d.cash=d.cash-h.COST;local z=h.start(f,i,true);z.me=15;cH(z,12);cy(f,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
end,
[54]=function(X,b,h,dB,u,a,n,aT,G,B,by,y,ef,a8)
return function()
local f,d=n.S(a.hero),a.person
if f and n.Cities()[f].ghost then f=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for i,z in ipairs({'dam','light','crane','mast','star','stat','park'})do h.sign(z,42+(i-1)*66,122,ef)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if h.sel and X.list[h.sel]then
local z=X.list[h.sel]a.bold(16,212,h.name(z),448,22);a.text(16,242,a8(z.c)..(z.e and b(false,' · opened in ')..z.e or b(false,' · begun in ')..z.y),448,18)
a.bar(272,b(false,'Ready'),z.e and 100 or B(99,G(z.p/by(z)*100)),100)local c=a.wrap(b(false,'Gives: ')..u(aT[z.k][3])..b(false,'. The whole work: ')..a.Purse.short(h.total(z.c,z.k))..b(false,'. Your part: ')..z.me..(z.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not z.e then
a.btn(8,c,464,60,b(false,'Work a shift · 5 h'),function()h.work(z)end)a.btn(8,c+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',z)end)end
a.btn(8,c+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=z.h,z.h,nil;a.screen='map'end)
a.bottom(function()h.sel=nil end);return
end
if a.filter==1 then
if#X.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local t,P=a.pager(620,#X.list,6)for i=t,P do local z=X.list[#X.list+1-i];local c=208+(i-t)*67
a.card(8,c,464,61,function()h.sel=#X.list+1-i end)a.bold(20,c+7,h.name(z),440,19);a.text(20,c+34,a8(z.c)..' · '..(z.e and b(false,'since ')..z.e or b(false,'ready: ')..B(99,G(z.p/by(z)*100))..'%'),440,17)end
elseif not f then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local c=a.wrap(a8(f)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
h.c=h.c and h.c.d==y()and h.c.i==f and h.c.n==#X.list and h.c or(function()local aM={};for W,i in ipairs(dB)do if h.fits(f,i)then aM[#aM+1]=i end end;return{d=y(),i=f,n=#X.list,l=aM}end)()for W,i in ipairs(h.c.l)do if c<650 then a.btn(8,c,464,44,u(aT[i][1]),function()
a.confirm(u(aT[i][1])..'?',b(false,'The town gets: ')..u(aT[i][3])..b(false,'. The whole work costs ')..a.Purse.short(h.total(f,i))..b(false,'. You pay for the drawings ')..a.dollars(h.COST)..'.',function()if h.propose(f,i)then h.sel=#X.list end end,b(false,'Propose'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[55]=function(b,a,n,D)
return function()local aM,bF,bX,aq={},nil,nil,0
for i,v in ipairs(n.Cities())do if not v.ghost then aM[#aM+1]=i;aq=aq+v.pop;if not bF or v.pop>n.Cities()[bF].pop then bF=i end;if not bX or v.pop<n.Cities()[bX].pop then bX=i end end end
local function cF(i)return n.title(n.Cities()[i])end
local e=D(6)if e==1 then return b(false,'The largest place on the map: ')..cF(bF)..', '..a.num(n.Cities()[bF].pop)..b(false,' people.')end
if e==2 then return cF(bX)..b(false,': only ')..a.num(n.Cities()[bX].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if e==3 then local l=n.country(a.hero);local g=0;for W,i in ipairs(l.ids)do if a.Prison.has(i)then g=g+1 end end;return b(false,'Prisons in your country: ')..g..b(false,'. Other towns send their convicts there.')end
if e==4 then return b(false,'This whole world holds ')..a.num(aq)..b(false,' people. You are one of them.')end
local t=aM[D(#aM)];local v=n.Cities()[t]if e==5 and v.now>0 then return cF(t)..b(false,' is known for this: ')..a.lower(n.product(v,1))..'.'end
local l=0;for W in pairs(a.Doom.hits())do l=l+1 end
return l>0 and b(false,'Towns that lived through a great disaster in your time: ')..l..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
end,
[56]=function(E,an,b,h,A,a,D,G,B)
return function(r,d7)local t,d,bf=A.a[r],a.person,h.fee()if not bf then a.err=b(false,'No broker can be reached from here.');return false end
local db=t.p*(1+bf/1000)local k=A.own[r]or{n=0,b=0}local l=B(G(B(d7,d.cash)*100/db),G(800000/t.p)-k.n)
if l<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return E.tx(function()local g=B(d.cash,math.ceil(l*db/100));d.cash=d.cash-g;k.n=k.n+l;k.b=k.b+g;A.own[r]=k
a.err=b(false,'Bought: ')..l..b(false,' for ')..a.dollars(g)..'.';an.gainCraft(d,11,D(4)==1 and 1 or 0);return true
end)end
end,
[57]=function(E,b,h,A,a,G,w,H)
return function(r,aH)local t,d,k,bf=A.a[r],a.person,A.own[r],h.fee()if not bf or not k or k.n<1 then a.err=b(false,'Cannot sell now.');return false end
return E.tx(function()local l=aH and w(1,G(k.n*aH))or k.n;local ax=G(l*t.p*(1-bf/1000)/100);local bj=H(k.b*l/k.n)d.cash=d.cash+ax;k.n=k.n-l;k.b=k.b-bj;if k.n<1 then A.own[r]=nil end
a.err=b(false,'Sold for ')..a.dollars(ax)..(ax>=bj and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(ax-bj))..'.';return true
end)end
end,
[58]=function(b,y)
return function(t)if not t.s or y()-t.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if t.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return t.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or t.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
end,
[59]=function(E,b,h,A,a,H)
return function(j,ca)local z=h.worth(j)if j.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if z<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(z)..'.';return false end
local e=A.ipo[j.id]or{s=0,m=60}if e.s+ca>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return E.tx(function()local ax=H(z*ca/100*0.92);a.person.cash=a.person.cash+ax;e.s=e.s+ca;A.ipo[j.id]=e
a.err=b(false,'The issue is sold. You get ')..a.dollars(ax)..'.'a.log(b(false,'Exchange'),j.name..b(false,': shares sold ')..e.s..'%.');if a.Past and e.s==ca then a.Past.add(j.name..b(false,' went public.'),true)end;return true
end)end
end,
[60]=function(b,h,A,a,n,cj,co,cp,G,y,aY)
return function(r)local t,d,bf,k=A.a[r],a.person,h.fee(),A.own[r]a.header(h.name(t),cj(t))a.bold(16,82,co(t.p),200,28);a.text(230,90,b(false,'in a month ')..aY(t),230,18)a.box(14,124,452,130);cp(t,20,132,440,114)a.text(16,264,k and(b(false,'You hold ')..k.n..b(false,' worth ')..a.dollars(G(k.n*t.p/100))..b(false,', paid ')..a.dollars(k.b))or b(false,'You hold none'),448,18)
a.text(16,290,bf and b(false,'Broker\'s fee ')..bf/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local c=318
if t.k=='co'then c=a.wrap(h.seen(t),c,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()h.look(r)end)if t.x and t.r==0 and t.s and y()-t.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()h.expose(r)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local g=n.cityHex(t.c);a.center,a.sel,a.layerKey=g,g,nil;a.screen='map'end)end
end
for i,F in ipairs({25,100,500})do a.btn(8+(i-1)*156,470,152,54,b(false,'For ')..a.dollars(F),function()h.buy(r,F)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(d.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()h.buy(r,d.cash)end,b(false,'Buy'))end)
if k then a.btn(8,590,228,54,b(false,'Sell half'),function()h.sell(r,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()h.sell(r)end)end
a.bottom(function()A.i=nil end)end
end,
[61]=function(b,h,A,a,cj,co,cp,dS,dX,G,y,aY,H)
return function()dX()if A.i and A.a[A.i]then return dS(A.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local ah=0;for r,k in pairs(A.own)do if A.a[r]then ah=ah+G(k.n*A.a[r].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(ah),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local t,P=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for i=t,P do local j=a.Biz.firms[i];local e=A.ipo[j.id]a.card(8,c,464,130);a.bold(20,c+8,j.name,440,19)a.text(20,c+36,b(false,'The firm is worth ')..a.dollars(h.worth(j))..(e and b(false,' · sold ')..e.s..b(false,'% · mood ')..e.m or''),440,17)
for L,m in ipairs({10,25,40})do a.btn(16+(L-1)*112,c+70,106,50,m..'%',function()a.confirm(b(false,'Sell shares: ')..m..'%?',b(false,'You get ')..a.dollars(H(h.worth(j)*m/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()h.issue(j,m)end,b(false,'Issue'))end)end
if e then a.btn(352,c+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(H(h.worth(j)*e.s/100*1.1))..'.',function()h.buyback(j)end,b(false,'Buy'))end)end
c=c+138 end
a.bottom(a.back);return
end
local S={}for r,t in ipairs(A.a)do if a.filter==1 or A.own[r]then S[#S+1]=r end end
if#S==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local t,P=a.pager(628,#S,6)
for i=t,P do local r=S[i];local e=A.a[r];local c=200+(i-t)*66
a.card(8,c,464,61,function()A.i=r end)a.bold(18,c+7,h.name(e),250,18);a.text(18,c+34,A.own[r]and b(false,'you hold ')..A.own[r].n..' · '..a.dollars(G(A.own[r].n*e.p/100))or cj(e),262,15)
cp(e,286,c+10,76,40);a.bold(374,c+8,co(e.p),94,17);a.text(374,c+34,aY(e),90,16)end
if A.news and y()-A.news.d<14 then a.text(16,602,A.news.s,448,16)end
a.bottom(a.back)end
end,
[62]=function(dp,a1,b,h,cg,N,a,n,R,bG,B,eu)
return function(f,k,C,l)local v,q,e=n.Cities()[f],nil,k.q or 8
l=l or bG(k.g);q=a1.econState(v).id
local a9,dl,ap=78,2,nil
local function O(o,el,dU)a9=a9+o;if-o>dl then dl,ap=-o,b(el,dU)end end
O(h.level(k,C)[3],'цена отпугивает','the price scares people')if e>=8 then O(B(8,(e-7)*3))else O((e-8)*6,'здание ветшает','the building is run down')end
if q=='boom'then O(C==1 and 5 or 9)elseif q=='decline'then O(({-6,-15,-24,-12,-19,-14,-22})[C],'в городе спад','the town is in decline')end
local da=eu(f,C)-(v.class or 1)*dp[C]if da>0 then O(-B(45,da*(C==1 and 2 or 5)),'столько городу не нужно','more than the town needs')end
local r=h.where(f,k);local bU=r and N.address(f,r)or 1
if C==1 then O(6)elseif C~=6 then O(bU>=1.2 and 4 or bU>1 and 0 or-9,'место глухое','an out-of-the-way place')end
if C==7 then O(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'не сезон','out of season')end
if(l[6]or 0)>0 and(C==1 or C==7)then O(-14,'внизу гремят станки','machines rattle below')end
if k.add then O(-8,'наверху стройка','building work above')end
if C~=1 and not k.mg and k.k~='home'and(h.needsMan(k)or n.S(a.hero)~=f)then O(-24,'некому вести дела','nobody runs the place')end
if k.mg then O(cg[k.mg.t][3])end
return R(a9,5,100),ap
end
end,
[63]=function(b,dz,h,a,R,bG,G,w,B,H)
return function(f,k,d)local l,ag,aq,ah=bG(k.g),k.z or{},0,0
for C=1,7 do
if l[C]then
local a9,bh=h.fill(f,k,C,l),ag[C]or(k.z and 10)or k.oc or 70
local o=a9-bh
ag[C]=R(bh+(o>0 and B(o,w(2,G(o/6)))or w(o,-w(2,G(-o/5)))),0,100)aq=aq+l[C];ah=ah+ag[C]*l[C]else ag[C]=nil end
end
k.z=ag;k.oc=aq>0 and H(ah/aq)or 0
if a.Scene.dice(40)==1 then k.q=w(1,(k.q or 8)-1);if k.q==4 then a.log(b(false,'House'),h.name(k)..b(false,': the roof leaks, the tenants grumble. It needs repair.'))end end
local F=k.mg
if not F then return end
if F.t>=2 and(k.q or 8)<=7 then local g=h.fixCost(f,k);if d.cash>=g*2 then d.cash=d.cash-g;k.q=10;a.log(b(false,'House'),h.name(k)..b(false,': the manager had the roof mended and sent the bill, ')..a.dollars(g)..'.')end end
if F.t==1 and a.Scene.dice(45)==1 then local g=w(5,H(w(0,h.income(f,k))*2));d.cash=d.cash-B(w(0,d.cash),g);a.log(b(false,'House'),h.name(k)..b(false,': the till is short of ')..a.dollars(g)..b(false,'. The watchman says it was mice.'))end
if F.t==3 and G((a.elapsed or 0)/7)%4==0 then
k.pr=k.pr or{}for C=1,7 do if l[C]then
local bs,av=0,-1
for i=-1,1 do k.pr[C]=i;local T=dz[i][2]*h.fill(f,k,C,l);if T>av then bs,av=i,T end end
k.pr[C]=bs
end end
end
end
end,
[64]=function(E,b,h,ch,N,a,H)
return function(f,r,j,i,C,aq)local I,k=h.grid(f,r)if not I or not I[j]then return false end
if not h.fit(f,C)then a.err=b(false,'The town is too small for it.');return false end
if C==6 and j>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local l,cC=0,0
for e,Q in ipairs(I)do for L,p in ipairs(Q)do local c2=e==j and(aq or L==i);if c2 and math.abs(p)~=C then l=l+1 end;if p==ch and not c2 then cC=cC+1 end end end
if l==0 then return false end
if k.k=='home'and cC==0 then a.err=b(false,'Keep one room: you live here.');return false end
local aJ=l*h.fitCost(f,C,k)if a.person.cash<aJ then a.err=b(false,'You need ')..a.dollars(aJ)..'.';return false end
return E.tx(function()a.person.cash=a.person.cash-aJ
for L=1,3 do if aq or L==i then if math.abs(I[j][L])~=C then I[j][L]=-C end end end
k.c=(k.c or 0)+H(aJ/2);N.touch();return true
end)end
end,
[65]=function(ch,a,cL)
return function(p,c,z,x,C,ex)a.box(p,c,z,x)local t=math.abs(C)if C<0 then for e=1,5 do a.line(p+e*22,c+x,p+e*22+18,c)end;a.cut(p+6,c+x/2-13,z-12,26)elseif t==1 or t==7 or t==ch then for e=0,2 do a.box(p+16+e*42,c+6,22,15);a.line(p+27+e*42,c+6,p+27+e*42,c+21)end
elseif t==5 then a.box(p+8,c+5,z-16,16);for e=1,7 do a.line(p+8+e*16,c+5,p+8+e*16,c+21)end
elseif t==6 then for e=0,3 do a.line(p+10+e*32,c+21,p+10+e*32,c+6);a.line(p+10+e*32,c+6,p+42+e*32,c+21)end
elseif t<8 then for e=0,7 do if e%2==0 then a.ink(p+8+e*16,c+5,16,8)else a.box(p+8+e*16,c+5,17,8)end end;a.line(p+8,c+21,p+z-8,c+21)end
a.text(p+3,c+x-25,cL(t),z-6,16,true)end
end,
[66]=function(b,h,u,dG,a,n,dQ,G,B)
return function()local f,r=h.at and h.at[1],h.at and h.at[2]local I,k=nil,nil
if f then I,k=h.grid(f,r)end
if not I then a.screen='town';return end
h.f=B(h.f or 1,#I)a.header(k.k=='home'and b(false,'Your house by floors')or k.k=='rent'and b(false,'Tenement')or h.name(k),n.title(n.Cities()[f])..b(false,' · a week ')..a.dollars(h.income(f,k)))
local x=58;local av=96+(5-#I)*x/2
a.ink(16,av-8,448,5)for j=#I,1,-1 do local c=av+(#I-j)*x
for i=1,3 do local p=20+(i-1)*147
dQ(p,c,146,x,I[j][i],j==1)if h.f==j and(h.all or h.k==i)then a.box(p+2,c+2,142,x-4);a.box(p+3,c+3,140,x-6)end
a.hit(p,c,146,x,function()if h.f==j and h.k==i then h.all=not h.all end;h.f,h.k=j,i end,b(false,'Floor ')..j)
end
end
a.ink(6,av+#I*x,468,4)a.text(16,398,(h.all and b(false,'Floor ')..h.f or b(false,'Floor ')..h.f..b(false,', room ')..h.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for C=1,8 do local p,c=8+(C-1)%2*236,424+G((C-1)/2)*50
a.btn(p,c,228,45,u(dG[C][1])..' · '..a.dollars(h.fitCost(f,C,k)*(h.all and 3 or 1)),function()h.set(f,r,h.f,h.k,C,h.all)end)end
local t=k.add
a.btn(8,628,228,50,t and t.ct and b(false,'Floor: ')..t.w..b(false,' wk')or t and b(false,'Floor: find builders')or#I>=h.maxFloors(f)and b(false,'No higher here')or b(false,'Floor · about ')..a.dollars(h.floorCost(f,I,k)),function()h.addFloor(f,r)end)
a.btn(244,628,228,50,b(false,'Income and tenants'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[67]=function(E,a1,b,h,u,N,a,n,bG,w,B,H,cL)
return function()local f,r=h.at and h.at[1],h.at and h.at[2]local I,k=nil,nil
if f then I,k=h.grid(f,r)end
if not I then a.screen='town';return end
local v,l,e=n.Cities()[f],bG(I),k.q or 8
local d0,aP=h.keep(f,k,l)a.header(h.name(k),b(false,'a week ')..a.dollars(h.income(f,k))..b(false,', costs are taken off'))local c,cx=70,0;for C=1,7 do if l[C]then cx=cx+1 end end
local cK=cx<=5
for C=1,7 do if l[C]then
local bh,c7=h.busy(k,C),h.level(k,C)local a9,ap=h.fill(f,k,C,l)local x,dW=cK and 78 or 56,h.figure(C,l[C],bh)local bR=a9>bh+1 and b(false,'rising')or a9<bh-1 and b(false,'falling')or nil
ap=ap and a9<80 and ap or nil
a.card(8,c,464,x)a.bold(18,c+4,cL(C)..' · '..a.dollars(H(h.take1(f,k,C,c7[2]*bh/100,l))),318,18)
a.text(18,c+29,b(false,'taken ')..bh..'% · '..dW..(not cK and ap and' · '..ap or''),318,16)if cK then a.text(18,c+51,(bR and(bR..(ap and', 'or''))or'')..(ap or not bR and b(false,'all is well')or''),318,16)end
a.btn(342,c+5,124,46,b(false,'price ')..u(c7[1]),function()E.tx(function()
local i=k.pr and k.pr[C]or k.rl or 0;k.pr=k.pr or{};if k.rl then for p=1,7 do k.pr[p]=k.pr[p]or k.rl end;k.rl=nil end
k.pr[C]=i==1 and-1 or i+1;return true end)end)c=c+x+4
end end
if c==70 then c=a.wrap(b(false,'All the rooms are empty so far. Decide what they will be on the plan of the floors.'),80,444,24)+8 end
local bU,q=H((N.address(f,r)-1)*100),a1.econState(v).id
c=a.wrap(b(false,'Heating, janitor, tax: ')..a.dollars(d0)..(aP>0 and b(false,', manager: ')..a.dollars(aP)or'')..b(false,'. Empty rooms cost it too. ')..(bU>0 and b(false,'The centre gives +')..bU..'%'or b(false,'The place is on the outskirts'))..b(false,', the town: ')..(q=='boom'and b(false,'boom')or q=='decline'and b(false,'decline')or b(false,'ordinary times'))..'.',c+2,448,20,3)+6
c=B(w(c,500),566)local F=k.mg
a.btn(8,c,228,52,F and F.n or h.needsMan(k)and b(false,'A manager is needed')or b(false,'Hire a manager'),function()a.screen='letsman'end)a.btn(244,c,228,52,b(false,'Walls ')..e..'/10'..(e<10 and b(false,' · repair ')..a.dollars(h.fixCost(f,k))or''),function()h.fix(f,r)end)
if k.k~='home'then
local T=h.value(f,r)a.text(16,c+58,b(false,'Put in ')..a.dollars(k.c or 0)..b(false,'. Full and sound sells for more than empty.'),448,16)if not k.add and c+80+46<=694 then a.btn(8,c+80,464,46,b(false,'Sell · ')..a.dollars(T),function()N.askSell(f,r)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[68]=function(b,h,cg,u,a)
return function()local f,r=h.at and h.at[1],h.at and h.at[2]local I,k=nil,nil
if f then I,k=h.grid(f,r)end
if not I then a.screen='town';return end
a.header(b(false,'Manager'),h.name(k))local c=a.wrap(b(false,'Nobody manages more than three rooms of trade alone, and not even one from another town. Flats look after themselves.'),74,444,23)+8
for v,o in ipairs(cg)do
a.card(8,c,464,122)a.bold(18,c+6,h.man(f,r,v),310,20)a.text(18,c+33,u(o[1])..' · '..a.dollars(h.manPay(f,v))..b(false,' a week'),310,17)a.wrap(u(o[4]),c+60,440,21,2)if k.mg and k.mg.t==v then a.text(340,c+16,b(false,'works here'),124,18,true)
else a.btn(340,c+6,124,46,b(false,'Hire'),function()h.hire(f,r,v);a.screen='lets'end)end
c=c+128
end
if k.mg then a.btn(8,c+4,464,54,b(false,'Dismiss'),function()h.hire(f,r,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[69]=function(dy,b,dA,h,u,N,a)
return function()local f,r=h.at and h.at[1],h.at and h.at[2]local k=f and N.own[f]and N.own[f][r]if not k or k.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for e,o in ipairs(dA)do local cW=o[1]:sub(1,2)~='g:'or h.fit(f,dy[o[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,u(o[2])..(cW and b(false,' · about ')..a.dollars(a.Works.usual(f,a.Works.plan(f,r,'build',o[1],'me')))or b(false,' · small town')),function()
if not cW then a.err=b(false,'The town is too small for it.');return end
local at,F=N.canBuild(f,r,o[1]);if at then a.Works.tender(a.Works.plan(f,r,'build',o[1],'me'))else a.err=F end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()h.want={f,r};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[70]=function(a1,N,dL,G,y,de)
return function(f)local Z,bA,au={},{},N.plan(f)for i,x in ipairs(dL(f))do
local m=de(f*7+x.tp,953+G(y()/28),au.n)for L=0,au.n-1 do local r=(m+L*5-1)%au.n+1;if not bA[r]and au[r].t=='house'and not(N.own[f]or{})[r]then bA[r]=x;x.at=r;break end end
end
for r=1,au.n do local k=au[r];if k.t=='obj'and a1.private(k.k)and de(f*19+r,954+G(y()/56),5)==1 then bA[r]=true;Z[#Z+1]=r end end
return bA,Z
end
end,
[71]=function(h,N,a,n,w,H)
return function(e)local k,f,r=e.o,e.cid,e.i
local x=h.notice(f)[r]if type(x)=='table'then return x.price end
if k.t=='obj'then return a.Power.buyPrice(f,r)end
local l=N.landPrice(f,r)
if l then return w(10,H(l*(k.t=='house'and 1.6 or 1)))end
local bw=a.Items.homePrice(n.Cities()[f])or 400
return w(10,H(N.land(f,r)+bw*(k.t=='bank'and 3 or k.t=='club'and 1.6 or k.t=='church'and 1.4 or k.t=='own'and(k.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[72]=function(b,h,a,y)
return function(e)if(e.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..e.gone..'.';return true end
if(e.s.no or 0)>y()then a.err=b(false,'The door is closed. Try again in days: ')..e.s.no-y()..'.';return true end
if e.never then h.line=e.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
end,
[73]=function(E,b,h,a,aE,dK,bM,bp,a6)
return function(e,l)if a6(e)then return false end
if a.person.cash<l then a.err=b(false,'You do not have that much.');return false end
if not aE.spend(20)then return false end
return E.tx(function()local by=h.least(e);local Q=l/by
if Q>=1 then
dK(e,l);a.Odds.xp(8);h.line=Q>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or e.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(l)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(l)..b(false,'."')
return true
end
e.deal.t=(e.deal.t or 0)+1;bM(e)local b7=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if Q<0.4 then b7=b7-1;e.deal.t=e.deal.t+1 end
h.line=Q<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or Q<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if b7<=0 then e.deal.t=0;bp(e,10);h.line=h.line..b(false,' The talk is over for ten days.')else h.line=h.line..b(false,' You may name another sum, times: ')..b7..'.'end
return true
end)end
end,
[74]=function(E,b,h,a,aE,D,bM,B,y,bp,a6)
return function(e)if a6(e)then return false end
if e.deal.day==y()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(e.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not aE.spend(60)then return false end
return E.tx(function()e.deal.day=y();bM(e)if a.Odds.hit(h.coaxOdds(e))then e.deal.m=B(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);h.line=e.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else h.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[e.tm];if D(4)==1 then bp(e,5)end end
return true
end)end
end,
[75]=function(E,b,h,bE,a,aE,b5,cr,bM,B,bp,a6)
return function(e,bn)local aQ=a.Street.get()if a6(e)then return false end
if bn==2 and#aQ.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(e.deal.f or 0)>=bn then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not aE.spend(60)then return false end
return E.tx(function()cr(e,bn*6+(e.town and 10 or 0));bE.bond(e,-40)
if a.Odds.hit((h.pressOdds(e,bn)))then e.deal.a=nil;e.deal.f=bn;bM(e);a.Odds.xp(5);aQ.rep=B(100,aQ.rep+1);a.Politics.addFame(e.cid,-2)h.line=bn==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bp(e,30);local b4=b5(e,b(false,'Threats and extortion'),60,12+bn*6,26+(e.town and 15 or 0))h.line=a.Odds.fame(e.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or e.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if b4 then h.line=h.line..b(false,' There will be a trial.')end end
return true
end)end
end,
[76]=function(E,ba,b,h,A,a,aE,R,b5,D,cr,w,B,y,bp,a6)
return function(e,aI)local aQ,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a6(e)and false end
if d.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not aE.spend(180)then return false end
return E.tx(function()d.energy=d.energy-26;cr(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=w(4,d.health-30);h.line=b(false,'The house was awake. You left through the window, and not an open one.');bp(e,60);b5(e,b(false,'Attempted murder'),120,50,45);return true end
aQ.kills=aQ.kills+1;aQ.rep=B(100,aQ.rep+8);aQ.ghost=y()+8+D(20)d.stress=R(d.stress+35,0,100);d.mood=R((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;h.bury(e.name)for i=#ba.contacts,1,-1 do if ba.contacts[i].name==e.name and ba.contacts[i].cid==e.cid then table.remove(ba.contacts,i)end end
local b4=b5(e,b(false,'Murder'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,b4 and-35 or-8)if aI=='j'then local L=A.j[e.cid]or{};A.j[e.cid]={g=(L.g or 0)+1,r=-30,v=y()+7}elseif e.town then a.Power.unseat(e.cid);A.v[e.cid]=y()+7;for i in pairs(A.o)do if i:find('^'..e.cid..':t')or i==e.key then A.o[i]=nil end end
else A.o[e.key]={g=(e.s.g or 0)+1,v=y()+7}end
if a.Past then a.Past.add(e.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..e.name..'.')
h.line=(aI=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or e.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(b4 and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
end,
[77]=function(E,b,h,A,N,a)
return function(e,b9)local d,l,f=a.person,h.price(e),e.cid
if d.cash<l then a.err=b(false,'You are short of ')..a.dollars(l-d.cash)..'.';return false end
return E.tx(function()local at
if b9 then at=a.Biz.acquireExisting(f,e.o.k,e.o.u,l)else d.cash=d.cash-l;at=a.Power.take(f,e.i,l)end
if not at then return false end
if e.town then local W,cc=a.Politics.ensureCityGov(f);a.Politics.treasury[f]=(cc or 0)+l;if e.o.t~='free'and e.o.t~='own'and not N.LAND[e.o.t]then a.Politics.addFame(f,-6)end end
A.o[e.dealKey]=nil;a.Town.touch();N.settle(f)
a.log(b(false,'Purchase'),e.name..b(false,': sold to you for ')..a.dollars(l)..'.');a.screen='town';return true
end)end
end,
[78]=function(dv,b,h,bE,u,N,a,cm,cq,G,bJ,bK,cv,w,B,a6)
return function()local e=cq();if not e then return end
local aI=N.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aI,e.role)a.wrap(h.line or(e.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bJ(e,e.role..' · '..aI,e.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or u(dv[e.tm]))
local cR,bd=h.ad(e),e.deal.a
a.bold(16,340,bd and b(false,'Agreed: will sell to you for ')..a.dollars(bd)or cR and b(false,'Advertised for sale: ')..a.dollars(h.price(e))or e.deal.f and b(false,'Frightened, waits for your price')or(e.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(false,': persuading ')..h.coaxOdds(e)..b(false,' of 100, a threat ')..h.pressOdds(e,1),448,16)local b9=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local S={}local function O(t,P,bl)S[#S+1]={b(t,P),bl}end
if bd or cR then
if b9 then O('Купить и вести дело','Buy and run it',function()h.buy(e,b9)end);O('Купить только стены','Buy the walls only',function()h.buy(e)end)else O('Купить за эту цену','Buy at this price',function()h.buy(e)end)end
end
if not bd then O('Назвать свою цену','Name your price',function()h.sum,h.line=h.sum or w(5,G(B(a.person.cash,(a.Odds.guess(h.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bd then O('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()h.coax(e)end)end
O('Просто поговорить','Just talk',function()bE.openTalk(e)end)if e.town and not bd then O('Дать взятку мэру','Bribe the mayor',function()if not a6(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bd and#S<7 then O('Угрожать, чтобы продал','Threaten: sell it to me',function()h.press(e,1)end)end
if not bd and#S<7 then O('Прислать банду','Send the gang',function()h.press(e,2)end)end
a.wrap(bK(e),362,444,17,1)S[#S+1]={b(false,'Kill...'),cv(e)}
cm(S)a.bottom(function()a.screen='town'end)end
end,
[79]=function(b,h,N,a,R,cq,G,bJ,bK,w)
return function()local e=cq();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bJ(e,b(false,'Buying: ')..N.nameOf(e.cid,e.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(bK(e),332,444,22,2)h.sum=R(h.sum or 50,1,w(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(h.sum),448,30,true)local i=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for L=0,2 do local l=i*10^L//1
l=G(l)a.btn(8+L*156,452,152,56,'+'..l,function()h.sum=h.sum+l end)
a.btn(8+L*156,512,152,56,'-'..l,function()h.sum=w(1,h.sum-l)end)end
a.text(16,574,b(false,'You have ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(h.sum)..b(false,' for this place'),function()if h.bid(e,h.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[80]=function(b,h,u,N,a,n)
return function()local f=n.S(a.hero);local v=f and n.Cities()[f]if not v or v.ghost then a.screen='map';return end
a.header(b(false,'Notices'),n.title(v)..b(false,' · the plan shows the same'))
local S,au={},N.plan(f)local bA,dO=h.notice(f)for r,x in pairs(bA)do if x~=true then S[#S+1]={r,u(x.h[1]),a.dollars(x.price)}end end
for W,r in ipairs(dO)do local e=h.of(f,r);S[#S+1]={r,N.nameOf(f,r),e and a.dollars(h.price(e))or''}end
for r=1,au.n do if au[r].t=='free'then local e=h.of(f,r);S[#S+1]={r,b(false,'A plot to build on'),a.dollars(e and h.price(e)or N.landPrice(f,r)or 0)}end end
table.sort(S,function(t,P)return t[1]<P[1]end)if#S==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local t,P=a.pager(628,#S,9)for i=t,P do local q=S[i];local c=76+(i-t)*60
a.card(8,c,464,55,function()N.show(f,q[1])end);a.bold(20,c+7,q[2],330,18);a.text(20,c+31,b(false,'district ')..a.Ward.name(f,a.Ward.of(q[1])),300,15);a.bold(356,c+16,q[3],106,19)end
a.bottom(a.back)end
end,
[81]=function(dq,b,dD,A,u,a,n,R,D,B,y)
return function(f,L,bI)local d=a.person
local m=u((bI and dD or dq)[D(4)]):gsub('{n}',d.name)a.Politics.addFame(f,bI and 4 or-4)if not bI then
if a.Politics.mayorCid==f then a.Politics.changeApproval(f,-3)end
if a.Street.get().rep>=20 then local x=a.Street.get().heat;local aM=n.Cities()[f].country;x[aM]=B(100,(x[aM]or 0)+8)end
end
for W,x in ipairs(a.Serv.list())do if x.c==f then x.r=R(x.r+(bI and 4 or-4),5,100)end end
a.log(b(false,'The paper'),m..(bI and b(false,'. Fame +4.')or b(false,'. Fame -4.')))A.last={d=y(),s=m}return m
end
end,
[82]=function(E,b,h,A,bE,a,n,aE,ck,cm,D,bJ,cv,w,B,y)
return function()
local f,d=n.S(a.hero),a.person;local e=f and h.reporter(f)if not e then a.screen=f and'place'or'map';return end
local L=e.j
local function en()A.j[f]=L end
bJ(e,b(false,'journalist of the town paper'),L.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or L.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(L.hush or 0)>y()and b(false,'Silent: writes nothing about you.')or(L.paid or 0)>y()and b(false,'Bought: writes good things.')or L.r>=25 and b(false,'Writes of you warmly.')or L.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function Y(cD,bl)return function()if L.day==y()then a.err=b(false,'Enough talk for today.');return end;if aE.spend(cD)then E.tx(function()L.day=y();bl();en();return true end)end end end
local aP=25+n.Cities()[f].class*20
cm({{b(false,'Have tea · 1 h'),Y(60,function()local l=5+D(5);L.r=B(100,L.r+l);h.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()bE.openTalk(e)end},{b(false,'Give an interview'),function()if y()-(L.int or-99)<30 then a.err=b(false,'One interview a month.');return end;Y(90,function()L.int=y();h.line=b(false,'Tomorrow in print: ')..ck(f,L,L.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(aP),function()if d.cash<aP then a.err=b(false,'Not enough money.');return end;Y(60,function()if e.honest then L.r=w(-100,L.r-35);h.line=b(false,'The envelope was photographed and returned. ')..ck(f,L,false)else d.cash=d.cash-aP;L.paid=y()+120;L.r=w(L.r,20);h.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),Y(60,function()if a.Odds.hit((a.Odds.scare(f,20+(e.tm==4 and 30 or 0))))then L.hush=y()+180;L.r=B(L.r,-20);h.line=b(false,'For half a year the column will be about the weather.')else L.r=w(-100,L.r-40);h.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..ck(f,L,false)end end)},
{b(false,'Remove...'),function()A.j[f]=L;cv(e,'j')()end}})a.bottom(a.back)end
end,
[83]=function(U,cO,N,n,R,w,c9,B,H)
return function(f,o)local au=N.plan(f)local F=c9[f..':'..o]if F and F.plan==au then return F end
F={plan=au,houses=0,works=0,land=0,police=false,smoke=0,green=0}c9[f..':'..o]=F
local ah,l,b8=0,0,0
for r=(o-1)*cO+1,B(au.n,o*cO)do
local k=au[r]local e=k.t=='own'and k.o
local i=k.t=='obj'and k.open and k.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or k.t
if k.t=='house'then F.houses=F.houses+1;ah=ah+(k.c or 5);l=l+1
elseif k.t=='obj'then F.works=F.works+1;ah=ah+(k.open and N.grade(f,k.k,k.u)or 2);l=l+1
elseif k.t=='ruin'then b8=b8+1;F.land=F.land+1;ah=ah+1.5;l=l+0.5
elseif k.t=='free'or k.t=='wood'or k.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then F.land=F.land+1
else F.works=F.works+1 end
if i==4 then F.police=true elseif i==13 or i==15 or i==18 then F.smoke=F.smoke+1 elseif i=='park'or i=='sq'or i==12 or i==9 then F.green=F.green+1 end
if e and e.k=='shop'then F.smoke=F.smoke+1 end
end
F.cond=R(H(ah/w(1,l)),1,10)F.wealth=R(U.base(f,o)+B(1,F.green)-(F.smoke>=3 and 1 or 0)-(b8>=12 and 2 or b8>=8 and 1 or 0),1,10)local v=n.Cities()[f]F.safe=R(H((v.d and v.d.safe or 5)+(F.wealth-5)*0.5+(F.police and 1 or 0)),1,10)
return F
end
end,
[84]=function(U,a,n)
return function(j,o)local f=j.cid
local v=n.Cities()[f]local F=U.info(f,o or U.firm(j))local aQ=a.Street and a.Street.get()or{cop={},turf={}}
local s=a.Power
return a.Odds.calc(8,{{(F.wealth-5)*3,F.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((v.d and v.d.safe or 5)-5)*2,{false,'order in the town'}},{(s.law(f)-5)*0.8,s.law(f)>5 and{false,'a strict country'}or{false,'weak laws'}},
{F.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(f)/6 or 0,{false,'you are wanted'}},{s.paid(f)and-12 or 0,{false,'the police chief is bought'}},{s.roofed(f)and-9 or 0,{false,'the mayor covers you'}},
{-(aQ.turf[f]or 0)/12,{false,'the streets are yours'}},{((j.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[85]=function(E,U,b,N,a,dY)
return function(j,o)local d,l=a.person,U.moveCost(j)if d.cash<l then return false,b(false,'You are short of ')..a.dollars(l-d.cash)..'.'end
local aB=dY(j)return E.tx(function()if aB then N.own[j.cid][aB]=nil;N.touch()end
if not a.Power.settle(j,{d=o})then if aB then N.own[j.cid][aB]={k='firm',f=j.id};N.touch()end;a.err=b(false,'No room there.');return false end
d.cash=d.cash-l
a.log(b(false,'Business'),j.name..b(false,': moved by night, ')..U.name(j.cid,o)..'.')return true
end)end
end,
[86]=function(cd,U,b,a,n,dZ)
return function()
local e=U.pick
local j=e and e.id and dZ()local cs=n.S(a.hero)local f=j and j.cid or cs
local v=f and n.Cities()[f]if not e or e.id and not j or not v or v.ghost then a.screen='business';return end
local az=cd.FORMATS[j and j.fmt or e.fmt]local cl=j and U.firm(j)a.header(j and b(false,'The risk of a raid')or b(false,'In which district?'),(j and j.name or b(az[2],az[3])..' · '..a.dollars(az[4]+cd.start(az[1])))..' · '..n.title(v))
local l,c=U.count(f),76
for o=1,l do
local F=U.info(f,o)local aY,ap=U.raid(j or{cid=f,level=1},o)a.card(8,c,464,88,function()if not j then
a.confirm(b(false,'Open an illegal business?'),b(az[2],az[3])..', '..U.name(f,o)..'. '..b(false,'Weekly raid risk ')..aY..b(false,'%. Price ')..a.dollars(az[4]+cd.start(az[1]))..'.',function()
local at,q=U.open(f,e.fmt,o)if at then a.open('business',1)else a.err=q end
end,b(false,'Open'))elseif o==cl then a.err=b(false,'The business is already here.')elseif cs~=f then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),U.name(f,o)..b(false,', raid risk ')..aY..b(false,'% a week. A cart, a night and silence: ')..a.dollars(U.moveCost(j))..'.',function()local at,q=U.move(j,o);if not at then a.err=a.err or q end end,b(false,'Move'))end
end)if o==cl then a.ink(8,c+6,6,76)end
a.bold(22,c+7,U.name(f,o)..(l>1 and o>1 and' · '..U.kind(o)or'')..(o==cl and b(false,' · here')or''),330,20)a.bold(360,c+5,aY..'%',102,26,true)a.text(22,c+35,b(false,'Wealth ')..F.wealth..b(false,' · houses ')..F.cond..b(false,' · order ')..F.safe,440,17)
a.text(22,c+60,#ap>0 and a.Odds.why(ap,3)or'',440,16)c=c+94
end
c=c+6
local s=a.Power
local cB=a.Politics.mayorCid==f
if cs==f then
a.btn(8,c,464,54,b(false,'Police chief: ')..(s.paid(f)and b(false,'on your side')or s.knownChief(f)==false and b(false,'honest')or b(false,'have a talk')),function()s.go({k='chief',back='shady'})end)
if not cB then a.btn(8,c+60,464,54,b(false,'Mayor: ')..(s.roofed(f)and b(false,'covers you, days left ')..s.roofed(f)or s.known(f)==false and b(false,'honest')or b(false,'have a talk')),function()s.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),c,444,22,3)end
a.bottom(function()if j then a.open('business',1)else a.open('business',3)end end)
end
end,
[87]=function(b,N,a)
return function(f,r,k,b3)local m
if k.t=='obj'then
if not k.open then m=b(false,'closed')else local I=N.grade(f,k.k,k.u);m=b(false,'condition ')..N.word(I)..', '..I..'/10'end
elseif k.t=='house'then m=b(false,'condition ')..N.word(k.c or 5)..', '..(k.c or 5)..'/10'elseif k.t=='own'then m=k.o.w and b(false,'works, weeks ')..k.o.w or k.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else m=k.t~='hall'and k.t~='park'and k.t~='church'and b(false,'private')or b(false,'of the town')end
if b3[r]then m=m..b(false,' · for sale')end
local e=k.t~='own'and a.Owner.of(f,r)if e and not e.town then m=m..' · '..e.name end
return m
end
end,
[88]=function(U,b,N,a,n,bP)
return function()local f=N.cid or n.S(a.hero)local v=f and n.Cities()[f]if not v then a.screen='map';return end
N.settle(f)local l=U.count(f)a.header(n.title(v)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local bT={}for o=1,l do bT[o]=U.name(f,o)end
a.tabs(bT)local o=a.filter
N.d=o
if v.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local F=U.info(f,o)a.bold(16,212,b(false,'District: ')..U.word(F.wealth)..(l>1 and', '..U.kind(o)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),F.wealth);a.bar(272,b(false,'Houses'),F.cond);a.bar(298,b(false,'Order'),F.safe)a.text(16,327,b(false,'Dwellings ')..F.houses..b(false,' · other buildings ')..F.works..b(false,' · empty plots ')..F.land,448,16)
local S=U.list(f,o)local au,b3=N.plan(f),{}if f==n.S(a.hero)then b3=a.Owner.notice(f)end
local t,P=a.pager(718,#S,6)for i=t,P do
local r=S[i].i
local c=352+(i-t)*60
a.card(8,c,464,55,function()N.show(f,r);N.back=nil end)a.bold(18,c+6,N.nameOf(f,r),420,19)
a.text(18,c+31,bP(f,r,au[r],b3),420,16)a.bold(446,c+12,'›',22,26)end
a.bottom(a.go('town'))end
end,
[89]=function(an,aj,a,n,D,B,cG,H,cb)
return function(x,et)local o,v=aj[x.k],n.Cities()[x.c]local bQ=B(1.5,0.55+v.class*0.17+((v.d and v.d.care or 5)-5)*0.03)local d6=a.Civic.econState(v).id
if d6=='decline'then bQ=bQ*0.7 end
if a.Past and a.Past.ruinLevel(x.c)>20 then bQ=bQ*0.45 end
local d3=({0.6,0.9,1.15,1.4})[cb(x,x.o)+1]*(1-B(5,x.same or 0)*0.07)local ep=x.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ax=o[3]*0.85*(0.75+x.v*0.25)*bQ*d3*ep*(0.4+x.r/100)*(1+B(4,cG(x))*0.12)*(1+an.craftLevel(a.person,o[7])/400)
if not et then ax=ax*(80+D(40))/100 end
local Z=o[3]*0.7*(0.8+x.v*0.2)+(x.m and 6+o[3]*0.1 or 0)if a.Block.has(x.c)then Z=Z*0.85 end
return H(ax),H(Z)end
end,
[90]=function(E,aj,b,A,u,a,n)
return function(i,cV)local d,f=a.person,cV or n.S(a.hero);local o=aj[i];local v=n.Cities()[f]
if v.class<o[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for W,x in ipairs(A.l)do if x.c==f and x.k==i then a.err=b(false,'You already have one here.');return false end end
if#A.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if d.cash<o[2]then a.err=b(false,'You are short of ')..a.dollars(o[2]-d.cash)..'.';return false end
return E.tx(function()d.cash=d.cash-o[2];A.l[#A.l+1]={k=i,c=f,v=1,r=40,o=1,same=0,y=a.year,m=cV and true or nil}
a.log(b(false,'Business'),u(o[1])..', '..n.title(v)..b(false,': the doors are open.'));if a.Past then a.Past.add(u(o[1])..b(false,': your own business in ')..n.title(v)..'.')end
A.i=#A.l;return true
end)end
end,
[91]=function(E,aj,b,u,a,n,aE,B,y,cb)
return function(x)
local d=a.person
if n.S(a.hero)~=x.c then a.err=b(false,'The house is in ')..n.title(n.Cities()[x.c])..'.';return false end
if x.day==y()then a.err=b(false,'You have been here today.');return false end
if d.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not aE.spend(120)then return false end
return E.tx(function()x.day=y();d.energy=d.energy-12;x.r=B(100,x.r+3)local P=1;for k=2,4 do if cb(x,k)>cb(x,P)then P=k end end
x.hint={m=a.year*12+a.current(),o=P}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(u(aj[x.k][6][P]))..'.'
return true
end)end
end,
[92]=function(aj,b,h,A,u,a,n)
return function()local d,aO=a.person,A.net
a.header(u(aj[aO][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local l={};for W,p in ipairs(A.l)do l[p.k]=(l[p.k]or 0)+1 end;for L=1,#aj do local i=(aO+L-1)%#aj+1;if(l[i]or 0)>=2 then A.net=i;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local S,bw={},n.C(a.hero)for g,v in ipairs(n.Cities())do if not v.ghost and v.country==bw and v.class>=aj[aO][4]then local c_;for W,p in ipairs(A.l)do if p.c==g and p.k==aO then c_=true end end;if not c_ then S[#S+1]=g end end end
local t,P=a.pager(628,#S,7)
if#S==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for e=t,P do local g=S[e];local v=n.Cities()[g];local c=166+(e-t)*64
a.btn(8,c,464,58,n.title(v)..' · '..a.Civic.econState(v).tag..' · '..a.dollars(aj[aO][2]),function()a.confirm(b(false,'Open a branch?'),u(aj[aO][1])..', '..n.title(v)..'. '..a.dollars(aj[aO][2])..'.',function()h.open(aO,g);A.i=nil end,b(false,'Open'))end)end
a.bottom(function()A.far=nil end)end
end,
[93]=function(E,aj,b,h,A,u,a,n,dR,cG,H)
return function()if A.far and A.net then return dR()end
local d,f=a.person,n.S(a.hero);local v=f and n.Cities()[f]if v and v.ghost then f=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(A.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local x=A.i and A.l[A.i]if a.filter==1 and x then
local o=aj[x.k];local t,P=h.week(x,true)a.bold(16,210,u(o[1])..', '..n.title(n.Cities()[x.c]),448,21)a.bar(240,b(false,'Good name'),x.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(t)..b(false,', costs ')..a.dollars(P)..(x.last and b(false,', last ')..a.dollars(x.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for k=1,4 do local bK=x.hint and x.hint.m==a.year*12+a.current()and x.hint.o==k
a.btn(8,324+(k-1)*52,464,47,(x.o==k and'● 'or'○ ')..u(o[6][k])..(bK and b(false,' · wanted now')or''),function()E.tx(function()x.o=k;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()h.stand(x)end)a.btn(8,591,228,46,x.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(h.cost(x)),function()if x.v>=4 then return end;if d.cash<h.cost(x)then a.err=b(false,'Not enough money.');return end
E.tx(function()d.cash=d.cash-h.cost(x);x.v=x.v+1;return true end)end)a.btn(244,591,228,46,x.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()E.tx(function()x.m=not x.m or nil;return true end)end)local cJ=H(aj[x.k][2]*(0.35+x.v*0.2)*(0.5+x.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(cJ),function()a.confirm(b(false,'Sell the house?'),u(o[1])..'. '..b(false,'They offer ')..a.dollars(cJ)..'.',function()E.tx(function()d.cash=d.cash+cJ;table.remove(A.l,A.i);A.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()A.i=nil end);return
end
if a.filter==1 then
if#A.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local l={};for W,p in ipairs(A.l)do l[p.k]=(l[p.k]or 0)+1;if l[p.k]==2 then A.net=A.net and l[A.net]and l[A.net]>=2 and A.net or p.k end end
local t,P=a.pager(628,#A.l,6)if next(l)and A.net and(l[A.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()A.far=true;a.page=1 end)end
for i=t,P do local p=A.l[i];local c=208+(i-t)*58
a.card(8,c,464,53,function()A.i=i end)a.bold(20,c+5,u(aj[p.k][1])..', '..n.title(n.Cities()[p.c]),440,18);a.text(20,c+29,b(false,'name ')..p.r..b(false,' · week ')..a.dollars(p.last or 0)..(cG(p)>0 and b(false,' · chain')or''),440,16)end
elseif not f then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local c,S=208,{}for i,o in ipairs(aj)do if a.year>=o[5]then S[#S+1]=i end end
local t,P=a.pager(628,#S,6)for e=t,P do local i=S[e];local o=aj[i];do
a.btn(8,c,464,56,u(o[1])..' · '..a.dollars(o[2])..(v.class<o[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(o[3])..b(false,'/wk')),function()if v.class<o[4]then h.open(i);return end
a.confirm(b(false,'Open: ')..u(o[1])..'?',n.title(v)..'. '..b(false,'Price ')..a.dollars(o[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if h.open(i)then a.filter=1 end end,b(false,'Open'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[94]=function(ab,ba,b,a,n,w,y)
return function(d,cw)local q=ab.e;if not q then return b(false,'Peace.')end
q.h=0;ab.gone(cw and'kin'or'peace');ab.ally=y()+200
ba.addContact(q.n,cw and b(false,'a relative')or ab.title(q),n.S(a.hero)or q.c,50)d.stress=w(0,(d.stress or 0)-20)a.Past.add((cw and b(false,'An enemy became a relative: ')or b(false,'Reconciled after a long feud: '))..q.n..'.',true)
return b(false,'The feud is over. Now you have someone who owes you and someone to talk to.')end
end,
[95]=function(E,ab,b,u,a,n,D,by,ec,y)
return function(r)local o,q,d=ab.DO[r],ab.e,a.person
if not ab.alive()or not ab.ready()or(q.away or 0)>y()or q.d<(o[5]or 0)then return false end
if not n.S(a.hero)then a.err=b(false,'This is done in a town.');return false end
local l=o[3]and o[3]()or 0
if by(d,l)or not a.Week.spend(120)then return false end
return E.tx(function()d.cash=d.cash-l;q.did=y()local m=o[4](d,q,D(100)<=o[2](q));a.log(b(false,'Enemy'),u(o[1])..'. '..m);ec(u(o[1]));ab.say=m
return true
end)end
end,
[96]=function(ab,b,ae,u,a,cQ,cn,G,w,d8,y,H)
return function()local q=ab.e;if not q then a.screen='deals';return end
a.header(b(false,'Enemy'),d8(q))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=q.n,cid=q.c,fem=q.f,age=ab.age(q)})a.bold(136,74,q.n,330,22);a.wrapAt(cn(ab.title(q))..', '..ab.age(q)..b(false,' y'),136,102,330,21,2)
a.text(136,148,b(false,'Feud ')..q.h..'/100',160,18);a.text(300,148,b(false,'Dirt ')..q.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,G(q.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,G(q.d*1.5),12)local c=a.wrap(ae.say(cQ[q.why]or cQ.blood,{f=q.f,n=q.n}),202,444,22,2)+4
if ab.say then c=a.wrap(ab.say,c,444,22,4)+6
else for i=#q.hist,w(1,#q.hist-2),-1 do a.bold(16,c,tostring(q.hist[i][1]),56,17);a.text(78,c,q.hist[i][2],384,17);c=c+23 end end
if q.st then a.bottom(a.go('deals'));return end
c=w(c+6,330)if(q.away or 0)>y()then a.wrap(b(false,'Your enemy is behind bars and will be back in ')..(a.year+G((q.away-y())/365))..b(false,' or a bit later.'),c,444,24);a.bottom(a.go('deals'));return end
if not ab.ready()then a.text(16,c,b(false,'Your next move in days: ').. 28-y()+q.did,448,18);a.bottom(function()ab.say=nil;a.screen='deals'end);return end
a.text(16,c,b(false,'Your move, once in four weeks:'),448,18);c=c+26
for r,o in ipairs(ab.DO)do
local c5=q.d<(o[5]or 0)local m=c5 and b(false,'dirt needed ')..o[5]or(o[3]and a.dollars(o[3]())..' · 'or'')..(o[2](q)<100 and b(false,'odds ')..H(o[2](q))..'%'or b(false,'for sure'))if c5 then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()ab.doit(r)end)end
a.bold(18,c+4,u(o[1]),444,18);a.text(18,c+25,m,444,16);c=c+53
end
a.bottom(function()ab.say=nil;a.screen='deals'end)end
end,
[97]=function(an,dx,b,a,n,R,D,w,H)
return function(t,dN)local L,d=dx.current,a.person
if not L then return nil end
local F=t.m
if dN and D(12)<=(d.stats[5]or 5)+1 then F=F+w(1,H(F*0.6))end
local I=D(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or D(6)==1 and 1 or 2
local l=F*t.n+H(L.weeklyPay*({0,0.1,0.25})[I])
local ai=({0,1,3})[I]+(t.k=='study'and I>1 and 3 or 0)d.cash=d.cash+l;d.energy=w(0,d.energy-12);d.mood=R((d.mood or 60)+I,0,100)if ai>0 then an.gainCraft(d,L.craftId or 3,ai)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b(false,'a trip to ')..n.title(n.Cities()[t.c])..', '..t.n..b(false,' d: ')..'+'..a.dollars(l)..(ai>0 and b(false,', skill +')..ai or'')..(I==1 and b(false,', nothing special')or'')
end
end,
[98]=function(aC,ae,a,aZ)
return function(q,x)local az=ae.defs[q.k]local k=ae.options(q)[x[1]]if not k then return false end
local aV,d=k[2],a.person
if type(aV)=='table'and(aV.cash or 0)<0 and-aV.cash>d.cash*0.25 then return false end
local e,eo,dV,dJ=ae.q,a.screen,a.err,ae.after
local bk=d.cash
ae.q,aC.busy={q},true
local at,Q=pcall(ae.choose,x[1])local d9=ae.q;ae.q,aC.busy=e,nil
for W,p in ipairs(d9)do if p~=q then e[#e+1]=p end end
a.screen,a.err,ae.after=eo,dV,dJ
if not at or not Q or not q.r then return false end
local o=d.cash-bk
aZ(ae.say(az.t,q.a)..': '..a.lower(x[3])..(o~=0 and not x[3]:find('$',1,true)and' ('..(o>0 and'+'or'-')..a.dollars(math.abs(o))..')'or''))return true
end
end,
[99]=function(E,aC,b,a,S)
return function()a.header(b(false,'Habits'))
local c=a.wrap(b(false,'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'),74,444,22,3)+8
local aq=S()if not aq[1]then a.wrap(b(false,'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'),c,444,24)end
local t,P=a.pager(528,#aq,6)for r=t,P do
local i,x=aq[r][1],aq[r][2]a.btn(8,c,464,56,'',function()E.tx(function()aC.on[i]=nil;aC.no[i]=1;return true end)end)a.bold(18,c+6,x[2],440,18);a.text(18,c+29,x[3],440,17);c=c+61
end
a.btn(8,600,464,54,aC.off and b(false,'Habits are off: ask about everything')or b(false,'Habits are on'),function()E.tx(function()aC.off=not aC.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[100]=function(U,ba,b,V,A,ae,a,az,y)
return function()local m,d=A(),a.person
local I=m.q>=75 and 3 or m.q>=42 and 2 or 1
m.st=I;m.end_=y();local bo=az(m).id
d.cash=d.cash+m.fund;m.fund=0
a.Past.add((I==3 and b(false,'A dream came true: ')or I==2 and b(false,'A dream almost came true: ')or b(false,'A dream did not come true: '))..U.title()..'.',true)if I>1 then
local z=I-1
if bo=='th'or bo=='ex'or bo=='fo'then V.addFame(m.home,20*z)end
if bo=='ch'then V.addFame(m.home,15*z);if I==3 then d.cash=d.cash+600;a.Ring.get().ch[1]=true end end
if bo=='br'then ba.addContact(m.n,b(false,'your brother'),m.c,45*z)end
if bo=='ho'then local b1=a.Items;if not b1.ownedHome[m.home]then b1.ownedHome[m.home]={cond=6+z*2,upkeep=5,tenant=false,rentRate=25}end;if b1.syncHousing then b1.syncHousing()end end
end
ae.push('dr_'..bo..'_'..I,{n=m.n,f=m.f,c=m.home})end
end,
[101]=function(E,U,b,a,az,D,w,B,y)
return function(r,dc)local m,d=U.on(),a.person
if not m or y()<m.rest or y()-m.did<10 or m.pr>=100 then return false end
local q=r==1 and 10 or 18
if d.energy<q+6 then if not dc then a.err=b(false,'Not enough energy.')end;return false end
if not dc and not a.Week.spend(r==1 and 120 or 180)then return false end
return E.tx(function()m.did=y();d.energy=d.energy-q
local o=az(m)
if r==1 then m.pr=B(100,m.pr+12);U.say=b(false,'It moves on: +12.')elseif D(100)<=U.odds()then m.pr=B(100,m.pr+30);m.q=B(100,m.q+1);U.say=b(false,'It worked! +30.')else m.pr=w(0,m.pr-4);d.stress=B(100,(d.stress or 0)+6);U.say=b(false,'It did not work: -4, stress +6.')end
return true
end)end
end,
[102]=function(E,U,dr,an,b,u,a,y)
return function()a.header(b(false,'The big dream'),b(false,'one at a time'))local c=a.wrap(b(false,'Four chapters and a real ending: a triumph, half of one or a bitter lesson. Tap a line.'),74,444,22,3)+6
if U.free and y()<U.free then a.wrap(b(false,'The old dream still aches. Days until a new one: ')..U.free-y()..'.',c,444,24);a.bottom(a.go('deals'));return end
for i,o in ipairs(dr)do
local aB;for W,e in ipairs(U.past)do if e[1]==i then aB=true end end
local bN=aB or o.last and an.age(a.person)>o.last-8
if bN then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(u(o.t)..'?',u(o.x)..' '..b(false,'In all it takes about ')..a.dollars(o.cost)..'.',function()E.tx(function()U.start(i);return true end);a.screen='dream'end,b(false,'Yes, this is my dream'))end)end
a.bold(18,c+6,u(o.t)..(aB and b(false,' · lived')or bN and b(false,' · too late')or''),330,19);a.text(350,c+7,b(false,'about ')..a.dollars(o.cost),114,16)a.wrapAt(u(o.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end}