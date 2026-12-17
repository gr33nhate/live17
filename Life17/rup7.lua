return{[1]=function(B,bt)
return function(F,h,j,c)if F==1 then
if h==1 then B.solid(j-5,c-24,10,5);B.path({j-20,c+4,j+20,c+4});B.shape({j-26,c-14,j-18,c-19,j+18,c-19,j+26,c-14,j+26,c+18,j-26,c+18},3)elseif h==2 then B.solid(j-14,c-20,28,6);B.solid(j-2,c-14,5,12);B.ball(j,c+4,10,2);B.box(j-26,c-2,52,12)
elseif h==3 then B.limb(j-8,c-4,3,j-24,c-22,3,2);B.ball(j,c,8,1);B.ball(j,c,20,3)elseif h==4 then for e=-2,2 do B.path({j+e*6,c-10,j+e*6,c+16})end;B.solid(j-18,c-18,36,6);B.shape({j-16,c-12,j+16,c-12,j+13,c+20,j-13,c+20},2)else B.ball(j,c-14,18,4,6);B.box(j-10,c-10,20,12);B.shape({j-20,c+2,j+20,c+2,j+14,c+20,j-14,c+20},3);B.solid(j-24,c-2,8,4)end
else
if h==1 then B.solid(j-18,c-22,8,7);B.solid(j+10,c-22,8,7);B.path({j-18,c,j-8,c});B.path({j+8,c,j+18,c});B.path({j+13,c-5,j+13,c+5});B.box(j-25,c-15,50,34)elseif h==2 then for p=0,2 do B.path({j-26,c+p,j-14,c-12+p,j-2,c+p,j+10,c+12+p,j+26,c-4+p})end;B.ball(j-25,c,4,1);B.ball(j+25,c-4,4,1)
elseif h==3 then for e=0,5 do B.path({j-15,c-12+e*5,j+15,c-9+e*5})end;B.solid(j-5,c-24,10,8);B.box(j-15,c-16,30,36)elseif h==4 then for e=-2,2 do B.solid(j+e*8-2,c-24+bt(e)*3,5,9)end;B.shape({j-22,c-8,j-14,c-16,j+14,c-16,j+22,c-8,j+22,c+4,j-22,c+4},1);B.box(j-10,c+4,20,16)
else for e=-1,1 do local t=j+e*16;B.solid(t-2,c-24,4,8);B.box(t-4,c-16,8,14);B.solid(t-6,c-2,12,7);B.path({t,c+5,t,c+16,t+5,c+18})end end
end
end
end,
[2]=function(V,b,b3,B,u,a,W,dQ,am,ay,eg,et)
return function(g,c)a.text(16,70,b('úDJÔIoÓf')..g.t,400,19)local function bi(F,h)return 46+(h-1)*79,F==1 and 196 or 346 end
B.show('motor',8,116,471,448,function()for F=1,2 do for h=1,5 do local j,R=bi(F,h);ay(F,h,j,R)end end
B.ball(438,196,12,1);for h=0,3 do local t=h*eg/2+0.6;B.shape(B.oval(438+dQ(t)*20,196+et(t)*20,11,9,8),2)end
for h=0,2 do local O=250+h*46;for e=0,3 do B.path({412,O+8+e*8,464,O+8+e*8})end;B.box(410,O,56,40)end
B.shape({404,152,471,152,471,402,404,402},2);B.lines(404,402,67,14,3);B.box(404,402,67,14)for F=1,2 do local R=F==1 and 196 or 346;for p=0,F==1 and 5 or 1 do if F==2 or p==0 or p==5 then B.path({20,R+34+p,404,R+34+p})end end
for h=1,5 do local j=bi(F,h);B.path({j,R+22,j,R+34})end end
end)local l=a.oy;a.oy=0
for F=1,2 do
a.bold(14,F==1 and 132 or 282,F==1 and b('Ğ‘')or b('Ğ˜'),200,17)for h=1,5 do
local j,R=bi(F,h)if g.pr==F and g.pk==h then for e=0,2 do a.box(j-36+e,R-30+e,72-e*2,58-e*2)end end
local n=g.s[am(F,h)];local aw=j+26
a.cut(aw-13,R+24,26,26);a.box(aw-13,R+24,26,26);a.box(aw-12,R+25,24,24)if n==1 then a.g:polyline({aw-7,R+37,aw-2,R+43,aw+8,R+30});a.g:polyline({aw-7,R+38,aw-2,R+44,aw+8,R+31})elseif n==2 then for p=0,1 do a.line(aw-7+p,R+30,aw+7+p,R+44);a.line(aw+7+p,R+30,aw-7+p,R+44)end
else a.ink(aw-2,R+35,5,5)end
a.text(j-38,R+54,u(b3[F][h]),76,13,true)a.hit(j-38,R-32,76,54,W(function()g.pr,g.pk=F,h end),'part '..F..h)a.hit(aw-22,R+22,44,34,W(function()V.motor.look(g,F,h)end),'look '..F..h)end
end
a.oy=l
a.wrap(g.msg or V.motor.sign(g),424,444,25,3)
a.btn(8,512,464,62,g.pr and b('Ğ—jUMf')..a.lower(u(b3[g.pr][g.pk]))..b(' Â· 8 ')or b('Ğ§y jUMF[MCÆNJ'),W(function()if g.pr then V.motor.swap(g)end end))a.btn(8,582,464,68,b('ìÃAÂ· 2èo'),W(function()V.motor.start(g)end))
end
end,
[3]=function(bh,b,u,a,ck,W,I,eh,en)
return function(g,bX,c,aJ,es)local y=bh[g.n][bX]for h=1,4 do
local ai=c+(h-1)*64
a.card(8,ai,464,60,W(function()ck.pick(g,h);g.side=bX end))if g.at==h and g.side==bX then a.ink(8,ai,9,60)end
local d=eh(g,bX,h)a.wrapAt('Â«'..u(en(g,bX,h))..'Â»',24,ai+4,438,19,d and 1 or 2)
if d then a.text(24,ai+36,d,438,15,true)end
end
c=c+260
a.text(16,c,b('Ğ£Ùğ:RMFy*HMQ'),448,16)for p=1,#g.ev do
local j,ai=8+(p-1)%2*234,c+22+I((p-1)/2)*44
local e=bh[g.ev[p][1]][8][g.ev[p][2]]a.card(j,ai,230,40,W(function()ck.ev(g,p)end))
if g.e==p then a.ink(j,ai,7,40)end
a.text(j+14,ai+10,u(e[1]),210,17,true)end
c=c+22+I((#g.ev+1)/2)*44
if g.e then local e=bh[g.ev[g.e][1]][8][g.ev[g.e][2]];a.wrapAt(u(e[1])..': '..u(e[2]),16,c+2,444,19,2)end
a.btn(8,aJ,228,48,b('ı Â· ')..(g.left or 0),W(function()ck.press(g)end))
a.btn(244,aJ,228,48,b('ÀÑŠ'),W(function()es(g)end))end
end,
[4]=function(bh,b1,V,b,u,a,aF)
return function(g,X)local q=X>0 and math.abs(X-V.judge.right(g))or 0
local ce=' '..b('øBj^@SC')..(g.g==1 and b('')or b(''))..b(',  ')..a.lower(u(bh[g.n][g.lies][1]))..'.'
if g.g==1 and X==0 then aF(0,b('úDZAoV]GõH u*pJPj ùNFAÑwCÏ.')..ce)elseif g.g==0 and X>0 then aF(0,b('úZAoV]GĞ§LÕR+SöRÁ=RDÿ.')..ce)
elseif X==0 then aF(3,b('øoVUGĞ§SV@YEpJ ËFX uBB ÅT.'))else aF(q==0 and 3 or q==1 and 2 or 1,q==0 and b('õoVUFA[Ts&CELGĞ—JèYBDJ.')or(X>V.judge.right(g)and b('õoVUFŞÄriZp.')or b('õoVUFŞXSJ= Ï.'))..' '..b('À : ')..a.lower(V.judge.right(g)==5 and V.judge.top()or u(b1[V.judge.right(g)]))..'.')end
end
end,
[5]=function(bh,b1,V,du,b,dD,u,a,dH,W,dO)
return function(g)if not g.ev then V.judge.new(g,g.lv or 1)end
local e=bh[g.n]if g.vote then
dH(e,72,2)a.wrapAt(g.msg or u(e[5]),122,102,346,21,4)a.wrap((g.won==6 and b('Ğ›JWNSIyoUG')or g.won==7 and b('Ğ›JWNSIsÿMG')or b('Ğ›ùBÄRC[ÙG'))
..b('ìuWVNNf')..a.lower(u(b1[1+e[4]]))..'. '..(g.cir<0 and u(dD[g.ct])or g.cir>0 and u(du[g.ct])or b('úy yDÇSDRN.')),196,444,22,4)a.btn(8,296,464,52,b('ø'),W(function()V.judge.rule(g,0)end))
a.text(16,356,b('õ:'),448,19)for h=1,5 do a.btn(8,380+(h-1)*48,464,44,h==5 and V.judge.top()or u(b1[h]),W(function()V.judge.rule(g,h)end))end
return
end
a.btn(8,70,228,44,'',W(function()g.side,g.at=6,nil end));a.text(14,82,u(e[6][1]),216,17,true)
a.btn(244,70,228,44,'',W(function()g.side,g.at=7,nil end));a.text(250,82,u(e[7][1]),216,17,true)a.ink(g.side==6 and 12 or 248,108,220,4)a.wrapAt(g.msg or u(e[5])..b(' ú ')..(g.miss or 0)..'/3.',16,120,448,18,1)dO(g,g.side,142,630,V.judge.show)
end
end,
[6]=function(ab,ah,b,i,aS,ae,u,a,o,T,w,L)
return function(d,h,an,ey)local v=d.traits
if h=='eye'and v.eye then h='blind'end
if h=='deaf'or h=='shell'or h=='lame'then v[h]=v[h]or true
else
if v[h]then return nil end
v[h]=1
for _,e in ipairs(ah[h][3])do d.stats[e[1]]=w(1,d.stats[e[1]]-e[2])end
end
d.health=w(8,d.health-15);d.mood=T((d.mood or 60)-25,0,100);d.stress=T((d.stress or 0)+25,0,100)
if ey then d.pension=w(d.pension or 0,L((a.Civic.meanWeeklyWage(o.Cities()[o.S(a.hero)or d.startCid or 1])or 20)*0.35))end
local n=(an and an..' 'or'')..u(a.Story.TRAITS[h][1])..b('fÑw[Ïê.')aS.add(n,true);a.log(b('Ğ£'),n)
local N=a.Jobs.current
if N and not ab.f then local aL=i.unfit(d,N.roleId,N.craftId,N.load);if aL then a.Jobs.quit();n=n..' '..b('÷ OX*zÔIäDM=.')end end
if not ab.f then ae.push('maimed',{n=n})end
return n
end
end,
[7]=function(G,ah,b,i,a,C)
return function(h)local d,m=a.person,i.price()
local cY=d.vet and true
if not cY and d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return false end
if not a.Week.spend(180)then return false end
return G.tx(function()if not cY then d.cash=d.cash-m end
d.traits[h]=2;for _,e in ipairs(ah[h][3])do d.stats[e[1]]=C(10,d.stats[e[1]]+1)end
a.Body.msg=h=='arm'and b('ÀHÕWzMqeÊN= BÅË*LÄGÀzÄNCB+Sö.')or b('ÀHÕ DM*EáVhHCKGĞ—QEÄ ÁCj.')
return true
end)end
end,
[8]=function(G,b,i,aS,a,E,C)
return function()local d,m=a.person,i.price()*2
if d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return false end
if not a.Week.spend(300)then return false end
return G.tx(function()d.cash=d.cash-m
if E(100)<=(a.year>=1970 and 93 or 75)then d.traits.blind,d.cat=nil,nil;d.stats[6]=C(10,d.stats[6]+3);a.Body.msg=b('ÀVËWÙGÀLØFwÄßSF-wAAí[R.');aS.add(b('Ğ—UCñïÔ.'),true)
else a.Body.msg=b('øCKÚGõO@YE ÅAAYJ.')end
return true
end)end
end,
[9]=function(aD,av,T,E,as,w,C)
return function(g)g.aim,g.sh={},{}for h,K in ipairs(g.ne)do
if K[2]==1 then
if K[3]>0 then K[3]=K[3]-1
else
local b_,di=g.x,g.y
if E(5)<=2 and#g.fr>0 then local k=g.fr[E(#g.fr)];if k[3]==1 then b_,di=k[1],k[2]end end
if E(2)==1 then for c=2,av do g.aim[as(b_,c)]=h end;if g.lv>1 then local n=b_+(E(2)==1 and 1 or-1);if n>=1 and n<=aD then for c=2,av do g.aim[as(n,c)]=h end end end
else local F=T(di-E(2)+1,2,av);for j=w(1,b_-2),C(aD,b_+2)do g.aim[as(j,F)]=h end end
end
end
end
for _=1,g.lv do if E(3)>1 then local j,c=T(g.x+E(5)-3,1,aD),T(g.y+E(4)-3,2,av-1);g.sh[#g.sh+1]=as(j,c)end end
end
end,
[10]=function(V,dw,b,aD,av,al,u,T,E,aF,as,cA,C,cE,dn)
return function(g)
if g.stars then return end
local r=as(g.x,g.y)local c9=g.low
for _,n in ipairs(g.sh)do
if n==r and not g.stars then if E(100)<=(g.m[r]==1 and 55 or c9 and 60 or 85)then if dn(g,b('÷[ Á ^GĞ—tPDJB^qSBÆd.'))then return end end end
for _,k in ipairs(g.fr)do if k[3]==1 and as(k[1],k[2])==n and E(100)<=65 then k[3]=0 end end
if n>aD and n<=aD*(av-1)then g.m[n]=1 end
end
if g.aim[r]and g.m[r]~=1 and g.y<av then
if E(100)<=T((c9 and 32 or 78)-(al.s(3)-5)*4,10,92)then if dn(g,u(dw[C(2,g.hit+1)]))then return end else g.msg=g.msg or b('ÀAäA^FÍç oLÌ^.')end
end
for _,k in ipairs(g.fr)do if k[3]==1 and k[2]>1 then
local t=as(k[1],k[2])if g.aim[t]and g.m[t]~=1 and k[2]<av and E(100)<=45 then k[3]=0
else
local ag=k[2]-1
if ag==1 and cE(g,k[1],1)then
elseif not cA(g,k[1],ag)and not(k[1]==g.x and ag==g.y)and E(10)<=(g.m[t]==1 and 5 or 8)and g.m[as(k[1],ag)]~=2 then k[2]=ag
elseif g.m[as(k[1],ag)]==2 and E(2)==1 then g.m[as(k[1],ag)]=0 end
end
end end
g.low=nil;g.t=g.t-1
if g.y==1 then
local ag=0;for _,k in ipairs(g.fr)do if k[3]==1 then ag=ag+1 end end
local m=(g.hit==0 and 2 or g.hit==1 and 1 or 0)+(ag>=2 and 1 or 0)+(g.sv>0 and 1 or 0)aF(m>=3 and 3 or m>=1 and 2 or 1,b('Ğ¢OPÇGõRRpIFÿÁÒÁFApEÆ^ GøB]ÒVzÿf')..ag..b('  3.'));return
end
if g.t<=0 then aF(1,b('÷tSGúCDeÎPLïpIêFXËB[JFAyC[òÑw^.'));return end
V.soldier.aim(g)end
end,
[11]=function(b,al,a,bt,E,as,cA,w,cE,bq)
return function(g,j,c)
g.msg=nil
local K=cE(g,j,c)if K then
local e=g.ne[K]if w(bt(j-g.x),bt(c-g.y))<=2 and g.gr>0 then g.gr=g.gr-1
if E(100)<=70+al.s(3)*3 then e[2]=0;for r,h in pairs(g.aim)do if h==K then g.aim[r]=nil end end;g.msg=b('Ğ“OQBÏB]GÀtÁ jYJRÏê.')else g.msg=b('Ğ“OQBLSNSG÷]FTÒjßZp.')end
elseif E(100)<=42+al.s(6)*5 then e[3]=1;for r,h in pairs(g.aim)do if h==K then g.aim[r]=nil end end;g.msg=b('ÀtÁ*zï=GĞ¥~Òo.')else g.msg=b('ĞœGÀtÁrJ.')end
return bq(g)end
local k=cA(g,j,c)if w(bt(j-g.x),bt(c-g.y))>1 then a.err=b('Ğ¢çEÆÔ+ööİNË.');return end
if k then
if g.fr[k][3]==0 then g.fr[k][3]=1;g.sv=g.sv+1;g.msg=b('ÀLJGúWîJFwYUPj*Ø.');return bq(g)end
a.err=b('Ğ¢ .');return
end
if j==g.x and c==g.y then g.low=1;return bq(g)end
if g.m[as(j,c)]==2 then g.m[as(j,c)]=0;g.msg=b('ÀHYéBïBAOd.');return bq(g)end
g.x,g.y=j,c;bq(g)
end
end,
[12]=function(aK,a1,V,b,aD,av,a,a3,aU,W,aF,I,c0,as,L,bq)
return function(g,c)local l=a.oy;a.oy=0
a.box(a3-2,aU-2,a1*aD+4,aK*av+4);a.box(a3-3,aU-3,a1*aD+6,aK*av+6)for h,ai in ipairs({aU+aK-7,aU+aK*(av-1)+4})do
local d={};for e=0,14 do d[#d+1]=a3+e*32;d[#d+1]=ai+(e%2)*4 end;a.g:polyline(d);for p=1,#d,2 do d[p+1]=d[p+1]+3 end;a.g:polyline(d)
end
for ai=1,av do for j=1,aD do
local r=as(j,ai);local A,X=a3+(j-0.5)*a1,aU+I((ai-0.5)*aK)if g.aim[r]and ai<av then for e=0,5 do a.line(A-30+e*10,X+20,A-20+e*10,X-20)end end
if g.m[r]==1 then local d,F={},{};for e=0,10 do local t=e*0.6283;d[#d+1]=L(A+math.cos(t)*25);d[#d+1]=L(X+3+math.sin(t)*14);F[#F+1]=L(A+math.cos(t)*17);F[#F+1]=L(X+5+math.sin(t)*8)end;a.cut(A-17,X-6,34,18);a.g:polyline(d);a.g:polyline(F)
elseif g.m[r]==2 then for e=-1,1 do a.line(A+e*18-8,X-8,A+e*18+8,X+8);a.line(A+e*18+8,X-8,A+e*18-8,X+8)end;a.line(A-28,X,A+28,X)end
end end
for _,n in ipairs(g.sh)do local j,ai=(n-1)%aD+1,I((n-1)/aD)+1;local A,X=a3+(j-0.5)*a1,aU+I((ai-0.5)*aK);for F=17,18 do local d={};for e=0,12 do d[#d+1]=L(A+math.cos(e*0.5236)*F);d[#d+1]=L(X+math.sin(e*0.5236)*F)end;a.g:polyline(d)end;a.ink(A-2,X-21,4,8);a.ink(A-2,X+14,4,8);a.ink(A-22,X-2,8,4);a.ink(A+14,X-2,8,4)end
for _,K in ipairs(g.ne)do local A,X=a3+(K[1]-0.5)*a1,aU+aK/2
if K[2]==1 then a.ink(A-20,X-8,40,14);a.cut(A-12,X-3,24,4);a.ink(A-3,X+4,6,12);if K[3]>0 then a.cut(A-18,X-6,36,3)end else a.line(A-18,X-8,A+18,X+8);a.line(A+18,X-8,A-18,X+8)end
end
for _,k in ipairs(g.fr)do c0(a3+(k[1]-0.5)*a1,aU+I((k[2]-0.5)*aK),false,k[3]==0)end
c0(a3+(g.x-0.5)*a1,aU+I((g.y-0.5)*aK),true)for ai=1,av do for j=1,aD do a.hit(a3+(j-1)*a1,aU+(ai-1)*aK,a1,aK,W(function()V.soldier.tap(g,j,ai)end),j..':'..ai)end end
a.oy=l
a.bold(16,446,b('Ğ : ')..g.hit..b('  3'),170,18);a.text(186,447,b('  ')..g.t..b('ãÜOQ ')..g.gr,240,17)
a.wrap(g.msg or b('ÛPôÁ]hTGĞ¨zVT:WöBdÍÓ DSÇGşÅ:WöBÁW[.'),474,410,23,3)a.btn(8,552,228,56,b('Ğ—'),W(function()g.msg=nil;g.low=1;bq(g)end))
a.btn(244,552,228,56,b('úKA[s'),W(function()aF(0,b('ÛPLïpIWØöÒOöGøw&ÏEÉîJFAÑwE].'))end))end
end,
[13]=function(V,b,cg,al,E,aF,w,C,L)
return function(g)local aN={}local function bT(h)return b('Ğ£ ')..h..': 'end
local c5=L((al.s(4)-5)/3)for h,n in ipairs(g.s)do
local by=cg[n.t][2]if n.atk then
local t,q=n.u+E(3)-1+(n.fire and 1 or 0)+w(0,c5),n.e+(n.hit and 0 or by)+E(3)-1
if n.e==0 or t>q then n.p=n.p+1;n.e=w(0,n.e-1);if n.e>0 and E(3)==1 then n.u=n.u-1;g.lost=g.lost+1 end;n.dig=nil;aN[#aN+1]=bT(h)..b('äop.')
else local m=q-t>=3 and 2 or 1;m=C(m,n.u);n.u=n.u-m;g.lost=g.lost+m;if t==q then n.e=w(0,n.e-1)end;aN[#aN+1]=bT(h)..b('Qísïd.')end
elseif n.hit then
local t,q=n.e+E(3)-1,n.u>0 and n.u+by+(n.dig and 1 or 0)+E(3)-1+w(0,c5)or 0
if n.u==0 then n.p=n.p-2;aN[#aN+1]=bT(h)..b('O*HÁ*ED^èÃ.')elseif t>q then n.p=n.p-1;n.u=n.u-1;g.lost=g.lost+1;n.dig=nil;aN[#aN+1]=bT(h)..b('.')else n.e=w(0,n.e-1);aN[#aN+1]=bT(h)..b(' .')end
end
n.atk,n.fire=nil,nil
end
if g.er>0 and E(3)>1 then g.er=g.er-1;local bz=1;for h,n in ipairs(g.s)do if n.e<g.s[bz].e then bz=h end end;g.s[bz].e=g.s[bz].e+1;if g.s[bz].see then g.s[bz].see=nil end end
local af,dl,c7=0,nil,nil
for _,n in ipairs(g.s)do af=af+n.p;if n.p>=3 then dl=1 elseif n.p<=-3 then c7=1 end end
local aI=b(' øCñïpIQJuVf')..g.lost..'.'g.log=aN;g.d=g.d+1;g.o=3;g.sum=af
if c7 then aF(0,b('Ğ¤H*HÊGĞ¨ßÕJëSÏFT sAÆDYó')..aI)
elseif dl then aF(g.lost<=3 and 3 or 2,b('ÀHå! õO X~MFH Ë&GşAió')..aI)elseif g.d>6 then aF(af>=3 and 3 or af>=1 and 2 or af>=-1 and 1 or 0,(af>=1 and b('Ğ›&WodILÁGøBTCÑwYÿoBTOê.')or af>=-1 and b('õÁ áJÔIKAj GşHCö.')or b('Ğ›& XàGõj*pòöÒSÏO.'))..aI)
else V.command.plan(g)end
end
end,
[14]=function(B)
return function(v,j,c)if v==2 then for h=0,4 do local t,O=j+({-28,-10,8,26,-1})[h+1],c+({0,-5,2,-3,9})[h+1];B.shape({t-8,O+8,t,O-10,t+8,O+8},3)end
elseif v==3 then for h=0,2 do B.path({j-34+h*8,c+10-h*8,j-14+h*4,c-2-h*6,j+14-h*4,c-2-h*6,j+34-h*8,c+10-h*8})end
elseif v==4 then for p=-1,1,2 do B.path({j-45,c+p*5,j-22,c-5+p*5,j,c+3+p*5,j+22,c-5+p*5,j+45,c+p*5})end
elseif v==5 then B.house(j-18,c+10,18,14);B.house(j+14,c+10,22,16)end
end
end,
[15]=function(V,b,cg,cN,ba,B,cP,az,u,a,W,T,I,cX,c3)
return function(g,c)local am='';for _,n in ipairs(g.s)do am=am..n.t..':'..n.p..','end
a.text(16,70,b('ı ')..g.d..b('  6ã*zîV ')..g.o..b(' Â·  ')..g.r..b(' Â·  ')..g.gun,420,17)
B.show('staff'..am,8,112,471,392,function()local d,e={},{}for h,n in ipairs(g.s)do local j,R=ba+(h-1)*az,cN-n.p*cP;d[#d+1]=j;d[#d+1]=R;d[#d+1]=j+az;d[#d+1]=R
for p=0,7 do B.path({j+4+p*11,R-2,j+10+p*11,R-10})end
c3(n.t,j+az/2,R-34);c3(n.t,j+az/2,R+72)
end
for p=0,2 do local R={};for r=1,#d,2 do R[r],R[r+1]=d[r],d[r+1]+p end;B.path(R)end
for h=1,4 do for p=0,13 do B.path({ba+h*az,116+p*20,ba+h*az,124+p*20})end end
B.box(ba-3,113,az*5+6,278);B.box(ba-1,115,az*5+2,274)end)local l=a.oy;a.oy=0
for h,n in ipairs(g.s)do
local j,R=ba+(h-1)*az+az/2,cN-n.p*cP
cX(j,T(R-66,130,360),(n.see)and tostring(n.e)or'?',false)cX(j,T(R+34,130,374),tostring(n.u),true)if n.dig then for p=0,4 do a.box(j-34+p*14,R+8,13,7)end end
if n.atk then for p=-2,2 do a.line(j+32+p,R+30,j+32+p,R-14)end;for p=0,9 do a.line(j+32-p,R-14+p,j+32+p,R-14+p)end end
if n.hit and n.see then for p=-1,1 do a.line(j-32+p,R-46,j-32+p,R+4)end;for p=0,9 do a.line(j-32-p,R+4-p,j-32+p,R+4-p)end end
if g.sel==h then for p=1,3 do a.box(ba+(h-1)*az+p,115+p,az-p*2,274-p*2)end end
a.hit(ba+(h-1)*az,114,az,276,W(function()g.sel=h end),'sector '..h)
end
a.oy=l
local n=g.s[g.sel];local v=cg[n.t]local ai=372
a.bold(16,ai,b('Ğ£ ')..g.sel..': '..u(v[1])..(v[2]>0 and b(',  +')..v[2]or''),250,18)a.text(266,ai+1,n.see and(n.hit and b('OÜXVMßê!')or b(' '))or b('wPOFÃ]'),200,16)
if#g.log>0 then a.wrap(table.concat(g.log,' '),ai+26,444,20,3)else a.wrap(b('õAÑ„àAÁÎF&GÛLMCDéqXêCzî.'),ai+26,444,20,3)end
local dp={{'add',b('À')},{'back',b('õ ')},{'see',b('Ğ ')},{'gun',b('Ğ')},{'dig',b('ú')},{'atk',b('Ğ')}}
for h,O in ipairs(dp)do a.btn(8+(h-1)%3*156,466+I((h-1)/3)*52,152,46,O[2],W(function()V.command.order(g,O[1])end))end
a.btn(8,574,464,60,b('øfpKÖzî'),W(function()V.command.night(g)end))end
end,
[16]=function(ab,b,i,a,o,E)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('ĞœÑBÉzÊö.');return false end
local aX=ab.inArmy()local aL=not aX and i.unfit(d,116,24,3)or(i.has(d,'blind')or d.traits.lame)and b(' DHRCLÓ')
if aL then return b('ş^prXSBAïàf')..aL..b('Gõd XDZA^.')end
if ab.f then return''end
local bN,ei=nil,d.cash
if not aX and a.Jobs.current then bN=a.Jobs.current;a.Jobs.quit();bN.shiftsDone,bN.owed=0,0;d.cash=ei end
ab.f={r=aX or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bN,debt=d.rentDebt,cid=o.S(a.hero),q=E(3),was=aX}a.screen='front'return b('õjPòKFæËq^LG÷KAJ.')
end
end,
[17]=function(ab,a,w)
return function(d,aj)local k=ab.f
local bd=a.noEvents;a.noEvents=true
local aG,N,bk=a.Week.newLedger(d),a.Jobs.current,d.cash
if k.was then a.Jobs.current=nil end
for _=1,aj do
d.satiety=w(d.satiety,60);d.energy=w(d.energy,60);d.illness=0;d.health=w(d.health,45)
aG.stopReason=nil;d.cash,d.rentDebt=w(d.cash,bk),k.debt
if a.Week.passNight(aG,'dorm')=='dead'then break end
end
if k.was then a.Jobs.current=N end
a.noEvents=bd
end
end,
[18]=function(ab,G,aC,ap,a,T,eb)
return function()local k,d=ab.f,a.person
if not k or k.over then return false end
if ab.fighting()then a.screen='hands';return true end
return G.tx(function()eb(d,19)if not d.alive then ab.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if aC.cur and not aC.cur.stars then aC.cur=nil end
local ee=ap.craftLevel(d,24)return aC.gig(k.r>=119 and'command'or'soldier',{id='front',lv=T(k.n-(ee>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[19]=function(ab,ap,b,i,bF,u,a,T,E,cS,w)
return function(g,a7)
local k,d=ab.f,a.person
if not k then return''end
local aa={}k.sum=k.sum+a7;k.n=k.n+1;k.q=E(3)d.stress=T((d.stress or 0)+8,0,100);ap.gainCraft(d,24,5+a7*2)if g.k=='soldier'then
d.health=w(12,d.health-g.hit*14)if g.hit>=3 and E(100)<=(a.year<1943 and 14 or 9)then cS(d,b('øCñï=WrÍ.'));return b('õOASòwÚÙ.')end
local aL=g.hit>=3 and 55 or g.hit==2 and 14 or g.hit==1 and 3 or 0
if E(100)<=aL then
local h=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[E(10)]local n=i.give(d,h,b('Ğ ×UCÆÑ„Hó'),true);if n then aa[#aa+1]=n;k.home=1 end
elseif g.hit>=3 then aa[#aa+1]=b('Ğœ=ùÜÔMJFAVBùS.');a.Body.hurt(d,E(2)==1 and'cut'or'ribs','')end
if g.sv and g.sv>0 and a7>0 then k.med=w(k.med or 0,2)end
if g.hit>=3 and not k.home and E(2)==1 then k.home=1 end
elseif a7==0 and E(100)<=5 then cS(d,b('÷[rJP .'));return b('÷[rJP .')end
if a7==3 then k.med=w(k.med or 0,k.r>=119 and 3 or 1)end
if a7>=2 and k.r~=118 and k.r~=120 and E(100)<=(a7==3 and 75 or 35)then k.r=k.r+1;aa[#aa+1]=b('õdrÄZf')..u(bF[k.r])..'.'elseif a7==3 and k.r==118 and(d.edu or 1)>=3 and E(3)==1 then k.r=119;aa[#aa+1]=b('õj@òK:PrV&.')end
if k.n>3 or k.home then k.over=1 end
local bd=ab.war();if bd then bd.tilt=T((bd.tilt or 0)+(a7-1.5)*(k.r>=119 and 6 or 1.5),-25,25)end
return table.concat(aa,' ')end
end,
[20]=function(ab,G,ap,ah,b,i,ch,aS,bF,ae,u,a,o,w)
return function()local k,d=ab.f,a.person;if not k then return false end
return G.tx(function()d.mil=w(d.mil or 0,k.r);d.cash=d.cash+30+(k.r-115)*15;d.rentDebt=k.debt
d.vet={y=a.year,w=d.vet and not ab.war()and d.vet.w or 1,m=k.med and 1 or d.vet and d.vet.m or 0,live=ab.war()and 1 or nil}if k.med then ap.gainCraft(d,24,4);if k.cid then a.Politics.addFame(k.cid,k.med*5)end end
local n=b('Ğ¤HrsGĞ§of')..u(bF[k.r])..(k.med and b('F[Oêf')..u(ch[k.med])or'')..'.'
aS.add(n,true);a.log(b('Ğ'),n)if k.job and o.S(a.hero)==k.job.cid and not a.Jobs.current and not i.unfit(d,k.job.roleId,k.job.craftId,k.job.load)then a.Jobs.current=k.job;d.job,d.jobTitle=k.job.roleId,k.job.posTitle..' Â· '..(k.job.employer or'');a.err=b('ĞœÃEÆOXCOZ.')
elseif k.was and a.Jobs.current then
if i.unfit(d,k.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b('õd*H~ZAEWrÁ^qU.')elseif k.r>k.was then ab.promote(k.r)end
end
local bd=ab.war();if bd then bd.served=1 end
ab.f=nil;a.screen=o.S(a.hero)and'place'or'map'local aL;for _,h in ipairs({'blind','leg','arm','eye'})do if not aL and i.has(d,h)and not d.seen1 then aL=h end end
if aL and d.pension then d.seen1=1;ae.push('maimed',{n=u(ah[aL][1])..'.'})end
return true
end)end
end,
[21]=function(ab,G,ds,b,al,aS,a,o)
return function()local k,d=ab.f,a.person;if not k or k.over then return false end
return G.tx(function()local f=k.cid or d.startCid or 1
if k.was and a.Jobs.current then a.Jobs.quit()end
ab.f=nil;a.screen=o.S(a.hero)and'place'or'map'
aS.add(b('Ğ£ÁW Ñ„HBÕ OU.'),true);d.mil=nil
if al.hit((al.sneak(48)))then a.err=b('Ğ¢A]AÌ^qAOGõdRC[ÙFŞÆÿICÉ~M.');a.Politics.addFame(f,-10)
else a.err=b('ÀQÅIDNZPdßPeEO.');ds.openCase(f,b('ıÕLDØ'),60,40,2)end
return true
end)end
end,
[22]=function(ab,ap,b,ch,b3,B,bF,u,a,o,C)
return function()local k,d=ab.f,a.person
if not k then a.screen=o.S(a.hero)and'place'or'map';return end
a.header(b('Ğ¤'),b(': ')..u(bF[k.r])..b('ãÍÁrsA')..k.n-1 ..b('  3'))B.show('front'..C(3,k.n),8,88,471,330,function()B.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});B.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for F=0,2 do for h=0,6 do B.shape(B.oval(276+h*30+F%2*14,292-F*17,17,9,12),F==1 and 3 or 2)end end
for h=0,3 do local j=262+h*64;B.path({j,246,j+20,206});B.path({j+20,246,j,206});B.path({j-8,232,j+60,222});B.path({j-8,218,j+60,234})end
B.solid(62,224,8,76);B.box(40,252,52,48);B.shape({20,252,66,218,112,252},3)
for h=0,2 do local j=330+h*46;for e=0,3 do B.ball(j+e*5,170-e*15-h*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
B.path({8,196,90,182,180,190,280,178,380,188,471,180})B.path({120,120,128,112,136,118,144,112,152,120});B.path({176,138,182,132,188,137,194,132,200,138})
for p=0,2 do B.path({8,301+p,471,301+p})end;B.lines(8,304,463,22,5)end)local c=322
if k.over then
c=a.wrap(k.home and b('ıPdPÆuZd:RÔZğFKÕFSCäD&.')or b('õWHPSGøBØJCON iÃFA&wÉ[NF T^Òtó'),c,444,26,4)+8
if k.med then c=a.wrap(b('÷PjA^h+N ')..u(ch[k.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b('ı'),ab.home)return
end
c=a.wrap(u(b3[k.n][k.q]),c,444,26,4)+8
a.wrap(k.r>=119 and b('õL+AOUGõTA^×NCÄ.')or b('Ğ§LÕÒA+SAQTGõCSEAEhO.'),c,444,24,2)
a.text(16,520,b('Ğ— ')..d.health..b('ãPí')..ap.craftLevel(d,24),448,18)a.btn(8,552,464,70,ab.fighting()and b('õLÓ=PÍ')or b('õ '),ab.battle)if ab.fighting()then return end
a.btn(8,632,464,54,b('Ğ£A]öôLÕ Ì'),function()a.confirm(b('ıÕLHQ?'),b('Ğ•AKöFNWGĞ•AÉKöFKÖNCj.'),ab.desert,b('Ğ£'))end)
end
end,
[23]=function(G,ap,b,a,T)
return function(cz,cD,bk,aV,cU)
return{cz,function()local d=a.person
if d.cash<bk then a.err=b('ø ')..a.dollars(bk)..'.';return end
if not a.Week.spend(cD)then return end
G.tx(function()d.cash=d.cash-bk
d.stress=T((d.stress or 0)-(aV.n or 0),0,100);d.satiety=T(d.satiety+(aV.s or 0),0,100)
d.energy=T(d.energy+(aV.e or 0),0,100);d.mood=T((d.mood or 60)+(aV.m or 0),0,100)if aV.h then ap.heal(d,aV.h)end
if cU then cU(d)end
a.err=a.err or b('÷JEÏó')end)end}end
end,
[24]=function(G,S,b,a,o,W,T,bm,w,D,cI)
return function(h)local d,f=a.person,o.S(a.hero)local v=f and o.Cities()[f];if v and v.ghost then f,v=nil,nil end
local aa={}local function Q(j)if j and#aa<7 then aa[#aa+1]=j end end
local dg=a.Week.tempo=='hard'and{b('÷Öt OX'),function()G.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢LIOXNC y^Òtó')end}local bN=a.Jobs.current
if h==4 then
Q(dg)if v then
Q(W(b('Àã 1ôãRLÄ -10'),60,0,{n=10,m=6,s=-2}))Q(W(b('Ğ‘ã 1ô 30èoF')..a.dollars(a.Civic.at(4))..b('ãRLÄ -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
Q(W(b('Ğ‘×ã 2ôF')..a.dollars(a.Civic.at(3))..b(' Â·  -15,  +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if v.class>=2 then Q(W(b('Ğ ÃOã 1ô 30èoF')..a.dollars(a.Civic.at(9))..b('ãRLÄ -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
Q(bm(b('ş öfÌ+BÂ·RLÄ -3'),'place',3))else Q(W(b('ÀÔNI Úã 1ôãRLÄ -7'),60,0,{n=7,m=4}))end
Q(cI(b('ıUIXBÂ·RLÄ -12')))
elseif h==3 then
if(d.rations or 0)>0 then Q({b('÷ÑŠÃIÁã ÃI')..d.rations,function()a.UI.eatRation()end})end
if v then
Q(W(b('÷YVã 45èoF')..a.dollars(a.Civic.at(2))..b(' Â·  +42'),45,a.Civic.at(2),{s=42,m=5}))
if v.class>=2 then Q(W(b('Ğ ÃOã 1ô 30èoF')..a.dollars(a.Civic.at(9))..b(' Â·  +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
Q(W(b('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if S.guest and D()-S.guest<6 then a.person.satiety=w(0,a.person.satiety-25);a.err=b('õdßCiZAÆÑR+SGıòIAKXSAÆd.')else a.err=b('øiZGĞ˜ OîòECØAYÕ&.')end;S.guest=D()end))
Q(bm(b('şÖ+P@e'),'shop'))end
Q(bm(b('Ğ•DIçCT@U:*× +'),'week_plan'))elseif h==2 then
Q(dg)if d.napDay~=D()then Q({b('À Â· 2  Â·  +')..(G.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;G.tx(function()d.napDay=D();d.energy=T(d.energy+(G.cfg.napEnergy or 12),0,100)end);a.err=b('ıBdBT@CoÓ.')end})end
if v and S.cup~=D()then Q(W(b('ş Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()S.cup=D()end))end
Q({b('Ğ›IÈEd'),function()a.Week.advanceTurn(1)end})
Q(cI(b('ıUIXBÕWU')))if f and d.housing~='own'then Q(bm(b('Ğ–ZÁr:WuÜ'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then Q({b('ÀoÇITDEÂ· ÃI')..d.meds,function()a.UI.takeMeds()end})end
Q(bm(b('Ğ§wYMqT M'),'body'))if v then Q(bm(b('ş '),'clinic'))end
if v and S.walk~=D()then Q(W(b('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()S.walk=D()end))end
Q(cI(b('ıUIrDS')))Q(bm(b('ÀMQ= :*× +'),'week_plan'))end
return aa
end
end,
[25]=function(b,a)
return function(d,h)local _,er,cZ=a.Week.shelterInfo(d)if h==4 then
local m=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b('Ğ§tÍçFt GÀÔC70 tÌEODÁPØC+UCAÏCsYNGøIjB&N ')..m..b('F[ÅöÒÁhtFYFiqp.')..(d.traits and d.traits.shell and b(' şu@yN 2P@U.')or'')
elseif h==3 then return b('÷áIOM= T@UGĞœUC35:Wu CAeC~MGøYIÑwY~.')elseif h==2 then return b('Ğ‘~HDIØOÿNWuG÷dPRNCf')..a.lower(tostring(er))..(type(cZ)=='number'and', +'..cZ or'')..b('G÷UBX&N X 32@E56.')end
return b('Ğ—eCOÇÍYÕ&FY~FOq]AÆÙùGĞ DÁ uE+U]:WuF+FO.')end
end,
[26]=function(b,bE,u,a,T,I,ek,dj,an)
return function()local d=a.person
local h=T(a.filter or 4,1,4)a.header(b('şW*zÃAré'),u(bE[h])..': '..dj(d,h)..b('  100'))a.tabs({u(bE[1]),u(bE[2]),u(bE[3]),u(bE[4])})a.box(8,206,464,18);a.ink(10,208,I(460*T(dj(d,h),0,100)/100),14)
local c=a.wrap(an(d,h),232,444,22,4)+8
a.bold(16,c,b('Ğ§wKæNWd:'),448,19);c=c+27
for _,F in ipairs(ek(h))do if c+48<=700 then a.btn(8,c,464,48,F[1],F[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[27]=function(b,s,a,T,I,w,C)
return function(c,bP)s.sum=T(s.sum,0,w(0,bP))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(s.sum),448,30,true)local function am(g,F,y,cz,bl)a.btn(8+g*93,c+62+F*54,y,50,cz,bl)end
local function Q(e)return function()s.sum=C(bP,s.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for F=0,2 do for g=0,2 do local e=tostring(F*3+g+1);am(g,F,89,e,Q(e))end end
am(0,3,89,'0',Q('0'));am(1,3,89,'00',Q('00'));am(2,3,89,b('÷'),function()s.sum=I(s.sum/10)end)
am(3,0,182,b('õÁ'),function()s.sum=bP end)am(3,1,182,b('À'),function()s.sum=I(bP/2)end)am(3,2,182,b('ı '),function()s.sum=I(bP/10)end)am(3,3,182,b('÷'),function()s.sum=0 end)
return c+62+4*54+4
end
end,
[28]=function(G,b,ac,s,Z,a,I,w,C)
return function(f,m)local d=a.person
local _,aB=Z.ensureCityGov(f)m=I(m)if Z.mayorCid~=f or m<1 then return false,b('ø .')end
if m>aB then return false,b('õ îÉDçEN.')end
return G.tx(function()local ay=m/w(1,aB)Z.treasury[f]=aB-m;d.cash=d.cash+m
ac.took=ac.took+m;ac.susp=C(100,ac.susp+s.noise(aB,m))
d.stress=C(100,(d.stress or 0)+4+I(ay*14))if ay>=0.3 then Z.changeApproval(f,-I(ay*20))end
a.err=ay>=0.8 and b('õWÑ„CáJdITGĞ‘JLWXMëÁqYMGıEAM×ÎC&.')
or ay>=0.3 and b('Ğ§t~× SCså=GĞ£MS sLQ sQFAuAy Ñ^Wä=.')or ay>=0.05 and b('ÀHSAT ûtu Ñ„u[üGĞ¤uÆÜeCN.')
or b('øwÉjNZGşN=.')a.log(b('ş'),b('õ : ')..a.dollars(m)..'.')return true
end)end
end,
[29]=function(o)
return function(f)local cu,j,c=o.Cities()[f].country,o.xy(o.cityHex(f))local bu={}for h,v in ipairs(o.Cities())do
if v.country~=cu and not v.ghost then
local t,O=o.xy(o.cityHex(h));local q=(t-j)^2+(O-c)^2
local e=bu[v.country]if not e or q<e[2]then bu[v.country]={h,q}end
end
end
local aa={}for _,e in pairs(bu)do aa[#aa+1]=e end
table.sort(aa,function(t,O)return t[2]<O[2]or t[2]==O[2]and t[1]<O[1]end)for h=1,#aa do aa[h]=aa[h][1]end
while#aa>3 do aa[#aa]=nil end
return aa
end
end,
[30]=function(G,b,ad,ac,s,Z,z,a,o,E,I,C,bS,D)
return function(f,h,br)local d=a.person
if Z.mayorCid~=f or o.S(a.hero)~=f then return false,b('Ğ‘È[EWØÏEeê.')end
if not o.Cities()[br or 0]then return false,b('Ğ‘ÈËê:@Å DORN.')end
local bv,ed,aR=s.fare(h,f),s.chance(h),ac.took
if d.cash<bv then return false,b('ø ')..a.dollars(bv)..'.'end
if not a.Week.spend(240)then return false,a.err end
return G.tx(function()d.cash=d.cash-bv;d.stress=C(100,(d.stress or 0)+15)local bb=aR>0 and b('ş]ODØ')or b('Ğ‘ÏDErD')local bJ,aj=120+I(C(aR,4000000)/4),aR>0 and s.term(f,aR)or 14
local cu=o.Cities()[f].country
if a.Odds.hit(ed)then
s.owe(f,aR)bS(br)local J=ad.openCase(f,bb,bJ,aj,7);if a.Code.grand(f,aR)then J.grand=1 end
ac.fall(b('ĞœÑßJqÉñï=GøBDYCáJpIöAA+Mh.'))
Z.addFame(f,-60)if aR>0 then z.hunt={cu,aR,D()+25+E(40)}end
if a.Past then a.Past.add(b('ÀyÏ BO&ùW î]f')..o.title(o.Cities()[br])..', '..a.dollars(aR)..'.',true)end
a.err=b('Ğ“O&ùBKsG')..o.title(o.Cities()[br])..b(':RVheFDåht~×Gı^hLISFjW.')
a.log(b('À'),a.err)a.screen='place'else
s.owe(f,aR);s.seize()local J=ad.openCase(f,bb,bJ,aj,3);if a.Code.grand(f,aR)then J.grand=1 end
ac.fall(b('ĞœÑBAÜO&ùPÃCôt~×^.'))
Z.addFame(f,-40)a.err=h==1 and b('ÀÚO&&rXSëdKFÆdqäZFCGıUAsJFLÕÒAW.')
or h==2 and b('Ğ›~íSBÆSIK*HeGıUAsJFLÕÒAW.')or b('úÃ JFKít~× XåJGıUAsJFLÕÒAW.')
a.log(b('À'),a.err)a.screen='place'end
return true
end)end
end,
[31]=function(b,s,Z,z,u,a,o,w,C,L,dk)
return function(f,m)local a0=s.given(f)local ag=w(m>=20 and 1 or 0,L(dk(f,a0+m))-L(dk(f,a0)))
if a0>0 and m<20 then ag=0 end
local ej=s.rank(f,a0)z.g[f]=a0+m
Z.addFame(f,ag)if Z.mayorCid==f then Z.changeApproval(f,C(15,L(ag/2)))end
local F=s.rank(f)if F and F~=ej then
a.log(b('Ğ‘à~]D'),o.title(o.Cities()[f])..': '..u(F[2])..'.')
if a.Past then a.Past.add(b('Ğœù, ')..o.title(o.Cities()[f])..': '..u(F[2])..'.')end
return ag,F
end
return ag
end
end,
[32]=function(G,a2,b,ac,s,Z,u,P,a,o,I,w,C,L)
return function(f,aH,m)local d=a.person
m=I(m)if m<1 then return false,b('ø .')end
if m>d.cash then return false,b('øCQN@UÏ.')end
local _,aB=Z.ensureCityGov(f)return G.tx(function()d.cash=d.cash-m
local n
if aH=='town'then
Z.treasury[f]=aB+m
if Z.mayorCid==f and ac.took>0 then
local O=C(m,ac.took);ac.susp=w(0,ac.susp-L(40*O/ac.took));ac.took=ac.took-O
n=b('ıUAñïpIWÑ„GĞ‘JLPïqKÁ*Ö.')else n=b('õ îï ÏE')..a.dollars(m)..'.'end
elseif aH=='poor'then
if a.Power then a.Power.honor=a.Power.honor+C(5,1+I(m/200))end
d.mood=C(100,(d.mood or 60)+C(15,3+I(m/100)));d.stress=w(0,(d.stress or 0)-C(12,2+I(m/100)))local d5=I(m/w(0.2,Z.flow(f).wage/60))n=b('ú+V QMë')..a.num(d5)..b('GúL+IÙÊFÜD.')
else
local y=s.weeks(f,aH,m)if y>=1 then
local t=Z.acts[f]or{};Z.acts[f]=t
local l=t[aH]t[aH]={w(l and l[1]or 0,y>=26 and 2 or 1),C(104,(l and l[1]>0 and l[2]or 0)+y)}a2.refresh();P.touch()n=b('Ğ¥QMRYF+Sf')..t[aH][2]..'.'
else n=({care=b('şZAoqO&GĞ“O&rpòÊ Ut.'),edu=b('şZAyGøBÁßCÿÓFXËBÄ.'),clean=b('ÀÔZAÙGÀLÊWyíC~yZ.')})[aH]end
end
local ag,F=s.note(f,m)a.err=n..(ag>0 and b(' Ğ˜ +')..ag..'.'or'')..(F and b(' Ğ¢LIÄf')..u(F[2])..'.'or'')a.log(b('Ğœù'),o.title(o.Cities()[f])..': '..a.dollars(m)..'. '..n)s.sum=0
return true
end)end
end,
[33]=function(b,ac,s,Z,u,P,a,o,w,aY,bB)
return function(f,v)
local k=Z.flow(f)local dh,aB=Z.ensureCityGov(f)local de,eu,aO=Z.cityBudgetNumbers(f)local aX=P.revenue(f)local ax=de-w(0,aX)local bj=k.people+k.firms+k.land
a.header(b('ıUAeê'),o.title(v)..b('ã îÆ')..s.short(aB))
local c=78
a.bold(16,c,b('Àz~M B+Sö ')..s.short(de),448,21);c=c+32
bB(c,b('÷ , ')..aY(dh*0.6),s.short(ax*k.people/bj),a.num(k.work)..b('ôSGKöPW+t ')..a.dollars(k.wage));c=c+50
bB(c,b('÷*+zÇF')..aY(dh*0.25),s.short(ax*k.firms/bj),b('+zÇh')..a.num(v.firms or 0)..b('Fäêöë')..s.short(k.sales));c=c+50
bB(c,b('÷ tAA^V'),s.short(ax*k.land/bj));c=c+28
if aX>0 then bB(c,b('ÀáHAeê'),s.short(aX));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b('Ğ£~M B+Sö ')..s.short(eu),448,21);c=c+32
for _,bf in ipairs(ac.LINES)do
a.card(8,c-4,464,38,function()s.mode,s.arg,s.up='line',bf[1],'flow'end)
a.text(18,c+4,u(bf[2]),270,18);a.bold(300,c+4,s.short(ac.cost(f,bf)),130,19,true);a.bold(448,c+2,'â€º',20,22)c=c+42
end
if aX<0 then bB(c,b('ÀáHAeê'),s.short(-aX));c=c+28 end
if ac.debt>0 and Z.mayorCid==f then bB(c,b('Ğ—Á'),s.short(ac.debtWk or 0));c=c+28 end
a.bold(16,c+4,b('Ğ˜ÚR+SA')..(aO>=0 and'+'or'')..s.short(aO),448,20)end
end,
[34]=function(b,ac,s,Z,dE,u,a,o,bQ)
return function(f,v)local bf=bQ(s.arg)or ac.LINES[1]local am=bf[1]a.header(u(bf[2]),o.title(v)..b('ã@UA')..ac.level(f,am)..'%')
a.bold(16,80,b('õ ö ')..a.dollars(ac.cost(f,bf)),448,24)local c=124
if ac.cost(f,bf)==0 then c=a.wrap(b('÷dÜe BÑwÉQMfğßURN ZAUAá×VU.'),c,444,24)
else for h,p in ipairs(dE[am])do
local m,aP,af=s.staff(f,am,h)a.card(8,c,464,74)a.bold(18,c+9,u(p[1]),300,20);a.bold(322,c+9,s.short(af),140,20,true)a.text(18,c+42,m and(a.num(m)..b('ôSGÂ·*E')..a.dollars(aP)..b('PR+Sö'))or b('ÿFBÉö'),440,18)
c=c+82
end end
a.wrap(b('÷+ sQBÜeC')..a.dollars(Z.flow(f).wage)..b('PR+SöGĞ£NCUFAöhD×NèUó'),c+8,444,24)end
end,
[35]=function(b,ac,s,Z,a,w,bW,a_)
return function(f,v)
local _,aB=Z.ensureCityGov(f)aB=w(0,aB)a.header(b('õÇI îÎ'),b(' îÉ')..a.dollars(aB))local c=a.wrap(ac.took>0 and b('ÛßCA')..a.dollars(ac.took)..'. '..b('÷ ÿÁ?')or b('÷ç? Ğ§tÍçCY îÎFtÍDCÁ QÇ=.'),80,444,25,3)+8
c=bW(c,aB)local m=s.sum
local ay=m/w(1,aB)a.bold(16,c+6,m<1 and' 'or ay>=0.5 and b('Ğ—jNÇrAOGĞ•DIËBQ?')or ay>=0.15 and b('Ğ—jNÇWe')or ay>=0.03 and b('ĞœÚÓ jNM')or b('ÀXLN=PÍ'),448,19)
a.btn(8,c+38,464,64,m>0 and b('õ ')..a.dollars(m)or b('ø '),function()if m<1 then a.err=b('ø .');return end
a.confirm(b('õ ')..a.dollars(m)..'?',b('ıUAÊFKíÉzBGÀX^WFE')..a.Code.threat(f,ac.took+m)..b('FBOU]CsLÓ.'),a_(function()local at,H=s.steal(f,m);if at then s.sum=0 end;return at,H end),b('õ'))
end)end
end,
[36]=function(cM,b,s,u,a,bQ,w,bW,a_)
return function(f,v)local d=a.person
local F=s.rank(f)a.header(b('ÀæLVÈe'),b('  ')..a.dollars(d.cash)..(s.given(f)>0 and b('ãßCò')..s.short(s.given(f))or''))
if F then a.text(16,112,b('Ğ“erMf')..u(F[2]),448,19)else a.text(16,112,b('Ğ¥XIDFXI=I=:WRÊNCÄ.'),448,19)end
local bU={}for h,K in ipairs(cM)do bU[h]=u(K[2])end
a.tabs(bU)local K=cM[a.filter]local c=a.wrap(u(K[3]),210,444,24,2)+8
c=bW(c,w(0,d.cash))local y=s.weeks(f,K[1],s.sum)if bQ(K[1])and s.sum>0 then a.text(16,c+2,y>=1 and b('Ğ¥QMë+Sf')..y or b('øBhe ÑwSFŞdETÓ.'),448,18)end
a.btn(8,c+30,464,62,s.sum>0 and b('ÀæLVÈ')..a.dollars(s.sum)or b('ø '),a_(function()return s.give(f,K[1],s.sum)end))end
end,
[37]=function(b,s,a,b8,w,bW)
return function(f,v)local y,d=s.arg,a.person
if not y or y.e then b8();return end
a.header(a.Great.name(y),b('  ')..a.dollars(d.cash))local c=a.wrap(b('õ= DHíDM ')..a.dollars(a.Great.total(y.c,y.k))..b('GõAUAiÇ ÁFB sÓPİ&@MS.'),80,444,25,3)+8
c=bW(c,w(0,d.cash))a.btn(8,c+20,464,64,s.sum>0 and b('ı ')..a.dollars(s.sum)or b('ø '),function()if s.sum<1 then a.err=b('ø .')elseif a.Great.give(y,s.sum)then b8()end
end)end
end,
[38]=function(b,ac,s,u,a,o,dG,T,a_)
return function(f,v)
local d=a.person
a.header(b('Ğ‘ÈBO&ù'),b('  ')..a.dollars(d.cash)..b('ã  îÎ ')..s.short(ac.took))local c=78
local U=s.havens(f)if#U==0 then a.wrap(b('ıÅ DOP Ñ^èCÉáJÔGĞ‘ÈËê.'),c,444,26);return end
s.to=T(s.to or 1,1,#U)a.bold(16,c,b('ş'),448,20);c=c+30
for h,g in ipairs(U)do
a.card(8,c,464,54,function()s.to=h end)if s.to==h then a.ink(8,c,8,54)end
a.bold(26,c+5,o.title(o.Cities()[g]),430,19);a.text(26,c+29,o.title(o.Countries()[o.Cities()[g].country]),430,16)
c=c+60
end
a.bold(16,c+4,b('ş'),448,20);c=c+34
for h,e in ipairs(dG)do
a.card(8,c,464,92,function()s.way=h end)if s.way==h then a.ink(8,c,8,92)end
local bv=s.fare(h,f)a.bold(26,c+6,u(e[1]),430,19)a.wrapAt(u(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(' ')..s.chance(h)..'% Â· '..(bv>0 and a.dollars(bv)or b('')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b('Ğ‘'),function()local br=U[s.to]a.confirm(b('Ğ‘?'),o.title(o.Cities()[br])..'. '..b('Ğ£ ')..s.chance(s.way)..b('%Gı^PLÓ=ÍNRSfjWGĞ•AKöFUAsLÓ.'),a_(function()return s.flee(f,s.way,br)end),b('Ğ‘'))
end)end
end,
[39]=function(s,Z,P,a,o,cT,b8)
return function()local f=s.mode=='great'and s.arg and s.arg.c or(s.mode=='flow'or s.mode=='line')and(Z.mayorCid>0 and Z.mayorCid or P.cid)or o.S(a.hero)if s.mode=='flow'and s.back and s.back[1]=='town_sum'then f=P.cid or f end
local v=f and o.Cities()[f]
if not v or v.ghost or not cT[s.mode or'']or(s.mode=='steal'or s.mode=='flee')and Z.mayorCid~=f then a.screen=a.hero and o.S(a.hero)and'place'or'map';return end
cT[s.mode](f,v)if a.screen~='purse'then return end
a.bottom(function()if s.mode=='line'and s.up then s.mode,s.up=s.up,nil else b8()end end)
end
end,
[40]=function(a)
return function(a4)a4=a4 or 1
local function F(e,m)return a.roll(a4*131+17,870+e,m)end
local n=F(1,10)local aW=n<=3 and 1 or n<=7 and 2 or 3
local p=F(2,10)
local bw=p<=2 and 1868+F(3,50)or p<=8 and 1920+F(3,75)or 9999
if aW==3 then bw=bw+25 elseif aW==1 then bw=bw-15 end
local d1=not(aW==1 and a.year>=1975)return{harsh=aW,death=a.year<bw,gone=bw,life=d1,top=aW==1 and 21 or aW==2 and 25 or 30,
k=aW==1 and 0.7 or aW==2 and 1 or 1.4,board=aW==1 and 12 or aW==2 and 18 or 25}end
end,
[41]=function(ad,M,a,o,I,bx,w,C,D,L)
return function(f,bb,bJ,aj,dT)local h=bx(bb)
if h then aj=w(aj,h[2])end
local d=a.person
aj=L(aj*(1+0.25*C(4,M.terms)))if d and(d.probation or 0)>D()then aj=aj+w(10,I(aj/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bb,aj)end
local v=o.Cities()[f]local a4=v and v.country or 1
local J=ad.legalCase
if J and J.country==a4 then
if not J.charge:find(bb,1,true)then J.charge=J.charge..', '..a.lower(bb)end
J.fine=J.fine+bJ
J.prisonDays=w(J.prisonDays,aj)+I(C(J.prisonDays,aj)/2)else
J={country=a4,cid=f,charge=bb,dueDay=D()+(dT or 3),fine=bJ,prisonDays=aj,hasLawyer=false}
ad.legalCase=J
end
if h and h[3]==1 then J.kills=(J.kills or 0)+1 end
if h and h[3]==2 and a.Army and a.Army.war()then J.war=1 end
return J
end
end,
[42]=function(S,ad,M,ae,a,E,bx,D)
return function(d,aj,bx,J)ad.prisonDays=aj;ad.servedDays=0
d.traits=d.traits or{};d.traits.record=true
ad.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
M.enter(aj)M.kind,M.kills,M.crime,M.co,M.day=bx,J.kills,J.charge,J.country,D()M.kill=bx=='death'and D()+90+E(60)or nil
M.app,M.beg=nil,nil
ae.push('law_said',{m=J.charge,s=bx or S.span(aj),d=aj})
if#ae.q>1 then table.insert(ae.q,1,table.remove(ae.q))end
end
end,
[43]=function(S,b0,b,ad,al,M,a,aq,E,cv,d2,w,C,D,L,aZ)
return function(d,aG)local J=ad.legalCase
local ak=S.law(J.country)
if al.hit((ad.mercy(J)))then
ad.legalCase=nil;al.xp(6)if a.Purse then a.Purse.clear()end
return aZ(aG,b('÷Pd OJf')..J.charge..b('G÷räZÍçCÉKQ= tëàs.'))
end
local q=L(J.prisonDays*ak.k*S.soft(J)*(0.75+E(50)/100))local co=S.capital(J,ak)local d_=not d.probation and M.terms==0 and not(d.traits and d.traits.record)if co and E(100)<=(ak.harsh==3 and 60 or 35)*S.soft(J)+((J.kills or 0)>=2 and 20 or 0)then cv(d,b0,'death',J);return aZ(aG,b('÷*zViZPdİWL]hî&GĞ•DItëJyqäUó'))end
if ak.life and(q>ak.top*aq or E(100)<=d2(J,ak)*S.soft(J))then cv(d,b0,'life',J);return aZ(aG,b('ÀzVifKU]CsöUó'))end
q=C(q,ak.top*aq)if d_ and q<=90 and d.cash<J.fine then
ad.legalCase=nil;d.probation=D()+180
return aZ(aG,b('ÀLÄhO:WHßVÎGÀY~BCÉKQ=F[CyÇ.'))elseif d.cash>=J.fine and q<=21 or J.hasLawyer and q<=120 and a.roll(J.cid,D(),10)<=ad.countryLaw(J.country).courtIndep then
local m=C(d.cash,q<=21 and J.fine or J.fine+q*4)d.cash=d.cash-m;ad.legalCase=nil
return aZ(aG,b('÷ ÚO&Z= OÑ„^f')..a.dollars(m)..'.')end
cv(d,w(1,q),nil,J)aZ(aG,b('ÀzVif')..S.span(q)..b(' ö.'))
end
end,
[44]=function(G,S,b,ad,al,M,a,aq,a5,E,w,D,L)
return function(bZ)local d=a.person
if M.app then return false,b('Ğ–JyßCOXS.')end
if not M.kind and D()-(M.day or-99)>31 then return false,b('Ğœ=ùëJy*HÁ.')end
local aI=S.appealFee(bZ)if d.cash<aI then return false,b('ø ')..a.dollars(aI)..'.'end
return G.tx(function()
d.cash=d.cash-aI;M.app=1
local m=S.appealOdds(bZ)if not al.hit(m)then a.err=b('Ğ–Jy XuZGĞ‘BOÊFÜL^.');a.log(b('÷'),a.err);return true end
local ak=S.law(M.co)
if M.kind=='death'and ak.life then M.kind,M.kill='life',nil;a.err=b('şIjUZAKUÎ söUt.');a.log(b('÷'),a.err)elseif M.kind then a5(L(ak.top*aq*0.8),b('ÛWR[Z@ÅWHf')..S.span(L(ak.top*aq*0.8))..'.')
else local q=w(1,L(ad.prisonDays*(0.45+E(30)/100)));a5(q,b('ÛWWéOZWHGúDJÔf')..S.span(q)..'.')end
return true
end)end
end,
[45]=function(G,S,b,ad,al,M,a,aq,a5,I,w,D)
return function()if M.beg and D()-M.beg<180 then return false,b('ÀHUôMö OPr~Gı@E+öÿÏf').. 180-(D()-M.beg)..'.'end
return G.tx(function()M.beg=D()if not al.hit(S.begOdds())then a.err=b('úNfûĞ dXUüGĞ‘çC*pC&ÏEN.');return true end
if M.kind=='death'then M.kind,M.kill='life',nil;a.err=b('À^ZV&:PÃEîAKU]CsöUó');a.log(b('÷'),a.err)elseif M.kind=='life'then a5(15*aq,b('À^ZV&:PÃEKU]EáJÔI15 N.'))
else a5(w(1,I(ad.prisonDays/2)),b('À^ZV&fáQéWHíéOÿÁPØó'))end
return true
end)end
end,
[46]=function(b0,b,ad,M,ae,a,aq,a5,E,w,D,L,aZ)
return function(d,aG)if M.kind then ad.prisonDays=b0 end
if M.kill then
if D()>=M.kill-1 and not M.eve and not a.noEvents then M.eve=1;ae.push('law_eve',{})end
if D()>=M.kill and not(ae.q[1]and ae.q[1].k=='law_eve')then
M.kill=nil
if E(100)<=8 then M.kind='life';aZ(aG,b('øBONCzÁ ËLFs=qÕ ğfîIXUUGĞ¢LIÑwKU]ó'));return end
d.alive=false;d.health=0;d.deathCause='verdict';ad.prisonDays=0
ad.checkDeathBio()return
end
end
if M.served%90==0 and M.served>0 and E(28)==1 and M.kind~='death'then
if M.kind=='life'then a5(20*aq,b('Ğ&DfKU]CjUZAÊùQöÜ~j.'))
elseif(M.kills or 0)>0 then a5(w(1,L(ad.prisonDays*0.8)),b('Ğ&D:WH DJëÇöôDIeó'))else a5(ad.prisonDays<aq and 1 or L(ad.prisonDays*0.6),b('Ğ&D:P DOÉO&FHAéOÿö.'))end
if aG then aG.stopReason=a.err end
end
end
end,
[47]=function(S,b,M,a,b5,D)
return function()if not a.jailed()then b5();return end
a.header(b('Ğ–JyqäU'),S.left())local c=a.wrap(b('ÀzVif')..(M.crime or b(''))..'. '..(M.kind=='death'and b('÷L[ î.')or M.kind=='life'and b('ÀæU]CsöUó')or S.span(M.total)..'.'),76,444,25,3)+10
local function a_(bl)return function()local at,H=bl();if not at then a.err=H end end end
a.bold(16,c,b('úJVÈzVi'),448,20)local c4=not M.kind and D()-(M.day or-99)>31
c=a.wrap(M.app and b('Ğ–JyßCOXSFehORCLÓ.')or c4 and b('Ğ–JyÍLÓP*LÄh=ùGú*HÁ.')
or b('úÆKTGĞ£:WHİeCØFîIUöëKU]FKU]CÆH.'),c+28,444,23)+6
if not M.app and not c4 then
a.btn(8,c,464,56,b('úÎhØQã ')..a.dollars(S.appealFee())..' Â· '..S.appealOdds()..'%',a_(function()return S.appeal()end))
a.btn(8,c+62,464,56,b('Ğ—[UMhÂ· ')..a.dollars(S.appealFee(true))..' Â· '..S.appealOdds(true)..'%',a_(function()return S.appeal(true)end));c=c+128
end
a.bold(16,c,b('ÀHÖEKZV&'),448,20)c=a.wrap(b('Ğ‘ÌQ]FOPr~GÀ^Úö XUÎC~FÃ]DFØUÎCdAAyåCX]UW O].'),c+28,444,23)+6
a.btn(8,c,464,56,b('øpÈäUCÂ· ')..S.begOdds()..'%',a_(S.beg));c=c+70
a.bold(16,c,b('ıÔH]CÔyæU'),448,20)local O=S.board()-M.served
c=a.wrap(M.kind=='death'and b('ÀzViÁÎİ îA^pRCN.')or O>0 and b('ş^pPNPdôLÕf')..S.span(O)..'.'or b('ş^pÜXVBdPQ.'),c+28,444,23)+6
if O<=0 then a.btn(8,c,464,56,b('ÀHÖÔH]'),a_(M.parole))end
a.bottom(b5)end
end,
[48]=function(S,b,u,a,o,aq,b5,w,C,L)
return function()local a4=o.C(a.hero)local ak=S.law(a4)a.header(b('Ğ£YVÎh~'),o.title(o.Countries()[a4]or{})or'')
local c=a.wrap((ak.harsh==1 and b('ìuèğG')or ak.harsh==2 and b('ìu yÎG')or b('ìuWHÄG'))..(ak.death and b('÷L[ îIÃfBDØ')..(ak.harsh==1 and b('RÌçğôSV')or'')..b('FÕLDEPï')..(ak.harsh==3 and b('qOPhîÎG')or'. ')or b('÷L]hîANG'))
..(ak.life and b('Ğ•DIKU]G')or b('ÀæU]ENG'))..b('÷j@YWHf')..S.span(ak.top*aq)..'.',74,444,24)+10
local f=o.S(a.hero)or 1
local bD=(a.Civic.meanWeeklyWage(o.Cities()[f])or 40)
local el={{{'ĞœSTİO'},12},{{'şOBE^^'},270},{{'Ğ“Á'},500},{{'õiÁÎRJÁ'},6*aq},{{'Ğ£'},15*aq},{{'õÇAÆKD'},2*aq},{{'À~K]CS'},300},{{'ıÕLDØ'},2*aq},
{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bD*52),'Treasury: taking '..a.money(bD*52)},S.theft(f,bD*52)},{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bD*5200),'Treasury: taking '..a.money(bD*5200)},S.theft(f,bD*5200)},}for _,F in ipairs(el)do
a.text(16,c,u(F[1]),270,18);a.bold(290,c,'~ '..S.span(C(ak.top*aq,w(1,L(F[2]*ak.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b('õeWH@oCÆNñGøÌçESWàÊöGÀz[&FØQFIAØO@UÏWéOÿöGĞ—BO&ù@SEDNfLÕRÌçEN ÏEsHöFÌA&wÉK.'),c+6,444,22)
a.bottom(b5)end
end,
[49]=function(G,S,b,ad,al,a,D)
return function(J,c)local d=a.person
local t,O,aJ=S.range(J)a.card(8,c,464,118)a.bold(16,c+8,b('ı: ')..J.charge,444,19)a.text(16,c+36,b('÷: ')..(t>=O and S.span(O)or S.span(t)..' â€“ '..S.span(O))..(O<=30 and b('  Ñ„ ')..a.dollars(J.fine)or''),444,17)
a.text(16,c+60,aJ=='death'and b('õæÆL[ î')or aJ=='life'and b('õæŞKU]')or b('ÛèLBÉHM'),444,17)local q=J.dueDay-D()
a.text(16,c+86,J.absent and b('ÔU s]F^RS')or q>0 and b('  ')..q..b(' .')or b('  Á'),444,17)c=c+126
if not J.hasLawyer then
local function c1(bZ)return function()
local m=S.fee(J,bZ)if d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return end
G.tx(function()d.cash=d.cash-m;J.hasLawyer=true;J.star=bZ and 1 or nil end)end end
a.btn(8,c,228,58,b('Ğ Â· ')..a.money(S.fee(J)),c1());a.btn(244,c,228,58,b('Ğ˜ÃÎhÂ· ')..a.money(S.fee(J,true)),c1(true))
local h=a.Kin and a.Kin.lawyer()if h then c=c+64;a.btn(8,c,464,58,(h.f and b('ìÿMM@F')or b('ìÿMMWF'))..h.n..b(' Â· '),function()a.Kin.defend(J,h)end)end
elseif J.kin then a.text(16,c+16,J.kin..b('ôMN@SEE]jqÉLÁ@UÏ.'),448,18)
else a.text(16,c+16,J.star and b('Ğ—[UMhØQÒM*H.')or b('ĞØQÜXVM=İ d+&ö.'),448,18)end
c=c+64
if ad.defend and not J.speech then a.btn(8,c,464,58,b('À~XVÖIj^ã 2ô'),ad.defend);c=c+66 end
local d4,ea=ad.mercy(J);a.text(16,c,b('úö: ')..d4..b('  100 Â· ')..al.why(ea,2),448,15)return c+24
end
end,
[50]=function(a2,dt,b,i,aS,ae,u,a,o,aT,dL,cy,a8,ex)
return function(y)y.e=a.year;dL(y)if y.me>=25 then y.nm=a.person.name;cy(y.c,25);ex(a.person,20,-15);if aS then aS.add(b('ıáHUf')..u(aT[y.k][1])..', '..a8(y.c)..b('GøBMCÊC.'))end end
a.log(b('õST DHT'),i.name(y)..', '..a8(y.c)..b('fXåGĞ¢LIÌI')..u(aT[y.k][3])..'.')dt.news=i.name(y)..': '..a8(y.c);a.layerKey=nil;a2.refresh()if o.S(a.hero)==y.c then ae.push('gw_open',{n=u(aT[y.k][1]),c=y.c})end
end
end,
[51]=function(G,ap,b,ae,u,a,o,aT,aE,E,D,cH,a8)
return function(y)local d=a.person
if o.S(a.hero)~=y.c then a.err=b('÷HíÜeC')..a8(y.c)..'.';return false end
if y.day==D()then a.err=b('÷UBCXOX[.');return false end
if d.energy<30 then a.err=b('øŞ30Í~HD.');return false end
if not aE.spend(300)then return false end
return G.tx(function()y.day=D();d.energy=d.energy-26;local aP=6+o.Cities()[y.c].class;d.cash=d.cash+aP;y.me=y.me+1;ap.gainCraft(d,4,1)
a.err=b('÷  : +')..a.dollars(aP)..'. '..u(({{'ÛræZADEUùÈğhA~oPïÙfKRWJ Á.'},{'ÀHORpVJWYùCÃEKp.'},{'÷ ÌVPŞÔ+&heGúèNÍSÁ.'}})[E(3)])
cH(y,1.5);if E(5)==1 then ae.push('gw_'..({'find','risk','song'})[E(3)],{c=y.c,n=u(aT[y.k][1])})end
return true
end)end
end,
[52]=function(G,V,b,i,a,cy,cH)
return function(f,h)local d=a.person
local cB=a.Politics and a.Politics.mayorCid==f
if#V.list>0 then for _,y in ipairs(V.list)do if y.c==f and not y.e then a.err=b('Ğ“eßCDHMGıCSğCDHAO uRCKN.');return false end end end
if not cB and a.Politics and a.Politics.getFame(f)<25 then a.err=b('õdPöFÚBÓ Q:RÆÃ]DI25.');return false end
if d.cash<i.COST then a.err=b('ÀHqLÄP]f')..a.dollars(i.COST)..'.';return false end
return G.tx(function()d.cash=d.cash-i.COST;local y=i.start(f,h,true);y.me=15;cH(y,12);cy(f,8);a.err=b('Ğ§LÁ*oÙGÀLÄhY sZAÄ.');return true end)end
end,
[53]=function(V,b,i,dB,u,a,o,aT,I,C,bA,D,ef,a8)
return function()
local f,d=o.S(a.hero),a.person
if f and o.Cities()[f].ghost then f=nil end
a.header(b('õSğCDHğ'),b('FwáÁ=ëT'))for h,y in ipairs({'dam','light','crane','mast','star','stat','park'})do i.sign(y,42+(h-1)*66,122,ef)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜ÓqDÇ'),b('À')})if i.sel and V.list[i.sel]then
local y=V.list[i.sel]a.bold(16,212,i.name(y),448,22);a.text(16,242,a8(y.c)..(y.e and b('ã Xåw ')..y.e or b('ãRQE ')..y.y),448,18)
a.bar(272,b('Ğ“'),y.e and 100 or C(99,I(y.p/bA(y)*100)),100)local c=a.wrap(b('ıÁ: ')..u(aT[y.k][3])..b('Gõ= DHTf')..a.Purse.short(i.total(y.c,y.k))..b('. õ  ')..y.me..(y.me>=25 and b('GĞ˜ÍNëMó')or b('  25Fy rJEÆM.')),306,444,26)+10
if not y.e then
a.btn(8,c,464,60,b('úOXÈUã 5ô'),function()i.work(y)end)a.btn(8,c+68,464,60,b('ıÈUÏëDHË'),function()a.Purse.go('great',y)end)end
a.btn(8,c+136,464,60,b('ÀîÈÆT'),function()a.sel,a.center,a.layerKey=y.h,y.h,nil;a.screen='map'end)
a.bottom(function()i.sel=nil end);return
end
if a.filter==1 then
if#V.list==0 then a.wrap(b('ÀéB&w&ÏESÚEÉDHMGĞ PÜ~-BBCLÁ= DO[FBæŞ+æÖj^.'),220,444,26)end
local t,O=a.pager(620,#V.list,6)for h=t,O do local y=V.list[#V.list+1-h];local c=208+(h-t)*67
a.card(8,c,464,61,function()i.sel=#V.list+1-h end)a.bold(20,c+7,i.name(y),440,19);a.text(20,c+34,a8(y.c)..' Â· '..(y.e and b(' ')..y.e or b('XVEÆ')..C(99,I(y.p/bA(y)*100))..'%'),440,17)end
elseif not f then a.wrap(b('À+àÈ[EeFBÏEÌIN.'),220,444,26)else
local c=a.wrap(a8(f)..b('GĞ§LAAK àÊNCÄf$600G÷j DHË àÊöÜeqDOÆ~-zGĞ‘DFÌAKÚQ.'),210,444,24)+6
i.c=i.c and i.c.d==D()and i.c.i==f and i.c.n==#V.list and i.c or(function()local aM={};for _,h in ipairs(dB)do if i.fits(f,h)then aM[#aM+1]=h end end;return{d=D(),i=f,n=#V.list,l=aM}end)()for _,h in ipairs(i.c.l)do if c<650 then a.btn(8,c,464,44,u(aT[h][1]),function()
a.confirm(u(aT[h][1])..'?',b('Ğ“e ÑwêDf')..u(aT[h][3])..b('Gõ= DHíDM ')..a.Purse.short(i.total(f,h))..b('G÷Pd BLA')..a.dollars(i.COST)..'.',function()if i.propose(f,h)then i.sel=#V.list end end,b('À'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[54]=function(b,a,o,E)
return function()local aM,bH,bY,ar={},nil,nil,0
for h,v in ipairs(o.Cities())do if not v.ghost then aM[#aM+1]=h;ar=ar+v.pop;if not bH or v.pop>o.Cities()[bH].pop then bH=h end;if not bY or v.pop<o.Cities()[bY].pop then bY=h end end end
local function cF(h)return o.title(o.Cities()[h])end
local e=E(6)if e==1 then return b('÷jCçCÃEÆTf')..cF(bH)..', '..a.num(o.Cities()[bH].pop)..b(' .')end
if e==2 then return cF(bY)..b('fÌIÓPÏE')..a.num(o.Cities()[bY].pop)..b('ôSVFAC[öF ÑwyT.')end
if e==3 then local m=o.country(a.hero);local g=0;for _,h in ipairs(m.ids)do if a.Prison.has(h)then g=g+1 end end;return b('Ğ¢ötPPhDOf')..g..b('GúDJÎCeBXOö ÔÁÎÒê.')end
if e==4 then return b('õEÁ Ñ^èCÓ ')..a.num(ar)..b('ôSVGÛ ~o R.')end
local t=aM[E(#aM)];local v=o.Cities()[t]if e==5 and v.now>0 then return cF(t)..b('WàM=PXôtf')..a.lower(o.product(v,1))..'.'end
local m=0;for _ in pairs(a.Doom.hits())do m=m+1 end
return m>0 and b('Ğ“eVFLÍçöÍ+ëÊ*jÇf')..m..'.'or b('÷zAViÇ:WjCñÎCzN*ÓPÜNFŞÆ+öÿ@U.')
end
end,
[55]=function(G,ap,b,i,z,a,E,I,C)
return function(r,d7)local t,d,be=z.a[r],a.person,i.fee()if not be then a.err=b('úöBELBÉáQ=.');return false end
local dc=t.p*(1+be/1000)local l=z.own[r]or{n=0,b=0}local m=C(I(C(d7,d.cash)*100/dc),I(800000/t.p)-l.n)
if m<1 then a.err=b('øCQN@CÆ~ïFZADçEjRCäêÓ.');return false end
return G.tx(function()local g=C(d.cash,math.ceil(m*dc/100));d.cash=d.cash-g;l.n=l.n+m;l.b=l.b+g;z.own[r]=l
a.err=b('ş: ')..m..b(' .  ')..a.dollars(g)..'.';ap.gainCraft(d,11,E(4)==1 and 1 or 0);return true
end)end
end,
[56]=function(G,b,i,z,a,I,w,L)
return function(r,ay)local t,d,l,be=z.a[r],a.person,z.own[r],i.fee()if not be or not l or l.n<1 then a.err=b('ÀHÈdRS.');return false end
return G.tx(function()local m=ay and w(1,I(l.n*ay))or l.n;local ax=I(m*t.p*(1-be/1000)/100);local bj=L(l.b*m/l.n)d.cash=d.cash+ax;l.n=l.n-m;l.b=l.b-bj;if l.n<1 then z.own[r]=nil end
a.err=b('ÀH×EB')..a.dollars(ax)..(ax>=bj and b(',  ')or b(',  '))..a.dollars(math.abs(ax-bj))..'.';return true
end)end
end,
[57]=function(G,b,i,z,a,L)
return function(k,cc)local y=i.worth(k)if k.illegal then a.err=b('À~KÎhùëRCLÓ.');return false end
if y<5000 then a.err=b('Ğ‘BLÁ@SEX $5000GõCNë')..a.dollars(y)..'.';return false end
local e=z.ipo[k.id]or{s=0,m=60}if e.s+cc>80 then a.err=b('Ğ‘çC80%*HÈS.');return false end
return G.tx(function()local ax=L(y*cc/100*0.92);a.person.cash=a.person.cash+ax;e.s=e.s+cc;z.ipo[k.id]=e
a.err=b('Û OÁ=Gõj ')..a.dollars(ax)..'.'a.log(b('Ğ‘'),k.name..b(':*H×Eùh')..e.s..'%.');if a.Past and e.s==cc then a.Past.add(k.name..b('PEÆ.'),true)end;return true
end)end
end,
[58]=function(b,i,z,a,o,cl,cp,cq,I,D,aY)
return function(r)local t,d,be,l=z.a[r],a.person,i.fee(),z.own[r]a.header(i.name(t),cl(t))a.bold(16,82,cp(t.p),200,28);a.text(230,90,b(' ù ')..aY(t),230,18)a.box(14,124,452,130);cq(t,20,132,440,114)a.text(16,264,l and(b('Ğ£  ')..l.n..b(' .  ')..a.dollars(I(l.n*t.p/100))..b('FsàUE')..a.dollars(l.b))or b('Ğ£PdÒğRN'),448,18)
a.text(16,290,be and b('ş^pèLB')..be/10 ..'%'or b('Ğ‘BÍçÜeêGúöBÉiVQ.'),448,17)local c=318
if t.k=='co'then c=a.wrap(i.seen(t),c,444,24,3)+6
a.btn(8,406,228,50,b('ÀÔXNIs~ã 2ô'),function()i.look(r)end)if t.x and t.r==0 and t.s and D()-t.s<=120 then a.btn(244,406,228,50,b('Ğ dîÈN'),function()i.expose(r)end)else a.btn(244,406,228,50,b('Ğ“CÑwÆT'),function()local g=o.cityHex(t.c);a.center,a.sel,a.layerKey=g,g,nil;a.screen='map'end)end
end
for h,H in ipairs({25,100,500})do a.btn(8+(h-1)*156,470,152,54,b('ø ')..a.dollars(H),function()i.buy(r,H)end)end
a.btn(8,530,464,50,b('şÖÆÁf')..a.dollars(d.cash),function()a.confirm(b('õæÖÁ?'),b('Ğ•DIAQÖBZÁÍNRtFKíÉäêMó'),function()i.buy(r,d.cash)end,b('ş'))end)
if l then a.btn(8,590,228,54,b('ÀHÈKVo'),function()i.sell(r,0.5)end);a.btn(244,590,228,54,b('ÀHÈÁ'),function()i.sell(r)end)end
a.bottom(function()z.i=nil end)end
end,
[59]=function(b,i,z,a,cl,cp,cq,dS,dX,I,D,aY,L)
return function()dX()if z.i and z.a[z.i]then return dS(z.i)end
a.header(b('Ğ‘'),b('ùFsFJö'))local af=0;for r,l in pairs(z.own)do if z.a[r]then af=af+I(l.n*z.a[r].p/100)end end
a.bold(16,80,b('õAADÇ ')..a.dollars(af),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local t,O=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b('şÚBPdÍN s~ ZAoFDIÏEæŞäÈöGıUAOFQEzö*zÁ=@SM=FBçCKVo XÈd]fYÇ.'),220,444,26)end
for h=t,O do local k=a.Biz.firms[h];local e=z.ipo[k.id]a.card(8,c,464,130);a.bold(20,c+8,k.name,440,19)a.text(20,c+36,b('ıSEDM ')..a.dollars(i.worth(k))..(e and b(' Â·  ù ')..e.s..b('%ãRDHUC')..e.m or''),440,17)
for N,n in ipairs({10,25,40})do a.btn(16+(N-1)*112,c+70,106,50,n..'%',function()a.confirm(b('ÀHÈùf')..n..'%?',b('õ ')..a.dollars(L(i.worth(k)*n/100*0.92))..b('GĞ­BDIzANß~Öö TöR+Sö.'),function()i.issue(k,n)end,b('õ'))end)end
if e then a.btn(352,c+70,112,50,b('õ'),function()a.confirm(b('ÛËÖù?'),a.dollars(L(i.worth(k)*e.s/100*1.1))..'.',function()i.buyback(k)end,b('õ'))end)end
c=c+138 end
a.bottom(a.back);return
end
local U={}for r,t in ipairs(z.a)do if a.filter==1 or z.own[r]then U[#U+1]=r end end
if#U==0 then a.wrap(b('Ğ‘ríNG÷jCKÎfÔêDUÎhsÁ.'),220,444,26)end
local t,O=a.pager(628,#U,6)
for h=t,O do local r=U[h];local e=z.a[r];local c=200+(h-t)*66
a.card(8,c,464,61,function()z.i=r end)a.bold(18,c+7,i.name(e),250,18);a.text(18,c+34,z.own[r]and b('  ')..z.own[r].n..' Â· '..a.dollars(I(z.own[r].n*e.p/100))or cl(e),262,15)
cq(e,286,c+10,76,40);a.bold(374,c+8,cp(e.p),94,17);a.text(374,c+34,aY(e),90,16)end
if z.news and D()-z.news.d<14 then a.text(16,602,z.news.s,448,16)end
a.bottom(a.back)end
end,
[60]=function(dq,a2,b,i,ci,P,a,o,T,bI,C,ew)
return function(f,l,A,m)local v,p,e=o.Cities()[f],nil,l.q or 8
m=m or bI(l.g);p=a2.econState(v).id
local a9,dm,an=78,2,nil
local function Q(q,em,dU)a9=a9+q;if-q>dm then dm,an=-q,b(em,dU)end end
Q(i.level(l,A)[3],'Ñ†ĞµĞ½Ğ° Ğ¾Ñ‚Ğ¿ÑƒĞ³Ğ¸Ğ²Ğ°ĞµÑ‚','the price scares people')if e>=8 then Q(C(8,(e-7)*3))else Q((e-8)*6,'Ğ·Ğ´Ğ°Ğ½Ğ¸Ğµ Ğ²ĞµÑ‚ÑˆĞ°ĞµÑ‚','the building is run down')end
if p=='boom'then Q(A==1 and 5 or 9)elseif p=='decline'then Q(({-6,-15,-24,-12,-19,-14,-22})[A],'Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ ÑĞ¿Ğ°Ğ´','the town is in decline')end
local db=ew(f,A)-(v.class or 1)*dq[A]if db>0 then Q(-C(45,db*(A==1 and 2 or 5)),'ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½Ğµ Ğ½ÑƒĞ¶Ğ½Ğ¾','more than the town needs')end
local r=i.where(f,l);local bV=r and P.address(f,r)or 1
if A==1 then Q(6)elseif A~=6 then Q(bV>=1.2 and 4 or bV>1 and 0 or-9,'Ğ¼ĞµÑÑ‚Ğ¾ Ğ³Ğ»ÑƒÑ…Ğ¾Ğµ','an out-of-the-way place')end
if A==7 then Q(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'Ğ½Ğµ ÑĞµĞ·Ğ¾Ğ½','out of season')end
if(m[6]or 0)>0 and(A==1 or A==7)then Q(-14,'Ğ²Ğ½Ğ¸Ğ·Ñƒ Ğ³Ñ€ĞµĞ¼ÑÑ‚ ÑÑ‚Ğ°Ğ½ĞºĞ¸','machines rattle below')end
if l.add then Q(-8,'Ğ½Ğ°Ğ²ĞµÑ€Ñ…Ñƒ ÑÑ‚Ñ€Ğ¾Ğ¹ĞºĞ°','building work above')end
if A~=1 and not l.mg and l.k~='home'and(i.needsMan(l)or o.S(a.hero)~=f)then Q(-24,'Ğ½ĞµĞºĞ¾Ğ¼Ñƒ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ°','nobody runs the place')end
if l.mg then Q(ci[l.mg.t][3])end
return T(a9,5,100),an
end
end,
[61]=function(b,dz,i,a,T,bI,I,w,C,L)
return function(f,l,d)local m,R,ar,af=bI(l.g),l.z or{},0,0
for A=1,7 do
if m[A]then
local a9,bg=i.fill(f,l,A,m),R[A]or(l.z and 10)or l.oc or 70
local q=a9-bg
R[A]=T(bg+(q>0 and C(q,w(2,I(q/6)))or w(q,-w(2,I(-q/5)))),0,100)ar=ar+m[A];af=af+R[A]*m[A]else R[A]=nil end
end
l.z=R;l.oc=ar>0 and L(af/ar)or 0
if a.Scene.dice(40)==1 then l.q=w(1,(l.q or 8)-1);if l.q==4 then a.log(b('ı'),i.name(l)..b('fÁİåFZùPiQGøU tu.'))end end
local H=l.mg
if not H then return end
if H.t>=2 and(l.q or 8)<=7 then local g=i.fixCost(f,l);if d.cash>=g*2 then d.cash=d.cash-g;l.q=10;a.log(b('ı'),i.name(l)..b('fOöÿhKoZİåqpJWÁF')..a.dollars(g)..'.')end end
if H.t==1 and a.Scene.dice(45)==1 then local g=w(5,L(w(0,i.income(f,l))*2));d.cash=d.cash-C(w(0,d.cash),g);a.log(b('ı'),i.name(l)..b(':P TCÉQN ')..a.dollars(g)..b('G÷eÜViMFw.'))end
if H.t==3 and I((a.elapsed or 0)/7)%4==0 then
l.pr=l.pr or{}for A=1,7 do if m[A]then
local bu,aJ=0,-1
for h=-1,1 do l.pr[A]=h;local X=dz[h][2]*i.fill(f,l,A,m);if X>aJ then bu,aJ=h,X end end
l.pr[A]=bu
end end
end
end
end,
[62]=function(G,b,i,cj,P,a,L)
return function(f,r,k,h,A,ar)local K,l=i.grid(f,r)if not K or not K[k]then return false end
if not i.fit(f,A)then a.err=b('ı ÑÚEeWÙ^èJ.');return false end
if A==6 and k>1 then a.err=b('÷×ADÇÒçEÆL^ Ñó');return false end
local m,cC=0,0
for e,F in ipairs(K)do for N,j in ipairs(F)do local c2=e==k and(ar or N==h);if c2 and math.abs(j)~=A then m=m+1 end;if j==cj and not c2 then cC=cC+1 end end end
if m==0 then return false end
if l.k=='home'and cC==0 then a.err=b('úïİ^Q áC:PÒÓ Áó');return false end
local aI=m*i.fitCost(f,A,l)if a.person.cash<aI then a.err=b('ø ')..a.dollars(aI)..'.';return false end
return G.tx(function()a.person.cash=a.person.cash-aI
for N=1,3 do if ar or N==h then if math.abs(K[k][N])~=A then K[k][N]=-A end end end
l.c=(l.c or 0)+L(aI/2);P.touch();return true
end)end
end,
[63]=function(cj,a,cL)
return function(j,c,y,x,A,ez)a.box(j,c,y,x)local t=math.abs(A)if A<0 then for e=1,5 do a.line(j+e*22,c+x,j+e*22+18,c)end;a.cut(j+6,c+x/2-13,y-12,26)elseif t==1 or t==7 or t==cj then for e=0,2 do a.box(j+16+e*42,c+6,22,15);a.line(j+27+e*42,c+6,j+27+e*42,c+21)end
elseif t==5 then a.box(j+8,c+5,y-16,16);for e=1,7 do a.line(j+8+e*16,c+5,j+8+e*16,c+21)end
elseif t==6 then for e=0,3 do a.line(j+10+e*32,c+21,j+10+e*32,c+6);a.line(j+10+e*32,c+6,j+42+e*32,c+21)end
elseif t<8 then for e=0,7 do if e%2==0 then a.ink(j+8+e*16,c+5,16,8)else a.box(j+8+e*16,c+5,17,8)end end;a.line(j+8,c+21,j+y-8,c+21)end
a.text(j+3,c+x-25,cL(t),y-6,16,true)end
end,
[64]=function(b,i,u,dF,a,o,dP,I,C)
return function()local f,r=i.at and i.at[1],i.at and i.at[2]local K,l=nil,nil
if f then K,l=i.grid(f,r)end
if not K then a.screen='town';return end
i.f=C(i.f or 1,#K)a.header(l.k=='home'and b('÷Ø@^*EÑj')or l.k=='rent'and b('ı~Î@^')or i.name(l),o.title(o.Cities()[f])..b('ã B+Sö ')..a.dollars(i.income(f,l)))
local x=58;local aJ=96+(5-#K)*x/2
a.ink(16,aJ-8,448,5)for k=#K,1,-1 do local c=aJ+(#K-k)*x
for h=1,3 do local j=20+(h-1)*147
dP(j,c,146,x,K[k][h],k==1)if i.f==k and(i.all or i.k==h)then a.box(j+2,c+2,142,x-4);a.box(j+3,c+3,140,x-6)end
a.hit(j,c,146,x,function()if i.f==k and i.k==h then i.all=not i.all end;i.f,i.k=k,h end,b('Ğ­ ')..k)
end
end
a.ink(6,aJ+#K*x,468,4)a.text(16,398,(i.all and b('Ğ­ ')..i.f or b('Ğ­ ')..i.f..b('F^QB')..i.k)..b('GÀVi]C[Q:PÌIÑ ZA^Q.'),448,16)for A=1,8 do local j,c=8+(A-1)%2*236,424+I((A-1)/2)*50
a.btn(j,c,228,45,u(dF[A][1])..' Â· '..a.dollars(i.fitCost(f,A,l)*(i.all and 3 or 1)),function()i.set(f,r,i.f,i.k,A,i.all)end)end
local t=l.add
a.btn(8,628,228,50,t and t.ct and b('÷ Ñ: ')..t.w..b(' ')or t and b('Ğ­:  ö')or#K>=i.maxFloors(f)and b('ÛCÉOö')or b('Ğ­ã éYE')..a.dollars(i.floorCost(f,K,l)),function()i.addFloor(f,r)end)
a.btn(244,628,228,50,b('ı~qZù'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[65]=function(G,a2,b,i,u,P,a,o,bI,w,C,L,cL)
return function()local f,r=i.at and i.at[1],i.at and i.at[2]local K,l=nil,nil
if f then K,l=i.grid(f,r)end
if not K then a.screen='town';return end
local v,m,e=o.Cities()[f],bI(K),l.q or 8
local d0,aP=i.keep(f,l,m)a.header(i.name(l),b(' ö ')..a.dollars(i.income(f,l))..b('FO~ßCÄU'))local c,cx=70,0;for A=1,7 do if m[A]then cx=cx+1 end end
local cK=cx<=5
for A=1,7 do if m[A]then
local bg,c8=i.busy(l,A),i.level(l,A)local a9,an=i.fill(f,l,A,m)local x,dW=cK and 78 or 56,i.figure(A,m[A],bg)local bS=a9>bg+1 and b('Á')or a9<bg-1 and b('')or nil
an=an and a9<80 and an or nil
a.card(8,c,464,x)a.bold(18,c+4,cL(A)..' Â· '..a.dollars(L(i.take1(f,l,A,c8[2]*bg/100,m))),318,18)
a.text(18,c+29,b(' ')..bg..'% Â· '..dW..(not cK and an and' Â· '..an or''),318,16)if cK then a.text(18,c+51,(bS and(bS..(an and', 'or''))or'')..(an or not bS and b('Á ')or''),318,16)end
a.btn(342,c+5,124,46,b('ù ')..u(c8[1]),function()G.tx(function()
local h=l.pr and l.pr[A]or l.rl or 0;l.pr=l.pr or{};if l.rl then for j=1,7 do l.pr[j]=l.pr[j]or l.rl end;l.rl=nil end
l.pr[A]=h==1 and-1 or h+1;return true end)end)c=c+x+4
end end
if c==70 then c=a.wrap(b('ÀéBC^Q*DGĞ MFwÌINFÆtCÑ.'),80,444,24)+8 end
local bV,p=L((P.address(f,r)-1)*100),a2.econState(v).id
c=a.wrap(b('Ğ¢TFi&FJÚf')..a.dollars(d0)..(aP>0 and b(', öÿ: ')..a.dollars(aP)or'')..b('GÀQMCABDC^QG')..(bV>0 and b('Ğ¦ Á +')..bV..'%'or b('ĞœÃEÆéOo'))..b('FÜeC')..(p=='boom'and b('ÑŠÁ')or p=='decline'and b('')or b('yÎCtU'))..'.',c+2,448,20,3)+6
c=C(w(c,500),566)local H=l.mg
a.btn(8,c,228,52,H and H.n or i.needsMan(l)and b('ø öÿ')or b('ø×ÇIOöÿÏ'),function()a.screen='letsman'end)a.btn(244,c,228,52,b('Ğ— ')..e..'/10'..(e<10 and b(' Â·  ')..a.dollars(i.fixCost(f,l))or''),function()i.fix(f,r)end)
if l.k~='home'then
local X=i.value(f,r)a.text(16,c+58,b('õ ')..a.dollars(l.c or 0)..b('GÀY]CACeCDÚ.'),448,16)if not l.add and c+80+46<=694 then a.btn(8,c+80,464,46,b('ÀHÈÂ· ')..a.dollars(X),function()P.askSell(f,r)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[66]=function(b,i,ci,u,a)
return function()local f,r=i.at and i.at[1],i.at and i.at[2]local K,l=nil,nil
if f then K,l=i.grid(f,r)end
if not K then a.screen='town';return end
a.header(b('Ğ£öÿ'),i.name(l))local c=a.wrap(b('Ğ‘çCÁÒiVİ^Q ~^RCKÓFBÚBdRNPÜeFA~]GĞ–ZÁWON=Wj.'),74,444,23)+8
for v,q in ipairs(ci)do
a.card(8,c,464,122)a.bold(18,c+6,i.man(f,r,v),310,20)a.text(18,c+33,u(q[1])..' Â· '..a.dollars(i.manPay(f,v))..b('PR+Sö'),310,17)a.wrap(u(q[4]),c+60,440,21,2)if l.mg and l.mg.t==v then a.text(340,c+16,b(''),124,18,true)
else a.btn(340,c+6,124,46,b('ø'),function()i.hire(f,r,v);a.screen='lets'end)end
c=c+128
end
if l.mg then a.btn(8,c+4,464,54,b('Ğ£'),function()i.hire(f,r,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[67]=function(dy,b,dA,i,u,P,a)
return function()local f,r=i.at and i.at[1],i.at and i.at[2]local l=f and P.own[f]and P.own[f][r]if not l or l.k~='lot'then a.screen='town';return end
a.header(b('Ğ§wKDHM'),b('K^PÁèæŞLÃHÖEÑj'))for e,q in ipairs(dA)do local cW=q[1]:sub(1,2)~='g:'or i.fit(f,dy[q[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,u(q[2])..(cW and b('ã éYE')..a.dollars(a.Works.usual(f,a.Works.plan(f,r,'build',q[1],'me')))or b('ãÜeèJ')),function()
if not cW then a.err=b('ı ÑÚEeWÙ^èJ.');return end
local at,H=P.canBuild(f,r,q[1]);if at then a.Works.tender(a.Works.plan(f,r,'build',q[1],'me'))else a.err=H end end)end
a.btn(8,562,464,54,b('ì~ ZAàT:WØÁ@SEÌ'),function()i.want={f,r};a.open('business',2)end)
a.wrap(b('ì~ ODÁ ùjAÆÔ+&ßDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[68]=function(a2,P,dK,I,D,df)
return function(f)local aa,bC,au={},{},P.plan(f)for h,x in ipairs(dK(f))do
local n=df(f*7+x.tp,953+I(D()/28),au.n)for N=0,au.n-1 do local r=(n+N*5-1)%au.n+1;if not bC[r]and au[r].t=='house'and not(P.own[f]or{})[r]then bC[r]=x;x.at=r;break end end
end
for r=1,au.n do local l=au[r];if l.t=='obj'and a2.private(l.k)and df(f*19+r,954+I(D()/56),5)==1 then bC[r]=true;aa[#aa+1]=r end end
return bC,aa
end
end,
[69]=function(i,P,a,o,w,L)
return function(e)local l,f,r=e.o,e.cid,e.i
local x=i.notice(f)[r]if type(x)=='table'then return x.price end
if l.t=='obj'then return a.Power.buyPrice(f,r)end
local m=P.landPrice(f,r)
if m then return w(10,L(m*(l.t=='house'and 1.6 or 1)))end
local by=a.Items.homePrice(o.Cities()[f])or 400
return w(10,L(P.land(f,r)+by*(l.t=='bank'and 3 or l.t=='club'and 1.6 or l.t=='church'and 1.4 or l.t=='own'and(l.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[70]=function(G,b,i,a,aE,dJ,bO,bp,a6)
return function(e,m)if a6(e)then return false end
if a.person.cash<m then a.err=b('Ğ£PdRNÒğ@UÏ.');return false end
if not aE.spend(20)then return false end
return G.tx(function()local bA=i.least(e);local F=m/bA
if F>=1 then
dJ(e,m);a.Odds.xp(8);i.line=F>=1.6 and b('Ğ íäïdIOFtP@ÚViZGû÷ÚdUG÷Ï~G÷düGşN=FæŞEó')
or e.town and b('û÷VNRCN*HGĞ¯qÃIVNüGÀHêÁ B')..a.dollars(m)..'.'or b('ıYCY&FGûĞ›]GÀHj B')..a.dollars(m)..b('Â».')
return true
end
e.deal.t=(e.deal.t or 0)+1;bO(e)local b9=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if F<0.4 then b9=b9-1;e.deal.t=e.deal.t+1 end
i.line=F<0.4 and b('Ğ“HğWGûĞ—BÑw*HjPj ÅË X@ñGúïü.')or F<0.75 and b('ûĞœJGÛÒiNÌIZAeÊNÌ?ü')or b('Ğ íKïdI*Lqá×VZdGûÀGĞ•ÿÁRt]ü.')
if b9<=0 then e.deal.t=0;bp(e,10);i.line=i.line..b(' Ğ Vi éuUë=I.')else i.line=i.line..b(' ĞœæŞ[ÈÿÁ Of')..b9..'.'end
return true
end)end
end,
[71]=function(G,b,i,a,aE,E,bO,C,D,bp,a6)
return function(e)if a6(e)then return false end
if e.deal.day==D()then a.err=b('÷Ï~ßCVzJGìO.');return false end
if(e.deal.m or 0)>=45 then a.err=b('Ğ£DÈçCËêGøVMC.');return false end
if not aE.spend(60)then return false end
return G.tx(function()e.deal.day=D();bO(e)if a.Odds.hit(i.coaxOdds(e))then e.deal.m=C(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);i.line=e.town and b('ûĞ“eqOBïU oFXihNÁ@iüGĞ¢LIÆùUrXÇèó')or b('ûĞ—[NFBÉ~^ÒÓqOBSüGĞ¢LIÚdM=qÆUCU.')
else i.line=({b('ûşOEViMGĞ¯*EFT@eNü.'),b('ûĞ—ÌI+ßLFXù HZ=FB y+öGøNü.'),b('ûÀHDMGĞ¯İ Ñ DUj*zÄÍçFtİ öü.'),b('ûĞœÉ[EKVNVQ=WèjüGĞœjBîJBN.')})[e.tm];if E(4)==1 then bp(e,5)end end
return true
end)end
end,
[72]=function(G,b,i,bG,a,aE,b7,cs,bO,C,bp,a6)
return function(e,bn)local aQ=a.Street.get()if a6(e)then return false end
if bn==2 and#aQ.gang==0 then a.err=b('ÀÔÈÚf×ßPdRN.');return false end
if(e.deal.f or 0)>=bn then a.err=b('Ğ—ÌIdßCÇ=GøVMC.');return false end
if not aE.spend(60)then return false end
return G.tx(function()cs(e,bn*6+(e.town and 10 or 0));bG.bond(e,-40)
if a.Odds.hit((i.pressOdds(e,bn)))then e.deal.a=nil;e.deal.f=bn;bO(e);a.Odds.xp(5);aQ.rep=C(100,aQ.rep+1);a.Politics.addFame(e.cid,-2)i.line=bn==2 and b('Ğ£HëåùCòùNqğGûĞ¯PÁr&öGøVMCÊ ùUü.')or b('Ğ“NWàòYFÅAHJGûĞ¥eGøVMCÊ ùUü.')
else bp(e,30);local b6=b7(e,b('Ğ£HqÄÚQSDØ'),60,12+bn*6,26+(e.town and 15 or 0))i.line=a.Odds.fame(e.cid)>=25 and b('ûÛ? ıBdP=ßÙùB[NFÄİW&NCİåGĞ˜MC^ü.')or e.tm==2 and b('÷EDUWAÅÁqKäZAKiÖHó')or b('ûõuüGıñIsådFBhÿÁïÒSÑ„u.')
if b6 then i.line=i.line..b(' Ğ‘ .')end end
return true
end)end
end,
[73]=function(G,bs,b,i,z,a,aE,T,b7,E,cs,w,C,D,bp,a6)
return function(e,aH)local aQ,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a6(e)and false end
if d.energy<30 then a.err=b('øNWZëCS.');return false end
if not aE.spend(180)then return false end
return G.tx(function()d.energy=d.energy-26;cs(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=w(4,d.health-30);i.line=b('õ@^CÉJGÛßALÕ é]FAÉLÕ Xåó');bp(e,60);b7(e,b('À'),120,50,45);return true end
aQ.kills=aQ.kills+1;aQ.rep=C(100,aQ.rep+8);aQ.ghost=D()+8+E(20)d.stress=T(d.stress+35,0,100);d.mood=T((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;i.bury(e.name)for h=#bs.contacts,1,-1 do if bs.contacts[h].name==e.name and bs.contacts[h].cid==e.cid then table.remove(bs.contacts,h)end end
local b6=b7(e,b('Ğ£'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,b6 and-35 or-8)if aH=='j'then local N=z.j[e.cid]or{};z.j[e.cid]={g=(N.g or 0)+1,r=-30,v=D()+7}elseif e.town then a.Power.unseat(e.cid);z.v[e.cid]=D()+7;for h in pairs(z.o)do if h:find('^'..e.cid..':t')or h==e.key then z.o[h]=nil end end
else z.o[e.key]={g=(e.s.g or 0)+1,v=D()+7}end
if a.Past then a.Past.add(e.name..b(':WLFEXeP [NCçC.'),true)end
a.log(b('Ğ“'),b('÷LIÜef')..e.name..'.')
i.line=(aH=='j'and b('Ğ“NBÄB*DhYuGĞ§LÕR+Sö*z+N@ÅhJDFAuôMJ.')or e.town and b('Ğ¤à*pDZFiÃ JèGĞ§LÕR+SöP OCNRVhÑ.')or b('øBKe[ÍPÌIÊJGĞ§LÕR+Sö*z+NRd+&FuPdRC[NGÀT.'))..(b6 and b(' õdPSGĞ‘NW.')or'')
return true
end)end
end,
[74]=function(G,b,i,z,P,a)
return function(e,cb)local d,m,f=a.person,i.price(e),e.cid
if d.cash<m then a.err=b('ø  ')..a.dollars(m-d.cash)..'.';return false end
return G.tx(function()local at
if cb then at=a.Biz.acquireExisting(f,e.o.k,e.o.u,m)else d.cash=d.cash-m;at=a.Power.take(f,e.i,m)end
if not at then return false end
if e.town then local _,ce=a.Politics.ensureCityGov(f);a.Politics.treasury[f]=(ce or 0)+m;if e.o.t~='free'and e.o.t~='own'and not P.LAND[e.o.t]then a.Politics.addFame(f,-6)end end
z.o[e.dealKey]=nil;a.Town.touch();P.settle(f)
a.log(b('À'),e.name..b(':*H×Ej B')..a.dollars(m)..'.');a.screen='town';return true
end)end
end,
[75]=function(dv,b,i,bG,u,P,a,cn,cr,I,bL,bM,cw,w,C,a6)
return function()local e=cr();if not e then return end
local aH=P.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aH,e.role)a.wrap(i.line or(e.town and b('şoNèÑBDFÆDYCW*ÁGøVhÑPDMP@Y]DILÕ@f')or b('÷AsåFÆñAUéGød+&*z+NôLÕ@f'))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b('õLÓ=İ*×'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bL(e,e.role..' Â· '..aH,e.town and b('ûĞ£Dé? Ğ£ÜeBÁèæŞKäMGõÙØFpUŞZAİuñ^ü.')or u(dv[e.tm]))
local cR,bc=i.ad(e),e.deal.a
a.bold(16,340,bc and b('ıÚViZp:*HêÁPj B')..a.dollars(bc)or cR and b('ÀHêÁ=*EyÑŠUöf')..a.dollars(i.price(e))or e.deal.f and b('ø×qÁP ùU')or(e.deal.m or 0)>0 and b('Ğ“XVWÈEùU')or b('úÑŠURCêJFŞäÖæ]'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(':  ')..i.coaxOdds(e)..b('  100,  ')..i.pressOdds(e,1),448,16)local cb=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local U={}local function Q(t,O,bl)U[#U+1]={b(t,O),bl}end
if bc or cR then
if cb then Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()i.buy(e,cb)end);Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()i.buy(e)end)else Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()i.buy(e)end)end
end
if not bc then Q('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()i.sum,i.line=i.sum or w(5,I(C(a.person.cash,(a.Odds.guess(i.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bc then Q('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()i.coax(e)end)end
Q('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()bG.openTalk(e)end)if e.town and not bc then Q('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not a6(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bc and#U<7 then Q('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()i.press(e,1)end)end
if not bc and#U<7 then Q('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()i.press(e,2)end)end
a.wrap(bM(e),362,444,17,1)U[#U+1]={b('Ğ£...'),cw(e)}
cn(U)a.bottom(function()a.screen='town'end)end
end,
[76]=function(b,i,P,a,T,cr,I,bL,bM,w)
return function()local e=cr();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bL(e,b('À: ')..P.nameOf(e.cid,e.i),b('÷çEÄÜXV sQÖBÑwÃ? ÷Ù^èJUTWByMFKCÁ XîV OVi suM=.'))
a.wrap(bM(e),332,444,22,2)i.sum=T(i.sum or 50,1,w(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(i.sum),448,30,true)local h=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for N=0,2 do local m=h*10^N//1
m=I(m)a.btn(8+N*156,452,152,56,'+'..m,function()i.sum=i.sum+m end)
a.btn(8+N*156,512,152,56,'-'..m,function()i.sum=w(1,i.sum-m)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b('À+æÖ')..a.dollars(i.sum)..b(' BÑwÃ'),function()if i.bid(e,i.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[77]=function(b,i,u,P,a,o)
return function()local f=o.S(a.hero);local v=f and o.Cities()[f]if not v or v.ghost then a.screen='map';return end
a.header(b('úÑŠ'),o.title(v)..b('ãëàÉwCj'))
local U,au={},P.plan(f)local bC,dN=i.notice(f)for r,x in pairs(bC)do if x~=true then U[#U+1]={r,u(x.h[1]),a.dollars(x.price)}end end
for _,r in ipairs(dN)do local e=i.of(f,r);U[#U+1]={r,P.nameOf(f,r),e and a.dollars(i.price(e))or''}end
for r=1,au.n do if au[r].t=='free'then local e=i.of(f,r);U[#U+1]={r,b('Ğ£Dér DHË'),a.dollars(e and i.price(e)or P.landPrice(f,r)or 0)}end end
table.sort(U,function(t,O)return t[1]<O[1]end)if#U==0 then a.wrap(b('÷Ï~Rw&ÏEÉäêÁGÀÚViMC jAÆàÉeê.'),90,444,26)end
local t,O=a.pager(628,#U,9)for h=t,O do local p=U[h];local c=76+(h-t)*60
a.card(8,c,464,55,function()P.show(f,p[1])end);a.bold(20,c+7,p[2],330,18);a.text(20,c+31,b(' ')..a.Ward.name(f,a.Ward.of(p[1])),300,15);a.bold(356,c+16,p[3],106,19)end
a.bottom(a.back)end
end,
[78]=function(dr,b,dC,z,u,a,o,T,E,C,D)
return function(f,N,bK)local d=a.person
local n=u((bK and dC or dr)[E(4)]):gsub('{n}',d.name)a.Politics.addFame(f,bK and 4 or-4)if not bK then
if a.Politics.mayorCid==f then a.Politics.changeApproval(f,-3)end
if a.Street.get().rep>=20 then local x=a.Street.get().heat;local aM=o.Cities()[f].country;x[aM]=C(100,(x[aM]or 0)+8)end
end
for _,x in ipairs(a.Serv.list())do if x.c==f then x.r=T(x.r+(bK and 4 or-4),5,100)end end
a.log(b('Ğ“'),n..(bK and b('. Ğ˜ +4.')or b('GĞ˜Ã]DI-4.')))z.last={d=D(),s=n}return n
end
end,
[79]=function(G,b,i,z,bG,a,o,aE,cm,cn,E,bL,cw,w,C,D)
return function()
local f,d=o.S(a.hero),a.person;local e=f and i.reporter(f)if not e then a.screen=f and'place'or'map';return end
local N=e.j
local function eo()z.j[f]=N end
bL(e,b('JDÜehN'),N.r>=25 and b('ûĞFHhhÅzğ! Ğ§hiFVáAæü.')or N.r<=-25 and b('ûÛ? ÷jAzÙ? À~æMFPÍéXü.')or b('û÷MÌIÆDËÜNGøNFÆLööü.'))
a.text(16,364,(N.hush or 0)>D()and b('ĞœYMqEdRCN.')or(N.paid or 0)>D()and b('şU:*N eó')or N.r>=25 and b('ÀN EdWÒ^.')or N.r<=-25 and b('şNrPd.')or b('ÀpQzÊN=.'),448,18)
a.text(16,390,b('÷QèUN Ã]DF~qoLÌrÙù.'),448,15)local function W(cD,bl)return function()if N.day==D()then a.err=b('øBÏ~ OVe QM.');return end;if aE.spend(cD)then G.tx(function()N.day=D();bl();eo();return true end)end end end
local aP=25+o.Cities()[f].class*20
cn({{b('ÛÖöã 1ô'),W(60,function()local m=5+E(5);N.r=C(100,N.r+m);i.line=b('Ğ“ViZAEsÇGĞ dDJpIKAÅ.')end)},
{b('ÀÚViM'),function()bG.openTalk(e)end},{b('ıÈoLö'),function()if D()-(N.int or-99)<30 then a.err=b('Ğ˜Lö@ö OPè=ù.');return end;W(90,function()N.int=D();i.line=b('ìBÄNf')..cm(f,N,N.r>-25)end)()end},
{b('À~ËÖÂ· ')..a.dollars(aP),function()if d.cash<aP then a.err=b('øCQN@UÏ.');return end;W(60,function()if e.honest then N.r=w(-100,N.r-35);i.line=b('şuñWÑ„XÚOÑ„HòAñïÙG')..cm(f,N,false)else d.cash=d.cash-aP;N.paid=D()+120;N.r=w(N.r,20);i.line=b('şuñ ÁP ÿW Å=GĞ¯ÿ så=Wj.')end end)()end},
{b('Ğ—'),W(60,function()if a.Odds.hit((a.Odds.scare(f,20+(e.tm==4 and 30 or 0))))then N.hush=D()+180;N.r=C(N.r,-20);i.line=b('şYuíK~BN EK~ó')else N.r=w(-100,N.r-40);i.line=b('Ğ£HRQJG÷ PPhÑ„jZF[H]G')..cm(f,N,false)end end)},
{b('Ğ£...'),function()z.j[f]=N;cw(e,'j')()end}})a.bottom(a.back)end
end,
[80]=function(Y,cO,P,o,T,w,da,C,L)
return function(f,q)local au=P.plan(f)local H=da[f..':'..q]if H and H.plan==au then return H end
H={plan=au,houses=0,works=0,land=0,police=false,smoke=0,green=0}da[f..':'..q]=H
local af,m,ca=0,0,0
for r=(q-1)*cO+1,C(au.n,q*cO)do
local l=au[r]local e=l.t=='own'and l.o
local h=l.t=='obj'and l.open and l.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or l.t
if l.t=='house'then H.houses=H.houses+1;af=af+(l.c or 5);m=m+1
elseif l.t=='obj'then H.works=H.works+1;af=af+(l.open and P.grade(f,l.k,l.u)or 2);m=m+1
elseif l.t=='ruin'then ca=ca+1;H.land=H.land+1;af=af+1.5;m=m+0.5
elseif l.t=='free'or l.t=='wood'or l.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then H.land=H.land+1
else H.works=H.works+1 end
if h==4 then H.police=true elseif h==13 or h==15 or h==18 then H.smoke=H.smoke+1 elseif h=='park'or h=='sq'or h==12 or h==9 then H.green=H.green+1 end
if e and e.k=='shop'then H.smoke=H.smoke+1 end
end
H.cond=T(L(af/w(1,m)),1,10)H.wealth=T(Y.base(f,q)+C(1,H.green)-(H.smoke>=3 and 1 or 0)-(ca>=12 and 2 or ca>=8 and 1 or 0),1,10)local v=o.Cities()[f]H.safe=T(L((v.d and v.d.safe or 5)+(H.wealth-5)*0.5+(H.police and 1 or 0)),1,10)
return H
end
end,
[81]=function(Y,a,o)
return function(k,q)local f=k.cid
local v=o.Cities()[f]local H=Y.info(f,q or Y.firm(k))local aQ=a.Street and a.Street.get()or{cop={},turf={}}
local s=a.Power
return a.Odds.calc(8,{{(H.wealth-5)*3,H.wealth>5 and{'ÚQhOu'}or{'+ÎhOu'}},{((v.d and v.d.safe or 5)-5)*2,{'KéPÜe'}},{(s.law(f)-5)*0.8,s.law(f)>5 and{'DH DO['}or{'àhsu'}},
{H.police and 6 or 0,{' '}},{a.Street and a.Street.heat(f)/6 or 0,{' ÿ'}},{s.paid(f)and-12 or 0,{'[J&rÙùAËU'}},{s.roofed(f)and-9 or 0,{'Ñ*zåÊN'}},
{-(aQ.turf[f]or 0)/12,{'ù '}},{((k.level or 1)-1)*2,{'çhO'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[82]=function(G,Y,b,P,a,dY)
return function(k,q)local d,m=a.person,Y.moveCost(k)if d.cash<m then return false,b('ø  ')..a.dollars(m-d.cash)..'.'end
local a0=dY(k)return G.tx(function()if a0 then P.own[k.cid][a0]=nil;P.touch()end
if not a.Power.settle(k,{d=q})then if a0 then P.own[k.cid][a0]={k='firm',f=k.id};P.touch()end;a.err=b('Ğ¢jRNèÃ.');return false end
d.cash=d.cash-m
a.log(b('ı'),k.name..b(':R]*LÕF')..Y.name(k.cid,q)..'.')return true
end)end
end,
[83]=function(cf,Y,b,a,o,dZ)
return function()
local e=Y.pick
local k=e and e.id and dZ()local ct=o.S(a.hero)local f=k and k.cid or ct
local v=f and o.Cities()[f]if not e or e.id and not k or not v or v.ghost then a.screen='business';return end
local aA=cf.FORMATS[k and k.fmt or e.fmt]local bi=k and Y.firm(k)a.header(k and b('Ğ p yàÄ')or b('õ T^ OuCXå?'),(k and k.name or b(aA[2],aA[3])..' Â· '..a.dollars(aA[4]+cf.start(aA[1])))..' Â· '..o.title(v))
local m,c=Y.count(f),76
for q=1,m do
local H=Y.info(f,q)local aY,an=Y.raid(k or{cid=f,level=1},q)a.card(8,c,464,88,function()if not k then
a.confirm(b('úåIsu]CS?'),b(aA[2],aA[3])..', '..Y.name(f,q)..'. '..b('Ğ p yàÄPR+Sö ')..aY..b('%. Ğ¦ ')..a.dollars(aA[4]+cf.start(aA[1]))..'.',function()
local at,p=Y.open(f,e.fmt,q)if at then a.open('business',1)else a.err=p end
end,b('ú'))elseif q==bi then a.err=b('ıSECÌ.')elseif ct~=f then a.err=b('ÀLÕÈ[EÆÃFBÄP@Å^Üeó')
else a.confirm(b('ÀLÕAS?'),Y.name(f,q)..b('Fp yàÄ ')..aY..b('%PR+SöGÀ~~F]IAY&f')..a.dollars(Y.moveCost(k))..'.',function()local at,p=Y.move(k,q);if not at then a.err=a.err or p end end,b('À'))end
end)if q==bi then a.ink(8,c+6,6,76)end
a.bold(22,c+7,Y.name(f,q)..(m>1 and q>1 and' Â· '..Y.kind(q)or'')..(q==bi and b(' Â· ')or''),330,20)a.bold(360,c+5,aY..'%',102,26,true)a.text(22,c+35,b('ıáQé ')..H.wealth..b('ã@^B')..H.cond..b('ãré ')..H.safe,440,17)
a.text(22,c+60,#an>0 and a.Odds.why(an,3)or'',440,16)c=c+94
end
c=c+6
local s=a.Power
local cB=a.Politics.mayorCid==f
if ct==f then
a.btn(8,c,464,54,b('øJ&rÙùf')..(s.paid(f)and b('ÆÊhDe')or s.knownChief(f)==false and b('')or b('KViM')),function()s.go({k='chief',back='shady'})end)
if not cB then a.btn(8,c+60,464,54,b('ĞœÑ: ')..(s.roofed(f)and b('zåÊN ÿÁ@h')..s.roofed(f)or s.known(f)==false and b('')or b('KViM')),function()s.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b('õÍÚQ^ OuCQÇÍçFŞAJö=ôÿGõÍ+^Rw&ÏEÉS.'),c,444,22,3)end
a.bottom(function()if k then a.open('business',1)else a.open('business',3)end end)
end
end,
[84]=function(b,P,a)
return function(f,r,l,b4)local n
if l.t=='obj'then
if not l.open then n=b('')else local K=P.grade(f,l.k,l.u);n=b('á&C')..P.word(K)..', '..K..'/10'end
elseif l.t=='house'then n=b('á&C')..P.word(l.c or 5)..', '..(l.c or 5)..'/10'elseif l.t=='own'then n=l.o.w and b('DHTF+SI')..l.o.w or l.o.k=='m'and b('KDHZÜe')or b('')
else n=l.t~='hall'and l.t~='park'and l.t~='church'and b('')or b('')end
if b4[r]then n=n..b('ã*HêÁ=')end
local e=l.t~='own'and a.Owner.of(f,r)if e and not e.town then n=n..' Â· '..e.name end
return n
end
end,
[85]=function(Y,b,P,a,o,bQ)
return function()local f=P.cid or o.S(a.hero)local v=f and o.Cities()[f]if not v then a.screen='map';return end
P.settle(f)local m=Y.count(f)a.header(o.title(v)..b(': '),b('EO[F[MCAMCÆ×'))
local bU={}for q=1,m do bU[q]=Y.name(f,q)end
a.tabs(bU)local q=a.filter
P.d=q
if v.ghost then a.wrap(b('Ğ—ÌI&wÉÁ.'),212,444,26);a.bottom(a.go('town'));return end
local H=Y.info(f,q)a.bold(16,212,b('Ğ  ')..Y.word(H.wealth)..(m>1 and', '..Y.kind(q)or''),290,19)
a.btn(312,206,160,42,b('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,b('ıáQé'),H.wealth);a.bar(272,b('ı'),H.cond);a.bar(298,b('À'),H.safe)a.text(16,327,b('Ğ–Z@^V ')..H.houses..b('ã@Å ê&h')..H.works..b('ã*DèÃ ')..H.land,448,16)
local U=Y.list(f,q)local au,b4=P.plan(f),{}if f==o.S(a.hero)then b4=a.Owner.notice(f)end
local t,O=a.pager(718,#U,6)for h=t,O do
local r=U[h].i
local c=352+(h-t)*60
a.card(8,c,464,55,function()P.show(f,r);P.back=nil end)a.bold(18,c+6,P.nameOf(f,r),420,19)
a.text(18,c+31,bQ(f,r,au[r],b4),420,16)a.bold(446,c+12,'â€º',22,26)end
a.bottom(a.go('town'))end
end,
[86]=function(ap,ah,a,o,E,C,cG,L,cd)
return function(x,ev)local q,v=ah[x.k],o.Cities()[x.c]local bR=C(1.5,0.55+v.class*0.17+((v.d and v.d.care or 5)-5)*0.03)local d6=a.Civic.econState(v).id
if d6=='decline'then bR=bR*0.7 end
if a.Past and a.Past.ruinLevel(x.c)>20 then bR=bR*0.45 end
local d3=({0.6,0.9,1.15,1.4})[cd(x,x.o)+1]*(1-C(5,x.same or 0)*0.07)local eq=x.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ax=q[3]*0.85*(0.75+x.v*0.25)*bR*d3*eq*(0.4+x.r/100)*(1+C(4,cG(x))*0.12)*(1+ap.craftLevel(a.person,q[7])/400)
if not ev then ax=ax*(80+E(40))/100 end
local aa=q[3]*0.7*(0.8+x.v*0.2)+(x.m and 6+q[3]*0.1 or 0)if a.Block.has(x.c)then aa=aa*0.85 end
return L(ax),L(aa)end
end,
[87]=function(G,ah,b,z,u,a,o)
return function(h,cV)local d,f=a.person,cV or o.S(a.hero);local q=ah[h];local v=o.Cities()[f]
if v.class<q[4]then a.err=b('Ğ—ÌIÙ^èJEöGøUÜerçó');return false end
for _,x in ipairs(z.l)do if x.c==f and x.k==h then a.err=b('Ğ¢CPd ÌICÃ.');return false end end
if#z.l>=30 then a.err=b('Ğ¢zùÈs+UhCL.');return false end
if d.cash<q[2]then a.err=b('ø  ')..a.dollars(q[2]-d.cash)..'.';return false end
return G.tx(function()d.cash=d.cash-q[2];z.l[#z.l+1]={k=h,c=f,v=1,r=40,o=1,same=0,y=a.year,m=cV and true or nil}
a.log(b('÷Á '),u(q[1])..', '..o.title(v)..b(':@ñAXå.'));if a.Past then a.Past.add(u(q[1])..b(':WØÁ@SEÜeC')..o.title(v)..'.')end
z.i=#z.l;return true
end)end
end,
[88]=function(G,ah,b,u,a,o,aE,C,D,cd)
return function(x)
local d=a.person
if o.S(a.hero)~=x.c then a.err=b('ì+UCÜeC')..o.title(o.Cities()[x.c])..'.';return false end
if x.day==D()then a.err=b('÷Ï~P ÌICÙ.');return false end
if d.energy<20 then a.err=b('øNWZßQ=.');return false end
if not aE.spend(120)then return false end
return G.tx(function()x.day=D();d.energy=d.energy-12;x.r=C(100,x.r+3)local O=1;for l=2,4 do if cd(x,l)>cd(x,O)then O=l end end
x.hint={m=a.year*12+a.current(),o=O}a.err=b('ÀÚViZA öGõ Ñ^è=ùCCXÇ ~]f')..a.lower(u(ah[x.k][6][O]))..'.'
return true
end)end
end,
[89]=function(ah,b,i,z,u,a,o)
return function()local d,aO=a.person,z.net
a.header(u(ah[aO][1])..b(': '),b('Ñ„ZJ*EhDO'))
a.btn(8,76,464,50,b('ıÅCs+UCN'),function()local m={};for _,j in ipairs(z.l)do m[j.k]=(m[j.k]or 0)+1 end;for N=1,#ah do local h=(aO+N-1)%#ah+1;if(m[h]or 0)>=2 then z.net=h;a.page=1;return end end end)a.text(16,136,b('Ğ¢jWO OXN DG÷Ø öh[N u.'),448,17)
local U,by={},o.C(a.hero)for g,v in ipairs(o.Cities())do if not v.ghost and v.country==by and v.class>=ah[aO][4]then local c_;for _,j in ipairs(z.l)do if j.c==g and j.k==aO then c_=true end end;if not c_ then U[#U+1]=g end end end
local t,O=a.pager(628,#U,7)
if#U==0 then a.wrap(b('õ ÑhDOÉÄßCÕGúDJdIsO&ù.'),180,444,26)end
for e=t,O do local g=U[e];local v=o.Cities()[g];local c=166+(e-t)*64
a.btn(8,c,464,58,o.title(v)..' Â· '..a.Civic.econState(v).tag..' Â· '..a.dollars(ah[aO][2]),function()a.confirm(b('úåIÑ„ZJ?'),u(ah[aO][1])..', '..o.title(v)..'. '..a.dollars(ah[aO][2])..'.',function()i.open(aO,g);z.i=nil end,b('ú'))end)end
a.bottom(function()z.far=nil end)end
end,
[90]=function(G,ah,b,i,z,u,a,o,dR,cG,L)
return function()if z.far and z.net then return dR()end
local d,f=a.person,o.S(a.hero);local v=f and o.Cities()[f]if v and v.ghost then f=nil end
a.header(b('Ğ—'),b('ÃOÎFoFğ]FÑ„p'))
a.bold(16,84,b('Ğ˜ÚR+Sf')..a.dollars(z.sum or 0),448,20)a.text(16,114,b('şh=ùÜe NWØÏG÷OÊó'),448,18)a.tabs({b('Ğœ'),b('ú')})
local x=z.i and z.l[z.i]if a.filter==1 and x then
local q=ah[x.k];local t,O=i.week(x,true)a.bold(16,210,u(q[1])..', '..o.title(o.Cities()[x.c]),448,21)a.bar(240,b('ı '),x.r,100)a.text(16,268,b('Ğ–Á  ö ')..a.dollars(t)..b(',  ')..a.dollars(O)..(x.last and b('Fäà ')..a.dollars(x.last)or''),448,17)
a.bold(16,298,b('Ğ§w+æÖö:'),448,18)for l=1,4 do local bM=x.hint and x.hint.m==a.year*12+a.current()and x.hint.o==l
a.btn(8,324+(l-1)*52,464,47,(x.o==l and'â— 'or'â—‹ ')..u(q[6][l])..(bM and b('ã ÑÚEXÇ')or''),function()G.tx(function()x.o=l;return true end)end)end
a.btn(8,536,464,50,b('ÀyI öAÂ· 2ô'),function()i.stand(x)end)a.btn(8,591,228,46,x.v>=4 and b('Ğ‘çCËê')or b('Ğ dÖÂ· ')..a.dollars(i.cost(x)),function()if x.v>=4 then return end;if d.cash<i.cost(x)then a.err=b('øCQN@UÏ.');return end
G.tx(function()d.cash=d.cash-i.cost(x);x.v=x.v+1;return true end)end)a.btn(244,591,228,46,x.m and b('Ğ£YÖDÏ')or b('ø×ÇIDÏ'),function()G.tx(function()x.m=not x.m or nil;return true end)end)local cJ=L(ah[x.k][2]*(0.35+x.v*0.2)*(0.5+x.r/150))
a.btn(8,641,464,42,b('ÀHÈÂ· ')..a.dollars(cJ),function()a.confirm(b('ÀHÈs+U?'),u(q[1])..'. '..b('ıö ')..a.dollars(cJ)..'.',function()G.tx(function()d.cash=d.cash+cJ;table.remove(z.l,z.i);z.i=nil;return true end)end,b('À'))end)
a.bottom(function()z.i=nil end);return
end
if a.filter==1 then
if#z.l==0 then a.wrap(b('Ğ—ÌIsOQÊöëetPLGşh=ùÜe NWØÏfêCZAäMCöGú[VCs+UP OÎÜeêrÚö@Å@ÅFAKN=WN.'),220,444,26)end
local m={};for _,j in ipairs(z.l)do m[j.k]=(m[j.k]or 0)+1;if m[j.k]==2 then z.net=z.net and m[z.net]and m[z.net]>=2 and z.net or j.k end end
local t,O=a.pager(628,#z.l,6)if next(m)and z.net and(m[z.net]or 0)>=2 then a.btn(8,562,464,54,b('÷NfXåI@Å^Üe'),function()z.far=true;a.page=1 end)end
for h=t,O do local j=z.l[h];local c=208+(h-t)*58
a.card(8,c,464,53,function()z.i=h end)a.bold(20,c+5,u(ah[j.k][1])..', '..o.title(o.Cities()[j.c]),440,18);a.text(20,c+29,b(' ')..j.r..b('ãR+S ')..a.dollars(j.last or 0)..(cG(j)>0 and b(' Â· ')or''),440,16)end
elseif not f then a.wrap(b('úåÈ[EjFCÃIö.'),220,444,26)else
local c,U=208,{}for h,q in ipairs(ah)do if a.year>=q[5]then U[#U+1]=h end end
local t,O=a.pager(628,#U,6)for e=t,O do local h=U[e];local q=ah[h];do
a.btn(8,c,464,56,u(q[1])..' Â· '..a.dollars(q[2])..(v.class<q[4]and b('ãRUÜeÍç')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if v.class<q[4]then i.open(h);return end
a.confirm(b('ú: ')..u(q[1])..'?',o.title(v)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('GĞ‘Õ oBADÏEyHCÒN.'),function()if i.open(h)then a.filter=1 end end,b('ú'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[91]=function(G,ao,b,u,a,o,E,bA,ec,D)
return function(r)local q,p,d=ao.DO[r],ao.e,a.person
if not ao.alive()or not ao.ready()or(p.away or 0)>D()or p.d<(q[5]or 0)then return false end
if not o.S(a.hero)then a.err=b('Ğ­wSN=PÜeó');return false end
local m=q[3]and q[3]()or 0
if bA(d,m)or not a.Week.spend(120)then return false end
return G.tx(function()d.cash=d.cash-m;p.did=D()local n=q[4](d,p,E(100)<=q[2](p));a.log(b('õ'),u(q[1])..'. '..n);ec(u(q[1]));ao.say=n
return true
end)end
end,
[92]=function(ao,b,ae,u,a,cQ,co,I,w,d8,D,L)
return function()local p=ao.e;if not p then a.screen='deals';return end
a.header(b('õ'),d8(p))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=p.n,cid=p.c,fem=p.f,age=ao.age(p)})a.bold(136,74,p.n,330,22);a.wrapAt(co(ao.title(p))..', '..ao.age(p)..b(' .'),136,102,330,21,2)
a.text(136,148,b('õ ')..p.h..'/100',160,18);a.text(300,148,b('ş^äQ ')..p.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,I(p.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,I(p.d*1.5),12)local c=a.wrap(ae.say(cQ[p.why]or cQ.blood,{f=p.f,n=p.n}),202,444,22,2)+4
if ao.say then c=a.wrap(ao.say,c,444,22,4)+6
else for h=#p.hist,w(1,#p.hist-2),-1 do a.bold(16,c,tostring(p.hist[h][1]),56,17);a.text(78,c,p.hist[h][2],384,17);c=c+23 end end
if p.st then a.bottom(a.go('deals'));return end
c=w(c+6,330)if(p.away or 0)>D()then a.wrap(b('õO BÁGõLÁ= ')..(a.year+I((p.away-D())/365))..b('Ü~BZAÓIKó'),c,444,24);a.bottom(a.go('deals'));return end
if not ao.ready()then a.text(16,c,b('÷+öÿh~ôLÕ@f').. 28-D()+p.did,448,18);a.bottom(function()ao.say=nil;a.screen='deals'end);return end
a.text(16,c,b('õ ~F~o OPôNC+S:'),448,18);c=c+26
for r,q in ipairs(ao.DO)do
local c6=p.d<(q[5]or 0)local n=c6 and b('ïŞ^äQB')..q[5]or(q[3]and a.dollars(q[3]())..' Â· 'or'')..(q[2](p)<100 and b(' ')..L(q[2](p))..'%'or b('[ñT'))if c6 then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()ao.doit(r)end)end
a.bold(18,c+4,u(q[1]),444,18);a.text(18,c+25,n,444,16);c=c+53
end
a.bottom(function()ao.say=nil;a.screen='deals'end)end
end,
[93]=function(ap,dx,b,a,o,T,E,w,L)
return function(t,dM)local N,d=dx.current,a.person
if not N then return nil end
local H=t.m
if dM and E(12)<=(d.stats[5]or 5)+1 then H=H+w(1,L(H*0.6))end
local K=E(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or E(6)==1 and 1 or 2
local m=H*t.n+L(N.weeklyPay*({0,0.1,0.25})[K])
local ag=({0,1,3})[K]+(t.k=='study'and K>1 and 3 or 0)d.cash=d.cash+m;d.energy=w(0,d.energy-12);d.mood=T((d.mood or 60)+K,0,100)if ag>0 then ap.gainCraft(d,N.craftId or 3,ag)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b('^×HíÜG')..o.title(o.Cities()[t.c])..', '..t.n..b(' .: ')..'+'..a.dollars(m)..(ag>0 and b(',  +')..ag or'')..(K==1 and b('FÕÍÌT')or'')
end
end,
[94]=function(aC,ae,a,aZ)
return function(p,x)local aA=ae.defs[p.k]local l=ae.options(p)[x[1]]if not l then return false end
local aV,d=l[2],a.person
if type(aV)=='table'and(aV.cash or 0)<0 and-aV.cash>d.cash*0.25 then return false end
local e,ep,dV,dI=ae.q,a.screen,a.err,ae.after
local bk=d.cash
ae.q,aC.busy={p},true
local at,F=pcall(ae.choose,x[1])local d9=ae.q;ae.q,aC.busy=e,nil
for _,j in ipairs(d9)do if j~=p then e[#e+1]=j end end
a.screen,a.err,ae.after=ep,dV,dI
if not at or not F or not p.r then return false end
local q=d.cash-bk
aZ(ae.say(aA.t,p.a)..': '..a.lower(x[3])..(q~=0 and not x[3]:find('$',1,true)and' ('..(q>0 and'+'or'-')..a.dollars(math.abs(q))..')'or''))return true
end
end,
[95]=function(G,aC,b,a,U)
return function()a.header(b('À'))
local c=a.wrap(b('Ğ­wN=WjF~]hDHP MÚC+SGøMCDHËFyPdWVBOJ.'),74,444,22,3)+8
local ar=U()if not ar[1]then a.wrap(b('ÀéBDGúNCÆ[^ö DO&ù ~[VEAOsFAuBLÃ×N s&ÈÑO.'),c,444,24)end
local t,O=a.pager(528,#ar,6)for r=t,O do
local h,x=ar[r][1],ar[r][2]a.btn(8,c,464,56,'',function()G.tx(function()aC.on[h]=nil;aC.no[h]=1;return true end)end)a.bold(18,c+6,x[2],440,18);a.text(18,c+29,x[3],440,17);c=c+61
end
a.btn(8,600,464,54,aC.off and b('ÀzÄAÄöU:WOÈyEÁ')or b('ÀzÄAöU'),function()G.tx(function()aC.off=not aC.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[96]=function(Y,bs,b,Z,z,ae,a,aA,D)
return function()local n,d=z(),a.person
local K=n.q>=75 and 3 or n.q>=42 and 2 or 1
n.st=K;n.end_=D();local bo=aA(n).id
d.cash=d.cash+n.fund;n.fund=0
a.Past.add((K==3 and b('Ğœ : ')or K==2 and b('ĞœBKAdf')or b('ĞœBÉdf'))..Y.title()..'.',true)if K>1 then
local y=K-1
if bo=='th'or bo=='ex'or bo=='fo'then Z.addFame(n.home,20*y)end
if bo=='ch'then Z.addFame(n.home,15*y);if K==3 then d.cash=d.cash+600;a.Ring.get().ch[1]=true end end
if bo=='br'then bs.addContact(n.n,b(' '),n.c,45*y)end
if bo=='ho'then local b2=a.Items;if not b2.ownedHome[n.home]then b2.ownedHome[n.home]={cond=6+y*2,upkeep=5,tenant=false,rentRate=25}end;if b2.syncHousing then b2.syncHousing()end end
end
ae.push('dr_'..bo..'_'..K,{n=n.n,f=n.f,c=n.home})end
end,
[97]=function(G,Y,b,a,aA,E,w,C,D)
return function(r,dd)local n,d=Y.on(),a.person
if not n or D()<n.rest or D()-n.did<10 or n.pr>=100 then return false end
local p=r==1 and 10 or 18
if d.energy<p+6 then if not dd then a.err=b('øCQNÍ~HD.')end;return false end
if not dd and not a.Week.spend(r==1 and 120 or 180)then return false end
return G.tx(function()n.did=D();d.energy=d.energy-p
local q=aA(n)
if r==1 then n.pr=C(100,n.pr+12);Y.say=b('ı : +12.')elseif E(100)<=Y.odds()then n.pr=C(100,n.pr+30);n.q=C(100,n.q+1);Y.say=b('À! +30.')else n.pr=w(0,n.pr-4);d.stress=C(100,(d.stress or 0)+6);Y.say=b('ø : -4,  +6.')end
return true
end)end
end}