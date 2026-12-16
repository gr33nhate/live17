local y=L17
do
local a=y.V
local I,Y,z,X,N,bd=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local b=a.L
local x,F,J=a.World,a.Hero,a.Scene
local U=J.dice
local function Q(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
local s={}a.Odds=s
local v
local function bz()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
v=bz()function s.get()return v end
local function a3()local d=a.person;if d and d.name then local ao=(d.birthY or 0)*400+(d.m or 1)*31+(d.day or 1);if v.w and v.w~=ao then v=bz()end;v.w=ao end;if not v.b and d and d.stats then v.b={};for c=1,6 do v.b[c]=d.stats[c]or 5 end end;return v.b or{5,5,5,5,5,5}end
function s.s(c)local d=a.person
local i=d and d.stats and d.stats[c]or 5
if not d then return i end
if c~=5 and(d.energy or 50)<20 then i=i-1 end
if c<=3 and((d.illness or 0)>=2 or d.inj)then i=i-2 elseif(d.illness or 0)==1 and c<=2 then i=i-1 end
if c<=2 and(d.satiety or 50)<15 then i=i-1 end
if(c==4 or c==6)and(d.stress or 0)>=80 then i=i-1 end
return N(i,1,10)end
local bL={{'fist',1,5,{'Ğ¢Á '},{'[ÏAdB*Ú^ÉOPF'}},{'pack',1,6,{'öõ'},{'iTjÚN Ñ‰Á 10ç,QÄM zà'}},
{'glare',1,7,{'Ğ¢Á '},{' õ Ñ‰: +12'}},{'wind',2,5,{'öHEKU'},{'TAIÑ‰O^ 8dENd*Ò'}},{'hard',2,6,{'ÿ'},{'ÃzOA]Vrè'}},
{'nine',2,7,{'ş '},{'ÕEVINÁdNrWIÆ zà'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'JUKQÅBpYL MÛT'}},{'duck',3,7,{'Ğ£Á'},{'XAdõj[ÁhÉÑ‰'}},{'trace',4,5,{'Ğ‘ '},{'QyFhÈeÒ^ 10'}},
{'learn',4,6,{'Ğ‘ '},{'rÁ~ÓNAQHIÓZdNr'}},{'law',4,7,{'ÿ=HpY='},{'ÉÑ‰RI@OLKÁÈeÒ'}},
{'charm',5,5,{'ş '},{' õ Ñ‰: +10'}},{'trade',5,6,{'Ğ¢S@ ëM'},{'Ô@jNõ Ñ‰ÁKhõÉyF'}},{'name',5,7,{'Ğ“ '},{'NTFÓNÁAQHIÓZdNr'}},
{'eye',6,5,{'Ğ“-'},{'MMAçILd HÚ'}},{'sense',6,6,{'Ğ¨åHVN]'},{'=Ay^[õQÖA]Vrè'}},{'deft',6,7,{'äÔŞ]F'},{'IÃÅC~^ÉOPFd*Ò'}},
}s.PERK=bL
function s.has(dp)return v.k[dp]==true end
function s.level()a3();return v.l,v.x,40+v.l*30,v.f end
function s.xp(i)if not a.person or not a.person.alive then return end
a3();v.x=v.x+z(0,X(i))while v.l<18 and v.x>=40+v.l*30 do
v.x=v.x-(40+v.l*30);v.l=v.l+1;v.f=v.f+1
local L=b('Ğ£ ')..v.l..b('! ĞœTÊÎò]VUsûş~üWûôËí')a.log(b('ú'),L);s.said=L;v.up=1
end
end
function s.canLearn(f)if v.k[f[1]]then return false,b('Ğ£ .')end
if(a.person.stats[f[2]]or 0)<f[3]then return false,b('ù: ')..a.lower(F.statNames()[f[2]])..' '..f[3]..'.'end
if v.f<1 then return false,b('ùORYjUGĞ˜KÁòójEe.')end
return true
end
function s.learn(f)local ag,B=s.canLearn(f);if not ag then a.err=B;return false end
return y.tx(function()v.k[f[1]]=true;v.f=v.f-1;v.up=nil;a.log(b('ú'),b('ù]VUs')..Q(f[4])..'.');return true end)end
local cT={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'ş Ñ‰'},{'ÿ'}}
function s.nick()local d,ax=a.person,1
for c=2,6 do if d.stats[c]>d.stats[ax]then ax=c end end
local aw=a.Street and a.Street.get()or{};local cW=a.Ring and a.Ring.get()or{}if(cW.w or 0)>=8 then return b('Ğ‘ø')elseif(aw.rep or 0)>=50 then return b('Ğ“EZjJø')elseif(aw.jobs or 0)>=12 then return b('Ğ¢')end
return Q(cT[ax])end
local bK={{''},{'óTJ]F'},{''},{''},{''},{''}}local function aR(ae,br,dt,dm)local i,ai=ae,{}for r,w in ipairs(br)do
local t,R=w[1],w[2]if w.k then t,R=(s.s(w.k)-5)*w.w,bK[w.k]end
t=X(t);i=i+t
if t~=0 then ai[#ai+1]={t,R,#ai}end
end
table.sort(ai,function(o,M)if bd(o[1])==bd(M[1])then return o[3]<M[3]end;return bd(o[1])>bd(M[1])end)return X(N(i,dt or 3,dm or 92)),ai
end
s.calc=aR
function s.why(ai,i)local p={}for c=1,Y(i or 3,#ai)do p[#p+1]=Q(ai[c][2])..(ai[c][1]>0 and' +'or' -')..bd(ai[c][1])end
return table.concat(p,', ')end
local function bh(e)return a.Politics and a.Politics.getFame(e)or 0 end
s.fame=bh
function s.fameWord(e)local i=bh(e)return i>=50 and b('  õ')or i>=15 and b('AyÌ] ÔE')or i>-15 and b('@QÖDV=õ')or i>-50 and b('AyÌ]KT')or b('@ Íudh')
end
function s.caught(e,ae)local d,p=a.person,x.Cities()[e or 0]local aw=a.Street and a.Street.get()or{cop={},heat={},rep=0}local dn=a.Street and a.Street.heat(e)or 0
local k=bh(e)return aR(ae,{{((p and p.d and p.d.safe or 5)-5)*4,{'ÕAÌEÍ'}},
{dn/4,{' Ñ‰'}},{aw.cop[e or 0]and-18 or 0,{'yH Øe'}},{k<0 and-k/6 or-k/10,k<0 and{'=B~@'}or{'ÕIB~@'}},{-F.craftLevel(d,24)/8,{''}},{-(aw.jobs or 0)/4>-8 and-(aw.jobs or 0)/4 or-8,{''}},
{s.has('trace')and-10 or 0,{' '}},{(F.trait(d,'scar')and 5 or 0)+(F.trait(d,'lame')and 4 or 0),{'+O=AÚTF'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function s.talk(e,ae,dK)local d=a.person;local k=bh(e)
return aR(ae,{{k=5,w=5},{k=4,w=1},{k/4,k<0 and{'=B~@'}or{'ÕIB~@'}},{s.has('charm')and 10 or 0,{' '}},{(dK or 0)/3,{''}},{a.Items and a.Items.hasItem(4)and 4 or 0,{'õ'}},
{F.trait(d,'scar')and-4 or 0,{''}},{F.trait(d,'record')and-4 or 0,{''}},},3,95)end
function s.scare(e,ae)local d=a.person;local k=bh(e)return aR(ae,{{k=1,w=4},{k=5,w=2},{-k/3,k<0 and{'=B~@'}or{'@BŞ&õwÏ'}},
{(a.Street and a.Street.get().rep or 0)/3,{'^jJø'}},{F.craftLevel(d,24)/8,{''}},{F.trait(d,'scar')and 6 or 0,{''}},{s.has('glare')and 12 or 0,{'Á '}},},3,95)end
function s.fight(ae,dw)
local d=a.person
return aR(ae,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{F.craftLevel(d,24)/4,{''}},{d.inj and-15 or 0,{''}},dw},4,94)end
function s.run(ae)return aR(ae,{{k=3,w=4},{k=2,w=4},{F.trait(a.person,'lame')and-20 or 0,{''}}},5,95)end
function s.sneak(ae)return aR(ae,{{k=3,w=5},{k=6,w=3},{s.has('soft')and 12 or 0,{' '}},{F.trait(a.person,'lame')and-8 or 0,{''}}},5,95)end
function s.prey()local d=a.person
return X(N(100-(s.s(5)-5)*9-(s.s(1)-5)*6-(s.s(6)-5)*4-F.craftLevel(d,24)/3-(a.Street and a.Street.get().rep or 0)/2+(F.age(d)>=60 and 20 or 0),20,190)*(s.has('sense')and 0.6 or 1))
end
function s.hit(i)return U(100)<=i end
local cQ=3
function s.cap(c)local av=F.age(a.person)local i=Y(10,a3()[c]+cQ)if c<=3 then i=i-z(0,I((av-42)/8))elseif c==6 then i=i-z(0,I((av-55)/10))end
return z(2,i)end
local function b6(c,ap,i)a.log(i>ap and b('Ğ ')or b('Ğ“'),F.statNames()[c]..': '..ap..' â†’ '..i..'.')end
function s.grow(c,b2)local d=a.person
if not d or not d.stats then return false end
local ap=d.stats[c];v.d[c]=C()if ap>=s.cap(c)then v.p[c]=Y(v.p[c],60);return false end
v.p[c]=v.p[c]+z(1,X(b2))if v.p[c]>=100 then v.p[c]=0;d.stats[c]=ap+1;b6(c,ap,ap+1);return true end
return false
end
function s.sink(c,b2)local d=a.person
local ap=d.stats[c]v.p[c]=v.p[c]-b2
if v.p[c]<0 then
if ap>2 then v.p[c]=70;d.stats[c]=ap-1;b6(c,ap,ap-1);return true end
v.p[c]=0
end
return false
end
function s.step(c)local d=a.person
local av=F.age(d)
local i=(12-d.stats[c])*0.9
if c<=3 then i=i*(av<30 and 1.2 or av<45 and 1 or av<60 and 0.65 or 0.4)end
if(d.illness or 0)>0 or d.inj then i=i*0.4 end
return z(1,X(i))end
local bx={{{'Ğ“+LÈÅ'},{'Ğ“B[~uCP]GÿIR=RHNË zNUø.'},16},
{{'Ğ‘AÄÌE['},{'÷ÅdJ Õw i×,K*ÒLj@èU.'},18},{{'Ğ¢ULÈŞÅ'},{'Ğ¢+ÈŞMAAWOÁjìÅ.'},14},
{{'ıULp[Ş'},{'Ğ˜C& ĞÊÒQæGĞ¢PÊ =OWZà.'},8},{{'Ğ¢I*ÆçÄ'},{'îBIJKPG÷+ÙJ &WHpRPÙh.'},8},
{{'äõ[FpCÖøá'},{'÷EÈÙÊBfJpKEÕGşEAÁßHArBfpAá.'},8},}function s.train(c)local d=a.person
if v.t==C()then a.err=b('äBSğ @ËsINABÚ.');return false end
if d.inj and c<=3 then a.err=b('÷=ã~ÊzËVI.');return false end
if d.energy<bx[c][3]+10 then a.err=b('ùOBGîou.');return false end
if d.stats[c]>=s.cap(c)then a.err=b('Ğ­HACfGş*VH*YQPë@F.');v.d[c]=C()end
if not a.Week.spend(60)then return false end
return y.tx(function()v.t=C();d.energy=d.energy-bx[c][3]local i=s.step(c)if c==4 then v.bk=v.bk+1 end
if c<=2 then d.satiety=z(0,d.satiety-5)end
s.xp(3);s.said=Q(bx[c][2])..(s.grow(c,i)and' '..F.statNames()[c]..b(' Á!')or'')
return true
end)end
function s.read(i)v.bk=v.bk+(i or 1)end
function s.knows()local d=a.person
local i=z(s.s(4)*10+(s.has('trade')and 15 or 0),s.s(4)*6+Y(40,v.bk*2),F.craftLevel(d,9)*2+30,F.craftLevel(d,11)*2+30)return i>=70 and z(5,45-X((i-70)*0.8))or nil
end
function s.guess(i,dG)local E=s.knows()if not E then return nil end
local bo=i*(100+(a.roll(dG or 1,977,2*E+1)-E-1)/2)/100
local w=bo>=400 and 50 or bo>=80 and 10 or bo>=20 and 5 or 1
return z(1,X(bo*(100-E/2)/100/w)*w),z(2,X(bo*(100+E/2)/100/w)*w)
end
function s.birthday(d)local av=d.age or F.age(d);a3()local function W(c,bk,df)if av>=bk and(av-bk)%df==0 then
if C()-(v.d[c]or 0)<60 and U(2)==1 then a.log(b('Ğ“'),F.statNames()[c]..b('sSÜNJCPfjIÚUá.'));return end
if d.stats[c]>2 then local ap=d.stats[c];d.stats[c]=ap-1;b6(c,ap,ap-1)end
end
end
W(1,46,4);W(2,48,4);W(3,50,5);W(6,58,6);W(4,74,6)end
local function aO(d)if not d.alive or not d.stats then return end
a3()if(d.illness or 0)>=2 then s.sink(1,12);s.sink(2,18)end
for r,E in ipairs(d.ail or{})do if(E.s or 1)>=2 then s.sink(2,6);s.sink(1,4);break end end
if d.satiety<12 then s.sink(1,8)end
for c=1,6 do if d.stats[c]>a3()[c]and C()-(v.d[c]or 0)>(c<=3 and 70 or 180)then s.sink(c,c<=3 and 5 or 2)end end
end
local cZ={{'ÄW[WE,AyRyõh'},{'ÃEFWN],wVÃ'},{'ZÅWMÛÆWÃWåÆ '},
{'rVXW=OVøeWÁ'},{'@ rèÜM@õL rè^[õ'},{'MÅALIWeVJ'}}local function de(n)local d=a.person
local bV=F.statNames()for c=1,6 do
a.card(8,n,464,70)a.bold(18,n+5,bV[c]..' '..d.stats[c],190,19)a.text(206,n+7,d.stats[c]>=s.cap(c)and b('')or b(' ')..s.cap(c),90,16)a.text(300,n+7,Q(bx[c][1]),166,15,true)
a.box(18,n+32,270,12);a.ink(20,n+34,I(266*N(v.p[c],0,100)/100),8)a.text(18,n+48,Q(cZ[c]),272,14)a.btn(300,n+28,166,39,d.stats[c]>=s.cap(c)and b('À')or'+'..s.step(c)..'%',function()s.train(c)end)n=n+72
end
a.wrap(s.said or b('ôAKeW1ÉyGĞ¢XB~OÜ OWÃzÚLÌX[.'),n+2,444,20,2)
end
local function da(n)local d,bV=a.person,F.statNames()local o,M=a.pager(610,#bL,6)for c=o,M do
local f=bL[c];local bZ=v.k[f[1]]a.card(8,n,464,62,function()s.learn(f)end)if bZ then a.box(11,n+3,458,56);a.box(12,n+4,456,54)end
a.bold(20,n+7,(bZ and'â— 'or'â—‹ ')..Q(f[4]),270,20)
a.text(296,n+9,bZ and b('')or bV[f[2]]..' '..d.stats[f[2]]..'/'..f[3],168,16)a.text(20,n+35,Q(f[5]),440,16)n=n+66
end
end
local function c4()local d=a.person;local dq,V,bX,bQ=s.level()a.header(b('Ğ '),s.nick()..b('qjEe ')..dq..b(' Â·  ')..V..b('  ')..bX)
a.box(16,72,448,14);a.ink(18,74,I(444*Y(V,bX)/bX),10)a.wrap(b('úKõÓÃ&,BÍÅ,LÏLdGĞ£EeÜÏ@ORTjUG÷]ÃÆs')..bQ..'.',94,444,21,2)
a.tabs({b('Ğ¢rUEÅ'),bQ>0 and b('Ğ£: ')..'+'..bQ or b('Ğ£')})if a.filter==1 then de(208)else da(208)end
a.bottom(a.back)end
y.reg('odds',{reset=function()v=bz();s.said=nil end,week_end=aO,
extra=function()return v end,setExtra=function(V)v=bz();for c,t in pairs(V or{})do v[c]=t end end,deal_cards=function(bf)bf[#bf+1]={b('ôË:jEe ')..s.level()..(v.f>0 and b('qò]VU!')or''),function()s.said=nil;a.open('train',v.f>0 and 2 or 1)end}end,
screens={train=c4},})
end
do
local a=y.V
local I,Y,z,X,N=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,Z,aC,F,T,J=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not J then return end
local U,cF=J.dice,J.say
local h={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=h
local cR={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local cP={{'ö'},{'ù'},{'÷Ñ„'},{'ı'},{'ÿ'},{'Ğ'},{'ö'},{'Ğ›'}}
local function Q(t)return b(t[1],t[2])end
local function C()return a.elapsed or 0 end
function h.kidAge(c)return I((C()-c.b)/365)end
local function a2(V)return a.year-V.by end
local function b5(R,aD)local L=R:match('%S+$')or''if a.ru then
local ae=L:gsub('Ğ°$','')
if ae:match('Ğ¾Ğ²$')or ae:match('ĞµĞ²$')or ae:match('Ñ‘Ğ²$')or ae:match('Ğ¸Ğ½$')then L=aD and ae..'Ğ°'or ae end
local ci=L:match('^(.*)ÑĞºĞ¸Ğ¹$')or L:match('^(.*)ÑĞºĞ°Ñ$')if ci then L=ci..(aD and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return L
end
h.surname=b5
local function bC()local d=a.person;return d.housing~='none'and d.homeCid==x.S(a.hero)and x.S(a.hero)or nil end
function h.together()return h.p and h.p.st>=2 and h.p.cid==x.S(a.hero)end
local function bv()local K={};for r,c in ipairs(h.kids)do if not c.away then K[#K+1]=c end end;return K end
h.atHome=bv
J.ext.love=function(r,t)if h.p then h.p.love=N(h.p.love+t,0,100);return b('Ğ‘ ')..(t>0 and'+'or'')..t..'.'end end
J.ext.bond=function(r,t,o)local c=h.kids[o.k or 0];if c then c.bond=N(c.bond+t,0,100);return c.n..b(':  ')..(t>0 and'+'or'')..t..'.'end end
J.ext.kidcraft=function(r,t,o)local c=h.kids[o.k or 0];if c then c.craft=t end end
J.ext.kidedu=function(r,t,o)local c=h.kids[o.k or 0];if c then c.edu=z(c.edu or 1,t)end end
J.ext.away=function(r,r,o)local c=h.kids[o.k or 0];if c then c.away=true end end
function h.canCourt(am)local d=a.person
return not h.p and am.trust>=45 and F.age(d)>=18 and math.abs(am.age-F.age(d))<=20
end
function h.court(am)local d=a.person
if not h.canCourt(am)then return false end
if d.cash<4 then a.err=b('äAPA]ÁDT $4.');return false end
if not a.Week.spend(120)then return false end
return y.tx(function()d.cash=d.cash-4
local ag=U(100)<=20+am.trust/2+(d.stats[5]or 5)*4-(F.trait(d,'scar')and 8 or 0)if not ag then
J.ext.tr(d,-4,{n=am.name})a.Social.lastLine=cF({'{n}jOhsûĞœÚBAá ÔEGÀF &LR×OhüGşÄ ø~,AP Hè.'},{n=am.name})
d.mood=N((d.mood or 60)-6,0,100)return true
end
h.p={n=am.name,f=am.fem,cid=am.cid,by=a.year-am.age,role=am.role,craft=am.craftId,love=35,st=1,seen=C()}a.log(b('÷'),am.name..b(':CP]B[U.'))J.push('love_first',{n=am.name:match('^%S+')or am.name,f=am.fem,c=am.cid})
a.screen='scene'return true
end)end
local function bT(dE)local f=h.p
if not f then return end
local i=f.n
h.p,h.due,h.want=nil,nil,false
for r,u in ipairs(aC.contacts)do if u.name==i then u.trust=Y(u.trust or 14,25)end end
a.log(b('÷'),i..': '..dE)
end
local function ch(aD,a_,R)local O,B=a.day,a.current()local c={n=R,f=aD,b=C()-a_*365,by=a.year-a_,m=B,d=Y(O,28),bond=a_>0 and 35 or 60,done=a_,edu=1}h.kids[#h.kids+1]=c
h.due,h.want=nil,false
a.log(b('÷'),b('öBVoP åF ')..R..'.')
return#h.kids
end
local function cB(aD,j)return Q((aD and cP or cR)[(j-1)%8+1])end
local function cv(aD,bk)for j=0,7 do
local i,b8=cB(aD,bk+j),false
for r,c in ipairs(h.kids)do b8=b8 or c.n==i end
if not b8 then return i end
end
return cB(aD,bk)
end
local function dN()return{{{'Ğ“FAjJøq $40'},function(d,o)if d.cash<40 then a.err=b('ù $40.');return false end
h.p.st=3
for r,u in ipairs(aC.contacts)do if u.cid==x.S(a.hero)then u.trust=N((u.trust or 14)+6,0,100)end end
return J.fx(d,{cash=-40,mood=25,stress=-20,fame=10,love=18},o)end,{'Ğ“iUNjÙA &rWÁÑ‰L ÁMQá+JuWE^JÉ EÃ.'}},
{{'Ğ yFhA]Áq $5'},function(d,o)if d.cash<5 then a.err=b('ù $5.');return false end
h.p.st=3
return J.fx(d,{cash=-5,mood=18,stress=-12,love=14},o)end,{'Ğ§TUK@BE,ÇCPfÛJ JÊGtHQRÃ ÄÅ.'}},
{{'Ğ•Ñ‰ÁQÕ[F'},{love=-8},{'ûĞ¥EWâ€”Ì]+ {n}Gâ€” Ğ¯ {|~} [FLÓÒí'}},}end
J.add({love_first={must=true,t={'ö Á'},x={'îÊJ^ÉyWAPÙJuWY[ yJ Ñ„=+G{n}ÓM@OİÌE {c},İKON]^çÏÒBILİ HWàSdËhGäjDHÇBËİÑ‰Fh.'},
o={{{'ÀE]ÎwKP'},{love=8,mood=14,stress=-10},{'ûşpIüWâ€”BMZJÊRGÿIdXjèBSğ.'}},{{'Ğ yMZFRBAÁWM åF'},{love=12,stress=-6},{'{n}BOLÇÜ]Ë ~G÷iVÄTRMZXuB ÁÅ.'}},
{{'Ğ '},{love=10,mood=16},{'÷HEQEACYGîQJWMKO.'}}}},wedding={must=true,t={'÷'},x={'{n}BHËjR=LÌ]+,ÇRÃIŞ@usûĞœ ëÁ MBGş@ &L^Ò,AdÛí'},o=dN},
quarrel_money={t={'ôS]RKeï'},x={'äBHzBOG{n} {Ş&|Ş&~}K@ÓZsûĞ£^RFÇBÔËhGĞ¢ ÔF =,BY*YBHË z?ü'},
o={{{'÷åFLQŞ&FAN'},{love=7,stress=4,craft={11,1}},{'äJRØLÉOrw~IAB&EC*H.'}},{{'ú[F $10^ ÔN]'},{cash=-10,love=10},{'{n} iãw×ÁÈyXWYHEV{&|&~}w ArÁ.'}},
{{'Ğ¥XÙFKPõ'},{love=-14,stress=-4,mood=-8},{'şPÜ@J~uGĞ§UFéXuA]Á,ò iã.'}}}},quarrel_time={t={'Ğ¢DV@OwÛ'},x={'Ğ£ëRNAHEÓG{n}^Ï@O S &rYGûĞ¯Çİ fGĞ¯İ HWHÓS@+@õB ]C*Hí'},
o={{{'ú×FhpIwÛ'},{love=14,stress=-10,energy=10},{'Ğ¦KeDàSÇBŞXuGĞ­HLdXByF.'}},{{'úÑŠUFWIêÉSÓÃ&'},{love=2,stress=3},{'{n} Å@OGùC*HAÁ èQåJ^çõQ[*Ò.'}},
{{'ûù^Ş=ü'},{love=-12,mood=-5},{'Ğ˜CI[,Ç^ãJG÷ÍJ iãwòŞ.'}}}},partner_ill={t={'Ğ–'},x={'{n} {ZÃz|ZÃz~}sXÌŞWËÇGû÷iİÁüWâ€”Ì]+ {|=}L EğOÉØ.'},
o={{{'t@FAIãq $9'},{cash=-9,love=12},{'öIİQEÅWÖÙLAy Õ.'}},{{'÷ÍFòãáBi'},{energy=-28,stress=8,love=15,craft={12,1}},{'ä rFõò BGî HVÙJ,B.'}},
{{'t=ÍFhWHİÁ'},{love=-15,mood=-6},{'ÀEXGù {n} {ZU|ZU~}WHéTAG÷fM.'}}}},partner_offer={t={'Ğ¥EÒVåH'},x={'{n}KPËCuisB&AÈNPØõ,Ke ÔE,òCPóÈhø^KÄSìøBIÆGûĞ¯ÇQfWåJBMèí'},
o={{{'ûtæWBIõuü'},{cash=26,love=4,stress=8},{'ĞœhøÊ ëJ^ MÒLCuÛGÀuÛdJ Ò.'}},{{'ûúü'},{love=8,mood=6},{'ÀuiQ@T^ÈÅVãNG{n} {ir|ir~}^DÉFw*ÒWà^Õ.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {r|r~}GùAEdÇİÓÃ.'}}}},partner_day={t={'ÿ '},x={'äBHzBMPFLKBŞG{n} {=êh|=ê~u}LBi+BLPå:QUVJÊWMYBSğKe?'},
o={{{'ş×FQ[Eq $7'},{cash=-7,love=14,mood=10},{'Ğ£ï[JGtÖsÑHdKeWY[ÊAPóQ+Ju.'}},{{'Ğ§NTé=FhWHpJ'},{love=5,mood=4},{'ûĞ¯ HV{Z|Z~}Wâ€”BÁh {n}Gâ€” ÀEHpÔoXuBàí'}},
{{'ûşeQÅ?ü'},{love=-6,mood=3},{'÷ŞpJGúÙQHAÁ-&ÅpJBT@.'}}}},leaving={must=true,t={'À×AM'},quiet=true,x={'Ğ§i[BHËjKPGûĞ¯DVõuWâ€”Ì]+ {n}Gâ€” ÀEH ÍuKTDYSDOGşVY[ wÛí'},
o={{{'ÀEÎR×Fh'},function(d,o)if h.p and U(100)<=40+(d.stats[5]or 5)*4 then h.p.love=32;h.p.seen=C();return b('Ğ§i[APÙh^ MÑ„GĞ­HQfUÓ,LÊRßH =O.')end
bT(b('ód*ÒÇAN.'));d.mood=z(0,(d.mood or 50)-25);d.stress=N((d.stress or 0)+18,0,100)return b('şPpÏ~u ÖÔGĞ¢pÏ@õWY[ rÒT.')end},
{{'tiwÚNÉi['},function(d,o)bT(b('I×JuQ-ÕE.'));d.mood=z(0,(d.mood or 50)-15)return b('äB&øÊÌ]+JRQSÍGtædAr.')end}}},
expecting={must=true,t={'ùydOd*Ò'},x={'{n}dPÁA ÄØLÌ]+ÇBIGıRULJçAåÚ,AI Ñ‰ÁBŞ&O,òAwVHTB&O T.'},
o={{{'úğFL &ø@F^ ØÚ'},{love=14,mood=22,stress=-8},{'÷fBUQNãJGîQNãJAÜO.'}},{{'÷IÈNPÎì*'},{love=10,energy=-12,craft={4,4}},{'ı* MãOhÉFAÃGÿHçrM.'}},
{{'À+=FhWHBIT'},{love=12,stress=-6},{'ûĞœVHèüWâ€”Ì]+ {n}Gö]ÁdFh zà.'}}}},born={must=true,t={'Ğ˜'},x={'ùWì+ÕWëVpKPõGtHç+W&YBPËWH {S|Á}ÓêJÇArGú×XuéÛFL.'},
o=function(r,o)local K={}for j=0,1 do
local i=cv(o.f,(o.i or 1)+j*3)K[#K+1]={{i,i},function(d)ch(o.f,0,i);d.mood=N((d.mood or 60)+25,0,100);if h.p then h.p.love=N(h.p.love+10,0,100)end;return b('Ğ¢PAwVåF ')..i..b('G÷FAdJÌDHDVO.')end}
end
return K
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şJÆì+ÕWèzÆVE@Ö,K@øFC ~G{n}W{m} O,ÇBi+^Ay^ETs{|=}ÉULÄÒÆCE]LBPêHBË.'},
o={{{'t[FLNÄeL [F'},function(d,o)if d.cash<25 then a.err=b('ädÛLRÍDT $25.');return false end
d.cash=d.cash-25
local j=ch(o.f,o.m,o.n);h.kids[j].craft=6
d.mood=N((d.mood or 60)+18,0,100)return cF({'Ğ§PæÉyCE]QGĞ§PæK@ {n} {E|E~}sûĞjAywÛ åF r*?ü Ğ‘ÛLRÍ[RÃJuA $25.'},o)end},
{{'Ğ£Ö:Ê Ñ‰ÁDVSHó'},{stress=5},{'ÀE]pBTBÙQQGîÇRPÙJu.'}}}},k1={t={'À '},x={'{n}BHË,KPupA &UÙ,Bi+^RTLAÄÜMO ÄØ.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§OVïLA ÄÅGtH Ñ‰ÁÓK@øF.'}},{{'şFwÖ {i|i}'},{bond=5,mood=12},{'{n} {ÕÁ|Õ~}wR=L {[+|[+~}QÇ ~ÕõsiÁ.'}}}},
k3={t={'ùT MÒ*'},x={'{n}Ì+L ÁAyÇQLUWİHç+YGşjIKzY,wAIã Ñ‰ÁK*Ò.'},
o={{{'Ğ‘FpAIq $10'},{cash=-10,bond=8,energy=-14},{'öIéAC*HQPCGĞ£J.'}},{{'şF zMN]LBÅ'},function(d,o)if(d.meds or 0)<1 then a.err=b('Ğ›MN@DO.');return false end;d.meds=d.meds-1;return J.fx(d,{bond=8,stress=6},o)end,{'ıÓO {n} {E|E~}İpIGĞ›AE^BO.'}},{{'ú@FÉLÇBF'},{energy=-30,stress=14,bond=10},{'Ğ¢+òŞGäÉOÁõ {n} {Ù|Ù~}jAy^Czà,LÊDVÒJJuwQğ.'}}}},
k5={t={'À'},x={'ûtàBøÇC[O? tàK EÛO? tàj^ÈXKe?ü {n}p[ÁBEAEpRfL^ M ÁÜO.'},
o={{{'úãF^A'},{bond=10,energy=-8,kidedu=1},{'ä +øFAuiÊBápÛJu.'}},{{'À+@FBÆÜO'},{bond=9,mood=8},{'Ğ¢PAhjJø =OWHBøéYXàT.'}},{{'ûîINW=ü'},{bond=-5},{'{n} {Á|~}BI@FjBfGúUÜãJRÔT.'}}}},
k7={t={'Ğ¨'},x={'{n} {óE|óE~}LA ÄÒGĞ£Şo*BMZs+Ñ„*=wMWÃÖÅLçURÃhA $8GĞ˜JCFQiïOwÛWTV&K~õ.'},
o={{{'÷IFA Yq $8'},{cash=-8,bond=6,kidedu=2},{'öCPóKe {n} {+Á|+~}dædÖTs{[|[~} HWìSDVX.'}},{{'Ğ£ÎwÛQAàI'},{energy=-16,bond=12,kidedu=2},{'Ğ‘ójŞJQ ïOGÀP]BX]dX ûHí'}},{{'ÀFQiïOQ ÔN'},{bond=-4,cash=4},{'{n} &MOALBi+Af oWHLÁBçUMá.'}}}},
k9={t={'Ğ K]ğï'},x={'ÿCÔj {g}ÉH-HBØJGûúBpÈTQÁGúQÖDVNGúdOBHEÎüGÀÁAßHAr NAdÖT.'},
o={{{'ú×Î'},{bond=14,mood=10,cash=-3},{'À^@J Ğ“eIXGúdËh Ø.'}},{{'äÖC ÔEK]'},{bond=2,energy=-5},{'{n} ÔËçÇ MKeGĞ“eIÊELK~OAWHQU.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢+Kğ ÖÆGöDV@&XKVûàí'}}}},
k11={t={'Ğ§ëVXÅ'},x={'÷ÕUéÁ {v}pjÔGt= ÄM XWYzTÓHW {|=}Bi+ÇAT@HWBÊ].'},
o={{{'öNÜIÃ&FjBÕUM'},{bond=12,energy=-14,trust=4},{'ıAPBÕU {|}^AAfE.'}},{{'ÿ~Î $4LQS]+F'},{cash=-4,bond=6},{'îUXusXÅdJKBfYK]ÅWYHIdzO.'}},{{'äMZF'},{bond=-10,stress=4},{'{n}d*ÒDV{h|~u}GĞ­HÇRTL H èWH ûV{I|I~}í'}}}},
k13={t={'ûîDàSÇQUÛOü'},x={'şPpÏ&WZÇ ÖÔGäKPdÛMsûùAÔÎüG{n} {óE|óE~}pRT zHL oPBoğOhAÒ .'},
o={{{'tÙFQKPBÙõpØ'},{bond=10,mood=8},{'Ğ§PæÉypMAPÙ~uBLIeÆáRMáL +Y.'}},{{'ú×ÎAQY'},{bond=4},{'ıjëÙ {n} {óÒ|ó~} {|Û}L {MZ|MZ~}sûĞ¨DàSí'}},{{'÷ğFKPBCO*'},{bond=-12,craft={4,1}},{'Ğ¢PDOKPLDOÓS]I.'}}}},
k15={t={'ı '},x={'{n}BHËBAáRTS E×GûĞœÚQI rFGĞ£Şo* @JWÛNP ÁW DV=õGĞ¢ M {óI|óI}?ü'},
o={{{'Ğ£ÎhK*VÂ· $45'},{cash=-45,bond=10,kidedu=3},{'ÀuÛLjŞJÑ‰éÔQBr[Gö MÕİuRAe.'}},{{'öFAB]Á råX'},function(d,o)
local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
local c=h.kids[o.k or 0];if c then c.craft,c.lv=ax,z(12,I(au*0.5))end
return J.fx(d,{bond=12,energy=-8},o)end,{'ÀP@ÓÃ&Ê~ç+]GîQ×J Á^ATVåH.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n}Dfõ {Ôê|Ôê~} iãWQH {MZ|MZ~}sûĞ‘CFA ïOí'}}}},k18={t={'Ğ§i[jKP'},x={'{n} {Xë|Xë~}AÑ‰GĞœX,òçUL HBCE] {|~}GûĞ¯dCFGÀI[í'},
o={{{'şF $30^wE'},{cash=-30,bond=14,away=1,mood=-4},{'tæjÁGî Ñ‰ÁwSÈJWèİHBÛÑ„Ä.'}},{{'úğFLÜNÎ'},{bond=8,away=1,mood=-6},{'şÛB&XBTÉy.'}},{{'tEÎR×Fh Õ'},{bond=-2,mood=4},{'{n} {×h|×~u}GĞ§i[BHËQçE@Fõ,BIÆ.'}}}},
k_letter={t={'ÀuiÜ {g}'},x={'tPB&AEG{n}CORÓÃo,Rì=oBAÕ^KLÈBEBI@OWÕEó JÊ.'},
o={{{'úOÎKJÆCui'},{bond=8,stress=-8},{'î ÔoJ^F +BEÅGîX ÒFBIUø.'}},{{'À $10'},{cash=-10,bond=7},{'Ğ§PæÈhøKeAPÙJusûıBC*Hí'}},{{'t@FAÌN'},{bond=10,mood=14,energy=-5},{'{n} {+|+~}^K@KğL {ŞU|ŞU~}AÁWHB+X.'}}}},
k_help={t={'tiÑ‰ÜKO'},x={'{n}ç~Á^BHìPGûĞ¢ {Yá|Yá}ÈeA=øF OGùBí'},o={{{'À'},{cash=24,bond=4,mood=8},{'À+UÛFRMZXu ÄÚWàK@F.'}},{{'öF H*Y^É'},{cash=4,bond=9,mood=10},{'Ğ§CJwQTŞ.'}}}},
kin_ill={t={'Ğ¢zIÛLwÛ'},x={'û{n}dzOG÷I@OR oüGöIAÌEV{c}dPÁKeAPÁ.'},o={{{'t~F $20^AIã'},function(d,o)if d.cash<20 then a.err=b('ù $20.');return false end;d.cash=d.cash-20;h.cure(o.n,92);d.mood=N((d.mood or 60)+4,0,100)end,{'Ğ§PæDfõé~ÜÏMs{n}jV{ÄïOh|ÄïOh}BAIGÿ=ËWÎdO.'}},
{{'t~F zMN]'},function(d,o)if(d.meds or 0)<1 then a.err=b('Ğ›MN@DO.');return false end;d.meds=d.meds-1;h.cure(o.n,80)end,{'tM ~ÉOrKğGîBŞ&J M.'}},
{{'äFWHéfOQH'},function(d,o)h.cure(o.n,55);d.stress=N((d.stress or 0)+10,0,100)end,{'ûtHü ÔEÒBX]GĞ¢*YKJT.'}}}},kin_parcel={t={'tMLwÛ'},x={'Ğ¯Ñ‰,RË MõG{n} {Xë|Xë~}Ae,AZÆòÅLpØsûù,DVÑYTGĞœDVfÆí'},
o={{{'äÍFòÅBI'},{rations=2,mood=14,stress=-8},{'úêKJÚKÄSSGĞ¢zDV@O.'}},{{'úIÎAÜO $8LCui'},{rations=2,cash=-8,mood=16,stress=-10},{'şe {n} {&|&~}WCui {Ş&|Ş&~}Bf.'}}}},
kin_help={t={'şÛİê~uçÏ'},x={'{n}COdE,LßH^HIë@OGöìøéMsûĞ¢BHË ETQPfÚW&ÉHAÁ ÔEí'},
o={{{'t~F $12^çEõ'},{cash=-12,mood=10},{'Ğ¢ oP {ÇS|ÇÁ}Q øOá.'}},{{'tEÎBfQi'},{energy=-5,stress=3},{'tŞUJpAPLjëGĞ£ëAQHéğ.'}}}},
kin_dead={must=true,t={'Ğ§Á=ÓM'},x={'{n}GÀuiéXBR[UWMAÁATGöìPVzËCSøÜB&ESC*H:ÊLIJ õWY[dJÈeÅá.'},
o={{{'tFİNÎhq $10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ iBHXd*VõÍWàÊKÛJGıÓMZÉH-HB]Á.'}},{{'ÿèB Íu'},{mood=-16,stress=4},{'÷ãÌr~ ET,wìø.'}}}},
kin_house={must=true,t={'ıõÜwÛ'},quiet=true,x={'Ğ êozd*ÒDOGù&+AÌEV{c}CP[çõ:w oPAGöÙ+CO & èWH*YDHÇÊÔË^Nr.'},
o={{{'ú×ÎwB'},function(d,o)T.addProp(o.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'äìhÜOÅAÒS E×GtfğAK=øF O.'}},{{'ÀE[FLAFKe'},function(d)d.cash=d.cash+120;d.mood=z(0,(d.mood or 60)-8);return'+$120'end,{'tØo*RÑ‰DVÄÎ Xõ.'}}}},
})function h.cure(i,c3)for r,c in ipairs(h.kin)do if c.n==i then c.sick=U(100)>c3 and C()+20+U(30)or nil end end
end
function h.weekCost()local u=0
for r,c in ipairs(bv())do local o=h.kidAge(c);u=u+(o<7 and 2 or o<16 and 3 or 1)end
return u
end
function h.weekIncome()
local f=h.p
if not f or f.st<2 then return 0 end
local cm=false
for r,c in ipairs(bv())do if h.kidAge(c)<3 then cm=true end end
local dM=Z.meanWeeklyWage(x.Cities()[f.cid])or 20
return cm and 0 or z(1,X(dM*0.2))end
local cU={1,3,5,7,9,11,13,15,18}
local cV={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function aO(d,af)if not d.alive then return end
local f=h.p
local a5,cy=h.weekCost(),h.weekIncome()d.cash=d.cash+cy
local b_=Y(d.cash,a5);d.cash=d.cash-b_
if af then af.family=(af.family or 0)+cy-b_ end
if b_<a5 then
for r,c in ipairs(bv())do c.bond=z(0,c.bond-3)end
if f then f.love=z(0,f.love-3)end
d.stress=N((d.stress or 0)+6,0,100)if af then af.note=b('şODV@ÖX^ fLR.')end
end
if f then
local cx=C()-(f.seen or 0)local cl=f.cid~=x.S(a.hero)if cx>21 or(cl and cx>10)then f.love=z(0,f.love-(cl and 3 or 2))elseif f.st>=2 and f.love<90 then f.love=f.love+1 end
if f.love<=12 and J.push('leaving',{n=f.n:match('^%S+')or f.n,f=f.f,c=f.cid})then return end
if f.st==2 and f.love>=75 and not f.asked and h.together()and J.push('wedding',{n=f.n:match('^%S+')or f.n,f=f.f})then f.asked=C();return end
if f.asked and C()-f.asked>120 then f.asked=nil end
end
if h.due and C()>=h.due and(not f or h.together())then
h.due=nil
if J.push('born',{f=U(2)==1,i=U(8)})then return end
h.due=C()end
for j,c in ipairs(h.kids)do
local o=h.kidAge(c)for r,G in ipairs(cU)do
if o>=G and c.done<G and not c.away then
c.done=G
if o<=G+1 and J.push('k'..G,{n=c.n,f=c.f,k=j})then return end
end
end
end
if C()<h.gap then return end
local _={}if h.together()then for r,L in ipairs(cV)do _[#_+1]={L,{n=f.n:match('^%S+')or f.n,f=f.f}}end end
for j,c in ipairs(h.kids)do
if c.away and h.kidAge(c)>=18 then _[#_+1]={(c.bond>=60 and d.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=j}}end
end
for r,c in ipairs(h.kin)do
if not c.sick then
local W=a2(c)>=62
_[#_+1]={W and U(2)==1 and'kin_ill'or U(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=d.home}}end
end
if#_>0 and U(3)==1 then
local E=_[U(#_)]if E[1]~=h.last and J.push(E[1],E[2])then h.last=E[1];h.gap=C()+26+U(24)end
end
end
local function du(d)local f=h.p
if f and h.want and not h.due and h.together()and f.love>=50 and(f.f and true or false)~=(d.sex==2)then
if z(f.f and a2(f)or 0,d.sex==2 and F.age(d)or 0)<45 and U(4)==1 then
h.due=C()+250+U(25);h.want=false
J.push('expecting',{n=f.n:match('^%S+')or f.n,f=f.f})end
end
for j=#h.kin,1,-1 do
local c=h.kin[j]local o=a2(c)if(c.sick and C()>=c.sick)or(o>=70 and U(1000)<=(o-66)*2)then
if not J.push('kin_dead',{n=c.n,f=c.f,c=d.home})then break end
table.remove(h.kin,j)
if#h.kin==0 then
d.noKin=true
J.push('kin_house',{c=d.home})T.syncHousing()end
break
end
end
end
function h.heirs()local K={}for j,c in ipairs(h.kids)do if h.kidAge(c)>=1 then K[#K+1]=j end end
table.sort(K,function(o,M)return h.kids[o].b<h.kids[M].b end)
return K
end
function h.continueAs(j)local W,c=a.person,h.kids[j]if not W or W.alive or not c then return false end
return y.tx(function()local bF=z(0,16*365+4-(C()-c.b))local a_=I(bF/365)if bF>0 then
local dO=a.year
local O,B,n=a.future(bF)
a.day=O;a.date(B);a.year=n;a.elapsed=C()+bF
for dP=dO+1,n do y.emit('year_end',dP)end
end
local av=h.kidAge(c)local L={}for as=1,6 do L[as]=N(I(((W.stats or{})[as]or 5)/2+2.5)+U(3)-2,2,9)end
local cp={}if c.craft then cp[c.craft]=c.lv or 14 end
local d={name=c.n..' '..b5(W.name,c.f),sex=c.f and 2 or 1,age=av,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=L,home=W.homeCid and W.homeCid>0 and W.homeCid or W.home,startCid=x.S(a.hero)or W.home,familyTier=W.cash>=400 and 3 or W.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=z(6,I(W.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=z(1,W.bagType or 1),tent=W.tent,skills={work=10,nav=10,drive=0,count=L[4]*4},crafts=cp,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local aK,dg,c1,cq=T.ownedHome,T.flats,T.bag,a.Under and a.Under.deadNpcs
for r,i in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local B=y.mods[i]if B then
if B.reset then B.reset()elseif B.unpack then B.unpack(nil)end
if B.setExtra then B.setExtra({})end
end
end
T.ownedHome,T.flats,T.bag=aK,dg,c1
if cq then a.Under.deadNpcs=cq end
for r,u in ipairs(aC.contacts)do u.trust=z(12,I((u.trust or 14)*0.5))end
local aT,f={},h.p
if f and a.year-f.by<80 then aT[1]={n=f.n,f=f.f,by=f.by};d.noKin=false;d.home=f.cid end
for as,g in ipairs(h.kids)do
if as~=j then local u=aC.addContact(g.n..' '..b5(W.name,g.f),g.f and b('')or b(''),d.home,0);u.trust=N(40+I(g.bond/3),40,80)end
end
local dj=h.gen+1
h.p,h.kids,h.kin,h.due,h.want,h.gap,h.gen=nil,{},aT,nil,false,C()+30,dj
J.q={}a.person=d
local G=d.home
if x.Cities()[G]and not x.Cities()[G].ghost then a.hero=x.cityHex(G)end
d.start=a.hero;d.startCid=x.S(a.hero)or G
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
x.updateRoutes()T.syncHousing()if a.Past then
a.Past.before={{c.by,b('Ğ êo*s')..W.name..b('GşON]İXAßH èw.')},{a.year,b('ùyfN]s')..a.dollars(d.cash)..b('Wë*ÁLK~B.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('äãXBiHo*T ëUQVEêos')..W.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(d.startCid,6)end
a.log(b('ù]QYzU'),d.name..b(', ')..av..b(' GĞ–İÕOh.')..(a_>0 and b(' ÀEX Os')..a_..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',d.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local cX={{'NrãOu'},{'ëÁoAN'},{' '}}local function dA(d,f)local aa=x.S(a.hero)==f.cid
local br={}local function A(p,aE)br[#br+1]={p,aE}end
A(b('öPA]Áq 2ÉW$3'),function()if not aa then a.err=f.n..b(' ëÁAÌEV')..x.title(x.Cities()[f.cid])..'.';return end
if f.day==C()then a.err=b('÷SğÊjèİJAPAN.');return end
if d.cash<3 then a.err=b('ù $3.');return end
if not a.Week.spend(120)then return end
y.tx(function()d.cash=d.cash-3;f.day,f.seen=C(),C();f.love=N(f.love+5,0,100);d.mood=N((d.mood or 60)+8,0,100);d.stress=z(0,(d.stress or 0)-10)end)
a.err=b('Ğ¥ . Ğ‘ +5.')end)A(aa and b('t[Eq $8WIADfõ')or b('ÀuiBQ[Yq $8'),function()if(f.gift or-9)>C()-7 then a.err=b('t[EjV^ßHDfz.');return end
if d.cash<8 then a.err=b('ù $8.');return end
y.tx(function()d.cash=d.cash-8;f.gift,f.seen=C(),C();f.love=N(f.love+8,0,100)end)a.err=b('Ğ‘ +8.')end)if f.st==1 then
A(b('Ğ–ÎAN'),function()
if not aa or not bC()then a.err=b('ùT ë*ÁARTÌEÍ.');return end
if d.housing=='rent'and T.lease and T.lease.kind=='dorm'then a.err=b('öRÑ‰ËA]ÁÇQ.');return end
if f.love<60 then a.err=b('ôT:D=dJF 60.');return end
y.tx(function()f.st=2;f.love=N(f.love+6,0,100);a.log(b('÷'),f.n..b('soP ëÁAN.'))end)end)
else
if not aa and bC()then
A(b('t@FCPFBõ['),function()if f.love<50 then a.err=b('ù=dJF 50.');return end
if d.cash<15 then a.err=b('ÀPæBHË $15.');return end
y.tx(function()d.cash=d.cash-15;f.cid=x.S(a.hero);f.love=f.love-5;f.seen=C();a.log(b('÷'),b('÷CP~AÌE ')..x.title(x.Cities()[f.cid])..'.')end)end)end
if(f.f and true or false)~=(d.sex==2)then
A(h.due and b('Ğ–Á Á')or h.want and b('Ğ¥Ö rÁM:K')or b('Ğ¥Ö rÁM:DO'),function()if h.due then a.err=b('ú×XuDf*s')..z(1,I((h.due-C())/7));return end
y.tx(function()h.want=not h.want end)end)end
end
A(b('Ğ y×Fh'),function()a.confirm(b('Ğ y×Fh?'),b('öPÙFßHdOÇ*GşOR×ÙhBAá.'),function()y.tx(function()bT(b('I×Ju.'))end);a.screen='family'end,b('Ğ y×Fh'))
end)return br
end
local function c5()local d=a.person
a.header(b('÷'),h.gen>1 and b('YzUV')..h.gen or nil)local n,f=72,h.p
if f then
a.card(8,n,88,94);a.Face.who(11,n+5,0.8,{name=f.n,fem=f.f or false,age=a2(f),cid=f.cid},f.love>=70 and 1 or f.love<30 and 2 or nil)
a.bold(106,n+4,f.n..', '..a2(f),360,22)a.text(106,n+34,Q(cX[f.st]),360,17)a.text(106,n+60,b('Ğ‘ ')..f.love,130,17);a.box(240,n+64,226,12);a.ink(242,n+66,I(222*N(f.love,0,100)/100),8)n=n+102
for r,w in ipairs(dA(d,f))do a.btn(8,n,464,48,w[1],w[2]);n=n+54 end
else
n=a.wrap(b('ÀÏQMDOGı[wPwNO 45,AÓS]rBÉXYQËh ût@F^B[Uí'),n,444,24)+8
end
a.line(14,n+2,466,n+2);n=n+10
local i=#h.kids
local b0=z(1,I((570-n)/56))local o,M=a.pager(650,i,Y(b0,5))for j=o,M do
local c=h.kids[j]a.card(8,n,464,50,function()h.sel=j;a.screen='kid'end)a.Face.draw(12,n+2,0.41,a.Face.kid(c),h.kidAge(c))a.bold(62,n+13,c.n..', '..h.kidAge(c),146,20)
a.text(210,n+15,c.away and b('ëÁÜÍ*T')or b(''),130,16)a.box(346,n+18,90,12);a.ink(348,n+20,I(86*c.bond/100),8)a.bold(446,n+8,'â€º',22,28)n=n+56
end
local aT={}for r,c in ipairs(h.kin)do aT[#aT+1]=c.n..' ('..a2(c)..')'end
if i==0 then n=a.wrap(#aT>0 and b('Ğ êoJs')..table.concat(aT,', ')..'.'or b('Ğ êozjèDO.'),n,444,22)+4 end
local p=x.city(a.hero)if p and(p.class or 1)>=2 and i<5 and(bC()and(d.housing=='own'or(f and f.st>=2)))then
a.btn(8,Y(n,592),464,50,b('öF rÁMLéõ&'),function()if h.adoptDay and C()-h.adoptDay<30 then a.err=b('öéõ DVãÑ‰VIZAÈhø.');return end
local k=U(2)==1
y.tx(function()h.adoptDay=C();J.push('adopt',{n=cv(k,U(8)),f=k,m=3+U(6)})end)
if J.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cc={{'ËhwÛ'},{'ÔËA Y'},{'Ñ‰'},{'UPËO'}}local function c8()local d,c=a.person,h.kids[h.sel]
if not c then a.screen='family';return end
local o=h.kidAge(c)a.header(c.n..', '..o,(c.f and b('Eê~u ')or b(' '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),o,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,b('Ğ‘ ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,I(326*N(c.bond,0,100)/100),8)local n=a.wrapAt((o<7 and b('tMAÁjàUsXMWzNUø,BX@.')or b('Ğ£Á: ')..Q(cc[c.edu or 1])..'.')
..(c.craft and' '..b('Ğ¢OçKs')..F.craftName(c.craft)..'.'or'')..b(' Ğ•JA ëpYËhWiTİÕÎLÄpßHSÉXM.'),136,124,330,24)+16
n=z(n,212)if c.away then
a.btn(8,n,464,62,b('äFCuiq 30È'),function()if(c.day or-9)>C()-7 then a.err=b('ÀuijèACÖ.');return end
if not a.Week.spend(30)then return end
y.tx(function()c.day=C();c.bond=N(c.bond+4,0,100)end)
a.err=b('Ğ‘ +4.')end)else
local function cO(bp,cu,aE)return function()if not bC()then a.err=b('şOwÛWÊAwE.');return end
if c.day==C()then a.err=b('äBSğ @Ë:BFQI.');return end
if d.energy<cu+5 then a.err=b('ùV@&OdEN.');return end
if not a.Week.spend(bp)then return end
y.tx(function()c.day=C();d.energy=d.energy-cu;aE()end)end
end
a.btn(8,n,464,62,o<10 and b('Ğ˜IFq 1É')or b('tFLQS]+Fq 1É'),cO(60,4,function()c.bond=N(c.bond+4,0,100);d.stress=z(0,(d.stress or 0)-8);d.mood=N((d.mood or 60)+6,0,100);a.err=b('Ğ‘ +4,  -8.')end))
if o>=8 then
a.btn(8,n+70,464,62,b('Ğ£ÎB] råq 2É'),cO(120,10,function()local ax,au=8,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
if c.craft~=ax then c.craft,c.lv=ax,0 end
c.lv=Y(z(5,I(au*0.7)),(c.lv or 0)+1);c.bond=N(c.bond+2,0,100)
a.err=F.craftName(ax)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function c6()local d=a.person
if not d or d.alive then a.screen='place';return end
a.header(b('ıHİÕË'))local n=a.wrap(b('ş,KXLAÑ‰R×ÙhB,KepÊàHQÔE HèGş,wTFLÈåH^ÓÃVANBİX ëõGĞ•J rÁTÈ,İÌ,QM ÇLUh 16.'),92,444,26)+14
for i,j in ipairs(h.heirs())do
if i<=5 then
local c=h.kids[j]a.card(8,n,464,70,function()h.continueAs(j)end)a.bold(20,n+9,c.n..', '..h.kidAge(c),400,22)a.text(20,n+40,Q(cc[c.edu or 1])..(c.craft and' Â· '..F.craftName(c.craft)or'')..b('qdJF ')..c.bond,410,17)
a.bold(446,n+18,'â€º',22,28)n=n+78
end
end
a.btn(8,706,464,58,b('ù'),a.go('bio_end'))end
local function aG()h.p,h.kids,h.kin,h.want,h.due,h.gap,h.gen,h.sel,h.last,h.adoptDay,h.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function h.begin(d)aG()J.rng=1+(a.seed*7+11)%99991
if d.noKin then return end
local av=F.age(d)for j,k in ipairs({true,false})do
local o=av+19+U(14)if o<78 then h.kin[#h.kin+1]={n=k and b('Ğœ')or b('úø'),f=k,by=a.year-o}end
end
end
y.reg('family',{reset=aG,week_end=aO,day_step=function(d)local B=a.current()if h.mon~=B then if h.mon then du(d)end;h.mon=B end
end,extra=function()return{p=h.p,k=h.kids,o=h.kin,w=h.want,d=h.due,g=h.gap,n=h.gen,l=h.last,a=h.adoptDay,m=h.mon}end,
setExtra=function(V)aG()h.p,h.kids,h.kin,h.want,h.due=V.p,V.k or{},V.o or{},V.w or false,V.d
h.gap,h.gen,h.last,h.adoptDay,h.mon=V.g or(a.elapsed or 0)+20,V.n or 1,V.l,V.a,V.m
if not V.o and a.person and(a.elapsed or 0)>0 then h.begin(a.person)end
end,deal_cards=function(bf)local f,i=h.p,#bv()bf[#bf+1]={b('÷: ')..(f and f.n..(i>0 and b(',KOwÛs')..i or'')or i>0 and b('OwÛs')..i or#h.kin>0 and b('EêoJ')or b('MDYS')),a.go('family')}
end,screens={family=c5,kid=c8,heir=c6},})
end
do
local a=y.V
local I,Y,z,X,N=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local x,F,T,cY,J=a.World,a.Hero,a.Items,a.Store,a.Scene
if not J then return end
local U=J.dice
local function Q(t)return b(t[1],t[2])end
local q={gap=30,mon=nil,workDay=-1,free=300}a.Home=q
local bM={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úSELB'},16,{'ÈQR 2CMADfõAç~Õõ'}},
{'furn',{'Ğœ*K ë*ø'},22,{' ø +20%'}},{'power',{'Ğ­z+àN]'},40,{'  :  +2  '},1900},{'pipes',{'öÕE]LA='},46,{' +2  õ,  -1  '},1885},
}q.UP=bM
local bI,cd,cS=12,6,4
q.MAX_ROOMS=bI
local cf={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'PUpIÃHQAÒ rå'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ı'},36,{' +1  õ,  Ñ   '}},{'rent',{'ı=& ë*ø'},26,{'ëzøC~Ë MõDfõWÖÔLBYT'}},
{'dorm',{'ı'},34,{'OVYÅ:wÔAQHIÓZd*Ò,LTdNr'}},{'shop',{'Ğœ'},70,{'e[QÈïWH*YCPóß&;Ad*ÌEÍC~d*Ò'},true},
{'plant',{'Ğ¦'},95,{'e[Qİ]N]WH*YCPóß&; :^NEUV-2'},true},{'bath',{'Ğ‘'},36,{'Pó -3 MAP; H*YCPóß&'},true,nil,true},
{'garage',{'Ğ“'},55,{'ÛÆDVõWriA]KÒz; H*YCPóß&'},true,1905,true},}q.ROOMS=cf
local bb={}for r,w in ipairs(cf)do bb[w[1]]=w end
function q.roomName(c)return c=='empty'and b('À×ì=&')or Q(bb[c][2])end
function q.total(m)local i=0;for r,k in ipairs(q.rooms(m))do i=i+#k end;return i end
function q.count(m,at)local i=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if c==at then i=i+1 end end end;return i end
function q.shape(m)local p={};for c,k in ipairs(q.rooms(m))do p[c]=#k end;return p end
local function cH(m)local w,an=m.r,m.up
for r,c in ipairs({'bath','garage'})do
if an[c]then
an[c]=nil
local i,G=0,nil
for r,k in ipairs(w)do i=i+#k end
for u,t in ipairs(w[1])do if t=='empty'then G=u end end
if not G and i<bI and#w[1]<cd then G=#w[1]+1 end
if not G then for r,dB in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for u,t in ipairs(w[1])do if t==dB then G=G or u end end end end
if G then w[1][G]=c end
end
end
end
function q.rooms(m,b4)if m.r then if m.up and(m.up.bath or m.up.garage)then cH(m)end;return m.r end
local bH=a.Market
b4=b4 or m.tp and bH and bH.HOMES[m.tp]and bH.HOMES[m.tp][8][1]or{2,1}local aA,w={},{}for k,i in ipairs(b4)do w[k]={};for u=1,i do w[k][u]='empty';aA[#aA+1]={k,u}end end
local an=m.up or{}local function bj(at)for r,cK in ipairs({'empty','living','kitchen','bed'})do
if cK=='bed'and at=='rent'then return end
for r,d in ipairs(aA)do if w[d[1]][d[2]]==cK then w[d[1]][d[2]]=at;return end end
end
end
if#aA>1 then w[#w][#w[#w]]='bed';bj('kitchen');if#aA>2 then bj('living')end else w[1][1]='bed'end
for r,c in ipairs({'work','books','nursery','lodger'})do if an[c]then bj(c=='lodger'and'rent'or c);an[c]=nil end end
if an.beds then for r,d in ipairs(aA)do w[d[1]][d[2]]='dorm'end;an.beds=nil end
if m.mode=='beds'then m.mode='rooms'end
m.r=w
if m.up and(m.up.bath or m.up.garage)then cH(m)end
return w
end
local aQ={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function q.ownRooms(m)local i=0;for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then i=i+1 end end end;return i end
function q.roomIncome(m,p)if not p or p.ghost then return 0 end
local an,P=m.up or{},{}
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do
if aQ[c]then
local t=aQ[c]if c=='shop'then t=t*(0.6+0.2*(p.class or 1))elseif c=='plant'then t=t*(an.power and 1.2 or 0.8)else t=t*(an.furn and 1.2 or 1)end
P[#P+1]=t
end
end end
table.sort(P,function(o,M)return o>M end)
local aM=0
for c,t in ipairs(P)do aM=aM+t*(c>6 and 0.7 or 1)end
if aM==0 then return 0 end
return z(1,X((T.weeklyRoomRent(p)or 6)*aM*(0.5+0.06*m.cond)*(1+(an.pipes and 0.12 or 0)+(an.power and 0.08 or 0)+(an.stove and 0.05 or 0))))end
local function b3(m,ah)
local d=a.person
if m.cond<4 then a.err=b('÷=ã~ ri:BHUwÛDV4.');return false end
if d.cash<ah then a.err=b('ùV@&O ')..a.dollars(ah-d.cash)..'.';return false end
return true
end
function q.setRoom(m,k,u,at)local S,O=q.rooms(m)[k],bb[at]if not S or not S[u]or not O or S[u]==at then return false end
if O[7]and not a.Market.hasYard(m)then a.err=b('öç@ÖVÑHÇQNEÎ:DeB]w.');return false end
if O[6]and a.year<O[6]then a.err=b('Ğ­HS Ñ‰ÁÇéÛJGtÕêow ')..O[6]..b(' .');return false end
if O[5]and k>1 then a.err=b('Ğ­H iT H*Y^CP]ß&è.');return false end
if aQ[at]and not aQ[S[u]]and not m.tenant and m==q.here()and q.ownRooms(m)<=1 then a.err=b('Ğ­HQfğì=&WVëÁoÊBá.');return false end
if not b3(m,O[3])then return false end
return y.tx(function()
local d=a.person
d.cash=d.cash-O[3];S[u]=at
d.mood=N((d.mood or 60)+3,0,100)return true
end)end
function q.allLet(m,at)local i=0
for r,k in ipairs(q.rooms(m))do for r,c in ipairs(k)do if not aQ[c]then i=i+1 end end end
local ah=i*bb[at][3]return i,ah,function()
if not b3(m,ah)then return false end
return y.tx(function()a.person.cash=a.person.cash-ah
for r,k in ipairs(m.r)do for u,c in ipairs(k)do if not aQ[c]then k[u]=at end end end
return true
end)end
end
function q.canAdd(m,k)local w=q.rooms(m)if not a.Market.hasYard(m)or q.total(m)>=bI then return false end
if k==#w+1 then return k<=cS end
return w[k]~=nil and#w[k]<(k==1 and cd or#w[k-1])end
function q.addCost(e,k)return z(16,X((T.homePrice(x.Cities()[e])or 300)*(k>1 and 0.19 or 0.22)))end
function q.addRoom(m,e,k)local ah=q.addCost(e,k)
if not q.canAdd(m,k)or not b3(m,ah)then return false end
return y.tx(function()a.person.cash=a.person.cash-ah
local w=q.rooms(m)w[k]=w[k]or{}w[k][#w[k]+1]='empty'm.f=(m.f or 1)+0.18
m.upkeep=(m.upkeep or 4)+1
a.log(b('ş'),(k>1 and b('ù@ì=&^P,AS ')or b('À+NEMÌH@WY= '))..q.total(m)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function q.upName(D,e)if D[1]=='stove'then return a.modernTown(e)and b('Ğ‘&rRHzU')or b('ù ')end
if D[1]=='garden'and a.modernTown(e)then return b('÷  ø')end
if D[1]=='power'and a.year>=1945 then return b('ù@İ]M')end
return Q(D[2])end
function q.target()local e=x.S(a.hero)if not e then return nil end
for r,m in ipairs(T.props(e))do if m==a.estate then return m,e end end
return q.here()
end
function q.here()local d,e=a.person,x.S(a.hero)local m=e and T.ownedHome[e]if m and not m.tenant and d.housing=='own'then return m,e end
end
function q.has(m,c)return m~=nil and q.count(m,c)>0 end
local function aj(m,c)return m and(m.up and m.up[c]or bb[c]and q.count(m,c)>0)end
local function cL(d)local ax,au=4,0
for u,t in pairs(d.crafts or{})do if t>au then ax,au=u,t end end
return ax,au
end
function q.buildKey(c)for j,D in ipairs(bM)do if D[1]==c then return q.build(j)end end end
function q.build(j)local D,d=bM[j],a.person
local m,e=q.target()
if not m or aj(m,D[1])then return false end
if D[5]and a.year<D[5]then a.err=b('Ğ­HS Ñ‰ÁÇéÛJGtÕêow ')..D[5]..b(' .');return false end
if m.cond<4 then a.err=b('÷=ã~ ri:BHUwÛDV4.');return false end
if d.cash<D[3]then a.err=b('ùV@&O ')..a.dollars(D[3]-d.cash);return false end
return y.tx(function()d.cash=d.cash-D[3]m.up=m.up or{};m.up[D[1]]=1
d.mood=N((d.mood or 60)+8,0,100)a.log(b('ş'),q.upName(D,e)..b('sSH].'))
return true
end)end
function q.evening()local d=a.person
local m=q.here()if not aj(m,'work')then return false end
if q.workDay==a.elapsed then a.err=b('äBSğAP×B]ÃeDVO:Ü.');return false end
if d.energy<20 then a.err=b('ùV@&OdEN.');return false end
if not a.Week.spend(180)then return false end
return y.tx(function()local u,au=cL(d)local cD=2+I(au/12)+U(2)q.workDay=a.elapsed
d.energy=d.energy-15;d.cash=d.cash+cD
F.gainCraft(d,u,1)a.err=F.craftName(u)..': +$'..cD..b(',  +1')
return true
end)end
J.ext.cond=function(r,t)local m=q.here();if m then m.cond=N(m.cond+t,1,10);return b('ş ')..(t>0 and'+'or'')..t..'.'end end
J.add({leak={t={'ı'},x={'ùõBQHMj~CP@ MGıjÄLjV@&O^ MNõõ,AfELA õõçÄØ.'},
o={{{'äğFçE*Ñ‰Mq $14'},{cash=-14,cond=1},{'ú^ÁAçÏVÚÕL ØITRÃÁ S.'}},{{'Ğ›æFBi'},function(d,o)local ag=U(100)<=45+(d.crafts[4]or 0);return J.fx(d,ag and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},o)..(ag and b(' ÷! À.')or b(' îBNJudNrWàQğJu.'))end},{{'t×Î Ñ‰ÁRTAfE'},{cond=-1,stress=4},{'ùõç@ÖILIO^AÁIGĞœXêRTI=.'}}}},
mice={t={'Ğœ'},x={'ıH-HİÏÈBçÄLR×pØL Á HàGtòãpBoTBTWMRUÜãõ.'},
o={{{'ÿNì&'},{mood=8,stress=-4,cash=-2},{'ıQir^ÈÒ,^AyL ÁBFGùÈjJ.'}},{{'ÿ Ñ‰'},{energy=-12,craft={4,1}},{'ş=øF Ñ‰zGş@øõÊR×JLj@èU.'}}}},
wall={t={'Ğ§HpRÃá'},x={'úÃRHJWQDá ïOQY]KTN,KOÅ +TLpYXe=D.'},
o={{{'ö '},function(d,o)local w=U(3);return J.fx(d,w==1 and{cash=18,mood=8}or w==2 and{mood=10}or{cond=-1},o)..(w==1 and b(' Ğ¢BH~dMB iOá.')or w==2 and b(' Ğ¢ zRXÆB[ÖGúw[h.')or b(' Ğ¢d~ ÄGĞ¢PR=Aì=o.'))end},{{'÷IUF +TLpzÎ'},{mood=8,stress=-5},{'Ğ TQåJAÓØGäDÁßH èwWH*YB Ñ„~S.'}}}},
lodger={t={'Ğ–ø'},x={'ö ëzø Ö,C~ËArLAÄİËRRTsiT JQ×ÎAì=oCUT?'},more={{'Ğ˜NÄejèBHË^jJø,QwÁ.'},{'Ğ˜IOR,Q SBX@WûÖí'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢PİÔëR×=J@õhQAáR=áGùYHÏB &Y.'}},{{'ĞœT,òp $6'},{cash=6,mood=4},{'úp~ÖBILBIÉH-HLEUT.'}},{{'ù'},{mood=-4},{'ÀUTjæJGĞ–zøQAàIBËC*øáQBH.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯Xğ r~ÜIFhpAVS:AOÅ z^ z,BféThAÁILBiB^ÍÕ.'},
o={{{'ô[FBf'},{trust=8,fame=4,mood=8},{'ĞœhøAyjSÑ‰JAá VXMáAÓÆCEï.'}},{{'úæÖ^ ÏT'},{cash=11,energy=-14},{'ıJAÁGşVPóWûÉNTNí'}},{{'ö+FAe'},{rations=4,energy=-10},{'ş@øFdTGıÏÒdXK=øF.'}}}},
guests={t={'À'},x={'÷ oQ MjAypJuKe,AKPBãÉÑ‰G÷Sğ E:K*U ENeU,LOo*LKÛLRÑ‰N@QiÑ‰.'},
o={{{'ş Ñ‰ $25'},{cash=-25,fame=14,mood=8},{'öéõoQJuòóRÍ~GĞ˜A Ñ„áJ,BRY.'}},{{'şFLOoõ $30'},function(d,o)if d.cash<30 then a.err=b('ù $30.');return false end;local ag=U(5)<=2;return J.fx(d,{cash=ag and 45 or-30,mood=4},o)..(ag and b(' ĞœMKÉNÅ MHÅQ~! öwjVÍu.')or b(' ĞIAOGĞ­Hd IKÉNÅ MHÅ.'))end},{{'ùYSÇéUÛF'},{fame=-4,stress=-2},{'ÿKPõwSB+JWHLDAT@.'}}}},
})local function aO(d,af)for r,E in ipairs(T.allProps())do
local e,m=E[1],E[2]local p=x.Cities()[e]if not m.tenant and m.cond>=3 then
local i=q.roomIncome(m,p)if i>0 then
d.cash=d.cash+i;m.wear=(m.wear or 0)+1
if af then af.earned=af.earned+i end
end
end
if aj(m,'garden')and a.current()>=5 and a.current()<=10 and e==x.S(a.hero)then
local aw=cY.swapActiveTown(e)if(aw.locker[1]or 0)<12 then aw.locker[1]=(aw.locker[1]or 0)+2;aw.dirty=true end
end
end
local m=q.here()if m then
local cI=q.count(m,'books')
if cI>0 then local u,au=cL(d);if au>0 then F.gainCraft(d,u,Y(2,cI))end end
if aj(m,'gym')then F.heal(d,1)end
if aj(m,'office')then F.gainCraft(d,16,1)end
if aj(m,'stove')and(a.current()>=11 or a.current()<=3)then F.heal(d,1)end
if aj(m,'pipes')then F.heal(d,2)end
if aj(m,'nursery')and a.Family then for r,c in ipairs(a.Family.atHome())do c.bond=Y(100,c.bond+1)end end
end
if(a.elapsed or 0)<q.gap then return end
local _={}if m then
_={'mice','wall'}if m.cond<=7 then _[#_+1]='leak';_[#_+1]='leak'end
if aj(m,'rent')then _[#_+1]='lodger'end
if aj(m,'garden')and(a.current()==9 or a.current()==8)then _[#_+1]='orchard';_[#_+1]='orchard'end
end
if d.cash>=600 and x.S(a.hero)then _[#_+1]='guests'end
if#_>0 and U(3)==1 then
local c=_[U(#_)]
if c~=q.last and J.push(c,{})then q.last=c;q.gap=(a.elapsed or 0)+35+U(30)end
end
end
function q.monthTax(d)local bP=-1
bP=bP+#T.allProps()return z(0,X((d.cash-q.free)*0.015))+z(0,bP)*4
end
local function a6(d,af)
local m=q.here()if m then
if aj(m,'stove')and(a.current()>=11 or a.current()<=3)then d.energy=Y(100,d.energy+5)end
if aj(m,'bed')then d.energy=Y(100,d.energy+4)end
if aj(m,'kitchen')then d.satiety=Y(100,d.satiety+5)end
if aj(m,'living')then d.mood=Y(100,(d.mood or 60)+2)end
if aj(m,'gym')then d.stress=z(0,(d.stress or 0)-1)end
if aj(m,'plant')then d.mood=z(0,(d.mood or 60)-2)end
if aj(m,'power')then d.mood=Y(100,(d.mood or 60)+2)end
if aj(m,'pipes')then d.stress=z(0,(d.stress or 0)-1)end
if aj(m,'bath')then d.stress=z(0,(d.stress or 0)-3)end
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
y.reg('home',{reset=aG,day_step=a6,week_end=aO,extra=function()local an={}for e,m in pairs(T.ownedHome)do if m.up then an[e]=m.up end end
return{u=an,g=q.gap,m=q.mon,w=q.workDay,l=q.last}end,setExtra=function(V)aG()for e,an in pairs(V.u or{})do if T.ownedHome[e]then T.ownedHome[e].up=an end end
q.gap,q.mon,q.workDay,q.last=V.g or(a.elapsed or 0)+30,V.m,V.w or-1,V.l
end,screens={home_up=c7},})
end
do
local a=y.V
local I,Y,z,X,N=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aH=a.L,a.roll
local x,Z,aC,F,T=a.World,a.Civic,a.Know,a.Hero,a.Items
local function Q(t)return b(t[1],t[2])end
local a9,cg=6,6
local ar=a9*cg
local l={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=l
local aJ={}local function C()return a.elapsed or 0 end
local function aX()aJ={};a.dirty=true end
l.touch=aX
local a8={[1]={'Ğ¨'},[2]={'öĞ£ÿ'},[3]={'Ğ‘ø'},[4]={'Àø'},[5]={'Ğ'},[6]={'ö'},
[7]={'ş'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'ÿ'},[14]={'ĞÑ'},[15]={'÷ø'},[16]={'ö'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ı'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àõ'},hall={'Ğ '},bank={'Ğ‘'},flat={'ı'},bc={'úÑ„'},sq={'÷'},club={'ı'},park={'À'},church={'÷'},
}local bJ={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'Y~AÌEÍ'}},{3,{'Ğ‘ø'},-8,7,{'ø +1'}},{4,{'Ğ£yHQJø'},-6,4,{' +1'}},
{11,{'t=ÉyF'},-5,5,{' +1'}},{'social',{'÷ø*TVë*Á'},-6,0,{'fÆVIWÃïDO'}},{'homes',{'Ğ– '},24,5,{' +$24  õ'}},
{21,{'Ğ '},18,4,{' +$18  õ'}},{16,{'ö'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},
{15,{'Ğ­zE×ø'},-8,5,{'OLB&Å'},1885},{22,{'Ğ '},-5,6,{'ø +1'}},{23,{'Àõ'},-4,5,{'ZÃ&RB~'}},{10,{'À'},-3,3,{'&AÌEÍ'}},
{12,{'Ğœ'},-4,4,{'åF Ø[BÔÎ'}},{2,{'Ğ£UPËO'},-10,8,{']AAÌEÍ'}},{'flat',{'ĞœTS@ÖÆw'},30,6,{' +$30  õ'}},
{'bc',{'Ğ‘-ø'},40,2,{' +$40  õ,   '},1925},{13,{'ÿ'},34,1,{' +$34  õ,  '}},{'sq',{'÷'},-2,3,{'MÅLAE'}},
{9,{'À'},-1,2,{'  '}},}l.MUN=bJ
local aP={}for r,B in ipairs(bJ)do aP[tostring(B[1])]=B end
l.MKEY=aP
local ba={free={'À'},wood={'Ğ Ñ‰'},field={'ú'},ruin={'ô@JÆ'},bld={'ÿ'},house={'Ğ– '}}
function l.districts(p)return p.ghost and 1 or N(p.class or 1,1,4)end
l.LAND=ba
local function aL(e)local w=l.own[e];if not w then w={};l.own[e]=w end;return w end
local function bW(j)local K,cb={},j-1
local ae,u,w=I(cb/ar)*ar,cb%ar%a9,I(cb%ar/a9)
for ct=-1,1 do for cs=-1,1 do
local o,M=u+cs,w+ct
if(cs~=0 or ct~=0)and o>=0 and o<a9 and M>=0 and M<cg then K[#K+1]=ae+M*a9+o+1 end
end end
return K
end
function l.plan(e)local u=aJ[e]local bs=a.Past and I(a.Past.ruinLevel(e)/10)*10 or 0
if u and u.y==a.year and u.z==bs then return u end
local p=x.Cities()[e]local i=l.districts(p)*ar
u={y=a.year,n=i,z=bs,shown={}}aJ[e]=u
local ab=aL(e)local bS=a.Works and a.Works.gone[e]or{}local function a7(g,bj,ay)local aU=bj and ar or i
local L=aH(e*131+ay,811,aU)for as=0,aU-1 do
local j=(L+as*7-1)%aU+1
if aU%7==0 then j=(L+as-1)%aU+1 end
if not u[j]and not ab[j]then u[j]=g;return j end
end
end
if not p.ghost then
a7({t='hall'},true,1);if not bS['church:1']then a7({t='church'},true,2)end
if p.class>=2 then a7({t='bank'},true,3);if not bS['park:1']then a7({t='park'},true,4)end;a7({t='club'},true,5)end
end
local bA=I(i*(p.class==1 and 0.42 or 0.5))local b1=0
local bD={}for c=1,23 do local H=p.services and p.services[c]or p.business and p.business[c];if H then bD[c]=H.open-(a.Works and not Z.private(c)and select(2,a.Works.gains(e,c))or 0)end end
for D=1,24 do
for c=1,23 do
local H=p.services and p.services[c]or p.business and p.business[c]local aU=c==19 and 24 or c==20 and 12 or 5
if H and not H.built and D<=H.count and D<=aU and(D==1 or b1<bA)then
local az=false
local aw=bS[c..':'..D]local cC=not aw and bD[c]>0
if cC then bD[c]=bD[c]-1 end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e and k.acqK==c and k.acqU==D then az=true end end
if not az and(D==1 and c<=12 or aH(e*17+c*100+D,816,100)>bs*0.7)then
u.shown[c]=(u.shown[c]or 0)+1
if aw~='x'then a7({t='obj',k=c,u=D,open=cC},D==1 and c~=13,c*100+D)end
b1=b1+1
end
end
end
end
local dC=p.d and p.d.poor and p.d.pop and p.d.poor/z(1,p.d.pop)or 0.3
for j=1,i do
if not u[j]then
local f=aH(e*977+j,812,100)local m=p.class==1 and 46 or 62
if p.ghost then u[j]={t=f<50 and'ruin'or'wood'}elseif bs>0 and aH(e*29+j,817,100)<=bs*0.8 then u[j]={t='ruin'}
elseif f<=m then u[j]={t='house',c=N(10-aH(e*13+j,813,6)-X(dC*4)+aH(e+j*3,814,3),1,10)}elseif f<=m+12 then u[j]={t='wood'}elseif f<=m+24 then u[j]={t='free'}elseif f<=m+34 then u[j]={t='field'}else u[j]={t='ruin'}end
end
end
for j,g in pairs(ab)do if j<=i then u[j]=g.k=='alt'and{t=g.tt,c=g.cc}or{t='own',o=g}end end
return u
end
local function dJ(e,k)if(k.acqK or 0)<=0 then return nil end
local ab,c,G=aL(e),k.acqK,nil
for j,g in pairs(ab)do if g.f==k.id then if g.k~='firm'then return nil end;G=j end end
local ap=G and ab[G]if G then ab[G]=nil end
k.acqK=0;aJ[e]=nil
local ac=l.plan(e)
k.acqK=c;if G then ab[G]=ap end
aJ[e]=nil
for j=1,ac.n do local g=ac[j];if g.t=='obj'and g.k==c and g.u==k.acqU then return j,G end end
end
function l.settle(e)local ab,ck=aL(e),{}local p=x.Cities()[e]if not p or p.ghost then return end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e and not k.at and(k.acqK or 0)>0 then
k.at=true
local j,W=dJ(e,k)if j and j~=W then if W then ab[W]=nil end;ab[j]={k='firm',f=k.id};aX()end
end
end
local ac=l.plan(e)local bg=false
local function bG(P,g)for r,aN in ipairs({'free','field','wood','ruin','house'})do
for r,j in ipairs(P)do
if ac[j]and ac[j].t==aN and not ab[j]then ab[j]=g;bg=true;ac[j]={t='own',o=g};return j end
end
end
end
local aA
local function bN()if not aA then aA={};local L=aH(e,815,ac.n);for as=0,ac.n-1 do aA[as+1]=(L+as*5-1)%ac.n+1 end end
return aA
end
for r,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==e then
ck[k.id]=true
local G,bu=nil,0
for j,g in pairs(ab)do if g.f==k.id then if g.k=='firm'then G=j elseif g.k=='shop'and not g.w then bu=bu+1 end end end
local f=not G and a.Block.want;if f and f[1]==e and ab[f[2]]and ab[f[2]].k=='lot'and not ab[f[2]].b then G=f[2];ab[G]={k='firm',f=k.id};a.Block.want=nil;bg=true end
if not G then G=bG(bN(),{k='firm',f=k.id})end
if G and not a.Biz.retail(k)and not k.illegal then
while bu<(k.ext or k.level or 1)-(k.ext and 0 or 1)do
local P=bW(G)for j,g in pairs(ab)do if g.f==k.id and g.k=='shop'then for r,as in ipairs(bW(j))do P[#P+1]=as end end end
if not(bG(P,{k='shop',f=k.id})or bG(bN(),{k='shop',f=k.id}))then break end
bu=bu+1
end
end
end
end
local aK,aN=0,#T.props(e)for j,g in pairs(ab)do
if g.f and not ck[g.f]then ab[j]=nil;bg=true
elseif g.k=='home'and not g.w then
if aK<aN then aK=aK+1 else ab[j]=nil;bg=true end
end
end
while aK<aN and bG(bN(),{k='home'})do aK=aK+1 end
if bg then aX()end
end
function l.rank(e,c,D)local i=D
for ay,t in pairs(a.Works and a.Works.gone[e]or{})do local o,M=ay:match('^(%d+):(%d+)$');if t and tonumber(o)==c and tonumber(M)<D then i=i-1 end end
return i
end
function l.grade(e,c,D)local p=x.Cities()[e]local cJ=a.Works and a.Works.gone[e]and a.Works.gone[e][c..':'..D]if cJ then return z(1,7-aH(e*7+c*31+D,821,3)-I((C()-(tonumber(cJ)or 0))/130)),a.year end
if not Z.private(c)then D=l.rank(e,c,D)end
local r,H,a4=Z.condition(p,c,D)H=H or 5
if not a4 and not Z.private(c)and not p.ghost then
H=H-aH(e*7+c*31+D,821,4)+1
if a.Mayor then for r,cz in ipairs(a.Mayor.LINES)do for r,f in ipairs(cz[4]or{})do if f==c then H=H-I(z(0,100-a.Mayor.level(e,cz[1]))/40)end end end end
H=z(1,H)end
local a6=l.fix[e]and l.fix[e][c..':'..D]if a6 and not a4 then H=Y(10,H+z(0,4-I((C()-a6)/180)))end
return H,a4
end
local function b9(H)return H>=9 and b('')or H>=7 and b('')or H>=5 and b('')or H>=3 and b('')or b('')
end
l.word=b9
local function aV(e)return a.Politics and a.Politics.mayorCid==e end
function l.fixCost(e,c,H)return 8+X((10-H)*a.Works.wage(e)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function l.repair(e,c,D)local a0=a.Politics
local H,a4=l.grade(e,c,D)
if not aV(e)or a4 or H>=9 then return false,b('Ğ iÇDe.')end
local a5=l.fixCost(e,c,H)local r,aY=a0.ensureCityGov(e)if aY<a5 then return false,b('ö  ')..a.dollars(aY)..'.'end
return y.tx(function()a0.treasury[e]=aY-a5
l.fix[e]=l.fix[e]or{};l.fix[e][c..':'..D]=C()a0.changeApproval(e,2)Z.refresh();aX()a.log(b('ĞœÑ'),Z.placeName(c)..b('sriBÍ~W-$')..a5..b(' .'))
return true
end)end
function l.revenue(e)local i=0
for r,g in pairs(l.own[e]or{})do if g.k=='m'and not g.w then i=i+aP[g.s][3]end end
return i
end
function l.store(k)for r,g in pairs(l.own[k.cid]or{})do if g.k=='store'and g.f==k.id and not g.w then return true end end
return false
end
local function ca(e)return T.homePrice(x.Cities()[e])or 400 end
function l.landPrice(e,j)local g=l.plan(e)[j]local L=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[g.t]or g.t=='house'and 0.16+0.04*(g.c or 5)return L and z(8,X(ca(e)*L*(j<=ar and 1.25 or 1)))
end
local bB
function l.firmNear(e,j)local ab=l.own[e]or{}for r,as in ipairs(bW(j))do
local g=ab[as]if g and g.f and(g.k=='firm'or g.k=='shop'or g.k=='store')then
for i,k in ipairs(a.Biz.firms)do if k.id==g.f and not a.Biz.retail(k)and not k.illegal and k.cond>0 then return k,i end end
end
end
end
bB=l.firmNear
function l.buyLand(e,j)local d,g=a.person,l.plan(e)[j]local ah=l.landPrice(e,j)if not ah then return false,b('Ğ­HjyHÇİ[Áh.')end
if d.cash<ah then return false,b('ùV@&O ')..a.dollars(ah-d.cash)..'.'end
return y.tx(function()d.cash=d.cash-ah
aL(e)[j]={k='lot',b=g.t~='free'and g.t or nil,c=ah}aX()a.log(b('ÿ'),b('ıejyHA G')..x.title(x.Cities()[e])..', '..a.dollars(ah)..'.')return true
end)
end
local function bR(bl,aF)return a.Works.start(bl,aF or a.Works.offers(bl)[2])end
function l.clearLand(e,j,aF)local g=aL(e)[j]if not g or g.w or g.k=='lot'and not g.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[g.k]then return false end
return bR(a.Works.plan(e,j,'raze',nil,'me'),aF)
end
function l.buildCost(e,aq,k)if aq=='shop'then return a.Biz.upgradeCost(k)elseif aq=='store'then return 220
elseif aq:sub(1,2)=='g:'then return a.Block.price(e,aq)elseif aq=='home'then return X(ca(e)*0.75)else return X(ca(e)*0.95)end
end
function l.shopsPlanned(k)local i=0
for r,g in pairs(l.own[k.cid]or{})do if g.k=='shop'and g.f==k.id and g.w then i=i+1 end end
return i
end
function l.canBuild(e,j,aq)local g=aL(e)[j]if not g or g.k~='lot'then return false end
if g.b then return false,b('÷=ã~ÓŞNËVyH.')end
local k=(aq=='shop'or aq=='store')and bB(e,j)if(aq=='shop'or aq=='store')and not k then return false,b('Ğ ÕDOAÒSp][.')end
if aq=='shop'and a.Plant.total(k)+l.shopsPlanned(k)+(k.b and 1 or 0)>=a.Plant.limit(k)then return false,b('Ğ‘*ÒQÑ‰Up]ÇQO.')end
return true
end
function l.build(e,j,aq,aF)local ag,B=l.canBuild(e,j,aq)if not ag then return false,B end
return bR(a.Works.plan(e,j,'build',aq,'me'),aF)end
function l.sellLot(e,j)local g=aL(e)[j]if not g or g.w or(g.k~='lot'and g.k~='rent'and g.k~='block')then return false end
return y.tx(function()local cw=I((g.c or 20)*0.75)a.person.cash=a.person.cash+cw
aL(e)[j]=(g.k=='rent'or g.k=='block')and nil or(not g.b and{k='clear'}or nil)aX()a.err=b('ÀE[Tp ')..a.dollars(cw)..'.'return true
end)end
function l.canCity(e,j)
local g=l.plan(e)[j]if not aV(e)or not(ba[g.t]or g.t=='own'and g.o.k=='clear')then return false end
if g.t=='house'and(g.c or 5)>2 then return false,b('ÿÍuçrÅwG÷=ã~ S^ÕBÚN.')end
return true
end
function l.cityBuild(e,j,ay,aF)local ag,B=l.canCity(e,j)if not ag or not aP[ay]then return false,B end
return bR(a.Works.plan(e,j,'build',ay,'city'),aF)end
function l.site(e)l.settle(e)local ac=l.plan(e)for r,aN in ipairs({'clear','free','ruin','field','wood','house'})do
for j=1,ac.n do
local g=ac[j]if g.t==aN and(aN~='house'or(g.c or 5)<=2)or aN=='clear'and g.t=='own'and g.o.k=='clear'then return j end
end
end
end
function l.autoBuild(e,ay,aF)local j=l.site(e)if not j then return false,b('÷]ÃT JAÌEÍÇR×Xu.')end
return l.cityBuild(e,j,ay,aF)end
function l.menu(e,n,b0,G)local P={}for r,B in ipairs(bJ)do if not B[6]or a.year>=B[6]then P[#P+1]=B end end
local o,M=a.pager(G,#P,b0)return P,o,M
end
function l.ownName(g)if g.k=='m'then return g.mn and a.Alive.monument(g.mn)or Q(aP[g.s][2])end
if g.k=='block'or g.k:sub(1,2)=='g:'then return a.Block.name(g)end
local ce={firm={'ö '},shop={'ö ø'},store={'÷~p]['},home={'ö '},rent={'şÔÆw'},lot={'ö '},clear={'À'},raze={'÷'}}
return Q(ce[g.k]or ce.clear)end
local function aO(d,af)local a1={}for e,ab in pairs(l.own)do
local p=x.Cities()[e]for j,g in pairs(ab)do
if g.w then
if a.Works.tick(e,g,af)then
g.w,g.mw,g.ct,g.cw,g.st=nil,nil,nil,nil,nil;aJ={}local R=l.ownName(g)
if g.k=='raze'then a1[#a1+1]=function()a.Works.cleared(e,j,g)end
elseif g.k=='shop'then
for r,k in ipairs(a.Biz.firms)do
if k.id==g.f then
local dD=a.Biz.nextWorkshopProduct(k)a.Plant.rooms(k);k.ext=(k.ext or 0)+1;a.Plant.grow(k);k.cond=Y(10,(k.cond or 8)+1)
R=b('ø â„–')..k.level..(k.level<=3 and' ('..dD..')'or'')..b('GùÆÓÃŞ')k.lastEvent=b('ú ')..R..'.'end
end
elseif g.k:sub(1,2)=='g:'then a.Block.made(g)elseif g.k=='home'then
local cE=Z.monthlyRoomRent(p)or 40
T.addProp(e,{cond=10,upkeep=z(4,X(cE*0.18)),tenant=false,rentRate=cE,tp=4,f=1})elseif g.k=='m'then
if g.mv then a1[#a1+1]=function()a.Works.moved(e,g)end
elseif g.s=='social'then local o,M=a.Works.social(e,j);a.Politics.changeApproval(e,o-M);R=R..b('. Ğ‘ +')..o..b('%,BHo*ÆV-')..M..'%'
elseif not g.ci then a.Politics.changeApproval(e,aP[g.s][4])end
local L=tonumber(g.s)if L==1 and p.services and not p.services[1]then R=R..b('GúEOhBò]SÌ[')end
Z.refresh()end
if not g.ci or e==x.S(a.hero)then a.log(b('÷'),b('ñH]s')..R..'.')end
if af and not g.ci and not af.stopReason then af.stopReason=b('÷EMpYà=s')..R..'.'end
end
elseif g.k=='rent'and not g.g and p and not p.ghost then
local i=X((T.weeklyRoomRent(p)or 6)*1.5)d.cash=d.cash+i
if af then af.earned=(af.earned or 0)+i end
end
end
end
for r,aE in ipairs(a1)do aE()end
if#a1>0 then aX();Z.refresh()end
end
l.week=aO
local function dr(e,ac,O)local aI,cG=a.TownArt,{}local cj,c2={},nil
if e==x.S(a.hero)and a.Owner then cj,c2=a.Owner.notice(e)end
for i=1,ar do
local g=ac[(O-1)*ar+i]if g.t=='own'then
local f=g.o
local L=tonumber(f.s)or f.s
local bA=f.w and(f.k=='raze'and b(' ')or b(' '))..f.w or f.k=='m'and Q(a8[L]or{'ş'})or({lot=b(''),firm=b(''),shop=b('ø'),store=b(''),rent=b(''),block=b('Á'),home=b(' ')})[f.k]
if bA then aI.label(i,bA,f.k~='m'and f.k~='clear')end
else
local c=g.t=='obj'and g.k or g.t
if cj[(O-1)*ar+i]then aI.label(i,b(''),true)elseif aI.named(g,not cG[c])then cG[c]=true;aI.label(i,Q(a8[c]))end
end
end
end
local bK={{'Ğ¦'},{'À'},{'ÿ '},{'ú'}}
local function bO(e,j,aa)local p,g=x.Cities()[e],l.plan(e)[j]local d,bn=a.person,aV(e)local ad={}local function A(bm,aE)if#ad<4 then ad[#ad+1]={bm,aE}end end
local function aZ(aE)return function()local ag,B=aE();if B or not ag then a.err=a.err or not ag and(B or b('÷yÇ*.'))or nil end end end
local function bq(bp,aS,di)return function()if d.cash<aS then a.err=b('ù ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;a.err=di()end)end
end
local function be(i,B)d.stress=z(0,(d.stress or 0)-i);d.mood=Y(100,(d.mood or 60)+B)end
local function co()if bn then A(b('tNEÎÜÌE['),function()l.mode='city';a.page=1 end)end
end
local function bE()if bn then A(b('Ğ  '),a.go('orders'))end end
local function bt(f)A(f.town and b('ıÈÑÄRQØ')or b('ı '),function()a.Owner.go(e,j)end)end
local function bw(o,ay)return function()a.Works.tender(a.Works.plan(e,j,o,ay,'me'))end end
local function bc(o,ay)return' Â· '..b(' ')..a.dollars(a.Works.usual(e,a.Works.plan(e,j,o,ay,'me')))end
if g.t=='obj'then
local H,a4=l.grade(e,g.k,g.u)
local R=g.k==19 and select(2,Z.shopProfile(p,g.u))or g.k>=15 and g.k<=18 and Z.utility(p,g.k)or g.k==13 and(Z.placeName(13):gsub('Ñ‹$','')..': '..(p.items[g.u]and x.product(p,g.u)or''))or Z.placeName(g.k)local al=b('tNETA ')..Z.yearBuilt(p,g.k,g.u)..b(',BHUV')..b9(H)..', '..H..'/10. '
if not g.open then al=al..b('ÿ.')else
local dl=p.services and p.services[g.k]or p.business and p.business[g.k]local i=Z.staff(dl,Z.private(g.k)and g.u or l.rank(e,g.k,g.u))if(i or 0)>0 then al=al..b('Ğ õ ')..i..b(' . ')end
if Z.private(g.k)then local L,aW=Z.company(p,g.k,g.u);al=al..b('ú ')..a.dollars(X(L))..b('AÌ,^X ')..a.dollars(X(aW))..'.'end
end
if aa and g.open then
local c=g.k
if c==1 or c==2 then A(b('Ğ£'),function()a.open('edu_law',1)end)
elseif c==3 or c==22 then A(b('ı '),a.go('clinic'))elseif c==5 or c==6 or c==14 then A(b('Ğ‘'),function()a.open('transit',1)end)elseif c==19 or c==21 then A(b('ö'),a.go('shop'))elseif c==13 then A(b('ôÃ& Íu'),function()a.open('jobs',1)end)
elseif c==20 then A(b('ö'),function()a.open('jobs',2)end)elseif c==9 then A(b('úirFq 30È'),bq(30,0,function()be(5,5);return b('tHJ,İJ &JØGùPó -5.')end))
elseif c==12 then A(b('ÿÖq 1ÉW$1'),bq(60,1,function()be(8,8);if d.museumDay~=C()then d.museumDay=C();F.gainCraft(d,13,1)end;return b('Ğ¢ . ù -8,  +1.')end))end
end
local f=a.Owner.of(e,j)if f then al=al..(f.town and b(' ÿ[UVSE[WS]+FBÈÑE.')or b(' Ğ¥: ')..f.name..(a.Owner.sells(f)and b(',İ[Á.')or'.'));if aa then bt(f)end end
if a.Works.can(e,j)then bE()end
return R,al,ad
elseif g.t=='own'then
local f=g.o
local R=l.ownName(f)if f.w then
local az=f.py~='c'if f.st then
if az or bn then A(b('äğFKÄ'),function()a.Works.tender(a.Works.plan(e,j,'go',nil,az and'me'or'city'))end)end
return R,b('tŞLàB @WIÃ&BHË.'),ad
end
if f.cw then
A(b('úIÎ Ñ‰ÁRTS'),aZ(function()return a.Works.crew(e,j,1)end))if f.cw.n>0 then A(b('öPÙFRTSA ø'),aZ(function()return a.Works.crew(e,j,-1)end))end
return R,b('ôÃ&õB]WàXs')..f.cw.n..(f.cw.n>0 and b('Gú×XuDf*s')..f.w or b('GôÃ&BHË'))..'.',ad
end
return R,(f.ct and f.ct.n..b(', õ ')..f.ct.p..'. 'or'')..b('ú×XuDf*s')..f.w..'.'..(f.ct and f.ct.r>0 and b(' Ğ•Ñ‰Áp~Î ')..a.dollars(f.ct.r)..'.'or'')..(f.ct and f.ct.w and b(' ôÃ&BHË:DOKe.')or'')..(f.mv and b(' tHBÚB&EV[U.')or''),ad
end
if f.k=='m'then
if f.s=='bc'and aa then A(b('Ğ‘'),function()a.open('stock',1)end);A(b('ö'),function()a.open('jobs',2)end)end
if(f.s=='park'or f.s=='sq')and aa then A(b('tFq 1É'),bq(60,0,function()be(10,6);return b('Ğ§ydæBÅGùPó -10.')end))end
bE();local ao=a.Owner.of(e,j);if aa and ao then bt(ao)end
return R,(f.mn and b('Ğ‘EZWøOLÌ^ÌX.')or b('tNETÌEÕs')..Q(aP[f.s][5])..'.'),ad
elseif f.k=='firm'or f.k=='shop'or f.k=='store'then
local k,i
for as,E in ipairs(a.Biz.firms)do if E.id==f.f then k,i=E,as end end
if not k then return R,'',ad end
A(b('Ğ£IFKX'),function()a.Biz.selIdx=i;a.open('business',1)end)if a.Plant.has(k)and f.k=='firm'then A(b('ÿ'),function()a.Plant.open(k)end)end
local dk=not a.Biz.retail(k)and not k.illegal
if f.k=='firm'and aa then A(b('ÿÏFQBT'),function()a.confirm(b('ÿÏFKXQBT?'),k.name..b(':ÊQËV')..a.dollars(a.Biz.liquidationValue(k))..b('p MWH@LB&ÅGÿ[UR×OhAQBT,KXÇAPÙF.'),aZ(function()return a.Power.shut(e,j)end),b('ÿ'))
end)end
if f.k~='firm'and aa then A(b('÷')..bc('raze'),bw('raze'))end
return f.k=='firm'and k.name or R,b('ı ')..a.dollars(k.cash)..b(', ø ')..(k.level or 1)..b(',  ')..k.cond..'/10. '
..(not dk and b('úÍwõABi [U.')or a.Plant.total(k)>=a.Plant.limit(k)and b('ÿ]QNEe øJY.')or b('Ğ¦ iTéNEÎç [UõLJQ×Î^BfÚjãN.')),ad
elseif f.k=='home'then
local az=a.Works.homeAt(e,j)if not az then return R,'',ad end
if aa then A(b('Ğ£'),function()a.estate=az;a.screen='estate'end);A(b('ı'),function()a.estate=az;a.screen='home_up'end);A(b('Ğ­'),function()a.Block.open(e,j)end);A(b('÷')..bc('raze'),bw('raze'))end
return a.Market.homeName(az),b('÷ ')..az.cond..'/10. '..(az.tenant and b('÷[T ë*ø.')or''),ad
elseif f.k=='rent'or f.k=='block'then
if aa then A(b('Ğ­&ëLQÑ‰U'),function()a.Block.open(e,j)end);A(b('À'),function()a.confirm(b('ÀE[F [U?'),b('îQËV')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,j)end),b('À'))end);A(b('÷')..bc('raze'),bw('raze'))end
return R,b('Ğ–ø  ')..a.dollars(f.g and a.Block.income(e,f)or X((T.weeklyRoomRent(p)or 6)*1.5))..b('  õ.'),ad
elseif f.k=='lot'then
if aa then
if f.b then A((f.b=='house'and b('÷ÚNw')or f.b=='bld'and b('÷')or f.b=='wood'and b('îÄÎ')or b('Ğ yŞNÎ'))..bc('raze'),bw('raze'))
if f.b=='house'or f.b=='bld'then A(b('ÀPf~FQB]Áq ')..a.dollars(a.Block.takeCost(e)),function()a.Block.take(e,j)end)end
else
local k=bB(e,j)local function M(bm,aq)A(bm..bc('build',aq),function()local ag,B=l.canBuild(e,j,aq);if ag then bw('build',aq)()else a.err=B end end)end
if k and a.Plant.total(k)+l.shopsPlanned(k)<a.Plant.limit(k)then M(b('Ğ¦'),'shop')end
if k and not l.store(k)then M(b('÷'),'store')end
A(b('tNEÎ...'),function()a.Block.raise(e,j)end)end
if#ad<4 then A(b('À'),function()a.confirm(b('ÀE[FjyH?'),b('îQËV')..a.dollars(I((f.c or 20)*0.75))..'.',aZ(function()return l.sellLot(e,j)end),b('À'))end)end
end
return R,f.b and(b('äDÁBHËs')..a.lower(f.bk and Z.placeName(f.bk)~=''and Z.placeName(f.bk)or Q(a8[f.bk]or ba[f.b]))..b('GÀPfBEYjyH^ÕÓŞNÎ.'))or b('Ğ£yHÉNWiTBEÎG÷~A]VÍÒËw×ØB^p].'),ad
end
co();local ao=a.Owner.of(e,j);if aa and ao then bt(ao)end
return R,b('ÿÌE[.'),ad
elseif a8[g.t]then
local c=g.t
local dL=({hall={'ĞœÑ,ÊÃÏ,AMLdõOÌE[.'},bank={'ıfËLC~oë.'},club={'÷&ÅWZW+.'},park={'÷MÅWJLRNQAreGÿÍujM@õhDPó.'},church={'Ğ¢Ô,İ~T,COAY.'}})[c]
if aa then
if c=='hall'then A(bn and b('ö ')or b('ö'),a.go('politics'))elseif c=='bank'then A(b('ö'),function()a.open('edu_law',2)end)elseif c=='club'then A(b('ö'),function()a.open('underworld',1)end)
elseif c=='park'then A(b('tFq 1É'),bq(60,0,function()be(10,6);return b('Ğ§ydæBÅGùPó -10.')end))else A(b('tÍFA ÖVÂ· 30È'),bq(30,0,function()be(6,3);return b('÷ŞWÖ=GùPó -6.')end))end
end
if c=='park'or c=='church'then bE()end
local ao=a.Owner.of(e,j);if aa and ao then bt(ao)end
return Q(a8[c]),Q(dL),ad
end
local ah=l.landPrice(e,j)local al=g.t=='house'and(b('÷ ')..b9(g.c or 5)..', '..(g.c or 5)..'/10. ')or''
if ah then
al=al..(a.Works.razeMan(g)>0 and(b('Ğ yŞNMRYX ')..a.dollars(a.Works.usual(e,a.Works.plan(e,j,'raze',nil,'me')))..'. ')or'')local k=bB(e,j)if k then al=al..b('Ğ ÕAp]sÍu iTQ×Î ø.')end
local f=a.Owner.of(e,j)if f then
local aB=a.Owner.notice(e)[j]al=al..(aB and g.t=='house'and b('ÀE[Áhs')..a.lower(Q(aB.h[1]))..b(',BHUV')..aB.cond..b('/10,  ')..aB.rooms..'. 'or a.Owner.sells(f)and b('ÀE[Áhp ')..a.dollars(a.Owner.price(f))..'. 'or b('ùİ[Áh,òBEÎ iTG'))..(f.town and b('ÿÌE[.')or b('Ğ¥: ')..f.name..'.')
if aa then
if aB and g.t=='house'then A(b('ı Â· ')..a.dollars(aB.price),function()a.confirm(b('ı: ')..Q(aB.h[1])..'?',b('÷ ')..aB.cond..b('/10,  ')..aB.rooms..'.',aZ(function()return a.Market.buyHome(e,aB)end),b('ı'))end)end
bt(f)end
elseif aa then
A(b('ı Â· ')..a.dollars(ah),function()a.confirm(b('ıÎjyH?'),Q(ba[g.t])..'. '..b('Ğ¦ ')..a.dollars(ah)..b(',   ')..a.dollars(d.cash)..'.',aZ(function()return l.buyLand(e,j)end),b('ı'))
end)end
if g.t~='house'or(g.c or 5)<=2 then co()end
if bn and g.t~='free'then bE()end
end
return Q(ba[g.t]),al,ad
end
l.describe=bO
function l.nameOf(e,j)return(bO(e,j,false))end
local function cN()local e=l.cid or x.S(a.hero)
local p=e and x.Cities()[e]if not p then return nil end
return e,p,e==x.S(a.hero)end
function l.show(e,j)l.cid=e;l.mode=nil;l.back=nil
l.settle(e)if j then l.sel=j;l.d=I((j-1)/ar)+1 end
a.screen='town'end
function l.showFirm(k)
l.settle(k.cid)for j,g in pairs(l.own[k.cid]or{})do if g.k=='firm'and g.f==k.id then return l.show(k.cid,j)end end
l.show(k.cid)end
local function dd()local e,p,aa=cN()if not e then a.screen='map';return end
l.settle(e)local i=l.districts(p)
l.d=N(l.d or 1,1,i)local ac=l.plan(e)if not l.sel or I((l.sel-1)/ar)+1~=l.d or not ac[l.sel]then l.sel=(l.d-1)*ar+1;for j=(l.d-1)*ar+1,l.d*ar do if ac[j].t=='own'or ac[j].t=='hall'then l.sel=j;break end end end
a.header(x.title(p)..': '..b('~ÌE['),(a.Past and a.Past.ruinText(e)and b('tVfs')..a.Past.ruinText(e)or b('äáo^ [ULJjyH'))..(aa and''or b('qÊKzYWH*YBirF')))
local ao=I(464/(i+1))for c=1,i do
a.btn(8+(c-1)*ao,68,ao-4,42,Q(bK[c]),function()l.d=c;l.sel=nil;l.mode=nil end)if c==l.d then a.ink(12+(c-1)*ao,103,ao-12,4)end
end
a.btn(8+i*ao,68,ao,42,b('÷'),function()a.open('town_sum',1)end)
a.tabCount,a.tabActions=i,{}for c=1,i do a.tabActions[c]=function()l.d=c;l.sel=nil;l.mode=nil;a.filter=c end end
a.filter=l.d
local aI,dz=a.TownArt,a.oy
a.oy=0
aI.draw(e,l.d,ac)aI.pick((l.sel-1)%ar+1)dr(e,ac,l.d)a.hit(0,130,480,396,function(V,n)
local c=V and aI.touch(V,n)if c then l.sel=(l.d-1)*ar+c;l.mode=nil end
end,'plan')a.oy=dz
if l.mode=='city'and aV(e)then
local r,aY=a.Politics.ensureCityGov(e)a.bold(16,511,b('Ğ§HBE? ö MV')..a.dollars(aY),448,19)
local P,o,M=l.menu(e,0,6,635)for c=o,M do
local B=P[c]local bl=a.Works.plan(e,l.sel,'build',tostring(B[1]),'city')a.btn(8+(c-o)%2*234,532+I((c-o)/2)*34,230,32,Q(B[2])..' '..a.dollars(a.Works.usual(e,bl)),function()local ag,E=l.canCity(e,l.sel)
if ag then a.Works.tender(bl)else a.err=E or b('ÿÍuÇ*.')end
end)end
a.bottom(a.go('place'));return
end
local R,al,ad=bO(e,l.sel,aa)a.bold(16,511,R,448,21)a.wrap(al,536,448,21,#ad>2 and 2 or 3)for c,o in ipairs(ad)do
local cM=#ad>2
local ds=#ad%2==1 and c==#ad
a.btn(8+(c-1)%2*234,(cM and 584 or 614)+I((c-1)/2)*50,ds and 464 or 230,cM and 46 or 60,o[1],o[2])end
a.bottom(a.go(l.back or'place'))end
local function dc()local e,p,aa=cN()if not e then a.screen='map';return end
local O,a0=p.d,a.Politics
a.header(b('÷: ')..x.title(p),aV(e)and b('@ÌE')or b('Ñ ')..Z.mayor(p))a.tabs({b('Ğ›õ'),b('ÿ'),b('ş')})local n=212
local function S(o,M)a.text(16,n,o,290,19);a.bold(300,n,tostring(M),168,19,true);n=n+31 end
local function ak(i)i=X(i or 0);local L=tostring(i);while true do local c;L,c=L:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if c==0 then break end end;return L end
if p.ghost or not O then a.wrap(b('ÿÍuDHDVëÁ.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
S(b('Ğ–'),ak(O.pop));S(b('ş'),ak(O.kids));S(b('ö'),ak(O.adults));S(b('÷'),ak(O.old))a.line(16,n,464,n);n=n+8
S(b('Ğ õ'),ak(O.work));S(b('Ğ˜Ñ‰ '),ak(O.seek));S(b('÷ÌELBIÚ'),ak(O.public));S(b('äÉNÆCf+Ö'),ak(O.private))
a.line(16,n,464,n);n=n+8
S(b('Ğ‘'),ak(O.poor));S(b('÷fUw×H'),ak(O.middle));S(b('Ğ‘'),ak(O.rich))a.line(16,n,464,n);n=n+8
S(b('Ğ êXuLjPXpÌ'),ak(O.births)..' / '..ak(O.deaths));S(b('ö'),ak(O.doctors));S(b('ÀrNzUpÌ'),ak(O.crimes))
a.text(16,n+2,b('Ğœø ')..O.care..b('qÉH& ')..O.clean..b('qQÕ ')..O.safe..b('qwE ')..O.road,448,18)elseif a.filter==2 then
local P={}for c=1,23 do
local H=p.services and p.services[c]or p.business and p.business[c]
if H and H.count>0 then
local bU,cA,aM,B=11,1,0,0
for D=1,Y(H.open,5)do local f=l.grade(e,c,D);aM=aM+f;B=B+1;if f<bU then bU,cA=f,D end end
P[#P+1]={k=c,n=H.count,o=H.open,low=bU,u=cA,avg=B>0 and X(aM/B)or 0}end
end
local o,M=a.pager(716,#P,8)
for f=o,M do
local E=P[f]a.card(8,n-4,464,58,function()local ac=l.plan(e)for j=1,ac.n do if ac[j].t=='obj'and ac[j].k==E.k and ac[j].u==E.u then l.show(e,j);return end end
a.err=b('äC~VÑHS [UDO.')end)
a.bold(18,n+2,Z.placeName(E.k),290,19)a.bold(316,n+2,E.o..(E.n>E.o and b('  ')..E.n or''),120,19,true)a.text(18,n+28,E.avg>0 and(b('HUABfÚ ')..E.avg..'/10'..(E.low<5 and b(' Â·  ')..E.low..b(',De ri')or''))or b(''),440,16)
a.bold(446,n+8,'â€º',22,26)n=n+62
end
else
S(b('À'),ak(p.firms));S(b('úÃEpÌ'),'$'..ak(p.turnover));S(b('äXpÌ'),'$'..ak(p.tax))for r,c in ipairs({19,20,21,13})do local H=p.business and p.business[c];if H then S('  '..Z.placeName(c)..' Â· '..H.open,'$'..ak(H.tax))end end
a.line(16,n,464,n);n=n+8
if aV(e)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16 then
local aW,aY,c0=a0.ensureCityGov(e)local dF,dI,dx=a0.cityBudgetNumbers(e)S(b('ı Ñ'),a.dollars(aY));S(b('ĞœNÆ^X'),aW..'%');S(b('÷ÃÏpDfõ'),a.dollars(dF));S(b('Ğ yÔpDfõ'),a.dollars(dI))
S(b(' LDQNEÅÈÑI'),a.dollars(l.revenue(e)));S(b('Ğ˜HDfJ'),a.dollars(dx));S(b('ú'),c0..'%')if aV(e)and aa then a.btn(8,n+6,464,54,b('ö MOÈÑI'),a.go('politics'))end
else a.wrap(b('ıÙL ef*ÆVIÔA H*YÈÑLBÑ‰VI.'),n+4,444,24)end
end
a.bottom(a.go('town'))end
function l.tags(e)local K,p={},x.Cities()[e]
local d=a.person
local bY=#T.props(e)if bY>0 then K[#K+1]=bY==1 and b('@Vë*Á')or b('@Vë*Ás')..bY elseif T.lease and T.lease.cid==e then K[#K+1]=b('UÛOVë*Á')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==e then K[#K+1]=b('')end
if a.Politics and a.Politics.mayorCid==e then K[#K+1]=b(' Ñ')end
local bi=0
for r,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==e then bi=bi+1;if bi==1 then K[#K+1]=k.name end end end
if bi>1 then K[#K+1]=b(' Ñ‰Á : ')..(bi-1)end
local cn={}for r,u in ipairs(p.cells)do cn[u]=true end
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do if cn[t.hex]then K[#K+1]=a.Transit.name(t)end end
for r,g in pairs(l.own[e]or{})do if g.k=='lot'or g.k=='rent'then K[#K+1]=b('');break end end
local f=a.Family and a.Family.p
if f and f.cid==e then K[#K+1]=f.n end
if d and d.home==e and not d.noKin then K[#K+1]=b('')end
return K
end
local function c_(a6)local i=C()-a6
return i<=0 and b('')or i<60 and i..b('K.^Z')or i<720 and I(i/30)..b('Èå.^Z')or I(i/365)..b(' . ')
end
local function db()a.header(b('Ğœ '),b('äáoWHjÍF^ Mo'))a.tabs({b('ÿÍujÈe'),b('Ğ“  ')})local P={}for e,p in ipairs(x.Cities())do
if a.filter==1 then
local b7=l.tags(e)if#b7>0 then P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=table.concat(b7,', '),key=-#b7}end
elseif aC.seenDay[e]and aC.visited[e]then
P[#P+1]={hex=p.cells[1],cid=e,name=x.title(p),sub=b('fUÓ ')..c_(aC.seenDay[e]),key=-aC.seenDay[e]}
end
end
if a.filter==1 then
for r,t in ipairs(a.Transit and a.Transit.vehicles or{})do
if not x.S(t.hex)then P[#P+1]={hex=t.hex,name=a.Transit.name(t),sub=b('HËAwEs')..x.name(t.hex),key=0}end
end
end
table.sort(P,function(o,M)if o.key==M.key then return o.hex<M.hex end;return o.key<M.key end)
if#P==0 then a.wrap(b('tMDÍDàSAÒSGşWIÃ&WZ]LÈ=Qh ÍuBá.'),216,444,26)end
local o,M=a.pager(716,#P,6)for c=o,M do
local E=P[c]local n=208+(c-o)*83
local G=E.hex==a.hero or E.cid and E.cid==x.S(a.hero)a.card(8,n,464,77);a.hit(8,n,G and 464 or 334,77,function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil;a.screen='map'end)a.bold(18,n+7,E.name,310,21)a.wrap(E.sub,n+34,310,19,2)
if G then a.text(344,n+26,b(' '),120,18,true)else a.btn(344,n+10,122,56,b('À'),function()a.sel,a.center,a.layerKey=E.hex,E.hex,nil
if E.cid and x.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function c9()local d=a.person
local L=X(d.stress or 0)local e=x.S(a.hero)local p=e and x.Cities()[e]if p and p.ghost then e,p=nil,nil end
a.header(b('ù: ')..L..b('  100'),L>=70 and b('fsråXÓNÁA]VfeÚWzVZÃzF')or L>=45 and b('=èUVINÁ,QIÜÕÙF')or b('Á '))
a.box(8,72,464,18);a.ink(10,74,I(460*N(L,0,100)/100),14)local r,dH=a.Week.shelterInfo(d)local at=d.housing
local dy=(at=='own'or at=='relatives')and 8 or at=='rent'and 5 or 2
local ai=b('ùByBUÛO ')..dy..' ('..dH..b(';AB]ÁwV8,QçÏÒ 5,^jJøV2)G')
if a.Week.tempo=='hard'then ai=ai..b('Ğ¢Á oÓÃwO 6p MõBeG')end
if d.traits and d.traits.shell then ai=ai..b('ıwO 2AKeG')end
if(d.rentDebt or 0)>0 then ai=ai..b('şp ë*Á HèÇKÁQYG')end
ai=ai..b('Ğ•Ñ‰ÁDPó IBÏ,R~ó,wLÇ+ÆVrÒU.')local n=a.wrap(ai,100,444,23,6)+8
a.bold(16,n,b('Ğ§HQiOBy:'),448,19);n=n+28
local function by(bm,bp,aS,cr,dh,dv)
a.btn(8,n,464,52,bm,function()if d.cash<aS then a.err=b('ù ')..a.dollars(aS)..'.';return end
if not a.Week.spend(bp)then return end
y.tx(function()d.cash=d.cash-aS;d.stress=z(0,(d.stress or 0)-cr);d.satiety=Y(100,d.satiety+dh);d.mood=Y(100,(d.mood or 60)+dv);a.err=b('÷&X zà:DPó -')..cr..'.'end)
end)n=n+57
end
if a.Week.tempo=='hard'then a.btn(8,n,464,52,b('÷Î oÓÃ'),function()y.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢PÓÃ&OART o.')end);n=n+57 end
if p then
by(b('Àq 1ÉqDPó -10'),60,0,10,-2,6)by(b('Ğ‘q 1É 30ÈW$4qDPó -18'),90,4,18,12,10)if p.class>=2 then by(b('Ğ åHIq 1É 30ÈW$9qDPó -14'),90,9,14,65,14)end
a.btn(8,n,464,52,b('tS]+FB õáqDPó -3pdåf'),function()a.open('place',3)end);n=n+57
else
by(b('tÍFjRğq 1ÉqDPó -7'),60,0,7,0,4)end
if n<626 then a.btn(8,n,464,52,b('şeÜqDPó -12'),function()y.tx(function()a.Week.restDay()end)end);n=n+57 end
a.bottom(a.go('hero'))end
local function aG()l.own,l.fix,l.cid,l.sel,l.d,l.mode={},{},nil,nil,1,nil;aJ={}end
y.reg('town',{reset=aG,week_end=aO,year_end=function()aJ={}end,extra=function()return{o=l.own,f=l.fix}end,
setExtra=function(V)aG()l.own,l.fix=V.o or{},V.f or{}if(next(l.own)or next(l.fix))and#x.Cities()>0 then Z.refresh()end
end,screens={town=dd,town_sum=dc,spots=db,nerves=c9},})
end
