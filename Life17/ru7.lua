local y=L17
do
local a=y.V
local I,Y,z,V,L,bd=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local b=a.L
local x,G,K=a.World,a.Hero,a.Scene
local U=K.dice
local function T(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
local s={}a.Odds=s
local v
local function bz()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
v=bz()function s.get()return v end
local function a3()local d=a.person;if d and d.name then local ap=(d.birthY or 0)*400+(d.m or 1)*31+(d.day or 1);if v.w and v.w~=ap then v=bz()end;v.w=ap end;if not v.b and d and d.stats then v.b={};for c=1,6 do v.b[c]=d.stats[c]or 5 end end;return v.b or{5,5,5,5,5,5}end
function s.s(c)local d=a.person
local j=d and d.stats and d.stats[c]or 5
if not d then return j end
if c~=5 and(d.energy or 50)<20 then j=j-1 end
if c<=3 and((d.illness or 0)>=2 or d.inj)then j=j-2 elseif(d.illness or 0)==1 and c<=2 then j=j-1 end
if c<=2 and(d.satiety or 50)<15 then j=j-1 end
if(c==4 or c==6)and(d.stress or 0)>=80 then j=j-1 end
return L(j,1,10)end
local bK={{'fist',1,5,{'Ğ¢ÁÛdÃT'},{'ØáRğ&^CpUï'}},{'pack',1,6,{'öõ'},{'êÓtAÿÁ 10 FLÃíÍ'}},
{'glare',1,7,{'Ğ¢Á '},{' õ ÿ: +12'}},{'wind',2,5,{'ö*CO'},{'eI×Jÿzp8ğYGDAß'}},{'hard',2,6,{'Ğ—'},{'XUC×Cè'}},
{'nine',2,7,{'ş '},{'*CJDÁKDèFJiÍ'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'ÌOCCLA jZäTôZ'}},{'duck',3,7,{'Ğ£Á'},{'yRğõ ØÁdÿ'}},{'trace',4,5,{'Ğ‘Ö&=V'},{'ôÚDd@Cp10'}},
{'learn',4,6,{'Ğ‘ '},{'rÁBJDKÚhBJBDè'}},{'law',4,7,{'Ğ—Pã j]'},{' ÿCJqzAØÁK@'}},
{'charm',5,5,{'ş '},{' õ ÿ: +10'}},{'trade',5,6,{'Ğ¢hVd^T'},{'BDõKÿÁswİõ D'}},{'name',5,7,{'Ğ“ '},{'teDIJDÁKÚhBJBDè'}},
{'eye',6,5,{'Ğ“-'},{'LTí Jä ñ'}},{'sense',6,6,{'Ğ¨tCD×'},{'pfWØõKLA×Cè'}},{'deft',6,7,{'ù'},{'LJ~APKpUïIß'}},
}s.PERK=bK
function s.has(dp)return v.k[dp]==true end
function s.level()a3();return v.l,v.x,40+v.l*30,v.f end
function s.xp(j)if not a.person or not a.person.alive then return end
a3();v.x=v.x+z(0,V(j))while v.l<18 and v.x>=40+v.l*30 do
v.x=v.x-(40+v.l*30);v.l=v.l+1;v.f=v.f+1
local N=b('Ğ£ ')..v.l..b('! ĞœêÓÔåVCO[ûşQüFûĞ Sü.')a.log(b('ú'),N);s.said=N;v.up=1
end
end
function s.canLearn(f)if v.k[f[1]]then return false,b('Ğ£ .')end
if(a.person.stats[f[2]]or 0)<f[3]then return false,b('ù: ')..a.lower(G.statNames()[f[2]])..' '..f[3]..'.'end
if v.f<1 then return false,b('ùzñV OHĞ˜sÁKV+G@.')end
return true
end
function s.learn(f)local ah,B=s.canLearn(f);if not ah then a.err=B;return false end
return y.tx(function()v.k[f[1]]=true;v.f=v.f-1;v.up=nil;a.log(b('ú'),b('ùVCO[')..T(f[4])..'.');return true end)end
local cT={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'şBuÿtq'},{'Ğ—'}}
function s.nick()local d,ax=a.person,1
for c=2,6 do if d.stats[c]>d.stats[ax]then ax=c end end
local aw=a.Street and a.Street.get()or{};local cW=a.Ring and a.Ring.get()or{}if(cW.w or 0)>=8 then return b('Ğ‘ø')elseif(aw.rep or 0)>=50 then return b('Ğ“ ø')elseif(aw.jobs or 0)>=12 then return b('Ğ¢')end
return T(cT[ax])end
local cS={{''},{'ÔeÌ×D'},{''},{''},{''},{''}}local function aR(ae,br,dt,dm)local j,aj=ae,{}for r,w in ipairs(br)do
local t,Q=w[1],w[2]if w.k then t,Q=(s.s(w.k)-5)*w.w,cS[w.k]end
t=V(t);j=j+t
if t~=0 then aj[#aj+1]={t,Q,#aj}end
end
table.sort(aj,function(o,O)if bd(o[1])==bd(O[1])then return o[3]<O[3]end;return bd(o[1])>bd(O[1])end)return V(L(j,dt or 3,dm or 92)),aj
end
s.calc=aR
function s.why(aj,j)local p={}for c=1,Y(j or 3,#aj)do p[#p+1]=T(aj[c][2])..(aj[c][1]>0 and' +'or' -')..bd(aj[c][1])end
return table.concat(p,', ')end
local function bh(e)return a.Politics and a.Politics.getFame(e)or 0 end
s.fame=bh
function s.fameWord(e)local j=bh(e)return j>=50 and b('f wIõİ')or j>=15 and b('EfæVhK*')or j>-15 and b('fÚAÉ]õ')or j>-50 and b('EfæVhKe')or b('f wIİÒ')
end
function s.caught(e,ae)local d,p=a.person,x.Cities()[e or 0]local aw=a.Street and a.Street.get()or{cop={},heat={},rep=0}local dn=a.Street and a.Street.heat(e)or 0
local k=bh(e)return aR(ae,{{((p and p.d and p.d.safe or 5)-5)*4,{'LãRæî'}},
{dn/4,{' ÿ'}},{aw.cop[e or 0]and-18 or 0,{'Dã Õ@'}},{k<0 and-k/6 or-k/10,k<0 and{']&Ûq'}or{'uJ&Ûq'}},{-G.craftLevel(d,24)/8,{''}},{-(aw.jobs or 0)/4>-8 and-(aw.jobs or 0)/4 or-8,{''}},
{s.has('trace')and-10 or 0,{'Ö&=V'}},{(G.trait(d,'scar')and 5 or 0)+(G.trait(d,'lame')and 4 or 0),{'oU]ReD'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function s.talk(e,ae,dK)local d=a.person;local k=bh(e)
return aR(ae,{{k=5,w=5},{k=4,w=1},{k/4,k<0 and{']&Ûq'}or{'uJ&Ûq'}},{s.has('charm')and 10 or 0,{' '}},{(dK or 0)/3,{''}},{a.Items and a.Items.hasItem(4)and 4 or 0,{'õ'}},
{G.trait(d,'scar')and-4 or 0,{''}},{G.trait(d,'record')and-4 or 0,{''}},},3,95)end
function s.scare(e,ae)local d=a.person;local k=bh(e)return aR(ae,{{k=1,w=4},{k=5,w=2},{-k/3,k<0 and{']&Ûq'}or{'f&SõKuá'}},
{(a.Street and a.Street.get().rep or 0)/3,{'  ø'}},{G.craftLevel(d,24)/8,{''}},{G.trait(d,'scar')and 6 or 0,{''}},{s.has('glare')and 12 or 0,{'Á '}},},3,95)end
function s.fight(ae,dw)
local d=a.person
return aR(ae,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{G.craftLevel(d,24)/4,{''}},{d.inj and-15 or 0,{''}},dw},4,94)end
function s.run(ae)return aR(ae,{{k=3,w=4},{k=2,w=4},{G.trait(a.person,'lame')and-20 or 0,{''}}},5,95)end
function s.sneak(ae)return aR(ae,{{k=3,w=5},{k=6,w=3},{s.has('soft')and 12 or 0,{' '}},{G.trait(a.person,'lame')and-8 or 0,{''}}},5,95)end
function s.prey()local d=a.person
return V(L(100-(s.s(5)-5)*9-(s.s(1)-5)*6-(s.s(6)-5)*4-G.craftLevel(d,24)/3-(a.Street and a.Street.get().rep or 0)/2+(G.age(d)>=60 and 20 or 0),20,190)*(s.has('sense')and 0.6 or 1))
end
function s.hit(j)return U(100)<=j end
local cP=3
function s.cap(c)local av=G.age(a.person)local j=Y(10,a3()[c]+cP)if c<=3 then j=j-z(0,I((av-42)/8))elseif c==6 then j=j-z(0,I((av-55)/10))end
return z(2,j)end
local function b5(c,aq,j)a.log(j>aq and b('Ğ ')or b('Ğ“'),G.statNames()[c]..': '..aq..' â†’ '..j..'.')end
function s.grow(c,b1)local d=a.person
if not d or not d.stats then return false end
local aq=d.stats[c];v.d[c]=C()if aq>=s.cap(c)then v.p[c]=Y(v.p[c],60);return false end
v.p[c]=v.p[c]+z(1,V(b1))if v.p[c]>=100 then v.p[c]=0;d.stats[c]=aq+1;b5(c,aq,aq+1);return true end
return false
end
function s.sink(c,b1)local d=a.person
local aq=d.stats[c]v.p[c]=v.p[c]-b1
if v.p[c]<0 then
if aq>2 then v.p[c]=70;d.stats[c]=aq-1;b5(c,aq,aq-1);return true end
v.p[c]=0
end
return false
end
function s.step(c)local d=a.person
local av=G.age(d)
local j=(12-d.stats[c])*0.9
if c<=3 then j=j*(av<30 and 1.2 or av<45 and 1 or av<60 and 0.65 or 0.4)end
if(d.illness or 0)>0 or d.inj then j=j*0.4 end
return z(1,V(j))end
local bx={{{'Ğ“  '},{'Ğ“&MfIN×HÙBp~ZDKtOø.'},16},
{{'Ğ‘ÍRãÃæ*Ø'},{'÷uAMAZsEÜFMC qO.'},18},{{'Ğ¢Oäç'},{'Ğ¢AíRFUÁ+ ç.'},14},
{{'ıOAAjØ'},{'Ğ˜ÅBĞRQÚÖHĞ¢NIi]UFjr.'},8},{{'Ğ¢PJÈ+Ãã'},{'ö&JòïH÷oÏòìFÆM uNÏÒ.'},8},
{{'ùõÊBøË'},{'÷* ÏKÔ&=^ABGZHşGRÁ ÑÆr&=^ Bq.'},8},}function s.train(c)local d=a.person
if v.t==C()then a.err=b('ùBÍYdPS[JDKEë');return false end
if d.inj and c<=3 then a.err=b('÷]MBÔSCJ.');return false end
if d.energy<bx[c][3]+10 then a.err=b('ùz^HöSw.');return false end
if d.stats[c]>=s.cap(c)then a.err=b('Ğ­ÆqÅ=QHşMCßELNP.');v.d[c]=C()end
if not a.Week.spend(60)then return false end
return y.tx(function()v.t=C();d.energy=d.energy-bx[c][3]local j=s.step(c)if c==4 then v.bk=v.bk+1 end
if c<=2 then d.satiety=z(0,d.satiety-5)end
s.xp(3);s.said=T(bx[c][2])..(s.grow(c,j)and' '..G.statNames()[c]..b(' Á!')or'')
return true
end)end
function s.read(j)v.bk=v.bk+(j or 1)end
function s.knows()local d=a.person
local j=z(s.s(4)*10+(s.has('trade')and 15 or 0),s.s(4)*6+Y(40,v.bk*2),G.craftLevel(d,9)*2+30,G.craftLevel(d,11)*2+30)return j>=70 and z(5,45-V((j-70)*0.8))or nil
end
function s.guess(j,dG)local E=s.knows()if not E then return nil end
local bo=j*(100+(a.roll(dG or 1,977,2*E+1)-E-1)/2)/100
local w=bo>=400 and 50 or bo>=80 and 10 or bo>=20 and 5 or 1
return z(1,V(bo*(100-E/2)/100/w)*w),z(2,V(bo*(100+E/2)/100/w)*w)
end
function s.birthday(d)local av=d.age or G.age(d);a3()local function X(c,bk,df)if av>=bk and(av-bk)%df==0 then
if C()-(v.d[c]or 0)<60 and U(2)==1 then a.log(b('Ğ“'),G.statNames()[c]..b('[Yi~D^AN= JO.'));return end
if d.stats[c]>2 then local aq=d.stats[c];d.stats[c]=aq-1;b5(c,aq,aq-1)end
end
end
X(1,46,4);X(2,48,4);X(3,50,5);X(6,58,6);X(4,74,6)end
local function aO(d)if not d.alive or not d.stats then return end
a3()if(d.illness or 0)>=2 then s.sink(1,12);s.sink(2,18)end
for r,E in ipairs(d.ail or{})do if(E.s or 1)>=2 then s.sink(2,6);s.sink(1,4);break end end
if d.satiety<12 then s.sink(1,8)end
for c=1,6 do if d.stats[c]>a3()[c]and C()-(v.d[c]or 0)>(c<=3 and 70 or 180)then s.sink(c,c<=3 and 5 or 2)end end
end
local cZ={{'ÃFØFGFf fõÒ'},{'YGDFÍD×FXC'},{'jçFTÈFãFwÈ+'},
{'èCVİF]UCø@FÁ'},{'q èC~TqõKAèC]Øõ'},{'LTA JF@CÌ'}}local function de(n)local d=a.person
local bU=G.statNames()for c=1,6 do
a.card(8,n,464,70)a.bold(18,n+5,bU[c]..' '..d.stats[c],190,19)a.text(206,n+7,d.stats[c]>=s.cap(c)and b('')or b(' ')..s.cap(c),90,16)a.text(300,n+7,T(bx[c][1]),166,15,true)
a.box(18,n+32,270,12);a.ink(20,n+34,I(266*L(v.p[c],0,100)/100),8)a.text(18,n+48,T(cZ[c]),272,14)a.btn(300,n+28,166,39,d.stats[c]>=s.cap(c)and b('À')or'+'..s.step(c)..'%',function()s.train(c)end)n=n+72
end
a.wrap(s.said or b('Ğ Rs@F1 fHĞ¢QEÛzKUFXÖ+AXY.'),n+2,444,20,2)
end
local function da(n)local d,bU=a.person,G.statNames()local o,O=a.pager(610,#bK,6)for c=o,O do
local f=bK[c];local bY=v.k[f[1]]a.card(8,n,464,62,function()s.learn(f)end)if bY then a.box(11,n+3,458,56);a.box(12,n+4,456,54)end
a.bold(20,n+7,(bY and'â— 'or'â—‹ ')..T(f[4]),270,20)
a.text(296,n+9,bY and b('')or bU[f[2]]..' '..d.stats[f[2]]..'/'..f[3],168,16)a.text(20,n+35,T(f[5]),440,16)n=n+66
end
end
local function c4()local d=a.person;local dq,W,bW,bP=s.level()a.header(b('Ğ '),s.nick()..b(' ÇG@I')..dq..b(' Â·  ')..W..b('  ')..bW)
a.box(16,72,448,14);a.ink(18,74,I(444*Y(W,bW)/bW),10)a.wrap(b('úKØõKJ~FQçFiAHĞ£G@I~áqzYÓOH÷uYÈ[')..bP..'.',94,444,21,2)
a.tabs({b('Ğ¢èOGç'),bP>0 and b('Ğ£: ')..'+'..bP or b('Ğ£')})if a.filter==1 then de(208)else da(208)end
a.bottom(a.back)end
y.reg('odds',{reset=function()v=bz();s.said=nil end,week_end=aO,
extra=function()return v end,setExtra=function(W)v=bz();for c,t in pairs(W or{})do v[c]=t end end,deal_cards=function(bf)bf[#bf+1]={b('Ğ S[G@I')..s.level()..(v.f>0 and b(' Â·WVCO!')or''),function()s.said=nil;a.open('train',v.f>0 and 2 or 1)end}end,
screens={train=c4},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,_,aC,G,S,K=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not K then return end
local U,cE=K.dice,K.say
local h={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=h
local cQ={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local cO={{'ö'},{'ù'},{'÷Ñ„'},{'ı'},{'Ğ—'},{'Ğ'},{'ö'},{'Ğ›'}}
local function T(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
function h.kidAge(c)return I((C()-c.b)/365)end
local function a2(W)return a.year-W.by end
local function b4(Q,aD)local N=Q:match('%S+$')or''if a.ru then
local ae=N:gsub('Ğ°$','')
if ae:match('Ğ¾Ğ²$')or ae:match('ĞµĞ²$')or ae:match('Ñ‘Ğ²$')or ae:match('Ğ¸Ğ½$')then N=aD and ae..'Ğ°'or ae end
local ch=N:match('^(.*)ÑĞºĞ¸Ğ¹$')or N:match('^(.*)ÑĞºĞ°Ñ$')if ch then N=ch..(aD and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return N
end
h.surname=b4
local function bC()local d=a.person;return d.housing~='none'and d.homeCid==x.S(a.hero)and x.S(a.hero)or nil end
function h.together()return h.p and h.p.st>=2 and h.p.cid==x.S(a.hero)end
local function bv()local M={};for r,c in ipairs(h.kids)do if not c.away then M[#M+1]=c end end;return M end
h.atHome=bv
K.ext.love=function(r,t)if h.p then h.p.love=L(h.p.love+t,0,100);return b('Ğ‘ÌÜI')..(t>0 and'+'or'')..t..'.'end end
K.ext.bond=function(r,t,o)local c=h.kids[o.k or 0];if c then c.bond=L(c.bond+t,0,100);return c.n..b('[ÌÜI')..(t>0 and'+'or'')..t..'.'end end
K.ext.kidcraft=function(r,t,o)local c=h.kids[o.k or 0];if c then c.craft=t end end
K.ext.kidedu=function(r,t,o)local c=h.kids[o.k or 0];if c then c.edu=z(c.edu or 1,t)end end
K.ext.away=function(r,r,o)local c=h.kids[o.k or 0];if c then c.away=true end end
function h.canCourt(ao)local d=a.person
return not h.p and ao.trust>=45 and G.age(d)>=18 and math.abs(ao.age-G.age(d))<=20
end
function h.court(ao)local d=a.person
if not h.canCourt(ao)then return false end
if d.cash<4 then a.err=b('ùBNR×ÁWéÓ$4.');return false end
if not a.Week.spend(120)then return false end
return y.tx(function()d.cash=d.cash-4
local ah=U(100)<=20+ao.trust/2+(d.stats[5]or 5)*4-(G.trait(d,'scar')and 8 or 0)if not ah then
K.ext.tr(d,-4,{n=ao.name})a.Social.lastLine=cE({'{n} UÒ[ûĞœÉRËA*HÀDIìäÜôUÒüHşÃBøQFN êë'},{n=ao.name})
d.mood=L((d.mood or 60)-6,0,100)return true
end
h.p={n=ao.name,f=ao.fem,cid=ao.cid,by=a.year-ao.age,role=ao.role,craft=ao.craftId,love=35,st=1,seen=C()}a.log(b('÷'),ao.name..b('[N×CØOë'))K.push('love_first',{n=ao.name:match('^%S+')or ao.name,f=ao.fem,c=ao.cid})
a.screen='scene'return true
end)end
local function bS(dE)local f=h.p
if not f then return end
local j=f.n
h.p,h.due,h.want=nil,nil,false
for r,u in ipairs(aC.contacts)do if u.name==j then u.trust=Y(u.trust or 14,25)end end
a.log(b('÷'),j..': '..dE)
end
local function cg(aD,a_,Q)local J,B=a.day,a.current()local c={n=Q,f=aD,b=C()-a_*365,by=a.year-a_,m=B,d=Y(J,28),bond=a_>0 and 35 or 60,done=a_,edu=1}h.kids[#h.kids+1]=c
h.due,h.want=nil,false
a.log(b('÷'),b('ö&rCNItI')..Q..'.')
return#h.kids
end
local function cA(aD,i)return T((aD and cO or cQ)[(i-1)%8+1])end
local function cu(aD,bk)for i=0,7 do
local j,b7=cA(aD,bk+i),false
for r,c in ipairs(h.kids)do b7=b7 or c.n==j end
if not b7 then return j end
end
return cA(aD,bk)
end
local function dN()return{{{'Ğ“İI+Ìø+Ç$40'},function(d,o)if d.cash<40 then a.err=b('ù $40.');return false end
h.p.st=3
for r,u in ipairs(aC.contacts)do if u.cid==x.S(a.hero)then u.trust=L((u.trust or 14)+6,0,100)end end
return K.fx(d,{cash=-40,mood=25,stress=-20,fame=10,love=18},o)end,{'Ğ“OD ÏR ìQFÁÿBAÁíL^ÄFGWòé+Gy.'}},
{{'Ğ fÄPÒR×Á Ç$5'},function(d,o)if d.cash<5 then a.err=b('ù $5.');return false end
h.p.st=3
return K.fx(d,{cash=-5,mood=18,stress=-12,love=14},o)end,{'Ğ§óVOsq&Ş^FÉN=MAòÔHÀ~ZÚM u Ãç.'}},
{{'Ğ•ÿÁÚêP'},{love=-8},{'ûĞ¥*Fâ€”æVhK{n}Hâ€” Ğ¯ {Q|Q} ÊAJü.'}},}end
K.add({love_first={must=true,t={'ö Á'},x={'öRòpfFBïÏÄFàBf^AÑ„]oH{n} JTqzEî {c}FEUDEpáCJdAEFÍESÒHùB OÆÉKŞÿPÒ.'},
o={{{'ÀGYåEï'},{love=8,mood=14,stress=-10},{'ûşEjJüFâ€”&TMAiuHÙBEéCÍY.'}},{{'Ğ fTÊECÁFT t'},{love=12,stress=-6},{'{n}&zAÉ~YKÛH÷ËCÃeCTMÎIË Áç.'}},
{{'Ğ '},{love=10,mood=16},{'÷*ÚG^RËÅMHöiLMFTsU.'}}}},wedding={must=true,t={'÷'},x={'{n} DK ãpAVhSFÉuJq[ûĞœiÁ T&rHşq+ìä]rFğü.'},o=dN},
quarrel_money={t={'Ğ Vh E@'},x={'ùBDXCUH{n} {SM|SM}sBJj[ûĞ£Wf İIÉYSÒHĞ¢i~I]FßEDK?ü'},
o={{{'÷tIALSÊt'},{love=7,stress=4,craft={11,1}},{'ùòÕäUCXÛB DGÅM.'}},{{'úÊ$10WBD×'},{cash=-10,love=10},{'{n} XBÜÁKfF~*C{İM|İM}sERrÁ.'}},
{{'Ğ¥ÏIïõ'},{love=-14,stress=-4,mood=-8},{'şïI~M^fHĞ§OIoÎI×ÁFÓX.'}}}},quarrel_time={t={'Ğ¢WCqzZ'},x={'Ğ£ó ÜR*+JH{n}WáqzÍEìQHûĞ¯WCE=HĞ¯ÅEFÆJVoqõ& ×ÅMü.'},
o={{{'úDPdjBZ'},{love=14,stress=-10,energy=10},{'Ğ¦Q+@IOÍEÉ^ÎHĞ­ÆAEDr.'}},{{'úÑŠOFJAÍEJ~'},{love=2,stress=3},{'{n} çqUHùEMÆÁ CLw^ApõãÚMë'}},
{{'ûù ü'},{love=-12,mood=-5},{'Ğ˜ÅJØFÉ]MH÷QAXBEe.'}}}},partner_ill={t={'Ğ–'},x={'{n} {jXQ|jXQ}[uæhFKLHû÷ËEŞÁüFâ€”æVhK{y|]}äGzÕ.'},
o={{{'ÀÊJBÇ$9'},{cash=-9,love=12},{'öJÅGÄMÚGçFÏäf Z.'}},{{'÷UIeËAËZ'},{energy=-28,stress=8,love=15,craft={12,1}},{'ùBUõWñI&MHöiêCÏÌF.'}},
{{'À]İÒFÆŞÁ'},{love=-15,mood=-6},{'ÀGHùE{n} {jLO|jLOÛ}FÆoe^RYH÷Î=T.'}}}},partner_offer={t={'Ğ¥*Ct'},x={'{n}sNKÄ[VKDR DNÕõF@A*FÓNÔ+wøWBÃZ yøCDJÈHûĞ¯WCL=FwòTü.'},
o={{{'ûÀÖF&Jõü'},{cash=26,love=4,stress=8},{'ĞœwøRi^ApTCAÄHÀÄBòë'}},{{'ûúü'},{love=8,mood=6},{'ÀÄELqÓpQçCDH{n} {~Q|~Q}WBO IßFrW.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {è^|è^}HùE×ŞğWCEJ~.'}}}},partner_day={t={'ÙìdP'},x={'ùBDXCPNIACH{n} {]^Ò|]^f}ä~oK óNwZ[LOCòÔFT&ÍYd@?'},
o={{{'şÜÊLØG Ç$7'},{cash=-7,love=14,mood=10},{'Ğ£MHÀñ[ÑÆs@FàBÔRNÔCLh^Ä.'}},{{'Ğ§tÓoPÒFÆjÌ'},{love=5,mood=4},{'ûĞ¯ êC{j|jÛ}Fâ€”&Ád{n}Hâ€” ÀGDEj~QÎIü.'}},
{{'ûş@ILç?ü'},{love=-6,mood=3},{'÷AjÌHúÏÚZRÁ-ìAjòV.'}}}},leaving={must=true,t={'ÀDRMT'},quiet=true,x={'Ğ§rYô DKsïHûĞ¯WCõFâ€”æVhK{n}Hâ€” ÀGDEwIØÓOàEUHşCàBiZü.'},
o={{{'ÀGåÜPÒ'},function(d,o)if h.p and U(100)<=40+(d.stats[5]or 5)*4 then h.p.love=32;h.p.seen=C();return b('Ğ§rYôRNÏÒWBTÑ„HĞ­ÆL=O+JFAiuBÑÆ]Uë')end
bS(b('ißCÉtë'));d.mood=z(0,(d.mood or 50)-25);d.stress=L((d.stress or 0)+18,0,100)return b('şïIjáfIHĞ¢ jáqõFàBè@.')end},
{{'ÀZñIytArYô'},function(d,o)bS(b('JDMÄIL-uG.'));d.mood=z(0,(d.mood or 50)-15)return b('ùBDôøAiVh^AELYHÀÖğRVr.')end}}},
expecting={must=true,t={'ùfğzß'},x={'{n}ğNÁKq ÃÕäVhKÉJHı Î@A^ARwFJ ÿÁ&SUFÓsZCñÓDôze.'},
o={{{'úİIAìøÊpÕ'},{love=14,mood=22,stress=-8},{'÷Î=AOÚDMHöiLDMA ~U.'}},{{'÷J DNåXQ'},{love=10,energy=-12,craft={4,4}},{'ıXQITUdIãHĞ—PEèT.'}},
{{'ÀoPÒFÆDJe'},{love=12,stress=-6},{'ûĞœÉêüFâ€”æVhK{n}Hö×ÁğİdÍë'}}}},born={must=true,t={'Ğ˜'},x={'ùñFQ+hhFéCABïõHÀ~Z oFì&NSFÆ{Í|Á} J^AÉVrHúDMÎIoÊ.'},
o=function(r,o)local M={}for i=0,1 do
local j=cu(o.f,(o.i or 1)+i*3)M[#M+1]={{j,j},function(d)cg(o.f,0,j);d.mood=L((d.mood or 60)+25,0,100);if h.p then h.p.love=L(h.p.love+10,0,100)end;return b('Ğ¢NIsZCtI')..j..b('H÷ÊğÌ+Y OÆÉU.')end}
end
return M
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şÌÈ+hhFQÖÈCGPFqøÊæÛH{n}F{m} UFÉ~oKpfWGe[{y|]} OKÃÈ+G×äNSES.'},
o={{{'ÀYÊóDÃ@KAP'},function(d,o)if d.cash<25 then a.err=b('ùBAAYWéÓ$25.');return false end
d.cash=d.cash-25
local i=cg(o.f,o.m,o.n);h.kids[i].craft=6
d.mood=L((d.mood or 60)+18,0,100)return cE({'Ğ§NÖ fÅG×ÚMHĞ§NÖsB{n} {Ş^|Ş^}[ûĞ RfsZBtIQ?ü Ğ‘AAYBuÄI $25.'},o)end},
{{'Ğ£:RiÿÁWC~V'},{stress=5},{'ÀG× Be+DÏÅELHöWCuNÏÄ.'}}}},k1={t={'À '},x={'{n} DSFNfIBq ìOÏF~oKpãÓAÃ ~TzÃÕ.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§UCBAqAÃçHÀ~Z ÿÁ JsqøP.'}},{{'şÊA{ËZ|Ë}'},{bond=5,mood=12},{'{n} {Á|Û}sEãpA{Ø^|Ø^}ÅEr Ûyõ[Á.'}}}},
k3={t={'ùñe+TQ'},x={'{n}æhKAVÁKfWCEOFBŞDEoZHşEBMFEJBÿÁsMë'},
o={{{'Ğ‘ÊBJZ Ç$10'},{cash=-10,bond=8,energy=-14},{'öJÅoMRÅMÆLïÅËHĞ£Q.'}},{{'şÊTDE&ç'},function(d,o)if(d.meds or 0)<1 then a.err=b('Ğ›TDBU.');return false end;d.meds=d.meds-1;return K.fx(d,{bond=8,stress=6},o)end,{'ı JU {n} {Ş^|Ş^}ÅEjJHĞ›RŞWBUë'}},{{'úÊräÉP'},{energy=-30,stress=14,bond=10},{'Ğ¢AeHùBUÁõ {n} {Ï|ÏÛ} RfWBFAÔWCQ^ÄIEL.'}}}},
k5={t={'À'},x={'ûÀñr&XøCÉØU? ÀñrsdGU? Àñr Wf ME@Í?ü {n} jØÁK*RŞV Bu=äpT+ÁK~U.'},
o={{{'úÊp'},{bond=10,energy=-8,kidedu=1},{'ùBoøÊÎZR&ËAjMÄ.'}},{{'ÀoÊÈC~U'},{bond=9,mood=8},{'Ğ¢NIdÌøB]UFÆXøCoXñ@.'}},{{'ûöJDF]ü'},{bond=-5},{'{n} {Á|Û}&JÊ&Î=HúA~MA~e.'}}}},
k7={t={'Ğ¨'},x={'{n} {ÔG|ÔGÛ} R ÃHĞ£SQITM[oÑ„Q]dÎTF~óAAOAuÒR $8HĞ˜òDILàzZFeCìsQõ.'},
o={{{'÷uJI X Ç$8'},{cash=-8,bond=6,kidedu=2},{'öÅNÔ+@I{n} {oÁ|oÛ}ğÖğ~e[{~M|~M} ZF àEÉ.'}},{{'Ğ£åZBEJ'},{energy=-16,bond=12,kidedu=2},{'Ğ‘i^AEUHÀN×CVEEûãü.'}},{{'ÀDILàzED'},{bond=-4,cash=4},{'{n} fTzYä~oK= rFÆÁK OT.'}}}},
k9={t={'Ğ  '},x={'Ğ—B+ {g} -ÆÕSHûú&Ë Be+LÁHúÚAÉtHúğzD*SüHÀÁR ÑÆrdtRğ~e.'},
o={{{'ú'},{bond=14,mood=10,cash=-3},{'ÀB]MAĞ“@JZHúğSdÕ.'}},{{'ùA *+h'},{bond=2,energy=-5},{'{n} YKWr T+@HĞ“@JRGäQzFÆLO.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢AdÈHöËWCPMEØCûLrü.'}}}},
k11={t={'Ğ§ '},x={'÷VOÅoÁ {v} BHÀX]dÃíãFX@EJSFB{y|]}&~oKÉóVPFBRVZ.'},
o={{{'ötC~J~Ê&VOT'},{bond=12,energy=-14,trust=4},{'ıRN&VO {Ë|Ë}WfMRËR=G.'}},{{'ÙPå$4äLVhS'},{cash=-4,bond=6},{'öOÎ[ãAò&Î=+×çF~JdXU.'}},{{'ù'},{bond=-10,stress=4},{'{n}ğßCÉ{LMÒ|LMf}HĞ­ÆÉYÓAÆFÆûÉ{J|JÛ}ü.'}}}},
k13={t={'ûöiOÍEÉLOUü'},x={'şïIjáìFB+HùBïAT[ûùCYSüH{n} {ÔG|ÔGÛ} BYÓUEANIDwUÒR+.'},
o={{{'ÀYÏILsïIÏõ jÄÕ'},{bond=10,mood=8},{'Ğ§NÖ f jÄíïÏfI ÄJ@ÈATAAoZ.'}},{{'úDåÚ'},{bond=4},{'ı éÏ {n} {ÔQ|ÔÛ} {Ë|Ë}ä{TM|TM}[ûĞ¨BOÍü.'}},{{'÷İIïIÅUQ'},{bond=-12,craft={4,1}},{'Ğ¢NIzïAAzJVJ.'}}}},
k15={t={'ı '},x={'{n} DKRËAYeEGDHûĞœÉLBèPHĞ£SQIMSFDN VÁFBWC]õHĞ¢iT {ÔJ|ÔJ}?ü'},
o={{{'Ğ£SdMCÇ$45'},{cash=-45,bond=10,kidedu=3},{'ÀÄB ^ÿBoYKE=ËHö TZÅGBEq@ë'}},{{'öİI&×Á rw'},function(d,o)
local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
local c=h.kids[o.k or 0];if c then c.craft,c.lv=ax,z(12,I(au*0.5))end
return K.fx(d,{bond=12,energy=-8},o)end,{'ÀNqdJ~BÔBo×HöiLD^AÁWBeCt.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n}W=Qõ {Y^|Y^} XFBLZ {TM|TM}[ûĞ‘ÅÄÊæUü.'}}}},k18={t={'Ğ§rYô sï'},x={'{n} {ê^|ê^}RÿHĞœMFÓOäKË+G× {|Û}HûĞ¯ğÅÄPHÀJØü.'},
o={{{'şÊ$30WB*'},{cash=-30,bond=14,away=1,mood=-4},{'ÀÖ ÁHöiÿÁsXEMFéCŞDErÑ„h.'}},{{'úİIA~DS'},{bond=8,away=1,mood=-6},{'şZBDMEÓf.'}},{{'ÀŞåÜPdZ'},{bond=-2,mood=4},{'{n} {ÜMÒ|ÜMf}HĞ§rYô DKL GPõFuJÈ.'}}}},
k_letter={t={'À  {g}'},x={'ÀñN DMRGH{n}ÅzEJ~FEZPCRZWBEA DG&JqUF*iòÔ.'},
o={{{'úUåÌÈÅÄZ'},{bond=8,stress=-8},{'öi~QA]ÄÊADGçHöEtIDJOø.'}},{{'ÀÎÊ$10'},{cash=-10,bond=7},{'Ğ§NÖ wøs@AïÏÄ[ûıACMü.'}},{{'ÀÊæÜ'},{bond=10,mood=14,energy=-5},{'{n} {oM|oM}WBBdA{LO|LOÛ}RÁFÆoQ.'}}}},
k_help={t={'ÀZÿIKU'},x={'{n} ÛÁKpDX yïHûĞ¢i{h^|h^} @RÎr]øÊUHùCLü.'},o={{{'À'},{cash=24,bond=4,mood=8},{'ÀoOÊTMÎIÃFrsP.'}},{{'öİIßEp'},{cash=4,bond=9,mood=10},{'Ğ§+^AELe.'}}}},
kin_ill={t={'Ğ¢QÍJBsZ'},x={'û{n}ğXUH÷JqzEüHöJRæîC{c}ğNÁK@ANÁ.'},o={{{'ÀÎÊ$20WBJ'},function(d,o)if d.cash<20 then a.err=b('ù $20.');return false end;d.cash=d.cash-20;h.cure(o.n,92);d.mood=L((d.mood or 60)+4,0,100)end,{'Ğ§NÖW=QõÅoB~áT[{n} éC{ÃUÒ|ÃUÒ}&RJZHĞ—]SFåU.'}},
{{'ÀÎÊTD×'},function(d,o)if(d.meds or 0)<1 then a.err=b('Ğ›TDBU.');return false end;d.meds=d.meds-1;h.cure(o.n,80)end,{'ÀÎíBUCHö&SMAT.'}},
{{'ùÄPFÆo=UCLZ'},function(d,o)h.cure(o.n,55);d.stress=L((d.stress or 0)+10,0,100)end,{'ûÀ~Zü *CVHĞ¢ßEÌeë'}}}},kin_parcel={t={'ÀÎísZ'},x={'Ğ¯ÿFuS+TõH{n} {Lê^|Lê^}R@FjÈCeAAjÄÕ[ûùÎFÉÑyZHĞœWC=Èü.'},
o={{{'ùUIeAJ'},{rations=2,mood=14,stress=-8},{'úósÌCÃàHĞ¢CÉqU.'}},{{'úJå ~z$8äÄ'},{rations=2,cash=-8,mood=16,stress=-10},{'ş@A{n} {İM|İM}FBÄE{SM|SM}&Î=.'}}}},
kin_help={t={'şZBŞ^fIá'},x={'{n}ÅzYGFAÑÆ]DJqUHö yøCoÄT[ûĞ¢ DKGÓLN=óFì ÆÁ *ü.'},
o={{{'ÀÎÊ$12WBGõ'},{cash=-12,mood=10},{'Ğ¢ NI{WÍ|WÁ}Ú øUË.'}},{{'ÀŞåÎ=+Lñ'},{energy=-5,stress=3},{'ÀñOòBNäéóHĞ£óRËÚZÅoLİ.'}}}},
kin_dead={must=true,t={'Ğ§Á]dJT'},x={'{n}HÀÄEoE LØOrFTRÁReHö yïCKVøBKDGEM:RiJòõFàBòM@ç.'},
o={{{'ÀÊŞDSdÇ$10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ à^iDEßCõFrRiMHı+JTM -Æ×Á.'}},{{'Ğ—  '},{mood=-16,stress=4},{'÷BhQBGeFEyø.'}}}},
kin_house={must=true,t={'ıõ  '},quiet=true,x={'Ğ YSQ+ßCUHù~oRæîC{c}ÅN=M õ[Z NIqHöÏAzì FßEOÆÉÔYK]Dè.'},
o={{{'úDåZ&'},function(d,o)S.addProp(o.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'ùBÎC~UAqÍEGDHÀÎ=Rs@øÊU.'}},{{'ÀGÊAİI@'},function(d)d.cash=d.cash+120;d.mood=z(0,(d.mood or 60)-8);return'+$120'end,{'ÀÕPQIuÿMWCÃåyõ.'}}}},
})function h.cure(j,c3)for r,c in ipairs(h.kin)do if c.n==j then c.sick=U(100)>c3 and C()+20+U(30)or nil end end
end
function h.weekCost()local u=0
for r,c in ipairs(bv())do local o=h.kidAge(c);u=u+(o<7 and 2 or o<16 and 3 or 1)end
return u
end
function h.weekIncome()
local f=h.p
if not f or f.st<2 then return 0 end
local cl=false
for r,c in ipairs(bv())do if h.kidAge(c)<3 then cl=true end end
local dM=_.meanWeeklyWage(x.Cities()[f.cid])or 20
return cl and 0 or z(1,V(dM*0.2))end
local cU={1,3,5,7,9,11,13,15,18}
local cV={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function aO(d,af)if not d.alive then return end
local f=h.p
local a5,cx=h.weekCost(),h.weekIncome()d.cash=d.cash+cx
local bZ=Y(d.cash,a5);d.cash=d.cash-bZ
if af then af.family=(af.family or 0)+cx-bZ end
if bZ<a5 then
for r,c in ipairs(bv())do c.bond=z(0,c.bond-3)end
if f then f.love=z(0,f.love-3)end
d.stress=L((d.stress or 0)+6,0,100)if af then af.note=b('şUWCP^Ep=äu.')end
end
if f then
local cw=C()-(f.seen or 0)local ck=f.cid~=x.S(a.hero)if cw>21 or(ck and cw>10)then f.love=z(0,f.love-(ck and 3 or 2))elseif f.st>=2 and f.love<90 then f.love=f.love+1 end
if f.love<=12 and K.push('leaving',{n=f.n:match('^%S+')or f.n,f=f.f,c=f.cid})then return end
if f.st==2 and f.love>=75 and not f.asked and h.together()and K.push('wedding',{n=f.n:match('^%S+')or f.n,f=f.f})then f.asked=C();return end
if f.asked and C()-f.asked>120 then f.asked=nil end
end
if h.due and C()>=h.due and(not f or h.together())then
h.due=nil
if K.push('born',{f=U(2)==1,i=U(8)})then return end
h.due=C()end
for i,c in ipairs(h.kids)do
local o=h.kidAge(c)for r,H in ipairs(cU)do
if o>=H and c.done<H and not c.away then
c.done=H
if o<=H+1 and K.push('k'..H,{n=c.n,f=c.f,k=i})then return end
end
end
end
if C()<h.gap then return end
local aa={}if h.together()then for r,N in ipairs(cV)do aa[#aa+1]={N,{n=f.n:match('^%S+')or f.n,f=f.f}}end end
for i,c in ipairs(h.kids)do
if c.away and h.kidAge(c)>=18 then aa[#aa+1]={(c.bond>=60 and d.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=i}}end
end
for r,c in ipairs(h.kin)do
if not c.sick then
local X=a2(c)>=62
aa[#aa+1]={X and U(2)==1 and'kin_ill'or U(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=d.home}}end
end
if#aa>0 and U(3)==1 then
local E=aa[U(#aa)]if E[1]~=h.last and K.push(E[1],E[2])then h.last=E[1];h.gap=C()+26+U(24)end
end
end
local function du(d)local f=h.p
if f and h.want and not h.due and h.together()and f.love>=50 and(f.f and true or false)~=(d.sex==2)then
if z(f.f and a2(f)or 0,d.sex==2 and G.age(d)or 0)<45 and U(4)==1 then
h.due=C()+250+U(25);h.want=false
K.push('expecting',{n=f.n:match('^%S+')or f.n,f=f.f})end
end
for i=#h.kin,1,-1 do
local c=h.kin[i]local o=a2(c)if(c.sick and C()>=c.sick)or(o>=70 and U(1000)<=(o-66)*2)then
if not K.push('kin_dead',{n=c.n,f=c.f,c=d.home})then break end
table.remove(h.kin,i)
if#h.kin==0 then
d.noKin=true
K.push('kin_house',{c=d.home})S.syncHousing()end
break
end
end
end
function h.heirs()local M={}for i,c in ipairs(h.kids)do if h.kidAge(c)>=1 then M[#M+1]=i end end
table.sort(M,function(o,O)return h.kids[o].b<h.kids[O].b end)
return M
end
function h.continueAs(i)local X,c=a.person,h.kids[i]if not X or X.alive or not c then return false end
return y.tx(function()local bF=z(0,16*365+4-(C()-c.b))local a_=I(bF/365)if bF>0 then
local dO=a.year
local J,B,n=a.future(bF)
a.day=J;a.date(B);a.year=n;a.elapsed=C()+bF
for dP=dO+1,n do y.emit('year_end',dP)end
end
local av=h.kidAge(c)local N={}for as=1,6 do N[as]=L(I(((X.stats or{})[as]or 5)/2+2.5)+U(3)-2,2,9)end
local co={}if c.craft then co[c.craft]=c.lv or 14 end
local d={name=c.n..' '..b4(X.name,c.f),sex=c.f and 2 or 1,age=av,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=N,home=X.homeCid and X.homeCid>0 and X.homeCid or X.home,startCid=x.S(a.hero)or X.home,familyTier=X.cash>=400 and 3 or X.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=z(6,I(X.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=z(1,X.bagType or 1),tent=X.tent,skills={work=10,nav=10,drive=0,count=N[4]*4},crafts=co,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local aK,dg,c1,cp=S.ownedHome,S.flats,S.bag,a.Under and a.Under.deadNpcs
for r,j in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local B=y.mods[j]if B then
if B.reset then B.reset()elseif B.unpack then B.unpack(nil)end
if B.setExtra then B.setExtra({})end
end
end
S.ownedHome,S.flats,S.bag=aK,dg,c1
if cp then a.Under.deadNpcs=cp end
for r,u in ipairs(aC.contacts)do u.trust=z(12,I((u.trust or 14)*0.5))end
local aT,f={},h.p
if f and a.year-f.by<80 then aT[1]={n=f.n,f=f.f,by=f.by};d.noKin=false;d.home=f.cid end
for as,g in ipairs(h.kids)do
if as~=i then local u=aC.addContact(g.n..' '..b4(X.name,g.f),g.f and b('')or b(''),d.home,0);u.trust=L(40+I(g.bond/3),40,80)end
end
local dj=h.gen+1
h.p,h.kids,h.kin,h.due,h.want,h.gap,h.gen=nil,{},aT,nil,false,C()+30,dj
K.q={}a.person=d
local H=d.home
if x.Cities()[H]and not x.Cities()[H].ghost then a.hero=x.cityHex(H)end
d.start=a.hero;d.startCid=x.S(a.hero)or H
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
x.updateRoutes()S.syncHousing()if a.Past then
a.Past.before={{c.by,b('Ğ YSQ[')..X.name..b('HşUDEŞE ÑZ CZë')},{a.year,b('ùf=D×[')..a.dollars(d.cash)..b('F^ÁäQBr.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('ùMEËÜİQe+ALCGSQ[')..X.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(d.startCid,6)end
a.log(b('ùVCLXO'),d.name..b(', ')..av..b(' HĞ–IŞXUÒ.')..(a_>0 and b(' ÀGEU[')..a_..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',d.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local cX={{'DèUw'},{'Á '},{' '}}local function dA(d,f)local ab=x.S(a.hero)==f.cid
local br={}local function A(p,aE)br[#br+1]={p,aE}end
A(b('öNR×Á Ç2 F$3'),function()if not ab then a.err=f.n..b(' ÁKæîC')..x.title(x.Cities()[f.cid])..'.';return end
if f.day==C()then a.err=b('÷ÍYRiéCŞQANRtë');return end
if d.cash<3 then a.err=b('ù $3.');return end
if not a.Week.spend(120)then return end
y.tx(function()d.cash=d.cash-3;f.day,f.seen=C(),C();f.love=L(f.love+5,0,100);d.mood=L((d.mood or 60)+8,0,100);d.stress=z(0,(d.stress or 0)-10)end)
a.err=b('Ğ¥ . Ğ‘ +5.')end)A(ab and b('ÀYG Ç$8FJRW=Qõ')or b('ÀÄEÚØZ Ç$8'),function()if(f.gift or-9)>C()-7 then a.err=b('ÀYG éCWBÑW=Që');return end
if d.cash<8 then a.err=b('ù $8.');return end
y.tx(function()d.cash=d.cash-8;f.gift,f.seen=C(),C();f.love=L(f.love+8,0,100)end)a.err=b('Ğ‘ +8.')end)if f.st==1 then
A(b('Ğ–åt'),function()
if not ab or not bC()then a.err=b('ùéÓ^ÁR YZæîë');return end
if d.housing=='rent'and S.lease and S.lease.kind=='dorm'then a.err=b('ö uÿSA×ÁWCLQİ.');return end
if f.love<60 then a.err=b('Ğ e:WépÌÜI60.');return end
y.tx(function()f.st=2;f.love=L(f.love+6,0,100);a.log(b('÷'),f.n..b('[NIÁRtë'))end)end)
else
if not ab and bC()then
A(b('ÀÊNÊõØ'),function()if f.love<50 then a.err=b('ùépÌÜI50.');return end
if d.cash<15 then a.err=b('ÀNÖ DK$15.');return end
y.tx(function()d.cash=d.cash-15;f.cid=x.S(a.hero);f.love=f.love-5;f.seen=C();a.log(b('÷'),b('÷rdNMBæî ')..x.title(x.Cities()[f.cid])..'.')end)end)end
if(f.f and true or false)~=(d.sex==2)then
A(h.due and b('Ğ–Á Á')or h.want and b('Ğ¥~ èÁT[Ø')or b('Ğ¥~ èÁT:WU'),function()if h.due then a.err=b('úDMÎI=Q[')..z(1,I((h.due-C())/7));return end
y.tx(function()h.want=not h.want end)end)end
end
A(b('Ğ fDPÒ'),function()a.confirm(b('Ğ fDPÒ?'),b('öNÏIÑÆzQHşUAÜÏÒ&RË.'),function()y.tx(function()bS(b('JDMÄ.'))end);a.screen='family'end,b('Ğ fDPÒ'))
end)return br
end
local function c5()local d=a.person
a.header(b('÷'),h.gen>1 and b('LXOC')..h.gen or nil)local n,f=72,h.p
if f then
a.card(8,n,88,94);a.Face.who(11,n+5,0.8,{name=f.n,fem=f.f or false,age=a2(f),cid=f.cid},f.love>=70 and 1 or f.love<30 and 2 or nil)
a.bold(106,n+4,f.n..', '..a2(f),360,22)a.text(106,n+34,T(cX[f.st]),360,17)a.text(106,n+60,b('Ğ‘ÌÜI')..f.love,130,17);a.box(240,n+64,226,12);a.ink(242,n+66,I(222*L(f.love,0,100)/100),8)n=n+102
for r,w in ipairs(dA(d,f))do a.btn(8,n,464,48,w[1],w[2]);n=n+54 end
else
n=a.wrap(b('ÀiLíUHıàBVNCÜz45F JVhC QVZÚSdûÀÊpØOü.'),n,444,24)+8
end
a.line(14,n+2,466,n+2);n=n+10
local j=#h.kids
local b_=z(1,I((570-n)/56))local o,O=a.pager(650,j,Y(b_,5))for i=o,O do
local c=h.kids[i]a.card(8,n,464,50,function()h.sel=i;a.screen='kid'end)a.Face.draw(12,n+2,0.41,a.Face.kid(c),h.kidAge(c))a.bold(62,n+13,c.n..', '..h.kidAge(c),146,20)
a.text(210,n+15,c.away and b('ÁK~Qe')or b(''),130,16)a.box(346,n+18,90,12);a.ink(348,n+20,I(86*c.bond/100),8)a.bold(446,n+8,'â€º',22,28)n=n+56
end
local aT={}for r,c in ipairs(h.kin)do aT[#aT+1]=c.n..' ('..a2(c)..')'end
if j==0 then n=a.wrap(#aT>0 and b('Ğ YSQ[')..table.concat(aT,', ')..'.'or b('Ğ YSQ+éCU.'),n,444,22)+4 end
local p=x.city(a.hero)if p and(p.class or 1)>=2 and j<5 and(bC()and(d.housing=='own'or(f and f.st>=2)))then
a.btn(8,Y(n,592),464,50,b('öİIèÁíÅoõì'),function()if h.adoptDay and C()-h.adoptDay<30 then a.err=b('öÅoõKVKÉÿCJB wø.');return end
local k=U(2)==1
y.tx(function()h.adoptDay=C();K.push('adopt',{n=cu(k,U(8)),f=k,m=3+U(6)})end)
if K.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cb={{' '},{'  '},{'ÿ'},{'OïSU'}}local function c8()local d,c=a.person,h.kids[h.sel]
if not c then a.screen='family';return end
local o=h.kidAge(c)a.header(c.n..', '..o,(c.f and b('G^fI')or b(' '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),o,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,b('Ğ‘ÌÜI')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,I(326*L(c.bond,0,100)/100),8)local n=a.wrapAt((o<7 and b('ÀãBÁ O[êTFtOøFV.')or b('Ğ£Á: ')..T(cb[c.edu or 1])..'.')
..(c.craft and' '..b('Ğ¢zsQ[')..G.craftName(c.craft)..'.'or'')..b(' Ğ•òqBIjySÒFêÓŞXåÃ BÑàEQVT.'),136,124,330,24)+16
n=z(n,212)if c.away then
a.btn(8,n,464,62,b('ùÄÊÄEÇ30 ó'),function()if(c.day or-9)>C()-7 then a.err=b('ÀÄEéCÅ.');return end
if not a.Week.spend(30)then return end
y.tx(function()c.day=C();c.bond=L(c.bond+4,0,100)end)
a.err=b('Ğ‘ +4.')end)else
local function cN(bp,ct,aE)return function()if not bC()then a.err=b('şUAZFBÔRs*ë');return end
if c.day==C()then a.err=b('ùBÍYdPS:&ÊLJ.');return end
if d.energy<ct+5 then a.err=b('ùCPzYGD.');return end
if not a.Week.spend(bp)then return end
y.tx(function()c.day=C();d.energy=d.energy-ct;aE()end)end
end
a.btn(8,n,464,62,o<10 and b('Ğ˜ Â· 1 ')or b('ÀàİIALVhåÇ1 '),cN(60,4,function()c.bond=L(c.bond+4,0,100);d.stress=z(0,(d.stress or 0)-8);d.mood=L((d.mood or 60)+6,0,100);a.err=b('Ğ‘ +4,  -8.')end))
if o>=8 then
a.btn(8,n+70,464,62,b('Ğ£å×r rw Ç2 '),cN(120,10,function()local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
if c.craft~=ax then c.craft,c.lv=ax,0 end
c.lv=Y(z(5,I(au*0.7)),(c.lv or 0)+1);c.bond=L(c.bond+2,0,100)
a.err=G.craftName(ax)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function c6()local d=a.person
if not d or d.alive then a.screen='place';return end
a.header(b('ıÆŞXS'))local n=a.wrap(b('şZFQEAÿAÜÏÒ&rF@ABÔUZÚ* êHşXFXeDIAtEpJ~CKtCÅG+õHĞ•òèÁe MFŞKYFLírWCÄLOd16.'),92,444,26)+14
for j,i in ipairs(h.heirs())do
if j<=5 then
local c=h.kids[i]a.card(8,n,464,70,function()h.continueAs(i)end)a.bold(20,n+9,c.n..', '..h.kidAge(c),400,22)a.text(20,n+40,T(cb[c.edu or 1])..(c.craft and' Â· '..G.craftName(c.craft)or'')..b(' ÇÌÜI')..c.bond,410,17)
a.bold(446,n+18,'â€º',22,28)n=n+78
end
end
a.btn(8,706,464,58,b('ù'),a.go('bio_end'))end
local function aG()h.p,h.kids,h.kin,h.want,h.due,h.gap,h.gen,h.sel,h.last,h.adoptDay,h.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function h.begin(d)aG()K.rng=1+(a.seed*7+11)%99991
if d.noKin then return end
local av=G.age(d)for i,k in ipairs({true,false})do
local o=av+19+U(14)if o<78 and not(d.noDad and not k)then h.kin[#h.kin+1]={n=k and b('Ğœ')or b('úø'),f=k,by=a.year-o}end
end
end
y.reg('family',{reset=aG,week_end=aO,day_step=function(d)local B=a.current()if h.mon~=B then if h.mon then du(d)end;h.mon=B end
end,extra=function()return{p=h.p,k=h.kids,o=h.kin,w=h.want,d=h.due,g=h.gap,n=h.gen,l=h.last,a=h.adoptDay,m=h.mon}end,
setExtra=function(W)aG()h.p,h.kids,h.kin,h.want,h.due=W.p,W.k or{},W.o or{},W.w or false,W.d
h.gap,h.gen,h.last,h.adoptDay,h.mon=W.g or(a.elapsed or 0)+20,W.n or 1,W.l,W.a,W.m
if not W.o and a.person and(a.elapsed or 0)>0 then h.begin(a.person)end
end,deal_cards=function(bf)local f,j=h.p,#bv()bf[#bf+1]={b('÷: ')..(f and f.n..(j>0 and b('FU+Z[')..j or'')or j>0 and b('U+Z[')..j or#h.kin>0 and b('')or b('LíOà')),a.go('family')}
end,screens={family=c5,kid=c8,heir=c6},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,G,S,cY,K=a.World,a.Hero,a.Items,a.Store,a.Scene
if not K then return end
local U=K.dice
local function T(t)return b(t[1],t[2])end
local q={gap=30,mon=nil,workDay=-1,free=300}a.Home=q
local bL={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úîä'},16,{' dEãI2ÅíW=QõR ÛVõ'}},
{'furn',{'ĞœQId^øV'},22,{' ø +20%'}},{'power',{'Ğ­ot×'},40,{'  :  +2  '},1900},{'pipes',{'öYŞYäq]'},46,{' +2  õ,  -1  '},1885},
}q.UP=bL
local bI,cc,cR=12,6,4
q.MAX_ROOMS=bI
local ce={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'NO+jJ~ãÅEqr rw'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ı'},36,{' +1  õ,  Ñ   '}},{'rent',{'ıZPB^ø'},26,{'^øÅPKTõW=QõFEALe'}},
{'dorm',{'ı'},34,{'UCç[YRÚhBJBßFeğDè'}},{'shop',{'Ğœ'},70,{'@BL óFßENÔ+Ñì;RğßZæîCPKß'},true},
{'plant',{'Ğ¦'},95,{'@BLÅGYD×FßENÔ+Ñì; :WDGOC-2'},true},{'bath',{'Ğ‘'},36,{'Ni-3 TRN; ßENÔ+Ñì'},true,nil,true},
{'garage',{'Ğ“'},55,{'ÈWCõFryK×C; ßENÔ+Ñì'},true,1905,true},}q.ROOMS=ce
local bb={}for r,w in ipairs(ce)do bb[w[1]]=w end
function q.roomName(c)return c=='empty'and b('ÀDdZP')or T(bb[c][2])end
function q.total(m)local j=0;for r,k in ipairs(q.rooms(m))do j=j+#k end;return j end
function q.count(m,at)local j=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if c==at then j=j+1 end end end;return j end
function q.shape(m)local p={};for c,k in ipairs(q.rooms(m))do p[c]=#k end;return p end
local function cG(m)local w,ag=m.r,m.up
for r,c in ipairs({'bath','garage'})do
if ag[c]then
ag[c]=nil
local j,H=0,nil
for r,k in ipairs(w)do j=j+#k end
for u,t in ipairs(w[1])do if t=='empty'then H=u end end
if not H and j<bI and#w[1]<cc then H=#w[1]+1 end
if not H then for r,dB in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for u,t in ipairs(w[1])do if t==dB then H=H or u end end end end
if H then w[1][H]=c end
end
end
end
function q.rooms(m,b3)if m.r then if m.up and(m.up.bath or m.up.garage)then cG(m)end;return m.r end
local bH=a.Market
b3=b3 or m.tp and bH and bH.HOMES[m.tp]and bH.HOMES[m.tp][8][1]or{2,1}local aA,w={},{}for k,j in ipairs(b3)do w[k]={};for u=1,j do w[k][u]='empty';aA[#aA+1]={k,u}end end
local ag=m.up or{}local function bj(at)for r,cJ in ipairs({'empty','living','kitchen','bed'})do
if cJ=='bed'and at=='rent'then return end
for r,d in ipairs(aA)do if w[d[1]][d[2]]==cJ then w[d[1]][d[2]]=at;return end end
end
end
if#aA>1 then w[#w][#w[#w]]='bed';bj('kitchen');if#aA>2 then bj('living')end else w[1][1]='bed'end
for r,c in ipairs({'work','books','nursery','lodger'})do if ag[c]then bj(c=='lodger'and'rent'or c);ag[c]=nil end end
if ag.beds then for r,d in ipairs(aA)do w[d[1]][d[2]]='dorm'end;ag.beds=nil end
if m.mode=='beds'then m.mode='rooms'end
m.r=w
if m.up and(m.up.bath or m.up.garage)then cG(m)end
return w
end
local aQ={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function q.ownRooms(m)local j=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then j=j+1 end end end;return j end
function q.roomIncome(m,p)if not p or p.ghost then return 0 end
local ag,P=m.up or{},{}
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do
if aQ[c]then
local t=aQ[c]if c=='shop'then t=t*(0.6+0.2*(p.class or 1))elseif c=='plant'then t=t*(ag.power and 1.2 or 0.8)else t=t*(ag.furn and 1.2 or 1)end
P[#P+1]=t
end
end end
table.sort(P,function(o,O)return o>O end)
local aM=0
for c,t in ipairs(P)do aM=aM+t*(c>6 and 0.7 or 1)end
if aM==0 then return 0 end
return z(1,V((S.weeklyRoomRent(p)or 6)*aM*(0.5+0.06*m.cond)*(1+(ag.pipes and 0.12 or 0)+(ag.power and 0.08 or 0)+(ag.stove and 0.05 or 0))))end
local function b2(m,ai)
local d=a.person
if m.cond<4 then a.err=b('÷]MBry:&ÜOCZBOC4.');return false end
if d.cash<ai then a.err=b('ùCPz')..a.dollars(ai-d.cash)..'.';return false end
return true
end
function q.setRoom(m,k,u,at)local R,J=q.rooms(m)[k],bb[at]if not R or not R[u]or not J or R[u]==at then return false end
if J[7]and not a.Market.hasYard(m)then a.err=b('ö qCÑÆÉLDGS:Wé@&×+Z.');return false end
if J[6]and a.year<J[6]then a.err=b('Ğ­àEÿÁWCoMHÀYêSCE')..J[6]..b(' .');return false end
if J[5]and k>1 then a.err=b('Ğ­ÆêÓßEpNZ Ñìë');return false end
if aQ[at]and not aQ[R[u]]and not m.tenant and m==q.here()and q.ownRooms(m)<=1 then a.err=b('Ğ­ÆL=dZPFCÁCÔ&Ë.');return false end
if not b2(m,J[3])then return false end
return y.tx(function()
local d=a.person
d.cash=d.cash-J[3];R[u]=at
d.mood=L((d.mood or 60)+3,0,100)return true
end)end
function q.allLet(m,at)local j=0
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then j=j+1 end end end
local ai=j*bb[at][3]return j,ai,function()
if not b2(m,ai)then return false end
return y.tx(function()a.person.cash=a.person.cash-ai
for r,k in ipairs(m.r)do for u,c in ipairs(k)do if not aQ[c]then k[u]=at end end end
return true
end)end
end
function q.canAdd(m,k)local w=q.rooms(m)if not a.Market.hasYard(m)or q.total(m)>=bI then return false end
if k==#w+1 then return k<=cR end
return w[k]~=nil and#w[k]<(k==1 and cc or#w[k-1])end
function q.addCost(e,k)return z(16,V((S.homePrice(x.Cities()[e])or 300)*(k>1 and 0.19 or 0.22)))end
function q.addRoom(m,e,k)local ai=q.addCost(e,k)
if not q.canAdd(m,k)or not b2(m,ai)then return false end
return y.tx(function()a.person.cash=a.person.cash-ai
local w=q.rooms(m)w[k]=w[k]or{}w[k][#w[k]+1]='empty'm.f=(m.f or 1)+0.18
m.upkeep=(m.upkeep or 4)+1
a.log(b('ş'),(k>1 and b('ùVdZPB]ïFÍE')or b('ÀoDGí~VFZ]K'))..q.total(m)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function q.upName(D,e)if D[1]=='stove'then return a.modernTown(e)and b('Ğ‘PèA~O')or b('ù ')end
if D[1]=='garden'and a.modernTown(e)then return b('÷  ø')end
if D[1]=='power'and a.year>=1945 then return b('ùVdŞYT')end
return T(D[2])end
function q.target()local e=x.S(a.hero)if not e then return nil end
for r,m in ipairs(S.props(e))do if m==a.estate then return m,e end end
return q.here()
end
function q.here()local d,e=a.person,x.S(a.hero)local m=e and S.ownedHome[e]if m and not m.tenant and d.housing=='own'then return m,e end
end
function q.has(m,c)return m~=nil and q.count(m,c)>0 end
local function ak(m,c)return m and(m.up and m.up[c]or bb[c]and q.count(m,c)>0)end
local function cK(d)local ax,au=4,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
return ax,au
end
function q.buildKey(c)for i,D in ipairs(bL)do if D[1]==c then return q.build(i)end end end
function q.build(i)local D,d=bL[i],a.person
local m,e=q.target()
if not m or ak(m,D[1])then return false end
if D[5]and a.year<D[5]then a.err=b('Ğ­àEÿÁWCoMHÀYêSCE')..D[5]..b(' .');return false end
if m.cond<4 then a.err=b('÷]MBry:&ÜOCZBOC4.');return false end
if d.cash<D[3]then a.err=b('ùCPz')..a.dollars(D[3]-d.cash);return false end
return y.tx(function()d.cash=d.cash-D[3]m.up=m.up or{};m.up[D[1]]=1
d.mood=L((d.mood or 60)+8,0,100)a.log(b('ş'),q.upName(D,e)..b(': .'))
return true
end)end
function q.evening()local d=a.person
local m=q.here()if not ak(m,'work')then return false end
if q.workDay==a.elapsed then a.err=b('ùBÍYRND&uY@WCU[~.');return false end
if d.energy<20 then a.err=b('ùCPzYGD.');return false end
if not a.Week.spend(180)then return false end
return y.tx(function()local u,au=cK(d)local cC=2+I(au/12)+U(2)q.workDay=a.elapsed
d.energy=d.energy-15;d.cash=d.cash+cC
G.gainCraft(d,u,1)a.err=G.craftName(u)..': +$'..cC..b(',  +1')
return true
end)end
K.ext.cond=function(r,t)local m=q.here();if m then m.cond=L(m.cond+t,1,10);return b('ş ')..(t>0 and'+'or'')..t..'.'end end
K.add({leak={t={'ı'},x={'ùñõ&ÚXíMBNqdTHı Ã  éCPzpTDõõF=EAq õõ ÃÕ.'},
o={{{'ùôİIGQÿíÇ$14'},{cash=-14,cond=1},{'úWÁR áCÖEAÕJÓuÁ Í.'}},{{'Ğ›ÖIËZ'},function(d,o)local ah=U(100)<=45+(d.crafts[4]or 0);return K.fx(d,ah and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},o)..(ah and b(' ÷! À.')or b(' ö&D^ÄIDèFrÚÄ.'))end},{{'ÀYDåÿÁ YÓ=G'},{cond=-1,stress=4},{'ùñõ qBJzpÁJHĞœQYdYeuJ].'}}}},
mice={t={'Ğœ'},x={'ı-ÆŞá ã& ÃL+AÜ^ jÄÕ  Á ñHÀEeË BD@&eFT yA~õ.'},
o={{{'ÙtA~'},{mood=8,stress=-4,cash=-2},{'ıKL~QWBFpfäÁ&PHùEAÌ.'}},{{'ÙåÿQ'},{energy=-12,craft={4,1}},{'şİ]øÊÿQHşqøPõRiÜ^A qO.'}}}},
wall={t={'Ğ§ÆBu'},x={'úA~ÌFBL OAUiLV+ØeDFUç+oeäjXñ@]dO.'},
o={{{'ö '},function(d,o)local w=U(3);return K.fx(d,w==1 and{cash=18,mood=8}or w==2 and{mood=10}or{cond=-1},o)..(w==1 and b(' Ğ¢Ë DBôí yUË.')or w==2 and b(' Ğ¢Ë M XVÈ&XPHúsêMÒ.')or b(' Ğ¢ËğBÃHĞ¢NIp ZPë'))end},{{'÷JOIoeäjS'},{mood=8,stress=-5},{'Ğ ÄeÚw^A JÕHùBÁ ÑKCZFßE Ñ„ÛZ.'}}}},
lodger={t={'Ğ–ø'},x={'ö ^ø FPKVrdAÃÅGKu YZ[êÓòLDå ZPCOe?'},more={{'Ğ˜DÃ@KéCDKpÌøFLsêÁ.'},{'Ğ˜JzyFEÍEVËFûLü.'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢NIŞêCÜ]ÌqõdLRAã]Hù~hC ìZ.'}},{{'ĞœêeFÓB$6'},{cash=6,mood=4},{'ú jP^&JäJ -ÆGOeë'}},{{'ù'},{mood=-4},{'ÀOÓÖÌHĞ–^øÅEJ DKMøËAEDX.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯ydè^B~JdBCY:RUAKprFÎ=AoeÒKÁBA~KW.'},
o={{{'Ğ ÊÎ='},{trust=8,fame=4,mood=8},{'ĞœwøRf ÿMAqACTA JÈÅG.'}},{{'úÖApáe'},{cash=11,energy=-14},{'ı^AÁHşCNÔFûdteDü.'}},{{'öåq@'},{rations=4,energy=-10},{'şqøÊeHıáğEİ]øP.'}}}},
guests={t={'À'},x={'÷ Ú T Rf jQÄI@FsïIDKÿH÷ÍYdG[MO+GD@OFuUPQIAËB uÿtBLÿ.'},
o={{{'şÊuÿt $25'},{cash=-25,fame=14,mood=8},{'öÅoõCL^ÄIVCYÛHĞ˜RBÑ„Ë^F .'}},{{'şÊuUPQõ $30'},function(d,o)if d.cash<30 then a.err=b('ù $30.');return false end;local ah=U(5)<=2;return K.fx(d,{cash=ah and 45 or-30,mood=4},o)..(ah and b(' ĞœóídDATALÛ! öBXdéCw.')or b(' ĞJKUQHĞ­Æ JKdDATç.'))end},{{'ùàEÉoOP'},{fame=-4,stress=-2},{'Ğ—BïõsXEL^FÆ ORóVP.'}}}},
})local function aO(d,af)for r,E in ipairs(S.allProps())do
local e,m=E[1],E[2]local p=x.Cities()[e]if not m.tenant and m.cond>=3 then
local j=q.roomIncome(m,p)if j>0 then
d.cash=d.cash+j;m.wear=(m.wear or 0)+1
if af then af.earned=af.earned+j end
end
end
if ak(m,'garden')and a.current()>=5 and a.current()<=10 and e==x.S(a.hero)then
local aw=cY.swapActiveTown(e)if(aw.locker[1]or 0)<12 then aw.locker[1]=(aw.locker[1]or 0)+2;aw.dirty=true end
end
end
local m=q.here()if m then
local cH=q.count(m,'books')
if cH>0 then local u,au=cK(d);if au>0 then G.gainCraft(d,u,Y(2,cH))end end
if ak(m,'gym')then G.heal(d,1)end
if ak(m,'office')then G.gainCraft(d,16,1)end
if ak(m,'stove')and(a.current()>=11 or a.current()<=3)then G.heal(d,1)end
if ak(m,'pipes')then G.heal(d,2)end
if ak(m,'nursery')and a.Family then for r,c in ipairs(a.Family.atHome())do c.bond=Y(100,c.bond+1)end end
end
if(a.elapsed or 0)<q.gap then return end
local aa={}if m then
aa={'mice','wall'}if m.cond<=7 then aa[#aa+1]='leak';aa[#aa+1]='leak'end
if ak(m,'rent')then aa[#aa+1]='lodger'end
if ak(m,'garden')and(a.current()==9 or a.current()==8)then aa[#aa+1]='orchard';aa[#aa+1]='orchard'end
end
if d.cash>=600 and x.S(a.hero)then aa[#aa+1]='guests'end
if#aa>0 and U(3)==1 then
local c=aa[U(#aa)]
if c~=q.last and K.push(c,{})then q.last=c;q.gap=(a.elapsed or 0)+35+U(30)end
end
end
function q.monthTax(d)local bO=-1
bO=bO+#S.allProps()return z(0,V((d.cash-q.free)*0.015))+z(0,bO)*4
end
local function a6(d,af)
local m=q.here()if m then
if ak(m,'stove')and(a.current()>=11 or a.current()<=3)then d.energy=Y(100,d.energy+5)end
if ak(m,'bed')then d.energy=Y(100,d.energy+4)end
if ak(m,'kitchen')then d.satiety=Y(100,d.satiety+5)end
if ak(m,'living')then d.mood=Y(100,(d.mood or 60)+2)end
if ak(m,'gym')then d.stress=z(0,(d.stress or 0)-1)end
if ak(m,'plant')then d.mood=z(0,(d.mood or 60)-2)end
if ak(m,'power')then d.mood=Y(100,(d.mood or 60)+2)end
if ak(m,'pipes')then d.stress=z(0,(d.stress or 0)-1)end
if ak(m,'bath')then d.stress=z(0,(d.stress or 0)-3)end
end
local B=a.current()if q.mon~=B then
if q.mon then
local aW=Y(d.cash,q.monthTax(d))if aW>0 then d.cash=d.cash-aW;if af then af.tax=(af.tax or 0)+aW end end
end
q.mon=B
end
end
local function c7()local m,e=q.target()if not m then a.screen=x.S(a.hero)and'housing'or'map';return end
a.House.screen(m,e)end
local function aG()q.gap,q.mon,q.workDay,q.last=30,nil,-1,nil end
y.reg('home',{reset=aG,day_step=a6,week_end=aO,extra=function()local ag={}for e,m in pairs(S.ownedHome)do if m.up then ag[e]=m.up end end
return{u=ag,g=q.gap,m=q.mon,w=q.workDay,l=q.last}end,setExtra=function(W)aG()for e,ag in pairs(W.u or{})do if S.ownedHome[e]then S.ownedHome[e].up=ag end end
q.gap,q.mon,q.workDay,q.last=W.g or(a.elapsed or 0)+30,W.m,W.w or-1,W.l
end,screens={home_up=c7},})
end
do
local a=y.V
local I,Y,z,V,L=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aH=a.L,a.roll
local x,_,aC,G,S=a.World,a.Civic,a.Know,a.Hero,a.Items
local function T(t)return b(t[1],t[2])end
local a9,cf=6,6
local an=a9*cf
local l={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=l
local aJ={}local function C()return a.elapsed or 0 end
local function aX()aJ={};a.dirty=true end
l.touch=aX
local a8={[1]={'Ğ¨'},[2]={'öĞ£Ğ—'},[3]={'Ğ‘ø'},[4]={'Àø'},[5]={'Ğ'},[6]={'ö'},
[7]={'ş'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'Ğ—'},[14]={'ĞÑ'},[15]={'÷ø'},[16]={'ö'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ı'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àõ'},hall={'Ğ '},bank={'Ğ‘'},flat={'ı'},bc={'úÑ„'},sq={'÷'},club={'ı'},park={'À'},church={'÷'},
}local bJ={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'XBæî'}},{3,{'Ğ‘ø'},-8,7,{'ø +1'}},{4,{'Ğ£DãÚÌø'},-6,4,{' +1'}},
{11,{'Àê]dD'},-5,5,{' +1'}},{'social',{'÷øMeC^Á'},-6,0,{'=ÈCJFàPCU'}},{'homes',{'Ğ– '},24,5,{' +$24  õ'}},
{21,{'Ğ '},18,4,{' +$18  õ'}},{16,{'ö'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},
{15,{'Ğ­ø'},-8,5,{'zADôç'},1885},{22,{'Ğ '},-5,6,{'ø +1'}},{23,{'Àõ'},-4,5,{'j~BEÛ'}},{10,{'À'},-3,3,{'LBæî'}},
{12,{'Ğœ'},-4,4,{'tIÕBYS'}},{2,{'Ğ£OïSU'},-10,8,{'×RRæî'}},{'flat',{'ĞœeãqÈ+Z'},30,6,{' +$30  õ'}},
{'bc',{'Ğ‘-ø'},40,2,{' +$40  õ,   '},1925},{13,{'Ğ—'},34,1,{' +$34  õ,  '}},{'sq',{'÷'},-2,3,{'TAA*'}},
{9,{'À'},-1,2,{'XAéC'}},}l.MUN=bJ
local aP={}for r,B in ipairs(bJ)do aP[tostring(B[1])]=B end
l.MKEY=aP
local ba={free={'À'},wood={'Ğ ÿ'},field={'ú'},ruin={'Ğ '},bld={'Ğ—'},house={'Ğ– '}}
function l.districts(p)return p.ghost and 1 or L(p.class or 1,1,4)end
l.LAND=ba
local function aL(e)local w=l.own[e];if not w then w={};l.own[e]=w end;return w end
local function bV(i)local M,ca={},i-1
local ae,u,w=I(ca/an)*an,ca%an%a9,I(ca%an/a9)
for cs=-1,1 do for cr=-1,1 do
local o,O=u+cr,w+cs
if(cr~=0 or cs~=0)and o>=0 and o<a9 and O>=0 and O<cf then M[#M+1]=ae+O*a9+o+1 end
end end
return M
end
function l.plan(e)local u=aJ[e]local bs=a.Past and I(a.Past.ruinLevel(e)/10)*10 or 0
if u and u.y==a.year and u.z==bs then return u end
local p=x.Cities()[e]local j=l.districts(p)*an
u={y=a.year,n=j,z=bs,shown={},at={}}aJ[e]=u
local Z=aL(e)local bR=a.Works and a.Works.gone[e]or{}local function a7(g,bj,ay)local aU=bj and an or j
local N=aH(e*131+ay,811,aU)
for as=0,aU-1 do
local i=(N+as*7-1)%aU+1
if aU%7==0 then i=(N+as-1)%aU+1 end
if not u[i]and not Z[i]then u[i]=g;if g.k then u.at[g.k..':'..g.u]=i end;return i end
end
end
if not p.ghost then
a7({t='hall'},true,1);if not bR['church:1']then a7({t='church'},true,2)end
if p.class>=2 then a7({t='bank'},true,3);if not bR['park:1']then a7({t='park'},true,4)end;a7({t='club'},true,5)end
end
local bA=I(j*(p.class==1 and 0.42 or 0.5))local b0=0
local bD={}for c=1,23 do local F=p.services and p.services[c]or p.business and p.business[c];if F then bD[c]=F.open-(a.Works and not _.private(c)and select(2,a.Works.gains(e,c))or 0)end end
for D=1,24 do
for c=1,23 do
local F=p.services and p.services[c]or p.business and p.business[c]local aU=c==19 and 24 or c==20 and 12 or 5
if F and not F.built and D<=F.count and D<=aU and(D==1 or b0<bA)then
local az=false
local aw=bR[c..':'..D]local cB=not aw and bD[c]>0
if cB then bD[c]=bD[c]-1 end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e and k.acqK==c and k.acqU==D then az=true end end
if not az and(D==1 and c<=12 or aH(e*17+c*100+D,816,100)>bs*0.7)then
u.shown[c]=(u.shown[c]or 0)+1
if aw~='x'then a7({t='obj',k=c,u=D,open=cB},D==1 and c~=13,c*100+D)end
b0=b0+1
end
end
end
end
local dC=p.d and p.d.poor and p.d.pop and p.d.poor/z(1,p.d.pop)or 0.3
local ag={};for J=1,j/an do ag[J]=a.Ward and a.Ward.shift(e,J)or 0 end
for i=1,j do
if not u[i]then
local f=aH(e*977+i,812,100)local m=p.class==1 and 46 or 62
if p.ghost then u[i]={t=f<50 and'ruin'or'wood'}
elseif bs>0 and aH(e*29+i,817,100)<=bs*0.8 then u[i]={t='ruin'}elseif f<=m then u[i]={t='house',c=L(10-aH(e*13+i,813,6)-V(dC*4)+aH(e+i*3,814,3)+ag[I((i-1)/an)+1],1,10)}elseif f<=m+12 then u[i]={t='wood'}elseif f<=m+24 then u[i]={t='free'}
elseif f<=m+34 then u[i]={t='field'}else u[i]={t='ruin'}end
end
end
for i,g in pairs(Z)do if i<=j then u[i]=g.k=='alt'and{t=g.tt,c=g.cc}or{t='own',o=g}end end
return u
end
local function dJ(e,k)if(k.acqK or 0)<=0 then return nil end
local Z,c,H=aL(e),k.acqK,nil
for i,g in pairs(Z)do if g.f==k.id then if g.k~='firm'then return nil end;H=i end end
local aq=H and Z[H]if H then Z[H]=nil end
k.acqK=0;aJ[e]=nil
local ac=l.plan(e)k.acqK=c;if H then Z[H]=aq end
aJ[e]=nil
for i=1,ac.n do local g=ac[i];if g.t=='obj'and g.k==c and g.u==k.acqU then return i,H end end
end
function l.settle(e)local Z,cj=aL(e),{}local p=x.Cities()[e]if not p or p.ghost then return end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e and not k.at and(k.acqK or 0)>0 then
k.at=true
local i,X=dJ(e,k)if i and i~=X then if X then Z[X]=nil end;Z[i]={k='firm',f=k.id};aX()end
end
end
local ac=l.plan(e)local bg=false
local function bG(P,g)for r,aN in ipairs({'free','field','wood','ruin','house'})do
for r,i in ipairs(P)do
if ac[i]and ac[i].t==aN and not Z[i]then Z[i]=g;bg=true;ac[i]={t='own',o=g};return i end
end
end
end
local aA
local function bM()if not aA then aA={};local N=aH(e,815,ac.n);for as=0,ac.n-1 do aA[as+1]=(N+as*5-1)%ac.n+1 end end
return aA
end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e then
cj[k.id]=true
local H,bu=nil,0
for i,g in pairs(Z)do if g.f==k.id then if g.k=='firm'then H=i elseif g.k=='shop'and not g.w then bu=bu+1 end end end
local f=not H and a.Block.want;if f and f[1]==e and Z[f[2]]and Z[f[2]].k=='lot'and not Z[f[2]].b then H=f[2];Z[H]={k='firm',f=k.id};a.Block.want=nil;bg=true end
if not H then H=bG(bM(),{k='firm',f=k.id})end
if H and not a.Biz.retail(k)and not k.illegal then
while bu<(k.ext or k.level or 1)-(k.ext and 0 or 1)do
local P=bV(H)for i,g in pairs(Z)do if g.f==k.id and g.k=='shop'then for r,as in ipairs(bV(i))do P[#P+1]=as end end end
if not(bG(P,{k='shop',f=k.id})or bG(bM(),{k='shop',f=k.id}))then break end
bu=bu+1
end
end
end
end
local aK,aN=0,#S.props(e)for i,g in pairs(Z)do
if g.f and not cj[g.f]then Z[i]=nil;bg=true
elseif g.k=='home'and not g.w then
if aK<aN then aK=aK+1 else Z[i]=nil;bg=true end
end
end
while aK<aN and bG(bM(),{k='home'})do aK=aK+1 end
if bg then aX()end
end
function l.rank(e,c,D)local j=D
for ay,t in pairs(a.Works and a.Works.gone[e]or{})do local o,O=ay:match('^(%d+):(%d+)$');if t and tonumber(o)==c and tonumber(O)<D then j=j-1 end end
return j
end
function l.grade(e,c,D)local p=x.Cities()[e]
local cI=a.Works and a.Works.gone[e]and a.Works.gone[e][c..':'..D]if cI then return z(1,7-aH(e*7+c*31+D,821,3)-I((C()-(tonumber(cI)or 0))/130)),a.year end
local Z=D
if not _.private(c)then D=l.rank(e,c,D)end
local r,F,a4=_.condition(p,c,D)
F=F or 5
if not a4 and not _.private(c)and not p.ghost then
F=F-aH(e*7+c*31+D,821,4)+1
if a.Mayor then for r,cy in ipairs(a.Mayor.LINES)do for r,f in ipairs(cy[4]or{})do if f==c then F=F-I(z(0,100-a.Mayor.level(e,cy[1]))/40)end end end end
local i=a.Ward and l.plan(e).at[c..':'..Z]
if i then F=F+V(a.Ward.shift(e,a.Ward.of(i))*0.7)end
F=L(F,1,10)end
local a6=l.fix[e]and l.fix[e][c..':'..D]if a6 and not a4 then F=Y(10,F+z(0,4-I((C()-a6)/180)))end
return F,a4
end
local function b8(F)return F>=9 and b('')or F>=7 and b('')or F>=5 and b('')or F>=3 and b('')or b('')
end
l.word=b8
local function aV(e)return a.Politics and a.Politics.mayorCid==e end
function l.fixCost(e,c,F)return 8+V((10-F)*a.Works.wage(e)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function l.repair(e,c,D)local a0=a.Politics
local F,a4=l.grade(e,c,D)
if not aV(e)or a4 or F>=9 then return false,b('Ğ ryKÉÏ@.')end
local a5=l.fixCost(e,c,F)local r,aY=a0.ensureCityGov(e)if aY<a5 then return false,b('ö  ')..a.dollars(aY)..'.'end
return y.tx(function()a0.treasury[e]=aY-a5
l.fix[e]=l.fix[e]or{};l.fix[e][c..':'..D]=C()a0.changeApproval(e,2)_.refresh();aX()a.log(b('ĞœÑ'),_.placeName(c)..b('[ryKQôF-$')..a5..b(' .'))
return true
end)end
function l.revenue(e)local j=0
for r,g in pairs(l.own[e]or{})do if g.k=='m'and not g.w then j=j+aP[g.s][3]end end
return j
end
function l.store(k)for r,g in pairs(l.own[k.cid]or{})do if g.k=='store'and g.f==k.id and not g.w then return true end end
return false
end
local function b9(e)return S.homePrice(x.Cities()[e])or 400 end
function l.landPrice(e,i)local g=l.plan(e)[i]local N=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[g.t]or g.t=='house'and 0.16+0.04*(g.c or 5)return N and z(8,V(b9(e)*N*a.Ward.land(e,i)))
end
local bB
function l.firmNear(e,i)local Z=l.own[e]or{}for r,as in ipairs(bV(i))do
local g=Z[as]if g and g.f and(g.k=='firm'or g.k=='shop'or g.k=='store')then
for j,k in ipairs(a.Biz.firms)do if k.id==g.f and not a.Biz.retail(k)and not k.illegal and k.cond>0 then return k,j end end
end
end
end
bB=l.firmNear
function l.buyLand(e,i)local d,g=a.person,l.plan(e)[i]local ai=l.landPrice(e,i)if not ai then return false,b('Ğ­KDãWCŞØÁÒ.')end
if d.cash<ai then return false,b('ùCPz')..a.dollars(ai-d.cash)..'.'end
return y.tx(function()d.cash=d.cash-ai
aL(e)[i]={k='lot',b=g.t~='free'and g.t or nil,c=ai}aX()a.log(b('Ğ—'),b('ı@ DãRæH')..x.title(x.Cities()[e])..', '..a.dollars(ai)..'.')return true
end)
end
local function bQ(bl,aF)return a.Works.start(bl,aF or a.Works.offers(bl)[2])end
function l.clearLand(e,i,aF)local g=aL(e)[i]if not g or g.w or g.k=='lot'and not g.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[g.k]then return false end
return bQ(a.Works.plan(e,i,'raze',nil,'me'),aF)
end
function l.buildCost(e,ar,k)if ar=='shop'then return a.Biz.upgradeCost(k)elseif ar=='store'then return 220
elseif ar:sub(1,2)=='g:'then return a.Block.price(e,ar)elseif ar=='home'then return V(b9(e)*0.75)else return V(b9(e)*0.95)end
end
function l.shopsPlanned(k)local j=0
for r,g in pairs(l.own[k.cid]or{})do if g.k=='shop'and g.f==k.id and g.w then j=j+1 end end
return j
end
function l.canBuild(e,i,ar)local g=aL(e)[i]if not g or g.k~='lot'then return false end
if g.b then return false,b('÷]MBJDSCDã.')end
local k=(ar=='shop'or ar=='store')and bB(e,i)if(ar=='shop'or ar=='store')and not k then return false,b('Ğ ZWzqÍEjY.')end
if ar=='shop'and a.Plant.total(k)+l.shopsPlanned(k)+(k.b and 1 or 0)>=a.Plant.limit(k)then return false,b('Ğ‘ßCLÿO+jYWCLU.')end
return true
end
function l.build(e,i,ar,aF)local ah,B=l.canBuild(e,i,ar)if not ah then return false,B end
return bQ(a.Works.plan(e,i,'build',ar,'me'),aF)end
function l.sellLot(e,i)local g=aL(e)[i]if not g or g.w or(g.k~='lot'and g.k~='rent'and g.k~='block')then return false end
return y.tx(function()local cv=I((g.c or 20)*0.75)a.person.cash=a.person.cash+cv
aL(e)[i]=(g.k=='rent'or g.k=='block')and nil or(not g.b and{k='clear'}or nil)aX()a.err=b('ÀGØÓB')..a.dollars(cv)..'.'return true
end)end
function l.canCity(e,i)
local g=l.plan(e)[i]if not aV(e)or not(ba[g.t]or g.t=='own'and g.o.k=='clear')then return false end
if g.t=='house'and(g.c or 5)>2 then return false,b('Ğ—wIèç+ZH÷]MBÍE]Et.')end
return true
end
function l.cityBuild(e,i,ay,aF)local ah,B=l.canCity(e,i)if not ah or not aP[ay]then return false,B end
return bQ(a.Works.plan(e,i,'build',ay,'city'),aF)end
function l.site(e)l.settle(e)local ac=l.plan(e)for r,aN in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,ac.n do
local g=ac[i]if g.t==aN and(aN~='house'or(g.c or 5)<=2)or aN=='clear'and g.t=='own'and g.o.k=='clear'then return i end
end
end
end
function l.autoBuild(e,ay,aF)local i=l.site(e)if not i then return false,b('÷uYe+ròæîCÉÜMÎ.')end
return l.cityBuild(e,i,ay,aF)end
function l.menu(e,n,b_,H)local P={}for r,B in ipairs(bJ)do if not B[6]or a.year>=B[6]then P[#P+1]=B end end
local o,O=a.pager(H,#P,b_)return P,o,O
end
function l.ownName(g)if g.k=='m'then return g.mn and a.Alive.monument(g.mn)or T(aP[g.s][2])end
if g.k=='block'or g.k:sub(1,2)=='g:'then return a.Block.name(g)end
local cd={firm={'ö '},shop={'ö ø'},store={'÷ '},home={'ö '},rent={'şYÈ+Z'},lot={'ö '},clear={'À'},raze={'÷'}}
return T(cd[g.k]or cd.clear)end
local function aO(d,af)local a1={}for e,Z in pairs(l.own)do
local p=x.Cities()[e]for i,g in pairs(Z)do
if g.w then
if a.Works.tick(e,g,af)then
g.w,g.mw,g.ct,g.cw,g.st=nil,nil,nil,nil,nil;aJ={}local Q=l.ownName(g)
if g.k=='raze'then a1[#a1+1]=function()a.Works.cleared(e,i,g)end
elseif g.k=='shop'then
for r,k in ipairs(a.Biz.firms)do
if k.id==g.f then
local dD=a.Biz.nextWorkshopProduct(k)a.Plant.rooms(k);k.ext=(k.ext or 0)+1;a.Plant.grow(k);k.cond=Y(10,(k.cond or 8)+1)
Q=b('ø â„–')..k.level..(k.level<=3 and' ('..dD..')'or'')..b('HùéiJñ')k.lastEvent=b('ú ')..Q..'.'end
end
elseif g.k:sub(1,2)=='g:'then a.Block.made(g)elseif g.k=='home'then
local cD=_.monthlyRoomRent(p)or 40
S.addProp(e,{cond=10,upkeep=z(4,V(cD*0.18)),tenant=false,rentRate=cD,tp=4,f=1})elseif g.k=='m'then
if g.mv then a1[#a1+1]=function()a.Works.moved(e,g)end
elseif g.s=='social'then local o,O=a.Works.social(e,i);a.Politics.changeApproval(e,o-O);Q=Q..b('. Ğ‘ +')..o..b('%FÜİQÈC-')..O..'%'
elseif not g.ci then a.Politics.changeApproval(e,aP[g.s][4])end
local N=tonumber(g.s)if N==1 and p.services and not p.services[1]then Q=Q..b('HúGUÒ&WVàEY')end
_.refresh()end
if not g.ci or e==x.S(a.hero)then a.log(b('÷'),b('Ğ“: ')..Q..'.')end
if af and not g.ci and not af.stopReason then af.stopReason=b('÷Gíjy@[')..Q..'.'end
end
elseif g.k=='rent'and not g.g and p and not p.ghost then
local j=V((S.weeklyRoomRent(p)or 6)*1.5)d.cash=d.cash+j
if af then af.earned=(af.earned or 0)+j end
end
end
end
for r,aE in ipairs(a1)do aE()end
if#a1>0 then aX();_.refresh()end
end
l.week=aO
local function dr(e,ac,J)local aI,cF=a.TownArt,{}local ci,c2={},nil
if e==x.S(a.hero)and a.Owner then ci,c2=a.Owner.notice(e)end
for j=1,an do
local g=ac[(J-1)*an+j]if g.t=='own'then
local f=g.o
local N=tonumber(f.s)or f.s
local bA=f.w and(f.k=='raze'and b(' ')or b('DGí'))..f.w or f.k=='m'and T(a8[N]or{'ş'})or({lot=b(''),firm=b(''),shop=b('ø'),store=b(''),rent=b(''),block=b('Á'),home=b(' ')})[f.k]
if bA then aI.label(j,bA,f.k~='m'and f.k~='clear')end
else
local c=g.t=='obj'and g.k or g.t
if ci[(J-1)*an+j]then aI.label(j,b(''),true)elseif aI.named(g,not cF[c])then cF[c]=true;aI.label(j,T(a8[c]))end
end
end
end
local function bN(e,i,ab)
local p,g=x.Cities()[e],l.plan(e)[i]local d,bn=a.person,aV(e)local ad={}local function A(bm,aE)if#ad<4 then ad[#ad+1]={bm,aE}end end
local function aZ(aE)return function()local ah,B=aE();if B or not ah then a.err=a.err or not ah and(B or b('÷ .'))or nil end end end
local function bq(bp,aS,di)return function()if d.cash<aS then a.err=b('ù ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;a.err=di()end)end
end
local function be(j,B)d.stress=z(0,(d.stress or 0)-j);d.mood=Y(100,(d.mood or 60)+B)end
local function cn()if bn then A(b('ÀÜGåK*Ø'),function()l.mode='city';a.page=1 end)end
end
local function bE()if bn then A(b('Ğ  '),a.go('orders'))end end
local function bt(f)A(f.town and b('ı ÑÃ ELÕ')or b('ı '),function()a.Owner.go(e,i)end)end
local function bw(o,ay)return function()a.Works.tender(a.Works.plan(e,i,o,ay,'me'))end end
local function bc(o,ay)return' Â· '..b(' ')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,o,ay,'me')))end
if g.t=='obj'then
local F,a4=l.grade(e,g.k,g.u)
local Q=g.k==19 and select(2,_.shopProfile(p,g.u))or g.k>=15 and g.k<=18 and _.utility(p,g.k)or g.k==13 and(_.placeName(13):gsub('Ñ‹$','')..': '..(p.items[g.u]and x.product(p,g.u)or''))or _.placeName(g.k)local am=b('ÀÜG@E ').._.yearBuilt(p,g.k,g.u)..b('FÜOC')..b8(F)..', '..F..'/10. '
if not g.open then am=am..b('Ğ—.')else
local dl=p.services and p.services[g.k]or p.business and p.business[g.k]local j=_.staff(dl,_.private(g.k)and g.u or l.rank(e,g.k,g.u))if(j or 0)>0 then am=am..b('Ğ õ ')..j..b(' . ')end
if _.private(g.k)then local N,aW=_.company(p,g.k,g.u);am=am..b('ú ')..a.dollars(V(N))..b('RæYFMà ')..a.dollars(V(aW))..'.'end
end
if ab and g.open then
local c=g.k
if c==1 or c==2 then A(b('Ğ£'),function()a.open('edu_law',1)end)
elseif c==3 or c==22 then A(b('ı '),a.go('clinic'))elseif c==5 or c==6 or c==14 then A(b('Ğ‘'),function()a.open('transit',1)end)elseif c==19 or c==21 then A(b('ö'),a.go('shop'))elseif c==13 then A(b('Ğ  '),function()a.open('jobs',1)end)
elseif c==20 then A(b('ö'),function()a.open('jobs',2)end)elseif c==9 then A(b('ú~UIÇ30 ó'),bq(30,0,function()be(5,5);return b('ÀÜÌFŞòìÌÕHùNi-5.')end))
elseif c==12 then A(b('ÙAÇ1 F$1'),bq(60,1,function()be(8,8);if d.museumDay~=C()then d.museumDay=C();G.gainCraft(d,13,1)end;return b('Ğ¢ . ù -8,  +1.')end))end
end
local f=a.Owner.of(e,i)if f then am=am..(f.town and b(' Ğ—ØOC*ØFVhå ÑG.')or b(' Ğ¥: ')..f.name..(a.Owner.sells(f)and b('FŞØÁ.')or'.'));if ab then bt(f)end end
if a.Works.can(e,i)then bE()end
return Q,am,ad
elseif g.t=='own'then
local f=g.o
local Q=l.ownName(f)if f.w then
local az=f.py~='c'if f.st then
if az or bn then A(b('ùôİIÃ'),function()a.Works.tender(a.Works.plan(e,i,'go',nil,az and'me'or'city'))end)end
return Q,b('ÀY ÄÖ& qZFJ~BDS.'),ad
end
if f.cw then
A(b('úJåÿÁ Ye'),aZ(function()return a.Works.crew(e,i,1)end))if f.cw.n>0 then A(b('öNÏIYeE ø'),aZ(function()return a.Works.crew(e,i,-1)end))end
return Q,b('Ğ ~õK×FQV[')..f.cw.n..(f.cw.n>0 and b('HúDMÎI=Q[')..f.w or b('HĞ ~BDS'))..'.',ad
end
return Q,(f.ct and f.ct.n..b(', õ ')..f.ct.p..'. 'or'')..b('úDMÎI=Q[')..f.w..'.'..(f.ct and f.ct.r>0 and b(' Ğ•ÿÁ jPå')..a.dollars(f.ct.r)..'.'or'')..(f.ct and f.ct.w and b(' Ğ ~BDS:Wz@Í.')or'')..(f.mv and b(' À~Z&wKDGCØOë')or''),ad
end
if f.k=='m'then
if f.s=='bc'and ab then A(b('Ğ‘'),function()a.open('stock',1)end);A(b('ö'),function()a.open('jobs',2)end)end
if(f.s=='park'or f.s=='sq')and ab then A(b('ÀàİIÇ1 '),bq(60,0,function()be(10,6);return b('Ğ§fğÖ&çHùNi-10.')end))end
bE();local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return Q,(f.mn and b('Ğ‘GjFøUiAXIpXVë')or b('ÀÜG@EîZ[')..T(aP[f.s][5])..'.'),ad
elseif f.k=='firm'or f.k=='shop'or f.k=='store'then
local k,j
for as,E in ipairs(a.Biz.firms)do if E.id==f.f then k,j=E,as end end
if not k then return Q,'',ad end
A(b('Ğ£JİIQZ'),function()a.Biz.selIdx=j;a.open('business',1)end)if a.Plant.has(k)and f.k=='firm'then A(b('Ğ—'),function()a.Plant.open(k)end)end
local dk=not a.Biz.retail(k)and not k.illegal
if f.k=='firm'and ab then A(b('ÙáIL&e'),function()a.confirm(b('ÙáIQEL&e?'),k.name..b(':RiLSC')..a.dollars(a.Biz.liquidationValue(k))..b(' BTFVäDôçHĞ—ØOCÜôUÒRËÚ&eFQEÉïÏ.'),aZ(function()return a.Power.shut(e,i)end),b('Ğ—'))
end)end
if f.k~='firm'and ab then A(b('÷')..bc('raze'),bw('raze'))end
return f.k=='firm'and k.name or Q,b('ı ')..a.dollars(k.cash)..b(', ø ')..(k.level or 1)..b('FDôA')..k.cond..'/10. '
..(not dk and b('úQiuõK&ËZ ØO.')or a.Plant.total(k)>=a.Plant.limit(k)and b('ÙYÚDG@ øQZ.')or b('Ğ¦ êÓoDGå ØOõ ^ALDåpÎ=r Dë')),ad
elseif f.k=='home'then
local az=a.Works.homeAt(e,i)if not az then return Q,'',ad end
if ab then A(b('Ğ£'),function()a.estate=az;a.screen='estate'end);A(b('ı'),function()a.estate=az;a.screen='home_up'end);A(b('Ğ­'),function()a.Block.open(e,i)end);A(b('÷')..bc('raze'),bw('raze'))end
return a.Market.homeName(az),b('÷ÜOC')..az.cond..'/10. '..(az.tenant and b('÷ØÓ^øË.')or''),ad
elseif f.k=='rent'or f.k=='block'then
if ab then A(b('Ğ­ìAALÿO'),function()a.Block.open(e,i)end);A(b('À'),function()a.confirm(b('ÀGÊØO?'),b('öiLSC')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,i)end),b('À'))end);A(b('÷')..bc('raze'),bw('raze'))end
return Q,b('Ğ–^øiPK')..a.dollars(f.g and a.Block.income(e,f)or V((S.weeklyRoomRent(p)or 6)*1.5))..b('RW=Qõ.'),ad
elseif f.k=='lot'then
if ab then
if f.b then A((f.b=='house'and b('÷tAZ')or f.b=='bld'and b('÷')or f.b=='wood'and b('ö')or b('Ğ '))..bc('raze'),bw('raze'))
if f.b=='house'or f.b=='bld'then A(b('ÀN=QÊL&×Á Ç')..a.dollars(a.Block.takeCost(e)),function()a.Block.take(e,i)end)end
else
local k=bB(e,i)local function O(bm,ar)A(bm..bc('build',ar),function()local ah,B=l.canBuild(e,i,ar);if ah then bw('build',ar)()else a.err=B end end)end
if k and a.Plant.total(k)+l.shopsPlanned(k)<a.Plant.limit(k)then O(b('Ğ¦'),'shop')end
if k and not l.store(k)then O(b('÷'),'store')end
A(b('ÀÜGS...'),function()a.Block.raise(e,i)end)end
if#ad<4 then A(b('À'),function()a.confirm(b('ÀGÊDã?'),b('öiLSC')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,i)end),b('À'))end)end
end
return Q,f.b and(b('ùBÁ DS[')..a.lower(f.bk and _.placeName(f.bk)~=''and _.placeName(f.bk)or T(a8[f.bk]or ba[f.b]))..b('HÀN= DG+DãWEJDS.'))or b('Ğ£Dã DFêÓDGSH÷ÛR×CKÜÕ&WBjY.'),ad
end
cn();local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return Q,b('Ğ—rd*Ø.'),ad
elseif a8[g.t]then
local c=g.t
local dL=({hall={'ĞœÑFÔhFqTAAõz*Ø.'},bank={'ı=SiAP.'},club={'÷ìçFjFo.'},park={'÷TçFÌiAhtÅEÎw@HĞ—wILTqõÒWNÔ.'},church={'Ğ¢FŞÛeFzÎZ.'}})[c]
if ab then
if c=='hall'then A(bn and b('ö ')or b('ö'),a.go('politics'))elseif c=='bank'then A(b('ö'),function()a.open('edu_law',2)end)elseif c=='club'then A(b('ö'),function()a.open('underworld',1)end)
elseif c=='park'then A(b('ÀàİIÇ1 '),bq(60,0,function()be(10,6);return b('Ğ§fğÖ&çHùNi-10.')end))else A(b('ÀÎUI ÉÇ30 ó'),bq(30,0,function()be(6,3);return b('÷F]HùNi-6.')end))end
end
if c=='park'or c=='church'then bE()end
local ap=a.Owner.of(e,i);if ab and ap then bt(ap)end
return T(a8[c]),T(dL),ad
end
local ai=l.landPrice(e,i)local am=g.t=='house'and(b('÷ÜOC')..b8(g.c or 5)..', '..(g.c or 5)..'/10. ')or''
if ai then
am=am..(a.Works.razeMan(g)>0 and(b('Ğ fDíãXE')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,'raze',nil,'me')))..'. ')or'')local k=bB(e,i)if k then am=am..b('Ğ ZR jY[wIêÓLDåø.')end
local f=a.Owner.of(e,i)if f then
local aB=a.Owner.notice(e)[i]am=am..(aB and g.t=='house'and b('ÀGØÁÒ[')..a.lower(T(aB.h[1]))..b('FÜOC')..aB.cond..b('/10FZ]K')..aB.rooms..'. 'or a.Owner.sells(f)and b('ÀGØÁdB')..a.dollars(a.Owner.price(f))..'. 'or b('ùCŞØÁÒFÓŞåêeH'))..(f.town and b('Ğ—rd*Ø.')or b('Ğ¥: ')..f.name..'.')
if ab then
if aB and g.t=='house'then A(b('ıåÇ')..a.dollars(aB.price),function()a.confirm(b('ı: ')..T(aB.h[1])..'?',b('÷ÜOC')..aB.cond..b('/10FZ]K')..aB.rooms..'.',aZ(function()return a.Market.buyHome(e,aB)end),b('ı'))end)end
bt(f)end
elseif ab then
A(b('ıåÇ')..a.dollars(ai),function()a.confirm(b('ıåDã?'),T(ba[g.t])..'. '..b('Ğ¦ ')..a.dollars(ai)..b(',   ')..a.dollars(d.cash)..'.',aZ(function()return l.buyLand(e,i)end),b('ı'))
end)end
if g.t~='house'or(g.c or 5)<=2 then cn()end
if bn and g.t~='free'then bE()end
end
return T(ba[g.t]),am,ad
end
l.describe=bN
function l.nameOf(e,i)return(bN(e,i,false))end
local function cM()local e=l.cid or x.S(a.hero)
local p=e and x.Cities()[e]if not p then return nil end
return e,p,e==x.S(a.hero)end
function l.show(e,i)l.cid=e;l.mode=nil;l.back=nil
l.settle(e)if i then l.sel=i;l.d=I((i-1)/an)+1 end
a.screen='town'end
function l.showFirm(k)
l.settle(k.cid)for i,g in pairs(l.own[k.cid]or{})do if g.k=='firm'and g.f==k.id then return l.show(k.cid,i)end end
l.show(k.cid)end
local function dd()local e,p,ab=cM()if not e then a.screen='map';return end
l.settle(e)local j=l.districts(p)
l.d=L(l.d or 1,1,j)local ac=l.plan(e)if not l.sel or I((l.sel-1)/an)+1~=l.d or not ac[l.sel]then l.sel=(l.d-1)*an+1;for i=(l.d-1)*an+1,l.d*an do if ac[i].t=='own'or ac[i].t=='hall'then l.sel=i;break end end end
a.header(x.title(p)..': '..b('Ûæ*Ø'),(a.Past and a.Past.ruinText(e)and b('ÀÎC=[')..a.Past.ruinText(e)or b('ùSCpØOC^ADã'))..(ab and''or b(' Â·RiMFßE~U')))
local ap=I(464/(j+1))for c=1,j do
a.btn(8+(c-1)*ap,68,ap-4,42,a.Ward.name(e,c),function()l.d=c;l.sel=nil;l.mode=nil end)if c==l.d then a.ink(12+(c-1)*ap,103,ap-12,4)end
end
a.btn(8+j*ap,68,ap,42,b('÷'),function()a.Ward.show(e,l.d)end)
a.tabCount,a.tabActions=j,{}for c=1,j do a.tabActions[c]=function()l.d=c;l.sel=nil;l.mode=nil;a.filter=c end end
a.filter=l.d
local aI,dz=a.TownArt,a.oy
a.oy=0
aI.draw(e,l.d,ac)aI.pick((l.sel-1)%an+1)dr(e,ac,l.d)a.hit(0,130,480,396,function(W,n)
local c=W and aI.touch(W,n)if c then l.sel=(l.d-1)*an+c;l.mode=nil end
end,'plan')a.oy=dz
if l.mode=='city'and aV(e)then
local r,aY=a.Politics.ensureCityGov(e)a.bold(16,511,b('Ğ§ÆDG? ö TÉ')..a.dollars(aY),448,19)
local P,o,O=l.menu(e,0,6,635)for c=o,O do
local B=P[c]local bl=a.Works.plan(e,l.sel,'build',tostring(B[1]),'city')a.btn(8+(c-o)%2*234,532+I((c-o)/2)*34,230,32,T(B[2])..' '..a.dollars(a.Works.usual(e,bl)),function()local ah,E=l.canCity(e,l.sel)
if ah then a.Works.tender(bl)else a.err=E or b('Ğ— .')end
end)end
a.bottom(a.go('place'));return
end
local Q,am,ad=bN(e,l.sel,ab)a.bold(16,511,Q,448,21)a.wrap(am,536,448,21,#ad>2 and 2 or 3)for c,o in ipairs(ad)do
local cL=#ad>2
local ds=#ad%2==1 and c==#ad
a.btn(8+(c-1)%2*234,(cL and 584 or 614)+I((c-1)/2)*50,ds and 464 or 230,cL and 46 or 60,o[1],o[2])end
a.bottom(a.go(l.back or'place'))end
local function dc()local e,p,ab=cM()if not e then a.screen='map';return end
local J,a0=p.d,a.Politics
a.header(b('÷: ')..x.title(p),aV(e)and b('qæî')or b('Ñ ').._.mayor(p))a.tabs({b('Ğ›õ'),b('Ğ—'),b('ş')})local n=212
local function R(o,O)a.text(16,n,o,290,19);a.bold(300,n,tostring(O),168,19,true);n=n+31 end
local function al(j)j=V(j or 0);local N=tostring(j);while true do local c;N,c=N:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if c==0 then break end end;return N end
if p.ghost or not J then a.wrap(b('Ğ—wIOÆÉÁ.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
R(b('Ğ–'),al(J.pop));R(b('ş'),al(J.kids));R(b('ö'),al(J.adults));R(b('÷'),al(J.old))a.line(16,n,464,n);n=n+8
R(b('Ğ õ'),al(J.work));R(b('Ğ˜ÿ '),al(J.seek));R(b('÷éKîäDJ'),al(J.public));R(b('ùBDÈÅ=oİ'),al(J.private))
a.line(16,n,464,n);n=n+8
R(b('Ğ‘'),al(J.poor));R(b('÷=O+ÜPã'),al(J.middle));R(b('Ğ‘'),al(J.rich))a.line(16,n,464,n);n=n+8
R(b('Ğ Y^ÎIANEBY'),al(J.births)..' / '..al(J.deaths));R(b('ö'),al(J.doctors));R(b('ÀtO+BY'),al(J.crimes))
a.text(16,n+2,b('Ğœø ')..J.care..b(' ÇD~B')..J.clean..b(' Â·  ')..J.safe..b(' Â·s*A')..J.road,448,18)elseif a.filter==2 then
local P={}for c=1,23 do
local F=p.services and p.services[c]or p.business and p.business[c]
if F and F.count>0 then
local bT,cz,aM,B=11,1,0,0
for D=1,Y(F.open,5)do local f=l.grade(e,c,D);aM=aM+f;B=B+1;if f<bT then bT,cz=f,D end end
P[#P+1]={k=c,n=F.count,o=F.open,low=bT,u=cz,avg=B>0 and V(aM/B)or 0}end
end
local o,O=a.pager(716,#P,8)
for f=o,O do
local E=P[f]a.card(8,n-4,464,58,function()local ac=l.plan(e)for i=1,ac.n do if ac[i].t=='obj'and ac[i].k==E.k and ac[i].u==E.u then l.show(e,i);return end end
a.err=b('ùBÛÉÑàEØOWU.')end)
a.bold(18,n+2,_.placeName(E.k),290,19)a.bold(316,n+2,E.o..(E.n>E.o and b('  ')..E.n or''),120,19,true)a.text(18,n+28,E.avg>0 and(b('ÜOC&=r ')..E.avg..'/10'..(E.low<5 and b(' Â·  ')..E.low..b('FÏ@ ry')or''))or b(''),440,16)
a.bold(446,n+8,'â€º',22,26)n=n+62
end
else
R(b('À'),al(p.firms));R(b('ú*KBY'),'$'..al(p.turnover));R(b('ùMàABY'),'$'..al(p.tax))for r,c in ipairs({19,20,21,13})do local F=p.business and p.business[c];if F then R('  '.._.placeName(c)..' Â· '..F.open,'$'..al(F.tax))end end
a.line(16,n,464,n);n=n+8
if aV(e)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16 then
local aW,aY,c0=a0.ensureCityGov(e)local dF,dI,dx=a0.cityBudgetNumbers(e)R(b('ı Ñ'),a.dollars(aY));R(b('ĞœtÈWMà'),aW..'%');R(b('÷hiB=Qõ'),a.dollars(dF));R(b('Ğ fYiB=Qõ'),a.dollars(dI))
R(b('   OÚDGAÑJ'),a.dollars(l.revenue(e)));R(b('Ğ˜àW=Q'),a.dollars(dx));R(b('ú'),c0..'%')if aV(e)and ab then a.btn(8,n+6,464,54,b('ö TózÑJ'),a.go('politics'))end
else a.wrap(b('ıÏä@=QÈCJYRKßEÑäéÿCJ.'),n+4,444,24)end
end
a.bottom(a.go('town'))end
function l.tags(e)local M,p={},x.Cities()[e]
local d=a.person
local bX=#S.props(e)if bX>0 then M[#M+1]=bX==1 and b(' Á')or b('qC^Á[')..bX elseif S.lease and S.lease.cid==e then M[#M+1]=b('OUC^Á')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==e then M[#M+1]=b('')end
if a.Politics and a.Politics.mayorCid==e then M[#M+1]=b(' Ñ')end
local bi=0
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e then bi=bi+1;if bi==1 then M[#M+1]=k.name end end end
if bi>1 then M[#M+1]=b('AÿÁsQ[')..(bi-1)end
local cm={}for r,u in ipairs(p.cells)do cm[u]=true end
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do if cm[t.hex]then M[#M+1]=a.Transit.name(t)end end
for r,g in pairs(l.own[e]or{})do if g.k=='lot'or g.k=='rent'then M[#M+1]=b('');break end end
local f=a.Family and a.Family.p
if f and f.cid==e then M[#M+1]=f.n end
if d and d.home==e and not d.noKin then M[#M+1]=b('')end
return M
end
local function c_(a6)local j=C()-a6
return j<=0 and b('')or j<60 and j..b('sH]j')or j<720 and I(j/30)..b(' wH]j')or I(j/365)..b('æH]j')
end
local function db()a.header(b('Ğœ '),b('ùSFuiUIpT'))a.tabs({b('Ğ—  '),b('Ğ“  ')})local P={}for e,p in ipairs(x.Cities())do
if a.filter==1 then
local b6=l.tags(e)if#b6>0 then P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=table.concat(b6,', '),key=-#b6}end
elseif aC.seenDay[e]and aC.visited[e]then
P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=b('L=O+J ')..c_(aC.seenDay[e]),key=-aC.seenDay[e]}
end
end
if a.filter==1 then
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do
if not x.S(t.hex)then P[#P+1]={hex=t.hex,name=a.Transit.name(t),sub=b('DKs*[')..x.name(t.hex),key=0}end
end
end
table.sort(P,function(o,O)if o.key==O.key then return o.hex<O.hex end;return o.key<O.key end)
if#P==0 then a.wrap(b('ÀãBOCOÍEqÍHşZFJ~FjYäpLİdwIË.'),216,444,26)end
local o,O=a.pager(716,#P,6)for c=o,O do
local E=P[c]local n=208+(c-o)*83
local H=E.hex==a.hero or E.cid and E.cid==x.S(a.hero)a.card(8,n,464,77);a.hit(8,n,H and 464 or 334,77,function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil;a.screen='map'end)a.bold(18,n+7,E.name,310,21)a.wrap(E.sub,n+34,310,19,2)
if H then a.text(344,n+26,b(' '),120,18,true)else a.btn(344,n+10,122,56,b('À'),function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil
if E.cid and x.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function c9()local d=a.person
local N=V(d.stress or 0)local e=x.S(a.hero)local p=e and x.Cities()[e]if p and p.ghost then e,p=nil,nil end
a.header(b('ù: ')..N..b('  100'),N>=70 and b('=Q[rwEJDÁK×C=@FÍCjXU')or N>=45 and b(']OCJDÁFLB~Ï')or b('Á '))
a.box(8,72,464,18);a.ink(10,74,I(460*L(N,0,100)/100),14)local r,dH=a.Week.shelterInfo(d)local at=d.housing
local dy=(at=='own'or at=='relatives')and 8 or at=='rent'and 5 or 2
local aj=b('ùñIf&Oz')..dy..' ('..dH..b(';R&×ÁsZC8FL á+5FpÌøC2)H')
if a.Week.tempo=='hard'then aj=aj..b('Ğ¢Á+r J~iuz6 BTõ&@H')end
if d.traits and d.traits.shell then aj=aj..b('ıyduz2Rs@H')end
if(d.rentDebt or 0)>0 then aj=aj..b('şX B^Á êCÉØÁKLH')end
aj=aj..b('Ğ•ÿÁWNiJKhFuÛÔFXAAoİÈCèO.')local n=a.wrap(aj,100,444,23,6)+8
a.bold(16,n,b('Ğ§ÆLêzf:'),448,19);n=n+28
local function by(bm,bp,aS,cq,dh,dv)
a.btn(8,n,464,52,bm,function()if d.cash<aS then a.err=b('ù ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;d.stress=z(0,(d.stress or 0)-cq);d.satiety=Y(100,d.satiety+dh);d.mood=Y(100,(d.mood or 60)+dv);a.err=b('÷MEÍ:WNi-')..cq..'.'end)
end)n=n+57
end
if a.Week.tempo=='hard'then a.btn(8,n,464,52,b('÷år J~'),function()y.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢NIJ~UC uZ rë')end);n=n+57 end
if p then
by(b('À Ç1  Â·WNi-10'),60,0,10,-2,6)by(b('Ğ‘ Ç1  30 óF$4 Â·WNi-18'),90,4,18,12,10)if p.class>=2 then by(b('Ğ tJ Ç1  30 óF$9 Â·WNi-14'),90,9,14,65,14)end
a.btn(8,n,464,52,b('ÀàVhå õAÂ·WNi-3 Bw='),function()a.open('place',3)end);n=n+57
else
by(b('ÀÎUI àdÇ1  Â·WNi-7'),60,0,7,0,4)end
if n<626 then a.btn(8,n,464,52,b('ş@I~BÂ·WNi-12'),function()y.tx(function()a.Week.restDay()end)end);n=n+57 end
a.bottom(a.go('hero'))end
local function aG()l.own,l.fix,l.cid,l.sel,l.d,l.mode={},{},nil,nil,1,nil;aJ={}end
y.reg('town',{reset=aG,week_end=aO,year_end=function()aJ={}end,extra=function()return{o=l.own,f=l.fix}end,
setExtra=function(W)aG()l.own,l.fix=W.o or{},W.f or{}if(next(l.own)or next(l.fix))and#x.Cities()>0 then _.refresh()end
end,screens={town=dd,town_sum=dc,spots=db,nerves=c9},})
end
