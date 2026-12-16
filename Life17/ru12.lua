local N=L17
do
local b=N.V
local D,an,ad,ae,_,aL=N.math.fl,N.math.min,N.math.max,N.math.round,N.math.clamp,N.math.abs
local d=b.L
local z,W,ab,al=b.World,b.Hero,b.Scene,b.Jobs
local v=ab.dice
local function E(I)return d(I[1],I[2])end
local function T()return b.elapsed or 0 end
local t={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=t
local cs={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local cB={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
function t.kind(A)return A and(cB[A.roleId]or cs[A.craftId or 3])end
function t.pick(A)local c=t.kind(A)if c=='cut'then return({'cut','dx','cut','scale'})[v(4)]elseif c=='dx'then return v(2)==1 and'dx'or'scale'elseif c=='scale'and A.roleId==55 then return v(2)==1 and'dx'or'scale'end
return c
end
local function cg()local A=al.current;local h=W.craftLevel(b.person,A and A.craftId or 3);return h<30 and 1 or h<60 and 2 or 3 end
local u={}t.G=u
local function R(aj,dd)local a,g,A=t.cur,b.person,al.current
a.stars,a.text=aj,dd
b.Odds.xp(2+aj*3)
if a.gig then a.gain=b.Gigs.done(a,aj);return end
local ba=b.Runs and b.Runs.cur
if ba and ba.at and ba.todo then ba.todo,ba.stars=nil,aj end
if#t.log<4 and(aj==3 and v(2)==1 or aj==0 and v(3)==1)then t.log[#t.log+1]={k=a.k,s=aj,d=T()+15+v(40)}end
local i=''t.n=t.n+1;if aj==3 then t.three=t.three+1 end
if A then
local as=aj>0 and ad(1,ae(A.weeklyPay*({0.04,0.09,0.16})[aj]))or 0
if as>0 then g.cash=g.cash+as;i=d('˛ ')..b.dollars(as)..'. 'end
local cq=({1,1,2,4})[aj+1];W.gainCraft(g,A.craftId or 3,cq);i=i..W.craftName(A.craftId or 3)..' +'..cq..'. '
if aj==0 then g.stress=an(100,(g.stress or 0)+8);i=i..d('˘ +8. ')end
if aj==3 then
g.mood=an(100,(g.mood or 60)+8)if b.Politics then b.Politics.addFame(A.cid,2)end
i=i..d('˙AyÃ]G')if t.three%5==0 then g.hasRec=true;i=i..d('‰„*U^A rYe[¯ıG')end
end
end
a.gain=i
b.log(d('–†'),E(u[a.k].name)..': '..({d('⁄ X'),d('¡'),d(''),d('—â')})[aj+1]..'.')end
local function cp(e,f,F,cP)for c=-F,F,2 do local s=D(cP(c));if s>0 then b.ink(e-s,f+c,s*2+1,2)end end end
local function Q(cR)return function()N.tx(function()cR(t.cur);return true end)end end
t.finish,t.act=R,Q
u.cut={name={'˙¯'},how={'–òÍoABXpBXG˙œB (¡∆)ÁE]H„:^·o^BWHpFG˛Jw ¯JWZJA¡Lp@o.'}}
local bR={{'–ê¯'},{'˙YXj rI'},{'–Ø'},{'˝eACr'},{'–ì'}}local cw={{''},{''},{'¯'},{'¡'},{'¯'}}
local a2={{110,60},{190,40},{280,52},{350,84},{96,128},{352,148},{130,186},{225,200},{310,190}}function u.cut.new(a,M)a.case,a.kg,a.blood,a.deep,a.v,a.drip,a.step,a.lost=v(#bR),45+v(10)*5,100,0,{},2,1,0
for c=1,#a2 do a.v[c]=0 end
a.lv=M
end
local function bx(a)local h=0
for c=1,#a2 do if a.v[c]==1 then h=h+1 end end
a.blood=a.blood-h*5-(a.awake and 2 or 0);a.lost=a.lost+h*5
if a.blood<=25 then
a.blood=ad(0,a.blood)if v(10)<=4 then if b.Politics then b.Politics.addFame(z.S(b.hero)or 1,-3)end;R(0,d('˜P¯R◊TXuGÓwSBÕJAÏ+’V’BC*Hd*TS.'))
else R(0,d('¿+XupœF”ŸL @FB&“SG–ë*T Î,  HË,Ú«BI.'))end
return true
end
end
local function c1(a,h)for L=1,h do
local a5={};for c=1,#a2 do if a.v[c]==0 then a5[#a5+1]=c end end
if#a5>0 then a.v[a5[v(#a5)]]=1 end
end
end
function u.cut.draw(a,f)if a.step==1 then
f=b.wrap(E(bR[a.case])..d('G–ë*TAÂÀ ')..a.kg..d('ÁG‰YZDT 1 Mı^ MV5ÁG–úX:›¡hG–úTS:BP¯.'),f,444,25)+14
local a9=a.kg//5
a.opt=a.opt or(function()local l={a9,a9+2+v(2),a9-2-v(2)};local p=v(3);l[1],l[p]=l[p],l[1];return l end)()for c,h in ipairs(a.opt)do b.btn(8,f+(c-1)*72,464,64,h..d(' '),Q(function()a.step=2;if h<a9 then a.awake=1;a.msg=d('–ë*T “JhLBI@O,wS J —â¡.')elseif h>a9 then a.blood=80;a.msg=d('¿*›G˜¡NœBi^Ay.')else a.msg=d('˜ .')end end))end
return
end
b.text(16,f,d('˜d*TS'),180,17);b.box(200,f+2,206,14);b.ink(203,f+5,2*a.blood,8);b.text(414,f,a.blood,50,17)f=f+26
local l=b.oy
local av=f+180
local function U(p,s,H)return ae(240+math.cos(p)*s*(1+0.05*math.sin(p*3))),ae(av+math.sin(p)*H*(1+0.04*math.cos(p*5)))end
local function cm(s,H,h)for r=0,h-1 do local g={};for c=0,36 do local e,S=U(c/36*6.2832,s-r,H-r);g[#g+1]=e;g[#g+1]=S+l end;b.g:polyline(g)end end
b.box(8,f,464,360)for c=0,35 do local G=c/36*6.2832;local e,S=U(G,206,152);local Y,I=U(G+0.05,226+c%3*9,168+c%3*5);if Y>12 and Y<468 and I>f+3 and I<f+357 then b.line(e,S,Y,I)end end
cm(204,150,3)for c=1,a.deep do
local s,H=204-c*27,150-c*20
local h=({40,26,48,20,0})[c]for r=0,h-1 do local G=r/h*6.2832;local e,S=U(G,s+3,H+3);local Y,I=U(G+(c==3 and 0.12 or 0),s+(c==2 and 10 or 17),H+(c==2 and 8 or 13));b.line(e,S,Y,I)end
cm(s,H,c==a.deep and 3 or 1)
end
if a.deep>=5 then cp(240,av,22,function(c)return(484-c*c)^0.5*1.7+c%5 end);b.cut(222,av-9,16,3);b.cut(218,av-5,8,3)end
for c,i in ipairs(a2)do if a.v[c]>0 then
local e,S=i[1]+10,f+26+D(i[2]*1.3)for r=0,2 do b.g:polyline({e-34,S-12+r+l,e-20,S-8+r+l,e-8,S+r+l,e+8,S+1+r+l,e+20,S+8+r+l,e+34,S+6+r+l})end
if a.v[c]==1 then
cp(e,S,13,function(F)return(170-F*F)^0.5 end)b.cut(e-6,S-7,4,4);b.ink(e-3,S+17,7,8);b.ink(e-1,S+14,3,4);b.ink(e+9,S+20,4,5)b.hit(e-34,S-28,68,56,Q(function()a.v[c]=2;a.msg=d('ˇÎ^»N.');if v(100)>92+a.lv*2 then a.v[c]=1;a.msg=d('ˇÎBYﬁ.')end;bx(a)end),'vessel')
else
for r=0,2 do b.line(e-12+r,S-26,e+5+r,S+12);b.line(e+12+r,S-26,e-5+r,S+12)end
for G=-1,1,2 do local g={};for F=0,8 do g[#g+1]=ae(e+G*15+math.cos(F*0.7854)*7);g[#g+1]=ae(S-32+math.sin(F*0.7854)*7+l)end;b.g:polyline(g)end
end
end end
f=f+370
b.wrap((a.msg and a.msg..' 'or'')..(a.deep<5 and d('˛: ')..E(cw[a.deep+1])or d('–¶*^Õ=LjI='))..'.',f,444,22,2)
f=f+50
if a.deep<5 then b.btn(8,f,228,62,d('–ì'),Q(function()a.deep=a.deep+1;a.msg=nil;c1(a,a.deep==5 and 2 or v(2)+(a.lv==1 and 0 or v(3)==1 and 1 or 0));bx(a)end))else b.btn(8,f,228,62,d('ˇ'),Q(function()local aE=0;for c=1,#a2 do if a.v[c]==1 then aE=aE+1 end end
if aE>0 then R(1,d('ˇJWAŸ+ —â¡BÀhG˘ıÈXu‹œ@FBT@G–ë*T MIMhLRÕh.'))
else R(a.blood>=70 and 3 or a.blood>=48 and 2 or 1,d('tfUBoG–ë*T›ŸhLQE —âG–©QM«*.'))end
end))end
b.btn(244,f,228,62,d('˝¯ ¬∑ ')..a.drip,Q(function()if a.drip>0 then a.drip=a.drip-1;a.blood=an(100,a.blood+22);a.msg=d('–©¡≈QEJ.');bx(a)end end))
end
local cv={{'¿ '},{'–ì'},{'¿E—âF Î]'},{'–ê=JÁE'},{'tirFÃX'},{'–†yEŒR f'}}local b0={
{{''},{''},{'  ¯'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'√*TBI@'},{'√*TQ XËY'}},{{' '},{''},{'€X ËzZ'}},{{''},{''},{' ¡'}},{{'  '},{'+A‡I'},{' '}},
}local aA={{{'¿'},1,2,1,1,2,1},{{'ˆzUV¡≈'},2,3,1,2,1,1},{{'–ê'},1,3,1,2,3,1},{{'–ê¯'},1,2,2,2,1,1},{{'˙'},1,2,3,1,1,2},{{'–ú'},3,1,1,3,1,3},{{'–Ø '},1,1,3,3,1,3},{{'–ë*TBP¯'},3,1,1,1,1,1},{{'¿PHzU'},1,1,1,1,1,1},{{'–ë'},2,2,1,2,2,1},
}t.ILL=aA
local b2={{'˚˛H,B~√F,LA¡«·X¸'},{'˚–¢OKeB«B]¸'},{'˚–ñ=BMZ~,LÍWLQ¡¸'},{'˚˘‡SDV√J,Ú M-HAÊÕ¸'}}
u.dx={name={'¿+¡d*TS'},how={'˙iE iTBÕ~F H*Y«Y*YGt^‘MLı„V√zULBML^oRŸG–ß»e“RiEWo V€NPN].'}}
function u.dx.new(a,M)a.ill,a.seen,a.max,a.tale=v(#aA),{},M==1 and 4 or 3,v(#b2)local l,ag={a.ill},{[a.ill]=true}while#l<5 do local c=v(#aA);if not ag[c]then ag[c]=true;l[#l+1]=c end end
table.sort(l);a.o=l
end
function u.dx.draw(a,f)f=b.wrap(E(b2[a.tale])..d('G˙iER◊Xus')..a.max-#a.seen..'.',f,444,24,2)+8
for c,G in ipairs(cv)do
local e,C=8+(c-1)%2*236,f+D((c-1)/2)*62
local bg;for L,i in ipairs(a.seen)do if i==c then bg=true end end
b.btn(e,C,228,56,'',not bg and Q(function()if#a.seen<a.max then a.seen[#a.seen+1]=c else b.err=d('tI rF.')end end)or function()end)
b.text(e+6,C+(bg and 6 or 18),E(G),216,17,true);if bg then b.bold(e+6,C+29,E(b0[c][aA[a.ill][c+1]]),216,18,true)end
end
f=f+194
b.bold(16,f,d('ˆ '),300,19);b.btn(330,f-8,142,38,d('˜'),Q(function()a.book=1 end));f=f+36
for c,w in ipairs(a.o)do
local e,C=8+(c-1)%2*236,f+D((c-1)/2)*60
b.btn(e,C,c==5 and 464 or 228,54,'',Q(function()if w==a.ill then R(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d('ˆPTG–ßPÊDfıd*TÈ¡ ’EÛLÈ¡dÿAe.'))
else R(0,d('–õﬁJDVHG–≠HdXs')..b.lower(E(aA[a.ill][1]))..d('G–ë*TAPŸh…PÊ +K,BPLAJÛ.'))end
end))b.text(e+6,C+16,E(aA[w][1]),(c==5 and 464 or 228)-12,19,true)
end
end
local function cK(a)local f=72
for L,w in ipairs(a.o)do
local i=''for c=1,6 do local h=aA[w][c+1];if h>1 then i=i..(i~=''and', 'or'')..E(b0[c][h])end end
b.bold(16,f,E(aA[w][1]),448,20)f=b.wrap(i==''and d('¡R◊*TAÚ')or i,f+26,444,21,3)+12
end
b.btn(8,622,464,60,d('˝ '),Q(function()a.book=nil end))end
local bT={{''},{''},{''},{''},{''},{'¯'}}u.scale={name={'–õMN]Q r¯'},how={'˙PoQE ·G–ìı iTQ◊Œ^I]W ,LJ^z]WQEÿsH[R= ﬁ&OhG‰·o^ ıWHCPXŒ.'}}
function u.scale.new(a,M)a.w=M==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.at,a.miss={},{},1,{},0
for c=1,3 do a.need[c]=1+v(M==1 and 12 or 39);a.drug[c]=(v(2)+(c-1)*2-1)%#bT+1 end
for c=1,#a.w do a.at[c]=0 end
end
function u.scale.draw(a,f)local ai,aa=a.need[a.i],0
for c,s in ipairs(a.w)do aa=aa+s*a.at[c]end
b.bold(16,f,d('¿ ')..a.i..d('  3: ')..E(bT[a.drug[a.i]])..' '..ai..d(' '),448,22)f=f+40
local bM=_((aa-ai)*3,-34,34)local l=b.oy
b.ink(237,f+14,6,150);b.ink(190,f+164,100,6);b.ink(230,f+6,20,10)
for r=0,2 do b.g:line(90,f+24-bM+r+l,390,f+24+bM+r+l)end
for i=-1,1,2 do
local e,af=240+i*150,f+24+i*bM
b.line(e,af,e-48,af+78);b.line(e,af,e+48,af+78)b.g:polyline({e-56,af+78+l,e-40,af+92+l,e+40,af+92+l,e+56,af+78+l,e-56,af+78+l})local ar=e-40
if i<0 then b.g:polyline({e-22,af+77+l,e-8,af+58+l,e+4,af+54+l,e+22,af+77+l});ar=e+22 end
for c,s in ipairs(a.w)do if a.at[c]==i then local H=12+c*5;b.ink(ar,af+77-H,18,H);b.cut(ar+5,af+80-H,8,2);ar=ar+(i<0 and-20 or 21);if i<0 and ar>e-22 then ar=e-40 end end end
end
b.text(16,f+178,aa==ai and d('ˆÂpPJ ET.')or aa<ai and d('tE Ëz.')or d('–ì .'),448,20,true)
f=f+212
local h=#a.w
for c,s in ipairs(a.w)do
local e=8+(c-1)*D(468/h)b.btn(e,f,D(468/h)-6,76,'',Q(function()a.at[c]=a.at[c]==0 and 1 or a.at[c]==1 and-1 or 0 end))b.bold(e,f+10,s..d(' '),D(468/h)-6,24,true);b.text(e,f+44,a.at[c]==0 and d(' ')or a.at[c]==1 and d('')or d(''),D(468/h)-6,16,true)
end
b.btn(8,f+92,464,64,d('ˆFABÿ'),Q(function()if aa~=ai then a.miss=a.miss+aL(aa-ai)end
a.i=a.i+1;for c=1,h do a.at[c]=0 end
if a.i>3 then
a.i=3
if a.miss==0 then R(3,d('tE “dWE∆LÃ≈ ET^H*Y,^Y*Y^T.'))
elseif a.miss<=2 then R(2,d('–ßF-F«Q r¯G–ë*T ’E…F-FQË.'))elseif a.miss<=7 then R(1,d('¿+Xu^@FﬂH ˚rı—âÌ'))
else R(0,d('tEAŸABG–ëEDOWZHd*TDV S Œ.'))end
end
end))end
u.pipes={name={'˜'},how={'t]Iﬁ@Vÿ≈ MU,QM JU«BOA‘Bz@APB ‘’BI@AUG–ß»e“Q]EHWo “.'}}
local bc,bd={0,1,0,-1},{-1,0,1,0}local function bL(P,h)for L=1,h do P=((P<<1)&15)|(P>>3)end;return P end
function u.pipes.new(a,M)a.w,a.h=M==1 and 4 or 5,M==3 and 5 or 4
local s,H=a.w,a.h
local V
for L=1,60 do
local U,ag,ak=1,{[1]=true},{1}while U~=s*H do
local l={}
for q=1,4 do local e,f=(U-1)%s+bc[q],D((U-1)/s)+bd[q];if e>=0 and e<s and f>=0 and f<H and not ag[1+e+f*s]then l[#l+1]=1+e+f*s end end
if#l==0 then break end
U=l[v(#l)];ag[U]=true;ak[#ak+1]=U
end
if U==s*H and(not V or aL(#ak-(s+H+1))<aL(#V-(s+H+1)))then V=ak end
end
V=V or(function()local r={};for e=1,s do r[e]=e end;for f=2,H do r[#r+1]=f*s end;return r end)()local P={}for w=1,s*H do P[w]=({5,3,3,7,5})[v(5)]end
local function bf(p,y)local G=y-p;return G==1 and 2 or G==-1 and 4 or G==s and 3 or 1 end
for c,w in ipairs(V)do
local p=c==1 and 4 or bf(w,V[c-1]);local y=c==#V and 2 or bf(w,V[c+1])
P[w]=(1<<(p-1))|(1<<(y-1))end
local ai=0
for w=1,s*H do local h=v(4)-1;local de=P[w];P[w]=bL(de,h)end
for L,w in ipairs(V)do for h=0,3 do local p=P[w];local c=L;local c2=c==1 and 4 or bf(w,V[c-1]);local c3=c==#V and 2 or bf(w,V[c+1]);if bL(p,h)==(1<<(c2-1))|(1<<(c3-1))then ai=ai+h;break end end end
a.m,a.need,a.n=P,ai,0
end
function u.pipes.lit(a)local s,H,aF,r,c=a.w,a.h,{},{},1
if a.m[1]&8~=0 then r[1]=1;aF[1]=true end
while c<=#r do
local w=r[c];c=c+1
for q=1,4 do if a.m[w]&(1<<(q-1))~=0 then
local e,f=(w-1)%s+bc[q],D((w-1)/s)+bd[q];local A=1+e+f*s
if e>=0 and e<s and f>=0 and f<H and not aF[A]and a.m[A]&(1<<((q+1)%4))~=0 then aF[A]=true;r[#r+1]=A end
end end
end
return aF,aF[s*H]and a.m[s*H]&2~=0
end
function u.pipes.draw(a,f)local aF=u.pipes.lit(a)local i=D(an(420/a.w,440/a.h));local aI=D(240-i*a.w/2)b.text(16,f,d('t]EHs')..a.n..d('q»NPjXÀhA ')..a.need,448,18);f=f+32
b.ink(aI-16,f+i/2-5,16,11);b.ink(aI+i*a.w,f+i*(a.h-0.5)-5,16,11)for w=1,a.w*a.h do
local e,C=aI+(w-1)%a.w*i,f+D((w-1)/a.w)*i
b.box(e,C,i,i)local a4,av,o=e+i/2,C+i/2,7
for q=1,4 do if a.m[w]&(1<<(q-1))~=0 then
local ar,aC=q==4 and e or q==2 and a4 or a4-o,q==1 and C or q==3 and av or av-o
local by,bw=q%2==0 and i/2 or o*2,q%2==1 and i/2 or o*2
b.ink(ar,aC,by,bw);if not aF[w]then if q%2==0 then b.cut(ar,aC+3,by,bw-6)else b.cut(ar+3,aC,by-6,bw)end end
end end
if aF[w]then b.ink(a4-10,av-10,20,20)else b.ink(a4-10,av-10,20,20);b.cut(a4-7,av-7,14,14)end
b.hit(e,C,i,i,Q(function()a.m[w]=bL(a.m[w],1);a.n=a.n+1
local L,X=u.pipes.lit(a)if X then R(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,d('tX! –ìÕ-HAwVŸJLBMZJBy√Be.'))end
end),'piece')end
end
u.lathe={name={'–¢=KO*'},how={'˜UÀVJ⁄wDTS”IG–ìƒLNƒedP¡»TSL«ETWH≈»XL HTG–õ⁄SRIT«È◊WLNƒe Àh.'}}
local cF={{{'–®'},{'–†'},{'–®'}},{{'–ë*ÚU¯'},{'˘¯'},{'–õ'}},{{'˙ÍE∆ r¯'},{'–ß ¯'},{'–®—Ñ'}},{{'–¢'},{'–†'},{'–®'}}}
local cC={1,2,3,4,3,3,3,[19]=3,[21]=4}function u.lathe.new(a,M)a.over,a.size,a.n,a.max,a.a=26+v(22),40+v(50),0,9-M,cg()end
function u.lathe.draw(a,f)local A=al.current;local o=cF[cC[A and A.craftId or 3]or 3]b.bold(16,f,d('˘ ')..a.size..d(' ,  ')..a.size+a.over,448,22)
b.text(16,f+30,d('¿E‘’R◊Xus')..a.max-a.n,448,18);f=f+66
local l,s=b.oy,40+a.over*1.7
b.ink(20,f+20,34,170);b.cut(26,f+30,8,150);b.ink(54,f+78,14,54)b.box(68,f+105-s,300,s*2);b.box(69,f+106-s,298,s*2-2)for c=0,7 do b.line(80+c*36,f+105-s,72+c*36,f+105+s)end
for c=0,18 do b.ink(68+c*16,f+64,9,2);b.ink(68+c*16,f+145,9,2)end
b.g:polyline({368,f+105-D(s)+l,386,f+85-D(s)+l,440,f+85-D(s)+l,440,f+105-D(s)+l,368,f+105-D(s)+l})b.text(372,f+52,d(''),60,16)f=f+226
if a.msg then b.text(16,f,a.msg,448,19,true)end
f=f+34
local bK=({3,2,1})[a.a]local aK={{9,3+bK},{4,bK-1>0 and bK-1 or 1},{1,0}}for c=1,3 do
local e=8+(c-1)*156
b.btn(e,f,152,92,'',Q(function()local p,y=aK[c][1],aK[c][2];local b8=ad(1,p-y+v(y*2+1)-1)a.over=a.over-b8;a.n=a.n+1;a.msg=d('˜ ')..b8..d(' ')
if a.over<0 then
if a.over==-1 then R(1,d('‰»JO H“G˛O*AJ,ÚB J¯.'))else R(0,d('ˇEJG˛O*QÂJ^Be MÈP.'))end
elseif a.over==0 then R(3,d('ÙPA”PG–úNPÈXÎ»Pÿ,BR≈LQ ƒÿB&ÿ.'))elseif a.n>=a.max then R(a.over<=2 and 2 or a.over<=6 and 1 or 0,d('–òNƒeBG˙◊Xu JU»JOEs')..a.over..'.')end
end))b.text(e+4,f+12,E(o[c]),144,16,true);b.bold(e+4,f+50,aK[c][2]==0 and'1'or ad(1,aK[c][1]-aK[c][2])..'-'..aK[c][1]+aK[c][2],144,22,true)end
b.btn(8,f+106,464,58,d('˜[F M ÂF'),Q(function()R(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,d('˜[JG–õU»JOEs')..a.over..'.')end))
end
local aJ={1,5,10,25,50,100,200}local bQ={{'˛€BBY'},{'–ú*ﬁBpY'},{'–ú'},{'˜&+,Bﬁ&OA'},{'–£ﬁo*U¯'}}
u.till={name={'˙Pfj M'},how={'˛oB[ HTLQAiTN»e…X iOG˙PfL ¡…X.'}}local function cQ(h)local c=0;for w=#aJ,1,-1 do c=c+h//aJ[w];h=h%aJ[w]end;return c end
local function bl(h)return'$'..h//100 ..'.'..(h%100<10 and'0'or'')..h%100 end
function u.till.new(a,M)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for c=1,3 do local aQ=M==1 and v(38)*5 or v(380);a.q[c]={aQ,aQ<=100 and(v(2)==1 and 100 or 200)or aQ<=200 and 200 or 500,v(#bQ)}end end
function u.till.draw(a,f)local r=a.q[a.i];local aa,h=0,#a.put
for L,c in ipairs(a.put)do aa=aa+aJ[c]end
f=b.wrap(E(bQ[r[3]])..'. '..d('¿ ')..bl(r[1])..d(',  ')..bl(r[2])..'.',f,444,26,2)+10
b.card(8,f,464,96);b.bold(20,f+10,d('‰È~s')..bl(aa),440,22)
for c,w in ipairs(a.put)do if c<=14 then local e=34+(c-1)*31;local S=f+66;local l=b.oy;local F=9+w;local g={};for p=0,10 do g[#g+1]=ae(e+math.cos(p*0.6283)*F);g[#g+1]=ae(S+math.sin(p*0.6283)*F+l)end;b.g:polyline(g)end end
f=f+110
for c=1,#aJ do local e=8+(c-1)%4*117;b.btn(e,f+D((c-1)/4)*78,112,70,c<6 and aJ[c]..d(' ¯')or'$'..aJ[c]//100,Q(function()if#a.put<14 then a.put[#a.put+1]=c end end))end
b.btn(359,f+78,112,70,d('–£'),Q(function()a.put[#a.put]=nil end))b.btn(8,f+166,464,66,d('˙[FB['),Q(function()local ai=r[2]-r[1]if aa~=ai then a.bad=a.bad+1;a.note=d('¿EQÿo*:RM,^’dX ')..bl(ai)..'.'else a.more=a.more+h-cQ(ai);a.note=d('¿EQÿo*w]e.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;R(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and d('˙Pf”◊~G˜MKËQXU~u.')or d('˜ﬁ&JANWEY,A»ÔT.'))end
end))if a.note then b.text(16,f+246,a.note,448,17,true)end
end
u.ledger={name={'‰÷Rÿ'},how={'ˆRTBERMG‰ÀV¡L^·oG–¢+ J◊,›€ŸFh iTRÍ”.'}}
local function co(a,M)a.r={}local b7=v(6)for c=1,6 do
local a0=M==1 and v(2)or v(3)local p,y=a0==3 and 2+v(M==3 and 17 or 8)or 10+v(M==1 and 60 or 400),a0==3 and 2+v(8)or 5+v(M==1 and 40 or 300)if a0==2 and y>p then p,y=y,p end
local i=a0==1 and p+y or a0==2 and p-y or p*y
if c==b7 then i=i+({10,-10,1,-1,2})[v(5)]*(i>10 and 1 or 0)+(i<=10 and 1 or 0)end
a.r[c]={p,a0,y,i}end
a.bad=b7
end
function u.ledger.new(a,M)a.lv,a.i,a.miss=M,1,0;co(a,M)end
function u.ledger.draw(a,f)b.text(16,f,d('–õ ')..a.i..d('L 3q›€‘ ')..a.miss,448,19);f=f+34
b.box(8,f,464,420);b.line(70,f,70,f+420)for c,F in ipairs(a.r)do
local C=f+(c-1)*70
if c>1 then b.line(8,C,472,C)end
b.text(26,C+22,c,40,20);b.bold(90,C+18,F[1]..' '..({'+','-','x'})[F[2]]..' '..F[3]..' = '..F[4],370,26)b.hit(8,C,464,70,Q(function()
if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;R(a.miss==0 and 3 or 2,d('ˆR≈^eG˙=d~ &MB&IWH ¡ ‘oJR◊Œ.'))else co(a,a.lv)end
else a.miss=a.miss+1;b.err=d('ˇÕuA¡APT.');if a.miss>=2 then R(a.i>1 and 1 or 0,d('ÓLIJAPTG–¢PR√K.'))end end
end),'line')end
end
local cy={{'–ë—â'},{'˝'},{'–ë'},{'–£'},{'–ì'},{'˝'},{'¿'},{'–ß'},{'˝'}}local br={{'–¢'},{'¿'},{'¿¯'},{'˛—ç'},{'˜'},{'¿'},{'–ë'},{'˜¡'},{'˝¯'}}
u.order={name={'ˆ¡QQÿ'},how={'ˇUoQ’,QHQH+VSQC÷.'}}function u.order.new(a,M)a.s,a.put={},{};local ag={};while#a.s<3+M do local c=v(9);if not ag[c]then ag[c]=true;a.s[#a.s+1]=c end end end
function u.order.draw(a,f)local A=al.current;local a1=not a.gig and A and A.craftId==23 and br or cy
if not a.go then
f=b.wrap(a1==br and d('¿¡MQ@~uG˜zVÿ≈ &:')or d('˙—Ñ¯ J^RTKU:'),f,444,26)+12
for c,w in ipairs(a.s)do b.bold(60,f+(c-1)*46,c..'. '..E(a1[w]),380,26)end
b.btn(8,600,464,70,d('ˇ<|>'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',Q(function()a.go=1 end));return
end
b.text(16,f,d('–ßHdXQÚE ')..#a.put+1 ..'?',448,21);f=f+36
for c=1,#a.s do b.box(8+(c-1)*77,f,72,40);if a.put[c]then b.text(10+(c-1)*77,f+12,E(a1[a.put[c]]),68,14,true)end end
f=f+60
for w=1,9 do b.btn(8+(w-1)%3*156,f+D((w-1)/3)*92,152,84,E(a1[w]),Q(function()a.put[#a.put+1]=w
if#a.put==#a.s then
local X=0;for c=1,#a.s do if a.s[c]==a.put[c]then X=X+1 end end
local bE=#a.s-X
R(bE==0 and 3 or bE<=2 and 1 or 0,bE==0 and d('˜X]ABX]G˝H-Hp rFBHXp~M‹j’]*N.')or a1==br and d('˜@RMZ~u”V=YN@Gˇ rWHﬂHLÿN].')or d('–úÿÈ⁄J ≈*G˙B—äLQER—ä⁄U.'))
end
end))end
end
local bs={{'¿'},{'˜'},{'–®—Ñ¡'},{'–®'}}u.truth={name={'tMZU'},how={'ˆT@RÍG˜Y*Y…XBMZJCI,LNTG‰ÍoAT@HS.'}}
local function bN(a,aR)local h=0;for c=1,4 do local i=a.s[c];local I;if i[1]==1 then I=aR==i[2]elseif i[1]==2 then I=aR~=i[2]else I=aR==i[2]or aR==i[3]end;if I then h=h+1 end end;return h end
t.truths=bN
function u.truth.new(a,M)for L=1,400 do
a.s={}for c=1,4 do local o=v(M==1 and 2 or 3);local p=v(4);local y=p%4+1;if o==2 and v(2)==1 then p=c end;a.s[c]={o,p,y}end
a.n=v(2)==1 and 1 or M==1 and 3 or v(3)local bC,aR=0,0
for k=1,4 do if bN(a,k)==a.n then bC=bC+1;aR=k end end
if bC==1 then a.who=aR;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for k=1,4 do if bN(a,k)==2 then a.who=k end end end
a.lives=2;a.loot=v(4)end
local cx={{''},{' '},{'EÍNCO'},{'„FjIÛ'}}function u.truth.draw(a,f)f=b.wrap(d('¿ECfOs')..E(cx[a.loot])..d('G¿IBMZJs')..a.n..d('  4.'),f,444,26,3)+14
for c=1,4 do
local i=a.s[c]b.card(8,f,464,92,Q(function()if c==a.who then R(a.lives==2 and 3 or 2,d('ˆ¡BXuGˆT@A’ŸLBEWÕ dJ”“.'))else a.lives=a.lives-1;if a.lives==0 then R(0,d('˘T∆RÕh^[WAT@È¡A ¯O.'))else b.err=d('˘B‘ÀhG˙◊hRÍ‹O.')end end
end))b.bold(20,f+12,E(bs[c]),430,20)local p,y=E(bs[i[2]]),E(bs[i[3]])b.text(20,f+48,i[1]==1 and d('˚ˆ: ')..b.lower(p)..d('¬ª')or i[1]==2 and(i[2]==c and d('˚–≠  ¸')or d('˚–¢T«AT@s')..b.lower(p)..d('¬ª'))or d('˚–ò ')..b.lower(p)..d(',  ')..b.lower(y)..d('¬ª'),440,19)
f=f+100
end
b.text(16,f+4,d('‰·o^ HSWHAT@.'),448,18,true)end
u.field={name={'˙U›‘’'},how={'¿EÍoAVO≈,D^RŸ«BK@G‰Î€oBfııÁOÿG‰÷^Cf—âıAI—âO^ .'}}
function u.field.new(a,M)local s,H=5,M==1 and 4 or 5
local V
for L=1,80 do
local U=v(s*H);local ag,ak={[U]=true},{U}while true do
local l,bB={},9
for q=1,4 do
local e,f=(U-1)%s+bc[q],D((U-1)/s)+bd[q];local A=1+e+f*s
if e>=0 and e<s and f>=0 and f<H and not ag[A]then
local h=0;for G=1,4 do local p,y=e+bc[G],f+bd[G];if p>=0 and p<s and y>=0 and y<H and not ag[1+p+y*s]then h=h+1 end end
if h<bB then bB,l=h,{A}elseif h==bB then l[#l+1]=A end
end
end
if#l==0 then break end
U=l[v(#l)];ag[U]=true;ak[#ak+1]=U
end
if#ak>=s*H-5 and#ak<=s*H-1 and(not V or#ak<#V)then V=ak elseif not V and#ak==s*H then a.full=ak end
end
V=V or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=s,H,{V[1]},#V,0
a.free={};for w=1,s*H do a.free[w]=0 end;for L,w in ipairs(V)do a.free[w]=1 end
a.best=V
end
function u.field.draw(a,f)local i=84;local aI=30;local bA=al.current and al.current.craftId==8
b.text(16,f,d('¿ ')..#a.p..d('  ')..a.all..d('q S^Z ')..a.back,448,18);f=f+30
local bb={};for c,w in ipairs(a.p)do bb[w]=c end
local l=b.oy
for w=1,a.w*a.h do
local e,C=aI+(w-1)%a.w*i,f+D((w-1)/a.w)*i
if a.free[w]==0 then
if bA then b.g:polyline({e+14,C+64+l,e+30,C+34+l,e+48,C+26+l,e+70,C+64+l,e+14,C+64+l});b.line(e+48,C+26,e+44,C+62)else b.box(e+16,C+22,52,46);b.g:polyline({e+10,C+24+l,e+42,C+6+l,e+74,C+24+l});b.ink(e+36,C+46,12,22)end
else
b.box(e,C,i,i)if bb[w]then for c=1,6 do b.ink(e+6,C+c*12-2,i-12,2)end elseif bA then for c=0,5 do local p,y=e+14+c%3*24,C+24+D(c/3)*32;b.line(p,y,p,y+14);b.line(p,y+4,p-5,y-2);b.line(p,y+4,p+5,y-2)end
else for c=0,4 do b.line(e+14+c*13,C+30+c*17%29,e+22+c*13,C+34+c*17%29)end end
b.hit(e,C,i,i,Q(function()local bD=a.p[#a.p]if#a.p>1 and(w==a.p[#a.p-1]or w==bD)then a.p[#a.p]=nil;a.back=a.back+1;return end
if bb[w]then return end
local cM,cN=aL((w-1)%a.w-(bD-1)%a.w),aL(D((w-1)/a.w)-D((bD-1)/a.w))if cM+cN~=1 then b.err=d('–¢*Y^BfııÁOÿ.');return end
a.p[#a.p+1]=w
if#a.p==a.all then R(a.back<=1 and 3 or a.back<=8 and 2 or 1,bA and d('tVzÀ ETWMÈ¡TG–ìIﬁÈJ›PŒLR’+J.')or d('˝@&R√¡,LDRTB≈K@.'))end
end),'cell')end
end
local U=a.p[#a.p];local e,C=aI+(U-1)%a.w*i,f+D((U-1)/a.w)*i
b.cut(e+24,C+16,36,54);b.box(e+24,C+16,36,54);z.drawMan(e+42,C+30,b.ink,2)b.btn(8,f+a.h*i+14,464,54,d('˙◊Œ &'),Q(function()R(a.all-#a.p<=2 and 1 or 0,d('˙◊XuÁzHs')..a.all-#a.p..'. '..d('ˇIBMWHﬂHp€T.'))end))
end
u.tune={name={'–ú'},how={'ti+o^ÚLpUoL GtHÚpEıh,L»XÍı^’BIF^C÷Á~G–¢+ —ÑI.'}}
local function ck(h)local r,c={},v(5);for w=1,h do r[w]=c;local i=v(3)==1 and 2 or 1;c=c+(v(2)==1 and i or-i);if c<1 then c=1+i elseif c>5 then c=5-i end end;return r end
function u.tune.new(a,M)a.n,a.i,a.bad,a.put,a.look=3+M,1,0,{},1;a.q=ck(a.n)end
function u.tune.draw(a,f)b.text(16,f,d('–§ ')..a.i..d('L 3qR√ ')..a.bad,448,18)b.card(8,f+28,464,190)for c=0,4 do b.ink(22,f+70+c*24,436,1)end
local B=a.look and a.q or a.put
for c,I in ipairs(B)do
local e,aZ=20+(c-0.5)*436/#a.q,f+70+(5-I)*24
for r=-7,7 do local s=ae((1-(r/8)^2)^0.5*10);b.ink(e-s+D(-r/3),aZ+r,s*2,1)end
b.ink(e+9,aZ-42,2,42);if c%3==0 then b.line(e+10,aZ-42,e+20,aZ-28);b.line(e+10,aZ-41,e+20,aZ-27)end
end
if a.look then
b.wrap(d('ˇUoWÿ[L¡»XÍ:AP,AUWPÊBe.'),f+236,444,27)
b.btn(8,f+330,464,74,d('ˇ, ı'),Q(function()a.look=nil end));return
end
b.text(16,f+228,a.note or d('–òIo:Bz@D≈Ú,BI@ ≈.'),448,18)for c=1,5 do local e=8+(c-1)*93
b.box(e,f+260,90,190);b.box(e+1,f+261,88,188);if c>1 then b.ink(e-24,f+260,45,104)end
b.hit(e,f+260,90,190,Q(function()local h=#a.put+1
if a.q[h]==c then a.put[h]=c;a.note=nil else a.bad=a.bad+1;a.note=d('–§*! ˘=Ú& ')..(a.q[h]>c and d('.')or d('.'))end
if#a.put==#a.q then
if a.i==3 then R(a.bad==0 and 3 or a.bad<=2 and 2 or a.bad<=5 and 1 or 0,a.bad<=2 and d('tfÚ& —â¡AÀQQHYWAKPjËBHBoJ.')or d('–úXÍj=~B«BIG˘j=~.'))
else a.i,a.put,a.look,a.q=a.i+1,{},1,ck(a.n)end
end
end),d(' ')..c)end
end
u.quiz={name={'–õı√∆VıÍ'},how={'ˆyBI@ıRÃE[LA—âﬂHS»IG˙O ÂF^ MoG–¢+AE.'}}
local function b4()local B,o,l={},z.Cities(),{}for c,a in ipairs(o)do if not a.ghost then B[#B+1]=c end end
local function aP(X)for L=1,60 do local c=B[v(#B)];local ag;for L,e in ipairs(l)do if e==c then ag=true end end;if not ag and(not X or X(o[c]))then return c end end end
local ax=v(4)if ax==1 then
for c=1,3 do l[c]=aP()end
if#l==3 then local y=1;for c=2,3 do if o[l[c]].pop>o[l[y]].pop then y=c end end;return{d('˝YLﬂ÷ÃE’d*“?'),z.title(o[l[1]]),z.title(o[l[2]]),z.title(o[l[3]]),r=y}end
elseif ax==2 then
local h=z.country(b.hero);local cJ=z.Countries();h=v(2)==1 and h or cJ[v(b.nations)]l[1]=h.cap;l[2],l[3]=aP(),aP()if l[2]and l[3]then local i=v(3);local ay={z.title(o[l[2]]),z.title(o[l[3]])};table.insert(ay,i,z.title(o[l[1]]));return{d('˜HJ¯BI∆ ')..z.title(h)..'?',ay[1],ay[2],ay[3],r=i}end
elseif ax==3 then
local p=aP(function(a)return a.now>0 and a.items[1]end)if p then local k=o[p].items[1];l[1]=p;l[2]=aP(function(a)for L,e in ipairs(a.items)do if e==k then return false end end return true end);l[3]=aP(function(a)for L,e in ipairs(a.items)do if e==k then return false end end return true end)
if l[2]and l[3]then local i=v(3);local ay={z.title(o[l[2]]),z.title(o[l[3]])};table.insert(ay,i,z.title(o[p]));return{d('–ìÕK~ıs')..b.lower(z.goods(k))..'?',ay[1],ay[2],ay[3],r=i}end end
end
local e,f=z.xy(b.hero);local function ca(c)local p,y=z.xy(z.cityHex(c));return(p-e)^2+(y-f)^2 end
l={};for c=1,3 do l[c]=aP(function(a)return a.cells[1]~=b.hero end)end
if#l<3 then return{d('˜Y*YK⁄AAYTÃ?'),'365','366','367',r=2}end
local y=1;for c=2,3 do if ca(l[c])<ca(l[y])then y=c end end
return{d('˝YÃEdJËAS‹ı[?'),z.title(o[l[1]]),z.title(o[l[2]]),z.title(o[l[3]]),r=y}
end
function u.quiz.new(a)a.i,a.ok,a.q=1,0,b4()end
function u.quiz.draw(a,f)local cH={{'˛€BCo]Íoz'},{'–ú*ﬁWYHœA¡p@O'},{'˜&+B EFı,R =O‹O'}}
f=b.wrap(E(cH[a.i])..':',f,444,26)+4
f=b.wrap('¬´'..a.q[1]..'¬ª',f,444,30)+14
for c=1,3 do b.btn(8,f+(c-1)*78,464,68,a.q[c+1],Q(function()if c==a.q.r then a.ok=a.ok+1;a.note=d('ˆ.')else a.note=d('˘: ')..a.q[a.q.r+1]..'.'end
a.i=a.i+1
if a.i>3 then a.i=3;R(a.ok,a.ok==3 and d('ˆyQEJQH+FA¡Qfe⁄:p@ı.')or a.ok>0 and d('˜&+B EFıQI,Ú ≈Ÿ.')or d('–≠ÿıpYﬁB&+B EFı.'))else a.q=b4()end
end))end
b.text(16,f+246,(a.note or'')..d(' ˆ: ')..a.ok,448,19)end
u.seek={name={'¿'},how={'–ìÕ-H^j„NVzÀ HWZ…AyQ~JG˝[›QM@O,BY*Y Sw ¯J:AP,AULA√,«^Y.'}}
function u.seek.new(a,M)a.w=5+(M>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=v(a.w),v(a.w),{},6-D(M/3),0 end
function u.seek.draw(a,f)local i=D(440/a.w);local aI=240-D(i*a.w/2)b.text(16,f,d('¿ER◊Xus')..a.left,448,20)for y=1,a.w do for p=1,a.w do
local e,C=aI+(p-1)*i,f+30+(y-1)*i;local c=p*10+y;local I=a.t[c]b.box(e+2,C+2,i-4,i-4)if I then b.bold(e,C+D(i/2)-14,tostring(I),i,26,true)else local F=(p*7+y*13)%4;b.line(e+14+F*4,C+i-18,e+18+F*4,C+i-28);b.line(e+22+F*4,C+i-18,e+20+F*4,C+i-26);if F==1 then b.line(e+i-26,C+18,e+i-14,C+18)end end
if not I then b.hit(e,C,i,i,Q(function()local q=aL(p-a.x)+aL(y-a.y);a.t[c]=q;a.n=a.n+1;a.left=a.left-1
if q==0 then R(a.n<=3 and 3 or a.left>=1 and 2 or 1,d('ˆRTG–õXL i„XWMA[.'))elseif a.left<=0 then R(0,d('ˆPG–òMF^’dX &WÕ R[J.'))end
end),p..':'..y)end
end end
end
function t.gig(c,k)if t.cur and not t.cur.stars then b.err=d('˜=„~pYﬁo^„H.');b.screen='hands';return false end
local a={k=c,gig=k,day=T()}t.cur=a;u[c].new(a,k.lv or 1);b.screen='hands'
return true
end
function t.start(c)local A=al.current
c=c or t.pick(A)if not c or t.cur and not t.cur.stars then return false end
local a={k=c}t.cur=a;u[c].new(a,cg());t.last=T();t.next=T()+14+v(14)b.screen='hands'return true
end
function t.ready()local A=al.current;return A and t.kind(A)and z.S(b.hero)==A.cid and T()-t.last>=7 end
function t.take()if t.cur and not t.cur.stars then b.screen='hands';return true end
if not t.ready()then b.err=d('–¢ƒTKXKı”ADfıG˜fı—âVPÊK⁄s')..ad(1,7-(T()-t.last))..'.';return false end
if b.person.energy<20 then b.err=d('–†≈«Bıh:DT 20dEN.');return false end
return N.tx(function()b.person.energy=b.person.energy-8;return t.start()end)end
local function bh()local a=t.cur
if not a then b.screen=z.S(b.hero)and'place'or'map';return end
local k=u[a.k]b.header(E(k.name),a.gig and b.Gigs.title(a)or al.current and al.current.posTitle or nil)if a.stars then
local l=b.oy
for c=1,3 do
local e,f,g=150+(c-1)*90,130,{}for p=0,10 do local F=p%2==0 and 34 or 14;g[#g+1]=ae(e+math.sin(p*0.62832)*F);g[#g+1]=ae(f-math.cos(p*0.62832)*F+l)end
b.g:polyline(g);if c<=a.stars then
for r=-33,29,2 do
local aS={}for G=1,#g-2,2 do local b3,bv,cI,b6=g[G],g[G+1]-l-f,g[G+2],g[G+3]-l-f;if(bv<=r)~=(b6<=r)then aS[#aS+1]=b3+(cI-b3)*(r-bv)/(b6-bv)end end
table.sort(aS);for G=1,#aS-1,2 do b.ink(aS[G],f+r-1,aS[G+1]-aS[G],2)end
end
end
end
local f=b.wrap(a.text,196,444,28,6)+12
b.wrap(a.gain,f,444,24,4)b.btn(8,560,464,70,d('˛'),function()local cb=a.gig;t.cur=nil;if cb then b.Gigs.leave(cb)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif t.back=='week'then t.back=nil;ab.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.wrap(E(k.how),96,444,28)b.btn(8,540,464,70,d('˘'),Q(function()a.seenHow=1 end))if a.gig and not a.gig.dark then b.btn(8,618,464,56,d('˜Õ~F MAWÊLœ'),Q(function()R(1,d('˜Õ~JdÊdzM,ÚBÕ~JG˜=QP[O.'))end))end
return
end
if a.book then return cK(a)end
k.draw(a,72)end
t.drawing=bh
ab.add({hand_call={t={'–¢ƒTKX'},x={'{n}','{n}'},o={{{'ˆFhBi'},function(L,p)t.start(p.k);t.back='week';return d('ÓpﬁJ ƒM@.')end,{'',''}},
{{'–£NŒKƒS'},{stress=-3},{'˛ƒSBIhG–¢P”M@ORﬂHpRfWM”BÚÛ·QETN·.'}}}}})local ct={tune={'–ßPÊ…yLIFWÚw◊J H*Y…HG–úœ.'},quiz={'–ìƒÈÊÎBi+^AyLQU€O ƒ≈.'},seek={'–£yHd*,KeÏE≈G–òMF^’Bji.'},
cut={'¿+ÊJd*TSG–•ƒRÍ,LﬂH .'},dx={'–ë*TBÀAÏ+’rAHE…y,LDH«QU€OWHBD.'},scale={'–†¯BX∆WoMA‹W√*T ¡.'},
pipes={'–ìÕ-H”œ,Q’€dÊBOLAG˜€ ÂF,Ú^«BH…U.'},lathe={'˘=R=KO*,Ú H=GˇSHM HËR=.'},till={'˝yp√zWRPfDO.'},
ledger={'‰BHV+ J◊,LA M’…H-HDV&G˙[F^’wA‡I.'},order={'–ßyC,AVS]BIWZF«Y[.'},truth={'–ßOEÃ]”T,LABi…N∆· ~Z·.'},field={'‰’R√÷A¡w oTL«K~F JU S.'}}
local cE={tune={'tART^N@ı »XÍıGt÷APT.'},quiz={'–ò…SÃE[È~‹œMs˚¿EPJGˆ¡WM BMZJÌ'},seek={'ˆ^‘ÿQ◊JQBoXGˆ —Ñ·J &»*‡W‡Le&∆ÚP.'},
cut={'–ßXB EFıBHÀQRTGÓ Sp@JG˙È¡ œL I,QMZF.'},dx={'–ëd*Tj=Ay^jJ¯LÈAp √YL…H.'},scale={'˜&ƒMWYHEQiAQEWoP zÀLBfÿWY&L r€÷.'},
pipes={'–ñ*¯w€WÕ QﬁUJBF,^@JALeÁIG˙DVMO.'},lathe={'ˆA—âÈÊJRITG˘BX€~u:›hAHƒı &ÿı Ë,KB=.'},till={'˛€BBY^~AyWHBMZF:BXuw ¯e&,LR=CPÂﬁ&~K@.'},
ledger={'–†LM~Rÿ +KL«^~G–†RÕhLQA ƒÿ.'},order={'ÒNwBQCPÂM@ı HAPG˜ M” AD¡ VEH.'},truth={'–¢WYS RI[J,È~‹œÿG˚–ìıG˜y√Ì'},field={'‰A”√ÈJBirFLBf⁄S”=G˜HJ i„,QHQEJAyQMZF —â¡”.'}}
ab.add({hand_thanks={t={'ˆyAUJ'},x={'{n}','{n}'},o={{{'tÕFAN'},{mood=12,stress=-10,fame=2},{'–ßRNK@.'}},{{'tEŒpiŒBX]^„*N'},{trust=4,rec=1},{'˜X]piJG˛JT,^K J◊.'}}}},
hand_claim={t={'–ñ'},x={'‰„*UÁ~¡^BHCuiGˆD¡›A”√,BQETN·LÁ.'},o={{{'¿Pf~FpB]B¡'},{cash=-8,energy=-15,trust=3,skl=2},{'¿Pf~JGˆHƒı X H V‡X^^QS.'}},
{{'˙—äUFWH &d@O'},{stress=8,fine=10},{'‰„*UB~hWHd@O,LjPpﬂH.'}}}}})local function df(g)for c=#t.log,1,-1 do local G=t.log[c]
if T()>=G.d and g.alive and not b.noEvents and not ab.q[1]and(G.s==3 or al.current)then table.remove(t.log,c);ab.push(G.s==3 and'hand_thanks'or'hand_claim',{n=E(cE[G.k])});break end
end
local A=al.current
if not(t.cur and t.cur.gig)and(not A or t.cur and T()-t.last>13)then t.cur=nil end
if not g.alive or b.noEvents or not A or T()<t.next or ab.q[1]or not t.ready()or(A.weeksWorked or 0)<1 or(g.illness or 0)>1 or b.Trip and b.Trip.away()or t.cur then return end
local c=t.pick(A)if c and ab.push('hand_call',{k=c,n=E(ct[c])})then t.next=T()+28+v(21)end
end
N.reg('hands',{reset=function()t.cur,t.next,t.last,t.n,t.three,t.back,t.log=nil,10,-9,0,0,nil,{}end,week_end=df,extra=function()return{c=t.cur,n=t.next,l=t.last,k=t.n,t=t.three,g=t.log}end,setExtra=function(e)t.cur,t.next,t.last,t.n,t.three,t.log=e.c,e.n or T()+5,e.l or-9,e.k or 0,e.t or 0,e.g or{}end,
deal_cards=function(be)if t.cur and not t.cur.stars then be[#be+1]={d('ˇYŒs')..E(u[t.cur.k].name),b.go('hands')}elseif t.ready()then be[#be+1]={d('ˆF ƒTKX^”√o'),t.take}end end,
screens={hands=bh},})
end
do
local b=N.V
local D,an,ad,ae,_=N.math.fl,N.math.min,N.math.max,N.math.round,N.math.clamp
local d,ao=b.L,b.roll
local z,az,at,W,ab,am=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local m={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=m
local v=ab.dice
local function E(I)return d(I[1],I[2])end
local function bi(h)return tostring(h or''):match('^%S+')or''end
local function T()return b.elapsed or 0 end
local bo={winter=function(e)return e.m==12 or e.m<=2 end,summer=function(e)return e.m>=6 and e.m<=8 end,autumn=function(e)return e.m>=9 and e.m<=11 end,spring=function(e)return e.m>=3 and e.m<=5 end,
cold=function(e)return e.heat<=-8 end,hot=function(e)return e.heat>=30 end,evening=function(e)return(b.hour or 8)>=18 end,morning=function(e)return(b.hour or 8)<11 end,job=function(e)return e.job end,idle=function(e)return not e.job end,boss=function(e)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(e)return b.Politics and b.Politics.mayorCid==e.npc.cid end,
ill=function(e)return(e.p.illness or 0)>0 end,tired=function(e)return e.p.energy<30 end,rich=function(e)return e.p.cash>=800 end,poor=function(e)return e.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(e)return e.t.now>0 end,small=function(e)return e.t.class==1 end,large=function(e)return e.t.class>=3 end,crisis=function(e)return e.eco<0.95 end,boom=function(e)return e.eco>1.05 end,old=function(e)return e.npc.age>=50 end,young=function(e)return e.npc.age<32 end,friend=function(e)return e.npc.trust>=55 end,new=function(e)return e.npc.trust<15 end,warm=function(e)return e.npc.trust>=30 end,
jail=function(e)return W.trait(e.p,'record')end,elder=function(e)return W.age(e.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(e)return e.npc.slot<=2 and e.job end,}local bU={{{'˚{h}? ˘. ˆ  {c}  ¯ ı ,  ı ¸.'},'new'},
{{'˚ÓQKLJ &? –ïJ &WHBÍou,BHj^ H*Y ƒÔıhÌ'},'new'},{{'˝@O,Ú ƒÿQ[¡«BI:B=„~ ÷IO.'},'new'},
{{'˚˘VN∆,Qd÷MATG‰KTd›iJÌ'},'new'},{{'˚–ê, {h}! –¢    . ˘ , ¸.'},'warm'},
{{'˚{h}, ! –ß    ¸.'},'friend'},{{'–ò[J»O ƒYL…F«B@O›‘Ë .'},'friend'},
{{'˚˜, {h}. –ú  . ˜     ¸.'},'friend'},{{'˚˙F ! –¢ ÂF  {I|I[}G¿EH & @XuÌ'},'warm'},
{{'˚˛œKeG–ïJWY⁄T,DH«wMORITÌ'}},{{'˚ˆr G–úŸH”V {|~} {Z|Z&}W·ŸHQVÌ'}},
{{'˚¿+Î@ouG–≠HBQ÷DVM„OhÌ'}},{{'˚ˇINoWINoG˝ Î? –¢*YÏEYW»eRfÌ'}},{{'˚ˇœ@oKPWoXjÀ! ˛E@DV⁄^s=ıBV¯eÌ'},'cold'},
{{'˚–ñYG–¢e^CX—âÍp&B “NjIÌ'},'hot'},{{'˚ÙT GÒE —â¡È]OhWHBÀÌ'},'morning'},{{'˚ˆPwœG˛edKJ∆,K@VS«›z@FK~·Ì'},'evening'},
{{'˚Ódf∆G–õÎouWzﬁou,LBQH›ƒ,«RouÌ'},'ill'},{{'˚‰Ay J¯DOG˝[ BJ? ˆ‡I«Bﬁ&OhÌ'},'tired'},
{{'˚ÒÍ»—çQX@G–ú⁄A◊FLJ &B¡?¸'},'mayor'},{{'˚˙,^„*N]! ˆ ıÍÃ]WH  ‘ÍoLA¡Bﬁ&OG˘yQﬁ&J?¸'},'boss'},
{{'˚˘ XB”√H? ÓOGÒEDVÊK≈Wÿ[…XMA◊ŒÌ'},'idle'},{{'˚˜=Ïﬁ~uW»A¡ —â¡ GˆÍiW—çHL ÂFKƒÌ'},'colleague'},
{{'˚˝»? –úAﬂHAINB—äJ»XG˘‡S, EJ…N·Ì'},'kids'},{{'˚˜⁄L¡ OKeG˜YEQ¡RITÌ'},'winter'},
{{'˚ˆÂ=G–ò-B⁄Ô JKVXL…-H MXÌ'},'spring'},}local b_={work={{{'˚{r}:  ,   . ¿    {|},  {|}¸.'}},
{{'˚–•ELNƒeBHÀQX∆»NIGˆHƒıQXŸL—âAı ÎÌ'},nil,2},{{'˚‰„*UBMZs"˜Õ~ MKB"G–Ø {Õ~|Õ~~}G–¢PR ‘O MK ıÕÌ'}},
{{'˚ˆKV~T«BŒG˜Àj^ H*YRfÌ'},nil,2},{{'˚Ù√&«AW—çHAPTGˆ ‘FLT[‹OÌ'}},
{{'˚˜,   ("{p}")  ı. –ò  :    ,     ¸.'},'plant'},{{'˚–†Ye[¯AÂÀd*“KKXiG¿EPTs {~|~~}L^AÂÌ'},'idle'},
{{'˚–ëÊ”√ ËzASjE:ALW ›HROÌ'},'idle'},{{'˚–¢d+ÔDVSUG–£◊…XK~O”√K@”Z:CX‘LpT]Ì'},'boss'},
{{'˚–úNP^RF ‘ÀBB¡&·Gˇ=ÀWCU¯VH-HjrÌ'},'colleague'},{{'˚ˆBf⁄BeQ+JWH»eV◊Gtfo*jŸBHÌ'},'colleague'},
{{'˚ˆÁ+KPhp»ÂHWMpQƒeG–¢¡A,C[ıBH—â^RTÚÌ'},'crisis'},{{'˚˜ypMBH*YWH‹M@FÈTG–ñ*W—çH«=’SÌ'},'boom'},
{{'˚–£ﬁou,QMC~GtHjŒhwEËWC~A¡”T HWHjOÌ'},'old'},{{'˚–Ø  {¡|}   {w},   . ˘   ı ¸.'},'young'},
{{'˚–¢+¯F OAKzG–†≈QA¡WSX@jVH*Y ~TsÕR≈Ì'},'old'},{{'tM@O i*L”M@O ¡dI—Ñı.'},nil,3},
{{'˚˛~ıGt„OhG–ßH ”M@FÌ'},nil,4},},town={{{'˚–ú—ç {m}R—âO iNŒjJ¯G–£J¯ jËAJ]WÊ^ÕÌ'}},
{{'˚{c}ÃE«√*sﬁ¡^ œ,^AZVË~ı ’EÌ'},'small'},{{'˚ˆd*ÃEÕABG–ØR= {¡|~}»feTWeÈJpCUÌ'},'large'},
{{'˚ˇ] ÀA “FG¿ORÕJuLCPJ^BÌ'},'plant'},{{'˚–£^A¡ ÂFsY~WLBWHA⁄Ì'}},
{{'˚–õMjCX—âÍR@O…NT:ARÍ=Y]Ì'}},{{'˚ÙVdXdXHG–¢PjJ¯ –ëX=GÙÀ^J¯Ì'},'old'},
{{'˚ˆ”“Ú@KPG˜&IB+~,LdXBTWH ‘ÀDf]*∆Ì'},nil,6},{{'˚–ïJ ‘÷oQF {c},QHVEARPfp z√G–¢*Y«BoÌ'}},
{{'˚–ì {w}? –ë . ˝ ,  , ı ¸.'}},{{'˚ˆ ~M M»h¯KƒSÈ]G–•E“VIIıÁKhH…,R◊*TVzÀBwHN]Ì'}},
{{'˚˜yA¡wEOG˛VÂ~∆BOB&JKJ⁄Ì'},'crisis'},{{'˚ÒE”N¡Gˆ‡I {ZÍh|ZÍ~u}QwEwiL {SÍh|SÍ~u}Ì'},'boom'},
{{'˚˘ARÃÍŸ»—çƒ,Ú —Ñ=j iSw€BOÀ H*YB]Ì'},'mayor'},{{'˚–õH  ‘EGˇi HV‘E,ÚﬂH^’jFÌ'},'summer'},
{{'˚tRUj^KwEsI&L &,QÏHEAVÊAR‘Ì'},'autumn'},{{'˚˘‡SÃEG–¢‘¸G–≠Hd~KJ= r.'},nil,4},
{{'–†O^B—ÑOC~ÃE[,LQX=wi^D¡ "]  Î~ i ¡M".'},nil,3},},gossip={{{'˚{o}, ,   - . –õ ,  ¸.'}},
{{'˚{o} {|}  . ˜ . –Ø {|}  {|}¸.'},'warm'},{{'˚–£»—çI {m}Ú@ G‰ M≈Ke,BI@F«XY,Q—çHBI@ıAÌ'}},
{{'˚–êoMLdXUDVIS@+@ıG˜ oQjRTSBEÃ≈WjKƒSSd≈BÌ'}},{{'˚{o}     {w}. –¢. –õı  ,  ¸.'}},
{{'˚˜HEAÕÈÕUG˙TQEXpÿ+FG–¢PBW¡ﬂHÈÕUÌ'}},{{'˚–£ﬁo*U¯»≈›[~ E*G˜fB≈ŸJudL”“WÂJd =JÌ'}},
{{'˚–ØBOeDVııGt—çHBoRÍ”LAU€o*TÌ'},nil,6},{{'˚t&* =OA¡,Ú iÀG–Ø {=ı|=ı}»e“WZHKıuÌ'},nil,3},
{{'˚Ò], ÈKeÔG–Ø {MZ|MZ~}WHAIG˘V~S[+oÌ'},'rich'},{{'˚¿EAy ‘ÀBWHBÕJG–Ø‹O{|~}sHBÕWH^ÕhL ‘ÀÌ'},'jail'},
{{'˚˜YERF √œG˝Í[HATQ…Nd÷MLA⁄ZT ıÁKOÌ'}},{{'˚{o} {|} ,   . –¢ —ç   ı¸.'},'small'},
{{'˚‰p]ÕDf◊„:K@AfIÁI≈GˇHjKrHI oP ¡∆p√Ì'},'plant'},},complain={{{'˚tU€ıG–úVAp√G˘O,Q’Ío,B]  ‘d =ıÌ'}},
{{'˜O,«CP@GtÏ⁄¯ i„Q’ÔOAB.'},nil,4},{{'˚–≠HD‡SGˆAQZEXÃdX ËW»L H[R[JÌ'},'old'},
{{'˚˛PÎouG–•ËQf*UM —â¡D‡S«È€JWLjËBY*YCPÎHÌ'}},{{'˚ˇ=OWHQiÔO? ÓFhLDYD‡S«wM@F +KÌ'},'tired'},
{{'˚˛eÈG˙U ı oWHdÊD«C~OÈQHEUÌ'},'poor'},{{'˚ˆ oP »N∆G¿+ÊÎV^ @,B] ıhÌ'}},
{{'Ó X@JuK@¯F»ŸGtHK@¯F»Ÿ X@JuAG˘.'},nil,3},{{'˚˜&O z‡G˘BIW»KXWY[pÕ›PŒÌ'}},
{{'˚–õŒh^’WDVIM@FG–†yM@FdOWY[QIouÌ'},'ill'},},praise={{{'˚˛DAy¸WB{|}QIOAEU.'}},
{{'˚¿I[? tH+oÈ i¡^„*UÌ'}},{{'˚˜y√G–úV&YSDVS]+JB oQWM  {Û@|Û@~} dÊÁ+MÌ'}},
{{'˝I⁄OWEO Xÿ,QU€OWEOBT@.'}},{{'˚ÓﬂHAÃ]+oLJ BSCPÛ{|}?¸ ˘ATWHÈT.'}},
{{'˚–†≈ M ƒ≈¸G˘QM@OLjËBRBHE.'},nil,2},{{'˚‰Y⁄¯-H…XB ~Z·!¸'},nil,5},{{'˚–Ø {Zı|Zı}G–£»e &≈BX  “F,^  @&OÌ'}},
},}local bn={work={{'˚˛@o«R”√oG–Ø‹«¡ H*Y…H {h|~u}Ì'},{'ˇ@O &pIo*TWH @OR.'}},town={{'˚ÒE MÃEGÓd —â¡›QSBEJÌ'},{'˚–ßH R[F? ˙T ÂF,Bi+oÌ'}},
gossip={{'˚–ØR ıpBTDVS]ıG–òA«BOı:B= EMÌ'},{'˜i+ &WH A·=OBETKX.'}},
complain={{'˚˙,«^’G–ØBı[ {+¡|+~}AÂJFhW«^Q·≈QA“^NEUıÌ'},{'˚ˆV& Î¸GÙS]pœhWM ~M^Rf.'}},
praise={{'˚–ßHADT?¸ t@~BÕ~~ H*Y Ë.'},{'¿+—â+@Ohs˚ÓA‡I H ËBiVS]+J XÍÌ'}},life={{'˚ÙTA &YV=FG–òQTs⁄QIÌ'},{'˚–†Í{h|u}WI√&ıGtETNKB]Ì'}},
}local bV={{'Ó”MZJ›»ÎMWYHœ…U…yLR◊hB JUAre.'},{'Ó”MZJWM XQ[~AB^ ÿ‡IL I~R¡.'},
{'ÓLIJ»—çIWYHœ‹œ@O iNÚU¯·KÚo.'},{'Ó”MZJ› œMWÏHES œ E~dNrW‡AIJBf.'},
{'Ó”MZJWMAI›d*TQYWQYRMZhp.'},{'Ó”MZJ›dXUMWYHœﬂYT·^KMAdJM.'},
{'Ó”MZJWMK@ wS]+JuR ¯eLRR◊Juw]*∆.'},{'Ó”MZJ›BHEWYHœRIB~ & ÷‘WH S ⁄JANBBX.'},
{'Ó”MZJWMÚ]I⁄¯‹[…ÂFBi@ƒG˜i@dB&“Q @Uı.'},{'Ó”MZJ›dÔoIWYHœBﬁ&R¯LÁjƒ^¡Df◊.'},
{'Ó”MZJ›QTSWYHœBÏNı^ EN,LÁJe EDV[.'},{'Ó”MZJWMQÊR[^B≈LÈ¡ HTQ”Uı.'},
}local bW={{'˜¡hwB¡L›ÀQH+FKB[.'},{'–•‘O &WH^ ÿ⁄C[OÁœM.'},{'˚ˇ! –ìVMI[? ˘AWZ{|}G˛@ —â¡”Ì'},{'–•MOG˙ &YS…XMﬂHR@¯.'},{'˜¡h…PÊ»ŸWZHA oX.'},
}local b1={{'–¢=G˜TWMjBf ≈ÀB.'},{'˚–êQH?¸ tHDVXG–≠HLdÏ⁄¯.'},{'˚ˇ=ıG–úV—çHKf”M@G˙ HËDVÌ'},{'ˆJ]jOhQXT J¯.'},{'˚–£»e &KjP¸G˘XY X.'},
}local bX={{{'˚{–†Íh|–†Í~u}  WZd⁄G˛*“KK⁄C÷DV{@|@~},LD‡SWƒS ÂFsÎ^ÃÌ'},
{'˚–Ø   {w}. {¿|¿}  ı,   ¸.'},{'˚˘yj»PdXBEG–úe @J rFLe,QMDVÔ[ıÌ'},
{'˚˙o¯ ‘oWH  {◊|◊~}»MHG–£BfdJKƒC~∆Ì'}},{{'˚ˆ iX’N {P|P~}ÃG–£OJAWERTSG–¢,AÍiWHËwifÌ'},{'˚{˜Iı|˜Iı}CS¯G˘Bou:j»e ÂF ·I*MÌ'},
{'˚tAre ‘^ rÿG–†»e =OLDVr]ÀhÌ'},{'˚{tı|tı}A ‘rGˆQf⁄ ,Q›uCP]SÌ'}},
{{'˚˙= {i|i~}jFp irG–ëOA M€⁄W‡i[A ƒG–òQ¡wG˛BQDV=ıW{ƒ|ƒ} LJ {∆|=}Ì'},
{'˚–ëj»eKƒ,R’ÎKeL›G˛eDVYG–ñYWHRK€OWH YÌ'},{'˚˙ÍÃ» JRŸ rG˜ oQ  {@ı|@ı} r,ÚL[JÌ'},
{'˚–Ø {Sr|Sr~}W{HŸ|HŸ~}LRÍ” {ÛN|ÛN~}^BIUG˜IUBI⁄Ì'}},{{'˚–ïF {‡X|‡X}WYHE wBQCCu€G˘‹IıGtPB& ‘EÌ'},{'˚–ëIDVIS@+@OB»TKF OG–ò-Z zNU¯G–õNU¯KTBU~Ì'},
{'˚{–ëıu|–ëıu} RTSsHA¡jVXW  {E|E~}Ì'},{'˚ˆIBMZdPhG–Ø {Pu|Pu}s«d*“DV‘Ì'}},
{{'˚–•BG˘√*WH X≈C[JLDH«Bﬁ&Ì'},{'˚{˙~@ı|˙~@ı}^wjAG‰YzT^Áœ*¯GtQM^Áœ*¯Ì'},
{'˚–ïJ…HB»TBÀhWY&A¡? ˙,CI[WËBI@› oÌ'},{'˚˜M MKƒs {„NJ|„NJ@}G–¢*Y ÷‘W HB~Ì'}},
}local cD={0,18,32,46,60}local aT={{{'˚˜MÀV‡NT:KeLJQY?¸'},{{{'˛eGtY  H[ ÿı'},3,{'˚tY«›[ıGˇHB[ıQHTÌ'},nil,'56','1'},{{'¿'},4,{'˚–ò  & {€|€~}GtH›o~ÁœÌ'},{stress=-4},'14'},{{'–ê ?'},4,{'˚–Ø? –úeRT«BI@ı¸G–ò”M@OwA‡I.'},nil,'3'}}},
{{'˚{o} ¡   ı:  . ˜?¸'},{{{'˜~ouW≈«Qf'},4,{'–ßPÊDfıKV≈ ÎAÈ‘ËGˆCP[ı ¯.'},{satiety=4,mood=3},'15'},{{'˜=„~Qﬁ&VY'},5,{'˜ﬁ&OG–ëf⁄OG–ë~S[+.'},{craft={11,1}},'24'},{{'˜C¡I·«B@ou'},1,{'˚–ìƒNT  Î¡oG˘WiO,LBTÌ'},nil,'4','15'}}},
{{'˚˙’ÀV? ˆPŸWY[ÏÀhwG–òJÏ[ÏÀh Ì'},{{{'–ë'},7,{'ˇAPŸh…PÊ +K,B“W‡d.'},nil,'12'},{{'˛@o›]'},6,{'¿EiJRWZHwS]+J.'},{energy=-4,mood=5},'35'},{{'–ú⁄BiDe'},-2,{'˚˜IfJ]¸G–£‘ÀQwÁI]LBjYE.'},nil,'4'}}},
{{'˚˝Q-@“W{m}…N∆»—ç?¸'},{{{'–ßN∆,^Y*YdıOQ]O'},5,{'˜¡hLR@Oh.'},nil,'56'},{{'ˆƒOWMA'},2,{'˚–¢“! ˜ej^ H≈Wj HNÌ'},{stress=2},'3','4'},{{'–ØRQJ÷DVS]ı'},2,{'˚–£TG˜ÿT,ÚjTÌ'},nil,'24'}}},
{{'˚–£»e JUdOA oG¿Â ƒN=,Úd—ÑO ‘EÌ'},{{{'–ò!'},7,{'¿~MJR: ^CÂW{|=}^ ¯=·.'},{mood=8,energy=-6,stress=-5},'15'},{{'–ØdAd—ÑOLBIwi'},5,{'–¢LBÕ~JG–§= =Od—ÑOﬁ¯.'},{satiety=12,mood=5},'35'},{{'˘ ıı '},0,{'˚–òRAy,AÍiWHËÌ'}}}},
{{'˚˜ ‘OdEŒ YLQ÷A ¯G–ßH BMZF?¸'},{{{'¿FwÀhW¯Dÿ[«KeOh'},6,{'–ßPÊ»h¯B rOp[ﬁA,LAuw =OKE.'},nil,'14'},{{'¿FQEOWƒ≈j⁄'},4,{'{˙|˙=}p@Ohs˚ˆLRo¯ i &Ã]+G¿I[,RRhÌ'},nil,'2'},{{'˘Vi¡KX'},-3,{'˚ˆPTG–ØLBI@{|}«›KXÌ'}}}},
{{'˚–Ø B÷ {=|=~}G–ßOrBE≈G¿E‡F?¸'},{{{'–ß!'},6,{'–†—Ñ€d~R=,ÚLe.'},{mood=4},'1345'},{{'–õ“KoQﬁ&FW ~Z·'},4,{'tPByB÷:D‡SDVIIF,ÚÁI].'},nil,'4'},{{'–¢*Y«B÷'},-4,{'–õHB~@OhAOELL‡ZO^[.'},nil,'2','15'}}},
{{'˚tP{|}Ï“¡GÓ«^‘ÍJ? ˝+⁄Û,BKYÌ'},{{{'tiQMF'},8,{'˝“¡ zA zU¯Gt‡,«R[Oh.'},{energy=-6},'126'},{{'˛F $2^ z'},8,{'–ëP¡WI⁄OLp@Ow^Be.'},{cash=-2},'1'},{{'˘^‘Í'},1,{'˚˜KYWS]ıG–úO,RBj¡Ì'}}}},
{{'˚ˆBMÎoWZ‡ A¡ﬂHK~O? ˆ◊¡oWÎo,Bﬁ&OÌ'},{{{'–•WH…H-HR◊Xu'},6,{'˛S iÀG˚–•E‹OG–Ø {I|I}Ì'},{mood=3},'124'},{{'¿'},4,{'˚ˆ! –òBP¯V& ËÌ'},nil,'26'},{{'˜LT[K€ı'},5,{'˛*“K€OANG–õ‡«B&X,ÚB&XAÂz.'},{stress=-6},'35'}}},
{{'˚tiOw⁄N M—Ñ? ˙»e≈G‰AHEﬂ&ËB&Od*Ì'},{{{'˘¡'},9,{'–®M—Ñw⁄JG–õNU¯QNI[~ iI*T.'},{energy=-14,mood=3},'25'},{{'‰¡ ƒﬁMp $3'},6,{'–ìƒﬁQ M—ÑRT ƒYLQir^AyR√.'},{cash=-3},'6'},{{'˜ '},-2,{'˚–£ M—Ñ HË¸G˘Â¡RÍ{|}.'}}}},
{{'˚¿I[WH L—âOV√Ôı«N? –òJ ËUGÒEB+Ì'},{{{'–ò—â ı '},5,{'ˇIRﬂH =OAhjJ¯G–¢+KjËRÕJu.'},{mood=2},'16'},{{'–ú⁄L & ‘E'},4,{'˚ˆV&Ã]G–êQHQÿıAHƒı…ÿÌ'},nil,'4'},{{'–≠H Cf~ÔO?'},3,{'˝O,B¡h,BT@ MO.'},{mood=5},'35','4'}},'alone'},
{{'˚ÓAf^„*UGt¡D‡BÂF?¸'},{{{'˘›[ı'},6,{'˚ˇU¸G–òCI[p·=O.'},nil,'124'},{{'˜E»e≈,KPKB'},5,{'˜¡h,LQ-J¯ oPQHO.'},{mood=3},'356'},{{'ÓRp~&? tS]+'},7,{'ÙS] “K*∆GÓj=JWV ıÕ ¡.'},{stress=3},'26'}},'boss'},
{{'˚–ïJd B&J»—çE,B…Sd^„J?¸'},{{{'˜ —Ñ'},5,{'˚–¢Tj^W—çH APTGÒX i ÂFÌ'},{fame=1},'126'},{{'˜B:Qdp~'},4,{'˚–•FÁH-H…NT!¸'},{mood=3},'35'},{{'˘  '},3,{'˚ˆ &≈LD∆G–ñ*,DY[«B~ıhÌ'},nil,'4'}}},
{{'˚ˆIﬁAdEŒ ÿ+FWË=AJdEŒAI‡G˝SBF?¸'},{{{'ˆ'},4,{'˚–Ø {√h|√~u}WH  &BMO¸G–ìyÀCE.'},{craft={12,1}},'2'},{{'–ñe:R=dJË'},5,{'˚–ò E‡¸,B~Oh {|=}.'},nil,'135'},{{'˙√,QRPf'},4,{'t…¡∆ ’E,Q«¡∆BG˜N€.'},nil,'6'}}},
{{'˚˜IA ≈? ‰LPÂG–òPÂ:Q’~IÌ'},{{{'–ò ¡'},3,{'¿÷ ~…yG˙BHE∆R—äJBQfo·.'},{mood=5,energy=-3},'246'},{{'t[Fh'},6,{'t[ & ‘EWHA^J@ı…ı.'},{satiety=5},'135'},{{'–ØA Z∆«LIı'},1,{'˚–®≈? –êZ∆?¸ ˙ıhKV≈.'}}}},
{{'˚Ò]WO ‘X= €GÓKE@pyJ?¸'},{{{'ˇyWiQÕJFh'},8,{'ˆ‡EjAy»e“KELd*“Kƒ.'},{cash=-2},'12'},{{'–ê]uDVZ¡Ÿ'},2,{'˚–ê]u rO VP¡¸G˛¡K@Qz=.'},{mood=3},'35'},{{'–£  '},2,{'˚¿+Jo‹[ JiÌ'}}},'autumn'},
{{'˚–Ø {r|r~}j]JFhGˇIG–òJ^„FdÔFG–ßHBI⁄?¸'},{{{'˘V]*oudÊpy'},5,{'˜ﬁ&OpyGˇyBi+A‹OG–†“TdÔF.'},nil,'24'},{{'–£]*ouWÎR='},4,{'–ßPÊDfı {|=}^ H VN,ÚBÃA’.'},nil,'15'},{{'–ëÔFAN?'},7,{'˛JwCMUG˙IT J.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'˚–£Ô[o,BY*Y»VOÌ'},{{{'–£ŒKhF'},6,{'˚Ójy∆ Ë¯Gˇ‘ÀV„—âÌ'},nil,'1356'},{{'˜MZF M ÂF'},2,{'˚–£Ô[J¸G–¢IIAÏ=oC[O^ I.'},nil,'24'},{{'–ØAﬂHDVIIıu'},3,{'˚–£∆‹OGÓW=ÀWË=Ì'}}}},
{{'˚–ßHd ByJLÃ—âSw€?¸'},{{{'–õıÕ,QHwÿe'},5,{'˚¿I*TG–Ød {y|y~}AeLAı Î {z|z~}Ì'},nil,'126'},{{'˙'},5,{'˛€OAuAPG¿E—âOhpﬁ].'},{mood=2},'45'},{{'˛'},2,{'˚–êAL…N∆…XÌ'},nil,'6','1'}}},
{{'˚Ó»⁄A‡IÈUJuGÓ›[@J»ViS VY&Ì'},{{{'–ò ¡?'},5,{'˚˛ESG–Ø {HS@h|HS@~u}wjILDV{Ûh|Û~u}Ì'},{mood=4},'356'},{{'¿'},4,{'˚˘‡SG˝R◊hw]eÌ'},nil,'14'},{{'˜∆ÁKeÔ'},3,{'˚˝ ?¸'},nil,'2'}}},
{{'˚–ØB{|},A«zYGˆ·oCƒw~E,‹[ÀVY[-UÌ'},{{{'ˆFLQ~S[+F'},2,{'˚–¢*Y»ViDVS]+oÌ'},{cash=3,mood=2}},{{'˙MZFh'},6,{'˚ÒG–¢[ ‘FQo¸G–òB&À &rÿ.'},{satiety=25},'24'},{{'˙ı'},7,{'ÓCPYXJKE@G˛~œ…N∆.'},{cash=3,energy=-12},'2'}},'poor'},
{{'˚˛OBI@ı,‹ÿ[dPhKeG–ßH B]Ã]+o?¸'},{{{'–ò '},4,{'˚–Ø HËG˙U«AP:C”√&OWKeDOÌ'},nil,'2'},{{'–ò '},5,{'˚{ˇ|ˇ}G–¢PUV»e ÂF,›¯eHDOÌ'},nil,'14'},{{'˙Kf≈ –úEZ'},5,{'˚–ê^X‹ÏS?¸'},{mood=4},'35'}},'kids'},
}local bY={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}m.LIKE=bY
local cG={{'work',{'˙”√o'}},{'town',{'˙ÃEÕ'}},{'life',{'–†yEŒR ÎU'}},{'joke',{'¿'}},
{'gossip',{'–ßHÃ] ıÍ?'}},{'complain',{'tX@Fh'}},{'advice',{'˜EŒBO'}},{'praise',{'˜MZFÈT'}}}local cz={{' ‘E“K'},{' '},{'¡'},{'  '}}
local function aM(j)return j.cid..':'..j.name end
function m.temper(j)return j.tr or 1 end
function m.moodOf(j)local F=ao(j.cid*31+#j.name*7+j.slot,T()+77,10);return F<=3 and 1 or F<=7 and 2 or F<=8 and 3 or 4 end
local function bu(j)local o=z.Cities()[j.cid]
local G=az.econState and az.econState(o)return{npc=j,p=b.person,t=o,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=G and G.mult or 1}end
local function ch(o)local V,q=nil,1e9
local e,f=z.xy(o.cells[1])for w,l in ipairs(z.Cities())do
if l~=o and not l.ghost and l.cells[1]then local p,y=z.xy(l.cells[1]);local r=math.abs(p-e)+math.abs(y-f)+ao(w,T()+3,4);if r<q then V,q=l,r end end
end
return V
end
function m.fill(I,j)local i,o=E(I),z.Cities()[j.cid]if i:find('{o}',1,true)then
local l
for L,r in ipairs(am.townPeople(j.cid))do if r.name~=j.name and(not l or v(2)==1)then l=r end end
m.other=l and l.name
i=i:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(p,y)return'{o} '..(l and l.fem and y or p)end):gsub('{o}',(l and bi(l.name)or d('˜')))
end
if i:find('{w}',1,true)then local l=ch(o);i=i:gsub('{w}',l and z.title(l)or d('˛'))end
i=i:gsub('{h}',bi(b.person.name)):gsub('{m}',(az.mayor(o):gsub('%%',''))):gsub('{r}',W.craftName(j.craftId)):gsub('{p}',o.items and o.items[1]and z.product(o,1)or'')
return ab.say({i,i},{f=j.fem,c=j.cid})end
local function aO(c4,j,dc)local e,aD,bt=bu(j),{},{}for L,r in ipairs(c4)do
local I=type(r[1])=='table'and r[1]or r
local a=I~=r and r[2]if not(a and not bo[a](e))and not(I~=r and r[3]and r[3]~=dc)then
local s=I[1]or I[2]local H=#s*131+(s:byte(8)or 0)*7+(s:byte(-9)or 0)+(s:byte(14)or 0)local a_=false
for L,i in ipairs(m.seen)do if i==H then a_=true;break end end
bt[#bt+1]={I,H}if not a_ then aD[#aD+1]={I,H};if a or(I~=r and r[3])then aD[#aD+1]=aD[#aD]end end
end
end
local B=#aD>0 and aD or bt
if#B==0 then return''end
local k=B[v(#B)]m.seen[#m.seen+1]=k[2]if#m.seen>60 then table.remove(m.seen,1)end
return m.fill(k[1],j)end
m.pick=aO
function m.advice(j)local g,e,o=b.person,bu(j),z.Cities()[j.cid]
local B={}local function au(c6,cO)B[#B+1]={c6,cO}end
if(g.illness or 0)>0 then au('¬´–í—ã –±–æ–ª—å–Ω—ã. –°–Ω–∞—á–∞–ª–∞ –≤—Ä–∞—á –∏–ª–∏ –ª–µ–∫–∞—Ä—Å—Ç–≤–æ, –ø–æ—Ç–æ–º –≥–µ—Ä–æ–π—Å—Ç–≤–æ. –í –æ–±—Ä–∞—Ç–Ω–æ–º –ø–æ—Ä—è–¥–∫–µ –±—ã–≤–∞–µ—Ç –æ–¥–∏–Ω —Ä–∞–∑¬ª.','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(g.stress or 0)>60 then au('¬´–ù–µ—Ä–≤—ã —É –≤–∞—Å –Ω–∞—Ç—è–Ω—É—Ç—ã. –ë–∞–Ω—è, –ø—Ä–æ–≥—É–ª–∫–∞, —á–∞–π —Å —Ç—Ä–∞–≤–∞–º–∏. –ò –Ω–∏ –æ–¥–Ω–æ–≥–æ –ø–æ–¥–≤–∏–≥–∞ –¥–æ —Å—É–±–±–æ—Ç—ã¬ª.','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if g.energy<30 then au('¬´–õ–æ–∂–∏—Ç–µ—Å—å —Å–ø–∞—Ç—å –≤ –¥–µ—Å—è—Ç—å. –û—Ç–∫—Ä—ã—Ç–∏–µ –ø—Ä–æ—Å—Ç–æ–µ, –∞ –Ω–∏–∫—Ç–æ –Ω–µ –ø–æ–ª—å–∑—É–µ—Ç—Å—è¬ª.','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not e.job then au('¬´–ó–∞–≥–ª—è–Ω–∏—Ç–µ –≤ "–î–µ–ª–∞", –ø–æ—Ç–æ–º "–†–∞–±–æ—Ç–∞", –∏ –Ω–µ –≥–æ—Ä–¥–∏—Ç–µ—Å—å –ø–µ—Ä–≤—ã–º –º–µ—Å—Ç–æ–º: —Å –Ω–µ–≥–æ —É—Ö–æ–¥—è—Ç, –∞ –Ω–µ –Ω–∞—á–∏–Ω–∞—é—Ç —Å –Ω–µ–≥–æ –∂–∏–∑–Ω—å¬ª.','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if e.m>=9 and b.Items and not b.Items.hasItem(17)and e.heat<12 then au('¬´–ö—É–ø–∏—Ç–µ —Ç—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ –¥–æ –º–æ—Ä–æ–∑–æ–≤. –í —è–Ω–≤–∞—Ä–µ –æ–Ω–æ —Å—Ç–æ–∏—Ç —Å—Ç–æ–ª—å–∫–æ –∂–µ, –Ω–æ –≤—ã —É–∂–µ –∫–∞—à–ª—è–µ—Ç–µ¬ª.','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if g.housing=='none'then au('¬´–°–Ω–∏–º–∏—Ç–µ —É–≥–æ–ª. –ü–æ–¥ –∑–≤—ë–∑–¥–∞–º–∏ –∫—Ä–∞—Å–∏–≤–æ, –Ω–æ –∑–≤—ë–∑–¥—ã –Ω–µ –∑–∞–ø–∏—Ä–∞—é—Ç –¥–≤–µ—Ä—å¬ª.','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if g.cash>600 and not bo.boss(e)then au('¬´–î–µ–Ω—å–≥–∏ –≤ –∫–∞—Ä–º–∞–Ω–µ —Ö—É–¥–µ—é—Ç. –ü–æ–ª–æ–∂–∏—Ç–µ –≤ –¥–µ–ª–æ: –ª–∞—Ä—ë–∫ –Ω–µ–±–æ–ª—å—à–æ–π, –∑–∞—Ç–æ —Å–≤–æ–π¬ª.','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if e.job and(g.tenure or 0)>=0 and not g.hasRec then au('¬´–ü—Ä–æ—Å–∏—Ç–µ –ø–æ–≤—ã—à–µ–Ω–∏–µ –ø–æ—Å–ª–µ —Ç—Ä—ë—Ö –º–µ—Å—è—Ü–µ–≤ –∏ —Å —Ä–µ–∫–æ–º–µ–Ω–¥–∞—Ü–∏–µ–π. –ë–µ–∑ –Ω–µ—ë –≤–∞—Å —Å–ª—É—à–∞—é—Ç –≤–ø–æ–ª—É—Ö–∞¬ª.','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local k=b.Goods.tip(j.cid);if k then au(k,k)end end
local s=ch(o)if s then
local as=ae((az.meanWeeklyWage(s)or 20)*(az.econState(s).mult or 1))au('¬´–í –≥–æ—Ä–æ–¥–µ '..s.ru..' –ø–ª–∞—Ç—è—Ç –æ–∫–æ–ª–æ $'..as..' –≤ –Ω–µ–¥–µ–ª—é. '..(s.now>0 and'–î–µ–ª–∞—é—Ç —Ç–∞–º: '..b.lower(z.product(s,1))..'¬ª.'or'–ó–∞–≤–æ–¥–æ–≤ –Ω–µ—Ç, –∑–∞—Ç–æ —Ç–∏—Ö–æ¬ª.'),'"In '..s.en..' they pay about $'..as..' a week."')
if ao(j.slot,T(),2)==1 then at.record(s.id,'jobs',d(' $')..as..d('  ı'),j.name,false)end
end
local r=B[(T()+j.slot+#m.seen)%#B+1]m.seen[#m.seen+1]=-T()if#m.seen>60 then table.remove(m.seen,1)end
return d(r[1],r[2])end
function m.open(j)j.tr=j.tr or 1
am.selectedNpc=j
m.ask,m.said,m.list=nil,nil,nil
m.line=aO(bU,j,j.tr)b.err=nil;b.screen='talk_npc'end
am.openTalk=m.open
N.mods.social.openTalk=m.open
local function aX(g,cZ,c9)g.mood=_((g.mood or 60)+cZ,0,100);g.stress=_((g.stress or 0)+c9,0,100)end
local function cW(j,h)local a=at.addContact(j.name,j.role,j.cid,0);a.trust=_((a.trust or 14)-h,0,100)end
function m.say(j,ap)
local g=b.person
if g.energy<4 then b.err=d('ÓBJYj◊JK”S]E.');return false end
if not b.Week.spend(30)then return false end
g.energy=ad(0,g.energy-3)local aH,aG=j.tr,m.moodOf(j)local ac=bY[ap][aH]
local c=aM(j)if m.last[c]==ap and ac>0 then ac=ac-1 end
m.last[c]=ap
if ap=='complain'and aG==4 then ac=3 elseif aG==4 and ac>1 then ac=ac-1 elseif aG==1 and ac==1 then ac=2 end
local aB=({[0]=-2,4,7,10})[ac]m.said=nil
if ap=='joke'then
local X=v(100)<=30+(g.stats[5]or 5)*4+ac*9+(b.Goods and b.Goods.bonus('joke')or 0)m.said=aO(bV,j)m.line=aO(X and bW or b1,j)aB=X and 6+ac*2 or(aG==4 or ac==1)and-2 or 1
aX(g,X and 7 or-2,X and-6 or 2)elseif ap=='life'then
local h=m.known[c]or 0
if h<5 and j.trust>=cD[h+1]and(ac>0 or j.trust>=25)then
local cn=bX[h+1]m.known[c]=h+1
m.line=m.fill(cn[(ao(j.cid*7+j.slot,40+h,#cn))],j)aB=9
elseif h>=5 then m.line=d('ÓjV=OV—ç ÎQ÷^FG˜FA¡”TÈT.');aB=4
else m.line=aO(bn.life,j);aB=h==0 and 1 or 2 end
aX(g,3,-3)elseif ap=='advice'then m.line=m.advice(j);aX(g,2,-2)elseif ac==0 then m.line=aO(bn[ap],j);aX(g,-1,1)else
local ci=ap=='gossip'and b.Events and b.Events.news
if ci and v(4)==1 then m.line=d('˚˜? ')..ci..d('¬ª.')else m.line=aO(b_[ap],j,aH)end
if ap=='complain'then aX(g,2,-9)else aX(g,4,-3)end
end
if aB<0 then cW(j,-aB)else
local L,aY=am.bond(j,ae(aB*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not aY then b.err=d('˜S jËBJJu:K*“›HÈ∆”S].')end
end
if ap=='gossip'and ac>0 and m.other and v(8)==1 then
for L,a in ipairs(at.contacts)do if a.name==m.other and a.cid==j.cid then a.trust=ad(0,(a.trust or 14)-3);m.said=d('ÙS]w¡w HS,RÏÃ]+Js')..bi(a.name)..d(' -3ÁwPı.')end end
end
m.other=nil
if v(5)<=2 and m.askDay[c]~=T()then m.askDay[c]=T();m.question(j)end
return aB
end
function m.question(j,h)local e,B=bu(j),{}for w,r in ipairs(aT)do
if not r[3]or bo[r[3]](e)then local a_;for L,i in ipairs(m.seen)do a_=a_ or i==100000+w end;if not a_ then B[#B+1]=w end end
end
if h==nil and#B==0 then return end
local w=h or B[v(#B)]m.seen[#m.seen+1]=100000+w
if#m.seen>60 then table.remove(m.seen,1)end
m.ask=w;m.askText=m.fill(aT[w][1],j)end
m.questions=#aT
function m.answer(j,c)local r=aT[m.ask or 0];local p=r and r[2][c]
if not p then return false end
local g,a6=b.person,p[4]if a6 and(a6.cash or 0)<0 and g.cash<-a6.cash then b.err=d('˘V@&OKe.');return false end
return N.tx(function()local h,aH=p[2],tostring(j.tr)if p[5]and p[5]:find(aH,1,true)then h=h+3 end
if p[6]and p[6]:find(aH,1,true)then h=h-4 end
local a=at.addContact(j.name,j.role,j.cid,0)a.trust=_((a.trust or 14)+h,0,100)local db=a6 and ab.fx(g,a6,{n=j.name,f=j.fem,c=j.cid})or''m.said=nil
m.line=m.fill(p[3],j)..' '..d('˛ ')..(h>0 and'+'or'')..h..'. '..db
m.ask=nil
return true
end)end
local function cU(j)local g=b.person
if g.energy<10 then b.err=d('˘T ‘d 10dEN.');return end
if g.learnDay==b.elapsed then b.err=d('‰BSjEY @À.');return end
if not b.Week.spend(60)then return end
g.learnDay=b.elapsed;g.energy=ad(0,g.energy-7)local cY=W.gainCraft(g,j.craftId,j.trust>=55 and 3 or 2)local A=b.Jobs and b.Jobs.current
if A and A.craftId==j.craftId then A.weeklyPay=b.Jobs.effectivePay(g,A.basePay,j.craftId)end
am.bond(j,5)m.said=nil
m.line=W.craftName(j.craftId)..': '..(cY or W.craftLevel(g,j.craftId))..'/100. '..({d('˚–†M·p·=,DVSX]Ì'),d('˚–ï—â¡”G–ò —â¡Gˆ oPQ÷«BTÌ'),d('˚˝H o &jﬁ? –êW—çH A‡IÌ'),d('˚–ò÷? –•EG–≠Hj‡=Q„,R=Qz=Ì')})[T()%4+1]
end
local function cX(j)local g=b.person
if g.cash<4 then b.err=d('˘ $4.');return end
if not b.Week.spend(60)then return end
g.cash=g.cash-4;g.satiety=_((g.satiety or 50)+32,0,100);g.mood=_((g.mood or 60)+7,0,100)local L,aY=am.bond(j,13)
local cl=b.Items and b.Items.weeklyRoomRent(z.Cities()[j.cid])if cl then at.record(j.cid,'rent','$'..cl..d('/'),j.name,false)end
m.said=nil
m.line=not aY and d('–ï—â¡RÍRfG¿+T,ÚKƒpKe« I◊OK@.')
or({d('˜ J i„,RÏoB+J.'),d('tÕJpRfLRÍJWM Î¡ÃE.'),d('˝ORMZJu”TS”IG–ë*ıjNJA.'),d('˚ÓC~÷o? –¢[LCEÌ')})[T()%3+1]
end
local function cT(j)local g=b.person
if T()-(am.helpedDay[j.name]or-99)<14 then b.err=d('–≠HKƒ«[TAQiGt’ÍoCƒDf*.');return end
N.tx(function()am.helpedDay[j.name]=T();g.hasRec=true
if g.cash<15 then g.cash=g.cash+12 end
b.log(d('˛'),j.name..d(':K= rYe[¯.'))m.said=nil;m.line=d('˚˛KƒÔDVYGˇiıBXY¸G–†Ye[¯jAy.')
end)end
function m.give(j,n)local u,g=b.Goods,b.person
local c=aM(j)if T()-(m.gift[c]or-99)<7 then b.err=d('˙ÍQ[EADfı,L=V—çHjËQÿ.');return false end
local ac,aQ=u.liking(n,j.tr)
return N.tx(function()if not u.take(n)then return false end
m.gift[c]=T()local h=ac==0 and-2 or an(18,ae((5+aQ^0.5*2)*(ac==2 and 1.4 or 0.8)))local a=at.addContact(j.name,j.role,j.cid,0)a.trust=_((a.trust or 14)+h,0,100)m.list,m.said=nil,nil
m.line=m.fill(ac==2 and{'˚–≠H»⁄? ˙ÿ[  {=J|=J}!¸ t[EB&^ATVÂHLQ]Iﬁ@ıÁÃN.'}or ac==1 and{'˚˜y√,«BHX¸Gt ~ZAT:BHX,Ú iTdXLKƒS.'}
or{'˚–ê...By√¸Gt[EjIıA M—ÑWVVÎ &≈VË.'},j)..' '..d('˛ ')..(h>0 and'+'or'')..h..'.'if b.Family and b.Family.p and b.Family.p.n==j.name and h>0 then b.Family.p.love=_(b.Family.p.love+D(h/2),0,100)end
return true
end)end
local function bh()local j,g=am.selectedNpc,b.person
if not j or not g then b.screen='place';return end
j.trust=am.findTrust(j.cid,j.name);j.tr=j.tr or 1
local aG=m.moodOf(j)b.header(j.name,j.age..d(' . ¬∑ ')..j.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,j,aG==1 and 1 or aG==4 and 2 or nil)b.bold(134,72,am.friendTier(j.trust),220,20);b.text(360,75,j.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,D(328*_(j.trust,0,100)/100),8)b.text(134,120,j.trait,332,18);b.text(134,145,d('˜ ')..E(cz[aG]),332,17)
b.text(134,170,j.place..d('qj=JR ÎUs')..(m.known[aM(j)]or 0)..'/5',332,16)local f=210
if m.said then f=b.wrap(m.said,f,448,22,3)+4 end
if m.line then f=b.wrap(m.line,f,448,25,m.said and 4 or 6)+4 end
if m.ask then
f=b.wrap(m.askText,ad(f+4,300),448,26,5)+10
for c,p in ipairs(aT[m.ask][2])do b.btn(8,f,464,58,E(p[1]),function()m.answer(j,c)end);f=f+64 end
b.bottom(function()m.ask=nil end);return
end
if m.list then
local B=b.Goods.gifts()
b.bold(16,366,d('–ßHQ[+F?'),448,20)if#B==0 then b.wrap(d('˛+F«‡SG˝—ÑOW¯OWULdÊÕ≈›[ıA»Ô=,A M’ÃEÕB].'),396,448,25)end
for c=1,an(8,#B)do local q=b.Items.def(B[c]);b.btn(8+(c-1)%2*236,396+D((c-1)/2)*58,228,52,d(q[2],q[3]),function()m.give(j,B[c])end)end
b.bottom(function()m.list=nil end);return
end
f=366
b.text(16,f-2,d('ÙS],Qy:'),448,16)
for c,r in ipairs(cG)do b.btn(8+(c-1)%2*236,f+19+D((c-1)/2)*49,228,44,E(r[2]),function()m.say(j,r[1])end)end
f=f+219
local aq={{d('–£Œh rÂ'),cU},{d('˙fq $4W1…'),cX}}if b.Goods then aq[#aq+1]={d('t[+F...'),function()m.list=true end}end
if j.trust>=55 then aq[#aq+1]={d('¿EŒQi—â'),cT}end
local aU=b.Family
if aU and aU.p and aU.p.n==j.name then aq[#aq+1]={d('˜'),b.go('family')}elseif aU and aU.canCourt(j)then aq[#aq+1]={d('˜[UV¬∑ 2…W$4'),function()aU.court(j)end}end
local s=#aq>4 and 152 or 228
local bH=#aq>4 and 3 or 2
for c,p in ipairs(aq)do b.btn(8+(c-1)%bH*(s+4+(bH==2 and 4 or 0)),f+D((c-1)/bH)*49,s,44,p[1],function()p[2](j)end)end
b.bottom(function()b.open('place',3)end)end
local bZ={{{'˚{h},   ı , —ç  :  ${a}. ˛  ı ı,     . ˆ   ¸.'},
{'¿+¡ÚıW¡ ÿG˚ˇGˆBIG${a},L BT@…XG˙[…PÊKDfJ,DV·Ì'},{'˚˝E@p√z~WR=j^Ï·J¯L IPG‰AOP=IDT ${a}WPÊKDfJ”ﬁ&ıuÌ'}},
{{'˚–• ◊…i[^ zNU¯G–ßi[DVOhW DV‘G˘epX ${a}^KDfJÌ'},
{'˚–õKPÀ iLNƒeWÊD ›H…XA —ÑG${a},L ÿıGtƒﬁh?¸'}},{{'˚˘ıB—ä~ÁœGˆCiBzszÀARSEÕG˙Í ‘TWOVƒ≈L ${a}^ ]ÍÌ'},
{'˚¿”@J~u,KOBA G˝ ÂFWJ= ÂF,D∆ ƒ≈L ${a}^ ƒÌ'}},{{'˚–¢¡—âCPÊOGˆ—â +AZ,L MÃ "HETW—çHCF"G˘∆ ƒ≈L ${a}^ ozÌ'},
{'˚˝CUTG˛¡“],QH…H…O¡ﬂ&G${a}^ rULAÿ ƒﬁM,LQiË«N?¸'}},{{'˚ˇIjB=ﬂZeWj»eB=GtHp»e? –¢PF oV${a}W⁄B=Ì'},
{'˚–úeQ@JBOz^B@W»NPÃ]+s"–ñUouAAre"GtUW? –≠H ${a} ]Ì'}},{},}function m.request(bJ,b9)
local B=bZ[bJ.tpl or 0]if not B or#B==0 then return b9 end
local c=(#bJ.name+(am.lastReqDay or 0))%(#B+1)if c==0 then return b9 end
local i=E(B[c]):gsub('{h}',bi(b.person.name)):gsub('{a}',tostring(bJ.amt))return ab.say({i,i},{})end
m.pools={HELLO=bU,SAY=b_,BAD=bn,JOKE=bV,LAUGH=bW,SILENCE=b1,LIFE=bX,ASK=aT,REQ=bZ}
local function a8()m.askDay={};m.seen,m.known,m.gift,m.last,m.ask,m.line,m.said,m.list={},{},{},{},nil,nil,nil,nil end
N.reg('talk',{reset=a8,week_end=function()for c,q in pairs(m.gift)do if T()-q>30 then m.gift[c]=nil end end;m.askDay={}end,
extra=function()return{s=m.seen,k=m.known,g=m.gift}end,setExtra=function(e)a8();m.seen,m.known,m.gift=e.s or{},e.k or{},e.g or{}end,screens={talk_npc=bh},})
end
do
local b=N.V
local D,an,ad,ae,_=N.math.fl,N.math.min,N.math.max,N.math.round,N.math.clamp
local d,ao=b.L,b.roll
local z,az,at,W,ab,J,aW=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local x={w={},sold={},line=nil}
b.Goods=x
local v=ab.dice
local function E(I)return d(I[1],I[2])end
local function T()return b.elapsed or 0 end
local function bG()return b.year*12+b.current()end
local Z=J.catalog()local aV=#Z+1
local bp={{{'¿E≈B œM'},0.4,0.5,1,0,1,1,95,{'˜ +24. –ò  ı'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'‰ﬁMd~B&“AyG–ñ]›÷.'}}}},
{{'˝¡ '},0.7,0.8,2,0,1,1,55,{'˜ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'–ê'},1.0,1.4,4,1870,1,2,45,{'ˇ +2,  +4. ˘  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'˝—Ñ  ¡'},0.2,0.3,3,0,1,2,70,{'–ë +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'–¢ '},0.1,0.2,2,0,1,1,70,{'˘PÛ -9WXUAB:dEF -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'˝EMÏ—ÑO'},0.4,0.8,4,1860,1,2,75,{'˛ . –ò :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'ˇ^URB.'}}}},
{{'–ú¡  '},0.9,0.7,4,0,1,1,50,{'ˇ +3,  +10. –• '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'–ë '},1.2,1.0,5,0,1,2,65,{'˘ -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'˝rM^HM'},0.8,0.7,3,0,1,1,70,{'˘PÛ -20W’EV-4G–£EBT'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'‰E«^Xu L $3.'}}}},
{{'–¢  '},0.2,0.3,3,0,1,1,80,{'˘PÛ -10W’EV-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'˝ '},1.6,3.0,14,0,2,1,70,{'¿Y z‡^ 15%G¿PıDfı '},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{'–¢¡ ¡'},0.5,1.2,6,0,2,1,60,{'ˇi rV√zOG–õH zÀdÊK~'},{k='keep',n=30,made={8,9,28,29}}},{{'–ú '},0.3,4.0,9,0,2,2,55,{'˙ +10%. –ï¡  '},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{'ˆOPÈPA Lj¡A«.'}},made={9}}},
{{'–®¡YÛC~H'},0.1,0.2,8,0,2,2,45,{'˙ +6%,  '},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'ˇ'},0.6,1.5,4,0,2,1,75,{'˘PÛ -1ADfıG–õıÀR◊@FhAÃN'},{k='keep',n=50,wk={stress=-1},lose={8,{'ˇR◊hA…È‘ËG–ï & “.'}}}},
{{'–ë~C=€'},0.1,0.8,3,0,2,1,55,{'ˆ   +4  ı'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{'˛LJRÕYX'},0.2,0.2,7,1860,2,2,60,{'˙ +12%, 10 . –ßı  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'–ë+e∆^√'},0.3,0.4,5,0,2,1,65,{'˜ +2. –ò '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'trZJu,QMBJ ÕF “.'}}}},
{{'–ì'},1.8,8.0,16,0,3,2,45,{'˘ +3  ı,  . ˜ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'˜fQN„JA &GtH«A &.'}},made={24}}},
{{'–ì—Ñ'},7.0,20.0,34,1898,3,2,45,{'˛:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'ÙÍ+¡U'},5.0,14.0,30,1926,3,1,55,{'˛:  +3. ˘:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'–¢'},14.0,60.0,85,1951,3,2,60,{'˛:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'–® '},9.0,25.0,38,1870,3,1,50,{'˛€s$2.5ADfıW√EF -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'–®'},0.8,1.5,6,0,3,1,55,{'˘PÛ -2ADfıG¿Eœ@FRT'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'–úAB ‘’‹ r¡MB[.'}},made={24}}},
{{'–§'},1.1,1.6,32,1895,3,2,40,{'˜:  +2, $1  ı, ¡'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'–§HIjIJGˆQA M,Ú MdjAI.'}}}},
{{'¿'},2.0,5.0,8,1893,3,1,65,{'˛€s[K“z^ $1ADfıG–ë@O,AO'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'¿+AŸG–ëE‹IN¡.'}},made={16,15}},1975},
{{'–§ÿAÃ'},3.0,10.0,4,0,3,1,55,{'˛:  +1. ˜  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'–§ÿBE JFGÒ],L-ZB]MG–òJL-ZAy.'}}}},
{{'˝  '},3.2,9.0,2,0,3,1,40,{'˘ -3,  +3. –ï  $0.7  ı'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'˝A +…yÚﬁAURAT.'}},lose={1,{'˝j¡QK~G˝[AP¡h,«BMZ.'}}}},
{{'‰ƒ∆Vy'},0.1,0.1,24,1905,3,2,50,{'˜ +3,  -1. –õı '},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'ˆ HBEJWYHœ…yG–ßyjËDVX.'},city=2},made={14}}},
{{'–£'},1.0,3.0,5,0,3,1,65,{'–£ :  +12  ı,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'t€JBG–õÛG¿E HV zÛ.'}}}},
{{'–†€A ¡ H€'},1.5,2.0,5,0,4,1,70,{'˘ +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'˜√U ⁄’H'},0.3,0.3,3,0,4,1,60,{'–® ı —â: +20%. ˇ 12  ı'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'˜iﬁo*B‡H]['},0.6,0.8,7,0,4,1,55,{'–£¡ +1  ı, 12 . –ë -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'˛€U z‡U'},0.9,1.0,8,0,4,1,55,{'–õ  +1, 12 . ˘   ¡'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'˜]pYT'},1.4,1.5,12,0,4,2,45,{'¿ +1  ı, 14 . –£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'t@e=ÁUÔ'},0.7,0.9,5,0,4,1,60,{'˝ +1,  +4  ı. –ëı '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'˜QÚ] r¯ÈXuQ‘EUF.'}}}},
{{'–£‡Uﬂz+M'},0.8,1.0,9,1895,4,2,45,{'–≠ +1  ı, 12 . –ë¡ '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'Ó›PJ ~R^ËU JT.'}},made={23}}},
{{'¿o]Ío*'},0.3,0.4,3,1850,4,1,65,{'–†yM@ORKBfUÃE['},{k='now',fx={mood=2},guide=true}},{{'–úNIwHI –§XM'},0.3,0.3,4,0,5,1,70,{'ˇ +8  -6. ˛   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'–úNIRMZ~uÁIYG–•E“,BHY.'}}},1962},
{{'ˆ'},0.1,0.1,6,1936,5,1,70,{'ˇ +1  ı, 6 '},{k='keep',n=6,wk={health=1}}},{{'–† '},0.4,0.4,3,1840,5,1,65,{'ˇ +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'–£Yo*∆VMJ'},0.1,0.1,5,1860,5,1,70,{'˘PÛ -25W√EF -12'},{k='now',fx={stress=-25,energy=-12}}},{{'tEdEN'},0.1,0.1,6,1890,5,2,45,{'–ë +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'–ë  '},0.3,0.6,4,1865,5,1,80,{'ˇ +5. –©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'Ù√ﬁCP„≈'},0.2,0.3,2,0,6,1,80,{'–§‡≈ ƒ:DPÛ -2ADfıW12Df*'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'˝ —Ñ'},0.4,0.4,6,1900,6,1,60,{'˘ı  '},{k='keep',n=60,safe=true,made={7}}},{{'–¢'},0.8,1.3,7,1907,6,1,60,{'ˆ   +5  ı. –ë¡'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'–¢Pi ŸLŸ+G–≠HdJ SQfUBX@.'}},made={22,16}}},
{{'–ë ¯'},0.3,2.0,2,0,7,1,70,{'t[EG–ßPÊDfıpO'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'–ò'},0.5,1.2,4,0,7,1,60,{'˛ :  +6. ˆ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'–§—ÑE@…M'},0.3,0.6,7,0,7,2,45,{'t[EKB]G–•ƒM'},{k='gift',n=150,g=1,like='146',lose={2,{'–ßM”~u^ByFG–ß¡,«T.'}},made={17,25,16}}},
{{'˜P=dE'},0.1,0.1,30,0,7,2,40,{'˛ . ˙ +8%. ˇ '},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'–ëE”NŸ~uG–òJ ¡”NŸJ.'},city=2},made={5}}},
{{'–õP∆dO'},0.0,0.0,2,1860,7,1,80,{'Óœ@O MBfiG˙TBf'},{k='now',lottery=true,fx={}}},{{'¿„∆CU'},0.5,0.6,3,0,7,1,100,{'–úN=Ã’FGˆKƒÃE[wEË'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'–ìJ=BN*M'},0.2,0.3,2,0,7,1,100,{'–úN=Ã’FG˜f ¡DVı'},{k='gift',n=200,g=1,like='35',here=1}},{{'˝ '},1.5,1.6,5,0,7,1,100,{'–ú . ˜ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'˝ƒËTAEU'},0.1,0.2,9,0,7,1,100,{'–ú . ˙ +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{'–†Ê= MM'},0.6,1.0,8,0,7,1,100,{'–úN=Ã’FG–úNIDIÀh'},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ò∆d*Z'},0.4,0.4,6,0,7,1,100,{'–ú . ˇ +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'ˆ '},0.5,1.2,10,0,7,1,100,{'–ú . ˇ ,  +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'˜~TÚ'},0.2,0.2,7,0,7,1,100,{'–úN=Ã’FG˜ÂfUj@O'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'ˆeL iE≈'},0.8,0.8,4,0,7,1,100,{'–ú . ˘ +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'–•ƒ◊*∆ '},1.1,1.0,12,0,7,1,100,{'–úN=Ã’FG–ë—âATCX‘'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'ˆ rQMZXuAVJ¯G–£◊X.'}}}},
}local u,bq={},{}for L,h in ipairs(bp)do
local n=#Z+1
Z[n]={n,h[1][1],h[1][2],h[2],h[3],h[4],h[5],h[6]==1 and 1 or h[6]==5 and 7 or 3,nil,h[11]}h[10].dep,h[10].class,h[10].seen=h[6],h[7],h[8]u[n]=h[10];bq[n]=h[9]end
x.G,x.first=u,aV
local cA={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local bS=#bp
bp=nil
local cu={{'–ï'},{'˙'},{'˛'},{'˝'},{'–ê'},{'˛'},{'¿'},{'˜ '}}function x.dep(n)return u[n]and u[n].dep or cA[n]end
local c_=J.note
function J.note(n)return bq[n]and E(bq[n])or c_(n)end
local function bF(o,k)if k.made and o.now>0 then for L,r in ipairs(o.items)do for L,P in ipairs(k.made)do if r==P then return true end end end end
end
local function bO(o)local cd=o.cells[1]
for q=1,6 do local A=z.near and z.near(cd,q)or nil;if A and z.W(A)~=nil then return true,z.W(A)==0 end;if A and z.stream and z.stream(cd,A)then return true end end
end
x.wet=bO
function x.stock(O,q,ah)local o,k=z.Cities()[O],u[q[1]]if not o or o.ghost or b.year<q[7]or(q[10]and b.year>q[10])then return 0 end
if k.here then return O%10==k.here and 4 or 0 end
if bF(o,k)then return 6+O%4 end
if o.class<k.class then return 0 end
local S=z.Z(o.cells[1])local aw=k.seen-(o.class==1 and 22 or o.class==2 and 6 or 0)if k.south then aw=aw+(S==3 and 45 or S==1 and-22 or 0)end
if k.zone and S~=k.zone then aw=aw-40 end
if k.sea then local s,i=bO(o);aw=aw+(i and 45 or s and 10 or-35)end
if k.warm then local P=ah%12;aw=aw+((P>=4 and P<=9)and 25 or-35)end
if(ao(O*97+q[1]*13,5,100)+ao(O*89+q[1]*7,ah,100))/2>aw then return 0 end
return 1+ao(O+q[1],ah+9,4)+(o.class>=3 and 2 or 0)
end
local ce,dj=J.initTownState,J.unpackTownState
function x.restock(K)local ah=bG()if K.stock[0]==ah then return K end
local aY=ce(K.cid)for L,q in ipairs(Z)do
local n=q[1]if u[n]then K.stock[n]=x.stock(K.cid,q,ah)else K.stock[n]=ad(K.stock[n]or 0,aY.stock[n]or 0)end
end
K.cash=ad(K.cash or 0,aY.cash);K.stock[0]=ah;K.dirty=true
return K
end
function J.initTownState(O)local K=ce(O);K.stock[0]=nil;x.restock(K);K.dirty=false;return K end
N.mods.items_housing.initTownState=J.initTownState
local aQ=J.localPrice
function J.localPrice(o,q)local k=u[q[1]]if not k or not o then return aQ(o,q)end
local P=1
if k.here then P=o.id and o.id%10==k.here and 0.8 or 1.45
else
P=bF(o,k)and 0.65 or 1+(ao((o.id or 1)*53+q[1],8,31)-16)/100
if o.class==1 and not bF(o,k)then P=P*1.12 end
if k.south then P=P*(z.Z(o.cells[1])==3 and 0.6 or z.Z(o.cells[1])==1 and 1.6 or 1)end
end
if b.Events and b.Events.priceMult then P=P*b.Events.priceMult(o,q[1])end
return ad(1,ae(q[6]*P))end
function x.payout(o,n)local q,k=Z[n],u[n]local g=J.localPrice(o,q)
if not k then return ad(1,D(g*0.55))end
if k.here then return ad(1,D(g*0.8))end
local aE=k.n and x.w[n]and _(x.w[n]/k.n,0.2,1)or 1
return ad(1,D(g*(k.keepPrice and 0.75 or 0.5)*(k.keepPrice and 1 or aE)))end
function J.sell(O,n)local g,q,o=b.person,Z[n],z.Cities()[O]
if not g or not q or not o or o.ghost or not J.hasItem(n)then return false end
local K=aW.swapActiveTown(O)local as=x.payout(o,n)if(K.cash or 0)<as then return false,d('ˆ MV~≈DOKe')end
return N.tx(function()if n==1 then g.rations=g.rations-1 elseif n==2 then g.meds=g.meds-1 elseif n==7 then g.tent=false
else x.take(n)end
g.cash=g.cash+as;K.cash=K.cash-as;K.stock[n]=(K.stock[n]or 0)+1;K.dirty=true
return true
end)end
local cL=J.buy
function J.buy(O,n,b5)local X,aN=cL(O,n,b5)local k=u[n]if X and k and not b5 and k.n and(J.bag[n]or 0)==1 then
x.w[n]=k.n
if k.start then ab.fx(b.person,k.start,{})end
end
return X,aN
end
function x.take(n)local h=J.bag[n]or 0
if h<=0 then return false end
J.bag[n]=h>1 and h-1 or nil
x.w[n]=h>1 and u[n]and u[n].n or nil
return true
end
function x.use(n)
local g,k,q=b.person,u[n],Z[n]if not k or k.k~='now'or(J.bag[n]or 0)<=0 then return false end
if k.fx.satiety and g.satiety>=96 and not k.fx.mood then b.err=d('ˆ .');return false end
return N.tx(function()x.take(n)local o=''if k.lottery then
local F=v(1000)local bP=F<=2 and 250 or F<=12 and 40 or F<=50 and 10 or F<=143 and 3 or 0
o=bP>0 and ab.fx(g,{cash=bP,mood=bP>=10 and 12 or 5},{})..d(' ˘ !')or ab.fx(g,{mood=-1},{})..' '..({d('–úiGˇHd€Ô ‘E.'),d('˘V@÷XRT ¯—ÑœG˝LA.'),d('ÓIdOBI@‹A“S.')})[v(3)]
else
o=ab.fx(g,k.fx,{})if k.risk and v(100)<=k.risk[1]then o=o..' '..ab.fx(g,k.risk[2],{})..' '..E(k.risk[3])end
if k.kids and b.Family then local h=0;for L,c in ipairs(b.Family.atHome())do c.bond=_(c.bond+k.kids,0,100);h=h+1 end;if h>0 then o=o..d(' ˛OAAH.')end end
if k.guide then
local B,e,f={},z.xy(b.hero)for w,a in ipairs(z.Cities())do if not a.ghost and a.cells[1]and a.cells[1]~=b.hero and not at.visited[w]then local p,y=z.xy(a.cells[1]);B[#B+1]={math.abs(p-e)+math.abs(y-f),w}end end
table.sort(B,function(p,y)return p[1]==y[1]and p[2]<y[2]or p[1]<y[1]end)
for c=1,an(2,#B)do
local a=z.Cities()[B[c][2]]at.record(B[c][2],'jobs',d(' $')..ae((az.meanWeeklyWage(a)or 20)*(az.econState(a).mult or 1))..d('  ı'),d('o]Ío*'),false)at.record(B[c][2],'rent','$'..J.weeklyRoomRent(a)..d('/'),d('o]Ío*'),false)
o=o..(c==1 and d(' ˇ: ')or', ')..z.title(a)end
if#B>0 then o=o..'.'end
end
end
x.line=d(q[2],q[3])..'. '..o
b.err=x.line
return true
end)end
local function dh(n,a7)if(J.bag[n]or 0)>0 then return'bag'end
if u[n].home and a7 and(a7[n]or 0)>0 then return'home'end
end
local function cV()local a,g=z.S(b.hero),b.person
if not a or g.housing=='none'or g.homeCid~=a then return nil end
local K=aW.activeTownId==a and aW.activeTownData or aW.swapActiveTown(a)return K and K.locker
end
function x.bonus(ax)local h=0
for n,r in pairs(J.bag)do if r>0 and u[n]then h=h+(u[n][ax]or 0)end end
return an(h,30)end
function x.has(ax)for n,r in pairs(J.bag)do if r>0 and u[n]and u[n][ax]then return true end end return false end
function x.liking(n,aH)local k=u[n]return k.like and k.like:find(tostring(aH),1,true)and 2 or(n+aH)%5==0 and 0 or 1,Z[n][6]
end
function x.gifts()local B={};for n,r in pairs(J.bag)do if r>0 and u[n]and u[n].g then B[#B+1]=n end end;table.sort(B,function(p,y)return Z[p][6]==Z[y][6]and p<y or Z[p][6]>Z[y][6]end);return B end
function x.tip(O)local o=z.Cities()[O]
for L,q in ipairs(Z)do
local k=u[q[1]]if k and k.here==O%10 then return d('˚–ë , : '..b.lower(q[2])..'. ˆ      ¸.')end
end
end
local di={}function x.week(g,cf)local a7,aa,a3=cV(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local o=z.city(b.hero)local cc,P=b.heat(b.hero),b.current()local A=b.Jobs and b.Jobs.current
for n=aV,#Z do
local k=u[n]
local U=k.k~='now'and dh(n,a7)if U then
local c0=not(k.hot and cc<24)and not(k.cold and cc>0)and not(k.hands and not(A and(A.load or 1)>=2))and not(k.water and not(o and bO(o)))and not(k.home and not a7)if c0 then
for c,I in pairs(k.wk or{})do aa[c]=aa[c]+I end
if k.craft and(k.craft[2]<=2 or T()%(k.craft[2]*7)<7)then a3[#a3+1]=k.craft[1]end
if k.bad and v(100)<=k.bad[1]then ab.fx(g,k.bad[2],{});b.log(d('ˆ—â'),E(k.bad[3]))end
end
if U=='bag'then
local cS=k.lose and v(100)<=k.lose[1]and not(k.lose.city and(not o or o.class<k.lose.city))and not(b.jailed and b.jailed())
if cS then x.take(n);b.log(d('ˆ—â'),E(k.lose[2]));if cf then cf.note=E(k.lose[2])end
else
x.w[n]=(x.w[n]or k.n or 50)-1
if x.w[n]<=0 then
x.take(n)b.log(d('ˆ—â'),d(Z[n][2],Z[n][3])..(k.dep==4 and d(':›ﬁ&TL‹[TBf.')or n and k.warm and d(': .')or k.dep==5 and d(':pYﬁXu.')or d(':‹ÎXB]¡.')))
end
end
end
end
end
g.mood=_((g.mood or 60)+_(aa.mood,-5,7),0,100);g.stress=_((g.stress or 0)+_(aa.stress,-7,5),0,100)if aa.health>0 then W.heal(g,an(2,aa.health))end
g.energy=_(g.energy+_(aa.energy,-8,8),0,100);g.satiety=_((g.satiety or 50)+_(aa.satiety,0,14),0,100)
local a=aa.cash+(x.cents or 0)local cr=a>=0 and D(a)or-D(-a)x.cents=a-cr;g.cash=ad(0,g.cash+cr)for c=1,an(2,#a3)do if W.craftLevel(g,a3[c])<45 then W.gainCraft(g,a3[c],1)end end
local ah=bG()for c in pairs(x.sold)do if tonumber(c:match('^%d+:(%d+)'))~=ah then x.sold[c]=nil end end
end
local bb,c5=W.stepEnergy,W.illnessRisk
function W.stepEnergy(g,a)local G=bb(g,a);if(J.bag[aV+10]or 0)>0 then G=math.ceil(G*0.85)end;return G end
function W.illnessRisk(g,ax)local F,dg=c5(g,ax)local P=b.current()if(P==12 or P<=2)and((J.bag[aV+11]or 0)>0 or x.has('warmth'))then F=ad(1,F-2)end
return F,dg
end
function x.used(O)local B,o,ah={},z.Cities()[O],bG()if not o or o.ghost then return B end
for c=1,o.class+1 do
local n=aV-1+ao(O*41+c*17,ah+3,bS)for L=1,bS do local k,q=u[n],Z[n];if k.k=='keep'and k.n>=30 and not k.here and q[6]>=5 and b.year>=q[7]and not(q[10]and b.year>q[10]+25)then break end;n=n>=#Z and aV or n+1 end
local aM=O..':'..ah..':'..n
if not x.sold[aM]then x.sold[aM]=nil;local bz;for L,l in ipairs(B)do bz=bz or l.id==n end;if not bz then B[#B+1]={id=n,key=aM,pr=ad(1,ae(Z[n][6]*(0.3+ao(n+O,ah,20)/100))),dud=ao(n*3+O,ah+1,100)<=22}end end
end
return B
end
function x.buyUsed(O,Y)local g,q,k=b.person,Z[Y.id],u[Y.id]if g.cash<Y.pr then return false,d('˘V@&OKe')end
if(J.bag[Y.id]or 0)>0 then return false,d('–¢MA—âjAyjVÂF.')end
if not k.home and(W.curWeight(g)+q[4]>W.maxWeight(g)or W.curVolume(g)+q[5]>W.maxVolume(g))then return false,d('˘Q—âOhAdÔ.')end
return N.tx(function()g.cash=g.cash-Y.pr;x.sold[Y.key]=1
if k.home then local K=aW.swapActiveTown(O);K.locker[Y.id]=(K.locker[Y.id]or 0)+(Y.dud and 0 or 1);K.dirty=true
elseif not Y.dud then J.bag[Y.id]=1;x.w[Y.id]=ad(4,D(k.n/2))end
b.err=Y.dud and d('˛€A—â”@J~u^…N,È¡^ JUG¿E[¯jË«^÷.')or k.home and d('˝zTL‹IzT^ I⁄UV(˚–ñ*¡¸).')or d('tÊXs—â¡QÀ.')
return true
end)end
local function c8()local O,o,g=z.S(b.hero),z.city(b.hero),b.person
if not O or not o then b.screen='place';return end
local K=x.restock(aW.swapActiveTown(O))b.header(d('–ú'),d('–ë ')..W.curWeight(g)..'/'..W.maxWeight(g)..d(' , ')..W.curVolume(g)..'/'..W.maxVolume(g)..d('  ¬∑  $')..(K.cash or 0))
local aC={{},{},{},{},{},{},{},{}}for L,q in ipairs(Z)do
if b.year>=q[7]and((K.stock[q[1]]or 0)>0 or J.hasItem(q[1]))then local B=aC[x.dep(q[1])];B[#B+1]=q end
end
local c7=x.used(O)aC[8]=c7
x.d=x.d or 1
for c=1,8 do
local e,f=8+(c-1)%4*117,68+D((c-1)/4)*45
b.btn(e,f,113,41,E(cu[c])..' '..#aC[c],function()x.d=c;b.page=1 end)if c==x.d then b.ink(e+5,f+35,103,4)end
end
local bk=aC[x.d]if#bk==0 then
b.wrap(o.ghost and d('t≈CNsH@Bı[«w].')or d('ˆﬂH»h¯VÕuCHG˘ÛÈ]CP]S…~WAKƒSÃEÕQ≈Kƒ.'),190,444,26)
end
local p,y=b.pager(634,#bk,5)for c=p,y do
local f=162+(c-p)*93
b.card(8,f,464,88)if x.d==8 then
local Y=bk[c];local q=Z[Y.id]b.bold(16,f+5,d(q[2],q[3]),300,19);b.text(318,f+7,d(' $')..J.localPrice(o,q),146,16,true)b.text(16,f+28,J.note(Y.id),446,16)
b.text(16,f+58,d('P=WÊ ÔI÷'),320,16)b.btn(344,f+46,126,40,d('˝ $')..Y.pr,function()local X,P=x.buyUsed(O,Y);if not X then b.err=P end end)else
local q=bk[c];local n=q[1]local bI,bm,bj,k=J.localPrice(o,q),K.stock[n]or 0,J.hasItem(n),u[n]
local da=k and(bI<=q[6]*0.8 and d('qK¡“]')or bI>=q[6]*1.25 and d('qwES'))or''b.bold(16,f+5,d(q[2],q[3]),270,19)b.text(288,f+7,q[4]..d('  ¬∑ ')..q[5]..d(' ')..da,178,16,true)b.text(16,f+28,J.note(n),446,16)
local aE=bj and k and k.n and x.w[n]b.text(16,f+58,(bm>0 and bm..d(' .')or'')..(aE and d(' . ')..aE or bj and d(' ')or''),120,16)local cj=k and k.k=='now'if bj and cj then b.btn(138,f+46,100,40,d('¿'),function()x.use(n)end)
elseif bm>0 and not q[9]and not cj then
b.btn(138,f+46,100,40,d('˘ '),function()local X,aN=J.buy(O,n,true);b.err=X and d('˝zTL‹IzT^ I⁄UV(˚–ñ*¡¸).')or aN
end)end
if bj and not q[9]then b.btn(241,f+46,114,40,d('¿ $')..x.payout(o,n),function()local X,aN=J.sell(O,n);b.err=not X and(aN or d('˘ .'))or nil end)end
if bm>0 then b.btn(358,f+46,112,40,d('˝ $')..bI,function()local X,aN=J.buy(O,n,false);b.err=not X and aN or nil end)end
end
end
b.bottom(b.go('place'))end
local function a8()x.w,x.sold,x.cents,x.d,x.line={},{},0,1,nil end
N.reg('goods',{reset=a8,week_end=x.week,extra=function()local i={};for c in pairs(x.sold)do i[#i+1]=c end;return{w=x.w,s=i,c=ae((x.cents or 0)*100)}end,setExtra=function(e)a8();x.w=e.w or{};for L,c in ipairs(e.s or{})do x.sold[c]=1 end;x.cents=(e.c or 0)/100 end,
screens={shop=c8},})
end
