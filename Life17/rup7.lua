return{[1]=function(U,w,co,a,ar,ag,V,bv,aZ,I,bD)
return function(f)w.show('wheel_n'..(f.st==2 and 1 or 2),8,128,471,432,function()if f.st==4 then w.ball(ar,ag,20,2)else w.ball(ar,ag,20,3)end
for g=0,4 do local r=(g+0.5)*2*aZ/5-aZ/2;w.ball(ar+bv(r)*82,ag+bD(r)*82,11,1)end
w.ball(ar,ag,100,2);w.ball(ar,ag,106,2);w.ball(ar,ag,121,1);w.ball(ar,ag,124,2)if f.st==2 then w.ball(ar,ag+6,co+8,1,co-2)else w.ball(ar,ag,co,1)end
local d={};for g=0,24 do local r=aZ+g*aZ/24;d[#d+1]=ar+bv(r)*168;d[#d+1]=ag+16+bD(r)*160 end
w.path(d);for o=1,2 do local e={};for g=1,#d,2 do e[g],e[g+1]=d[g],d[g+1]-o end;w.path(e)end;w.mark(d)w.path({8,ag+16,ar-168,ag+16});w.path({ar+168,ag+16,471,ag+16});w.lines(8,150,463,9,4)for o=0,3 do w.path({8,(f.st==2 and 422 or 427)+o,471,(f.st==2 and 422 or 427)+o})end
end)local function bO(j,c,B)local d={};for o=0,6 do d[#d+1]=I(j+bv(o*aZ/3)*B);d[#d+1]=I(c+bD(o*aZ/3)*B)end;a.g:polyline(d)end
for g=1,5 do
local r=(g-1)*2*aZ/5-aZ/2;local j,K=I(ar+bv(r)*58),I(ag+bD(r)*58)local m=f.n[g]if f.st==2 and m==0 then a.ink(j-4,K-4,9,9);bO(j,K,10)
elseif f.st==4 and m==0 then for B=1,18 do bO(j,K,B)end
else
bO(j,K,19);bO(j,K,18)if f.st==2 then a.bold(j-18,K-12,tostring(m),36,22,true)else a.ink(j-3,K-3,7,7)end
if f.last and(f.free or U.wheel.across(f,g))then for B=23,26 do bO(j,K,B)end end
end
a.hit(j-32,K-32,64,64,V(function()U.wheel.nut(f,g)end),'nut '..g)
end
end
end,
[2]=function(U,b,dE,w,b7,u,a,V,dT,er)
return function(f,c)if not f.st then U.wheel.new(f,2)end
for g,v in ipairs(b7)do local j=8+(g-1)*106
if g==f.st then a.bold(j,68,g..'. '..u(v),106,16);a.line(j,90,j+92,90);a.line(j,91,j+92,91);a.line(j,92,j+92,92)else a.text(j,68,g..'. '..u(v),106,16)end end
local k=a.oy;a.oy=0
if f.st==1 or f.st==3 then w.show('wheel_c'..f.st..f.where..(f.put or 0)..(a.year<1948 and 1 or 2),8,128,471,412,function()er(f)end)else dT(f)end
a.oy=k
local o=b('ú: ')..f.err..b('  4')if f.st==1 then
local ad=a.wrap(u(dE[f.where][1]),402,444,24,3)
a.bold(16,ad+4,b('Ğ§wKæM?'),440,20)for g,v in ipairs({b('şjAKİYÁ'),b('ıÓËr@^O'),b('øÏFA DM')})do a.btn(8,490+(g-1)*56,464,50,v,V(function()U.wheel.prop(f,g)end))end
elseif f.st==3 then
a.wrap(b('Ğ“AÇFoBÆ^OGìd]CYÌEÁ ^.'),406,444,24,2)a.text(16,462,o,440,18)a.btn(8,500,464,62,b('ÀáÖsd]'),V(function()U.wheel.lift(f)end))
else
a.bold(16,424,o,440,19)local ad=452;if f.msg then ad=a.wrap(f.msg,ad,444,24,2)end
if not f.msg or not f.last then a.wrap((f.free and b('ĞœdETïG÷dèæßÇIööÜË.'))or(not f.last and(f.st==2 and b('úÅÊCğGĞ§pEÑwçEKeV áJÓGøMC ö.')or b('Ğ¢LIsÅMCTö*EOGøMC ö.')))
or b('÷+öÿôLÕ ~ïf~ÎCy+U.'),ad,444,24,3)end
if f.st==2 then a.btn(8,548,464,56,f.free and b('şïÙfLMCöö')or f.oil>0 and b('şÔIdBÂ· ~o O')or b('ĞœdEuZÓ'),V(function()if f.oil>0 and f.last then f.oil,f.free,f.msg=0,1,nil elseif f.oil>0 then a.err=b('ÀéBÉï]:RÈæß ö.')end end))end
end
end
end,
[3]=function(w,bt)
return function(B,g,j,c)if B==1 then
if g==1 then w.solid(j-5,c-24,10,5);w.path({j-20,c+4,j+20,c+4});w.shape({j-26,c-14,j-18,c-19,j+18,c-19,j+26,c-14,j+26,c+18,j-26,c+18},3)elseif g==2 then w.solid(j-14,c-20,28,6);w.solid(j-2,c-14,5,12);w.ball(j,c+4,10,2);w.box(j-26,c-2,52,12)
elseif g==3 then w.limb(j-8,c-4,3,j-24,c-22,3,2);w.ball(j,c,8,1);w.ball(j,c,20,3)elseif g==4 then for e=-2,2 do w.path({j+e*6,c-10,j+e*6,c+16})end;w.solid(j-18,c-18,36,6);w.shape({j-16,c-12,j+16,c-12,j+13,c+20,j-13,c+20},2)else w.ball(j,c-14,18,4,6);w.box(j-10,c-10,20,12);w.shape({j-20,c+2,j+20,c+2,j+14,c+20,j-14,c+20},3);w.solid(j-24,c-2,8,4)end
else
if g==1 then w.solid(j-18,c-22,8,7);w.solid(j+10,c-22,8,7);w.path({j-18,c,j-8,c});w.path({j+8,c,j+18,c});w.path({j+13,c-5,j+13,c+5});w.box(j-25,c-15,50,34)elseif g==2 then for o=0,2 do w.path({j-26,c+o,j-14,c-12+o,j-2,c+o,j+10,c+12+o,j+26,c-4+o})end;w.ball(j-25,c,4,1);w.ball(j+25,c-4,4,1)
elseif g==3 then for e=0,5 do w.path({j-15,c-12+e*5,j+15,c-9+e*5})end;w.solid(j-5,c-24,10,8);w.box(j-15,c-16,30,36)elseif g==4 then for e=-2,2 do w.solid(j+e*8-2,c-24+bt(e)*3,5,9)end;w.shape({j-22,c-8,j-14,c-16,j+14,c-16,j+22,c-8,j+22,c+4,j-22,c+4},1);w.box(j-10,c+4,20,16)
else for e=-1,1 do local r=j+e*16;w.solid(r-2,c-24,4,8);w.box(r-4,c-16,8,14);w.solid(r-6,c-2,12,7);w.path({r,c+5,r,c+16,r+5,c+18})end end
end
end
end,
[4]=function(U,b,b6,w,u,a,V,bv,an,az,aZ,bD)
return function(f,c)a.text(16,70,b('úDJÓIoÔf')..f.t,400,19)local function bk(B,g)return 46+(g-1)*79,B==1 and 196 or 346 end
w.show('motor',8,116,471,448,function()for B=1,2 do for g=1,5 do local j,K=bk(B,g);az(B,g,j,K)end end
w.ball(438,196,12,1);for g=0,3 do local r=g*aZ/2+0.6;w.shape(w.oval(438+bv(r)*20,196+bD(r)*20,11,9,8),2)end
for g=0,2 do local P=250+g*46;for e=0,3 do w.path({412,P+8+e*8,464,P+8+e*8})end;w.box(410,P,56,40)end
w.shape({404,152,471,152,471,402,404,402},2);w.lines(404,402,67,14,3);w.box(404,402,67,14)for B=1,2 do local K=B==1 and 196 or 346;for o=0,B==1 and 5 or 1 do if B==2 or o==0 or o==5 then w.path({20,K+34+o,404,K+34+o})end end
for g=1,5 do local j=bk(B,g);w.path({j,K+22,j,K+34})end end
end)local k=a.oy;a.oy=0
for B=1,2 do
a.bold(14,B==1 and 132 or 282,B==1 and b('Ğ‘')or b('Ğ˜'),200,17)for g=1,5 do
local j,K=bk(B,g)if f.pr==B and f.pk==g then for e=0,2 do a.box(j-36+e,K-30+e,72-e*2,58-e*2)end end
local p=f.s[an(B,g)];local ax=j+26
a.cut(ax-13,K+24,26,26);a.box(ax-13,K+24,26,26);a.box(ax-12,K+25,24,24)if p==1 then a.g:polyline({ax-7,K+37,ax-2,K+43,ax+8,K+30});a.g:polyline({ax-7,K+38,ax-2,K+44,ax+8,K+31})elseif p==2 then for o=0,1 do a.line(ax-7+o,K+30,ax+7+o,K+44);a.line(ax+7+o,K+30,ax-7+o,K+44)end
else a.ink(ax-2,K+35,5,5)end
a.text(j-38,K+54,u(b6[B][g]),76,13,true)a.hit(j-38,K-32,76,54,V(function()f.pr,f.pk=B,g end),'part '..B..g)a.hit(ax-22,K+22,44,34,V(function()U.motor.look(f,B,g)end),'look '..B..g)end
end
a.oy=k
a.wrap(f.msg or U.motor.sign(f),424,444,25,3)
a.btn(8,512,464,62,f.pr and b('Ğ—jUMf')..a.lower(u(b6[f.pr][f.pk]))..b(' Â· 8 ')or b('Ğ§y jUMF=MCÆNJ'),V(function()if f.pr then U.motor.swap(f)end end))a.btn(8,582,464,68,b('ìÃAÂ· 2èo'),V(function()U.motor.start(f)end))
end
end,
[5]=function(bi,b,u,a,ar,V,J,ej,ep)
return function(f,b_,c,aI,ev)local A=bi[f.n][b_]for g=1,4 do
local ad=c+(g-1)*64
a.card(8,ad,464,60,V(function()ar.pick(f,g);f.side=b_ end))if f.at==g and f.side==b_ then a.ink(8,ad,9,60)end
local d=ej(f,b_,g)a.wrapAt('Â«'..u(ep(f,b_,g))..'Â»',24,ad+4,438,19,d and 1 or 2)
if d then a.text(24,ad+36,d,438,15,true)end
end
c=c+260
a.text(16,c,b('Ğ£Ùğ:RMFy*HMQ'),448,16)for o=1,#f.ev do
local j,ad=8+(o-1)%2*234,c+22+J((o-1)/2)*44
local e=bi[f.ev[o][1]][8][f.ev[o][2]]a.card(j,ad,230,40,V(function()ar.ev(f,o)end))
if f.e==o then a.ink(j,ad,7,40)end
a.text(j+14,ad+10,u(e[1]),210,17,true)end
c=c+22+J((#f.ev+1)/2)*44
if f.e then local e=bi[f.ev[f.e][1]][8][f.ev[f.e][2]];a.wrapAt(u(e[1])..': '..u(e[2]),16,c+2,444,19,2)end
a.btn(8,aI,228,48,b('ı Â· ')..(f.left or 0),V(function()ar.press(f)end))
a.btn(244,aI,228,48,b('ÀÑŠ'),V(function()ev(f)end))end
end,
[6]=function(bi,b4,U,b,u,a,aE)
return function(f,X)local q=X>0 and math.abs(X-U.judge.right(f))or 0
local ci=' '..b('øBj^@SC')..(f.g==1 and b('')or b(''))..b(',  ')..a.lower(u(bi[f.n][f.lies][1]))..'.'
if f.g==1 and X==0 then aE(0,b('úDZAoV]GõH u*pJPj ùNFAÑwCÏ.')..ci)elseif f.g==0 and X>0 then aE(0,b('úZAoV]GĞ§LÕR+SöRÁ[RDÿ.')..ci)
elseif X==0 then aE(3,b('øoVUGĞ§SV@YEpJ ËFX uBB ÅT.'))else aE(q==0 and 3 or q==1 and 2 or 1,q==0 and b('õoVUFA=Ts&CELGĞ—JèYBDJ.')or(X>U.judge.right(f)and b('õoVUFßÄriZp.')or b('õoVUFßXSJ[ Ï.'))..' '..b('À : ')..a.lower(U.judge.right(f)==5 and U.judge.top()or u(b4[U.judge.right(f)]))..'.')end
end
end,
[7]=function(bi,b4,U,dw,b,dG,u,a,dK,V,dR)
return function(f)if not f.ev then U.judge.new(f,f.lv or 1)end
local e=bi[f.n]if f.vote then
dK(e,72,2)a.wrapAt(f.msg or u(e[5]),122,102,346,21,4)a.wrap((f.won==6 and b('Ğ›JWNSIyoUG')or f.won==7 and b('Ğ›JWNSIsÿMG')or b('Ğ›ùBÄRC=ÙG'))
..b('ìuWVNNf')..a.lower(u(b4[1+e[4]]))..'. '..(f.cir<0 and u(dG[f.ct])or f.cir>0 and u(dw[f.ct])or b('úy yDÇSDRN.')),196,444,22,4)a.btn(8,296,464,52,b('ø'),V(function()U.judge.rule(f,0)end))
a.text(16,356,b('õ:'),448,19)for g=1,5 do a.btn(8,380+(g-1)*48,464,44,g==5 and U.judge.top()or u(b4[g]),V(function()U.judge.rule(f,g)end))end
return
end
a.btn(8,70,228,44,'',V(function()f.side,f.at=6,nil end));a.text(14,82,u(e[6][1]),216,17,true)
a.btn(244,70,228,44,'',V(function()f.side,f.at=7,nil end));a.text(250,82,u(e[7][1]),216,17,true)a.ink(f.side==6 and 12 or 248,108,220,4)a.wrapAt(f.msg or u(e[5])..b(' ú ')..(f.miss or 0)..'/3.',16,120,448,18,1)dR(f,f.side,142,630,U.judge.show)
end
end,
[8]=function(_,aj,b,i,aS,ae,u,a,n,T,x,I)
return function(d,g,ao,eA)local v=d.traits
if g=='eye'and v.eye then g='blind'end
if g=='deaf'or g=='shell'or g=='lame'then v[g]=v[g]or true
else
if v[g]then return nil end
v[g]=1
for Y,e in ipairs(aj[g][3])do d.stats[e[1]]=x(1,d.stats[e[1]]-e[2])end
end
d.health=x(8,d.health-15);d.mood=T((d.mood or 60)-25,0,100);d.stress=T((d.stress or 0)+25,0,100)
if eA then d.pension=x(d.pension or 0,I((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or d.startCid or 1])or 20)*0.35))end
local p=(ao and ao..' 'or'')..u(a.Story.TRAITS[g][1])..b('fÑw=Ïê.')aS.add(p,true);a.log(b('Ğ£'),p)
local N=a.Jobs.current
if N and not _.f then local aL=i.unfit(d,N.roleId,N.craftId,N.load);if aL then a.Jobs.quit();p=p..' '..b('÷ OX*zÓIäDM[.')end end
if not _.f then ae.push('maimed',{n=p})end
return p
end
end,
[9]=function(H,aj,b,i,a,E)
return function(g)local d,m=a.person,i.price()
local c0=d.vet and true
if not c0 and d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return false end
if not a.Week.spend(180)then return false end
return H.tx(function()if not c0 then d.cash=d.cash-m end
d.traits[g]=2;for Y,e in ipairs(aj[g][3])do d.stats[e[1]]=E(10,d.stats[e[1]]+1)end
a.Body.msg=g=='arm'and b('ÀHÕWzMqeÊN[ BÅË*LÄGÀzÄNCB+Sö.')or b('ÀHÕ DM*EáVhHCKGĞ—QEÄ ÁCj.')
return true
end)end
end,
[10]=function(H,b,i,aS,a,D,E)
return function()local d,m=a.person,i.price()*2
if d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return false end
if not a.Week.spend(300)then return false end
return H.tx(function()d.cash=d.cash-m
if D(100)<=(a.year>=1970 and 93 or 75)then d.traits.blind,d.cat=nil,nil;d.stats[6]=E(10,d.stats[6]+3);a.Body.msg=b('ÀVËWÙGÀLØFwÄŞSF-wAAí=R.');aS.add(b('Ğ—UCñïÓ.'),true)
else a.Body.msg=b('øCKÚGõO@YE ÅAAYJ.')end
return true
end)end
end,
[11]=function(aC,aw,T,D,at,x,E)
return function(f)f.aim,f.sh={},{}for g,R in ipairs(f.ne)do
if R[2]==1 then
if R[3]>0 then R[3]=R[3]-1
else
local b2,dk=f.x,f.y
if D(5)<=2 and#f.fr>0 then local l=f.fr[D(#f.fr)];if l[3]==1 then b2,dk=l[1],l[2]end end
if D(2)==1 then for c=2,aw do f.aim[at(b2,c)]=g end;if f.lv>1 then local p=b2+(D(2)==1 and 1 or-1);if p>=1 and p<=aC then for c=2,aw do f.aim[at(p,c)]=g end end end
else local B=T(dk-D(2)+1,2,aw);for j=x(1,b2-2),E(aC,b2+2)do f.aim[at(j,B)]=g end end
end
end
end
for Y=1,f.lv do if D(3)>1 then local j,c=T(f.x+D(5)-3,1,aC),T(f.y+D(4)-3,2,aw-1);f.sh[#f.sh+1]=at(j,c)end end
end
end,
[12]=function(U,dy,b,aC,aw,am,u,T,D,aE,at,cE,E,cI,dq)
return function(f)
if f.stars then return end
local t=at(f.x,f.y)local dc=f.low
for Y,p in ipairs(f.sh)do
if p==t and not f.stars then if D(100)<=(f.m[t]==1 and 55 or dc and 60 or 85)then if dq(f,b('÷= Á ^GĞ—tPDJB^qSBÆd.'))then return end end end
for Y,l in ipairs(f.fr)do if l[3]==1 and at(l[1],l[2])==p and D(100)<=65 then l[3]=0 end end
if p>aC and p<=aC*(aw-1)then f.m[p]=1 end
end
if f.aim[t]and f.m[t]~=1 and f.y<aw then
if D(100)<=T((dc and 32 or 78)-(am.s(3)-5)*4,10,92)then if dq(f,u(dy[E(2,f.hit+1)]))then return end else f.msg=f.msg or b('ÀAäA^FÍç oLÌ^.')end
end
for Y,l in ipairs(f.fr)do if l[3]==1 and l[2]>1 then
local r=at(l[1],l[2])if f.aim[r]and f.m[r]~=1 and l[2]<aw and D(100)<=45 then l[3]=0
else
local ai=l[2]-1
if ai==1 and cI(f,l[1],1)then
elseif not cE(f,l[1],ai)and not(l[1]==f.x and ai==f.y)and D(10)<=(f.m[r]==1 and 5 or 8)and f.m[at(l[1],ai)]~=2 then l[2]=ai
elseif f.m[at(l[1],ai)]==2 and D(2)==1 then f.m[at(l[1],ai)]=0 end
end
end end
f.low=nil;f.t=f.t-1
if f.y==1 then
local ai=0;for Y,l in ipairs(f.fr)do if l[3]==1 then ai=ai+1 end end
local m=(f.hit==0 and 2 or f.hit==1 and 1 or 0)+(ai>=2 and 1 or 0)+(f.sv>0 and 1 or 0)aE(m>=3 and 3 or m>=1 and 2 or 1,b('Ğ¢OPÇGõRRpIFÿÁÒÁFApEÆ^ GøB]ÒVzÿf')..ai..b('  3.'));return
end
if f.t<=0 then aE(1,b('÷tSGúCDeÎPLïpIêFXËB=JFAyC=òÑw^.'));return end
U.soldier.aim(f)end
end,
[13]=function(b,am,a,bt,D,at,cE,x,cI,br)
return function(f,j,c)
f.msg=nil
local R=cI(f,j,c)if R then
local e=f.ne[R]if x(bt(j-f.x),bt(c-f.y))<=2 and f.gr>0 then f.gr=f.gr-1
if D(100)<=70+am.s(3)*3 then e[2]=0;for t,g in pairs(f.aim)do if g==R then f.aim[t]=nil end end;f.msg=b('Ğ“OQBÏB]GÀtÁ jYJRÏê.')else f.msg=b('Ğ“OQBLSNSG÷]FTÒjŞZp.')end
elseif D(100)<=42+am.s(6)*5 then e[3]=1;for t,g in pairs(f.aim)do if g==R then f.aim[t]=nil end end;f.msg=b('ÀtÁ*zï[GĞ¥~Òo.')else f.msg=b('ĞœGÀtÁrJ.')end
return br(f)end
local l=cE(f,j,c)if x(bt(j-f.x),bt(c-f.y))>1 then a.err=b('Ğ¢çEÆÓ+ööİNË.');return end
if l then
if f.fr[l][3]==0 then f.fr[l][3]=1;f.sv=f.sv+1;f.msg=b('ÀLJGúWîJFwYUPj*Ø.');return br(f)end
a.err=b('Ğ¢ .');return
end
if j==f.x and c==f.y then f.low=1;return br(f)end
if f.m[at(j,c)]==2 then f.m[at(j,c)]=0;f.msg=b('ÀHYéBïBAOd.');return br(f)end
f.x,f.y=j,c;br(f)
end
end,
[14]=function(aJ,a2,U,b,aC,aw,a,a4,ag,V,aE,J,c3,at,I,br)
return function(f,c)local k=a.oy;a.oy=0
a.box(a4-2,ag-2,a2*aC+4,aJ*aw+4);a.box(a4-3,ag-3,a2*aC+6,aJ*aw+6)for g,ad in ipairs({ag+aJ-7,ag+aJ*(aw-1)+4})do
local d={};for e=0,14 do d[#d+1]=a4+e*32;d[#d+1]=ad+(e%2)*4 end;a.g:polyline(d);for o=1,#d,2 do d[o+1]=d[o+1]+3 end;a.g:polyline(d)
end
for ad=1,aw do for j=1,aC do
local t=at(j,ad);local C,X=a4+(j-0.5)*a2,ag+J((ad-0.5)*aJ)if f.aim[t]and ad<aw then for e=0,5 do a.line(C-30+e*10,X+20,C-20+e*10,X-20)end end
if f.m[t]==1 then local d,B={},{};for e=0,10 do local r=e*0.6283;d[#d+1]=I(C+math.cos(r)*25);d[#d+1]=I(X+3+math.sin(r)*14);B[#B+1]=I(C+math.cos(r)*17);B[#B+1]=I(X+5+math.sin(r)*8)end;a.cut(C-17,X-6,34,18);a.g:polyline(d);a.g:polyline(B)
elseif f.m[t]==2 then for e=-1,1 do a.line(C+e*18-8,X-8,C+e*18+8,X+8);a.line(C+e*18+8,X-8,C+e*18-8,X+8)end;a.line(C-28,X,C+28,X)end
end end
for Y,p in ipairs(f.sh)do local j,ad=(p-1)%aC+1,J((p-1)/aC)+1;local C,X=a4+(j-0.5)*a2,ag+J((ad-0.5)*aJ);for B=17,18 do local d={};for e=0,12 do d[#d+1]=I(C+math.cos(e*0.5236)*B);d[#d+1]=I(X+math.sin(e*0.5236)*B)end;a.g:polyline(d)end;a.ink(C-2,X-21,4,8);a.ink(C-2,X+14,4,8);a.ink(C-22,X-2,8,4);a.ink(C+14,X-2,8,4)end
for Y,R in ipairs(f.ne)do local C,X=a4+(R[1]-0.5)*a2,ag+aJ/2
if R[2]==1 then a.ink(C-20,X-8,40,14);a.cut(C-12,X-3,24,4);a.ink(C-3,X+4,6,12);if R[3]>0 then a.cut(C-18,X-6,36,3)end else a.line(C-18,X-8,C+18,X+8);a.line(C+18,X-8,C-18,X+8)end
end
for Y,l in ipairs(f.fr)do c3(a4+(l[1]-0.5)*a2,ag+J((l[2]-0.5)*aJ),false,l[3]==0)end
c3(a4+(f.x-0.5)*a2,ag+J((f.y-0.5)*aJ),true)for ad=1,aw do for j=1,aC do a.hit(a4+(j-1)*a2,ag+(ad-1)*aJ,a2,aJ,V(function()U.soldier.tap(f,j,ad)end),j..':'..ad)end end
a.oy=k
a.bold(16,446,b('Ğ : ')..f.hit..b('  3'),170,18);a.text(186,447,b('  ')..f.t..b('ãÜOQ ')..f.gr,240,17)
a.wrap(f.msg or b('ÛPôÁ]hTGĞ¨zVT:WöBdÍÔ DSÇGşÅ:WöBÁW=.'),474,410,23,3)a.btn(8,552,228,56,b('Ğ—'),V(function()f.msg=nil;f.low=1;br(f)end))
a.btn(244,552,228,56,b('úKA=s'),V(function()aE(0,b('ÛPLïpIWØöÒOöGøw&ÏEÉîJFAÑwE].'))end))end
end,
[15]=function(U,b,ck,am,D,aE,x,E,I)
return function(f)local aN={}local function bW(g)return b('Ğ£ ')..g..': 'end
local c8=I((am.s(4)-5)/3)for g,p in ipairs(f.s)do
local bz=ck[p.t][2]if p.atk then
local r,q=p.u+D(3)-1+(p.fire and 1 or 0)+x(0,c8),p.e+(p.hit and 0 or bz)+D(3)-1
if p.e==0 or r>q then p.p=p.p+1;p.e=x(0,p.e-1);if p.e>0 and D(3)==1 then p.u=p.u-1;f.lost=f.lost+1 end;p.dig=nil;aN[#aN+1]=bW(g)..b('äop.')
else local m=q-r>=3 and 2 or 1;m=E(m,p.u);p.u=p.u-m;f.lost=f.lost+m;if r==q then p.e=x(0,p.e-1)end;aN[#aN+1]=bW(g)..b('Qísïd.')end
elseif p.hit then
local r,q=p.e+D(3)-1,p.u>0 and p.u+bz+(p.dig and 1 or 0)+D(3)-1+x(0,c8)or 0
if p.u==0 then p.p=p.p-2;aN[#aN+1]=bW(g)..b('O*HÁ*ED^èÃ.')elseif r>q then p.p=p.p-1;p.u=p.u-1;f.lost=f.lost+1;p.dig=nil;aN[#aN+1]=bW(g)..b('.')else p.e=x(0,p.e-1);aN[#aN+1]=bW(g)..b(' .')end
end
p.atk,p.fire=nil,nil
end
if f.er>0 and D(3)>1 then f.er=f.er-1;local bA=1;for g,p in ipairs(f.s)do if p.e<f.s[bA].e then bA=g end end;f.s[bA].e=f.s[bA].e+1;if f.s[bA].see then f.s[bA].see=nil end end
local ah,dn,da=0,nil,nil
for Y,p in ipairs(f.s)do ah=ah+p.p;if p.p>=3 then dn=1 elseif p.p<=-3 then da=1 end end
local aH=b(' øCñïpIQJuVf')..f.lost..'.'f.log=aN;f.d=f.d+1;f.o=3;f.sum=ah
if da then aE(0,b('Ğ¤H*HÊGĞ¨ŞÕJëSÏFT sAÆDYó')..aH)
elseif dn then aE(f.lost<=3 and 3 or 2,b('ÀHå! õO X~MFH Ë&GşAió')..aH)elseif f.d>6 then aE(ah>=3 and 3 or ah>=1 and 2 or ah>=-1 and 1 or 0,(ah>=1 and b('Ğ›&WodILÁGøBTCÑwYÿoBTOê.')or ah>=-1 and b('õÁ áJÓIKAj GşHCö.')or b('Ğ›& XàGõj*pòöÒSÏO.'))..aH)
else U.command.plan(f)end
end
end,
[16]=function(w)
return function(v,j,c)if v==2 then for g=0,4 do local r,P=j+({-28,-10,8,26,-1})[g+1],c+({0,-5,2,-3,9})[g+1];w.shape({r-8,P+8,r,P-10,r+8,P+8},3)end
elseif v==3 then for g=0,2 do w.path({j-34+g*8,c+10-g*8,j-14+g*4,c-2-g*6,j+14-g*4,c-2-g*6,j+34-g*8,c+10-g*8})end
elseif v==4 then for o=-1,1,2 do w.path({j-45,c+o*5,j-22,c-5+o*5,j,c+3+o*5,j+22,c-5+o*5,j+45,c+o*5})end
elseif v==5 then w.house(j-18,c+10,18,14);w.house(j+14,c+10,22,16)end
end
end,
[17]=function(U,b,ck,cR,bb,w,b7,aA,u,a,V,T,J,c_,c6)
return function(f,c)local an='';for Y,p in ipairs(f.s)do an=an..p.t..':'..p.p..','end
a.text(16,70,b('ı ')..f.d..b('  6ã*zîV ')..f.o..b(' Â·  ')..f.r..b(' Â·  ')..f.gun,420,17)
w.show('staff'..an,8,112,471,392,function()local d,e={},{}for g,p in ipairs(f.s)do local j,K=bb+(g-1)*aA,cR-p.p*b7;d[#d+1]=j;d[#d+1]=K;d[#d+1]=j+aA;d[#d+1]=K
for o=0,7 do w.path({j+4+o*11,K-2,j+10+o*11,K-10})end
c6(p.t,j+aA/2,K-34);c6(p.t,j+aA/2,K+72)
end
for o=0,2 do local K={};for t=1,#d,2 do K[t],K[t+1]=d[t],d[t+1]+o end;w.path(K)end
for g=1,4 do for o=0,13 do w.path({bb+g*aA,116+o*20,bb+g*aA,124+o*20})end end
w.box(bb-3,113,aA*5+6,278);w.box(bb-1,115,aA*5+2,274)end)local k=a.oy;a.oy=0
for g,p in ipairs(f.s)do
local j,K=bb+(g-1)*aA+aA/2,cR-p.p*b7
c_(j,T(K-66,130,360),(p.see)and tostring(p.e)or'?',false)c_(j,T(K+34,130,374),tostring(p.u),true)if p.dig then for o=0,4 do a.box(j-34+o*14,K+8,13,7)end end
if p.atk then for o=-2,2 do a.line(j+32+o,K+30,j+32+o,K-14)end;for o=0,9 do a.line(j+32-o,K-14+o,j+32+o,K-14+o)end end
if p.hit and p.see then for o=-1,1 do a.line(j-32+o,K-46,j-32+o,K+4)end;for o=0,9 do a.line(j-32-o,K+4-o,j-32+o,K+4-o)end end
if f.sel==g then for o=1,3 do a.box(bb+(g-1)*aA+o,115+o,aA-o*2,274-o*2)end end
a.hit(bb+(g-1)*aA,114,aA,276,V(function()f.sel=g end),'sector '..g)
end
a.oy=k
local p=f.s[f.sel];local v=ck[p.t]local ad=372
a.bold(16,ad,b('Ğ£ ')..f.sel..': '..u(v[1])..(v[2]>0 and b(',  +')..v[2]or''),250,18)a.text(266,ad+1,p.see and(p.hit and b('OÜXVMŞê!')or b(' '))or b('wPOFÃ]'),200,16)
if#f.log>0 then a.wrap(table.concat(f.log,' '),ad+26,444,20,3)else a.wrap(b('õAÑ„àAÁÎF&GÛLMCDéqXêCzî.'),ad+26,444,20,3)end
local dr={{'add',b('À')},{'back',b('õ ')},{'see',b('Ğ ')},{'gun',b('Ğ')},{'dig',b('ú')},{'atk',b('Ğ')}}
for g,P in ipairs(dr)do a.btn(8+(g-1)%3*156,466+J((g-1)/3)*52,152,46,P[2],V(function()U.command.order(f,P[1])end))end
a.btn(8,574,464,60,b('øfpKÖzî'),V(function()U.command.night(f)end))end
end,
[18]=function(_,b,i,a,n,D)
return function(d)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('ĞœÑBÉzÊö.');return false end
local aX=_.inArmy()local aL=not aX and i.unfit(d,116,24,3)or(i.has(d,'blind')or d.traits.lame)and b(' DHRCLÔ')
if aL then return b('ş^prXSBAïàf')..aL..b('Gõd XDZA^.')end
if _.f then return''end
local bQ,ek=nil,d.cash
if not aX and a.Jobs.current then bQ=a.Jobs.current;a.Jobs.quit();bQ.shiftsDone,bQ.owed=0,0;d.cash=ek end
_.f={r=aX or d.mil or(d.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bQ,debt=d.rentDebt,cid=n.S(a.hero),q=D(3),was=aX}a.screen='front'return b('õjPòKFæËq^LG÷KAJ.')
end
end,
[19]=function(_,a,x)
return function(d,ak)local l=_.f
local be=a.noEvents;a.noEvents=true
local aF,N,bm=a.Week.newLedger(d),a.Jobs.current,d.cash
if l.was then a.Jobs.current=nil end
for Y=1,ak do
d.satiety=x(d.satiety,60);d.energy=x(d.energy,60);d.illness=0;d.health=x(d.health,45)
aF.stopReason=nil;d.cash,d.rentDebt=x(d.cash,bm),l.debt
if a.Week.passNight(aF,'dorm')=='dead'then break end
end
if l.was then a.Jobs.current=N end
a.noEvents=be
end
end,
[20]=function(_,H,bj,aq,a,T,ee)
return function()local l,d=_.f,a.person
if not l or l.over then return false end
if _.fighting()then a.screen='hands';return true end
return H.tx(function()ee(d,19)if not d.alive then _.f=nil;a.screen='bio_end';return true end
d.energy,d.satiety=90,80
if bj.cur and not bj.cur.stars then bj.cur=nil end
local eh=aq.craftLevel(d,24)return bj.gig(l.r>=119 and'command'or'soldier',{id='front',lv=T(l.n-(eh>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[21]=function(_,aq,b,i,bH,u,a,T,D,cV,x)
return function(f,a8)
local l,d=_.f,a.person
if not l then return''end
local Z={}l.sum=l.sum+a8;l.n=l.n+1;l.q=D(3)d.stress=T((d.stress or 0)+8,0,100);aq.gainCraft(d,24,5+a8*2)if f.k=='soldier'then
d.health=x(12,d.health-f.hit*14)if f.hit>=3 and D(100)<=(a.year<1943 and 14 or 9)then cV(d,b('øCñï[WrÍ.'));return b('õOASòwÚÙ.')end
local aL=f.hit>=3 and 55 or f.hit==2 and 14 or f.hit==1 and 3 or 0
if D(100)<=aL then
local g=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[D(10)]local p=i.give(d,g,b('Ğ ×UCÆÑ„Hó'),true);if p then Z[#Z+1]=p;l.home=1 end
elseif f.hit>=3 then Z[#Z+1]=b('Ğœ[ùÜÓMJFAVBùS.');a.Body.hurt(d,D(2)==1 and'cut'or'ribs','')end
if f.sv and f.sv>0 and a8>0 then l.med=x(l.med or 0,2)end
if f.hit>=3 and not l.home and D(2)==1 then l.home=1 end
elseif a8==0 and D(100)<=5 then cV(d,b('÷=rJP .'));return b('÷=rJP .')end
if a8==3 then l.med=x(l.med or 0,l.r>=119 and 3 or 1)end
if a8>=2 and l.r~=118 and l.r~=120 and D(100)<=(a8==3 and 75 or 35)then l.r=l.r+1;Z[#Z+1]=b('õdrÄZf')..u(bH[l.r])..'.'elseif a8==3 and l.r==118 and(d.edu or 1)>=3 and D(3)==1 then l.r=119;Z[#Z+1]=b('õj@òK:PrV&.')end
if l.n>3 or l.home then l.over=1 end
local be=_.war();if be then be.tilt=T((be.tilt or 0)+(a8-1.5)*(l.r>=119 and 6 or 1.5),-25,25)end
return table.concat(Z,' ')end
end,
[22]=function(_,H,aq,aj,b,i,cl,aS,bH,ae,u,a,n,x)
return function()local l,d=_.f,a.person;if not l then return false end
return H.tx(function()d.mil=x(d.mil or 0,l.r);d.cash=d.cash+30+(l.r-115)*15;d.rentDebt=l.debt
d.vet={y=a.year,w=d.vet and not _.war()and d.vet.w or 1,m=l.med and 1 or d.vet and d.vet.m or 0,live=_.war()and 1 or nil}if l.med then aq.gainCraft(d,24,4);if l.cid then a.Politics.addFame(l.cid,l.med*5)end end
local p=b('Ğ¤HrsGĞ§of')..u(bH[l.r])..(l.med and b('F=Oêf')..u(cl[l.med])or'')..'.'
aS.add(p,true);a.log(b('Ğ'),p)if l.job and n.S(a.hero)==l.job.cid and not a.Jobs.current and not i.unfit(d,l.job.roleId,l.job.craftId,l.job.load)then a.Jobs.current=l.job;d.job,d.jobTitle=l.job.roleId,l.job.posTitle..' Â· '..(l.job.employer or'');a.err=b('ĞœÃEÆOXCOZ.')
elseif l.was and a.Jobs.current then
if i.unfit(d,l.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b('õd*H~ZAEWrÁ^qU.')elseif l.r>l.was then _.promote(l.r)end
end
local be=_.war();if be then be.served=1 end
_.f=nil;a.screen=n.S(a.hero)and'place'or'map'local aL;for Y,g in ipairs({'blind','leg','arm','eye'})do if not aL and i.has(d,g)and not d.seen1 then aL=g end end
if aL and d.pension then d.seen1=1;ae.push('maimed',{n=u(aj[aL][1])..'.'})end
return true
end)end
end,
[23]=function(_,H,du,b,am,aS,a,n)
return function()local l,d=_.f,a.person;if not l or l.over then return false end
return H.tx(function()local h=l.cid or d.startCid or 1
if l.was and a.Jobs.current then a.Jobs.quit()end
_.f=nil;a.screen=n.S(a.hero)and'place'or'map'
aS.add(b('Ğ£ÁW Ñ„HBÕ OU.'),true);d.mil=nil
if am.hit((am.sneak(48)))then a.err=b('Ğ¢A]AÌ^qAOGõdRC=ÙFßÆÿICÉ~M.');a.Politics.addFame(h,-10)
else a.err=b('ÀQÅIDNZPdŞPeEO.');du.openCase(h,b('ıÕLDØ'),60,40,2)end
return true
end)end
end,
[24]=function(_,aq,b,cl,b6,w,bH,u,a,n,E)
return function()local l,d=_.f,a.person
if not l then a.screen=n.S(a.hero)and'place'or'map';return end
a.header(b('Ğ¤'),b(': ')..u(bH[l.r])..b('ãÍÁrsA')..l.n-1 ..b('  3'))w.show('front'..E(3,l.n),8,88,471,330,function()w.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});w.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for B=0,2 do for g=0,6 do w.shape(w.oval(276+g*30+B%2*14,292-B*17,17,9,12),B==1 and 3 or 2)end end
for g=0,3 do local j=262+g*64;w.path({j,246,j+20,206});w.path({j+20,246,j,206});w.path({j-8,232,j+60,222});w.path({j-8,218,j+60,234})end
w.solid(62,224,8,76);w.box(40,252,52,48);w.shape({20,252,66,218,112,252},3)
for g=0,2 do local j=330+g*46;for e=0,3 do w.ball(j+e*5,170-e*15-g*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
w.path({8,196,90,182,180,190,280,178,380,188,471,180})w.path({120,120,128,112,136,118,144,112,152,120});w.path({176,138,182,132,188,137,194,132,200,138})
for o=0,2 do w.path({8,301+o,471,301+o})end;w.lines(8,304,463,22,5)end)local c=322
if l.over then
c=a.wrap(l.home and b('ıPdPÆuZd:RÓZğFKÕFSCäD&.')or b('õWHPSGøBØJCON iÃFA&wÉ=NF T^Òtó'),c,444,26,4)+8
if l.med then c=a.wrap(b('÷PjA^h+N ')..u(cl[l.med])..'.',c,444,26,2)+6 end
a.btn(8,600,464,70,b('ı'),_.home)return
end
c=a.wrap(u(b6[l.n][l.q]),c,444,26,4)+8
a.wrap(l.r>=119 and b('õL+AOUGõTA^×NCÄ.')or b('Ğ§LÕÒA+SAQTGõCSEAEhO.'),c,444,24,2)
a.text(16,520,b('Ğ— ')..d.health..b('ãPí')..aq.craftLevel(d,24),448,18)a.btn(8,552,464,70,_.fighting()and b('õLÔ[PÍ')or b('õ '),_.battle)if _.fighting()then return end
a.btn(8,632,464,54,b('Ğ£A]öôLÕ Ì'),function()a.confirm(b('ıÕLHQ?'),b('Ğ•AKöFNWGĞ•AÉKöFKÖNCj.'),_.desert,b('Ğ£'))end)
end
end,
[25]=function(H,aq,b,a,T)
return function(cD,cH,bm,aV,cX)
return{cD,function()local d=a.person
if d.cash<bm then a.err=b('ø ')..a.dollars(bm)..'.';return end
if not a.Week.spend(cH)then return end
H.tx(function()d.cash=d.cash-bm
d.stress=T((d.stress or 0)-(aV.n or 0),0,100);d.satiety=T(d.satiety+(aV.s or 0),0,100)
d.energy=T(d.energy+(aV.e or 0),0,100);d.mood=T((d.mood or 60)+(aV.m or 0),0,100)if aV.h then aq.heal(d,aV.h)end
if cX then cX(d)end
a.err=a.err or b('÷JEÏó')end)end}end
end,
[26]=function(H,S,b,a,n,V,T,bo,x,F,cM)
return function(g)local d,h=a.person,n.S(a.hero)local v=h and n.Cities()[h];if v and v.ghost then h,v=nil,nil end
local Z={}local function Q(j)if j and#Z<7 then Z[#Z+1]=j end end
local di=a.Week.tempo=='hard'and{b('÷Öt OX'),function()H.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢LIOXNC y^Òtó')end}local bQ=a.Jobs.current
if g==4 then
Q(di)if v then
Q(V(b('Àã 1ôãRLÄ -10'),60,0,{n=10,m=6,s=-2}))Q(V(b('Ğ‘ã 1ô 30èoF')..a.dollars(a.Civic.at(4))..b('ãRLÄ -18'),90,a.Civic.at(4),{n=18,m=10,s=12}))
Q(V(b('Ğ‘×ã 2ôF')..a.dollars(a.Civic.at(3))..b(' Â·  -15,  +5'),120,a.Civic.at(3),{n=15,m=8,e=5,s=-6}))if v.class>=2 then Q(V(b('Ğ ÃOã 1ô 30èoF')..a.dollars(a.Civic.at(9))..b('ãRLÄ -14'),90,a.Civic.at(9),{n=14,m=14,s=65}))end
Q(bo(b('ş öfÌ+BÂ·RLÄ -3'),'place',3))else Q(V(b('ÀÓNI Úã 1ôãRLÄ -7'),60,0,{n=7,m=4}))end
Q(cM(b('ıUIXBÂ·RLÄ -12')))
elseif g==3 then
if(d.rations or 0)>0 then Q({b('÷ÑŠÃIÁã ÃI')..d.rations,function()a.UI.eatRation()end})end
if v then
Q(V(b('÷YVã 45èoF')..a.dollars(a.Civic.at(2))..b(' Â·  +42'),45,a.Civic.at(2),{s=42,m=5}))
if v.class>=2 then Q(V(b('Ğ ÃOã 1ô 30èoF')..a.dollars(a.Civic.at(9))..b(' Â·  +65'),90,a.Civic.at(9),{s=65,m=14,n=14}))end
Q(V(b('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if S.guest and F()-S.guest<6 then a.person.satiety=x(0,a.person.satiety-25);a.err=b('õdŞCiZAÆÑR+SGıòIAKXSAÆd.')else a.err=b('øiZGĞ˜ OîòECØAYÕ&.')end;S.guest=F()end))
Q(bo(b('şÖ+P@e'),'shop'))end
Q(bo(b('Ğ•DIçCT@U:*× +'),'week_plan'))elseif g==2 then
Q(di)if d.napDay~=F()then Q({b('À Â· 2  Â·  +')..(H.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;H.tx(function()d.napDay=F();d.energy=T(d.energy+(H.cfg.napEnergy or 12),0,100)end);a.err=b('ıBdBT@CoÔ.')end})end
if v and S.cup~=F()then Q(V(b('ş Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()S.cup=F()end))end
Q({b('Ğ›IÈEd'),function()a.Week.advanceTurn(1)end})
Q(cM(b('ıUIXBÕWU')))if h and d.housing~='own'then Q(bo(b('Ğ–ZÁr:WuÜ'),'housing'))end
else
if(d.meds or 0)>0 and(d.illness or 0)>0 then Q({b('ÀoÇITDEÂ· ÃI')..d.meds,function()a.UI.takeMeds()end})end
Q(bo(b('Ğ§wYMqT M'),'body'))if v then Q(bo(b('ş '),'clinic'))end
if v and S.walk~=F()then Q(V(b('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()S.walk=F()end))end
Q(cM(b('ıUIrDS')))Q(bo(b('ÀMQ[ :*× +'),'week_plan'))end
return Z
end
end,
[27]=function(b,a)
return function(d,g)local Y,eu,c1=a.Week.shelterInfo(d)if g==4 then
local m=(d.housing=='own'or d.housing=='relatives')and 8 or d.housing=='rent'and 5 or 2
return b('Ğ§tÍçFt GÀÓC70 tÌEODÁPØC+UCAÏCsYNGøIjB&N ')..m..b('F=ÅöÒÁhtFYFiqp.')..(d.traits and d.traits.shell and b(' şu@yN 2P@U.')or'')
elseif g==3 then return b('÷áIOM[ T@UGĞœUC35:Wu CAeC~MGøYIÑwY~.')elseif g==2 then return b('Ğ‘~HDIØOÿNWuG÷dPRNCf')..a.lower(tostring(eu))..(type(c1)=='number'and', +'..c1 or'')..b('G÷UBX&N X 32@E56.')end
return b('Ğ—eCOÇÍYÕ&FY~FOq]AÆÙùGĞ DÁ uE+U]:WuF+FO.')end
end,
[28]=function(b,bG,u,a,T,J,em,dl,ao)
return function()local d=a.person
local g=T(a.filter or 4,1,4)a.header(b('şW*zÃAré'),u(bG[g])..': '..dl(d,g)..b('  100'))a.tabs({u(bG[1]),u(bG[2]),u(bG[3]),u(bG[4])})a.box(8,206,464,18);a.ink(10,208,J(460*T(dl(d,g),0,100)/100),14)
local c=a.wrap(ao(d,g),232,444,22,4)+8
a.bold(16,c,b('Ğ§wKæNWd:'),448,19);c=c+27
for Y,B in ipairs(em(g))do if c+48<=700 then a.btn(8,c,464,48,B[1],B[2]);c=c+53 end end
a.bottom(a.go('hero'))end
end,
[29]=function(b,s,a,T,J,x,E)
return function(c,bS)s.sum=T(s.sum,0,x(0,bS))a.box(8,c,464,56);a.bold(16,c+12,a.dollars(s.sum),448,30,true)local function an(f,B,A,cD,bn)a.btn(8+f*93,c+62+B*54,A,50,cD,bn)end
local function Q(e)return function()s.sum=E(bS,s.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for B=0,2 do for f=0,2 do local e=tostring(B*3+f+1);an(f,B,89,e,Q(e))end end
an(0,3,89,'0',Q('0'));an(1,3,89,'00',Q('00'));an(2,3,89,b('÷'),function()s.sum=J(s.sum/10)end)
an(3,0,182,b('õÁ'),function()s.sum=bS end)an(3,1,182,b('À'),function()s.sum=J(bS/2)end)an(3,2,182,b('ı '),function()s.sum=J(bS/10)end)an(3,3,182,b('÷'),function()s.sum=0 end)
return c+62+4*54+4
end
end,
[30]=function(H,b,aa,s,ab,a,J,x,E)
return function(h,m)local d=a.person
local Y,aB=ab.ensureCityGov(h)m=J(m)if ab.mayorCid~=h or m<1 then return false,b('ø .')end
if m>aB then return false,b('õ îÉDçEN.')end
return H.tx(function()local az=m/x(1,aB)ab.treasury[h]=aB-m;d.cash=d.cash+m
aa.took=aa.took+m;aa.susp=E(100,aa.susp+s.noise(aB,m))
d.stress=E(100,(d.stress or 0)+4+J(az*14))if az>=0.3 then ab.changeApproval(h,-J(az*20))end
a.err=az>=0.8 and b('õWÑ„CáJdITGĞ‘JLWXMëÁqYMGıEAM×ÎC&.')
or az>=0.3 and b('Ğ§t~× SCså[GĞ£MS sLQ sQFAuAy Ñ^Wä[.')or az>=0.05 and b('ÀHSAT ûtu Ñ„u=üGĞ¤uÆÜeCN.')
or b('øwÉjNZGşN[.')a.log(b('ş'),b('õ : ')..a.dollars(m)..'.')return true
end)end
end,
[31]=function(n)
return function(h)local cy,j,c=n.Cities()[h].country,n.xy(n.cityHex(h))local bu={}for g,v in ipairs(n.Cities())do
if v.country~=cy and not v.ghost then
local r,P=n.xy(n.cityHex(g));local q=(r-j)^2+(P-c)^2
local e=bu[v.country]if not e or q<e[2]then bu[v.country]={g,q}end
end
end
local Z={}for Y,e in pairs(bu)do Z[#Z+1]=e end
table.sort(Z,function(r,P)return r[2]<P[2]or r[2]==P[2]and r[1]<P[1]end)for g=1,#Z do Z[g]=Z[g][1]end
while#Z>3 do Z[#Z]=nil end
return Z
end
end,
[32]=function(H,b,ac,aa,s,ab,z,a,n,D,J,E,bV,F)
return function(h,g,bs)local d=a.person
if ab.mayorCid~=h or n.S(a.hero)~=h then return false,b('Ğ‘È=EWØÏEeê.')end
if not n.Cities()[bs or 0]then return false,b('Ğ‘ÈËê:@Å DORN.')end
local bw,eg,aR=s.fare(g,h),s.chance(g),aa.took
if d.cash<bw then return false,b('ø ')..a.dollars(bw)..'.'end
if not a.Week.spend(240)then return false,a.err end
return H.tx(function()d.cash=d.cash-bw;d.stress=E(100,(d.stress or 0)+15)local bc=aR>0 and b('ş]ODØ')or b('Ğ‘ÏDErD')local bL,ak=120+J(E(aR,4000000)/4),aR>0 and s.term(h,aR)or 14
local cy=n.Cities()[h].country
if a.Odds.hit(eg)then
s.owe(h,aR)bV(bs)local L=ac.openCase(h,bc,bL,ak,7);if a.Code.grand(h,aR)then L.grand=1 end
aa.fall(b('ĞœÑŞJqÉñï[GøBDYCáJpIöAA+Mh.'))
ab.addFame(h,-60)if aR>0 then z.hunt={cy,aR,F()+25+D(40)}end
if a.Past then a.Past.add(b('ÀyÏ BO&ùW î]f')..n.title(n.Cities()[bs])..', '..a.dollars(aR)..'.',true)end
a.err=b('Ğ“O&ùBKsG')..n.title(n.Cities()[bs])..b(':RVheFDåht~×Gı^hLISFjW.')
a.log(b('À'),a.err)a.screen='place'else
s.owe(h,aR);s.seize()local L=ac.openCase(h,bc,bL,ak,3);if a.Code.grand(h,aR)then L.grand=1 end
aa.fall(b('ĞœÑBAÜO&ùPÃCôt~×^.'))
ab.addFame(h,-40)a.err=g==1 and b('ÀÚO&&rXSëdKFÆdqäZFCGıUAsJFLÕÒAW.')
or g==2 and b('Ğ›~íSBÆSIK*HeGıUAsJFLÕÒAW.')or b('úÃ JFKít~× XåJGıUAsJFLÕÒAW.')
a.log(b('À'),a.err)a.screen='place'end
return true
end)end
end,
[33]=function(b,s,ab,z,u,a,n,x,E,I,dm)
return function(h,m)local a1=s.given(h)local ai=x(m>=20 and 1 or 0,I(dm(h,a1+m))-I(dm(h,a1)))
if a1>0 and m<20 then ai=0 end
local el=s.rank(h,a1)z.g[h]=a1+m
ab.addFame(h,ai)if ab.mayorCid==h then ab.changeApproval(h,E(15,I(ai/2)))end
local B=s.rank(h)if B and B~=el then
a.log(b('Ğ‘à~]D'),n.title(n.Cities()[h])..': '..u(B[2])..'.')
if a.Past then a.Past.add(b('Ğœù, ')..n.title(n.Cities()[h])..': '..u(B[2])..'.')end
return ai,B
end
return ai
end
end,
[34]=function(H,a3,b,aa,s,ab,u,O,a,n,J,x,E,I)
return function(h,aG,m)local d=a.person
m=J(m)if m<1 then return false,b('ø .')end
if m>d.cash then return false,b('øCQN@UÏ.')end
local Y,aB=ab.ensureCityGov(h)return H.tx(function()d.cash=d.cash-m
local p
if aG=='town'then
ab.treasury[h]=aB+m
if ab.mayorCid==h and aa.took>0 then
local P=E(m,aa.took);aa.susp=x(0,aa.susp-I(40*P/aa.took));aa.took=aa.took-P
p=b('ıUAñïpIWÑ„GĞ‘JLPïqKÁ*Ö.')else p=b('õ îï ÏE')..a.dollars(m)..'.'end
elseif aG=='poor'then
if a.Power then a.Power.honor=a.Power.honor+E(5,1+J(m/200))end
d.mood=E(100,(d.mood or 60)+E(15,3+J(m/100)));d.stress=x(0,(d.stress or 0)-E(12,2+J(m/100)))local d8=J(m/x(0.2,ab.flow(h).wage/60))p=b('ú+V QMë')..a.num(d8)..b('GúL+IÙÊFÜD.')
else
local A=s.weeks(h,aG,m)if A>=1 then
local r=ab.acts[h]or{};ab.acts[h]=r
local k=r[aG]r[aG]={x(k and k[1]or 0,A>=26 and 2 or 1),E(104,(k and k[1]>0 and k[2]or 0)+A)}a3.refresh();O.touch()p=b('Ğ¥QMRYF+Sf')..r[aG][2]..'.'
else p=({care=b('şZAoqO&GĞ“O&rpòÊ Ut.'),edu=b('şZAyGøBÁŞCÿÔFXËBÄ.'),clean=b('ÀÓZAÙGÀLÊWyíC~yZ.')})[aG]end
end
local ai,B=s.note(h,m)a.err=p..(ai>0 and b(' Ğ˜ +')..ai..'.'or'')..(B and b(' Ğ¢LIÄf')..u(B[2])..'.'or'')a.log(b('Ğœù'),n.title(n.Cities()[h])..': '..a.dollars(m)..'. '..p)s.sum=0
return true
end)end
end,
[35]=function(b,aa,s,ab,u,O,a,n,x,aY,bC)
return function(h,v)
local l=ab.flow(h)local dj,aB=ab.ensureCityGov(h)local dg,ew,aO=ab.cityBudgetNumbers(h)local aX=O.revenue(h)local ay=dg-x(0,aX)local bl=l.people+l.firms+l.land
a.header(b('ıUAeê'),n.title(v)..b('ã îÆ')..s.short(aB))
local c=78
a.bold(16,c,b('Àz~M B+Sö ')..s.short(dg),448,21);c=c+32
bC(c,b('÷ , ')..aY(dj*0.6),s.short(ay*l.people/bl),a.num(l.work)..b('ôSGKöPW+t ')..a.dollars(l.wage));c=c+50
bC(c,b('÷*+zÇF')..aY(dj*0.25),s.short(ay*l.firms/bl),b('+zÇh')..a.num(v.firms or 0)..b('Fäêöë')..s.short(l.sales));c=c+50
bC(c,b('÷ tAA^V'),s.short(ay*l.land/bl));c=c+28
if aX>0 then bC(c,b('ÀáHAeê'),s.short(aX));c=c+28 end
a.line(16,c+2,464,c+2);c=c+12
a.bold(16,c,b('Ğ£~M B+Sö ')..s.short(ew),448,21);c=c+32
for Y,bg in ipairs(aa.LINES)do
a.card(8,c-4,464,38,function()s.mode,s.arg,s.up='line',bg[1],'flow'end)
a.text(18,c+4,u(bg[2]),270,18);a.bold(300,c+4,s.short(aa.cost(h,bg)),130,19,true);a.bold(448,c+2,'â€º',20,22)c=c+42
end
if aX<0 then bC(c,b('ÀáHAeê'),s.short(-aX));c=c+28 end
if aa.debt>0 and ab.mayorCid==h then bC(c,b('Ğ—Á'),s.short(aa.debtWk or 0));c=c+28 end
a.bold(16,c+4,b('Ğ˜ÚR+SA')..(aO>=0 and'+'or'')..s.short(aO),448,20)end
end,
[36]=function(b,aa,s,ab,dH,u,a,n,bT)
return function(h,v)local bg=bT(s.arg)or aa.LINES[1]local an=bg[1]a.header(u(bg[2]),n.title(v)..b('ã@UA')..aa.level(h,an)..'%')
a.bold(16,80,b('õ ö ')..a.dollars(aa.cost(h,bg)),448,24)local c=124
if aa.cost(h,bg)==0 then c=a.wrap(b('÷dÜe BÑwÉQMfğŞURN ZAUAá×VU.'),c,444,24)
else for g,o in ipairs(dH[an])do
local m,aP,ah=s.staff(h,an,g)a.card(8,c,464,74)a.bold(18,c+9,u(o[1]),300,20);a.bold(322,c+9,s.short(ah),140,20,true)a.text(18,c+42,m and(a.num(m)..b('ôSGÂ·*E')..a.dollars(aP)..b('PR+Sö'))or b('ÿFBÉö'),440,18)
c=c+82
end end
a.wrap(b('÷+ sQBÜeC')..a.dollars(ab.flow(h).wage)..b('PR+SöGĞ£NCUFAöhD×NèUó'),c+8,444,24)end
end,
[37]=function(b,aa,s,ab,a,x,bZ,a0)
return function(h,v)
local Y,aB=ab.ensureCityGov(h)aB=x(0,aB)a.header(b('õÇI îÎ'),b(' îÉ')..a.dollars(aB))local c=a.wrap(aa.took>0 and b('ÛŞCA')..a.dollars(aa.took)..'. '..b('÷ ÿÁ?')or b('÷ç? Ğ§tÍçCY îÎFtÍDCÁ QÇ[.'),80,444,25,3)+8
c=bZ(c,aB)local m=s.sum
local az=m/x(1,aB)a.bold(16,c+6,m<1 and' 'or az>=0.5 and b('Ğ—jNÇrAOGĞ•DIËBQ?')or az>=0.15 and b('Ğ—jNÇWe')or az>=0.03 and b('ĞœÚÔ jNM')or b('ÀXLN[PÍ'),448,19)
a.btn(8,c+38,464,64,m>0 and b('õ ')..a.dollars(m)or b('ø '),function()if m<1 then a.err=b('ø .');return end
a.confirm(b('õ ')..a.dollars(m)..'?',b('ıUAÊFKíÉzBGÀX^WFE')..a.Code.threat(h,aa.took+m)..b('FBOU]CsLÔ.'),a0(function()local au,G=s.steal(h,m);if au then s.sum=0 end;return au,G end),b('õ'))
end)end
end,
[38]=function(cQ,b,s,u,a,bT,x,bZ,a0)
return function(h,v)local d=a.person
local B=s.rank(h)a.header(b('ÀæLVÈe'),b('  ')..a.dollars(d.cash)..(s.given(h)>0 and b('ãŞCò')..s.short(s.given(h))or''))
if B then a.text(16,112,b('Ğ“erMf')..u(B[2]),448,19)else a.text(16,112,b('Ğ¥XIDFXI[I[:WRÊNCÄ.'),448,19)end
local bX={}for g,R in ipairs(cQ)do bX[g]=u(R[2])end
a.tabs(bX)local R=cQ[a.filter]local c=a.wrap(u(R[3]),210,444,24,2)+8
c=bZ(c,x(0,d.cash))local A=s.weeks(h,R[1],s.sum)if bT(R[1])and s.sum>0 then a.text(16,c+2,A>=1 and b('Ğ¥QMë+Sf')..A or b('øBhe ÑwSFßdETÔ.'),448,18)end
a.btn(8,c+30,464,62,s.sum>0 and b('ÀæLVÈ')..a.dollars(s.sum)or b('ø '),a0(function()return s.give(h,R[1],s.sum)end))end
end,
[39]=function(b,s,a,cc,x,bZ)
return function(h,v)local A,d=s.arg,a.person
if not A or A.e then cc();return end
a.header(a.Great.name(A),b('  ')..a.dollars(d.cash))local c=a.wrap(b('õ[ DHíDM ')..a.dollars(a.Great.total(A.c,A.k))..b('GõAUAiÇ ÁFB sÔPİ&@MS.'),80,444,25,3)+8
c=bZ(c,x(0,d.cash))a.btn(8,c+20,464,64,s.sum>0 and b('ı ')..a.dollars(s.sum)or b('ø '),function()if s.sum<1 then a.err=b('ø .')elseif a.Great.give(A,s.sum)then cc()end
end)end
end,
[40]=function(b,aa,s,u,a,n,dJ,T,a0)
return function(h,v)
local d=a.person
a.header(b('Ğ‘ÈBO&ù'),b('  ')..a.dollars(d.cash)..b('ã  îÎ ')..s.short(aa.took))local c=78
local W=s.havens(h)if#W==0 then a.wrap(b('ıÅ DOP Ñ^èCÉáJÓGĞ‘ÈËê.'),c,444,26);return end
s.to=T(s.to or 1,1,#W)a.bold(16,c,b('ş'),448,20);c=c+30
for g,f in ipairs(W)do
a.card(8,c,464,54,function()s.to=g end)if s.to==g then a.ink(8,c,8,54)end
a.bold(26,c+5,n.title(n.Cities()[f]),430,19);a.text(26,c+29,n.title(n.Countries()[n.Cities()[f].country]),430,16)
c=c+60
end
a.bold(16,c+4,b('ş'),448,20);c=c+34
for g,e in ipairs(dJ)do
a.card(8,c,464,92,function()s.way=g end)if s.way==g then a.ink(8,c,8,92)end
local bw=s.fare(g,h)a.bold(26,c+6,u(e[1]),430,19)a.wrapAt(u(e[3]),26,c+29,430,19,2)a.text(26,c+69,b(' ')..s.chance(g)..'% Â· '..(bw>0 and a.dollars(bw)or b('')),430,16)
c=c+98
end
a.btn(8,c+2,464,56,b('Ğ‘'),function()local bs=W[s.to]a.confirm(b('Ğ‘?'),n.title(n.Cities()[bs])..'. '..b('Ğ£ ')..s.chance(s.way)..b('%Gı^PLÔ[ÍNRSfjWGĞ•AKöFUAsLÔ.'),a0(function()return s.flee(h,s.way,bs)end),b('Ğ‘'))
end)end
end,
[41]=function(s,ab,O,a,n,cW,cc)
return function()local h=s.mode=='great'and s.arg and s.arg.c or(s.mode=='flow'or s.mode=='line')and(ab.mayorCid>0 and ab.mayorCid or O.cid)or n.S(a.hero)if s.mode=='flow'and s.back and s.back[1]=='town_sum'then h=O.cid or h end
local v=h and n.Cities()[h]
if not v or v.ghost or not cW[s.mode or'']or(s.mode=='steal'or s.mode=='flee')and ab.mayorCid~=h then a.screen=a.hero and n.S(a.hero)and'place'or'map';return end
cW[s.mode](h,v)if a.screen~='purse'then return end
a.bottom(function()if s.mode=='line'and s.up then s.mode,s.up=s.up,nil else cc()end end)
end
end,
[42]=function(a)
return function(a5)a5=a5 or 1
local function B(e,m)return a.roll(a5*131+17,870+e,m)end
local p=B(1,10)local aW=p<=3 and 1 or p<=7 and 2 or 3
local o=B(2,10)
local bx=o<=2 and 1868+B(3,50)or o<=8 and 1920+B(3,75)or 9999
if aW==3 then bx=bx+25 elseif aW==1 then bx=bx-15 end
local d4=not(aW==1 and a.year>=1975)return{harsh=aW,death=a.year<bx,gone=bx,life=d4,top=aW==1 and 21 or aW==2 and 25 or 30,
k=aW==1 and 0.7 or aW==2 and 1 or 1.4,board=aW==1 and 12 or aW==2 and 18 or 25}end
end,
[43]=function(ac,M,a,n,J,by,x,E,F,I)
return function(h,bc,bL,ak,dW)local g=by(bc)
if g then ak=x(ak,g[2])end
local d=a.person
ak=I(ak*(1+0.25*E(4,M.terms)))if d and(d.probation or 0)>F()then ak=ak+x(10,J(ak/4));d.probation=nil end
if a.Mayor then a.Mayor.onCase(bc,ak)end
local v=n.Cities()[h]local a5=v and v.country or 1
local L=ac.legalCase
if L and L.country==a5 then
if not L.charge:find(bc,1,true)then L.charge=L.charge..', '..a.lower(bc)end
L.fine=L.fine+bL
L.prisonDays=x(L.prisonDays,ak)+J(E(L.prisonDays,ak)/2)else
L={country=a5,cid=h,charge=bc,dueDay=F()+(dW or 3),fine=bL,prisonDays=ak,hasLawyer=false}
ac.legalCase=L
end
if g and g[3]==1 then L.kills=(L.kills or 0)+1 end
if g and g[3]==2 and a.Army and a.Army.war()then L.war=1 end
return L
end
end,
[44]=function(S,ac,M,ae,a,D,by,F)
return function(d,ak,by,L)ac.prisonDays=ak;ac.servedDays=0
d.traits=d.traits or{};d.traits.record=true
ac.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
M.enter(ak)M.kind,M.kills,M.crime,M.co,M.day=by,L.kills,L.charge,L.country,F()M.kill=by=='death'and F()+90+D(60)or nil
M.app,M.beg=nil,nil
ae.push('law_said',{m=L.charge,s=by or S.span(ak),d=ak})
if#ae.q>1 then table.insert(ae.q,1,table.remove(ae.q))end
end
end,
[45]=function(S,b3,b,ac,am,M,a,as,D,cz,d5,x,E,F,I,a_)
return function(d,aF)local L=ac.legalCase
local al=S.law(L.country)
if am.hit((ac.mercy(L)))then
ac.legalCase=nil;am.xp(6)if a.Purse then a.Purse.clear()end
return a_(aF,b('÷Pd OJf')..L.charge..b('G÷räZÍçCÉKQ[ tëàs.'))
end
local q=I(L.prisonDays*al.k*S.soft(L)*(0.75+D(50)/100))local cs=S.capital(L,al)local d2=not d.probation and M.terms==0 and not(d.traits and d.traits.record)if cs and D(100)<=(al.harsh==3 and 60 or 35)*S.soft(L)+((L.kills or 0)>=2 and 20 or 0)then cz(d,b3,'death',L);return a_(aF,b('÷*zViZPdİWL]hî&GĞ•DItëJyqäUó'))end
if al.life and(q>al.top*as or D(100)<=d5(L,al)*S.soft(L))then cz(d,b3,'life',L);return a_(aF,b('ÀzVifKU]CsöUó'))end
q=E(q,al.top*as)if d2 and q<=90 and d.cash<L.fine then
ac.legalCase=nil;d.probation=F()+180
return a_(aF,b('ÀLÄhO:WHŞVÎGÀY~BCÉKQ[F=CyÇ.'))elseif d.cash>=L.fine and q<=21 or L.hasLawyer and q<=120 and a.roll(L.cid,F(),10)<=ac.countryLaw(L.country).courtIndep then
local m=E(d.cash,q<=21 and L.fine or L.fine+q*4)d.cash=d.cash-m;ac.legalCase=nil
return a_(aF,b('÷ ÚO&Z[ OÑ„^f')..a.dollars(m)..'.')end
cz(d,x(1,q),nil,L)a_(aF,b('ÀzVif')..S.span(q)..b(' ö.'))
end
end,
[46]=function(H,S,b,ac,am,M,a,as,a6,D,x,F,I)
return function(b1)local d=a.person
if M.app then return false,b('Ğ–JyŞCOXS.')end
if not M.kind and F()-(M.day or-99)>31 then return false,b('Ğœ[ùëJy*HÁ.')end
local aH=S.appealFee(b1)if d.cash<aH then return false,b('ø ')..a.dollars(aH)..'.'end
return H.tx(function()
d.cash=d.cash-aH;M.app=1
local m=S.appealOdds(b1)if not am.hit(m)then a.err=b('Ğ–Jy XuZGĞ‘BOÊFÜL^.');a.log(b('÷'),a.err);return true end
local al=S.law(M.co)
if M.kind=='death'and al.life then M.kind,M.kill='life',nil;a.err=b('şIjUZAKUÎ söUt.');a.log(b('÷'),a.err)elseif M.kind then a6(I(al.top*as*0.8),b('ÛWR=Z@ÅWHf')..S.span(I(al.top*as*0.8))..'.')
else local q=x(1,I(ac.prisonDays*(0.45+D(30)/100)));a6(q,b('ÛWWéOZWHGúDJÓf')..S.span(q)..'.')end
return true
end)end
end,
[47]=function(H,S,b,ac,am,M,a,as,a6,J,x,F)
return function()if M.beg and F()-M.beg<180 then return false,b('ÀHUôMö OPr~Gı@E+öÿÏf').. 180-(F()-M.beg)..'.'end
return H.tx(function()M.beg=F()if not am.hit(S.begOdds())then a.err=b('úNfûĞ dXUüGĞ‘çC*pC&ÏEN.');return true end
if M.kind=='death'then M.kind,M.kill='life',nil;a.err=b('À^ZV&:PÃEîAKU]CsöUó');a.log(b('÷'),a.err)elseif M.kind=='life'then a6(15*as,b('À^ZV&:PÃEKU]EáJÓI15 N.'))
else a6(x(1,J(ac.prisonDays/2)),b('À^ZV&fáQéWHíéOÿÁPØó'))end
return true
end)end
end,
[48]=function(b3,b,ac,M,ae,a,as,a6,D,x,F,I,a_)
return function(d,aF)if M.kind then ac.prisonDays=b3 end
if M.kill then
if F()>=M.kill-1 and not M.eve and not a.noEvents then M.eve=1;ae.push('law_eve',{})end
if F()>=M.kill and not(ae.q[1]and ae.q[1].k=='law_eve')then
M.kill=nil
if D(100)<=8 then M.kind='life';a_(aF,b('øBONCzÁ ËLFs[qÕ ğfîIXUUGĞ¢LIÑwKU]ó'));return end
d.alive=false;d.health=0;d.deathCause='verdict';ac.prisonDays=0
ac.checkDeathBio()return
end
end
if M.served%90==0 and M.served>0 and D(28)==1 and M.kind~='death'then
if M.kind=='life'then a6(20*as,b('Ğ&DfKU]CjUZAÊùQöÜ~j.'))
elseif(M.kills or 0)>0 then a6(x(1,I(ac.prisonDays*0.8)),b('Ğ&D:WH DJëÇöôDIeó'))else a6(ac.prisonDays<as and 1 or I(ac.prisonDays*0.6),b('Ğ&D:P DOÉO&FHAéOÿö.'))end
if aF then aF.stopReason=a.err end
end
end
end,
[49]=function(S,b,M,a,b9,F)
return function()if not a.jailed()then b9();return end
a.header(b('Ğ–JyqäU'),S.left())local c=a.wrap(b('ÀzVif')..(M.crime or b(''))..'. '..(M.kind=='death'and b('÷L= î.')or M.kind=='life'and b('ÀæU]CsöUó')or S.span(M.total)..'.'),76,444,25,3)+10
local function a0(bn)return function()local au,G=bn();if not au then a.err=G end end end
a.bold(16,c,b('úJVÈzVi'),448,20)local c7=not M.kind and F()-(M.day or-99)>31
c=a.wrap(M.app and b('Ğ–JyŞCOXSFehORCLÔ.')or c7 and b('Ğ–JyÍLÔP*LÄh[ùGú*HÁ.')
or b('úÆKTGĞ£:WHİeCØFîIUöëKU]FKU]CÆH.'),c+28,444,23)+6
if not M.app and not c7 then
a.btn(8,c,464,56,b('úÎhØQã ')..a.dollars(S.appealFee())..' Â· '..S.appealOdds()..'%',a0(function()return S.appeal()end))
a.btn(8,c+62,464,56,b('Ğ—=UMhÂ· ')..a.dollars(S.appealFee(true))..' Â· '..S.appealOdds(true)..'%',a0(function()return S.appeal(true)end));c=c+128
end
a.bold(16,c,b('ÀHÖEKZV&'),448,20)c=a.wrap(b('Ğ‘ÌQ]FOPr~GÀ^Úö XUÎC~FÃ]DFØUÎCdAAyåCX]UW O].'),c+28,444,23)+6
a.btn(8,c,464,56,b('øpÈäUCÂ· ')..S.begOdds()..'%',a0(S.beg));c=c+70
a.bold(16,c,b('ıÓH]CÓyæU'),448,20)local P=S.board()-M.served
c=a.wrap(M.kind=='death'and b('ÀzViÁÎİ îA^pRCN.')or P>0 and b('ş^pPNPdôLÕf')..S.span(P)..'.'or b('ş^pÜXVBdPQ.'),c+28,444,23)+6
if P<=0 then a.btn(8,c,464,56,b('ÀHÖÓH]'),a0(M.parole))end
a.bottom(b9)end
end,
[50]=function(S,b,u,a,n,as,b9,x,E,I)
return function()local a5=n.C(a.hero)local al=S.law(a5)a.header(b('Ğ£YVÎh~'),n.title(n.Countries()[a5]or{})or'')
local c=a.wrap((al.harsh==1 and b('ìuèğG')or al.harsh==2 and b('ìu yÎG')or b('ìuWHÄG'))..(al.death and b('÷L= îIÃfBDØ')..(al.harsh==1 and b('RÌçğôSV')or'')..b('FÕLDEPï')..(al.harsh==3 and b('qOPhîÎG')or'. ')or b('÷L]hîANG'))
..(al.life and b('Ğ•DIKU]G')or b('ÀæU]ENG'))..b('÷j@YWHf')..S.span(al.top*as)..'.',74,444,24)+10
local h=n.S(a.hero)or 1
local bF=(a.Civic.meanWeeklyWage(n.Cities()[h])or 40)
local en={{{'ĞœSTİO'},12},{{'şOBE^^'},270},{{'Ğ“Á'},500},{{'õiÁÎRJÁ'},6*as},{{'Ğ£'},15*as},{{'õÇAÆKD'},2*as},{{'À~K]CS'},300},{{'ıÕLDØ'},2*as},
{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bF*52),'Treasury: taking '..a.money(bF*52)},S.theft(h,bF*52)},{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(bF*5200),'Treasury: taking '..a.money(bF*5200)},S.theft(h,bF*5200)},}for Y,B in ipairs(en)do
a.text(16,c,u(B[1]),270,18);a.bold(290,c,'~ '..S.span(E(al.top*as,x(1,I(B[2]*al.k)))),182,18);a.line(14,c+25,466,c+25);c=c+30
end
a.wrap(b('õeWH@oCÆNñGøÌçESWàÊöGÀz=&FØQFIAØO@UÏWéOÿöGĞ—BO&ù@SEDNfLÕRÌçEN ÏEsHöFÌA&wÉK.'),c+6,444,22)
a.bottom(b9)end
end,
[51]=function(H,S,b,ac,am,a,F)
return function(L,c)local d=a.person
local r,P,aI=S.range(L)a.card(8,c,464,118)a.bold(16,c+8,b('ı: ')..L.charge,444,19)a.text(16,c+36,b('÷: ')..(r>=P and S.span(P)or S.span(r)..' â€“ '..S.span(P))..(P<=30 and b('  Ñ„ ')..a.dollars(L.fine)or''),444,17)
a.text(16,c+60,aI=='death'and b('õæÆL= î')or aI=='life'and b('õæßKU]')or b('ÛèLBÉHM'),444,17)local q=L.dueDay-F()
a.text(16,c+86,L.absent and b('ÓU s]F^RS')or q>0 and b('  ')..q..b(' .')or b('  Á'),444,17)c=c+126
if not L.hasLawyer then
local function c4(b1)return function()
local m=S.fee(L,b1)if d.cash<m then a.err=b('ø ')..a.dollars(m)..'.';return end
H.tx(function()d.cash=d.cash-m;L.hasLawyer=true;L.star=b1 and 1 or nil end)end end
a.btn(8,c,228,58,b('Ğ Â· ')..a.money(S.fee(L)),c4());a.btn(244,c,228,58,b('Ğ˜ÃÎhÂ· ')..a.money(S.fee(L,true)),c4(true))
else a.text(16,c+16,L.star and b('Ğ—=UMhØQÒM*H.')or b('ĞØQÜXVM[İ d+&ö.'),448,18)end
c=c+64
if ac.defend and not L.speech then a.btn(8,c,464,58,b('À~XVÖIj^ã 2ô'),ac.defend);c=c+66 end
local d7,ed=ac.mercy(L);a.text(16,c,b('úö: ')..d7..b('  100 Â· ')..am.why(ed,2),448,15)return c+24
end
end,
[52]=function(a3,dv,b,i,aS,ae,u,a,n,aT,dO,cC,a9,ez)
return function(A)A.e=a.year;dO(A)if A.me>=25 then A.nm=a.person.name;cC(A.c,25);ez(a.person,20,-15);if aS then aS.add(b('ıáHUf')..u(aT[A.k][1])..', '..a9(A.c)..b('GøBMCÊC.'))end end
a.log(b('õST DHT'),i.name(A)..', '..a9(A.c)..b('fXåGĞ¢LIÌI')..u(aT[A.k][3])..'.')dv.news=i.name(A)..': '..a9(A.c);a.layerKey=nil;a3.refresh()if n.S(a.hero)==A.c then ae.push('gw_open',{n=u(aT[A.k][1]),c=A.c})end
end
end,
[53]=function(H,aq,b,ae,u,a,n,aT,aD,D,F,cL,a9)
return function(A)local d=a.person
if n.S(a.hero)~=A.c then a.err=b('÷HíÜeC')..a9(A.c)..'.';return false end
if A.day==F()then a.err=b('÷UBCXOX=.');return false end
if d.energy<30 then a.err=b('øß30Í~HD.');return false end
if not aD.spend(300)then return false end
return H.tx(function()A.day=F();d.energy=d.energy-26;local aP=6+n.Cities()[A.c].class;d.cash=d.cash+aP;A.me=A.me+1;aq.gainCraft(d,4,1)
a.err=b('÷  : +')..a.dollars(aP)..'. '..u(({{'ÛræZADEUùÈğhA~oPïÙfKRWJ Á.'},{'ÀHORpVJWYùCÃEKp.'},{'÷ ÌVPßÓ+&heGúèNÍSÁ.'}})[D(3)])
cL(A,1.5);if D(5)==1 then ae.push('gw_'..({'find','risk','song'})[D(3)],{c=A.c,n=u(aT[A.k][1])})end
return true
end)end
end,
[54]=function(H,U,b,i,a,cC,cL)
return function(h,g)local d=a.person
local cF=a.Politics and a.Politics.mayorCid==h
if#U.list>0 then for Y,A in ipairs(U.list)do if A.c==h and not A.e then a.err=b('Ğ“eŞCDHMGıCSğCDHAO uRCKN.');return false end end end
if not cF and a.Politics and a.Politics.getFame(h)<25 then a.err=b('õdPöFÚBÔ Q:RÆÃ]DI25.');return false end
if d.cash<i.COST then a.err=b('ÀHqLÄP]f')..a.dollars(i.COST)..'.';return false end
return H.tx(function()d.cash=d.cash-i.COST;local A=i.start(h,g,true);A.me=15;cL(A,12);cC(h,8);a.err=b('Ğ§LÁ*oÙGÀLÄhY sZAÄ.');return true end)end
end,
[55]=function(U,b,i,dD,u,a,n,aT,J,E,bB,F,ei,a9)
return function()
local h,d=n.S(a.hero),a.person
if h and n.Cities()[h].ghost then h=nil end
a.header(b('õSğCDHğ'),b('FwáÁ[ëT'))for g,A in ipairs({'dam','light','crane','mast','star','stat','park'})do i.sign(A,42+(g-1)*66,122,ei)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜ÔqDÇ'),b('À')})if i.sel and U.list[i.sel]then
local A=U.list[i.sel]a.bold(16,212,i.name(A),448,22);a.text(16,242,a9(A.c)..(A.e and b('ã Xåw ')..A.e or b('ãRQE ')..A.y),448,18)
a.bar(272,b('Ğ“'),A.e and 100 or E(99,J(A.p/bB(A)*100)),100)local c=a.wrap(b('ıÁ: ')..u(aT[A.k][3])..b('Gõ[ DHTf')..a.Purse.short(i.total(A.c,A.k))..b('. õ  ')..A.me..(A.me>=25 and b('GĞ˜ÍNëMó')or b('  25Fy rJEÆM.')),306,444,26)+10
if not A.e then
a.btn(8,c,464,60,b('úOXÈUã 5ô'),function()i.work(A)end)a.btn(8,c+68,464,60,b('ıÈUÏëDHË'),function()a.Purse.go('great',A)end)end
a.btn(8,c+136,464,60,b('ÀîÈÆT'),function()a.sel,a.center,a.layerKey=A.h,A.h,nil;a.screen='map'end)
a.bottom(function()i.sel=nil end);return
end
if a.filter==1 then
if#U.list==0 then a.wrap(b('ÀéB&w&ÏESÚEÉDHMGĞ PÜ~-BBCLÁ[ DO=FBæß+æÖj^.'),220,444,26)end
local r,P=a.pager(620,#U.list,6)for g=r,P do local A=U.list[#U.list+1-g];local c=208+(g-r)*67
a.card(8,c,464,61,function()i.sel=#U.list+1-g end)a.bold(20,c+7,i.name(A),440,19);a.text(20,c+34,a9(A.c)..' Â· '..(A.e and b(' ')..A.e or b('XVEÆ')..E(99,J(A.p/bB(A)*100))..'%'),440,17)end
elseif not h then a.wrap(b('À+àÈ=EeFBÏEÌIN.'),220,444,26)else
local c=a.wrap(a9(h)..b('GĞ§LAAK àÊNCÄf$600G÷j DHË àÊöÜeqDOÆ~-zGĞ‘DFÌAKÚQ.'),210,444,24)+6
i.c=i.c and i.c.d==F()and i.c.i==h and i.c.n==#U.list and i.c or(function()local aM={};for Y,g in ipairs(dD)do if i.fits(h,g)then aM[#aM+1]=g end end;return{d=F(),i=h,n=#U.list,l=aM}end)()for Y,g in ipairs(i.c.l)do if c<650 then a.btn(8,c,464,44,u(aT[g][1]),function()
a.confirm(u(aT[g][1])..'?',b('Ğ“e ÑwêDf')..u(aT[g][3])..b('Gõ[ DHíDM ')..a.Purse.short(i.total(h,g))..b('G÷Pd BLA')..a.dollars(i.COST)..'.',function()if i.propose(h,g)then i.sel=#U.list end end,b('À'))end);c=c+49 end end
end
a.bottom(a.back)end
end,
[56]=function(b,a,n,D)
return function()local aM,bJ,b0,aK={},nil,nil,0
for g,v in ipairs(n.Cities())do if not v.ghost then aM[#aM+1]=g;aK=aK+v.pop;if not bJ or v.pop>n.Cities()[bJ].pop then bJ=g end;if not b0 or v.pop<n.Cities()[b0].pop then b0=g end end end
local function cJ(g)return n.title(n.Cities()[g])end
local e=D(6)if e==1 then return b('÷jCçCÃEÆTf')..cJ(bJ)..', '..a.num(n.Cities()[bJ].pop)..b(' .')end
if e==2 then return cJ(b0)..b('fÌIÔPÏE')..a.num(n.Cities()[b0].pop)..b('ôSVFAC=öF ÑwyT.')end
if e==3 then local m=n.country(a.hero);local f=0;for Y,g in ipairs(m.ids)do if a.Prison.has(g)then f=f+1 end end;return b('Ğ¢ötPPhDOf')..f..b('GúDJÎCeBXOö ÓÁÎÒê.')end
if e==4 then return b('õEÁ Ñ^èCÔ ')..a.num(aK)..b('ôSVGÛ ~o R.')end
local r=aM[D(#aM)];local v=n.Cities()[r]if e==5 and v.now>0 then return cJ(r)..b('WàM[PXôtf')..a.lower(n.product(v,1))..'.'end
local m=0;for Y in pairs(a.Doom.hits())do m=m+1 end
return m>0 and b('Ğ“eVFLÍçöÍ+ëÊ*jÇf')..m..'.'or b('÷zAViÇ:WjCñÎCzN*ÔPÜNFßÆ+öÿ@U.')
end
end,
[57]=function(H,aq,b,i,z,a,D,J,E)
return function(t,ea)local r,d,bf=z.a[t],a.person,i.fee()if not bf then a.err=b('úöBELBÉáQ[.');return false end
local df=r.p*(1+bf/1000)local k=z.own[t]or{n=0,b=0}local m=E(J(E(ea,d.cash)*100/df),J(800000/r.p)-k.n)
if m<1 then a.err=b('øCQN@CÆ~ïFZADçEjRCäêÔ.');return false end
return H.tx(function()local f=E(d.cash,math.ceil(m*df/100));d.cash=d.cash-f;k.n=k.n+m;k.b=k.b+f;z.own[t]=k
a.err=b('ş: ')..m..b(' .  ')..a.dollars(f)..'.';aq.gainCraft(d,11,D(4)==1 and 1 or 0);return true
end)end
end,
[58]=function(H,b,i,z,a,J,x,I)
return function(t,az)local r,d,k,bf=z.a[t],a.person,z.own[t],i.fee()if not bf or not k or k.n<1 then a.err=b('ÀHÈdRS.');return false end
return H.tx(function()local m=az and x(1,J(k.n*az))or k.n;local ay=J(m*r.p*(1-bf/1000)/100);local bl=I(k.b*m/k.n)d.cash=d.cash+ay;k.n=k.n-m;k.b=k.b-bl;if k.n<1 then z.own[t]=nil end
a.err=b('ÀH×EB')..a.dollars(ay)..(ay>=bl and b(',  ')or b(',  '))..a.dollars(math.abs(ay-bl))..'.';return true
end)end
end,
[59]=function(H,b,i,z,a,I)
return function(l,cg)local A=i.worth(l)if l.illegal then a.err=b('À~KÎhùëRCLÔ.');return false end
if A<5000 then a.err=b('Ğ‘BLÁ@SEX $5000GõCNë')..a.dollars(A)..'.';return false end
local e=z.ipo[l.id]or{s=0,m=60}if e.s+cg>80 then a.err=b('Ğ‘çC80%*HÈS.');return false end
return H.tx(function()local ay=I(A*cg/100*0.92);a.person.cash=a.person.cash+ay;e.s=e.s+cg;z.ipo[l.id]=e
a.err=b('Û OÁ[Gõj ')..a.dollars(ay)..'.'a.log(b('Ğ‘'),l.name..b(':*H×Eùh')..e.s..'%.');if a.Past and e.s==cg then a.Past.add(l.name..b('PEÆ.'),true)end;return true
end)end
end,
[60]=function(b,i,z,a,n,cp,ct,cu,J,F,aY)
return function(t)local r,d,bf,k=z.a[t],a.person,i.fee(),z.own[t]a.header(i.name(r),cp(r))a.bold(16,82,ct(r.p),200,28);a.text(230,90,b(' ù ')..aY(r),230,18)a.box(14,124,452,130);cu(r,20,132,440,114)a.text(16,264,k and(b('Ğ£  ')..k.n..b(' .  ')..a.dollars(J(k.n*r.p/100))..b('FsàUE')..a.dollars(k.b))or b('Ğ£PdÒğRN'),448,18)
a.text(16,290,bf and b('ş^pèLB')..bf/10 ..'%'or b('Ğ‘BÍçÜeêGúöBÉiVQ.'),448,17)local c=318
if r.k=='co'then c=a.wrap(i.seen(r),c,444,24,3)+6
a.btn(8,406,228,50,b('ÀÓXNIs~ã 2ô'),function()i.look(t)end)if r.x and r.r==0 and r.s and F()-r.s<=120 then a.btn(244,406,228,50,b('Ğ dîÈN'),function()i.expose(t)end)else a.btn(244,406,228,50,b('Ğ“CÑwÆT'),function()local f=n.cityHex(r.c);a.center,a.sel,a.layerKey=f,f,nil;a.screen='map'end)end
end
for g,G in ipairs({25,100,500})do a.btn(8+(g-1)*156,470,152,54,b('ø ')..a.dollars(G),function()i.buy(t,G)end)end
a.btn(8,530,464,50,b('şÖÆÁf')..a.dollars(d.cash),function()a.confirm(b('õæÖÁ?'),b('Ğ•DIAQÖBZÁÍNRtFKíÉäêMó'),function()i.buy(t,d.cash)end,b('ş'))end)
if k then a.btn(8,590,228,54,b('ÀHÈKVo'),function()i.sell(t,0.5)end);a.btn(244,590,228,54,b('ÀHÈÁ'),function()i.sell(t)end)end
a.bottom(function()z.i=nil end)end
end,
[61]=function(b,i,z,a,cp,ct,cu,dV,d_,J,F,aY,I)
return function()d_()if z.i and z.a[z.i]then return dV(z.i)end
a.header(b('Ğ‘'),b('ùFsFJö'))local ah=0;for t,k in pairs(z.own)do if z.a[t]then ah=ah+J(k.n*z.a[t].p/100)end end
a.bold(16,80,b('õAADÇ ')..a.dollars(ah),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local r,P=a.pager(628,#a.Biz.firms,3);local c=204
if#a.Biz.firms==0 then a.wrap(b('şÚBPdÍN s~ ZAoFDIÏEæßäÈöGıUAOFQEzö*zÁ[@SM[FBçCKVo XÈd]fYÇ.'),220,444,26)end
for g=r,P do local l=a.Biz.firms[g];local e=z.ipo[l.id]a.card(8,c,464,130);a.bold(20,c+8,l.name,440,19)a.text(20,c+36,b('ıSEDM ')..a.dollars(i.worth(l))..(e and b(' Â·  ù ')..e.s..b('%ãRDHUC')..e.m or''),440,17)
for N,p in ipairs({10,25,40})do a.btn(16+(N-1)*112,c+70,106,50,p..'%',function()a.confirm(b('ÀHÈùf')..p..'%?',b('õ ')..a.dollars(I(i.worth(l)*p/100*0.92))..b('GĞ­BDIzANŞ~Öö TöR+Sö.'),function()i.issue(l,p)end,b('õ'))end)end
if e then a.btn(352,c+70,112,50,b('õ'),function()a.confirm(b('ÛËÖù?'),a.dollars(I(i.worth(l)*e.s/100*1.1))..'.',function()i.buyback(l)end,b('õ'))end)end
c=c+138 end
a.bottom(a.back);return
end
local W={}for t,r in ipairs(z.a)do if a.filter==1 or z.own[t]then W[#W+1]=t end end
if#W==0 then a.wrap(b('Ğ‘ríNG÷jCKÎfÓêDUÎhsÁ.'),220,444,26)end
local r,P=a.pager(628,#W,6)
for g=r,P do local t=W[g];local e=z.a[t];local c=200+(g-r)*66
a.card(8,c,464,61,function()z.i=t end)a.bold(18,c+7,i.name(e),250,18);a.text(18,c+34,z.own[t]and b('  ')..z.own[t].n..' Â· '..a.dollars(J(z.own[t].n*e.p/100))or cp(e),262,15)
cu(e,286,c+10,76,40);a.bold(374,c+8,ct(e.p),94,17);a.text(374,c+34,aY(e),90,16)end
if z.news and F()-z.news.d<14 then a.text(16,602,z.news.s,448,16)end
a.bottom(a.back)end
end,
[62]=function(ds,a3,b,i,cm,O,a,n,T,bK,E,ey)
return function(h,k,C,m)local v,o,e=n.Cities()[h],nil,k.q or 8
m=m or bK(k.g);o=a3.econState(v).id
local ba,dp,ao=78,2,nil
local function Q(q,eo,dX)ba=ba+q;if-q>dp then dp,ao=-q,b(eo,dX)end end
Q(i.level(k,C)[3],'Ñ†ĞµĞ½Ğ° Ğ¾Ñ‚Ğ¿ÑƒĞ³Ğ¸Ğ²Ğ°ĞµÑ‚','the price scares people')if e>=8 then Q(E(8,(e-7)*3))else Q((e-8)*6,'Ğ·Ğ´Ğ°Ğ½Ğ¸Ğµ Ğ²ĞµÑ‚ÑˆĞ°ĞµÑ‚','the building is run down')end
if o=='boom'then Q(C==1 and 5 or 9)elseif o=='decline'then Q(({-6,-15,-24,-12,-19,-14,-22})[C],'Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ ÑĞ¿Ğ°Ğ´','the town is in decline')end
local de=ey(h,C)-(v.class or 1)*ds[C]if de>0 then Q(-E(45,de*(C==1 and 2 or 5)),'ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½Ğµ Ğ½ÑƒĞ¶Ğ½Ğ¾','more than the town needs')end
local t=i.where(h,k);local bY=t and O.address(h,t)or 1
if C==1 then Q(6)elseif C~=6 then Q(bY>=1.2 and 4 or bY>1 and 0 or-9,'Ğ¼ĞµÑÑ‚Ğ¾ Ğ³Ğ»ÑƒÑ…Ğ¾Ğµ','an out-of-the-way place')end
if C==7 then Q(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'Ğ½Ğµ ÑĞµĞ·Ğ¾Ğ½','out of season')end
if(m[6]or 0)>0 and(C==1 or C==7)then Q(-14,'Ğ²Ğ½Ğ¸Ğ·Ñƒ Ğ³Ñ€ĞµĞ¼ÑÑ‚ ÑÑ‚Ğ°Ğ½ĞºĞ¸','machines rattle below')end
if k.add then Q(-8,'Ğ½Ğ°Ğ²ĞµÑ€Ñ…Ñƒ ÑÑ‚Ñ€Ğ¾Ğ¹ĞºĞ°','building work above')end
if C~=1 and not k.mg and k.k~='home'and(i.needsMan(k)or n.S(a.hero)~=h)then Q(-24,'Ğ½ĞµĞºĞ¾Ğ¼Ñƒ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ°','nobody runs the place')end
if k.mg then Q(cm[k.mg.t][3])end
return T(ba,5,100),ao
end
end,
[63]=function(b,dB,i,a,T,bK,J,x,E,I)
return function(h,k,d)local m,K,aK,ah=bK(k.g),k.z or{},0,0
for C=1,7 do
if m[C]then
local ba,bh=i.fill(h,k,C,m),K[C]or(k.z and 10)or k.oc or 70
local q=ba-bh
K[C]=T(bh+(q>0 and E(q,x(2,J(q/6)))or x(q,-x(2,J(-q/5)))),0,100)aK=aK+m[C];ah=ah+K[C]*m[C]else K[C]=nil end
end
k.z=K;k.oc=aK>0 and I(ah/aK)or 0
if a.Scene.dice(40)==1 then k.q=x(1,(k.q or 8)-1);if k.q==4 then a.log(b('ı'),i.name(k)..b('fÁİåFZùPiQGøU tu.'))end end
local G=k.mg
if not G then return end
if G.t>=2 and(k.q or 8)<=7 then local f=i.fixCost(h,k);if d.cash>=f*2 then d.cash=d.cash-f;k.q=10;a.log(b('ı'),i.name(k)..b('fOöÿhKoZİåqpJWÁF')..a.dollars(f)..'.')end end
if G.t==1 and a.Scene.dice(45)==1 then local f=x(5,I(x(0,i.income(h,k))*2));d.cash=d.cash-E(x(0,d.cash),f);a.log(b('ı'),i.name(k)..b(':P TCÉQN ')..a.dollars(f)..b('G÷eÜViMFw.'))end
if G.t==3 and J((a.elapsed or 0)/7)%4==0 then
k.pr=k.pr or{}for C=1,7 do if m[C]then
local bu,aI=0,-1
for g=-1,1 do k.pr[C]=g;local X=dB[g][2]*i.fill(h,k,C,m);if X>aI then bu,aI=g,X end end
k.pr[C]=bu
end end
end
end
end,
[64]=function(H,b,i,cn,O,a,I)
return function(h,t,l,g,C,aK)local R,k=i.grid(h,t)if not R or not R[l]then return false end
if not i.fit(h,C)then a.err=b('ı ÑÚEeWÙ^èJ.');return false end
if C==6 and l>1 then a.err=b('÷×ADÇÒçEÆL^ Ñó');return false end
local m,cG=0,0
for e,B in ipairs(R)do for N,j in ipairs(B)do local c5=e==l and(aK or N==g);if c5 and math.abs(j)~=C then m=m+1 end;if j==cn and not c5 then cG=cG+1 end end end
if m==0 then return false end
if k.k=='home'and cG==0 then a.err=b('úïİ^Q áC:PÒÔ Áó');return false end
local aH=m*i.fitCost(h,C,k)if a.person.cash<aH then a.err=b('ø ')..a.dollars(aH)..'.';return false end
return H.tx(function()a.person.cash=a.person.cash-aH
for N=1,3 do if aK or N==g then if math.abs(R[l][N])~=C then R[l][N]=-C end end end
k.c=(k.c or 0)+I(aH/2);O.touch();return true
end)end
end,
[65]=function(cn,a,cP)
return function(j,c,A,y,C,eB)a.box(j,c,A,y)local r=math.abs(C)if C<0 then for e=1,5 do a.line(j+e*22,c+y,j+e*22+18,c)end;a.cut(j+6,c+y/2-13,A-12,26)elseif r==1 or r==7 or r==cn then for e=0,2 do a.box(j+16+e*42,c+6,22,15);a.line(j+27+e*42,c+6,j+27+e*42,c+21)end
elseif r==5 then a.box(j+8,c+5,A-16,16);for e=1,7 do a.line(j+8+e*16,c+5,j+8+e*16,c+21)end
elseif r==6 then for e=0,3 do a.line(j+10+e*32,c+21,j+10+e*32,c+6);a.line(j+10+e*32,c+6,j+42+e*32,c+21)end
elseif r<8 then for e=0,7 do if e%2==0 then a.ink(j+8+e*16,c+5,16,8)else a.box(j+8+e*16,c+5,17,8)end end;a.line(j+8,c+21,j+A-8,c+21)end
a.text(j+3,c+y-25,cP(r),A-6,16,true)end
end,
[66]=function(b,i,u,dI,a,n,dS,J,E)
return function()local h,t=i.at and i.at[1],i.at and i.at[2]local R,k=nil,nil
if h then R,k=i.grid(h,t)end
if not R then a.screen='town';return end
i.f=E(i.f or 1,#R)a.header(k.k=='home'and b('÷Ø@^*EÑj')or k.k=='rent'and b('ı~Î@^')or i.name(k),n.title(n.Cities()[h])..b('ã B+Sö ')..a.dollars(i.income(h,k)))
local y=58;local aI=96+(5-#R)*y/2
a.ink(16,aI-8,448,5)for l=#R,1,-1 do local c=aI+(#R-l)*y
for g=1,3 do local j=20+(g-1)*147
dS(j,c,146,y,R[l][g],l==1)if i.f==l and(i.all or i.k==g)then a.box(j+2,c+2,142,y-4);a.box(j+3,c+3,140,y-6)end
a.hit(j,c,146,y,function()if i.f==l and i.k==g then i.all=not i.all end;i.f,i.k=l,g end,b('Ğ­ ')..l)
end
end
a.ink(6,aI+#R*y,468,4)a.text(16,398,(i.all and b('Ğ­ ')..i.f or b('Ğ­ ')..i.f..b('F^QB')..i.k)..b('GÀVi]C=Q:PÌIÑ ZA^Q.'),448,16)for C=1,8 do local j,c=8+(C-1)%2*236,424+J((C-1)/2)*50
a.btn(j,c,228,45,u(dI[C][1])..' Â· '..a.dollars(i.fitCost(h,C,k)*(i.all and 3 or 1)),function()i.set(h,t,i.f,i.k,C,i.all)end)end
local r=k.add
a.btn(8,628,228,50,r and r.ct and b('÷ Ñ: ')..r.w..b(' ')or r and b('Ğ­:  ö')or#R>=i.maxFloors(h)and b('ÛCÉOö')or b('Ğ­ã éYE')..a.dollars(i.floorCost(h,R,k)),function()i.addFloor(h,t)end)
a.btn(244,628,228,50,b('ı~qZù'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[67]=function(H,a3,b,i,u,O,a,n,bK,x,E,I,cP)
return function()local h,t=i.at and i.at[1],i.at and i.at[2]local R,k=nil,nil
if h then R,k=i.grid(h,t)end
if not R then a.screen='town';return end
local v,m,e=n.Cities()[h],bK(R),k.q or 8
local d3,aP=i.keep(h,k,m)a.header(i.name(k),b(' ö ')..a.dollars(i.income(h,k))..b('FO~ŞCÄU'))local c,cB=70,0;for C=1,7 do if m[C]then cB=cB+1 end end
local cO=cB<=5
for C=1,7 do if m[C]then
local bh,db=i.busy(k,C),i.level(k,C)local ba,ao=i.fill(h,k,C,m)local y,dZ=cO and 78 or 56,i.figure(C,m[C],bh)local bV=ba>bh+1 and b('Á')or ba<bh-1 and b('')or nil
ao=ao and ba<80 and ao or nil
a.card(8,c,464,y)a.bold(18,c+4,cP(C)..' Â· '..a.dollars(I(i.take1(h,k,C,db[2]*bh/100,m))),318,18)
a.text(18,c+29,b(' ')..bh..'% Â· '..dZ..(not cO and ao and' Â· '..ao or''),318,16)if cO then a.text(18,c+51,(bV and(bV..(ao and', 'or''))or'')..(ao or not bV and b('Á ')or''),318,16)end
a.btn(342,c+5,124,46,b('ù ')..u(db[1]),function()H.tx(function()
local g=k.pr and k.pr[C]or k.rl or 0;k.pr=k.pr or{};if k.rl then for j=1,7 do k.pr[j]=k.pr[j]or k.rl end;k.rl=nil end
k.pr[C]=g==1 and-1 or g+1;return true end)end)c=c+y+4
end end
if c==70 then c=a.wrap(b('ÀéBC^Q*DGĞ MFwÌINFÆtCÑ.'),80,444,24)+8 end
local bY,o=I((O.address(h,t)-1)*100),a3.econState(v).id
c=a.wrap(b('Ğ¢TFi&FJÚf')..a.dollars(d3)..(aP>0 and b(', öÿ: ')..a.dollars(aP)or'')..b('GÀQMCABDC^QG')..(bY>0 and b('Ğ¦ Á +')..bY..'%'or b('ĞœÃEÆéOo'))..b('FÜeC')..(o=='boom'and b('ÑŠÁ')or o=='decline'and b('')or b('yÎCtU'))..'.',c+2,448,20,3)+6
c=E(x(c,500),566)local G=k.mg
a.btn(8,c,228,52,G and G.n or i.needsMan(k)and b('ø öÿ')or b('ø×ÇIOöÿÏ'),function()a.screen='letsman'end)a.btn(244,c,228,52,b('Ğ— ')..e..'/10'..(e<10 and b(' Â·  ')..a.dollars(i.fixCost(h,k))or''),function()i.fix(h,t)end)
if k.k~='home'then
local X=i.value(h,t)a.text(16,c+58,b('õ ')..a.dollars(k.c or 0)..b('GÀY]CACeCDÚ.'),448,16)if not k.add and c+80+46<=694 then a.btn(8,c+80,464,46,b('ÀHÈÂ· ')..a.dollars(X),function()O.askSell(h,t)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[68]=function(b,i,cm,u,a)
return function()local h,t=i.at and i.at[1],i.at and i.at[2]local R,k=nil,nil
if h then R,k=i.grid(h,t)end
if not R then a.screen='town';return end
a.header(b('Ğ£öÿ'),i.name(k))local c=a.wrap(b('Ğ‘çCÁÒiVİ^Q ~^RCKÔFBÚBdRNPÜeFA~]GĞ–ZÁWON[Wj.'),74,444,23)+8
for v,q in ipairs(cm)do
a.card(8,c,464,122)a.bold(18,c+6,i.man(h,t,v),310,20)a.text(18,c+33,u(q[1])..' Â· '..a.dollars(i.manPay(h,v))..b('PR+Sö'),310,17)a.wrap(u(q[4]),c+60,440,21,2)if k.mg and k.mg.t==v then a.text(340,c+16,b(''),124,18,true)
else a.btn(340,c+6,124,46,b('ø'),function()i.hire(h,t,v);a.screen='lets'end)end
c=c+128
end
if k.mg then a.btn(8,c+4,464,54,b('Ğ£'),function()i.hire(h,t,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[69]=function(dA,b,dC,i,u,O,a)
return function()local h,t=i.at and i.at[1],i.at and i.at[2]local k=h and O.own[h]and O.own[h][t]if not k or k.k~='lot'then a.screen='town';return end
a.header(b('Ğ§wKDHM'),b('K^PÁèæßLÃHÖEÑj'))for e,q in ipairs(dC)do local cZ=q[1]:sub(1,2)~='g:'or i.fit(h,dA[q[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,u(q[2])..(cZ and b('ã éYE')..a.dollars(a.Works.usual(h,a.Works.plan(h,t,'build',q[1],'me')))or b('ãÜeèJ')),function()
if not cZ then a.err=b('ı ÑÚEeWÙ^èJ.');return end
local au,G=O.canBuild(h,t,q[1]);if au then a.Works.tender(a.Works.plan(h,t,'build',q[1],'me'))else a.err=G end end)end
a.btn(8,562,464,54,b('ì~ ZAàT:WØÁ@SEÌ'),function()i.want={h,t};a.open('business',2)end)
a.wrap(b('ì~ ODÁ ùjAÆÓ+&ŞDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[70]=function(a3,O,dN,J,F,dh)
return function(h)local Z,bE,av={},{},O.plan(h)for g,y in ipairs(dN(h))do
local p=dh(h*7+y.tp,953+J(F()/28),av.n)for N=0,av.n-1 do local t=(p+N*5-1)%av.n+1;if not bE[t]and av[t].t=='house'and not(O.own[h]or{})[t]then bE[t]=y;y.at=t;break end end
end
for t=1,av.n do local k=av[t];if k.t=='obj'and a3.private(k.k)and dh(h*19+t,954+J(F()/56),5)==1 then bE[t]=true;Z[#Z+1]=t end end
return bE,Z
end
end,
[71]=function(i,O,a,n,x,I)
return function(e)local k,h,t=e.o,e.cid,e.i
local y=i.notice(h)[t]if type(y)=='table'then return y.price end
if k.t=='obj'then return a.Power.buyPrice(h,t)end
local m=O.landPrice(h,t)
if m then return x(10,I(m*(k.t=='house'and 1.6 or 1)))end
local bz=a.Items.homePrice(n.Cities()[h])or 400
return x(10,I(O.land(h,t)+bz*(k.t=='bank'and 3 or k.t=='club'and 1.6 or k.t=='church'and 1.4 or k.t=='own'and(k.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[72]=function(H,b,i,a,aD,dM,bR,bq,a7)
return function(e,m)if a7(e)then return false end
if a.person.cash<m then a.err=b('Ğ£PdRNÒğ@UÏ.');return false end
if not aD.spend(20)then return false end
return H.tx(function()local bB=i.least(e);local B=m/bB
if B>=1 then
dM(e,m);a.Odds.xp(8);i.line=B>=1.6 and b('Ğ íäïdIOFtP@ÚViZGû÷ÚdUG÷Ï~G÷düGşN[FæßEó')
or e.town and b('û÷VNRCN*HGĞ¯qÃIVNüGÀHêÁ B')..a.dollars(m)..'.'or b('ıYCY&FGûĞ›]GÀHj B')..a.dollars(m)..b('Â».')
return true
end
e.deal.t=(e.deal.t or 0)+1;bR(e)local cd=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if B<0.4 then cd=cd-1;e.deal.t=e.deal.t+1 end
i.line=B<0.4 and b('Ğ“HğWGûĞ—BÑw*HjPj ÅË X@ñGúïü.')or B<0.75 and b('ûĞœJGÛÒiNÌIZAeÊNÌ?ü')or b('Ğ íKïdI*Lqá×VZdGûÀGĞ•ÿÁRt]ü.')
if cd<=0 then e.deal.t=0;bq(e,10);i.line=i.line..b(' Ğ Vi éuUë[I.')else i.line=i.line..b(' Ğœæß=ÈÿÁ Of')..cd..'.'end
return true
end)end
end,
[73]=function(H,b,i,a,aD,D,bR,E,F,bq,a7)
return function(e)if a7(e)then return false end
if e.deal.day==F()then a.err=b('÷Ï~ŞCVzJGìO.');return false end
if(e.deal.m or 0)>=45 then a.err=b('Ğ£DÈçCËêGøVMC.');return false end
if not aD.spend(60)then return false end
return H.tx(function()e.deal.day=F();bR(e)if a.Odds.hit(i.coaxOdds(e))then e.deal.m=E(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);i.line=e.town and b('ûĞ“eqOBïU oFXihNÁ@iüGĞ¢LIÆùUrXÇèó')or b('ûĞ—=NFBÉ~^ÒÔqOBSüGĞ¢LIÚdM[qÆUCU.')
else i.line=({b('ûşOEViMGĞ¯*EFT@eNü.'),b('ûĞ—ÌI+ŞLFXù HZ[FB y+öGøNü.'),b('ûÀHDMGĞ¯İ Ñ DUj*zÄÍçFtİ öü.'),b('ûĞœÉ=EKVNVQ[WèjüGĞœjBîJBN.')})[e.tm];if D(4)==1 then bq(e,5)end end
return true
end)end
end,
[74]=function(H,b,i,bI,a,aD,cb,cw,bR,E,bq,a7)
return function(e,bp)local aQ=a.Street.get()if a7(e)then return false end
if bp==2 and#aQ.gang==0 then a.err=b('ÀÓÈÚf×ŞPdRN.');return false end
if(e.deal.f or 0)>=bp then a.err=b('Ğ—ÌIdŞCÇ[GøVMC.');return false end
if not aD.spend(60)then return false end
return H.tx(function()cw(e,bp*6+(e.town and 10 or 0));bI.bond(e,-40)
if a.Odds.hit((i.pressOdds(e,bp)))then e.deal.a=nil;e.deal.f=bp;bR(e);a.Odds.xp(5);aQ.rep=E(100,aQ.rep+1);a.Politics.addFame(e.cid,-2)i.line=bp==2 and b('Ğ£HëåùCòùNqğGûĞ¯PÁr&öGøVMCÊ ùUü.')or b('Ğ“NWàòYFÅAHJGûĞ¥eGøVMCÊ ùUü.')
else bq(e,30);local ca=cb(e,b('Ğ£HqÄÚQSDØ'),60,12+bp*6,26+(e.town and 15 or 0))i.line=a.Odds.fame(e.cid)>=25 and b('ûÛ? ıBdP[ŞÙùB=NFÄİW&NCİåGĞ˜MC^ü.')or e.tm==2 and b('÷EDUWAÅÁqKäZAKiÖHó')or b('ûõuüGıñIsådFBhÿÁïÒSÑ„u.')
if ca then i.line=i.line..b(' Ğ‘ .')end end
return true
end)end
end,
[75]=function(H,b5,b,i,z,a,aD,T,cb,D,cw,x,E,F,bq,a7)
return function(e,aG)local aQ,d=a.Street.get(),a.person
if(e.gone or 0)>0 then return a7(e)and false end
if d.energy<30 then a.err=b('øNWZëCS.');return false end
if not aD.spend(180)then return false end
return H.tx(function()d.energy=d.energy-26;cw(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then d.health=x(4,d.health-30);i.line=b('õ@^CÉJGÛŞALÕ é]FAÉLÕ Xåó');bq(e,60);cb(e,b('À'),120,50,45);return true end
aQ.kills=aQ.kills+1;aQ.rep=E(100,aQ.rep+8);aQ.ghost=F()+8+D(20)d.stress=T(d.stress+35,0,100);d.mood=T((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;i.bury(e.name)for g=#b5.contacts,1,-1 do if b5.contacts[g].name==e.name and b5.contacts[g].cid==e.cid then table.remove(b5.contacts,g)end end
local ca=cb(e,b('Ğ£'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,ca and-35 or-8)if aG=='j'then local N=z.j[e.cid]or{};z.j[e.cid]={g=(N.g or 0)+1,r=-30,v=F()+7}elseif e.town then a.Power.unseat(e.cid);z.v[e.cid]=F()+7;for g in pairs(z.o)do if g:find('^'..e.cid..':t')or g==e.key then z.o[g]=nil end end
else z.o[e.key]={g=(e.s.g or 0)+1,v=F()+7}end
if a.Past then a.Past.add(e.name..b(':WLFEXeP =NCçC.'),true)end
a.log(b('Ğ“'),b('÷LIÜef')..e.name..'.')
i.line=(aG=='j'and b('Ğ“NBÄB*DhYuGĞ§LÕR+Sö*z+N@ÅhJDFAuôMJ.')or e.town and b('Ğ¤à*pDZFiÃ JèGĞ§LÕR+SöP OCNRVhÑ.')or b('øBKe=ÍPÌIÊJGĞ§LÕR+Sö*z+NRd+&FuPdRC=NGÀT.'))..(ca and b(' õdPSGĞ‘NW.')or'')
return true
end)end
end,
[76]=function(H,b,i,z,O,a)
return function(e,cf)local d,m,h=a.person,i.price(e),e.cid
if d.cash<m then a.err=b('ø  ')..a.dollars(m-d.cash)..'.';return false end
return H.tx(function()local au
if cf then au=a.Biz.acquireExisting(h,e.o.k,e.o.u,m)else d.cash=d.cash-m;au=a.Power.take(h,e.i,m)end
if not au then return false end
if e.town then local Y,ci=a.Politics.ensureCityGov(h);a.Politics.treasury[h]=(ci or 0)+m;if e.o.t~='free'and e.o.t~='own'and not O.LAND[e.o.t]then a.Politics.addFame(h,-6)end end
z.o[e.dealKey]=nil;a.Town.touch();O.settle(h)
a.log(b('À'),e.name..b(':*H×Ej B')..a.dollars(m)..'.');a.screen='town';return true
end)end
end,
[77]=function(dx,b,i,bI,u,O,a,cr,cv,J,bN,bP,cA,x,E,a7)
return function()local e=cv();if not e then return end
local aG=O.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aG,e.role)a.wrap(i.line or(e.town and b('şoNèÑBDFÆDYCW*ÁGøVhÑPDMP@Y]DILÕ@f')or b('÷AsåFÆñAUéGød+&*z+NôLÕ@f'))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b('õLÔ[İ*×'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bN(e,e.role..' Â· '..aG,e.town and b('ûĞ£Dé? Ğ£ÜeBÁèæßKäMGõÙØFpUßZAİuñ^ü.')or u(dx[e.tm]))
local cU,bd=i.ad(e),e.deal.a
a.bold(16,340,bd and b('ıÚViZp:*HêÁPj B')..a.dollars(bd)or cU and b('ÀHêÁ[*EyÑŠUöf')..a.dollars(i.price(e))or e.deal.f and b('ø×qÁP ùU')or(e.deal.m or 0)>0 and b('Ğ“XVWÈEùU')or b('úÑŠURCêJFßäÖæ]'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(':  ')..i.coaxOdds(e)..b('  100,  ')..i.pressOdds(e,1),448,16)local cf=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local W={}local function Q(r,P,bn)W[#W+1]={b(r,P),bn}end
if bd or cU then
if cf then Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()i.buy(e,cf)end);Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()i.buy(e)end)else Q('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()i.buy(e)end)end
end
if not bd then Q('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()i.sum,i.line=i.sum or x(5,J(E(a.person.cash,(a.Odds.guess(i.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bd then Q('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()i.coax(e)end)end
Q('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()bI.openTalk(e)end)if e.town and not bd then Q('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not a7(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bd and#W<7 then Q('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()i.press(e,1)end)end
if not bd and#W<7 then Q('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()i.press(e,2)end)end
a.wrap(bP(e),362,444,17,1)W[#W+1]={b('Ğ£...'),cA(e)}
cr(W)a.bottom(function()a.screen='town'end)end
end,
[78]=function(b,i,O,a,T,cv,J,bN,bP,x)
return function()local e=cv();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local d=a.person
bN(e,b('À: ')..O.nameOf(e.cid,e.i),b('÷çEÄÜXV sQÖBÑwÃ? ÷Ù^èJUTWByMFKCÁ XîV OVi suM[.'))
a.wrap(bP(e),332,444,22,2)i.sum=T(i.sum or 50,1,x(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(i.sum),448,30,true)local g=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for N=0,2 do local m=g*10^N//1
m=J(m)a.btn(8+N*156,452,152,56,'+'..m,function()i.sum=i.sum+m end)
a.btn(8+N*156,512,152,56,'-'..m,function()i.sum=x(1,i.sum-m)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b('À+æÖ')..a.dollars(i.sum)..b(' BÑwÃ'),function()if i.bid(e,i.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[79]=function(b,i,u,O,a,n)
return function()local h=n.S(a.hero);local v=h and n.Cities()[h]if not v or v.ghost then a.screen='map';return end
a.header(b('úÑŠ'),n.title(v)..b('ãëàÉwCj'))
local W,av={},O.plan(h)local bE,dQ=i.notice(h)for t,y in pairs(bE)do if y~=true then W[#W+1]={t,u(y.h[1]),a.dollars(y.price)}end end
for Y,t in ipairs(dQ)do local e=i.of(h,t);W[#W+1]={t,O.nameOf(h,t),e and a.dollars(i.price(e))or''}end
for t=1,av.n do if av[t].t=='free'then local e=i.of(h,t);W[#W+1]={t,b('Ğ£Dér DHË'),a.dollars(e and i.price(e)or O.landPrice(h,t)or 0)}end end
table.sort(W,function(r,P)return r[1]<P[1]end)if#W==0 then a.wrap(b('÷Ï~Rw&ÏEÉäêÁGÀÚViMC jAÆàÉeê.'),90,444,26)end
local r,P=a.pager(628,#W,9)for g=r,P do local o=W[g];local c=76+(g-r)*60
a.card(8,c,464,55,function()O.show(h,o[1])end);a.bold(20,c+7,o[2],330,18);a.text(20,c+31,b(' ')..a.Ward.name(h,a.Ward.of(o[1])),300,15);a.bold(356,c+16,o[3],106,19)end
a.bottom(a.back)end
end,
[80]=function(dt,b,dF,z,u,a,n,T,D,E,F)
return function(h,N,bM)local d=a.person
local p=u((bM and dF or dt)[D(4)]):gsub('{n}',d.name)a.Politics.addFame(h,bM and 4 or-4)if not bM then
if a.Politics.mayorCid==h then a.Politics.changeApproval(h,-3)end
if a.Street.get().rep>=20 then local y=a.Street.get().heat;local aM=n.Cities()[h].country;y[aM]=E(100,(y[aM]or 0)+8)end
end
for Y,y in ipairs(a.Serv.list())do if y.c==h then y.r=T(y.r+(bM and 4 or-4),5,100)end end
a.log(b('Ğ“'),p..(bM and b('. Ğ˜ +4.')or b('GĞ˜Ã]DI-4.')))z.last={d=F(),s=p}return p
end
end,
[81]=function(H,b,i,z,bI,a,n,aD,cq,cr,D,bN,cA,x,E,F)
return function()
local h,d=n.S(a.hero),a.person;local e=h and i.reporter(h)if not e then a.screen=h and'place'or'map';return end
local N=e.j
local function eq()z.j[h]=N end
bN(e,b('JDÜehN'),N.r>=25 and b('ûĞFHhhÅzğ! Ğ§hiFVáAæü.')or N.r<=-25 and b('ûÛ? ÷jAzÙ? À~æMFPÍéXü.')or b('û÷MÌIÆDËÜNGøNFÆLööü.'))
a.text(16,364,(N.hush or 0)>F()and b('ĞœYMqEdRCN.')or(N.paid or 0)>F()and b('şU:*N eó')or N.r>=25 and b('ÀN EdWÒ^.')or N.r<=-25 and b('şNrPd.')or b('ÀpQzÊN[.'),448,18)
a.text(16,390,b('÷QèUN Ã]DF~qoLÌrÙù.'),448,15)local function V(cH,bn)return function()if N.day==F()then a.err=b('øBÏ~ OVe QM.');return end;if aD.spend(cH)then H.tx(function()N.day=F();bn();eq();return true end)end end end
local aP=25+n.Cities()[h].class*20
cr({{b('ÛÖöã 1ô'),V(60,function()local m=5+D(5);N.r=E(100,N.r+m);i.line=b('Ğ“ViZAEsÇGĞ dDJpIKAÅ.')end)},
{b('ÀÚViM'),function()bI.openTalk(e)end},{b('ıÈoLö'),function()if F()-(N.int or-99)<30 then a.err=b('Ğ˜Lö@ö OPè[ù.');return end;V(90,function()N.int=F();i.line=b('ìBÄNf')..cq(h,N,N.r>-25)end)()end},
{b('À~ËÖÂ· ')..a.dollars(aP),function()if d.cash<aP then a.err=b('øCQN@UÏ.');return end;V(60,function()if e.honest then N.r=x(-100,N.r-35);i.line=b('şuñWÑ„XÚOÑ„HòAñïÙG')..cq(h,N,false)else d.cash=d.cash-aP;N.paid=F()+120;N.r=x(N.r,20);i.line=b('şuñ ÁP ÿW Å[GĞ¯ÿ så[Wj.')end end)()end},
{b('Ğ—'),V(60,function()if a.Odds.hit((a.Odds.scare(h,20+(e.tm==4 and 30 or 0))))then N.hush=F()+180;N.r=E(N.r,-20);i.line=b('şYuíK~BN EK~ó')else N.r=x(-100,N.r-40);i.line=b('Ğ£HRQJG÷ PPhÑ„jZF=H]G')..cq(h,N,false)end end)},
{b('Ğ£...'),function()z.j[h]=N;cA(e,'j')()end}})a.bottom(a.back)end
end,
[82]=function(af,cS,O,n,T,x,dd,E,I)
return function(h,q)local av=O.plan(h)local G=dd[h..':'..q]if G and G.plan==av then return G end
G={plan=av,houses=0,works=0,land=0,police=false,smoke=0,green=0}dd[h..':'..q]=G
local ah,m,ce=0,0,0
for t=(q-1)*cS+1,E(av.n,q*cS)do
local k=av[t]local e=k.t=='own'and k.o
local g=k.t=='obj'and k.open and k.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or k.t
if k.t=='house'then G.houses=G.houses+1;ah=ah+(k.c or 5);m=m+1
elseif k.t=='obj'then G.works=G.works+1;ah=ah+(k.open and O.grade(h,k.k,k.u)or 2);m=m+1
elseif k.t=='ruin'then ce=ce+1;G.land=G.land+1;ah=ah+1.5;m=m+0.5
elseif k.t=='free'or k.t=='wood'or k.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then G.land=G.land+1
else G.works=G.works+1 end
if g==4 then G.police=true elseif g==13 or g==15 or g==18 then G.smoke=G.smoke+1 elseif g=='park'or g=='sq'or g==12 or g==9 then G.green=G.green+1 end
if e and e.k=='shop'then G.smoke=G.smoke+1 end
end
G.cond=T(I(ah/x(1,m)),1,10)G.wealth=T(af.base(h,q)+E(1,G.green)-(G.smoke>=3 and 1 or 0)-(ce>=12 and 2 or ce>=8 and 1 or 0),1,10)local v=n.Cities()[h]G.safe=T(I((v.d and v.d.safe or 5)+(G.wealth-5)*0.5+(G.police and 1 or 0)),1,10)
return G
end
end,
[83]=function(af,a,n)
return function(l,q)local h=l.cid
local v=n.Cities()[h]local G=af.info(h,q or af.firm(l))local aQ=a.Street and a.Street.get()or{cop={},turf={}}
local s=a.Power
return a.Odds.calc(8,{{(G.wealth-5)*3,G.wealth>5 and{'ÚQhOu'}or{'+ÎhOu'}},{((v.d and v.d.safe or 5)-5)*2,{'KéPÜe'}},{(s.law(h)-5)*0.8,s.law(h)>5 and{'DH DO='}or{'àhsu'}},
{G.police and 6 or 0,{' '}},{a.Street and a.Street.heat(h)/6 or 0,{' ÿ'}},{s.paid(h)and-12 or 0,{'=J&rÙùAËU'}},{s.roofed(h)and-9 or 0,{'Ñ*zåÊN'}},
{-(aQ.turf[h]or 0)/12,{'ù '}},{((l.level or 1)-1)*2,{'çhO'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[84]=function(H,af,b,O,a,d0)
return function(l,q)local d,m=a.person,af.moveCost(l)if d.cash<m then return false,b('ø  ')..a.dollars(m-d.cash)..'.'end
local a1=d0(l)return H.tx(function()if a1 then O.own[l.cid][a1]=nil;O.touch()end
if not a.Power.settle(l,{d=q})then if a1 then O.own[l.cid][a1]={k='firm',f=l.id};O.touch()end;a.err=b('Ğ¢jRNèÃ.');return false end
d.cash=d.cash-m
a.log(b('ı'),l.name..b(':R]*LÕF')..af.name(l.cid,q)..'.')return true
end)end
end,
[85]=function(cj,af,b,a,n,d1)
return function()
local e=af.pick
local l=e and e.id and d1()local cx=n.S(a.hero)local h=l and l.cid or cx
local v=h and n.Cities()[h]if not e or e.id and not l or not v or v.ghost then a.screen='business';return end
local aU=cj.FORMATS[l and l.fmt or e.fmt]local bk=l and af.firm(l)a.header(l and b('Ğ p yàÄ')or b('õ T^ OuCXå?'),(l and l.name or b(aU[2],aU[3])..' Â· '..a.dollars(aU[4]+cj.start(aU[1])))..' Â· '..n.title(v))
local m,c=af.count(h),76
for q=1,m do
local G=af.info(h,q)local aY,ao=af.raid(l or{cid=h,level=1},q)a.card(8,c,464,88,function()if not l then
a.confirm(b('úåIsu]CS?'),b(aU[2],aU[3])..', '..af.name(h,q)..'. '..b('Ğ p yàÄPR+Sö ')..aY..b('%. Ğ¦ ')..a.dollars(aU[4]+cj.start(aU[1]))..'.',function()
local au,o=af.open(h,e.fmt,q)if au then a.open('business',1)else a.err=o end
end,b('ú'))elseif q==bk then a.err=b('ıSECÌ.')elseif cx~=h then a.err=b('ÀLÕÈ=EÆÃFBÄP@Å^Üeó')
else a.confirm(b('ÀLÕAS?'),af.name(h,q)..b('Fp yàÄ ')..aY..b('%PR+SöGÀ~~F]IAY&f')..a.dollars(af.moveCost(l))..'.',function()local au,o=af.move(l,q);if not au then a.err=a.err or o end end,b('À'))end
end)if q==bk then a.ink(8,c+6,6,76)end
a.bold(22,c+7,af.name(h,q)..(m>1 and q>1 and' Â· '..af.kind(q)or'')..(q==bk and b(' Â· ')or''),330,20)a.bold(360,c+5,aY..'%',102,26,true)a.text(22,c+35,b('ıáQé ')..G.wealth..b('ã@^B')..G.cond..b('ãré ')..G.safe,440,17)
a.text(22,c+60,#ao>0 and a.Odds.why(ao,3)or'',440,16)c=c+94
end
c=c+6
local s=a.Power
local cF=a.Politics.mayorCid==h
if cx==h then
a.btn(8,c,464,54,b('øJ&rÙùf')..(s.paid(h)and b('ÆÊhDe')or s.knownChief(h)==false and b('')or b('KViM')),function()s.go({k='chief',back='shady'})end)
if not cF then a.btn(8,c+60,464,54,b('ĞœÑ: ')..(s.roofed(h)and b('zåÊN ÿÁ@h')..s.roofed(h)or s.known(h)==false and b('')or b('KViM')),function()s.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b('õÍÚQ^ OuCQÇÍçFßAJö[ôÿGõÍ+^Rw&ÏEÉS.'),c,444,22,3)end
a.bottom(function()if l then a.open('business',1)else a.open('business',3)end end)
end
end,
[86]=function(b,O,a)
return function(h,t,k,b8)local p
if k.t=='obj'then
if not k.open then p=b('')else local R=O.grade(h,k.k,k.u);p=b('á&C')..O.word(R)..', '..R..'/10'end
elseif k.t=='house'then p=b('á&C')..O.word(k.c or 5)..', '..(k.c or 5)..'/10'elseif k.t=='own'then p=k.o.w and b('DHTF+SI')..k.o.w or k.o.k=='m'and b('KDHZÜe')or b('')
else p=k.t~='hall'and k.t~='park'and k.t~='church'and b('')or b('')end
if b8[t]then p=p..b('ã*HêÁ[')end
local e=k.t~='own'and a.Owner.of(h,t)if e and not e.town then p=p..' Â· '..e.name end
return p
end
end,
[87]=function(af,b,O,a,n,bT)
return function()local h=O.cid or n.S(a.hero)local v=h and n.Cities()[h]if not v then a.screen='map';return end
O.settle(h)local m=af.count(h)a.header(n.title(v)..b(': '),b('EO=F=MCAMCÆ×'))
local bX={}for q=1,m do bX[q]=af.name(h,q)end
a.tabs(bX)local q=a.filter
O.d=q
if v.ghost then a.wrap(b('Ğ—ÌI&wÉÁ.'),212,444,26);a.bottom(a.go('town'));return end
local G=af.info(h,q)a.bold(16,212,b('Ğ  ')..af.word(G.wealth)..(m>1 and', '..af.kind(q)or''),290,19)
a.btn(312,206,160,42,b('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,b('ıáQé'),G.wealth);a.bar(272,b('ı'),G.cond);a.bar(298,b('À'),G.safe)a.text(16,327,b('Ğ–Z@^V ')..G.houses..b('ã@Å ê&h')..G.works..b('ã*DèÃ ')..G.land,448,16)
local W=af.list(h,q)local av,b8=O.plan(h),{}if h==n.S(a.hero)then b8=a.Owner.notice(h)end
local r,P=a.pager(718,#W,6)for g=r,P do
local t=W[g].i
local c=352+(g-r)*60
a.card(8,c,464,55,function()O.show(h,t);O.back=nil end)a.bold(18,c+6,O.nameOf(h,t),420,19)
a.text(18,c+31,bT(h,t,av[t],b8),420,16)a.bold(446,c+12,'â€º',22,26)end
a.bottom(a.go('town'))end
end,
[88]=function(aq,aj,a,n,D,E,cK,I,ch)
return function(y,ex)local q,v=aj[y.k],n.Cities()[y.c]local bU=E(1.5,0.55+v.class*0.17+((v.d and v.d.care or 5)-5)*0.03)local d9=a.Civic.econState(v).id
if d9=='decline'then bU=bU*0.7 end
if a.Past and a.Past.ruinLevel(y.c)>20 then bU=bU*0.45 end
local d6=({0.6,0.9,1.15,1.4})[ch(y,y.o)+1]*(1-E(5,y.same or 0)*0.07)local et=y.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local ay=q[3]*0.85*(0.75+y.v*0.25)*bU*d6*et*(0.4+y.r/100)*(1+E(4,cK(y))*0.12)*(1+aq.craftLevel(a.person,q[7])/400)
if not ex then ay=ay*(80+D(40))/100 end
local Z=q[3]*0.7*(0.8+y.v*0.2)+(y.m and 6+q[3]*0.1 or 0)if a.Block.has(y.c)then Z=Z*0.85 end
return I(ay),I(Z)end
end,
[89]=function(H,aj,b,z,u,a,n)
return function(g,cY)local d,h=a.person,cY or n.S(a.hero);local q=aj[g];local v=n.Cities()[h]
if v.class<q[4]then a.err=b('Ğ—ÌIÙ^èJEöGøUÜerçó');return false end
for Y,y in ipairs(z.l)do if y.c==h and y.k==g then a.err=b('Ğ¢CPd ÌICÃ.');return false end end
if#z.l>=30 then a.err=b('Ğ¢zùÈs+UhCL.');return false end
if d.cash<q[2]then a.err=b('ø  ')..a.dollars(q[2]-d.cash)..'.';return false end
return H.tx(function()d.cash=d.cash-q[2];z.l[#z.l+1]={k=g,c=h,v=1,r=40,o=1,same=0,y=a.year,m=cY and true or nil}
a.log(b('÷Á '),u(q[1])..', '..n.title(v)..b(':@ñAXå.'));if a.Past then a.Past.add(u(q[1])..b(':WØÁ@SEÜeC')..n.title(v)..'.')end
z.i=#z.l;return true
end)end
end,
[90]=function(H,aj,b,u,a,n,aD,E,F,ch)
return function(y)
local d=a.person
if n.S(a.hero)~=y.c then a.err=b('ì+UCÜeC')..n.title(n.Cities()[y.c])..'.';return false end
if y.day==F()then a.err=b('÷Ï~P ÌICÙ.');return false end
if d.energy<20 then a.err=b('øNWZŞQ[.');return false end
if not aD.spend(120)then return false end
return H.tx(function()y.day=F();d.energy=d.energy-12;y.r=E(100,y.r+3)local P=1;for k=2,4 do if ch(y,k)>ch(y,P)then P=k end end
y.hint={m=a.year*12+a.current(),o=P}a.err=b('ÀÚViZA öGõ Ñ^è[ùCCXÇ ~]f')..a.lower(u(aj[y.k][6][P]))..'.'
return true
end)end
end,
[91]=function(aj,b,i,z,u,a,n)
return function()local d,aO=a.person,z.net
a.header(u(aj[aO][1])..b(': '),b('Ñ„ZJ*EhDO'))
a.btn(8,76,464,50,b('ıÅCs+UCN'),function()local m={};for Y,j in ipairs(z.l)do m[j.k]=(m[j.k]or 0)+1 end;for N=1,#aj do local g=(aO+N-1)%#aj+1;if(m[g]or 0)>=2 then z.net=g;a.page=1;return end end end)a.text(16,136,b('Ğ¢jWO OXN DG÷Ø öh=N u.'),448,17)
local W,bz={},n.C(a.hero)for f,v in ipairs(n.Cities())do if not v.ghost and v.country==bz and v.class>=aj[aO][4]then local c2;for Y,j in ipairs(z.l)do if j.c==f and j.k==aO then c2=true end end;if not c2 then W[#W+1]=f end end end
local r,P=a.pager(628,#W,7)
if#W==0 then a.wrap(b('õ ÑhDOÉÄŞCÕGúDJdIsO&ù.'),180,444,26)end
for e=r,P do local f=W[e];local v=n.Cities()[f];local c=166+(e-r)*64
a.btn(8,c,464,58,n.title(v)..' Â· '..a.Civic.econState(v).tag..' Â· '..a.dollars(aj[aO][2]),function()a.confirm(b('úåIÑ„ZJ?'),u(aj[aO][1])..', '..n.title(v)..'. '..a.dollars(aj[aO][2])..'.',function()i.open(aO,f);z.i=nil end,b('ú'))end)end
a.bottom(function()z.far=nil end)end
end,
[92]=function(H,aj,b,i,z,u,a,n,dU,cK,I)
return function()if z.far and z.net then return dU()end
local d,h=a.person,n.S(a.hero);local v=h and n.Cities()[h]if v and v.ghost then h=nil end
a.header(b('Ğ—'),b('ÃOÎFoFğ]FÑ„p'))
a.bold(16,84,b('Ğ˜ÚR+Sf')..a.dollars(z.sum or 0),448,20)a.text(16,114,b('şh[ùÜe NWØÏG÷OÊó'),448,18)a.tabs({b('Ğœ'),b('ú')})
local y=z.i and z.l[z.i]if a.filter==1 and y then
local q=aj[y.k];local r,P=i.week(y,true)a.bold(16,210,u(q[1])..', '..n.title(n.Cities()[y.c]),448,21)a.bar(240,b('ı '),y.r,100)a.text(16,268,b('Ğ–Á  ö ')..a.dollars(r)..b(',  ')..a.dollars(P)..(y.last and b('Fäà ')..a.dollars(y.last)or''),448,17)
a.bold(16,298,b('Ğ§w+æÖö:'),448,18)for k=1,4 do local bP=y.hint and y.hint.m==a.year*12+a.current()and y.hint.o==k
a.btn(8,324+(k-1)*52,464,47,(y.o==k and'â— 'or'â—‹ ')..u(q[6][k])..(bP and b('ã ÑÚEXÇ')or''),function()H.tx(function()y.o=k;return true end)end)end
a.btn(8,536,464,50,b('ÀyI öAÂ· 2ô'),function()i.stand(y)end)a.btn(8,591,228,46,y.v>=4 and b('Ğ‘çCËê')or b('Ğ dÖÂ· ')..a.dollars(i.cost(y)),function()if y.v>=4 then return end;if d.cash<i.cost(y)then a.err=b('øCQN@UÏ.');return end
H.tx(function()d.cash=d.cash-i.cost(y);y.v=y.v+1;return true end)end)a.btn(244,591,228,46,y.m and b('Ğ£YÖDÏ')or b('ø×ÇIDÏ'),function()H.tx(function()y.m=not y.m or nil;return true end)end)local cN=I(aj[y.k][2]*(0.35+y.v*0.2)*(0.5+y.r/150))
a.btn(8,641,464,42,b('ÀHÈÂ· ')..a.dollars(cN),function()a.confirm(b('ÀHÈs+U?'),u(q[1])..'. '..b('ıö ')..a.dollars(cN)..'.',function()H.tx(function()d.cash=d.cash+cN;table.remove(z.l,z.i);z.i=nil;return true end)end,b('À'))end)
a.bottom(function()z.i=nil end);return
end
if a.filter==1 then
if#z.l==0 then a.wrap(b('Ğ—ÌIsOQÊöëetPLGşh[ùÜe NWØÏfêCZAäMCöGú=VCs+UP OÎÜeêrÚö@Å@ÅFAKN[WN.'),220,444,26)end
local m={};for Y,j in ipairs(z.l)do m[j.k]=(m[j.k]or 0)+1;if m[j.k]==2 then z.net=z.net and m[z.net]and m[z.net]>=2 and z.net or j.k end end
local r,P=a.pager(628,#z.l,6)if next(m)and z.net and(m[z.net]or 0)>=2 then a.btn(8,562,464,54,b('÷NfXåI@Å^Üe'),function()z.far=true;a.page=1 end)end
for g=r,P do local j=z.l[g];local c=208+(g-r)*58
a.card(8,c,464,53,function()z.i=g end)a.bold(20,c+5,u(aj[j.k][1])..', '..n.title(n.Cities()[j.c]),440,18);a.text(20,c+29,b(' ')..j.r..b('ãR+S ')..a.dollars(j.last or 0)..(cK(j)>0 and b(' Â· ')or''),440,16)end
elseif not h then a.wrap(b('úåÈ=EjFCÃIö.'),220,444,26)else
local c,W=208,{}for g,q in ipairs(aj)do if a.year>=q[5]then W[#W+1]=g end end
local r,P=a.pager(628,#W,6)for e=r,P do local g=W[e];local q=aj[g];do
a.btn(8,c,464,56,u(q[1])..' Â· '..a.dollars(q[2])..(v.class<q[4]and b('ãRUÜeÍç')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if v.class<q[4]then i.open(g);return end
a.confirm(b('ú: ')..u(q[1])..'?',n.title(v)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('GĞ‘Õ oBADÏEyHCÒN.'),function()if i.open(g)then a.filter=1 end end,b('ú'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[93]=function(H,ap,b,u,a,n,D,bB,ef,F)
return function(t)local q,o,d=ap.DO[t],ap.e,a.person
if not ap.alive()or not ap.ready()or(o.away or 0)>F()or o.d<(q[5]or 0)then return false end
if not n.S(a.hero)then a.err=b('Ğ­wSN[PÜeó');return false end
local m=q[3]and q[3]()or 0
if bB(d,m)or not a.Week.spend(120)then return false end
return H.tx(function()d.cash=d.cash-m;o.did=F()local p=q[4](d,o,D(100)<=q[2](o));a.log(b('õ'),u(q[1])..'. '..p);ef(u(q[1]));ap.say=p
return true
end)end
end,
[94]=function(ap,b,ae,u,a,cT,cs,J,x,eb,F,I)
return function()local o=ap.e;if not o then a.screen='deals';return end
a.header(b('õ'),eb(o))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=o.n,cid=o.c,fem=o.f,age=ap.age(o)})a.bold(136,74,o.n,330,22);a.wrapAt(cs(ap.title(o))..', '..ap.age(o)..b(' .'),136,102,330,21,2)
a.text(136,148,b('õ ')..o.h..'/100',160,18);a.text(300,148,b('ş^äQ ')..o.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,J(o.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,J(o.d*1.5),12)local c=a.wrap(ae.say(cT[o.why]or cT.blood,{f=o.f,n=o.n}),202,444,22,2)+4
if ap.say then c=a.wrap(ap.say,c,444,22,4)+6
else for g=#o.hist,x(1,#o.hist-2),-1 do a.bold(16,c,tostring(o.hist[g][1]),56,17);a.text(78,c,o.hist[g][2],384,17);c=c+23 end end
if o.st then a.bottom(a.go('deals'));return end
c=x(c+6,330)if(o.away or 0)>F()then a.wrap(b('õO BÁGõLÁ[ ')..(a.year+J((o.away-F())/365))..b('Ü~BZAÔIKó'),c,444,24);a.bottom(a.go('deals'));return end
if not ap.ready()then a.text(16,c,b('÷+öÿh~ôLÕ@f').. 28-F()+o.did,448,18);a.bottom(function()ap.say=nil;a.screen='deals'end);return end
a.text(16,c,b('õ ~F~o OPôNC+S:'),448,18);c=c+26
for t,q in ipairs(ap.DO)do
local c9=o.d<(q[5]or 0)local p=c9 and b('ïß^äQB')..q[5]or(q[3]and a.dollars(q[3]())..' Â· 'or'')..(q[2](o)<100 and b(' ')..I(q[2](o))..'%'or b('=ñT'))if c9 then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()ap.doit(t)end)end
a.bold(18,c+4,u(q[1]),444,18);a.text(18,c+25,p,444,16);c=c+53
end
a.bottom(function()ap.say=nil;a.screen='deals'end)end
end,
[95]=function(aq,dz,b,a,n,T,D,x,I)
return function(r,dP)local N,d=dz.current,a.person
if not N then return nil end
local G=r.m
if dP and D(12)<=(d.stats[5]or 5)+1 then G=G+x(1,I(G*0.6))end
local R=D(12)<=((d.stats[4]or 5)+(d.stats[3]or 5))/2+1 and 3 or D(6)==1 and 1 or 2
local m=G*r.n+I(N.weeklyPay*({0,0.1,0.25})[R])
local ai=({0,1,3})[R]+(r.k=='study'and R>1 and 3 or 0)d.cash=d.cash+m;d.energy=x(0,d.energy-12);d.mood=T((d.mood or 60)+R,0,100)if ai>0 then aq.gainCraft(d,N.craftId or 3,ai)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b('^×HíÜG')..n.title(n.Cities()[r.c])..', '..r.n..b(' .: ')..'+'..a.dollars(m)..(ai>0 and b(',  +')..ai or'')..(R==1 and b('FÕÍÌT')or'')
end
end,
[96]=function(bj,ae,a,a_)
return function(o,y)local aU=ae.defs[o.k]local k=ae.options(o)[y[1]]if not k then return false end
local aV,d=k[2],a.person
if type(aV)=='table'and(aV.cash or 0)<0 and-aV.cash>d.cash*0.25 then return false end
local e,es,dY,dL=ae.q,a.screen,a.err,ae.after
local bm=d.cash
ae.q,bj.busy={o},true
local au,B=pcall(ae.choose,y[1])local ec=ae.q;ae.q,bj.busy=e,nil
for Y,j in ipairs(ec)do if j~=o then e[#e+1]=j end end
a.screen,a.err,ae.after=es,dY,dL
if not au or not B or not o.r then return false end
local q=d.cash-bm
a_(ae.say(aU.t,o.a)..': '..a.lower(y[3])..(q~=0 and not y[3]:find('$',1,true)and' ('..(q>0 and'+'or'-')..a.dollars(math.abs(q))..')'or''))return true
end
end}