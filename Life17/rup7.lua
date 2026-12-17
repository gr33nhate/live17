return{[1]=function(B,bu)
return function(F,h,j,c)if F==1 then
if h==1 then B.solid(j-5,c-24,10,5);B.path({j-20,c+4,j+20,c+4});B.shape({j-26,c-14,j-18,c-19,j+18,c-19,j+26,c-14,j+26,c+18,j-26,c+18},3)elseif h==2 then B.solid(j-14,c-20,28,6);B.solid(j-2,c-14,5,12);B.ball(j,c+4,10,2);B.box(j-26,c-2,52,12)
elseif h==3 then B.limb(j-8,c-4,3,j-24,c-22,3,2);B.ball(j,c,8,1);B.ball(j,c,20,3)elseif h==4 then for e=-2,2 do B.path({j+e*6,c-10,j+e*6,c+16})end;B.solid(j-18,c-18,36,6);B.shape({j-16,c-12,j+16,c-12,j+13,c+20,j-13,c+20},2)else B.ball(j,c-14,18,4,6);B.box(j-10,c-10,20,12);B.shape({j-20,c+2,j+20,c+2,j+14,c+20,j-14,c+20},3);B.solid(j-24,c-2,8,4)end
else
if h==1 then B.solid(j-18,c-22,8,7);B.solid(j+10,c-22,8,7);B.path({j-18,c,j-8,c});B.path({j+8,c,j+18,c});B.path({j+13,c-5,j+13,c+5});B.box(j-25,c-15,50,34)elseif h==2 then for p=0,2 do B.path({j-26,c+p,j-14,c-12+p,j-2,c+p,j+10,c+12+p,j+26,c-4+p})end;B.ball(j-25,c,4,1);B.ball(j+25,c-4,4,1)
elseif h==3 then for e=0,5 do B.path({j-15,c-12+e*5,j+15,c-9+e*5})end;B.solid(j-5,c-24,10,8);B.box(j-15,c-16,30,36)elseif h==4 then for e=-2,2 do B.solid(j+e*8-2,c-24+bu(e)*3,5,9)end;B.shape({j-22,c-8,j-14,c-16,j+14,c-16,j+22,c-8,j+22,c+4,j-22,c+4},1);B.box(j-10,c+4,20,16)
else for e=-1,1 do local t=j+e*16;B.solid(t-2,c-24,4,8);B.box(t-4,c-16,8,14);B.solid(t-6,c-2,12,7);B.path({t,c+5,t,c+16,t+5,c+18})end end
end
end
end,
[2]=function(V,b,b4,B,u,a,X,dU,am,ay,ek,ex)
return function(f,c)a.text(16,70,b('úDJÓIoÔf')..f.t,400,19)local function bj(F,h)return 46+(h-1)*79,F==1 and 196 or 346 end
B.show('motor',8,116,471,448,function()for F=1,2 do for h=1,5 do local j,R=bj(F,h);ay(F,h,j,R)end end
B.ball(438,196,12,1);for h=0,3 do local t=h*ek/2+0.6;B.shape(B.oval(438+dU(t)*20,196+ex(t)*20,11,9,8),2)end
for h=0,2 do local O=250+h*46;for e=0,3 do B.path({412,O+8+e*8,464,O+8+e*8})end;B.box(410,O,56,40)end
B.shape({404,152,471,152,471,402,404,402},2);B.lines(404,402,67,14,3);B.box(404,402,67,14)for F=1,2 do local R=F==1 and 196 or 346;for p=0,F==1 and 5 or 1 do if F==2 or p==0 or p==5 then B.path({20,R+34+p,404,R+34+p})end end
for h=1,5 do local j=bj(F,h);B.path({j,R+22,j,R+34})end end
end)local l=a.oy;a.oy=0
for F=1,2 do
a.bold(14,F==1 and 132 or 282,F==1 and b('Ğ‘')or b('Ğ˜'),200,17)for h=1,5 do
local j,R=bj(F,h)if f.pr==F and f.pk==h then for e=0,2 do a.box(j-36+e,R-30+e,72-e*2,58-e*2)end end
local m=f.s[am(F,h)];local aw=j+26
a.cut(aw-13,R+24,26,26);a.box(aw-13,R+24,26,26);a.box(aw-12,R+25,24,24)if m==1 then a.g:polyline({aw-7,R+37,aw-2,R+43,aw+8,R+30});a.g:polyline({aw-7,R+38,aw-2,R+44,aw+8,R+31})elseif m==2 then for p=0,1 do a.line(aw-7+p,R+30,aw+7+p,R+44);a.line(aw+7+p,R+30,aw-7+p,R+44)end
else a.ink(aw-2,R+35,5,5)end
a.text(j-38,R+54,u(b4[F][h]),76,13,true)a.hit(j-38,R-32,76,54,X(function()f.pr,f.pk=F,h end),'part '..F..h)a.hit(aw-22,R+22,44,34,X(function()V.motor.look(f,F,h)end),'look '..F..h)end
end
a.oy=l
a.wrap(f.msg or V.motor.sign(f),424,444,25,3)
a.btn(8,512,464,62,f.pr and b('Ğ—iUMf')..a.lower(u(b4[f.pr][f.pk]))..b(' Â· 8 ')or b('Ğ§y iUMF=MCÆNJ'),X(function()if f.pr then V.motor.swap(f)end end))a.btn(8,582,464,68,b('ìÃAÂ· 2éo'),X(function()V.motor.start(f)end))
end
end,
[3]=function(bh,b,u,a,cm,X,J,el,er)
return function(f,bY,c,aJ,ew)local y=bh[f.n][bY]for h=1,4 do
local ah=c+(h-1)*64
a.card(8,ah,464,60,X(function()cm.pick(f,h);f.side=bY end))if f.at==h and f.side==bY then a.ink(8,ah,9,60)end
local d=el(f,bY,h)a.wrapAt('Â«'..u(er(f,bY,h))..'Â»',24,ah+4,438,19,d and 1 or 2)
if d then a.text(24,ah+36,d,438,15,true)end
end
c=c+260
a.text(16,c,b('Ğ£Ùğ:RMFy*HMQ'),448,16)for p=1,#f.ev do
local j,ah=8+(p-1)%2*234,c+22+J((p-1)/2)*44
local e=bh[f.ev[p][1]][8][f.ev[p][2]]a.card(j,ah,230,40,X(function()cm.ev(f,p)end))
if f.e==p then a.ink(j,ah,7,40)end
a.text(j+14,ah+10,u(e[1]),210,17,true)end
c=c+22+J((#f.ev+1)/2)*44
if f.e then local e=bh[f.ev[f.e][1]][8][f.ev[f.e][2]];a.wrapAt(u(e[1])..': '..u(e[2]),16,c+2,444,19,2)end
a.btn(8,aJ,228,48,b('ı Â· ')..(f.left or 0),X(function()cm.press(f)end))
a.btn(244,aJ,228,48,b('ÀÑŠ'),X(function()ew(f)end))end
end,
[4]=function(bh,b2,V,b,u,a,aF,w)
return function(f,W)local q=W>0 and math.abs(W-V.judge.right(f))or 0
local ch=' '..b('øBi^@SC')..(f.g==1 and b('')or b(''))..b(',  ')..a.lower(u(bh[f.n][f.lies][1]))..'.'
if f.g==1 and W==0 then aF(0,b('úDZAoV]GõH u*pJPi ùNFAÑwCÎ.')..ch)elseif f.g==0 and W>0 then aF(0,b('úZAoV]GĞ§LÕR+SöRÁ[RDÿ.')..ch)
elseif W==0 then aF(w(1,3-(f.miss or 0)),b('øoVUGĞ§SV@XEpJ ËFY uBB ÅT.'))else aF(w(1,(q==0 and 3 or q==1 and 2 or 1)-(f.miss or 0)),q==0 and b('õoVUFA=Ts&CELGĞ—JéXBDJ.')or(W>V.judge.right(f)and b('õoVUFÜÄrjZp.')or b('õoVUFÜYSJ[ Î.'))..' '..b('À : ')..a.lower(V.judge.right(f)==5 and V.judge.top()or u(b2[V.judge.right(f)]))..'.')end
end
end,
[5]=function(bh,b2,V,dy,b,dH,u,a,dL,X,dS)
return function(f)if not f.ev then V.judge.new(f,f.lv or 1)end
local e=bh[f.n]if f.vote then
dL(e,72,2)a.wrapAt(f.msg or u(e[5]),122,102,346,21,4)a.wrap((f.won==6 and b('Ğ›JWNSIyoUG')or f.won==7 and b('Ğ›JWNSIsÿMG')or b('Ğ›ùBÄRC=ÙG'))
..b('ìuWVNNf')..(1+e[4]==5 and a.lower(V.judge.top())or a.lower(u(b2[1+e[4]])))..'. '..(f.cir<0 and u(dH[f.ct])or f.cir>0 and u(dy[f.ct])or b('úy yDÇSDRN.')),196,444,22,4)
a.btn(8,296,464,52,b('ø'),X(function()V.judge.rule(f,0)end))a.text(16,356,b('õ:'),448,19)for h=1,5 do a.btn(8,380+(h-1)*48,464,44,h==5 and V.judge.top()or u(b2[h]),X(function()V.judge.rule(f,h)end))end
return
end
a.btn(8,70,228,44,'',X(function()f.side,f.at=6,nil end));a.text(14,82,u(e[6][1]),216,17,true)a.btn(244,70,228,44,'',X(function()f.side,f.at=7,nil end));a.text(250,82,u(e[7][1]),216,17,true)a.ink(f.side==6 and 12 or 248,108,220,4)a.wrapAt(f.msg or u(e[5])..b(' ú ')..(f.miss or 0)..'/3.',16,120,448,18,1)
dS(f,f.side,142,630,V.judge.show)end
end,
[6]=function(ab,ai,b,i,aS,ae,u,a,o,T,w,L)
return function(d,h,an,eC)local v=d.traits
if h=='eye'and v.eye then h='blind'end
if h=='deaf'or h=='shell'or h=='lame'then v[h]=v[h]or true
else
if v[h]then return nil end
v[h]=1
for _,e in ipairs(ai[h][3])do d.stats[e[1]]=w(1,d.stats[e[1]]-e[2])end
end
d.health=w(8,d.health-15);d.mood=T((d.mood or 60)-25,0,100);d.stress=T((d.stress or 0)+25,0,100)
if eC then d.pension=w(d.pension or 0,L((a.Civic.meanWeeklyWage(o.Cities()[o.S(a.hero)or d.startCid or 1])or 20)*0.35))end
local m=(an and an..' 'or'')..u(a.Story.TRAITS[h][1])..b('fÑw=Îè.')aS.add(m,true);a.log(b('Ğ£'),m)
local N=a.Jobs.current
if N and not ab.f then local aL=i.unfit(d,N.roleId,N.craftId,N.load);if aL then a.Jobs.quit();m=m..' '..b('÷ OY*zÓIäDM[.')end end
if not ab.f then ae.push('maimed',{n=m})end
return m
end
end,
[7]=function(G,ai,b,i,a,C)
return function(h)local d,n=a.person,i.price()
local c0=d.vet and true
if not c0 and d.cash<n then a.err=b('ø ')..a.dollars(n)..'.';return false end
if not a.Week.spend(180)then return false end
return G.tx(function()if not c0 then d.cash=d.cash-n end
d.traits[h]=2;for _,e in ipairs(ai[h][3])do d.stats[e[1]]=C(10,d.stats[e[1]]+1)end
a.Body.msg=h=='arm'and b('ÀHÕWzMqeÊN[ BÅË*LÄGÀzÄNCB+Sö.')or b('ÀHÕ DM*EáVhHCKGĞ—QEÄ ÁCi.')
return true
end)end
end,
[8]=function(G,b,i,aS,a,E,C)
return function()local d,n=a.person,i.price()*2
if d.cash<n then a.err=b('ø ')..a.dollars(n)..'.';return false end
if not a.Week.spend(300)then return false end
return G.tx(function()d.cash=d.cash-n
if E(100)<=(a.year>=1970 and 93 or 75)then d.traits.blind,d.cat=nil,nil;d.stats[6]=C(10,d.stats[6]+3);a.Body.msg=b('ÀVËWÙGÀLØFwÄŞSF-wAAí=R.');aS.add(b('Ğ—UCñïÓ.'),true)
else a.Body.msg=b('øCKÚGõO@XE ÅAAXJ.')end
return true
end)end
end,
[9]=function(aD,ar,T,E,at,w,C)
return function(f)f.aim,f.sh={},{}
for h,I in ipairs(f.ne)do
if I[2]==1 then
if I[3]>0 then I[3]=I[3]-1
else
local b0,dm=f.x,f.y
if E(5)<=(h==1 and 2 or 4)and#f.fr>0 then local k=f.fr[E(#f.fr)];if k[3]==1 then b0,dm=k[1],k[2]end end
if E(2)==1 then for c=2,ar do f.aim[at(b0,c)]=h end;if f.lv>1 then local m=b0+(E(2)==1 and 1 or-1);if m>=1 and m<=aD then for c=2,ar do f.aim[at(m,c)]=h end end end
else local F=T(dm-E(2)+1,2,ar);for j=w(1,b0-2),C(aD,b0+2)do f.aim[at(j,F)]=h end end
I[4]=(I[4]or 0)+1;if I[4]>=2 then I[4],I[3]=0,1 end
end
end
end
for _=1,f.lv do if E(3)>1 then local j,c=T(f.x+E(5)-3,1,aD),T(f.y+E(4)-3,2,ar-1);f.sh[#f.sh+1]=at(j,c)end end
end
end,
[10]=function(V,dA,b,aD,ar,al,u,T,E,aF,at,cD,C,cH,ds)
return function(f)
if f.stars then return end
local r=at(f.x,f.y)local dd=f.low
for _,m in ipairs(f.sh)do
if m==r and not f.stars then if E(100)<=(f.m[r]==1 and 55 or dd and 60 or 85)then if ds(f,b('÷= Á ^GĞ—tPDJB^qSBÆd.'))then return end end end
for _,k in ipairs(f.fr)do if k[3]==1 and at(k[1],k[2])==m and E(100)<=65 then k[3]=0 end end
if m>aD and m<=aD*(ar-1)then f.m[m]=1 end
end
if f.aim[r]and f.m[r]~=1 and f.y<ar then
if E(100)<=T((dd and 32 or 78)-(al.s(3)-5)*4,10,92)then if ds(f,u(dA[C(2,f.hit+1)]))then return end else f.msg=f.msg or b('ÀAäA^FÍæ oLÌ^.')end
end
for _,k in ipairs(f.fr)do if k[3]==1 and k[2]>1 then
local t=at(k[1],k[2])if f.aim[t]and f.m[t]~=1 and k[2]<ar and E(100)<=45 then k[3]=0
else
local ag=k[2]-1
if ag==1 and cH(f,k[1],1)then
elseif not cD(f,k[1],ag)and not(k[1]==f.x and ag==f.y)and E(10)<=(f.m[t]==1 and 5 or 8)and f.m[at(k[1],ag)]~=2 then k[2]=ag
elseif f.m[at(k[1],ag)]==2 and E(2)==1 then f.m[at(k[1],ag)]=0 end
end
end end
f.low=nil;f.t=f.t-1
if f.y==1 then
local ag=0;for _,k in ipairs(f.fr)do if k[3]==1 then ag=ag+1 end end
local n=(f.hit==0 and 2 or f.hit==1 and 1 or 0)+(ag>=2 and 1 or 0)+(f.sv>0 and 1 or 0)aF(f.hit>=2 and 1 or n>=3 and 3 or n>=1 and 2 or 1,b('Ğ¢OPÇGõRRpIFÿÁÒÁFApEÆ^ GøB]ÒVzÿf')..ag..b('  3.'));return
end
if f.t<=0 then aF(f.y>=ar-1 and 0 or 1,b('÷tSGúCDeÏPLïpIèFYËB=JFAyC=òÑw^.'));return end
V.soldier.aim(f)
end
end,
[11]=function(b,al,a,bu,E,at,cD,w,cH,br)
return function(f,j,c)f.msg=nil
local I=cH(f,j,c)if I then
local e=f.ne[I]if w(bu(j-f.x),bu(c-f.y))<=2 and f.gr>0 then f.gr=f.gr-1
if E(100)<=70+al.s(3)*3 then e[2]=0;for r,h in pairs(f.aim)do if h==I then f.aim[r]=nil end end;f.msg=b('Ğ“OQBÎB]GÀtÁ iXJRÎè.')else f.msg=b('Ğ“OQBLSNSG÷]FTÒiŞZp.')end
elseif E(100)<=42+al.s(6)*5 then e[3]=1;for r,h in pairs(f.aim)do if h==I then f.aim[r]=nil end end;f.msg=b('ÀtÁ*zï[GĞ¥~Òo.')else f.msg=b('ĞœGÀtÁrJ.')end
return br(f)end
local k=cD(f,j,c)if w(bu(j-f.x),bu(c-f.y))>1 then a.err=b('Ğ¢æEÆÓ+öößNË.');return end
if k then
if f.fr[k][3]==0 then f.fr[k][3]=1;f.sv=f.sv+1;f.msg=b('ÀLJGúWîJFwXUPi*Ø.');return br(f)end
a.err=b('Ğ¢ .');return
end
if j==f.x and c==f.y then f.low=1;return br(f)end
if f.m[at(j,c)]==2 then f.m[at(j,c)]=0;f.msg=b('ÀHXêBïBAOd.');return br(f)end
f.x,f.y=j,c;br(f)
end
end,
[12]=function(aK,a1,V,b,aD,ar,a,a3,aU,X,aF,J,c3,at,L,br)
return function(f,c)local l=a.oy;a.oy=0
a.box(a3-2,aU-2,a1*aD+4,aK*ar+4);a.box(a3-3,aU-3,a1*aD+6,aK*ar+6)for h,ah in ipairs({aU+aK-7,aU+aK*(ar-1)+4})do
local d={};for e=0,14 do d[#d+1]=a3+e*32;d[#d+1]=ah+(e%2)*4 end;a.g:polyline(d);for p=1,#d,2 do d[p+1]=d[p+1]+3 end;a.g:polyline(d)
end
for ah=1,ar do for j=1,aD do
local r=at(j,ah);local A,W=a3+(j-0.5)*a1,aU+J((ah-0.5)*aK)if f.aim[r]and ah<ar then for e=0,5 do a.line(A-30+e*10,W+20,A-20+e*10,W-20)end end
if f.m[r]==1 then local d,F={},{};for e=0,10 do local t=e*0.6283;d[#d+1]=L(A+math.cos(t)*25);d[#d+1]=L(W+3+math.sin(t)*14);F[#F+1]=L(A+math.cos(t)*17);F[#F+1]=L(W+5+math.sin(t)*8)end;a.cut(A-17,W-6,34,18);a.g:polyline(d);a.g:polyline(F)
elseif f.m[r]==2 then for e=-1,1 do a.line(A+e*18-8,W-8,A+e*18+8,W+8);a.line(A+e*18+8,W-8,A+e*18-8,W+8)end;a.line(A-28,W,A+28,W)end
end end
for _,m in ipairs(f.sh)do local j,ah=(m-1)%aD+1,J((m-1)/aD)+1;local A,W=a3+(j-0.5)*a1,aU+J((ah-0.5)*aK);for F=17,18 do local d={};for e=0,12 do d[#d+1]=L(A+math.cos(e*0.5236)*F);d[#d+1]=L(W+math.sin(e*0.5236)*F)end;a.g:polyline(d)end;a.ink(A-2,W-21,4,8);a.ink(A-2,W+14,4,8);a.ink(A-22,W-2,8,4);a.ink(A+14,W-2,8,4)end
for _,I in ipairs(f.ne)do local A,W=a3+(I[1]-0.5)*a1,aU+aK/2
if I[2]==1 then a.ink(A-20,W-8,40,14);a.cut(A-12,W-3,24,4);a.ink(A-3,W+4,6,12);if I[3]>0 then a.cut(A-18,W-6,36,3);a.cut(A-26,W+9,52,16);a.text(A-26,W+9,b(''),52,14,true)end else a.line(A-18,W-8,A+18,W+8);a.line(A+18,W-8,A-18,W+8)end
end
for _,k in ipairs(f.fr)do c3(a3+(k[1]-0.5)*a1,aU+J((k[2]-0.5)*aK),false,k[3]==0)end
c3(a3+(f.x-0.5)*a1,aU+J((f.y-0.5)*aK),true)for ah=1,ar do for j=1,aD do a.hit(a3+(j-1)*a1,aU+(ah-1)*aK,a1,aK,X(function()V.soldier.tap(f,j,ah)end),j..':'..ah)end end
a.oy=l
a.bold(16,446,b('Ğ : ')..f.hit..b('  3'),170,18);a.text(186,447,b('  ')..f.t..b('ãİOQ ')..f.gr,240,17)a.wrap(f.msg or b('ÛPôÁ]hTGĞ¨zVT:WöBdÍÔ DSÇGşÅ:WöBÁW=.'),474,410,23,3)
a.btn(8,552,228,56,b('Ğ—'),X(function()f.msg=nil;f.low=1;br(f)end))a.btn(244,552,228,56,b('úKA=s'),X(function()aF(0,b('ÛPLïpIWØöÒOöGøw&ÎEÉîJFAÑwE].'))end))
end
end,
[13]=function(V,b,bi,al,E,aF,w,C,L)
return function(f)
local aN={}local function bU(h)return b('Ğ£ ')..h..': 'end
local c9=L((al.s(4)-5)/3)for h,m in ipairs(f.s)do
local bz=bi[m.t][2]if m.atk then
local t,q=m.u+E(3)-1+(m.fire and 1 or 0)+w(0,c9),m.e+(m.hit and 0 or bz)+E(3)-1
if m.e==0 or t>q then m.p=m.p+1;m.e=w(0,m.e-1);if m.e>0 and E(3)==1 then m.u=m.u-1;f.lost=f.lost+1 end;m.dig=nil;aN[#aN+1]=bU(h)..b('äop.')
else local n=q-t>=3 and 2 or 1;n=C(n,m.u);m.u=m.u-n;f.lost=f.lost+n;if t==q then m.e=w(0,m.e-1)end;aN[#aN+1]=bU(h)..b('Qísïd.')end
elseif m.hit then
local t,q=m.e+E(3)-1,m.u>0 and m.u+bz+(m.dig and 1 or 0)+E(3)-1+w(0,c9)or 0
if m.u==0 then m.p=m.p-2;aN[#aN+1]=bU(h)..b('O*HÁ*ED^éÃ.')elseif t>q then m.p=m.p-1;m.u=m.u-1;f.lost=f.lost+1;m.dig=nil;aN[#aN+1]=bU(h)..b('.')else m.e=w(0,m.e-1);aN[#aN+1]=bU(h)..b(' .')end
end
m.atk,m.fire,m.see=nil,nil,nil
end
if f.er>0 and E(3)>1 then f.er=f.er-1;local bA=1;for h,m in ipairs(f.s)do if m.e<f.s[bA].e then bA=h end end;f.s[bA].e=f.s[bA].e+1;if f.s[bA].see then f.s[bA].see=nil end end
local af,dq,db=0,nil,nil
for _,m in ipairs(f.s)do af=af+m.p;if m.p>=3 then dq=1 elseif m.p<=-3 then db=1 end end
local aI=b(' øCñïpIQJuVf')..f.lost..'.'f.log=aN;f.d=f.d+1;f.o=3;f.sum=af
if db then aF(0,b('Ğ¤H*HÊGĞ¨ŞÕJëSÎFT sAÆDXó')..aI)
elseif dq then aF(f.lost<=3 and 3 or 2,b('ÀHå! õO Y~MFH Ë&GşAjó')..aI)elseif f.d>6 then aF(af>=3 and 3 or af>=1 and 2 or af>=-1 and 1 or 0,(af>=1 and b('Ğ›&WodILÁGøBTCÑwXÿoBTOè.')or af>=-1 and b('õÁ áJÓIKAi GşHCö.')or b('Ğ›& YàGõi*pòöÒSÎO.'))..aI)
else V.command.plan(f)end
end
end,
[14]=function(B)
return function(v,j,c)if v==2 then for h=0,4 do local t,O=j+({-28,-10,8,26,-1})[h+1],c+({0,-5,2,-3,9})[h+1];B.shape({t-8,O+8,t,O-10,t+8,O+8},3)end
elseif v==3 then for h=0,2 do B.path({j-34+h*8,c+10-h*8,j-14+h*4,c-2-h*6,j+14-h*4,c-2-h*6,j+34-h*8,c+10-h*8})end
elseif v==4 then for p=-1,1,2 do B.path({j-45,c+p*5,j-22,c-5+p*5,j,c+3+p*5,j+22,c-5+p*5,j+45,c+p*5})end
elseif v==5 then B.house(j-18,c+10,18,14);B.house(j+14,c+10,22,16)end
end
end,
[15]=function(V,b,bi,cQ,ba,B,cS,az,u,a,X,T,J,c_,c7,cc)
return function(f,c)local am='';for _,m in ipairs(f.s)do am=am..m.t..':'..m.p..','end
a.text(16,70,b('ı ')..f.d..b('  6ã*zîV ')..f.o..b(' Â·  ')..f.r..b(' Â·  ')..f.gun,420,17)
B.show('staff'..am,8,112,471,392,function()local d,e={},{}for h,m in ipairs(f.s)do local j,R=ba+(h-1)*az,cQ-m.p*cS;d[#d+1]=j;d[#d+1]=R;d[#d+1]=j+az;d[#d+1]=R
for p=0,7 do B.path({j+4+p*11,R-2,j+10+p*11,R-10})end
c7(m.t,j+az/2,R-34);c7(m.t,j+az/2,R+72)
end
for p=0,2 do local R={};for r=1,#d,2 do R[r],R[r+1]=d[r],d[r+1]+p end;B.path(R)end
for h=1,4 do for p=0,13 do B.path({ba+h*az,116+p*20,ba+h*az,124+p*20})end end
B.box(ba-3,113,az*5+6,278);B.box(ba-1,115,az*5+2,274)end)local l=a.oy;a.oy=0
for h,m in ipairs(f.s)do
local j,R=ba+(h-1)*az+az/2,cQ-m.p*cS
c_(j,T(R-66,130,360),(m.see)and tostring(m.e)or m.lo and(m.lo..'-'..m.lo+2)or'?',false)c_(j,T(R+34,130,374),tostring(m.u),true)if m.dig then for p=0,4 do a.box(j-34+p*14,R+8,13,7)end end
if m.atk then for p=-2,2 do a.line(j+32+p,R+30,j+32+p,R-14)end;for p=0,9 do a.line(j+32-p,R-14+p,j+32+p,R-14+p)end end
if m.hit and m.see then for p=-1,1 do a.line(j-32+p,R-46,j-32+p,R+4)end;for p=0,9 do a.line(j-32-p,R+4-p,j-32+p,R+4-p)end end
if f.sel==h then for p=1,3 do a.box(ba+(h-1)*az+p,115+p,az-p*2,274-p*2)end end
a.hit(ba+(h-1)*az,114,az,276,X(function()f.sel=h end),'sector '..h)
end
a.oy=l
local m=f.s[f.sel];local v=bi[m.t]local ah=372
a.bold(16,ah,b('Ğ£ ')..f.sel..': '..u(v[1])..(v[2]>0 and b(',  +')..v[2]or''),250,18)a.text(266,ah+1,m.see and(m.hit and b('OİYVMŞè!')or b(' '))or b('wPOFÃ]'),200,16)
local eh,cC,c4=cc(f,m,true);local ei=cc(f,m,false)local b9=cC==c4 and tostring(cC)or cC..'-'..c4
a.text(16,ah+26,b('Ğ: ')..m.u..(m.fire and'+1'or'')..b('  ')..b9..(m.hit and''or(bi[m.t][2]>0 and('+'..bi[m.t][2])or''))..b(',  â‰ˆ ')..eh..'%',448,17)
a.text(16,ah+48,b('Ğ•AèÇf')..m.u..(bi[m.t][2]+(m.dig and 1 or 0)>0 and('+'..bi[m.t][2]+(m.dig and 1 or 0))or'')..b('  ')..b9..b(',  â‰ˆ ')..ei..'%',448,17)a.wrap(#f.log>0 and table.concat(f.log,' ')or b('õAÑ„àAÁÏF&GÛLMCDêqYèCzî.'),ah+74,444,20,2)
local dt={{'add',b('À')},{'back',b('õ ')},{'see',b('Ğ ')},{'gun',b('Ğ')},{'dig',b('ú')},{'atk',b('Ğ')}}for h,O in ipairs(dt)do a.btn(8+(h-1)%3*156,492+J((h-1)/3)*52,152,46,O[2],X(function()V.command.order(f,O[1])end))end
a.btn(8,598,464,56,b('øfpKÖzî'),X(function()V.command.night(f)end))end
end,
[16]=function(ab,b,i,a,o,E)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('ĞœÑBÉzÊö.');return false end
local aX=ab.inArmy()local aL=not aX and i.unfit(d,116,24,3)or(i.has(d,'blind')or d.traits.lame)and b(' DHRCLÔ')
if aL then return b('ş^prYSBAïàf')..aL..b('Gõd YDZA^.')end
if ab.f then return''end
local bO,em=nil,d.cash
if not aX and a.Jobs.current then bO=a.Jobs.current;a.Jobs.quit();bO.shiftsDone,bO.owed=0,0;d.cash=em end
ab.f={r=aX or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bO,debt=d.rentDebt,cid=o.S(a.hero),q=E(3),was=aX}a.screen='front'return b('õiPòKFçËq^LG÷KAJ.')
end
end,
[17]=function(ab,a,w)
return function(d,aj)local k=ab.f
local bd=a.noEvents;a.noEvents=true
local aG,N,bl=a.Week.newLedger(d),a.Jobs.current,d.cash
if k.was then a.Jobs.current=nil end
for _=1,aj do
d.satiety=w(d.satiety,60);d.energy=w(d.energy,60);d.illness=0;d.health=w(d.health,45)
aG.stopReason=nil;d.cash,d.rentDebt=w(d.cash,bl),k.debt
if a.Week.passNight(aG,'dorm')=='dead'then break end
end
if k.was then a.Jobs.current=N end
a.noEvents=bd
end
end,
[18]=function(ab,G,aC,ap,a,T,ee)
return function()local k,d=ab.f,a.person
if not k or k.over then return false end
if ab.fighting()then a.screen='hands';return true end
return G.tx(function()ee(d,19)if not d.alive then ab.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if aC.cur and not aC.cur.stars then aC.cur=nil end
local eg=ap.craftLevel(d,24)return aC.gig(k.r>=119 and'command'or'soldier',{id='front',lv=T(k.n-(eg>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[19]=function(ab,ap,b,i,bG,u,a,T,E,cV,w)
return function(f,a7)
local k,d=ab.f,a.person
if not k then return''end
local aa={}k.sum=k.sum+a7;k.n=k.n+1;k.q=E(3)d.stress=T((d.stress or 0)+8,0,100);ap.gainCraft(d,24,5+a7*2)if f.k=='soldier'then
d.health=w(12,d.health-f.hit*14)if f.hit>=3 and E(100)<=(a.year<1943 and 14 or 9)then cV(d,b('øCñï[WrÍ.'));return b('õOASòwÚÙ.')end
local aL=f.hit>=3 and 55 or f.hit==2 and 14 or f.hit==1 and 3 or 0
if E(100)<=aL then
local h=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[E(10)]local m=i.give(d,h,b('Ğ ×UCÆÑ„Hó'),true);if m then aa[#aa+1]=m;k.home=1 end
elseif f.hit>=3 then aa[#aa+1]=b('Ğœ[ùİÓMJFAVBùS.');a.Body.hurt(d,E(2)==1 and'cut'or'ribs','')end
if f.sv and f.sv>0 and a7>0 then k.med=w(k.med or 0,2)end
if f.hit>=3 and not k.home and E(2)==1 then k.home=1 end
elseif a7==0 and E(100)<=5 then cV(d,b('÷=rJP .'));return b('÷=rJP .')end
if a7==3 then k.med=w(k.med or 0,k.r>=119 and 3 or 1)end
if a7>=2 and k.r~=118 and k.r~=120 and E(100)<=(a7==3 and 75 or 35)then k.r=k.r+1;aa[#aa+1]=b('õdrÄZf')..u(bG[k.r])..'.'elseif a7==3 and k.r==118 and(d.edu or 1)>=3 and E(3)==1 then k.r=119;aa[#aa+1]=b('õi@òK:PrV&.')end
if k.n>3 or k.home then k.over=1 end
local bd=ab.war();if bd then bd.tilt=T((bd.tilt or 0)+(a7-1.5)*(k.r>=119 and 6 or 1.5),-25,25)end
return table.concat(aa,' ')end
end,
[20]=function(ab,G,ap,ai,b,i,cj,aS,bG,ae,u,a,o,w)
return function()local k,d=ab.f,a.person;if not k then return false end
return G.tx(function()d.mil=w(d.mil or 0,k.r);d.cash=d.cash+30+(k.r-115)*15;d.rentDebt=k.debt
d.vet={y=a.year,w=d.vet and not ab.war()and d.vet.w or 1,m=k.med and 1 or d.vet and d.vet.m or 0,live=ab.war()and 1 or nil}if k.med then ap.gainCraft(d,24,4);if k.cid then a.Politics.addFame(k.cid,k.med*5)end end
local m=b('Ğ¤HrsGĞ§of')..u(bG[k.r])..(k.med and b('F=Oèf')..u(cj[k.med])or'')..'.'
aS.add(m,true);a.log(b('Ğ'),m)if k.job and o.S(a.hero)==k.job.cid and not a.Jobs.current and not i.unfit(d,k.job.roleId,k.job.craftId,k.job.load)then a.Jobs.current=k.job;d.job,d.jobTitle=k.job.roleId,k.job.posTitle..' Â· '..(k.job.employer or'');a.err=b('ĞœÃEÆOYCOZ.')
elseif k.was and a.Jobs.current then
if i.unfit(d,k.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b('õd*H~ZAEWrÁ^qU.')elseif k.r>k.was then ab.promote(k.r)end
end
local bd=ab.war();if bd then bd.served=1 end
ab.f=nil;a.screen=o.S(a.hero)and'place'or'map'local aL;for _,h in ipairs({'blind','leg','arm','eye'})do if not aL and i.has(d,h)and not d.seen1 then aL=h end end
if aL and d.pension then d.seen1=1;ae.push('maimed',{n=u(ai[aL][1])..'.'})end
return true
end)end
end,
[21]=function(ab,G,dw,b,al,aS,a,o)
return function()local k,d=ab.f,a.person;if not k or k.over then return false end
return G.tx(function()local g=k.cid or d.startCid or 1
if k.was and a.Jobs.current then a.Jobs.quit()end
ab.f=nil;a.screen=o.S(a.hero)and'place'or'map'
aS.add(b('Ğ£ÁW Ñ„HBÕ OU.'),true);d.mil=nil
if al.hit((al.sneak(48)))then a.err=b('Ğ¢A]AÌ^qAOGõdRC=ÙFÜÆÿICÉ~M.');a.Politics.addFame(g,-10)
else a.err=b('ÀQÅIDNZPdŞPeEO.');dw.openCase(g,b('ıÕLDØ'),60,40,2)end
return true
end)end
end,
[22]=function(ab,ap,b,cj,b4,B,bG,u,a,o,C)
return function()local k,d=ab.f,a.person
if not k then a.screen=o.S(a.hero)and'place'or'map';return end
a.header(b('Ğ¤'),b(': ')..u(bG[k.r])..b('ãÍÁrsA')..k.n-1 ..b('  3'))B.show('front'..C(3,k.n),8,88,471,330,function()B.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});B.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for F=0,2 do for h=0,6 do B.shape(B.oval(276+h*30+F%2*14,292-F*17,17,9,12),F==1 and 3 or 2)end end
for h=0,3 do local j=262+h*64;B.path({j,246,j+20,206});B.path({j+20,246,j,206});B.path({j-8,232,j+60,222});B.path({j-8,218,j+60,234})end
B.solid(62,224,8,76);B.box(40,252,52,48);B.shape({20,252,66,218,112,252},3)
for h=0,2 do local j=330+h*46;for e=0,3 do B.ball(j+e*5,170-e*15-h*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
B.path({8,196,90,182,180,190,280,178,380,188,471,180})B.path({120,120,128,112,136,118,144,112,152,120});B.path({176,138,182,132,188,137,194,132,200,138})
for p=0,2 do B.path({8,301+p,471,301+p})end;B.lines(8,304,463,22,5)end)local c=322
if k.over then
c=a.wrap(k.home and b('ıPdPÆuZd:RÓZğFKÕFSCäD&.')or b('õWHPSGøBØJCON jÃFA&wÉ=NF T^Òtó'),c,444,26,4)+8
if k.med then c=a.wrap(b('÷PiA^h+N ')..u(cj[k.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b('ı'),ab.home)return
end
c=a.wrap(u(b4[k.n][k.q]),c,444,26,4)+8
a.wrap(k.r>=119 and b('õL+AOUGõTA^×NCÄ.')or b('Ğ§LÕÒA+SAQTGõCSEAEhO.'),c,444,24,2)
a.text(16,520,b('Ğ— ')..d.health..b('ãPí')..ap.craftLevel(d,24),448,18)a.btn(8,552,464,70,ab.fighting()and b('õLÔ[PÍ')or b('õ '),ab.battle)if ab.fighting()then return end
a.btn(8,632,464,54,b('Ğ£A]öôLÕ Ì'),function()a.confirm(b('ıÕLHQ?'),b('Ğ•AKöFNWFB DHhDOÉPï BÑwîÇGĞ•AÉKöFKÖNCi.'),ab.desert,b('Ğ£'))end)
end
end,
[23]=function(G,ap,b,a,T)
return function(cB,cG,bl,aV,cX)
return{cB,function()local d=a.person
if d.cash<bl then a.err=b('ø ')..a.dollars(bl)..'.';return end
if not a.Week.spend(cG)then return end
G.tx(function()d.cash=d.cash-bl
d.stress=T((d.stress or 0)-(aV.n or 0),0,100);d.satiety=T(d.satiety+(aV.s or 0),0,100)
d.energy=T(d.energy+(aV.e or 0),0,100);d.mood=T((d.mood or 60)+(aV.m or 0),0,100)if aV.h then ap.heal(d,aV.h)end
if cX then cX(d)end
a.err=a.err or b('÷JEÎó')end)end}end
end,
[24]=function(G,S,b,a,o,X,T,bn,w,D,cL)
return function(h)local d,g=a.person,o.S(a.hero)local v=g and o.Cities()[g];if v and v.ghost then g,v=nil,nil end
local aa={}local function Q(j)if j and#aa<7 then aa[#aa+1]=j end end
local dk=a.Week.tempo=='hard'and{b('÷Öt OY'),function()G.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢LIOYNC y^Òtó')end}local bO=a.Jobs.current
if h==4 then
Q(dk)if v then
Q(X(b('Àã 1ôãRLÄ -10'),60,0,{n=10,m=6,s=-2}))Q(X(b('Ğ‘ã 1ô 30éoF')..a.dollars(a.Civic.at(4))..b('ãRLÄ -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
Q(X(b('Ğ‘×ã 2ôF')..a.dollars(a.Civic.at(3))..b(' Â·  -15,  +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if v.class>=2 then Q(X(b('Ğ ÃOã 1ô 30éoF')..a.dollars(a.Civic.at(9))..b('ãRLÄ -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
Q(bn(b('ş öfÌ+BÂ·RLÄ -3'),'place',3))else Q(X(b('ÀÓNI Úã 1ôãRLÄ -7'),60,0,{n=7,m=4}))end
Q(cL(b('ıUIYBÂ·RLÄ -12')))
elseif h==3 then
if(d.rations or 0)>0 then Q({b('÷ÑŠÃIÁã ÃI')..d.rations,function()a.UI.eatRation()end})end
if v then
Q(X(b('÷XVã 45éoF')..a.dollars(a.Civic.at(2))..b(' Â·  +42'),45,a.Civic.at(2),{s=42,m=5}))
if v.class>=2 then Q(X(b('Ğ ÃOã 1ô 30éoF')..a.dollars(a.Civic.at(9))..b(' Â·  +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
Q(X(b('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if S.guest and D()-S.guest<6 then a.person.satiety=w(0,a.person.satiety-25);a.err=b('õdŞCjZAÆÑR+SGıòIAKYSAÆd.')else a.err=b('øjZGĞ˜ OîòECØAXÕ&.')end;S.guest=D()end))
Q(bn(b('şÖ+P@e'),'shop'))end
Q(bn(b('Ğ•DIæCT@U:*× +'),'week_plan'))elseif h==2 then
Q(dk)if d.napDay~=D()then Q({b('À Â· 2  Â·  +')..(G.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;G.tx(function()d.napDay=D();d.energy=T(d.energy+(G.cfg.napEnergy or 12),0,100)end);a.err=b('ıBdBT@CoÔ.')end})end
if v and S.cup~=D()then Q(X(b('ş Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()S.cup=D()end))end
Q({b('Ğ›IÈEd'),function()a.Week.advanceTurn(1)end})
Q(cL(b('ıUIYBÕWU')))if g and d.housing~='own'then Q(bn(b('Ğ–ZÁr:Wuİ'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then Q({b('ÀoÇITDEÂ· ÃI')..d.meds,function()a.UI.takeMeds()end})end
Q(bn(b('Ğ§wXMqT M'),'body'))if v then Q(bn(b('ş '),'clinic'))end
if v and S.walk~=D()then Q(X(b('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()S.walk=D()end))end
Q(cL(b('ıUIrDS')))Q(bn(b('ÀMQ[ :*× +'),'week_plan'))end
return aa
end
end,
[25]=function(b,a)
return function(d,h)local _,ev,c1=a.Week.shelterInfo(d)if h==4 then
local n=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b('Ğ§tÍæFt GÀÓC70 tÌEODÁPØC+UCAÎCsXNGøIiB&N ')..n..b('F=ÅöÒÁhtFXFjqp.')..(d.traits and d.traits.shell and b(' şu@yN 2P@U.')or'')
elseif h==3 then return b('÷áIOM[ T@UGĞœUC35:Wu CAeC~MGøXIÑwX~.')elseif h==2 then return b('Ğ‘~HDIØOÿNWuG÷dPRNCf')..a.lower(tostring(ev))..(type(c1)=='number'and', +'..c1 or'')..b('G÷UBY&N Y 32@E56.')end
return b('Ğ—eCOÇÍXÕ&FX~FOq]AÆÙùGĞ DÁ uE+U]:WuF+FO.')end
end,
[26]=function(b,bF,u,a,T,J,eo,dn,an)
return function()local d=a.person
local h=T(a.filter or 4,1,4)a.header(b('şW*zÃArê'),u(bF[h])..': '..dn(d,h)..b('  100'))a.tabs({u(bF[1]),u(bF[2]),u(bF[3]),u(bF[4])})a.box(8,206,464,18);a.ink(10,208,J(460*T(dn(d,h),0,100)/100),14)
local c=a.wrap(an(d,h),232,444,22,4)+8
a.bold(16,c,b('Ğ§wKçNWd:'),448,19);c=c+27
for _,F in ipairs(eo(h))do if c+48<=700 then a.btn(8,c,464,48,F[1],F[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[27]=function(b,s,a,T,J,w,C)
return function(c,bQ)s.sum=T(s.sum,0,w(0,bQ))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(s.sum),448,30,true)local function am(f,F,y,cB,bm)a.btn(8+f*93,c+62+F*54,y,50,cB,bm)end
local function Q(e)return function()s.sum=C(bQ,s.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for F=0,2 do for f=0,2 do local e=tostring(F*3+f+1);am(f,F,89,e,Q(e))end end
am(0,3,89,'0',Q('0'));am(1,3,89,'00',Q('00'));am(2,3,89,b('÷'),function()s.sum=J(s.sum/10)end)
am(3,0,182,b('õÁ'),function()s.sum=bQ end)am(3,1,182,b('À'),function()s.sum=J(bQ/2)end)am(3,2,182,b('ı '),function()s.sum=J(bQ/10)end)am(3,3,182,b('÷'),function()s.sum=0 end)
return c+62+4*54+4
end
end,
[28]=function(G,b,ac,s,Z,a,J,w,C)
return function(g,n)local d=a.person
local _,aB=Z.ensureCityGov(g)n=J(n)if Z.mayorCid~=g or n<1 then return false,b('ø .')end
if n>aB then return false,b('õ îÉDæEN.')end
return G.tx(function()local ay=n/w(1,aB)Z.treasury[g]=aB-n;d.cash=d.cash+n
ac.took=ac.took+n;ac.susp=C(100,ac.susp+s.noise(aB,n))
d.stress=C(100,(d.stress or 0)+4+J(ay*14))if ay>=0.3 then Z.changeApproval(g,-J(ay*20))end
a.err=ay>=0.8 and b('õWÑ„CáJdITGĞ‘JLWYMëÁqXMGıEAM×ÏC&.')
or ay>=0.3 and b('Ğ§t~× SCså[GĞ£MS sLQ sQFAuAy Ñ^Wä[.')or ay>=0.05 and b('ÀHSAT ûtu Ñ„u=üGĞ¤uÆİeCN.')
or b('øwÉiNZGşN[.')a.log(b('ş'),b('õ : ')..a.dollars(n)..'.')return true
end)end
end,
[29]=function(o)
return function(g)local cw,j,c=o.Cities()[g].country,o.xy(o.cityHex(g))local bv={}for h,v in ipairs(o.Cities())do
if v.country~=cw and not v.ghost then
local t,O=o.xy(o.cityHex(h));local q=(t-j)^2+(O-c)^2
local e=bv[v.country]if not e or q<e[2]then bv[v.country]={h,q}end
end
end
local aa={}for _,e in pairs(bv)do aa[#aa+1]=e end
table.sort(aa,function(t,O)return t[2]<O[2]or t[2]==O[2]and t[1]<O[1]end)for h=1,#aa do aa[h]=aa[h][1]end
while#aa>3 do aa[#aa]=nil end
return aa
end
end,
[30]=function(G,b,ad,ac,s,Z,z,a,o,E,J,C,bT,D)
return function(g,h,bs)local d=a.person
if Z.mayorCid~=g or o.S(a.hero)~=g then return false,b('Ğ‘È=EWØÎEeè.')end
if not o.Cities()[bs or 0]then return false,b('Ğ‘ÈËè:@Å DORN.')end
local bw,cc,aR=s.fare(h,g),s.chance(h),ac.took
if d.cash<bw then return false,b('ø ')..a.dollars(bw)..'.'end
if not a.Week.spend(240)then return false,a.err end
return G.tx(function()d.cash=d.cash-bw;d.stress=C(100,(d.stress or 0)+15)local bb=aR>0 and b('ş]ODØ')or b('Ğ‘ÎDErD')local bK,aj=120+J(C(aR,4000000)/4),aR>0 and s.term(g,aR)or 14
local cw=o.Cities()[g].country
if a.Odds.hit(cc)then
s.owe(g,aR)bT(bs)local K=ad.openCase(g,bb,bK,aj,7);if a.Code.grand(g,aR)then K.grand=1 end
ac.fall(b('ĞœÑŞJqÉñï[GøBDXCáJpIöAA+Mh.'))
Z.addFame(g,-60)if aR>0 then z.hunt={cw,aR,D()+25+E(40)}end
if a.Past then a.Past.add(b('ÀyÎ BO&ùW î]f')..o.title(o.Cities()[bs])..', '..a.dollars(aR)..'.',true)end
a.err=b('Ğ“O&ùBKsG')..o.title(o.Cities()[bs])..b(':RVheFDåht~×Gı^hLISFiW.')
a.log(b('À'),a.err)a.screen='place'else
s.owe(g,aR);s.seize()local K=ad.openCase(g,bb,bK,aj,3);if a.Code.grand(g,aR)then K.grand=1 end
ac.fall(b('ĞœÑBAİO&ùPÃCôt~×^.'))
Z.addFame(g,-40)a.err=h==1 and b('ÀÚO&&rYSëdKFÆdqäZFCGıUAsJFLÕÒAW.')
or h==2 and b('Ğ›~íSBÆSIK*HeGıUAsJFLÕÒAW.')or b('úÃ JFKít~× YåJGıUAsJFLÕÒAW.')
a.log(b('À'),a.err)a.screen='place'end
return true
end)end
end,
[31]=function(b,s,Z,z,u,a,o,w,C,L,dp)
return function(g,n)local a0=s.given(g)local ag=w(n>=20 and 1 or 0,L(dp(g,a0+n))-L(dp(g,a0)))
if a0>0 and n<20 then ag=0 end
local en=s.rank(g,a0)z.g[g]=a0+n
Z.addFame(g,ag)if Z.mayorCid==g then Z.changeApproval(g,C(15,L(ag/2)))end
local F=s.rank(g)if F and F~=en then
a.log(b('Ğ‘à~]D'),o.title(o.Cities()[g])..': '..u(F[2])..'.')
if a.Past then a.Past.add(b('Ğœù, ')..o.title(o.Cities()[g])..': '..u(F[2])..'.')end
return ag,F
end
return ag
end
end,
[32]=function(G,a2,b,ac,s,Z,u,P,a,o,J,w,C,L)
return function(g,aH,n)local d=a.person
n=J(n)if n<1 then return false,b('ø .')end
if n>d.cash then return false,b('øCQN@UÎ.')end
local _,aB=Z.ensureCityGov(g)return G.tx(function()d.cash=d.cash-n
local m
if aH=='town'then
Z.treasury[g]=aB+n
if Z.mayorCid==g and ac.took>0 then
local O=C(n,ac.took);ac.susp=w(0,ac.susp-L(40*O/ac.took));ac.took=ac.took-O
m=b('ıUAñïpIWÑ„GĞ‘JLPïqKÁ*Ö.')else m=b('õ îï ÎE')..a.dollars(n)..'.'end
elseif aH=='poor'then
if a.Power then a.Power.honor=a.Power.honor+C(5,1+J(n/200))end
d.mood=C(100,(d.mood or 60)+C(15,3+J(n/100)));d.stress=w(0,(d.stress or 0)-C(12,2+J(n/100)))local d8=J(n/w(0.2,Z.flow(g).wage/60))m=b('ú+V QMë')..a.num(d8)..b('GúL+IÙÊFİD.')
else
local y=s.weeks(g,aH,n)if y>=1 then
local t=Z.acts[g]or{};Z.acts[g]=t
local l=t[aH]t[aH]={w(l and l[1]or 0,y>=26 and 2 or 1),C(104,(l and l[1]>0 and l[2]or 0)+y)}a2.refresh();P.touch()m=b('Ğ¥QMRXF+Sf')..t[aH][2]..'.'
else m=({care=b('şZAoqO&GĞ“O&rpòÊ Ut.'),edu=b('şZAyGøBÁŞCÿÔFYËBÄ.'),clean=b('ÀÓZAÙGÀLÊWyíC~yZ.')})[aH]end
end
local ag,F=s.note(g,n)a.err=m..(ag>0 and b(' Ğ˜ +')..ag..'.'or'')..(F and b(' Ğ¢LIÄf')..u(F[2])..'.'or'')a.log(b('Ğœù'),o.title(o.Cities()[g])..': '..a.dollars(n)..'. '..m)s.sum=0
return true
end)end
end,
[33]=function(b,ac,s,Z,u,P,a,o,w,aY,bC)
return function(g,v)
local k=Z.flow(g)local dl,aB=Z.ensureCityGov(g)local di,ey,aO=Z.cityBudgetNumbers(g)local aX=P.revenue(g)local ax=di-w(0,aX)local bk=k.people+k.firms+k.land
a.header(b('ıUAeè'),o.title(v)..b('ã îÆ')..s.short(aB))
local c=78
a.bold(16,c,b('Àz~M B+Sö ')..s.short(di),448,21);c=c+32
bC(c,b('÷ , ')..aY(dl*0.6),s.short(ax*k.people/bk),a.num(k.work)..b('ôSGKöPW+t ')..a.dollars(k.wage));c=c+50
bC(c,b('÷*+zÇF')..aY(dl*0.25),s.short(ax*k.firms/bk),b('+zÇh')..a.num(v.firms or 0)..b('Fäèöë')..s.short(k.sales));c=c+50
bC(c,b('÷ tAA^V'),s.short(ax*k.land/bk));c=c+28
if aX>0 then bC(c,b('ÀáHAeè'),s.short(aX));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b('Ğ£~M B+Sö ')..s.short(ey),448,21);c=c+32
for _,bf in ipairs(ac.LINES)do
a.card(8,c-4,464,38,function()s.mode,s.arg,s.up='line',bf[1],'flow'end)
a.text(18,c+4,u(bf[2]),270,18);a.bold(300,c+4,s.short(ac.cost(g,bf)),130,19,true);a.bold(448,c+2,'â€º',20,22)c=c+42
end
if aX<0 then bC(c,b('ÀáHAeè'),s.short(-aX));c=c+28 end
if ac.debt>0 and Z.mayorCid==g then bC(c,b('Ğ—Á'),s.short(ac.debtWk or 0));c=c+28 end
a.bold(16,c+4,b('Ğ˜ÚR+SA')..(aO>=0 and'+'or'')..s.short(aO),448,20)end
end,
[34]=function(b,ac,s,Z,dI,u,a,o,bR)
return function(g,v)local bf=bR(s.arg)or ac.LINES[1]local am=bf[1]a.header(u(bf[2]),o.title(v)..b('ã@UA')..ac.level(g,am)..'%')
a.bold(16,80,b('õ ö ')..a.dollars(ac.cost(g,bf)),448,24)local c=124
if ac.cost(g,bf)==0 then c=a.wrap(b('÷dİe BÑwÉQMfğŞURN ZAUAá×VU.'),c,444,24)
else for h,p in ipairs(dI[am])do
local n,aP,af=s.staff(g,am,h)a.card(8,c,464,74)a.bold(18,c+9,u(p[1]),300,20);a.bold(322,c+9,s.short(af),140,20,true)a.text(18,c+42,n and(a.num(n)..b('ôSGÂ·*E')..a.dollars(aP)..b('PR+Sö'))or b('ÿFBÉö'),440,18)
c=c+82
end end
a.wrap(b('÷+ sQBİeC')..a.dollars(Z.flow(g).wage)..b('PR+SöGĞ£NCUFAöhD×NéUó'),c+8,444,24)end
end,
[35]=function(b,ac,s,Z,a,w,bX,a_)
return function(g,v)
local _,aB=Z.ensureCityGov(g)aB=w(0,aB)a.header(b('õÇI îÏ'),b(' îÉ')..a.dollars(aB))local c=a.wrap(ac.took>0 and b('ÛŞCA')..a.dollars(ac.took)..'. '..b('÷ ÿÁ?')or b('÷æ? Ğ§tÍæCX îÏFtÍDCÁ QÇ[.'),80,444,25,3)+8
c=bX(c,aB)local n=s.sum
local ay=n/w(1,aB)a.bold(16,c+6,n<1 and' 'or ay>=0.5 and b('Ğ—iNÇrAOGĞ•DIËBQ?')or ay>=0.15 and b('Ğ—iNÇWe')or ay>=0.03 and b('ĞœÚÔ iNM')or b('ÀYLN[PÍ'),448,19)
a.btn(8,c+38,464,64,n>0 and b('õ ')..a.dollars(n)or b('ø '),function()if n<1 then a.err=b('ø .');return end
a.confirm(b('õ ')..a.dollars(n)..'?',b('ıUAÊFKíÉzBGÀY^WFE')..a.Code.threat(g,ac.took+n)..b('FBOU]CsLÔ.'),a_(function()local au,H=s.steal(g,n);if au then s.sum=0 end;return au,H end),b('õ'))
end)end
end,
[36]=function(cP,b,s,u,a,bR,w,bX,a_)
return function(g,v)local d=a.person
local F=s.rank(g)a.header(b('ÀçLVÈe'),b('  ')..a.dollars(d.cash)..(s.given(g)>0 and b('ãŞCò')..s.short(s.given(g))or''))
if F then a.text(16,112,b('Ğ“erMf')..u(F[2]),448,19)else a.text(16,112,b('Ğ¥YIDFYI[I[:WRÊNCÄ.'),448,19)end
local bV={}for h,I in ipairs(cP)do bV[h]=u(I[2])end
a.tabs(bV)local I=cP[a.filter]local c=a.wrap(u(I[3]),210,444,24,2)+8
c=bX(c,w(0,d.cash))local y=s.weeks(g,I[1],s.sum)if bR(I[1])and s.sum>0 then a.text(16,c+2,y>=1 and b('Ğ¥QMë+Sf')..y or b('øBhe ÑwSFÜdETÔ.'),448,18)end
a.btn(8,c+30,464,62,s.sum>0 and b('ÀçLVÈ')..a.dollars(s.sum)or b('ø '),a_(function()return s.give(g,I[1],s.sum)end))end
end,
[37]=function(b,s,a,ca,w,bX)
return function(g,v)local y,d=s.arg,a.person
if not y or y.e then ca();return end
a.header(a.Great.name(y),b('  ')..a.dollars(d.cash))local c=a.wrap(b('õ[ DHíDM ')..a.dollars(a.Great.total(y.c,y.k))..b('GõAUAjÇ ÁFB sÔPß&@MS.'),80,444,25,3)+8
c=bX(c,w(0,d.cash))a.btn(8,c+20,464,64,s.sum>0 and b('ı ')..a.dollars(s.sum)or b('ø '),function()if s.sum<1 then a.err=b('ø .')elseif a.Great.give(y,s.sum)then ca()end
end)end
end,
[38]=function(b,ac,s,u,a,o,dK,T,a_)
return function(g,v)
local d=a.person
a.header(b('Ğ‘ÈBO&ù'),b('  ')..a.dollars(d.cash)..b('ã  îÏ ')..s.short(ac.took))local c=78
local U=s.havens(g)if#U==0 then a.wrap(b('ıÅ DOP Ñ^éCÉáJÓGĞ‘ÈËè.'),c,444,26);return end
s.to=T(s.to or 1,1,#U)a.bold(16,c,b('ş'),448,20);c=c+30
for h,f in ipairs(U)do
a.card(8,c,464,54,function()s.to=h end)if s.to==h then a.ink(8,c,8,54)end
a.bold(26,c+5,o.title(o.Cities()[f]),430,19);a.text(26,c+29,o.title(o.Countries()[o.Cities()[f].country]),430,16)
c=c+60
end
a.bold(16,c+4,b('ş'),448,20);c=c+34
for h,e in ipairs(dK)do
a.card(8,c,464,92,function()s.way=h end)if s.way==h then a.ink(8,c,8,92)end
local bw=s.fare(h,g)a.bold(26,c+6,u(e[1]),430,19)a.wrapAt(u(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(' ')..s.chance(h)..'% Â· '..(bw>0 and a.dollars(bw)or b('')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b('Ğ‘'),function()local bs=U[s.to]a.confirm(b('Ğ‘?'),o.title(o.Cities()[bs])..'. '..b('Ğ£ ')..s.chance(s.way)..b('%Gı^PLÔ[ÍNRSfiWGĞ•AKöFUAsLÔ.'),a_(function()return s.flee(g,s.way,bs)end),b('Ğ‘'))
end)end
end,
[39]=function(s,Z,P,a,o,cW,ca)
return function()local g=s.mode=='great'and s.arg and s.arg.c or(s.mode=='flow'or s.mode=='line')and(Z.mayorCid>0 and Z.mayorCid or P.cid)or o.S(a.hero)if s.mode=='flow'and s.back and s.back[1]=='town_sum'then g=P.cid or g end
local v=g and o.Cities()[g]
if not v or v.ghost or not cW[s.mode or'']or(s.mode=='steal'or s.mode=='flee')and Z.mayorCid~=g then a.screen=a.hero and o.S(a.hero)and'place'or'map';return end
cW[s.mode](g,v)if a.screen~='purse'then return end
a.bottom(function()if s.mode=='line'and s.up then s.mode,s.up=s.up,nil else ca()end end)
end
end,
[40]=function(a)
return function(a4)a4=a4 or 1
local function F(e,n)return a.roll(a4*131+17,870+e,n)end
local m=F(1,10)local aW=m<=3 and 1 or m<=7 and 2 or 3
local p=F(2,10)
local bx=p<=2 and 1868+F(3,50)or p<=8 and 1920+F(3,75)or 9999
if aW==3 then bx=bx+25 elseif aW==1 then bx=bx-15 end
local d4=not(aW==1 and a.year>=1975)return{harsh=aW,death=a.year<bx,gone=bx,life=d4,top=aW==1 and 21 or aW==2 and 25 or 30,
k=aW==1 and 0.7 or aW==2 and 1 or 1.4,board=aW==1 and 12 or aW==2 and 18 or 25}end
end,
[41]=function(ad,M,a,o,J,by,w,C,D,L)
return function(g,bb,bK,aj,dX)local h=by(bb)
if h then aj=w(aj,h[2])end
local d=a.person
aj=L(aj*(1+0.25*C(4,M.terms)))if d and(d.probation or 0)>D()then aj=aj+w(10,J(aj/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bb,aj)end
local v=o.Cities()[g]local a4=v and v.country or 1
local K=ad.legalCase
if K and K.country==a4 then
if not K.charge:find(bb,1,true)then K.charge=K.charge..', '..a.lower(bb)end
K.fine=K.fine+bK
K.prisonDays=w(K.prisonDays,aj)+J(C(K.prisonDays,aj)/2)else
K={country=a4,cid=g,charge=bb,dueDay=D()+(dX or 3),fine=bK,prisonDays=aj,hasLawyer=false}
ad.legalCase=K
end
if h and h[3]==1 then K.kills=(K.kills or 0)+1 end
if h and h[3]==2 and a.Army and a.Army.war()then K.war=1 end
return K
end
end,
[42]=function(S,ad,M,ae,a,E,by,D)
return function(d,aj,by,K)ad.prisonDays=aj;ad.servedDays=0
d.traits=d.traits or{};d.traits.record=true
ad.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
M.enter(aj)M.kind,M.kills,M.crime,M.co,M.day=by,K.kills,K.charge,K.country,D()M.kill=by=='death'and D()+90+E(60)or nil
M.app,M.beg=nil,nil
ae.push('law_said',{m=K.charge,s=by or S.span(aj),d=aj})
if#ae.q>1 then table.insert(ae.q,1,table.remove(ae.q))end
end
end,
[43]=function(S,b1,b,ad,al,M,a,aq,E,cx,d5,w,C,D,L,aZ)
return function(d,aG)local K=ad.legalCase
local ak=S.law(K.country)
if al.hit((ad.mercy(K)))then
ad.legalCase=nil;al.xp(6)if a.Purse then a.Purse.clear()end
return aZ(aG,b('÷Pd OJf')..K.charge..b('G÷räZÍæCÉKQ[ tëàs.'))
end
local q=L(K.prisonDays*ak.k*S.soft(K)*(0.75+E(50)/100))local cq=S.capital(K,ak)local d2=not d.probation and M.terms==0 and not(d.traits and d.traits.record)if cq and E(100)<=(ak.harsh==3 and 60 or 35)*S.soft(K)+((K.kills or 0)>=2 and 20 or 0)then cx(d,b1,'death',K);return aZ(aG,b('÷*zVjZPdßWL]hî&GĞ•DItëJyqäUó'))end
if ak.life and(q>ak.top*aq or E(100)<=d5(K,ak)*S.soft(K))then cx(d,b1,'life',K);return aZ(aG,b('ÀzVjfKU]CsöUó'))end
q=C(q,ak.top*aq)if d2 and q<=90 and d.cash<K.fine then
ad.legalCase=nil;d.probation=D()+180
return aZ(aG,b('ÀLÄhO:WHŞVÏGÀX~BCÉKQ[F=CyÇ.'))elseif d.cash>=K.fine and q<=21 or K.hasLawyer and q<=120 and a.roll(K.cid,D(),10)<=ad.countryLaw(K.country).courtIndep then
local n=C(d.cash,q<=21 and K.fine or K.fine+q*4)d.cash=d.cash-n;ad.legalCase=nil
return aZ(aG,b('÷ ÚO&Z[ OÑ„^f')..a.dollars(n)..'.')end
cx(d,w(1,q),nil,K)aZ(aG,b('ÀzVjf')..S.span(q)..b(' ö.'))
end
end,
[44]=function(G,S,b,ad,al,M,a,aq,a5,E,w,D,L)
return function(b_)local d=a.person
if M.app then return false,b('Ğ–JyŞCOYS.')end
if not M.kind and D()-(M.day or-99)>31 then return false,b('Ğœ[ùëJy*HÁ.')end
local aI=S.appealFee(b_)if d.cash<aI then return false,b('ø ')..a.dollars(aI)..'.'end
return G.tx(function()
d.cash=d.cash-aI;M.app=1
local n=S.appealOdds(b_)if not al.hit(n)then a.err=b('Ğ–Jy YuZGĞ‘BOÊFİL^.');a.log(b('÷'),a.err);return true end
local ak=S.law(M.co)
if M.kind=='death'and ak.life then M.kind,M.kill='life',nil;a.err=b('şIiUZAKUÏ söUt.');a.log(b('÷'),a.err)elseif M.kind then a5(L(ak.top*aq*0.8),b('ÛWR=Z@ÅWHf')..S.span(L(ak.top*aq*0.8))..'.')
else local q=w(1,L(ad.prisonDays*(0.45+E(30)/100)));a5(q,b('ÛWWêOZWHGúDJÓf')..S.span(q)..'.')end
return true
end)end
end,
[45]=function(G,S,b,ad,al,M,a,aq,a5,J,w,D)
return function()if M.beg and D()-M.beg<180 then return false,b('ÀHUôMö OPr~Gı@E+öÿÎf').. 180-(D()-M.beg)..'.'end
return G.tx(function()M.beg=D()if not al.hit(S.begOdds())then a.err=b('úNfûĞ dYUüGĞ‘æC*pC&ÎEN.');return true end
if M.kind=='death'then M.kind,M.kill='life',nil;a.err=b('À^ZV&:PÃEîAKU]CsöUó');a.log(b('÷'),a.err)elseif M.kind=='life'then a5(15*aq,b('À^ZV&:PÃEKU]EáJÓI15 N.'))
else a5(w(1,J(ad.prisonDays/2)),b('À^ZV&fáQêWHíêOÿÁPØó'))end
return true
end)end
end,
[46]=function(b1,b,ad,M,ae,a,aq,a5,E,w,D,L,aZ)
return function(d,aG)if M.kind then ad.prisonDays=b1 end
if M.kill then
if D()>=M.kill-1 and not M.eve and not a.noEvents then M.eve=1;ae.push('law_eve',{})end
if D()>=M.kill and not(ae.q[1]and ae.q[1].k=='law_eve')then
M.kill=nil
if E(100)<=8 then M.kind='life';aZ(aG,b('øBONCzÁ ËLFs[qÕ ğfîIYUUGĞ¢LIÑwKU]ó'));return end
d.alive=false;d.health=0;d.deathCause='verdict';ad.prisonDays=0
ad.checkDeathBio()return
end
end
if M.served%90==0 and M.served>0 and E(28)==1 and M.kind~='death'then
if M.kind=='life'then a5(20*aq,b('Ğ&DfKU]CiUZAÊùQöİ~i.'))
elseif(M.kills or 0)>0 then a5(w(1,L(ad.prisonDays*0.8)),b('Ğ&D:WH DJëÇöôDIeó'))else a5(ad.prisonDays<aq and 1 or L(ad.prisonDays*0.6),b('Ğ&D:P DOÉO&FHAêOÿö.'))end
if aG then aG.stopReason=a.err end
end
end
end,
[47]=function(S,b,M,a,b6,D)
return function()if not a.jailed()then b6();return end
a.header(b('Ğ–JyqäU'),S.left())local c=a.wrap(b('ÀzVjf')..(M.crime or b(''))..'. '..(M.kind=='death'and b('÷L= î.')or M.kind=='life'and b('ÀçU]CsöUó')or S.span(M.total)..'.'),76,444,25,3)+10
local function a_(bm)return function()local au,H=bm();if not au then a.err=H end end end
a.bold(16,c,b('úJVÈzVj'),448,20)local c8=not M.kind and D()-(M.day or-99)>31
c=a.wrap(M.app and b('Ğ–JyŞCOYSFehORCLÔ.')or c8 and b('Ğ–JyÍLÔP*LÄh[ùGú*HÁ.')
or b('úÆKTGĞ£:WHßeCØFîIUöëKU]FKU]CÆH.'),c+28,444,23)+6
if not M.app and not c8 then
a.btn(8,c,464,56,b('úÏhØQã ')..a.dollars(S.appealFee())..' Â· '..S.appealOdds()..'%',a_(function()return S.appeal()end))
a.btn(8,c+62,464,56,b('Ğ—=UMhÂ· ')..a.dollars(S.appealFee(true))..' Â· '..S.appealOdds(true)..'%',a_(function()return S.appeal(true)end));c=c+128
end
a.bold(16,c,b('ÀHÖEKZV&'),448,20)c=a.wrap(b('Ğ‘ÌQ]FOPr~GÀ^Úö YUÏC~FÃ]DFØUÏCdAAyåCY]UW O].'),c+28,444,23)+6
a.btn(8,c,464,56,b('øpÈäUCÂ· ')..S.begOdds()..'%',a_(S.beg));c=c+70
a.bold(16,c,b('ıÓH]CÓyçU'),448,20)local O=S.board()-M.served
c=a.wrap(M.kind=='death'and b('ÀzVjÁÏß îA^pRCN.')or O>0 and b('ş^pPNPdôLÕf')..S.span(O)..'.'or b('ş^pİYVBdPQ.'),c+28,444,23)+6
if O<=0 then a.btn(8,c,464,56,b('ÀHÖÓH]'),a_(M.parole))end
a.bottom(b6)end
end,
[48]=function(S,b,u,a,o,aq,b6,w,C,L)
return function()local a4=o.C(a.hero)local ak=S.law(a4)a.header(b('Ğ£XVÏh~'),o.title(o.Countries()[a4]or{})or'')
local c=a.wrap((ak.harsh==1 and b('ìuéğG')or ak.harsh==2 and b('ìu yÏG')or b('ìuWHÄG'))..(ak.death and b('÷L= îIÃfBDØ')..(ak.harsh==1 and b('RÌæğôSV')or'')..b('FÕLDEPï')..(ak.harsh==3 and b('qOPhîÏG')or'. ')or b('÷L]hîANG'))
..(ak.life and b('Ğ•DIKU]G')or b('ÀçU]ENG'))..b('÷i@XWHf')..S.span(ak.top*aq)..'.',74,444,24)+10
local g=o.S(a.hero)or 1
local bE=(a.Civic.meanWeeklyWage(o.Cities()[g])or 40)
local ep={{{'ĞœSTßO'},12},{{'şOBE^^'},270},{{'Ğ“Á'},500},{{'õjÁÏRJÁ'},6*aq},{{'Ğ£'},15*aq},{{'õÇAÆKD'},2*aq},{{'À~K]CS'},300},{{'ıÕLDØ'},2*aq},
{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bE*52),'Treasury: taking '..a.money(bE*52)},S.theft(g,bE*52)},{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bE*5200),'Treasury: taking '..a.money(bE*5200)},S.theft(g,bE*5200)},}for _,F in ipairs(ep)do
a.text(16,c,u(F[1]),270,18);a.bold(290,c,'~ '..S.span(C(ak.top*aq,w(1,L(F[2]*ak.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b('õeWH@oCÆNñGøÌæESWàÊöGÀz=&FØQFIAØO@UÎWêOÿöGĞ—BO&ù@SEDNfLÕRÌæEN ÎEsHöFÌA&wÉK.'),c+6,444,22)
a.bottom(b6)end
end,
[49]=function(G,S,b,ad,al,a,D)
return function(K,c)local d=a.person
local t,O,aJ=S.range(K)a.card(8,c,464,118)a.bold(16,c+8,b('ı: ')..K.charge,444,19)a.text(16,c+36,b('÷: ')..(t>=O and S.span(O)or S.span(t)..' â€“ '..S.span(O))..(O<=30 and b('  Ñ„ ')..a.dollars(K.fine)or''),444,17)
a.text(16,c+60,aJ=='death'and b('õçÆL= î')or aJ=='life'and b('õçÜKU]')or b('ÛéLBÉHM'),444,17)local q=K.dueDay-D()
a.text(16,c+86,K.absent and b('ÓU s]F^RS')or q>0 and b('  ')..q..b(' .')or b('  Á'),444,17)c=c+126
if not K.hasLawyer then
local function c5(b_)return function()
local n=S.fee(K,b_)if d.cash<n then a.err=b('ø ')..a.dollars(n)..'.';return end
G.tx(function()d.cash=d.cash-n;K.hasLawyer=true;K.star=b_ and 1 or nil end)end end
a.btn(8,c,228,58,b('Ğ Â· ')..a.money(S.fee(K)),c5());a.btn(244,c,228,58,b('Ğ˜ÃÏhÂ· ')..a.money(S.fee(K,true)),c5(true))
local h=a.Kin and a.Kin.lawyer()if h then c=c+64;a.btn(8,c,464,58,(h.f and b('ìÿMM@F')or b('ìÿMMWF'))..h.n..b(' Â· '),function()a.Kin.defend(K,h)end)end
elseif K.kin then a.text(16,c+16,K.kin..b('ôMN@SEE]iqÉLÁ@UÎ.'),448,18)
else a.text(16,c+16,K.star and b('Ğ—=UMhØQÒM*H.')or b('ĞØQİYVM[ß d+&ö.'),448,18)end
c=c+64
if ad.defend and not K.speech then a.btn(8,c,464,58,b('À~YVÖIi^ã 2ô'),ad.defend);c=c+66 end
local d7,ed=ad.mercy(K);a.text(16,c,b('úö: ')..d7..b('  100 Â· ')..al.why(ed,2),448,15)return c+24
end
end,
[50]=function(a2,dx,b,i,aS,ae,u,a,o,aT,dP,cA,a8,eB)
return function(y)y.e=a.year;dP(y)if y.me>=25 then y.nm=a.person.name;cA(y.c,25);eB(a.person,20,-15);if aS then aS.add(b('ıáHUf')..u(aT[y.k][1])..', '..a8(y.c)..b('GøBMCÊC.'))end end
a.log(b('õST DHT'),i.name(y)..', '..a8(y.c)..b('fYåGĞ¢LIÌI')..u(aT[y.k][3])..'.')dx.news=i.name(y)..': '..a8(y.c);a.layerKey=nil;a2.refresh()if o.S(a.hero)==y.c then ae.push('gw_open',{n=u(aT[y.k][1]),c=y.c})end
end
end,
[51]=function(G,ap,b,ae,u,a,o,aT,aE,E,D,cK,a8)
return function(y)local d=a.person
if o.S(a.hero)~=y.c then a.err=b('÷HíİeC')..a8(y.c)..'.';return false end
if y.day==D()then a.err=b('÷UBCYOY=.');return false end
if d.energy<30 then a.err=b('øÜ30Í~HD.');return false end
if not aE.spend(300)then return false end
return G.tx(function()y.day=D();d.energy=d.energy-26;local aP=6+o.Cities()[y.c].class;d.cash=d.cash+aP;y.me=y.me+1;ap.gainCraft(d,4,1)
a.err=b('÷  : +')..a.dollars(aP)..'. '..u(({{'ÛrçZADEUùÈğhA~oPïÙfKRWJ Á.'},{'ÀHORpVJWXùCÃEKp.'},{'÷ ÌVPÜÓ+&heGúéNÍSÁ.'}})[E(3)])
cK(y,1.5);if E(5)==1 then ae.push('gw_'..({'find','risk','song'})[E(3)],{c=y.c,n=u(aT[y.k][1])})end
return true
end)end
end,
[52]=function(G,V,b,i,a,cA,cK)
return function(g,h)local d=a.person
local cE=a.Politics and a.Politics.mayorCid==g
if#V.list>0 then for _,y in ipairs(V.list)do if y.c==g and not y.e then a.err=b('Ğ“eŞCDHMGıCSğCDHAO uRCKN.');return false end end end
if not cE and a.Politics and a.Politics.getFame(g)<25 then a.err=b('õdPöFÚBÔ Q:RÆÃ]DI25.');return false end
if d.cash<i.COST then a.err=b('ÀHqLÄP]f')..a.dollars(i.COST)..'.';return false end
return G.tx(function()d.cash=d.cash-i.COST;local y=i.start(g,h,true);y.me=15;cK(y,12);cA(g,8);a.err=b('Ğ§LÁ*oÙGÀLÄhX sZAÄ.');return true end)end
end,
[53]=function(V,b,i,dF,u,a,o,aT,J,C,bB,D,ej,a8)
return function()
local g,d=o.S(a.hero),a.person
if g and o.Cities()[g].ghost then g=nil end
a.header(b('õSğCDHğ'),b('FwáÁ[ëT'))for h,y in ipairs({'dam','light','crane','mast','star','stat','park'})do i.sign(y,42+(h-1)*66,122,ej)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜ÔqDÇ'),b('À')})if i.sel and V.list[i.sel]then
local y=V.list[i.sel]a.bold(16,212,i.name(y),448,22);a.text(16,242,a8(y.c)..(y.e and b('ã Yåw ')..y.e or b('ãRQE ')..y.y),448,18)
a.bar(272,b('Ğ“'),y.e and 100 or C(99,J(y.p/bB(y)*100)),100)local c=a.wrap(b('ıÁ: ')..u(aT[y.k][3])..b('Gõ[ DHTf')..a.Purse.short(i.total(y.c,y.k))..b('. õ  ')..y.me..(y.me>=25 and b('GĞ˜ÍNëMó')or b('  25Fy rJEÆM.')),306,444,26)+10
if not y.e then
a.btn(8,c,464,60,b('úOYÈUã 5ô'),function()i.work(y)end)a.btn(8,c+68,464,60,b('ıÈUÎëDHË'),function()a.Purse.go('great',y)end)end
a.btn(8,c+136,464,60,b('ÀîÈÆT'),function()a.sel,a.center,a.layerKey=y.h,y.h,nil;a.screen='map'end)
a.bottom(function()i.sel=nil end);return
end
if a.filter==1 then
if#V.list==0 then a.wrap(b('ÀêB&w&ÎESÚEÉDHMGĞ Pİ~-BBCLÁ[ DO=FBçÜ+çÖi^.'),220,444,26)end
local t,O=a.pager(620,#V.list,6)for h=t,O do local y=V.list[#V.list+1-h];local c=208+(h-t)*67
a.card(8,c,464,61,function()i.sel=#V.list+1-h end)a.bold(20,c+7,i.name(y),440,19);a.text(20,c+34,a8(y.c)..' Â· '..(y.e and b(' ')..y.e or b('YVEÆ')..C(99,J(y.p/bB(y)*100))..'%'),440,17)end
elseif not g then a.wrap(b('À+àÈ=EeFBÎEÌIN.'),220,444,26)else
local c=a.wrap(a8(g)..b('GĞ§LAAK àÊNCÄf$600G÷i DHË àÊöİeqDOÆ~-zGĞ‘DFÌAKÚQ.'),210,444,24)+6
i.c=i.c and i.c.d==D()and i.c.i==g and i.c.n==#V.list and i.c or(function()local aM={};for _,h in ipairs(dF)do if i.fits(g,h)then aM[#aM+1]=h end end;return{d=D(),i=g,n=#V.list,l=aM}end)()for _,h in ipairs(i.c.l)do if c<650 then a.btn(8,c,464,44,u(aT[h][1]),function()
a.confirm(u(aT[h][1])..'?',b('Ğ“e ÑwèDf')..u(aT[h][3])..b('Gõ[ DHíDM ')..a.Purse.short(i.total(g,h))..b('G÷Pd BLA')..a.dollars(i.COST)..'.',function()if i.propose(g,h)then i.sel=#V.list end end,b('À'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[54]=function(b,a,o,E)
return function()local aM,bI,bZ,as={},nil,nil,0
for h,v in ipairs(o.Cities())do if not v.ghost then aM[#aM+1]=h;as=as+v.pop;if not bI or v.pop>o.Cities()[bI].pop then bI=h end;if not bZ or v.pop<o.Cities()[bZ].pop then bZ=h end end end
local function cI(h)return o.title(o.Cities()[h])end
local e=E(6)if e==1 then return b('÷iCæCÃEÆTf')..cI(bI)..', '..a.num(o.Cities()[bI].pop)..b(' .')end
if e==2 then return cI(bZ)..b('fÌIÔPÎE')..a.num(o.Cities()[bZ].pop)..b('ôSVFAC=öF ÑwyT.')end
if e==3 then local n=o.country(a.hero);local f=0;for _,h in ipairs(n.ids)do if a.Prison.has(h)then f=f+1 end end;return b('Ğ¢ötPPhDOf')..f..b('GúDJÏCeBYOö ÓÁÏÒè.')end
if e==4 then return b('õEÁ Ñ^éCÔ ')..a.num(as)..b('ôSVGÛ ~o R.')end
local t=aM[E(#aM)];local v=o.Cities()[t]if e==5 and v.now>0 then return cI(t)..b('WàM[PYôtf')..a.lower(o.product(v,1))..'.'end
local n=0;for _ in pairs(a.Doom.hits())do n=n+1 end
return n>0 and b('Ğ“eVFLÍæöÍ+ëÊ*iÇf')..n..'.'or b('÷zAVjÇ:WiCñÏCzN*ÔPİNFÜÆ+öÿ@U.')
end
end,
[55]=function(G,ap,b,i,z,a,E,J,C)
return function(r,ea)local t,d,be=z.a[r],a.person,i.fee()if not be then a.err=b('úöBELBÉáQ[.');return false end
local dg=t.p*(1+be/1000)local l=z.own[r]or{n=0,b=0}local n=C(J(C(ea,d.cash)*100/dg),J(800000/t.p)-l.n)
if n<1 then a.err=b('øCQN@CÆ~ïFZADæEiRCäèÔ.');return false end
return G.tx(function()local f=C(d.cash,math.ceil(n*dg/100));d.cash=d.cash-f;l.n=l.n+n;l.b=l.b+f;z.own[r]=l
a.err=b('ş: ')..n..b(' .  ')..a.dollars(f)..'.';ap.gainCraft(d,11,E(4)==1 and 1 or 0);return true
end)end
end,
[56]=function(G,b,i,z,a,J,w,L)
return function(r,ay)local t,d,l,be=z.a[r],a.person,z.own[r],i.fee()if not be or not l or l.n<1 then a.err=b('ÀHÈdRS.');return false end
return G.tx(function()local n=ay and w(1,J(l.n*ay))or l.n;local ax=J(n*t.p*(1-be/1000)/100);local bk=L(l.b*n/l.n)d.cash=d.cash+ax;l.n=l.n-n;l.b=l.b-bk;if l.n<1 then z.own[r]=nil end
a.err=b('ÀH×EB')..a.dollars(ax)..(ax>=bk and b(',  ')or b(',  '))..a.dollars(math.abs(ax-bk))..'.';return true
end)end
end,
[57]=function(G,b,i,z,a,L)
return function(k,cf)local y=i.worth(k)if k.illegal then a.err=b('À~KÏhùëRCLÔ.');return false end
if y<5000 then a.err=b('Ğ‘BLÁ@SEY $5000GõCNë')..a.dollars(y)..'.';return false end
local e=z.ipo[k.id]or{s=0,m=60}if e.s+cf>80 then a.err=b('Ğ‘æC80%*HÈS.');return false end
return G.tx(function()local ax=L(y*cf/100*0.92);a.person.cash=a.person.cash+ax;e.s=e.s+cf;z.ipo[k.id]=e
a.err=b('Û OÁ[Gõi ')..a.dollars(ax)..'.'a.log(b('Ğ‘'),k.name..b(':*H×Eùh')..e.s..'%.');if a.Past and e.s==cf then a.Past.add(k.name..b('PEÆ.'),true)end;return true
end)end
end,
[58]=function(b,i,z,a,o,cn,cr,cs,J,D,aY)
return function(r)local t,d,be,l=z.a[r],a.person,i.fee(),z.own[r]a.header(i.name(t),cn(t))a.bold(16,82,cr(t.p),200,28);a.text(230,90,b(' ù ')..aY(t),230,18)a.box(14,124,452,130);cs(t,20,132,440,114)a.text(16,264,l and(b('Ğ£  ')..l.n..b(' .  ')..a.dollars(J(l.n*t.p/100))..b('FsàUE')..a.dollars(l.b))or b('Ğ£PdÒğRN'),448,18)
a.text(16,290,be and b('ş^péLB')..be/10 ..'%'or b('Ğ‘BÍæİeèGúöBÉjVQ.'),448,17)local c=318
if t.k=='co'then c=a.wrap(i.seen(t),c,444,24,3)+6
a.btn(8,406,228,50,b('ÀÓYNIs~ã 2ô'),function()i.look(r)end)if t.x and t.r==0 and t.s and D()-t.s<=120 then a.btn(244,406,228,50,b('Ğ dîÈN'),function()i.expose(r)end)else a.btn(244,406,228,50,b('Ğ“CÑwÆT'),function()local f=o.cityHex(t.c);a.center,a.sel,a.layerKey=f,f,nil;a.screen='map'end)end
end
for h,H in ipairs({25,100,500})do a.btn(8+(h-1)*156,470,152,54,b('ø ')..a.dollars(H),function()i.buy(r,H)end)end
a.btn(8,530,464,50,b('şÖÆÁf')..a.dollars(d.cash),function()a.confirm(b('õçÖÁ?'),b('Ğ•DIAQÖBZÁÍNRtFKíÉäèMó'),function()i.buy(r,d.cash)end,b('ş'))end)
if l then a.btn(8,590,228,54,b('ÀHÈKVo'),function()i.sell(r,0.5)end);a.btn(244,590,228,54,b('ÀHÈÁ'),function()i.sell(r)end)end
a.bottom(function()z.i=nil end)end
end,
[59]=function(b,i,z,a,cn,cr,cs,dW,d_,J,D,aY,L)
return function()d_()if z.i and z.a[z.i]then return dW(z.i)end
a.header(b('Ğ‘'),b('ùFsFJö'))local af=0;for r,l in pairs(z.own)do if z.a[r]then af=af+J(l.n*z.a[r].p/100)end end
a.bold(16,80,b('õAADÇ ')..a.dollars(af),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local t,O=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b('şÚBPdÍN s~ ZAoFDIÎEçÜäÈöGıUAOFQEzö*zÁ[@SM[FBæCKVo YÈd]fXÇ.'),220,444,26)end
for h=t,O do local k=a.Biz.firms[h];local e=z.ipo[k.id]a.card(8,c,464,130);a.bold(20,c+8,k.name,440,19)a.text(20,c+36,b('ıSEDM ')..a.dollars(i.worth(k))..(e and b(' Â·  ù ')..e.s..b('%ãRDHUC')..e.m or''),440,17)
for N,m in ipairs({10,25,40})do a.btn(16+(N-1)*112,c+70,106,50,m..'%',function()a.confirm(b('ÀHÈùf')..m..'%?',b('õ ')..a.dollars(L(i.worth(k)*m/100*0.92))..b('GĞ­BDIzANŞ~Öö TöR+Sö.'),function()i.issue(k,m)end,b('õ'))end)end
if e then a.btn(352,c+70,112,50,b('õ'),function()a.confirm(b('ÛËÖù?'),a.dollars(L(i.worth(k)*e.s/100*1.1))..'.',function()i.buyback(k)end,b('õ'))end)end
c=c+138 end
a.bottom(a.back);return
end
local U={}for r,t in ipairs(z.a)do if a.filter==1 or z.own[r]then U[#U+1]=r end end
if#U==0 then a.wrap(b('Ğ‘ríNG÷iCKÏfÓèDUÏhsÁ.'),220,444,26)end
local t,O=a.pager(628,#U,6)
for h=t,O do local r=U[h];local e=z.a[r];local c=200+(h-t)*66
a.card(8,c,464,61,function()z.i=r end)a.bold(18,c+7,i.name(e),250,18);a.text(18,c+34,z.own[r]and b('  ')..z.own[r].n..' Â· '..a.dollars(J(z.own[r].n*e.p/100))or cn(e),262,15)
cs(e,286,c+10,76,40);a.bold(374,c+8,cr(e.p),94,17);a.text(374,c+34,aY(e),90,16)end
if z.news and D()-z.news.d<14 then a.text(16,602,z.news.s,448,16)end
a.bottom(a.back)end
end,
[60]=function(du,a2,b,i,ck,P,a,o,T,bJ,C,eA)
return function(g,l,A,n)local v,p,e=o.Cities()[g],nil,l.q or 8
n=n or bJ(l.g);p=a2.econState(v).id
local a9,dr,an=78,2,nil
local function Q(q,eq,b9)a9=a9+q;if-q>dr then dr,an=-q,b(eq,b9)end end
Q(i.level(l,A)[3],'Ñ†ĞµĞ½Ğ° Ğ¾Ñ‚Ğ¿ÑƒĞ³Ğ¸Ğ²Ğ°ĞµÑ‚','the price scares people')if e>=8 then Q(C(8,(e-7)*3))else Q((e-8)*6,'Ğ·Ğ´Ğ°Ğ½Ğ¸Ğµ Ğ²ĞµÑ‚ÑˆĞ°ĞµÑ‚','the building is run down')end
if p=='boom'then Q(A==1 and 5 or 9)elseif p=='decline'then Q(({-6,-15,-24,-12,-19,-14,-22})[A],'Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ ÑĞ¿Ğ°Ğ´','the town is in decline')end
local df=eA(g,A)-(v.class or 1)*du[A]if df>0 then Q(-C(45,df*(A==1 and 2 or 5)),'ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½Ğµ Ğ½ÑƒĞ¶Ğ½Ğ¾','more than the town needs')end
local r=i.where(g,l);local bW=r and P.address(g,r)or 1
if A==1 then Q(6)elseif A~=6 then Q(bW>=1.2 and 4 or bW>1 and 0 or-9,'Ğ¼ĞµÑÑ‚Ğ¾ Ğ³Ğ»ÑƒÑ…Ğ¾Ğµ','an out-of-the-way place')end
if A==7 then Q(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'Ğ½Ğµ ÑĞµĞ·Ğ¾Ğ½','out of season')end
if(n[6]or 0)>0 and(A==1 or A==7)then Q(-14,'Ğ²Ğ½Ğ¸Ğ·Ñƒ Ğ³Ñ€ĞµĞ¼ÑÑ‚ ÑÑ‚Ğ°Ğ½ĞºĞ¸','machines rattle below')end
if l.add then Q(-8,'Ğ½Ğ°Ğ²ĞµÑ€Ñ…Ñƒ ÑÑ‚Ñ€Ğ¾Ğ¹ĞºĞ°','building work above')end
if A~=1 and not l.mg and l.k~='home'and(i.needsMan(l)or o.S(a.hero)~=g)then Q(-24,'Ğ½ĞµĞºĞ¾Ğ¼Ñƒ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ°','nobody runs the place')end
if l.mg then Q(ck[l.mg.t][3])end
return T(a9,5,100),an
end
end,
[61]=function(b,dD,i,a,T,bJ,J,w,C,L)
return function(g,l,d)local n,R,as,af=bJ(l.g),l.z or{},0,0
for A=1,7 do
if n[A]then
local a9,bg=i.fill(g,l,A,n),R[A]or(l.z and 10)or l.oc or 70
local q=a9-bg
R[A]=T(bg+(q>0 and C(q,w(2,J(q/6)))or w(q,-w(2,J(-q/5)))),0,100)as=as+n[A];af=af+R[A]*n[A]else R[A]=nil end
end
l.z=R;l.oc=as>0 and L(af/as)or 0
if a.Scene.dice(40)==1 then l.q=w(1,(l.q or 8)-1);if l.q==4 then a.log(b('ı'),i.name(l)..b('fÁßåFZùPjQGøU tu.'))end end
local H=l.mg
if not H then return end
if H.t>=2 and(l.q or 8)<=7 then local f=i.fixCost(g,l);if d.cash>=f*2 then d.cash=d.cash-f;l.q=10;a.log(b('ı'),i.name(l)..b('fOöÿhKoZßåqpJWÁF')..a.dollars(f)..'.')end end
if H.t==1 and a.Scene.dice(45)==1 then local f=w(5,L(w(0,i.income(g,l))*2));d.cash=d.cash-C(w(0,d.cash),f);a.log(b('ı'),i.name(l)..b(':P TCÉQN ')..a.dollars(f)..b('G÷eİVjMFw.'))end
if H.t==3 and J((a.elapsed or 0)/7)%4==0 then
l.pr=l.pr or{}for A=1,7 do if n[A]then
local bv,aJ=0,-1
for h=-1,1 do l.pr[A]=h;local W=dD[h][2]*i.fill(g,l,A,n);if W>aJ then bv,aJ=h,W end end
l.pr[A]=bv
end end
end
end
end,
[62]=function(G,b,i,cl,P,a,L)
return function(g,r,k,h,A,as)local I,l=i.grid(g,r)if not I or not I[k]then return false end
if not i.fit(g,A)then a.err=b('ı ÑÚEeWÙ^éJ.');return false end
if A==6 and k>1 then a.err=b('÷×ADÇÒæEÆL^ Ñó');return false end
local n,cF=0,0
for e,F in ipairs(I)do for N,j in ipairs(F)do local c6=e==k and(as or N==h);if c6 and math.abs(j)~=A then n=n+1 end;if j==cl and not c6 then cF=cF+1 end end end
if n==0 then return false end
if l.k=='home'and cF==0 then a.err=b('úïß^Q áC:PÒÔ Áó');return false end
local aI=n*i.fitCost(g,A,l)if a.person.cash<aI then a.err=b('ø ')..a.dollars(aI)..'.';return false end
return G.tx(function()a.person.cash=a.person.cash-aI
for N=1,3 do if as or N==h then if math.abs(I[k][N])~=A then I[k][N]=-A end end end
l.c=(l.c or 0)+L(aI/2);P.touch();return true
end)end
end,
[63]=function(cl,a,cO)
return function(j,c,y,x,A,eD)a.box(j,c,y,x)local t=math.abs(A)if A<0 then for e=1,5 do a.line(j+e*22,c+x,j+e*22+18,c)end;a.cut(j+6,c+x/2-13,y-12,26)elseif t==1 or t==7 or t==cl then for e=0,2 do a.box(j+16+e*42,c+6,22,15);a.line(j+27+e*42,c+6,j+27+e*42,c+21)end
elseif t==5 then a.box(j+8,c+5,y-16,16);for e=1,7 do a.line(j+8+e*16,c+5,j+8+e*16,c+21)end
elseif t==6 then for e=0,3 do a.line(j+10+e*32,c+21,j+10+e*32,c+6);a.line(j+10+e*32,c+6,j+42+e*32,c+21)end
elseif t<8 then for e=0,7 do if e%2==0 then a.ink(j+8+e*16,c+5,16,8)else a.box(j+8+e*16,c+5,17,8)end end;a.line(j+8,c+21,j+y-8,c+21)end
a.text(j+3,c+x-25,cO(t),y-6,16,true)end
end,
[64]=function(b,i,u,dJ,a,o,dT,J,C)
return function()local g,r=i.at and i.at[1],i.at and i.at[2]local I,l=nil,nil
if g then I,l=i.grid(g,r)end
if not I then a.screen='town';return end
i.f=C(i.f or 1,#I)a.header(l.k=='home'and b('÷Ø@^*EÑi')or l.k=='rent'and b('ı~Ï@^')or i.name(l),o.title(o.Cities()[g])..b('ã B+Sö ')..a.dollars(i.income(g,l)))
local x=58;local aJ=96+(5-#I)*x/2
a.ink(16,aJ-8,448,5)for k=#I,1,-1 do local c=aJ+(#I-k)*x
for h=1,3 do local j=20+(h-1)*147
dT(j,c,146,x,I[k][h],k==1)if i.f==k and(i.all or i.k==h)then a.box(j+2,c+2,142,x-4);a.box(j+3,c+3,140,x-6)end
a.hit(j,c,146,x,function()if i.f==k and i.k==h then i.all=not i.all end;i.f,i.k=k,h end,b('Ğ­ ')..k)
end
end
a.ink(6,aJ+#I*x,468,4)a.text(16,398,(i.all and b('Ğ­ ')..i.f or b('Ğ­ ')..i.f..b('F^QB')..i.k)..b('GÀVj]C=Q:PÌIÑ ZA^Q.'),448,16)for A=1,8 do local j,c=8+(A-1)%2*236,424+J((A-1)/2)*50
a.btn(j,c,228,45,u(dJ[A][1])..' Â· '..a.dollars(i.fitCost(g,A,l)*(i.all and 3 or 1)),function()i.set(g,r,i.f,i.k,A,i.all)end)end
local t=l.add
a.btn(8,628,228,50,t and t.ct and b('÷ Ñ: ')..t.w..b(' ')or t and b('Ğ­:  ö')or#I>=i.maxFloors(g)and b('ÛCÉOö')or b('Ğ­ã êXE')..a.dollars(i.floorCost(g,I,l)),function()i.addFloor(g,r)end)
a.btn(244,628,228,50,b('ı~qZù'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[65]=function(G,a2,b,i,u,P,a,o,bJ,w,C,L,cO)
return function()local g,r=i.at and i.at[1],i.at and i.at[2]local I,l=nil,nil
if g then I,l=i.grid(g,r)end
if not I then a.screen='town';return end
local v,n,e=o.Cities()[g],bJ(I),l.q or 8
local d3,aP=i.keep(g,l,n)a.header(i.name(l),b(' ö ')..a.dollars(i.income(g,l))..b('FO~ŞCÄU'))local c,cz=70,0;for A=1,7 do if n[A]then cz=cz+1 end end
local cN=cz<=5
for A=1,7 do if n[A]then
local bg,dc=i.busy(l,A),i.level(l,A)local a9,an=i.fill(g,l,A,n)local x,dZ=cN and 78 or 56,i.figure(A,n[A],bg)local bT=a9>bg+1 and b('Á')or a9<bg-1 and b('')or nil
an=an and a9<80 and an or nil
a.card(8,c,464,x)a.bold(18,c+4,cO(A)..' Â· '..a.dollars(L(i.take1(g,l,A,dc[2]*bg/100,n))),318,18)
a.text(18,c+29,b(' ')..bg..'% Â· '..dZ..(not cN and an and' Â· '..an or''),318,16)if cN then a.text(18,c+51,(bT and(bT..(an and', 'or''))or'')..(an or not bT and b('Á ')or''),318,16)end
a.btn(342,c+5,124,46,b('ù ')..u(dc[1]),function()G.tx(function()
local h=l.pr and l.pr[A]or l.rl or 0;l.pr=l.pr or{};if l.rl then for j=1,7 do l.pr[j]=l.pr[j]or l.rl end;l.rl=nil end
l.pr[A]=h==1 and-1 or h+1;return true end)end)c=c+x+4
end end
if c==70 then c=a.wrap(b('ÀêBC^Q*DGĞ MFwÌINFÆtCÑ.'),80,444,24)+8 end
local bW,p=L((P.address(g,r)-1)*100),a2.econState(v).id
c=a.wrap(b('Ğ¢TFj&FJÚf')..a.dollars(d3)..(aP>0 and b(', öÿ: ')..a.dollars(aP)or'')..b('GÀQMCABDC^QG')..(bW>0 and b('Ğ¦ Á +')..bW..'%'or b('ĞœÃEÆêOo'))..b('FİeC')..(p=='boom'and b('ÑŠÁ')or p=='decline'and b('')or b('yÏCtU'))..'.',c+2,448,20,3)+6
c=C(w(c,500),566)local H=l.mg
a.btn(8,c,228,52,H and H.n or i.needsMan(l)and b('ø öÿ')or b('ø×ÇIOöÿÎ'),function()a.screen='letsman'end)a.btn(244,c,228,52,b('Ğ— ')..e..'/10'..(e<10 and b(' Â·  ')..a.dollars(i.fixCost(g,l))or''),function()i.fix(g,r)end)
if l.k~='home'then
local W=i.value(g,r)a.text(16,c+58,b('õ ')..a.dollars(l.c or 0)..b('GÀX]CACeCDÚ.'),448,16)if not l.add and c+80+46<=694 then a.btn(8,c+80,464,46,b('ÀHÈÂ· ')..a.dollars(W),function()P.askSell(g,r)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[66]=function(b,i,ck,u,a)
return function()local g,r=i.at and i.at[1],i.at and i.at[2]local I,l=nil,nil
if g then I,l=i.grid(g,r)end
if not I then a.screen='town';return end
a.header(b('Ğ£öÿ'),i.name(l))local c=a.wrap(b('Ğ‘æCÁÒjVß^Q ~^RCKÔFBÚBdRNPİeFA~]GĞ–ZÁWON[Wi.'),74,444,23)+8
for v,q in ipairs(ck)do
a.card(8,c,464,122)a.bold(18,c+6,i.man(g,r,v),310,20)a.text(18,c+33,u(q[1])..' Â· '..a.dollars(i.manPay(g,v))..b('PR+Sö'),310,17)a.wrap(u(q[4]),c+60,440,21,2)if l.mg and l.mg.t==v then a.text(340,c+16,b(''),124,18,true)
else a.btn(340,c+6,124,46,b('ø'),function()i.hire(g,r,v);a.screen='lets'end)end
c=c+128
end
if l.mg then a.btn(8,c+4,464,54,b('Ğ£'),function()i.hire(g,r,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[67]=function(dC,b,dE,i,u,P,a)
return function()local g,r=i.at and i.at[1],i.at and i.at[2]local l=g and P.own[g]and P.own[g][r]if not l or l.k~='lot'then a.screen='town';return end
a.header(b('Ğ§wKDHM'),b('K^PÁéçÜLÃHÖEÑi'))for e,q in ipairs(dE)do local cZ=q[1]:sub(1,2)~='g:'or i.fit(g,dC[q[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,u(q[2])..(cZ and b('ã êXE')..a.dollars(a.Works.usual(g,a.Works.plan(g,r,'build',q[1],'me')))or b('ãİeéJ')),function()
if not cZ then a.err=b('ı ÑÚEeWÙ^éJ.');return end
local au,H=P.canBuild(g,r,q[1]);if au then a.Works.tender(a.Works.plan(g,r,'build',q[1],'me'))else a.err=H end end)end
a.btn(8,562,464,54,b('ì~ ZAàT:WØÁ@SEÌ'),function()i.want={g,r};a.open('business',2)end)
a.wrap(b('ì~ ODÁ ùiAÆÓ+&ŞDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[68]=function(a2,P,dO,J,D,dj)
return function(g)local aa,bD,av={},{},P.plan(g)for h,x in ipairs(dO(g))do
local m=dj(g*7+x.tp,953+J(D()/28),av.n)for N=0,av.n-1 do local r=(m+N*5-1)%av.n+1;if not bD[r]and av[r].t=='house'and not(P.own[g]or{})[r]then bD[r]=x;x.at=r;break end end
end
for r=1,av.n do local l=av[r];if l.t=='obj'and a2.private(l.k)and dj(g*19+r,954+J(D()/56),5)==1 then bD[r]=true;aa[#aa+1]=r end end
return bD,aa
end
end,
[69]=function(i,P,a,o,w,L)
return function(e)local l,g,r=e.o,e.cid,e.i
local x=i.notice(g)[r]if type(x)=='table'then return x.price end
if l.t=='obj'then return a.Power.buyPrice(g,r)end
local n=P.landPrice(g,r)
if n then return w(10,L(n*(l.t=='house'and 1.6 or 1)))end
local bz=a.Items.homePrice(o.Cities()[g])or 400
return w(10,L(P.land(g,r)+bz*(l.t=='bank'and 3 or l.t=='club'and 1.6 or l.t=='church'and 1.4 or l.t=='own'and(l.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[70]=function(G,b,i,a,aE,dN,bP,bq,a6)
return function(e,n)if a6(e)then return false end
if a.person.cash<n then a.err=b('Ğ£PdRNÒğ@UÎ.');return false end
if not aE.spend(20)then return false end
return G.tx(function()local bB=i.least(e);local F=n/bB
if F>=1 then
dN(e,n);a.Odds.xp(8);i.line=F>=1.6 and b('Ğ íäïdIOFtP@ÚVjZGû÷ÚdUG÷Î~G÷düGşN[FçÜEó')
or e.town and b('û÷VNRCN*HGĞ¯qÃIVNüGÀHèÁ B')..a.dollars(n)..'.'or b('ıXCX&FGûĞ›]GÀHi B')..a.dollars(n)..b('Â».')
return true
end
e.deal.t=(e.deal.t or 0)+1;bP(e)local cb=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if F<0.4 then cb=cb-1;e.deal.t=e.deal.t+1 end
i.line=F<0.4 and b('Ğ“HğWGûĞ—BÑw*HiPi ÅË Y@ñGúïü.')or F<0.75 and b('ûĞœJGÛÒjNÌIZAeÊNÌ?ü')or b('Ğ íKïdI*Lqá×VZdGûÀGĞ•ÿÁRt]ü.')
if cb<=0 then e.deal.t=0;bq(e,10);i.line=i.line..b(' Ğ Vj êuUë[I.')else i.line=i.line..b(' ĞœçÜ=ÈÿÁ Of')..cb..'.'end
return true
end)end
end,
[71]=function(G,b,i,a,aE,E,bP,C,D,bq,a6)
return function(e)if a6(e)then return false end
if e.deal.day==D()then a.err=b('÷Î~ŞCVzJGìO.');return false end
if(e.deal.m or 0)>=45 then a.err=b('Ğ£DÈæCËèGøVMC.');return false end
if not aE.spend(60)then return false end
return G.tx(function()e.deal.day=D();bP(e)if a.Odds.hit(i.coaxOdds(e))then e.deal.m=C(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);i.line=e.town and b('ûĞ“eqOBïU oFYjhNÁ@jüGĞ¢LIÆùUrYÇéó')or b('ûĞ—=NFBÉ~^ÒÔqOBSüGĞ¢LIÚdM[qÆUCU.')
else i.line=({b('ûşOEVjMGĞ¯*EFT@eNü.'),b('ûĞ—ÌI+ŞLFYù HZ[FB y+öGøNü.'),b('ûÀHDMGĞ¯ß Ñ DUi*zÄÍæFtß öü.'),b('ûĞœÉ=EKVNVQ[WéiüGĞœiBîJBN.')})[e.tm];if E(4)==1 then bq(e,5)end end
return true
end)end
end,
[72]=function(G,b,i,bH,a,aE,b8,cu,bP,C,bq,a6)
return function(e,bo)local aQ=a.Street.get()if a6(e)then return false end
if bo==2 and#aQ.gang==0 then a.err=b('ÀÓÈÚf×ŞPdRN.');return false end
if(e.deal.f or 0)>=bo then a.err=b('Ğ—ÌIdŞCÇ[GøVMC.');return false end
if not aE.spend(60)then return false end
return G.tx(function()cu(e,bo*6+(e.town and 10 or 0));bH.bond(e,-40)
if a.Odds.hit((i.pressOdds(e,bo)))then e.deal.a=nil;e.deal.f=bo;bP(e);a.Odds.xp(5);aQ.rep=C(100,aQ.rep+1);a.Politics.addFame(e.cid,-2)i.line=bo==2 and b('Ğ£HëåùCòùNqğGûĞ¯PÁr&öGøVMCÊ ùUü.')or b('Ğ“NWàòXFÅAHJGûĞ¥eGøVMCÊ ùUü.')
else bq(e,30);local b7=b8(e,b('Ğ£HqÄÚQSDØ'),60,12+bo*6,26+(e.town and 15 or 0))i.line=a.Odds.fame(e.cid)>=25 and b('ûÛ? ıBdP[ŞÙùB=NFÄßW&NCßåGĞ˜MC^ü.')or e.tm==2 and b('÷EDUWAÅÁqKäZAKjÖHó')or b('ûõuüGıñIsådFBhÿÁïÒSÑ„u.')
if b7 then i.line=i.line..b(' Ğ‘ .')end end
return true
end)end
end,
[73]=function(G,bt,b,i,z,a,aE,T,b8,E,cu,w,C,D,bq,a6)
return function(e,aH)local aQ,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a6(e)and false end
if d.energy<30 then a.err=b('øNWZëCS.');return false end
if not aE.spend(180)then return false end
return G.tx(function()d.energy=d.energy-26;cu(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=w(4,d.health-30);i.line=b('õ@^CÉJGÛŞALÕ ê]FAÉLÕ Yåó');bq(e,60);b8(e,b('À'),120,50,45);return true end
aQ.kills=aQ.kills+1;aQ.rep=C(100,aQ.rep+8);aQ.ghost=D()+8+E(20)d.stress=T(d.stress+35,0,100);d.mood=T((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;i.bury(e.name)for h=#bt.contacts,1,-1 do if bt.contacts[h].name==e.name and bt.contacts[h].cid==e.cid then table.remove(bt.contacts,h)end end
local b7=b8(e,b('Ğ£'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,b7 and-35 or-8)if aH=='j'then local N=z.j[e.cid]or{};z.j[e.cid]={g=(N.g or 0)+1,r=-30,v=D()+7}elseif e.town then a.Power.unseat(e.cid);z.v[e.cid]=D()+7;for h in pairs(z.o)do if h:find('^'..e.cid..':t')or h==e.key then z.o[h]=nil end end
else z.o[e.key]={g=(e.s.g or 0)+1,v=D()+7}end
if a.Past then a.Past.add(e.name..b(':WLFEYeP =NCæC.'),true)end
a.log(b('Ğ“'),b('÷LIİef')..e.name..'.')
i.line=(aH=='j'and b('Ğ“NBÄB*DhXuGĞ§LÕR+Sö*z+N@ÅhJDFAuôMJ.')or e.town and b('Ğ¤à*pDZFjÃ JéGĞ§LÕR+SöP OCNRVhÑ.')or b('øBKe=ÍPÌIÊJGĞ§LÕR+Sö*z+NRd+&FuPdRC=NGÀT.'))..(b7 and b(' õdPSGĞ‘NW.')or'')
return true
end)end
end,
[74]=function(G,b,i,z,P,a)
return function(e,ce)local d,n,g=a.person,i.price(e),e.cid
if d.cash<n then a.err=b('ø  ')..a.dollars(n-d.cash)..'.';return false end
return G.tx(function()local au
if ce then au=a.Biz.acquireExisting(g,e.o.k,e.o.u,n)else d.cash=d.cash-n;au=a.Power.take(g,e.i,n)end
if not au then return false end
if e.town then local _,ch=a.Politics.ensureCityGov(g);a.Politics.treasury[g]=(ch or 0)+n;if e.o.t~='free'and e.o.t~='own'and not P.LAND[e.o.t]then a.Politics.addFame(g,-6)end end
z.o[e.dealKey]=nil;a.Town.touch();P.settle(g)
a.log(b('À'),e.name..b(':*H×Ei B')..a.dollars(n)..'.');a.screen='town';return true
end)end
end,
[75]=function(dz,b,i,bH,u,P,a,cp,ct,J,bM,bN,cy,w,C,a6)
return function()local e=ct();if not e then return end
local aH=P.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aH,e.role)a.wrap(i.line or(e.town and b('şoNéÑBDFÆDXCW*ÁGøVhÑPDMP@X]DILÕ@f')or b('÷AsåFÆñAUêGød+&*z+NôLÕ@f'))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b('õLÔ[ß*×'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bM(e,e.role..' Â· '..aH,e.town and b('ûĞ£Dê? Ğ£İeBÁéçÜKäMGõÙØFpUÜZAßuñ^ü.')or u(dz[e.tm]))
local cU,bc=i.ad(e),e.deal.a
a.bold(16,340,bc and b('ıÚVjZp:*HèÁPi B')..a.dollars(bc)or cU and b('ÀHèÁ[*EyÑŠUöf')..a.dollars(i.price(e))or e.deal.f and b('ø×qÁP ùU')or(e.deal.m or 0)>0 and b('Ğ“YVWÈEùU')or b('úÑŠURCèJFÜäÖç]'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(':  ')..i.coaxOdds(e)..b('  100,  ')..i.pressOdds(e,1),448,16)local ce=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local U={}local function Q(t,O,bm)U[#U+1]={b(t,O),bm}end
if bc or cU then
if ce then Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()i.buy(e,ce)end);Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()i.buy(e)end)else Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()i.buy(e)end)end
end
if not bc then Q('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()i.sum,i.line=i.sum or w(5,J(C(a.person.cash,(a.Odds.guess(i.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bc then Q('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()i.coax(e)end)end
Q('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()bH.openTalk(e)end)if e.town and not bc then Q('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not a6(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bc and#U<7 then Q('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()i.press(e,1)end)end
if not bc and#U<7 then Q('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()i.press(e,2)end)end
a.wrap(bN(e),362,444,17,1)U[#U+1]={b('Ğ£...'),cy(e)}
cp(U)a.bottom(function()a.screen='town'end)end
end,
[76]=function(b,i,P,a,T,ct,J,bM,bN,w)
return function()local e=ct();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bM(e,b('À: ')..P.nameOf(e.cid,e.i),b('÷æEÄİYV sQÖBÑwÃ? ÷Ù^éJUTWByMFKCÁ YîV OVj suM[.'))
a.wrap(bN(e),332,444,22,2)i.sum=T(i.sum or 50,1,w(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(i.sum),448,30,true)local h=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for N=0,2 do local n=h*10^N//1
n=J(n)a.btn(8+N*156,452,152,56,'+'..n,function()i.sum=i.sum+n end)
a.btn(8+N*156,512,152,56,'-'..n,function()i.sum=w(1,i.sum-n)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b('À+çÖ')..a.dollars(i.sum)..b(' BÑwÃ'),function()if i.bid(e,i.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[77]=function(b,i,u,P,a,o)
return function()local g=o.S(a.hero);local v=g and o.Cities()[g]if not v or v.ghost then a.screen='map';return end
a.header(b('úÑŠ'),o.title(v)..b('ãëàÉwCi'))
local U,av={},P.plan(g)local bD,dR=i.notice(g)for r,x in pairs(bD)do if x~=true then U[#U+1]={r,u(x.h[1]),a.dollars(x.price)}end end
for _,r in ipairs(dR)do local e=i.of(g,r);U[#U+1]={r,P.nameOf(g,r),e and a.dollars(i.price(e))or''}end
for r=1,av.n do if av[r].t=='free'then local e=i.of(g,r);U[#U+1]={r,b('Ğ£Dêr DHË'),a.dollars(e and i.price(e)or P.landPrice(g,r)or 0)}end end
table.sort(U,function(t,O)return t[1]<O[1]end)if#U==0 then a.wrap(b('÷Î~Rw&ÎEÉäèÁGÀÚVjMC iAÆàÉeè.'),90,444,26)end
local t,O=a.pager(628,#U,9)for h=t,O do local p=U[h];local c=76+(h-t)*60
a.card(8,c,464,55,function()P.show(g,p[1])end);a.bold(20,c+7,p[2],330,18);a.text(20,c+31,b(' ')..a.Ward.name(g,a.Ward.of(p[1])),300,15);a.bold(356,c+16,p[3],106,19)end
a.bottom(a.back)end
end,
[78]=function(dv,b,dG,z,u,a,o,T,E,C,D)
return function(g,N,bL)local d=a.person
local m=u((bL and dG or dv)[E(4)]):gsub('{n}',d.name)a.Politics.addFame(g,bL and 4 or-4)if not bL then
if a.Politics.mayorCid==g then a.Politics.changeApproval(g,-3)end
if a.Street.get().rep>=20 then local x=a.Street.get().heat;local aM=o.Cities()[g].country;x[aM]=C(100,(x[aM]or 0)+8)end
end
for _,x in ipairs(a.Serv.list())do if x.c==g then x.r=T(x.r+(bL and 4 or-4),5,100)end end
a.log(b('Ğ“'),m..(bL and b('. Ğ˜ +4.')or b('GĞ˜Ã]DI-4.')))z.last={d=D(),s=m}return m
end
end,
[79]=function(G,b,i,z,bH,a,o,aE,co,cp,E,bM,cy,w,C,D)
return function()
local g,d=o.S(a.hero),a.person;local e=g and i.reporter(g)if not e then a.screen=g and'place'or'map';return end
local N=e.j
local function es()z.j[g]=N end
bM(e,b('JDİehN'),N.r>=25 and b('ûĞFHhhÅzğ! Ğ§hjFVáAçü.')or N.r<=-25 and b('ûÛ? ÷iAzÙ? À~çMFPÍêYü.')or b('û÷MÌIÆDËİNGøNFÆLööü.'))
a.text(16,364,(N.hush or 0)>D()and b('ĞœXMqEdRCN.')or(N.paid or 0)>D()and b('şU:*N eó')or N.r>=25 and b('ÀN EdWÒ^.')or N.r<=-25 and b('şNrPd.')or b('ÀpQzÊN[.'),448,18)
a.text(16,390,b('÷QéUN Ã]DF~qoLÌrÙù.'),448,15)local function X(cG,bm)return function()if N.day==D()then a.err=b('øBÎ~ OVe QM.');return end;if aE.spend(cG)then G.tx(function()N.day=D();bm();es();return true end)end end end
local aP=25+o.Cities()[g].class*20
cp({{b('ÛÖöã 1ô'),X(60,function()local n=5+E(5);N.r=C(100,N.r+n);i.line=b('Ğ“VjZAEsÇGĞ dDJpIKAÅ.')end)},
{b('ÀÚVjM'),function()bH.openTalk(e)end},{b('ıÈoLö'),function()if D()-(N.int or-99)<30 then a.err=b('Ğ˜Lö@ö OPé[ù.');return end;X(90,function()N.int=D();i.line=b('ìBÄNf')..co(g,N,N.r>-25)end)()end},
{b('À~ËÖÂ· ')..a.dollars(aP),function()if d.cash<aP then a.err=b('øCQN@UÎ.');return end;X(60,function()if e.honest then N.r=w(-100,N.r-35);i.line=b('şuñWÑ„YÚOÑ„HòAñïÙG')..co(g,N,false)else d.cash=d.cash-aP;N.paid=D()+120;N.r=w(N.r,20);i.line=b('şuñ ÁP ÿW Å[GĞ¯ÿ så[Wi.')end end)()end},
{b('Ğ—'),X(60,function()if a.Odds.hit((a.Odds.scare(g,20+(e.tm==4 and 30 or 0))))then N.hush=D()+180;N.r=C(N.r,-20);i.line=b('şXuíK~BN EK~ó')else N.r=w(-100,N.r-40);i.line=b('Ğ£HRQJG÷ PPhÑ„iZF=H]G')..co(g,N,false)end end)},
{b('Ğ£...'),function()z.j[g]=N;cy(e,'j')()end}})a.bottom(a.back)end
end,
[80]=function(Y,cR,P,o,T,w,de,C,L)
return function(g,q)local av=P.plan(g)local H=de[g..':'..q]if H and H.plan==av then return H end
H={plan=av,houses=0,works=0,land=0,police=false,smoke=0,green=0}de[g..':'..q]=H
local af,n,cd=0,0,0
for r=(q-1)*cR+1,C(av.n,q*cR)do
local l=av[r]local e=l.t=='own'and l.o
local h=l.t=='obj'and l.open and l.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or l.t
if l.t=='house'then H.houses=H.houses+1;af=af+(l.c or 5);n=n+1
elseif l.t=='obj'then H.works=H.works+1;af=af+(l.open and P.grade(g,l.k,l.u)or 2);n=n+1
elseif l.t=='ruin'then cd=cd+1;H.land=H.land+1;af=af+1.5;n=n+0.5
elseif l.t=='free'or l.t=='wood'or l.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then H.land=H.land+1
else H.works=H.works+1 end
if h==4 then H.police=true elseif h==13 or h==15 or h==18 then H.smoke=H.smoke+1 elseif h=='park'or h=='sq'or h==12 or h==9 then H.green=H.green+1 end
if e and e.k=='shop'then H.smoke=H.smoke+1 end
end
H.cond=T(L(af/w(1,n)),1,10)H.wealth=T(Y.base(g,q)+C(1,H.green)-(H.smoke>=3 and 1 or 0)-(cd>=12 and 2 or cd>=8 and 1 or 0),1,10)local v=o.Cities()[g]H.safe=T(L((v.d and v.d.safe or 5)+(H.wealth-5)*0.5+(H.police and 1 or 0)),1,10)
return H
end
end,
[81]=function(Y,a,o)
return function(k,q)local g=k.cid
local v=o.Cities()[g]local H=Y.info(g,q or Y.firm(k))local aQ=a.Street and a.Street.get()or{cop={},turf={}}
local s=a.Power
return a.Odds.calc(8,{{(H.wealth-5)*3,H.wealth>5 and{'ÚQhOu'}or{'+ÏhOu'}},{((v.d and v.d.safe or 5)-5)*2,{'KêPİe'}},{(s.law(g)-5)*0.8,s.law(g)>5 and{'DH DO='}or{'àhsu'}},
{H.police and 6 or 0,{' '}},{a.Street and a.Street.heat(g)/6 or 0,{' ÿ'}},{s.paid(g)and-12 or 0,{'=J&rÙùAËU'}},{s.roofed(g)and-9 or 0,{'Ñ*zåÊN'}},
{-(aQ.turf[g]or 0)/12,{'ù '}},{((k.level or 1)-1)*2,{'æhO'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[82]=function(G,Y,b,P,a,d0)
return function(k,q)local d,n=a.person,Y.moveCost(k)if d.cash<n then return false,b('ø  ')..a.dollars(n-d.cash)..'.'end
local a0=d0(k)return G.tx(function()if a0 then P.own[k.cid][a0]=nil;P.touch()end
if not a.Power.settle(k,{d=q})then if a0 then P.own[k.cid][a0]={k='firm',f=k.id};P.touch()end;a.err=b('Ğ¢iRNéÃ.');return false end
d.cash=d.cash-n
a.log(b('ı'),k.name..b(':R]*LÕF')..Y.name(k.cid,q)..'.')return true
end)end
end,
[83]=function(ci,Y,b,a,o,d1)
return function()
local e=Y.pick
local k=e and e.id and d1()local cv=o.S(a.hero)local g=k and k.cid or cv
local v=g and o.Cities()[g]if not e or e.id and not k or not v or v.ghost then a.screen='business';return end
local aA=ci.FORMATS[k and k.fmt or e.fmt]local bj=k and Y.firm(k)a.header(k and b('Ğ p yàÄ')or b('õ T^ OuCYå?'),(k and k.name or b(aA[2],aA[3])..' Â· '..a.dollars(aA[4]+ci.start(aA[1])))..' Â· '..o.title(v))
local n,c=Y.count(g),76
for q=1,n do
local H=Y.info(g,q)local aY,an=Y.raid(k or{cid=g,level=1},q)a.card(8,c,464,88,function()if not k then
a.confirm(b('úåIsu]CS?'),b(aA[2],aA[3])..', '..Y.name(g,q)..'. '..b('Ğ p yàÄPR+Sö ')..aY..b('%. Ğ¦ ')..a.dollars(aA[4]+ci.start(aA[1]))..'.',function()
local au,p=Y.open(g,e.fmt,q)if au then a.open('business',1)else a.err=p end
end,b('ú'))elseif q==bj then a.err=b('ıSECÌ.')elseif cv~=g then a.err=b('ÀLÕÈ=EÆÃFBÄP@Å^İeó')
else a.confirm(b('ÀLÕAS?'),Y.name(g,q)..b('Fp yàÄ ')..aY..b('%PR+SöGÀ~~F]IAX&f')..a.dollars(Y.moveCost(k))..'.',function()local au,p=Y.move(k,q);if not au then a.err=a.err or p end end,b('À'))end
end)if q==bj then a.ink(8,c+6,6,76)end
a.bold(22,c+7,Y.name(g,q)..(n>1 and q>1 and' Â· '..Y.kind(q)or'')..(q==bj and b(' Â· ')or''),330,20)a.bold(360,c+5,aY..'%',102,26,true)a.text(22,c+35,b('ıáQê ')..H.wealth..b('ã@^B')..H.cond..b('ãrê ')..H.safe,440,17)
a.text(22,c+60,#an>0 and a.Odds.why(an,3)or'',440,16)c=c+94
end
c=c+6
local s=a.Power
local cE=a.Politics.mayorCid==g
if cv==g then
a.btn(8,c,464,54,b('øJ&rÙùf')..(s.paid(g)and b('ÆÊhDe')or s.knownChief(g)==false and b('')or b('KVjM')),function()s.go({k='chief',back='shady'})end)
if not cE then a.btn(8,c+60,464,54,b('ĞœÑ: ')..(s.roofed(g)and b('zåÊN ÿÁ@h')..s.roofed(g)or s.known(g)==false and b('')or b('KVjM')),function()s.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b('õÍÚQ^ OuCQÇÍæFÜAJö[ôÿGõÍ+^Rw&ÎEÉS.'),c,444,22,3)end
a.bottom(function()if k then a.open('business',1)else a.open('business',3)end end)
end
end,
[84]=function(b,P,a)
return function(g,r,l,b5)local m
if l.t=='obj'then
if not l.open then m=b('')else local I=P.grade(g,l.k,l.u);m=b('á&C')..P.word(I)..', '..I..'/10'end
elseif l.t=='house'then m=b('á&C')..P.word(l.c or 5)..', '..(l.c or 5)..'/10'elseif l.t=='own'then m=l.o.w and b('DHTF+SI')..l.o.w or l.o.k=='m'and b('KDHZİe')or b('')
else m=l.t~='hall'and l.t~='park'and l.t~='church'and b('')or b('')end
if b5[r]then m=m..b('ã*HèÁ[')end
local e=l.t~='own'and a.Owner.of(g,r)if e and not e.town then m=m..' Â· '..e.name end
return m
end
end,
[85]=function(Y,b,P,a,o,bR)
return function()local g=P.cid or o.S(a.hero)local v=g and o.Cities()[g]if not v then a.screen='map';return end
P.settle(g)local n=Y.count(g)a.header(o.title(v)..b(': '),b('EO=F=MCAMCÆ×'))
local bV={}for q=1,n do bV[q]=Y.name(g,q)end
a.tabs(bV)local q=a.filter
P.d=q
if v.ghost then a.wrap(b('Ğ—ÌI&wÉÁ.'),212,444,26);a.bottom(a.go('town'));return end
local H=Y.info(g,q)a.bold(16,212,b('Ğ  ')..Y.word(H.wealth)..(n>1 and', '..Y.kind(q)or''),290,19)
a.btn(312,206,160,42,b('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,b('ıáQê'),H.wealth);a.bar(272,b('ı'),H.cond);a.bar(298,b('À'),H.safe)a.text(16,327,b('Ğ–Z@^V ')..H.houses..b('ã@Å è&h')..H.works..b('ã*DéÃ ')..H.land,448,16)
local U=Y.list(g,q)local av,b5=P.plan(g),{}if g==o.S(a.hero)then b5=a.Owner.notice(g)end
local t,O=a.pager(718,#U,6)for h=t,O do
local r=U[h].i
local c=352+(h-t)*60
a.card(8,c,464,55,function()P.show(g,r);P.back=nil end)a.bold(18,c+6,P.nameOf(g,r),420,19)
a.text(18,c+31,bR(g,r,av[r],b5),420,16)a.bold(446,c+12,'â€º',22,26)end
a.bottom(a.go('town'))end
end,
[86]=function(ap,ai,a,o,E,C,cJ,L,cg)
return function(x,ez)local q,v=ai[x.k],o.Cities()[x.c]local bS=C(1.5,0.55+v.class*0.17+((v.d and v.d.care or 5)-5)*0.03)local d9=a.Civic.econState(v).id
if d9=='decline'then bS=bS*0.7 end
if a.Past and a.Past.ruinLevel(x.c)>20 then bS=bS*0.45 end
local d6=({0.6,0.9,1.15,1.4})[cg(x,x.o)+1]*(1-C(5,x.same or 0)*0.07)local eu=x.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ax=q[3]*0.85*(0.75+x.v*0.25)*bS*d6*eu*(0.4+x.r/100)*(1+C(4,cJ(x))*0.12)*(1+ap.craftLevel(a.person,q[7])/400)
if not ez then ax=ax*(80+E(40))/100 end
local aa=q[3]*0.7*(0.8+x.v*0.2)+(x.m and 6+q[3]*0.1 or 0)if a.Block.has(x.c)then aa=aa*0.85 end
return L(ax),L(aa)end
end,
[87]=function(G,ai,b,z,u,a,o)
return function(h,cY)local d,g=a.person,cY or o.S(a.hero);local q=ai[h];local v=o.Cities()[g]
if v.class<q[4]then a.err=b('Ğ—ÌIÙ^éJEöGøUİeræó');return false end
for _,x in ipairs(z.l)do if x.c==g and x.k==h then a.err=b('Ğ¢CPd ÌICÃ.');return false end end
if#z.l>=30 then a.err=b('Ğ¢zùÈs+UhCL.');return false end
if d.cash<q[2]then a.err=b('ø  ')..a.dollars(q[2]-d.cash)..'.';return false end
return G.tx(function()d.cash=d.cash-q[2];z.l[#z.l+1]={k=h,c=g,v=1,r=40,o=1,same=0,y=a.year,m=cY and true or nil}
a.log(b('÷Á '),u(q[1])..', '..o.title(v)..b(':@ñAYå.'));if a.Past then a.Past.add(u(q[1])..b(':WØÁ@SEİeC')..o.title(v)..'.')end
z.i=#z.l;return true
end)end
end,
[88]=function(G,ai,b,u,a,o,aE,C,D,cg)
return function(x)
local d=a.person
if o.S(a.hero)~=x.c then a.err=b('ì+UCİeC')..o.title(o.Cities()[x.c])..'.';return false end
if x.day==D()then a.err=b('÷Î~P ÌICÙ.');return false end
if d.energy<20 then a.err=b('øNWZŞQ[.');return false end
if not aE.spend(120)then return false end
return G.tx(function()x.day=D();d.energy=d.energy-12;x.r=C(100,x.r+3)local O=1;for l=2,4 do if cg(x,l)>cg(x,O)then O=l end end
x.hint={m=a.year*12+a.current(),o=O}a.err=b('ÀÚVjZA öGõ Ñ^é[ùCCYÇ ~]f')..a.lower(u(ai[x.k][6][O]))..'.'
return true
end)end
end,
[89]=function(ai,b,i,z,u,a,o)
return function()local d,aO=a.person,z.net
a.header(u(ai[aO][1])..b(': '),b('Ñ„ZJ*EhDO'))
a.btn(8,76,464,50,b('ıÅCs+UCN'),function()local n={};for _,j in ipairs(z.l)do n[j.k]=(n[j.k]or 0)+1 end;for N=1,#ai do local h=(aO+N-1)%#ai+1;if(n[h]or 0)>=2 then z.net=h;a.page=1;return end end end)a.text(16,136,b('Ğ¢iWO OYN DG÷Ø öh=N u.'),448,17)
local U,bz={},o.C(a.hero)for f,v in ipairs(o.Cities())do if not v.ghost and v.country==bz and v.class>=ai[aO][4]then local c2;for _,j in ipairs(z.l)do if j.c==f and j.k==aO then c2=true end end;if not c2 then U[#U+1]=f end end end
local t,O=a.pager(628,#U,7)
if#U==0 then a.wrap(b('õ ÑhDOÉÄŞCÕGúDJdIsO&ù.'),180,444,26)end
for e=t,O do local f=U[e];local v=o.Cities()[f];local c=166+(e-t)*64
a.btn(8,c,464,58,o.title(v)..' Â· '..a.Civic.econState(v).tag..' Â· '..a.dollars(ai[aO][2]),function()a.confirm(b('úåIÑ„ZJ?'),u(ai[aO][1])..', '..o.title(v)..'. '..a.dollars(ai[aO][2])..'.',function()i.open(aO,f);z.i=nil end,b('ú'))end)end
a.bottom(function()z.far=nil end)end
end,
[90]=function(G,ai,b,i,z,u,a,o,dV,cJ,L)
return function()if z.far and z.net then return dV()end
local d,g=a.person,o.S(a.hero);local v=g and o.Cities()[g]if v and v.ghost then g=nil end
a.header(b('Ğ—'),b('ÃOÏFoFğ]FÑ„p'))
a.bold(16,84,b('Ğ˜ÚR+Sf')..a.dollars(z.sum or 0),448,20)a.text(16,114,b('şh[ùİe NWØÎG÷OÊó'),448,18)a.tabs({b('Ğœ'),b('ú')})
local x=z.i and z.l[z.i]if a.filter==1 and x then
local q=ai[x.k];local t,O=i.week(x,true)a.bold(16,210,u(q[1])..', '..o.title(o.Cities()[x.c]),448,21)a.bar(240,b('ı '),x.r,100)a.text(16,268,b('Ğ–Á  ö ')..a.dollars(t)..b(',  ')..a.dollars(O)..(x.last and b('Fäà ')..a.dollars(x.last)or''),448,17)
a.bold(16,298,b('Ğ§w+çÖö:'),448,18)for l=1,4 do local bN=x.hint and x.hint.m==a.year*12+a.current()and x.hint.o==l
a.btn(8,324+(l-1)*52,464,47,(x.o==l and'â— 'or'â—‹ ')..u(q[6][l])..(bN and b('ã ÑÚEYÇ')or''),function()G.tx(function()x.o=l;return true end)end)end
a.btn(8,536,464,50,b('ÀyI öAÂ· 2ô'),function()i.stand(x)end)a.btn(8,591,228,46,x.v>=4 and b('Ğ‘æCËè')or b('Ğ dÖÂ· ')..a.dollars(i.cost(x)),function()if x.v>=4 then return end;if d.cash<i.cost(x)then a.err=b('øCQN@UÎ.');return end
G.tx(function()d.cash=d.cash-i.cost(x);x.v=x.v+1;return true end)end)a.btn(244,591,228,46,x.m and b('Ğ£XÖDÎ')or b('ø×ÇIDÎ'),function()G.tx(function()x.m=not x.m or nil;return true end)end)local cM=L(ai[x.k][2]*(0.35+x.v*0.2)*(0.5+x.r/150))
a.btn(8,641,464,42,b('ÀHÈÂ· ')..a.dollars(cM),function()a.confirm(b('ÀHÈs+U?'),u(q[1])..'. '..b('ıö ')..a.dollars(cM)..'.',function()G.tx(function()d.cash=d.cash+cM;table.remove(z.l,z.i);z.i=nil;return true end)end,b('À'))end)
a.bottom(function()z.i=nil end);return
end
if a.filter==1 then
if#z.l==0 then a.wrap(b('Ğ—ÌIsOQÊöëetPLGşh[ùİe NWØÎfèCZAäMCöGú=VCs+UP OÏİeèrÚö@Å@ÅFAKN[WN.'),220,444,26)end
local n={};for _,j in ipairs(z.l)do n[j.k]=(n[j.k]or 0)+1;if n[j.k]==2 then z.net=z.net and n[z.net]and n[z.net]>=2 and z.net or j.k end end
local t,O=a.pager(628,#z.l,6)if next(n)and z.net and(n[z.net]or 0)>=2 then a.btn(8,562,464,54,b('÷NfYåI@Å^İe'),function()z.far=true;a.page=1 end)end
for h=t,O do local j=z.l[h];local c=208+(h-t)*58
a.card(8,c,464,53,function()z.i=h end)a.bold(20,c+5,u(ai[j.k][1])..', '..o.title(o.Cities()[j.c]),440,18);a.text(20,c+29,b(' ')..j.r..b('ãR+S ')..a.dollars(j.last or 0)..(cJ(j)>0 and b(' Â· ')or''),440,16)end
elseif not g then a.wrap(b('úåÈ=EiFCÃIö.'),220,444,26)else
local c,U=208,{}for h,q in ipairs(ai)do if a.year>=q[5]then U[#U+1]=h end end
local t,O=a.pager(628,#U,6)for e=t,O do local h=U[e];local q=ai[h];do
a.btn(8,c,464,56,u(q[1])..' Â· '..a.dollars(q[2])..(v.class<q[4]and b('ãRUİeÍæ')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if v.class<q[4]then i.open(h);return end
a.confirm(b('ú: ')..u(q[1])..'?',o.title(v)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('GĞ‘Õ oBADÎEyHCÒN.'),function()if i.open(h)then a.filter=1 end end,b('ú'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[91]=function(G,ao,b,u,a,o,E,bB,ef,D)
return function(r)local q,p,d=ao.DO[r],ao.e,a.person
if not ao.alive()or not ao.ready()or(p.away or 0)>D()or p.d<(q[5]or 0)then return false end
if not o.S(a.hero)then a.err=b('Ğ­wSN[Pİeó');return false end
local n=q[3]and q[3]()or 0
if bB(d,n)or not a.Week.spend(120)then return false end
return G.tx(function()d.cash=d.cash-n;p.did=D()local m=q[4](d,p,E(100)<=q[2](p));a.log(b('õ'),u(q[1])..'. '..m);ef(u(q[1]));ao.say=m
return true
end)end
end,
[92]=function(ao,b,ae,u,a,cT,cq,J,w,eb,D,L)
return function()local p=ao.e;if not p then a.screen='deals';return end
a.header(b('õ'),eb(p))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=p.n,cid=p.c,fem=p.f,age=ao.age(p)})a.bold(136,74,p.n,330,22);a.wrapAt(cq(ao.title(p))..', '..ao.age(p)..b(' .'),136,102,330,21,2)
a.text(136,148,b('õ ')..p.h..'/100',160,18);a.text(300,148,b('ş^äQ ')..p.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,J(p.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,J(p.d*1.5),12)local c=a.wrap(ae.say(cT[p.why]or cT.blood,{f=p.f,n=p.n}),202,444,22,2)+4
if ao.say then c=a.wrap(ao.say,c,444,22,4)+6
else for h=#p.hist,w(1,#p.hist-2),-1 do a.bold(16,c,tostring(p.hist[h][1]),56,17);a.text(78,c,p.hist[h][2],384,17);c=c+23 end end
if p.st then a.bottom(a.go('deals'));return end
c=w(c+6,330)if(p.away or 0)>D()then a.wrap(b('õO BÁGõLÁ[ ')..(a.year+J((p.away-D())/365))..b('İ~BZAÔIKó'),c,444,24);a.bottom(a.go('deals'));return end
if not ao.ready()then a.text(16,c,b('÷+öÿh~ôLÕ@f').. 28-D()+p.did,448,18);a.bottom(function()ao.say=nil;a.screen='deals'end);return end
a.text(16,c,b('õ ~F~o OPôNC+S:'),448,18);c=c+26
for r,q in ipairs(ao.DO)do
local da=p.d<(q[5]or 0)local m=da and b('ïÜ^äQB')..q[5]or(q[3]and a.dollars(q[3]())..' Â· 'or'')..(q[2](p)<100 and b(' ')..L(q[2](p))..'%'or b('=ñT'))if da then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()ao.doit(r)end)end
a.bold(18,c+4,u(q[1]),444,18);a.text(18,c+25,m,444,16);c=c+53
end
a.bottom(function()ao.say=nil;a.screen='deals'end)end
end,
[93]=function(ap,dB,b,a,o,T,E,w,L)
return function(t,dQ)local N,d=dB.current,a.person
if not N then return nil end
local H=t.m
if dQ and E(12)<=(d.stats[5]or 5)+1 then H=H+w(1,L(H*0.6))end
local I=E(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or E(6)==1 and 1 or 2
local n=H*t.n+L(N.weeklyPay*({0,0.1,0.25})[I])
local ag=({0,1,3})[I]+(t.k=='study'and I>1 and 3 or 0)d.cash=d.cash+n;d.energy=w(0,d.energy-12);d.mood=T((d.mood or 60)+I,0,100)if ag>0 then ap.gainCraft(d,N.craftId or 3,ag)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b('^×HíİG')..o.title(o.Cities()[t.c])..', '..t.n..b(' .: ')..'+'..a.dollars(n)..(ag>0 and b(',  +')..ag or'')..(I==1 and b('FÕÍÌT')or'')
end
end,
[94]=function(aC,ae,a,aZ)
return function(p,x)local aA=ae.defs[p.k]local l=ae.options(p)[x[1]]if not l then return false end
local aV,d=l[2],a.person
if type(aV)=='table'and(aV.cash or 0)<0 and-aV.cash>d.cash*0.25 then return false end
local e,et,dY,dM=ae.q,a.screen,a.err,ae.after
local bl=d.cash
ae.q,aC.busy={p},true
local au,F=pcall(ae.choose,x[1])local ec=ae.q;ae.q,aC.busy=e,nil
for _,j in ipairs(ec)do if j~=p then e[#e+1]=j end end
a.screen,a.err,ae.after=et,dY,dM
if not au or not F or not p.r then return false end
local q=d.cash-bl
aZ(ae.say(aA.t,p.a)..': '..a.lower(x[3])..(q~=0 and not x[3]:find('$',1,true)and' ('..(q>0 and'+'or'-')..a.dollars(math.abs(q))..')'or''))return true
end
end,
[95]=function(G,aC,b,a,U)
return function()a.header(b('À'))
local c=a.wrap(b('Ğ­wN[WiF~]hDHP MÚC+SGøMCDHËFyPdWVBOJ.'),74,444,22,3)+8
local as=U()if not as[1]then a.wrap(b('ÀêBDGúNCÆ=^ö DO&ù ~=VEAOsFAuBLÃ×N s&ÈÑO.'),c,444,24)end
local t,O=a.pager(528,#as,6)for r=t,O do
local h,x=as[r][1],as[r][2]a.btn(8,c,464,56,'',function()G.tx(function()aC.on[h]=nil;aC.no[h]=1;return true end)end)a.bold(18,c+6,x[2],440,18);a.text(18,c+29,x[3],440,17);c=c+61
end
a.btn(8,600,464,54,aC.off and b('ÀzÄAÄöU:WOÈyEÁ')or b('ÀzÄAöU'),function()G.tx(function()aC.off=not aC.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[96]=function(Y,bt,b,Z,z,ae,a,aA,D)
return function()local m,d=z(),a.person
local I=m.q>=75 and 3 or m.q>=42 and 2 or 1
m.st=I;m.end_=D();local bp=aA(m).id
d.cash=d.cash+m.fund;m.fund=0
a.Past.add((I==3 and b('Ğœ : ')or I==2 and b('ĞœBKAdf')or b('ĞœBÉdf'))..Y.title()..'.',true)if I>1 then
local y=I-1
if bp=='th'or bp=='ex'or bp=='fo'then Z.addFame(m.home,20*y)end
if bp=='ch'then Z.addFame(m.home,15*y);if I==3 then d.cash=d.cash+600;a.Ring.get().ch[1]=true end end
if bp=='br'then bt.addContact(m.n,b(' '),m.c,45*y)end
if bp=='ho'then local b3=a.Items;if not b3.ownedHome[m.home]then b3.ownedHome[m.home]={cond=6+y*2,upkeep=5,tenant=false,rentRate=25}end;if b3.syncHousing then b3.syncHousing()end end
end
ae.push('dr_'..bp..'_'..I,{n=m.n,f=m.f,c=m.home})end
end,
[97]=function(G,Y,b,a,aA,E,w,C,D)
return function(r,dh)local m,d=Y.on(),a.person
if not m or D()<m.rest or D()-m.did<10 or m.pr>=100 then return false end
local p=r==1 and 10 or 18
if d.energy<p+6 then if not dh then a.err=b('øCQNÍ~HD.')end;return false end
if not dh and not a.Week.spend(r==1 and 120 or 180)then return false end
return G.tx(function()m.did=D();d.energy=d.energy-p
local q=aA(m)
if r==1 then m.pr=C(100,m.pr+12);Y.say=b('ı : +12.')elseif E(100)<=Y.odds()then m.pr=C(100,m.pr+30);m.q=C(100,m.q+1);Y.say=b('À! +30.')else m.pr=w(0,m.pr-4);d.stress=C(100,(d.stress or 0)+6);Y.say=b('ø : -4,  +6.')end
return true
end)end
end}