local A=L17
do
local a=A.V
local O,K,w,L,S,bH=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local b,al,W,co,ao,M=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local D,aR,an,u=al.G,al.finish,al.act,M.dice
local n,aH,bF,aj,cl=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function F(G)return b(G[1],G[2])end
local function C()return a.elapsed or 0 end
local H,s={},{}a.Army,a.Maim=H,s
local at={arm={{'ø '},{'÷YL W~HjfÍ^ 2FĞ¢ÁY×Ì*L Ç=pÖ,OMDQİÊX.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›~HLÉTJ]HjfÍFĞ¨A]Zäy,CİÊ yã.'},{{3,2},{2,1}}},eye={{'ø '},{'õ&ÏZfÍ^ 2FõoyLACEÆA.'},{{6,2}}},
blind={{'÷'},{'õ&ÏZfÍ^ 4FĞ Ì* G=~ *VÒCöLÔ]w~YVIVÊyÑ„VMVI@F÷Åp Ç=Æ=.'},{{6,4}}},
}s.KIND=at
for f,y in pairs(at)do a.Story.TRAITS[f]={y[1],y[2]}end
function s.has(c,f)local r=c and c.traits;return r and r[f]or nil end
function s.any(c)for f in pairs(at)do if s.has(c,f)then return true end end return false end
function s.give(c,f,aM,dU)local r=c.traits
if f=='eye'and r.eye then f='blind'end
if f=='deaf'or f=='shell'or f=='lame'then r[f]=r[f]or true
else
if r[f]then return nil end
r[f]=1
for B,t in ipairs(at[f][3])do c.stats[t[1]]=w(1,c.stats[t[1]]-t[2])end
end
c.health=w(8,c.health-15);c.mood=S((c.mood or 60)-25,0,100);c.stress=S((c.stress or 0)+25,0,100)
if dU then c.pension=w(c.pension or 0,L((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or c.startCid or 1])or 20)*0.35))end
local h=(aM and aM..' 'or'')..F(a.Story.TRAITS[f][1])..b('wÑG^[.')aj.add(h,true);a.log(b('Ğ£'),h)
local Q=a.Jobs.current
if Q and not H.f then local ak=s.unfit(c,Q.roleId,Q.craftId,Q.load);if ak then a.Jobs.quit();h=h..' '..b('÷×ÌGèWrİRÙe.')end end
if not H.f then M.push('maimed',{n=h})end
return h
end
local c1={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function s.unfit(c,aL,bj,cc)local bI,cb,cz,ct=s.has(c,'arm'),s.has(c,'leg'),s.has(c,'eye'),s.has(c,'blind')if ct and not(c1[aL]or bj==25 or bj==13 or bj==16 or bj==15)then return b('ÎË YX')end
if cz and(bj==19 or aL==60)then return b('PU Yp Ç=ÆCóö')end
if bI and(aL==14 or aL==15 or aL==72 or aL==50)then return b('ÎËPZÇÈ')end
if bI==1 and((cc or 1)>=2 or bj==19 or aL==60)then return b('İÊXCáÏÆCIÙe')end
if cb==1 and(cc or 1)>=2 then return b('İÊXArKf^îíÆİGH')end
if(bI or cb)and(cc or 1)>=3 then return b('J~ äW')end
if(bI or cb or cz or ct)and aL and aL>=116 and aL<=118 then return b('CEDZN')end
end
function s.noWheel(c)return s.has(c,'blind')and b('ìÆAotEFĞ•HdQ,OàÈLKÇ.')or s.has(c,'arm')==1 and b('úT Ç~ Ç=DZNóHFøfİÊ.')or nil end
function s.step(c)return(s.has(c,'leg')==2 and 1.3 or s.has(c,'leg')and 2 or 1)*(s.has(c,'blind')and 1.4 or 1)end
function s.price()return w(12,L((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or 1])or 20)*1.6))end
function s.aid(f)local c,k=a.person,s.price()
local a5=c.vet and true
if not a5 and c.cash<k then a.err=b('ø ')..a.dollars(k)..'.';return false end
if not a.Week.spend(180)then return false end
return A.tx(function()if not a5 then c.cash=c.cash-k end
c.traits[f]=2;for B,t in ipairs(at[f][3])do c.stats[t[1]]=K(10,c.stats[t[1]]+1)end
a.Body.msg=f=='arm'and b('ÀEÊC&oL ÚE@Qep ÇÕBNFÀ&QZXDhö.')or b('ÀEÊCoOjG] EãCíFÃGÉLÁÊCé.')
return true
end)end
function s.sight()local c,k=a.person,s.price()*2
if c.cash<k then a.err=b('ø ')..a.dollars(k)..'.';return false end
if not a.Week.spend(300)then return false end
return A.tx(function()c.cash=c.cash-k
if u(100)<=(a.year>=1970 and 93 or 75)then c.traits.blind,c.cat=nil,nil;c.stats[6]=K(10,c.stats[6]+3);a.Body.msg=b('sÕCJFÀN]VGÉiôÒJV-GPÈLiM^Dé.');aj.add(b('Ğ—qUANÎWr.'),true)
else a.Body.msg=b('øOÅWFõItSj ÇÈLjå.')end
return true
end)end
function s.rows(c,d)for B,f in ipairs({'arm','leg'})do if s.has(c,f)==1 then
a.btn(8,d,464,52,(f=='arm'and b('ÀEÊ ÇÈz ')or b('ÀEÊîz '))..(c.vet and b('QIÎdYT')or a.dollars(s.price())),function()s.aid(f)end);d=d+58
end end
if s.has(c,'blind')and c.cat and a.year>=1950 then a.btn(8,d,464,52,b('úIù^ YXz ')..a.dollars(s.price()*2),s.sight);d=d+58 end
return d
end
M.add({maimed={big=true,must=true,t={'ş '},x={'{n} ÀNöDhöğZS] ÁGVMdGÉCoFsG^Ú[QLL,LA.'},o={
{{'Ğ£ÙeğpT]'},{mood=8,stress=-8,energy=-12},{'ß QKfÉpXJ ÎEFßKeÄ.'}},{{'ßÏ *È äLOS]&H'},{mood=14,stress=-14},{'Ğ˜PMXWr ùWZMÑ„FĞ¨ *VG ÚEZIÜö.'}},
{{'ÃÖH GÖ'},{mood=-8,stress=6},{'Ğ§ëDhö GÖŞÖYñhMFĞ‘CM,CC.'}}}},pension_first={t={'À'},x={'À&YdÛíC qBåé:A^+ã+BfOiçöFõ IÑ„Zû&à+üæG-GÉçæION~wûĞ +ü.'},o={{{'Ğ '},{mood=5},{'şfdèÓÙòöDhö.'}}}}})
local function bE(c)if not c.alive then return end
if c.pension then c.cash=c.cash+c.pension;if not c.pen1 then c.pen1=1;M.push('pension_first')end end
if a.noEvents then return end
if aH.age(c)>=60 and not c.traits.blind and a.Body.lot(0.045)then
c.cat=1;s.give(c,'blind',b('ĞœjÜÔpÔÚVMC*EZNMW,LP+iEOu.'))
end
H.week(c)end
local aN,aD,aO,aI,aA,am=64,44,16,96,7,8
D.soldier={name={'À '},at={440,480}}co.add('soldier',D.soldier.name,{'şÏtAIä~ IÍ^NFĞ›ZLÆAPTÕ.'},
{'Ã ÓÉKYQZ^ñhööæQÕFĞ¨&Ó~OMXTVÕ[dQdÙByÁAáG ÓVÇSŞïãTVÕ[iÁC+FõAEBJÆtØö,C+tØÁFĞ›ÁóOuH ÇÜFßo^ByÁ:AJOQo I+*,L[JÉRq,LP^ ÓpÅoFßo^×ÜTS ÚVGBëXHFÀE]WÕ qP Ó.'},
{'Ğ¢&×Ë:AuÉTeCOFĞ¢ÁY×+jQPØHe^ğö F÷ ÊTG *MêåQe.'})local function ax(j,d)return j+(d-1)*aA end
local function cO(e,j,d)for f,V in ipairs(e.ne)do if V[1]==j and d==1 and V[2]==1 then return f end end end
local function cM(e,j,d)for f,m in ipairs(e.fr)do if m[1]==j and m[2]==d then return f end end end
function D.soldier.aim(e)e.aim,e.sh={},{}for f,V in ipairs(e.ne)do
if V[2]==1 then
if V[3]>0 then V[3]=V[3]-1
else
local bD,cW=e.x,e.y
if u(5)<=2 and#e.fr>0 then local m=e.fr[u(#e.fr)];if m[3]==1 then bD,cW=m[1],m[2]end end
if u(2)==1 then for d=2,am do e.aim[ax(bD,d)]=f end;if e.lv>1 then local h=bD+(u(2)==1 and 1 or-1);if h>=1 and h<=aA then for d=2,am do e.aim[ax(h,d)]=f end end end
else local E=S(cW-u(2)+1,2,am);for j=w(1,bD-2),K(aA,bD+2)do e.aim[ax(j,E)]=f end end
end
end
end
for B=1,e.lv do if u(3)>1 then local j,d=S(e.x+u(5)-3,1,aA),S(e.y+u(4)-3,2,am-1);e.sh[#e.sh+1]=ax(j,d)end end
end
function D.soldier.new(e,a9)
e.lv,e.m,e.ne,e.fr,e.gr,e.t,e.hit,e.sv,e.low=a9,{},{},{},2,17-a9,0,0,nil
for d=1,am do for j=1,aA do e.m[ax(j,d)]=d>1 and d<am and(u(100)<=24 and 1 or u(100)<=13 and 2 or 0)or 0 end end
e.x,e.y=4,am
local a5={1,2,3,4,5,6,7}for B=1,a9+1 do local f=u(#a5);e.ne[#e.ne+1]={table.remove(a5,f),1,0}end
for f=1,3 do e.fr[f]={({2,3,6})[f],am,1}end
D.soldier.aim(e)end
local function c_(e,aM)e.hit=e.hit+1
e.msg=aM
if e.hit>=3 then aR(0,b('ş=ÍÉOUZG=~ÆÌLÄ-G ÇÈOjMé.'));return true end
end
local c4={{'úÌWByFĞ¢NHjT,A@H Gä.'},{'Ğ£[&WAdFĞ¤íèYOWôÎ^C.'}}local function bq(e)
if e.stars then return end
local v=ax(e.x,e.y)local cL=e.low
for B,h in ipairs(e.sh)do
if h==v and not e.stars then if u(100)<=(e.m[v]==1 and 55 or cL and 60 or 85)then if c_(e,b('÷+ Á ÚFĞ—AØYKÌLCY^Au.'))then return end end end
for B,m in ipairs(e.fr)do if m[3]==1 and ax(m[1],m[2])==h and u(100)<=65 then m[3]=0 end end
if h>aA and h<=aA*(am-1)then e.m[h]=1 end
end
if e.aim[v]and e.m[v]~=1 and e.y<am then
if u(100)<=S((cL and 32 or 78)-(ao.s(3)-5)*4,10,92)then if c_(e,F(c4[K(2,e.hit+1)]))then return end else e.msg=e.msg or b('ÀJİJ Ú,Cd=Lë.')end
end
for B,m in ipairs(e.fr)do if m[3]==1 and m[2]>1 then
local x=ax(m[1],m[2])if e.aim[x]and e.m[x]~=1 and m[2]<am and u(100)<=45 then m[3]=0
else
local ai=m[2]-1
if ai==1 and cO(e,m[1],1)then
elseif not cM(e,m[1],ai)and not(m[1]==e.x and ai==e.y)and u(10)<=(e.m[x]==1 and 5 or 8)and e.m[ax(m[1],ai)]~=2 then m[2]=ai
elseif e.m[ax(m[1],ai)]==2 and u(2)==1 then e.m[ax(m[1],ai)]=0 end
end
end end
e.low=nil;e.t=e.t-1
if e.y==1 then
local ai=0;for B,m in ipairs(e.fr)do if m[3]==1 then ai=ai+1 end end
local k=(e.hit==0 and 2 or e.hit==1 and 1 or 0)+(ai>=2 and 1 or 0)+(e.sv>0 and 1 or 0)aR(k>=3 and 3 or k>=1 and 2 or 1,b('Ğ¢IÍA*FõÆ^JrÄVÿÁ Á,LBrÅ^Ä Fßîí G@&ÿw')..ai..b('  3.'));return
end
if e.t<=0 then aR(1,b('÷ÊÜWFúCGEËANÎJr [,ŞÕ[^åJ,LP^@JáGiÓ.'));return end
D.soldier.aim(e)end
function D.soldier.tap(e,j,d)
e.msg=nil
local V=cO(e,j,d)if V then
local t=e.ne[V]if w(bH(j-e.x),bH(d-e.y))<=2 and e.gr>0 then e.gr=e.gr-1
if u(100)<=70+ao.s(3)*3 then t[2]=0;for v,f in pairs(e.aim)do if f==V then e.aim[v]=nil end end;e.msg=b('Ğ“I+* yY GTFÀyÁpÅå^[.')else e.msg=b('Ğ“I+*BëQYF÷TVM *iôJr.')end
elseif u(100)<=42+ao.s(6)*5 then t[3]=1;for v,f in pairs(e.aim)do if f==V then e.aim[v]=nil end end;e.msg=b('ÀyÁàèÎeFĞ¥ ÏË.')else e.msg=b('ĞœÅFÀyÁàOÛ.')end
return bq(e)end
local m=cM(e,j,d)if w(bH(j-e.x),bH(d-e.y))>1 then a.err=b('Ğ¢=~^ñhööæQÕ.');return end
if m then
if e.fr[m][3]==0 then e.fr[m][3]=1;e.sv=e.sv+1;e.msg=b('ÀëXJFúCMXVGtfAB].');return bq(e)end
a.err=b('Ğ¢ .');return
end
if j==e.x and d==e.y then e.low=1;return bq(e)end
if e.m[ax(j,d)]==2 then e.m[ax(j,d)]=0;e.msg=b('ÀE]WM ÎYL×Yr.');return bq(e)end
e.x,e.y=j,d;bq(e)
end
local function cC(j,d,b6,dj)if dj then a.ink(j-13,d+8,26,4);a.box(j-18,d+4,9,8);a.line(j-4,d-8,j+4,d-8);a.line(j,d-12,j,d-4);return end
local c={j-12,d-2,j-10,d-10,j-4,d-15,j+4,d-15,j+10,d-10,j+12,d-2,j-12,d-2}a.cut(j-12,d-15,24,32)if b6 then a.ink(j-10,d-10,21,8);a.ink(j-5,d-14,11,4);a.ink(j-9,d+7,19,9)else a.box(j-9,d+7,19,9)end
a.g:polyline(c);a.box(j-6,d-2,13,9)end
function D.soldier.draw(e,d)local az=a.oy;a.oy=0
a.box(aO-2,aI-2,aN*aA+4,aD*am+4);a.box(aO-3,aI-3,aN*aA+6,aD*am+6)for f,as in ipairs({aI+aD-7,aI+aD*(am-1)+4})do
local c={};for t=0,14 do c[#c+1]=aO+t*32;c[#c+1]=as+(t%2)*4 end;a.g:polyline(c);for z=1,#c,2 do c[z+1]=c[z+1]+3 end;a.g:polyline(c)
end
for as=1,am do for j=1,aA do
local v=ax(j,as);local aa,G=aO+(j-0.5)*aN,aI+O((as-0.5)*aD)if e.aim[v]and as<am then for t=0,5 do a.line(aa-30+t*10,G+20,aa-20+t*10,G-20)end end
if e.m[v]==1 then local c,E={},{};for t=0,10 do local x=t*0.6283;c[#c+1]=L(aa+math.cos(x)*25);c[#c+1]=L(G+3+math.sin(x)*14);E[#E+1]=L(aa+math.cos(x)*17);E[#E+1]=L(G+5+math.sin(x)*8)end;a.cut(aa-17,G-6,34,18);a.g:polyline(c);a.g:polyline(E)
elseif e.m[v]==2 then for t=-1,1 do a.line(aa+t*18-8,G-8,aa+t*18+8,G+8);a.line(aa+t*18+8,G-8,aa+t*18-8,G+8)end;a.line(aa-28,G,aa+28,G)end
end end
for B,h in ipairs(e.sh)do local j,as=(h-1)%aA+1,O((h-1)/aA)+1;local aa,G=aO+(j-0.5)*aN,aI+O((as-0.5)*aD);for E=17,18 do local c={};for t=0,12 do c[#c+1]=L(aa+math.cos(t*0.5236)*E);c[#c+1]=L(G+math.sin(t*0.5236)*E)end;a.g:polyline(c)end;a.ink(aa-2,G-21,4,8);a.ink(aa-2,G+14,4,8);a.ink(aa-22,G-2,8,4);a.ink(aa+14,G-2,8,4)end
for B,V in ipairs(e.ne)do local aa,G=aO+(V[1]-0.5)*aN,aI+aD/2
if V[2]==1 then a.ink(aa-20,G-8,40,14);a.cut(aa-12,G-3,24,4);a.ink(aa-3,G+4,6,12);if V[3]>0 then a.cut(aa-18,G-6,36,3)end else a.line(aa-18,G-8,aa+18,G+8);a.line(aa+18,G-8,aa-18,G+8)end
end
for B,m in ipairs(e.fr)do cC(aO+(m[1]-0.5)*aN,aI+O((m[2]-0.5)*aD),false,m[3]==0)end
cC(aO+(e.x-0.5)*aN,aI+O((e.y-0.5)*aD),true)for as=1,am do for j=1,aA do a.hit(aO+(j-1)*aN,aI+(as-1)*aD,aN,aD,an(function()D.soldier.tap(e,j,as)end),j..':'..as)end end
a.oy=az
a.bold(16,446,b('Ğ : ')..e.hit..b('  3'),170,18);a.text(186,447,b('  ')..e.t..b(' Â·  ')..e.gr,240,17)
a.wrap(e.msg or b('ìAÄÁTòFĞ¨&ÓM:Cö[CudCqHFıÇ:Cö[iÁC+.'),474,410,23,3)a.btn(8,552,228,56,b('Ğ—'),an(function()e.msg=nil;e.low=1;bq(e)end))
a.btn(244,552,228,56,b('úÏ^X'),an(function()aR(0,b('ìANÎJrAC]ö IÍöFøGDãSÆCMX,LáGdWCT.'))end))end
local bY={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}D.command={name={'ı '},at={440,64}}co.add('command',D.command.name,{'ÀE@H Ñ„E ÓdAPTjRLJPGôÎH Sæêù ÍGSK.'},
{'õI^N,ÉAUFìNoZuGLŞ[@ÊèMw&AKfFĞ§W^ Ñ„YZÑGd*=ËVAIíAïGÄYAE,OMDQ×hÈFĞ hMOMQLC,L ÒAIÔGoi[,Cq~FúÌEHe yãwÓLÔEKöK@VyL qMP,P~ ÿÁP.'},
{'øöèMLöeF÷IU@öeCLÆTSi[àFĞ¢& íANÁ^PTiåRZÑGİÖLO[V& í^X×EFÃòd*=T eåÄWç.'})
function D.command.plan(e)local a2,bc
for f,h in ipairs(e.s)do h.hit=nil;local k=h.e-h.u-(h.p>0 and-1 or 0)-bY[h.t][2]*0.5+u(3);if h.e>=2 and(not bc or k>bc)then a2,bc=f,k end end
if a2 and(bc>=1 or u(3)>1)then e.s[a2].hit=1 end
if e.lv==3 and u(2)==1 then local f=u(5);if e.s[f].e>=3 then e.s[f].hit=1 end end
end
function D.command.new(e,a9)e.lv,e.s,e.r,e.o,e.d,e.gun,e.lost,e.sel,e.log=a9,{},4,3,1,3,0,3,{}for f=1,5 do e.s[f]={u=2,e=2+(u(3)==1 and 1 or 0)-(u(4)==1 and 1 or 0),p=0,t=u(5)}end
for B=1,a9 do local h=e.s[u(5)];h.e=h.e+1 end
e.er=1+a9
D.command.plan(e)
end
local c8={add=function(e,h)if e.r<1 then return b('Ğ  .')end;if h.u>=6 then return b('Ğ‘=ZÒrÆOïRoe.')end;e.r=e.r-1;h.u=h.u+1 end,back=function(e,h)if h.u<1 then return b('Ğ—ÒrD~SDQ.')end;e.r=e.r+1;h.u=h.u-1;h.atk=nil end,
see=function(e,h)if h.see then return b('Ğ—ÒriäCÅqJ.')end;h.see=1 end,gun=function(e,h)if e.gun<1 then return b('÷+êàJr.')end;e.gun=e.gun-1;h.e=w(0,h.e-1);h.fire=1;h.see=1 end,dig=function(e,h)if h.dig then return b('Ğ—ÒriäP~Jr.')end;if h.u<1 then return b('Ğ—ÒrD~SDQ.')end;h.dig=1;h.atk=nil end,
atk=function(e,h)if h.atk then return b('À&MiäŞ[.')end;if h.u<1 then return b('Ğ—ÒrD~SDQ.')end;h.atk=1 end,}function D.command.order(e,az)if e.o<1 then a.err=b('ßCSèMd=ÍDQ:KÊAMî.');return end
local ak=c8[az](e,e.s[e.sel]);if ak then a.err=ak;return end
e.o=e.o-1
end
function D.command.night(e)local aE={}local function bB(f)return b('Ğ£ ')..f..': 'end
local cJ=L((ao.s(4)-5)/3)for f,h in ipairs(e.s)do
local cG=bY[h.t][2]if h.atk then
local x,y=h.u+u(3)-1+(h.fire and 1 or 0)+w(0,cJ),h.e+(h.hit and 0 or cG)+u(3)-1
if h.e==0 or x>y then h.p=h.p+1;h.e=w(0,h.e-1);if h.e>0 and u(3)==1 then h.u=h.u-1;e.lost=e.lost+1 end;h.dig=nil;aE[#aE+1]=bB(f)..b('EôÎJr.')
else local k=y-x>=3 and 2 or 1;k=K(k,h.u);h.u=h.u-k;e.lost=e.lost+k;if x==y then h.e=w(0,h.e-1)end;aE[#aE+1]=bB(f)..b('*MpyÎYr.')end
elseif h.hit then
local x,y=h.e+u(3)-1,h.u>0 and h.u+cG+(h.dig and 1 or 0)+u(3)-1+w(0,cJ)or 0
if h.u==0 then h.p=h.p-2;aE[#aE+1]=bB(f)..b('IİÁOBGjR.')elseif x>y then h.p=h.p-1;h.u=h.u-1;e.lost=e.lost+1;h.dig=nil;aE[#aE+1]=bB(f)..b('.')else h.e=w(0,h.e-1);aE[#aE+1]=bB(f)..b('[Şo.')end
end
h.atk,h.fire=nil,nil
end
if e.er>0 and u(3)>1 then e.er=e.er-1;local bo=1;for f,h in ipairs(e.s)do if h.e<e.s[bo].e then bo=f end end;e.s[bo].e=e.s[bo].e+1;if e.s[bo].see then e.s[bo].see=nil end end
local av,cZ,cK=0,nil,nil
for B,h in ipairs(e.s)do av=av+h.p;if h.p>=3 then cZ=1 elseif h.p<=-3 then cK=1 end end
local aQ=b(' øANÎJrd*=Tw')..e.lost..'.'e.log=aE;e.d=e.d+1;e.o=3;e.sum=av
if cK then aR(0,b('Ğ¤Eİ@FĞ¨*ió^ ÊyíVMpJ^CGy.')..aQ)
elseif cZ then aR(e.lost<=3 and 3 or 2,b('ÀEÖ! õIŞÓoVE ÕUFıUÔà.')..aQ)elseif e.d>6 then aR(av>=3 and 3 or av>=1 and 2 or av>=-1 and 1 or 0,(av>=1 and b('Ğ›UCôÎYrANÁFßòZÑG Gÿ+òI[.')or av>=-1 and b('õÁPØWrOÏ * äFıEZöÒ.')or b('Ğ›UPGYFõèYJCö ÊyI.'))..aQ)
else D.command.plan(e)end
end
local aw,aX,cn,cr=91,12,250,26
local function dq(r,j,d)if r==2 then for f=0,4 do local x,I=j+({-28,-10,8,26,-1})[f+1],d+({0,-5,2,-3,9})[f+1];W.shape({x-8,I+8,x,I-10,x+8,I+8},3)end
elseif r==3 then for f=0,2 do W.path({j-34+f*8,d+10-f*8,j-14+f*4,d-2-f*6,j+14-f*4,d-2-f*6,j+34-f*8,d+10-f*8})end
elseif r==4 then for z=-1,1,2 do W.path({j-45,d+z*5,j-22,d-5+z*5,j,d+3+z*5,j+22,d-5+z*5,j+45,d+z*5})end
elseif r==5 then W.house(j-18,d+10,18,14);W.house(j+14,d+10,22,16)end
end
local function cH(r,j,d)local aq=pcall(dq,r,j,d);if not aq and r==5 then for f=0,1 do local x=j-24+f*28;W.shape({x,d+10,x,d-4,x+10,d-12,x+20,d-4,x+20,d+10},3);W.solid(x+7,d+2,6,8)end end end
local function cA(j,d,h,b6)a.cut(j-20,d-13,40,26);a.box(j-20,d-13,40,26);a.box(j-19,d-12,38,24)if b6 then a.ink(j-17,d-10,10,20)else a.line(j-18,d-11,j-8,d+11);a.line(j-8,d-11,j-18,d+11);a.line(j-7,d-11,j-7,d+11)end
a.bold(j-6,d-11,h,24,18,true)
end
function D.command.draw(e,d)local ae='';for B,h in ipairs(e.s)do ae=ae..h.t..':'..h.p..','end
a.text(16,70,b('ş ')..e.d..b('L 6zèM ')..e.o..b(' Â·  ')..e.r..b(' Â·  ')..e.gun,420,17)
W.show('staff'..ae,8,112,471,392,function()local c,t={},{}for f,h in ipairs(e.s)do local j,af=aX+(f-1)*aw,cn-h.p*cr;c[#c+1]=j;c[#c+1]=af;c[#c+1]=j+aw;c[#c+1]=af
for z=0,7 do W.path({j+4+z*11,af-2,j+10+z*11,af-10})end
cH(h.t,j+aw/2,af-34);cH(h.t,j+aw/2,af+72)
end
for z=0,2 do local af={};for v=1,#c,2 do af[v],af[v+1]=c[v],c[v+1]+z end;W.path(af)end
for f=1,4 do for z=0,13 do W.path({aX+f*aw,116+z*20,aX+f*aw,124+z*20})end end
W.box(aX-3,113,aw*5+6,278);W.box(aX-1,115,aw*5+2,274)end)local az=a.oy;a.oy=0
for f,h in ipairs(e.s)do
local j,af=aX+(f-1)*aw+aw/2,cn-h.p*cr
cA(j,S(af-66,130,360),(h.see)and tostring(h.e)or'?',false)cA(j,S(af+34,130,374),tostring(h.u),true)if h.dig then for z=0,4 do a.box(j-34+z*14,af+8,13,7)end end
if h.atk then for z=-2,2 do a.line(j+32+z,af+30,j+32+z,af-14)end;for z=0,9 do a.line(j+32-z,af-14+z,j+32+z,af-14+z)end end
if h.hit and h.see then for z=-1,1 do a.line(j-32+z,af-46,j-32+z,af+4)end;for z=0,9 do a.line(j-32-z,af+4-z,j-32+z,af+4-z)end end
if e.sel==f then for z=1,3 do a.box(aX+(f-1)*aw+z,115+z,aw-z*2,274-z*2)end end
a.hit(aX+(f-1)*aw,114,aw,276,an(function()e.sel=f end),'sector '..f)
end
a.oy=az
local h=e.s[e.sel];local r=bY[h.t]local as=372
a.bold(16,as,b('Ğ£ ')..e.sel..': '..F(r[1])..(r[2]>0 and b(',  +')..r[2]or''),250,18)a.text(266,as+1,h.see and(h.hit and b('IÔGoi[!')or b('ICGo'))or b('GiAIí,ÆçRT'),200,16)
if#e.log>0 then a.wrap(table.concat(e.log,' '),as+26,444,20,3)else a.wrap(b('õ Ñ„YÈÄÁË,AUFìNoZuGLŞ[ÊèM.'),as+26,444,20,3)end
local c0={{'add',b('sqÙ')},{'back',b('õ ')},{'see',b('Ğ ')},{'gun',b('Ğ')},{'dig',b('ú')},{'atk',b('Ğ*~@H')}}
for f,I in ipairs(c0)do a.btn(8+(f-1)%3*156,466+O((f-1)/3)*52,152,46,I[2],an(function()D.command.order(e,I[1])end))end
a.btn(8,574,464,60,b('ø:LUHèM'),an(function()D.command.night(e)end))end
local bw={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function H.war()local g=n.S(a.hero);for B,ah in ipairs(a.Events.list)do if ah.k=='war'and(ah.co==nil or ah.co==n.C(a.hero)or ah.cid==g)then return ah end end end
function H.inArmy()local Q=a.Jobs.current;return Q and Q.roleId>=116 and Q.roleId<=120 and Q.roleId or nil end
function H.locked()return H.f~=nil end
local c9={{{'ÀN@Dh:iåêHFıHPMXWr YËAfË qïW.'},{'ıŞØYVXGPRt+FĞœÇQOjLÔW.'},{'õ *î@ò*F÷*ÇöŞ[JO@Ç,^ÆPØJrB+C+äU.'}},
{{'ş qHöDhöF÷ C] öL ÓŞÒ=T.'},{'øöC GCGEËBJFĞœW +~Û,CW@Ä.'},{'À&YO*Fı-GèYJîÈ,LAe E*LP[Q.'}},
{{'Ğ“]VÑGOhÜ^RyUFõİ× GZS]&J.'},{'õ+,L^D ÁOÁ ó]ETFúCGEËCö.'},{'ıG-GO^dÇRNZFúAÁ×ÍèMX.'}},
}function H.start(c)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('ĞœÑIÆè@ö.');return false end
local au=H.inArmy()local ak=not au and s.unfit(c,116,24,3)or(s.has(c,'blind')or c.traits.lame)and b('CEDZN')
if ak then return b('ıéOÅqYLAÚÎYw')..ak..b('FõuŞRJtÅ.')end
if H.f then return''end
local bz,dK=nil,c.cash
if not au and a.Jobs.current then bz=a.Jobs.current;a.Jobs.quit();bz.shiftsDone,bz.owed=0,0;c.cash=dK end
H.f={r=au or c.mil or(c.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bz,debt=c.rentDebt,cid=n.S(a.hero),q=u(3),was=au}a.screen='front'return b('õÉ[JCVWÕLîNF÷j.')
end
local function dD(c,ag)local m=H.f
local ah=a.noEvents;a.noEvents=true
local ab,Q,a3=a.Week.newLedger(c),a.Jobs.current,c.cash
if m.was then a.Jobs.current=nil end
for B=1,ag do
c.satiety=w(c.satiety,60);c.energy=w(c.energy,60);c.illness=0;c.health=w(c.health,45)
ab.stopReason=nil;c.cash,c.rentDebt=w(c.cash,a3),m.debt
if a.Week.passNight(ab,'dorm')=='dead'then break end
end
if m.was then a.Jobs.current=Q end
a.noEvents=ah
end
function H.fighting()local e=al.cur;return e and not e.stars and e.gig and e.gig.id=='front'end
function H.battle()local m,c=H.f,a.person
if not m or m.over then return false end
if H.fighting()then a.screen='hands';return true end
return A.tx(function()dD(c,19)if not c.alive then H.f=nil;a.screen='bio_end';return true end
c.energy,c.satiety=90,80
if al.cur and not al.cur.stars then al.cur=nil end
local ce=aH.craftLevel(c,24)return al.gig(m.r>=119 and'command'or'soldier',{id='front',lv=S(m.n-(ce>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function cv(c,aM)c.alive=false;c.health=0;c.deathCause='violence';c.deathNote=aM;H.f=nil;cl.checkDeathBio()end
local cm={{'ï[= ûÃ IEHü'},{'ï[=pCuUZG@&ÿ'},{'fVÁL^dY'}}bF.NAMES.front={'ø Ñ„'}function bF.ENDS.front(e,aU)
local m,c=H.f,a.person
if not m then return''end
local ac={}m.sum=m.sum+aU;m.n=m.n+1;m.q=u(3)c.stress=S((c.stress or 0)+8,0,100);aH.gainCraft(c,24,5+aU*2)if e.k=='soldier'then
c.health=w(12,c.health-e.hit*14)if e.hit>=3 and u(100)<=(a.year<1943 and 14 or 9)then cv(c,b('øANÎeCOd.'));return b('õIàCÒYJÄGjJ.')end
local ak=e.hit>=3 and 55 or e.hit==2 and 14 or e.hit==1 and 3 or 0
if u(100)<=ak then
local f=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[u(10)]local h=s.give(c,f,b('Ğ ÜU^ Ñ„EÊ.'),true);if h then ac[#ac+1]=h;m.home=1 end
elseif e.hit>=3 then ac[#ac+1]=b('ĞœeùÔ*,LCT@ ù.');a.Body.hurt(c,u(2)==1 and'cut'or'ribs','')end
if e.sv and e.sv>0 and aU>0 then m.med=w(m.med or 0,2)end
if e.hit>=3 and not m.home and u(2)==1 then m.home=1 end
elseif aU==0 and u(100)<=5 then cv(c,b('÷+OA *.'));return b('÷+OA *.')end
if aU==3 then m.med=w(m.med or 0,m.r>=119 and 3 or 1)end
if aU>=2 and m.r~=118 and m.r~=120 and u(100)<=(aU==3 and 75 or 35)then m.r=m.r+1;ac[#ac+1]=b('õuOJw')..F(bw[m.r])..'.'elseif aU==3 and m.r==118 and(c.edu or 1)>=3 and u(3)==1 then m.r=119;ac[#ac+1]=b('õKJO:ÉO~U.')end
if m.n>3 or m.home then m.over=1 end
local ah=H.war();if ah then ah.tilt=S((ah.tilt or 0)+(aU-1.5)*(m.r>=119 and 6 or 1.5),-25,25)end
return table.concat(ac,' ')end
function H.home()local m,c=H.f,a.person;if not m then return false end
return A.tx(function()c.mil=w(c.mil or 0,m.r);c.cash=c.cash+30+(m.r-115)*15;c.rentDebt=m.debt
c.vet={y=a.year,w=c.vet and not H.war()and c.vet.w or 1,m=m.med and 1 or c.vet and c.vet.m or 0,live=H.war()and 1 or nil}if m.med then aH.gainCraft(c,24,4);if m.cid then a.Politics.addFame(m.cid,m.med*5)end end
local h=b('Ğ¤EOXFĞ§w')..F(bw[m.r])..(m.med and b(',^I[w')..F(cm[m.med])or'')..'.'
aj.add(h,true);a.log(b('Ğ'),h)if m.job and n.S(a.hero)==m.job.cid and not a.Jobs.current and not s.unfit(c,m.job.roleId,m.job.craftId,m.job.load)then a.Jobs.current=m.job;c.job,c.jobTitle=m.job.roleId,m.job.posTitle..' Â· '..(m.job.employer or'');a.err=b('ĞœG^×ÌÊñIUJ.')
elseif m.was and a.Jobs.current then
if s.unfit(c,m.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b('õuİ]JñCCOÁGLBf.')elseif m.r>m.was then H.promote(m.r)end
end
local ah=H.war();if ah then ah.served=1 end
H.f=nil;a.screen=n.S(a.hero)and'place'or'map'local ak;for B,f in ipairs({'blind','leg','arm','eye'})do if not ak and s.has(c,f)and not c.seen1 then ak=f end end
if ak and c.pension then c.seen1=1;M.push('maimed',{n=F(at[ak][1])..'.'})end
return true
end)end
function H.promote(E)local Q=a.Jobs.current;local t=a.Jobs.role(E);if not Q or not t then return end
local bd=a.Jobs.role(Q.roleId);local f=t[6]/bd[6]Q.roleId,Q.posTitle,Q.tier,Q.load=E,b(t[4],t[5]),t[3],t[8];Q.basePay=L((Q.basePay or Q.weeklyPay)*f);Q.weeklyPay=L(Q.weeklyPay*f)
a.person.job,a.person.jobTitle=E,Q.posTitle..' Â· '..(Q.employer or'')end
function H.desert()local m,c=H.f,a.person;if not m or m.over then return false end
return A.tx(function()local g=m.cid or c.startCid or 1
if m.was and a.Jobs.current then a.Jobs.quit()end
H.f=nil;a.screen=n.S(a.hero)and'place'or'map'
aj.add(b('Ğ£ÁC Ñ„E*d×qÍU.'),true);c.mil=nil
if ao.hit((ao.sneak(48)))then a.err=b('Ğ¢&îà yLÄéCIéFõuÆ^J,î^BWÿ ÍDZÓÙ.');a.Politics.addFame(g,-10)
else a.err=b('ÀÇ=ARQAuiAGESCI.');cl.openCase(g,b('şNÏR]'),60,40,2)end
return true
end)end
local function dk()local m,c=H.f,a.person
if not m then a.screen=n.S(a.hero)and'place'or'map';return end
a.header(b('Ğ¤'),b(': ')..F(bw[m.r])..b('zdÁOX ')..m.n-1 ..b('  3'))W.show('front'..K(3,m.n),8,88,471,330,function()W.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});W.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for E=0,2 do for f=0,6 do W.shape(W.oval(276+f*30+E%2*14,292-E*17,17,9,12),E==1 and 3 or 2)end end
for f=0,3 do local j=262+f*64;W.path({j,246,j+20,206});W.path({j+20,246,j,206});W.path({j-8,232,j+60,222});W.path({j-8,218,j+60,234})end
W.solid(62,224,8,76);W.box(40,252,52,48);W.shape({20,252,66,218,112,252},3)
for f=0,2 do local j=330+f*46;for t=0,3 do W.ball(j+t*5,170-t*15-f*6,7+t*3,t%2==0 and 2 or 4,6+t*2)end end
W.path({8,196,90,182,180,190,280,178,380,188,471,180})W.path({120,120,128,112,136,118,144,112,152,120});W.path({176,138,182,132,188,137,194,132,200,138})
for z=0,2 do W.path({8,301+z,471,301+z})end;W.lines(8,304,463,22,5)end)local d=322
if m.over then
d=a.wrap(m.home and b('şAuA+êàYr:îÈ,OVİRU.')or b('õCEÉÍFßAXyLIQPR,LDGDZ+Q,Aò~ Ê.'),d,444,26,4)+8
if m.med then d=a.wrap(b('÷AétÅ hQ ')..F(cm[m.med])..'.',d,444,26,2)+6 end
a.btn(8,600,464,70,b('ş'),H.home)return
end
d=a.wrap(F(c9[m.n][m.q]),d,444,26,4)+8
a.wrap(m.r>=119 and b('õNhCIäUFõMéêÛQÉ.')or b('Ğ§ë &DhJ *MFõÍKWtÏt G IÍ.'),d,444,24,2)
a.text(16,520,b('Ğ— ')..c.health..b('zÉM ')..aH.craftLevel(c,24),448,18)a.btn(8,552,464,70,H.fighting()and b('õNÎHeAd')or b('õ '),H.battle)if H.fighting()then return end
a.btn(8,632,464,54,b('Ğ£ÏîöÄë y'),function()a.confirm(b('şNÏE@H?'),b('Ğ•JOÛöVQCFĞ•JÆOÛö,OUHdQCé.'),H.desert,b('Ğ£'))end)
end
M.add({army_call={big=true,t={'Ğ§uHO*O q]'},x={'õ+FõÄuHiÓoCSFßBYùÆ&T ÏÓ,KäC*+Ô]&PËÔW.'},o={
{{'Ğ˜ÏAïRñğé'},function(c)return H.start(c)end},{{'s[HAŞØÕ'},function(c)a.Jobs.quit();a.Politics.addFame(n.S(a.hero)or c.startCid,-8);c.mil=nil;return b('Ğ èJjåFĞ§NUYPÚJC].')end}}}})
function H.week(c)local ah=H.war()if ah and H.inArmy()and not H.f and not ah.served and not M.q[1]and n.S(a.hero)then ah.served=1;M.push('army_call',{})end
end
al.ROLE[116],al.ROLE[117],al.ROLE[118],al.ROLE[119],al.ROLE[120]='seek','seek','truth','truth','truth'
al.CALL.soldier,al.CALL.command={'Ğ QAQY:OI.'},{'ı*×Wä+VMI[PRÖ.'}al.THANKS.soldier,al.THANKS.command={'úTåU^ÁAuÄë &ÔE[FÀ&Á Cö Ñ„Õ.'},{'÷[Ş[AÄH^ Ö,CòGOj~.'}
bF.GAME.soldier,bF.GAME.command={''},{'~ÛÚ@U'}A.reg('army',{reset=function()H.f=nil end,week_end=bE,extra=function()return{f=H.f}end,setExtra=function(j)H.f=j.f end,screens={front=dk},})
end
do
local a=A.V
local b,M,bt=a.L,a.Scene,a.Days
local u,Z,bL=M.dice,bt.try,M.fx
local function F(G)return b(G[1],G[2])end
local function cd(dP,dn,dp,ak,dc)return function(c,x)if u(100)<=dP then return F(dp)..' '..bL(c,dn,x)end;return F(dc)..' '..bL(c,ak,x)end end
M.add({q_circus={t={'÷W^i'},x={'Ğ¦èVCWDZÓQA Ñ„SFúBëSEiJù,LiEo=CÅ&^Auò^CùJØ.'},o={
{{'ÀhWÙCWÎdÕ'},Z(6,{mood=16,fame=4},{mood=4,satiety=-5},{'÷WOÁpAéVMpBMÜ.'},{'Ğ‘ÕCWAFĞ˜ .'})},
{{'úÌÏK]Ié'},{energy=-4,mood=3},{'õK]qAuPÌ+ IÑ„.'}}}},q_petard={t={'Ğ QÆAQY'},x={'ßBIUñhÈj=àOÁ×QFú+pYLBNhÛYFõCÅ^Au:ÉdJä.'},o={
{{'sÚÏLOÅqH'},function(c,x)local E=u(100)if E<=3 and a.Maim then return b('Ğ QBNhÛYPIT.')..' '..(a.Maim.give(c,'eye',b('ÀIUË Ñ„NN.'))or'')end
if E<=25 then return b('Ğ‘ÎWFĞ‘EôŞIR.')..' '..bL(c,{health=-7,mood=4,stress=5},x)end
return b('Ğ¤o=ŞqFĞœ=à×åE@VSjHAuPY.')..' '..bL(c,{fame=3,mood=6},x)end},
{{'úçRğO[=Í'},{mood=5,fame=3},{'Ğ‘ÎWÄëjÎFsRI[Y G=~ @.'}}}},q_twin={t={'õuèJpKÇSS'},x={'ø+~ïùPUÛQAuLBYQwû÷Ê! Ğ–]!ü õÇiäñIQe^EVG-GOópAT.'},o={
{{'sH ÷ÊTAN'},Z(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{'÷Ê,PM@QeVÓEBFĞ¢NLÉ.'},{'õ×íA=AÁ ÷Ê.'})},
{{'÷MXHBI'},{mood=4,fame=2},{'úJ ÿÁ×VXÄRTHFõTğÁ×TÉJ.'}}}},q_flat={t={'Ğ§ '},x={'õA ÿOWBrÅÆAFıNŞÖFÀN@CEMwûĞ•J áGÄ*Vü.'},o={
{{'úÜRO q'},{energy=-5,mood=8,fame=2},{'Ğ­Gd qù G*FûĞ‘ü +àW:pjuW.'}},{{'À'},{energy=-14,mood=10,stress=-6},{'ı[,ÆçRTVXGiEÉWCçä.'}}}},
q_bees={t={'Ğ ^d~Ü'},x={'ßAÍOÚ~UOô EBÁFĞ“KWôG,OÓä,CÅ =Á.'},o={{{'÷HAêEÕCÅ'},Z(3,{cash=8,mood=12},{health=-7,stress=8},{'ÀuUpYÏLOWUeAFÀÁY Gä.'},{'şS]&HeÆÉWFø ÊNd=ÍVãd.'})},
{{'ÃÖHPTL [H'},{stress=3},{'ıANiQJFı@ÏILDZREY.'}}}},q_piano={t={'Ğ =^ yRUù'},x={'Ğ§QçEÆ E=^Bá*Fß qHPUOJVGL E.'},o={
{{'sØÙBy'},Z(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{'ÃÜJFĞ¥MCIYPT Ç~,KÇSBYÏY.'},{'Ğ =ttBN]Sá*óCF÷j~.'})},
{{'ÀhWÙB'},{mood=7},{'Ğ¨ÕPùU G=~ E=.'}}}},q_chess={t={'Ğ¨ÛACë'},x={'÷*&LIQCCñÌLİÖ@QFû÷orpd,PUjfpàJü.'},o={
{{'÷IH^K@tYI'},Z(4,{cash=2,mood=10},{cash=-2,mood=3},{'Ğœ^ &ùG ÓF÷*&OEpH.'},{'úOM@A ÓLğÁ×TÉI.'})},
{{'ÀEGOÅqH'},{stress=-8,mood=4},{'Ğ§ÁË^åJi@óHdFõNÉÍ ÓE.'}}}},q_ring={t={'ıù  '},x={'ìŞÕJLÄHÆCWÛJ :AdZWGZ~=ùC^rö ûß[FøZHü.'},o={
{{'õNÎHBMö'},{fame=5,satiety=20,mood=8},{'÷@ñGoeFõKö yKE,îÉğÁ×T Sİçà@Q.'}},{{'À'},{cash=16,mood=-6},{'ÀM äUe^KÇSFĞ“]V ÍFĞ“]&áGBM.'}}}},
q_vote={t={'÷iêWÈ'},x={'ş]CVãBQæ&o×ÍFõu AC^ÄQZI.'},o={{{'À&ÏAÄQq'},{energy=-12,mood=10,fame=4},{'ÀNæ&ÎñhVGpÅåJFø.'}},
{{'Ğ ÙCu,OÔW'},Z(5,{fame=3,mood=6},{fame=-2,mood=4},{'ì^@JPÌ ÊTIéFúfËDQ.'},{'ÀQAupUJ.'})}}},
q_ladder={t={'ĞœLAhE'},x={'÷Næ&ÎJ ûërüFı[CNæ&å ûërü,PTiäOT.'},o={{{'ÀÖÎHACGEÎ'},Z(3,{mood=8},{mood=-6,stress=6},{'õhEiW [VÒÉdJFĞ¢N *CGo ÁËChC.'},{'ÀÖÎJ GTOAhEFĞ—ÁËALÁ.'})},
{{'sÅqHAN'},cd(50,{mood=6,cash=3},{'Ğ­GdY ÈHFĞœLôUe qtYIé.'},{health=-5,stress=4},{'Ğ­GdWAhE.'})}}},q_film={t={'ÀEÓîNC'},when=1910,x={'ßBWÿCUÛöòÏÎFĞ Áæ&oA Çwûì! ş,É! Ğ˜oZMPT,î Íü.'},o={
{{'À'},Z(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{'õuPØôJAòÏÜFĞ¦ÄQqCÕ,LğA.'},{'÷JA+ùH×FúØôJñÕ.'})},
{{'úÑŠUH qÁÇ '},{mood=8,energy=-4},{'úpğÁLÉNÎğÁ.'}}}},q_swap={t={'Ğ§ '},x={'Ğ§Å[AVAÎ& & Ñ„IMVSLBYFĞ“C~f,P KT.'},o={
{{'ßÏ Ñ„ÕUM'},{mood=12,energy=-6,fame=2},{'ú×JAÄÅ[LANÎ ùFõÎ&ğÁÉYäT.'}},{{'sEÌ@H Ñ„ÕCÅ'},Z(3,{cash=7,mood=12},{mood=4,stress=4},{'Ğ“LãFĞ¨O+jQ.'},{'Ğ“ . ÷.'})}}},
q_frost={t={'À=G^CÜSô'},cold=1,x={'ıG-G^Ò^CÜSôM ÓEÍB=GCp~wûı ÓWTVNoFúèü.'},o={
{{'õHLPØÙC]ÁC*E'},{health=3,mood=10},{'÷ÜSôAAÍC*EB=GC*OÓ^Au.'}},{{'sçÙ Ú Ñ„'},{mood=12,fame=3,cash=-1},{'ıiÇ^CÜSôAJC,AqÈLÄU.'}}}},
q_heat={t={'Ğ¤*ŞÖ'},hot=1,x={'Ğ–I *MVGC×qCC[JFşQ ÕöeA Ñ„*Ü,KQOØZXôö.'},o={
{{'ÃyHBÅAPÒÒ'},{stress=-16,mood=14,fame=-1},{'Ğ§ëjÎA Ñ„*ÜCGYOWô+iI.'}},{{'ÀE[@H Á'},Z(2,{cash=9,energy=-12},{energy=-14,cash=1},{'Ğ uE[JğÁ,AöåA.'},{'Ğ›Á×Ø×ÍCE.'})}}},
q_goat={t={'ı  '},x={'ıXpYAòùÕö YÕL RdíNÈZUFĞ¥Oã-GDZïQ.'},o={
{{'ìçRê'},{fame=1,mood=3},{'Ğ¥×REeFÃI qô.'}},{{'s[H  ÿÁ G'},{cash=6,mood=8},{'Ğ¥jåOóA ÇÕFõ ÇZJKf.'}}}},
q_ghost={t={'÷  '},x={'Ğ¢qHöîACfCåFĞ TAK@FõJ],CBXé.'},o={{{'sRåHAŞQ'},{mood=10,stress=-4},{'úMXeñh-uÿ:İN,CoZJÉFĞ¢NBÁZåAK@.'}},
{{'ì@HO,CyLê*'},{cash=-4,stress=-8},{'sÅê.'}}}},q_match={t={'÷'},x={'ø+~ÛKÛPÅqYAuVLPVXYAæUäÕLCMXYwûĞ“orFĞ§QNVÍHÄuü.'},o={
{{'À&ÏAÄQN'},cd(55,{mood=14,stress=-8,satiety=20},{'ìèJrDZ~K]ÇVXGæCGFÀESKJCñÌ.'},{mood=2,stress=6},{'úJr qFş@ÄuAuC@*Jæ Ç.'})},
{{'÷EÙVGpY'},{mood=8},{'ûĞ£ ÓEüFĞ­GğÁ.'}}}},q_debtor={t={'÷*ÖtU'},x={'Ğ§WçBëóiJùVGANÎHAtFì DãSÆP[@J.'},o={
{{'õ'},{cash=11,mood=2,stress=4},{'øhöÉ [JAGESV~GÖèÁptS.'}},{{'úMXHe'},{fame=4,mood=8,rec=1},{'ú×MXPáGğFĞ¢NAANAt.'}}}},
q_lamp={t={'Ğ¤+Ou'},x={'õğÁæ@*ZÊTFıG-G^PÿLÿQKNVG-GOÁVGDZWCITFsöÆWÓ.'},o={
{{'À'},{mood=14,stress=-12},{'ı[CQKJ,DGDZÓÊ×ÓÙe.'}},{{'sàUHCÅ'},Z(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{'ı@*CQoeFõjJLP~.'},{'÷QJrDhS,L G=~É.'})}}},
q_lost={t={'sNËj=à'},x={'Ğœ=à QBÏAAup ÇÕLCMXwûĞ¯Au^ÁFĞ¢NAhoü.'},o={{{'Ğ˜MH St'},{energy=-10,mood=14,fame=6},{'ş^ÁeOpdJTFĞ‘JTKJLA.'}},
{{'úçRAiuG'},{mood=4,fame=2},{'ıANPêÛÚ@ğiåR~.'}}}},q_stamp={t={'ÀåHİY'},x={'õiIçLãYBåHFĞ‘ÆÁÆ= äUHeVëHLŞÖHdöFúNhtiY.'},o={
{{'ìqXHLòGÈ'},Z(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{'úÁÉÍ GR,îDGDZXQ.'},{'ß qHC@BåHİEY.'})},
{{'Ğ˜MH^Gÿö'},Z(6,{raise=4,skl=3},{energy=-12,stress=4},{'Ğ•öêWJPqA ç.'},{'ßJ & *VãöHLpyUP ÁİäFÀåÏDQ.'})}}},
q_paint={t={'sQjÑI'},x={'ÃMàt]fOqG,îİoiIHPTiÓLtÙA.'},o={{{'÷ÒYHVMİe'},{bonus=25,mood=-3},{'Ğ¢NPCÅ&PUiÓ.'}},
{{'úGHiÓ'},Z(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{'ı&Ï^@iÓ YËñÏC+.'},{'sQOçJ JùæCfF÷Ê+OÓEÍY.'})}}},
q_guard={t={'Ğ¨^CYÒ'},x={'ø,Cï+,LæG-G Óop ÿMéFĞ¥oLAQ.'},o={{{'sÏC Ñ„+Á'},Z(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{'õpeLPIÚ@eAò ET.'},{'Ğ­GdjhhL ùMFú GäÆP[.'})},
{{'Ğ“E~Ä*HiØ'},{skl=1,mood=8},{'ß qHCIUùZG-GC[e.'}}}},q_parade={t={'÷'},x={'À&İNöÿFĞ£ÆSjT=,LPLÿQB=^ W.'},o={
{{'úçåH E~LÆOK'},Z(5,{raise=5,fame=3},{fine=15,stress=6},{'úpwûĞ‘FĞ“AjNüFĞ­GO@Y.'},{'úCEVÒCNFìOMXJ^ Õö.'})},
{{'õØHApU '},{mood=4,skl=1},{'úO@JpU pCETH.'}}}},q_string={t={'Ğ›ÎYCÇ+'},x={'÷Nh+êùN*VÏ+,L WQeCÇ+FõpZG-GCMX ûüAïGAu.'},o={
{{'Ğ˜IH^PØe'},Z(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{'ßJVGáGî@ ~YFĞ¢NiAuİeLfT *.'},{'ĞœWtYtêù,îÆAeLÆP+.'})},
{{'Ğ uMXH ÜÚ'},Z(5,{fame=5,mood=10},{mood=-5,stress=6},{'÷ïJr *VGİjÕpJ.'},{'Ğ—uïe G=~ íÒEÿFĞ§ëjÎ.'})}}},
q_find={t={'Ğ§G-GO WG'},x={'Ğ›* ÎYFsîíéC,LPDZXD^êS.'},o={{{'úÖHAïRñğé'},cd(50,{bonus=50,mood=10},{'ĞœQFĞ ÒJJOEÎV&CGtAãI.'},{mood=12},{'õÎ& ÿÁP+ W*LpMwûıZäü.'})},
{{'Ã~HLèÏîö'},Z(6,{cash=25,stress=8},{health=-5,stress=12},{'À&JBNFõGÖèÁ^å=U.'},{'øö *êJiäP+ùHÄWçFõJ],APNh.'})}}},
q_defend={t={'sXÿoËè+e'},x={'ÃjÎtp[UOXÿoË ÍQwûõÿ-GáG üF÷iäAÓo.'},o={
{{'sEÙBNN'},Z(0,{skl=4,raise=3},{stress=8,skl=2},{'ÃBNNPANÎiIfTLOàOS[AïGBÏ Q.'},{'÷ABNNçO[LOÚqFøDZA.'})},
{{'÷ÒYHAVGDZIJ'},{bonus=20,stress=12},{'ìIJFúèYAA äOÑ„=.'}}}},})for B,f in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bt.STREET[#bt.STREET+1]=f end
local bi=bt.TRADE
bi[16],bi[23],bi[24],bi[25],bi[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bi[14]={'d_case','q_defend'}function bt.fits(f)local y,X=M.defs[f],a.heat(a.hero)return not(y.cold and X>-1 or y.hot and X<22 or y.when and a.year<y.when or f=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local b_=a.Runs.EV
local function R(U,z)if b_[U]then b_[U][#b_[U]+1]=z end end
for B,U in ipairs({'lorry','bus','call'})do
R(U,{{'õNhtEËZIÌàFúUêöVG^ÏVZ~JAãI.'},{{'Ğ–[HCDé'},{t=20,m=3,z=-6},{'Ğ£SRJÄLÄUM,^fTS * ä.'}},{{'úÑŠHOOö'},{t=4,l=-6,z=4},{'syPMXWrPSEÚFĞ§,Aæ&ÎJ.'}}})
R(U,{{'ßBëÁRZqJEÿ *ùQFşôäUCGoLCÅ&.'},{{'À'},{t=12,m=10},{'úOWUeLİRAuBN.'}},{{'ÀEHOjÕ'},{t=1,z=2},{'ìOJA *.'}}})
R(U,{{'ßPÌàZÛ+,L-ÆÁ GåîFøj.'},{{'úØTÙeLOÅ'},{t=18,m=10},{'úÚJæö^KeHFøCMXJCuÌ.'}},{{'s+JHL H'},{m=-4},{'øŞQJ äGFìDZ+JVGî *iïö.'}}})
R(U,{{'Ğ“LÄëtECEFshUPØTôeLCÅ&^AîN.'},{{'ÀERÙğ'},{t=8,m=4},{'ÀEJFshU ÈÎ.'}},{{'À&óHeææIö'},{t=2,l=-4},{'Ğ Jrd*éFĞ“rDZRDBI.'}}})
end
local ck=a.Way.EV
local function be(U,z)ck[U][#ck[U]+1]=z end
be('foot',{{'shOCGoKNFÀEGKNA×ïVtÛ.'},{{'õ'},{m=10,st=-8},{'÷ GCGEË *~ZäOy,î^REUKÇS.'}},{{'sRåH'},{m=6,t=5},{'øGÆŞÖFõJ]HDãSÆCGo.'}}})
be('foot',{{'ı&P[öOdNÁLjA W~.'},{{'÷HCDé'},{t=40,s=35,m=8},{'ı@,CW,PqùLî]Rp &Ô[.'}},{{'sÅêÙ'},{t=90,e=-14,c=4,m=5},{'ÀEJK@ [FÃYÏJL^àJ GÙê.'}}})
be('foot',{{'Ğœ=àÈCEpÇL qöBYpİÓ:PÎ *Î.'},{{'Ğ uMXH *Î'},{m=10,st=-10},{'Ğ›ãC*WAFĞ¢+iÁÆK=ZÇ.'}},{{'ÀëÏAE'},{t=10,h=-1},{'ĞœÖîVXG *+èAu.'}}})
be('foot',{{'ßCGPÑŠyUwûúGET,K=ÍLëTü.'},{{'sÏPGET'},{t=20,m=5},{'Ğ‘WLëTwÜÚVIíLÄ-G *ùöÿPù.'}},{{'ş ûü'},{m=8},{'÷höÿBUPØTôeLOIô .'}}})
be('wheels',{{'ßjRARQJrKZÊyFøP+DZRQCiIFĞ£DiäPÿêRÁ.'},{{'sé&H'},{t=15,m=8},{'Ğ‘EJjQFú+iYA qÕ,LPOyJtØ@H.'}},{{'Ğ˜MHdE'},{t=35,k=-1},{'Ğ‘EdFĞ ÚC *J~ ûE[DQü.'}}})
be('wheels',{{'şëfM ÛMBÅ^tEFõuPÇJdIÈ.'},{{'ıÙğSOÜT'},{c=-3,s=30,m=10,t=25},{'÷ÕdITOçJ^ NMWFĞ¢NáGiIÍU.'}},{{'ĞœhfT H^]'},{t=15},{'ßÉÒA Õç^JrK]KQLBQFõNÎJ.'}}})
be('wheels',{{'Ğ£tECGoBFÀEGBVÁY,LLÆÁBQ.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀELpM û ÕCÄWçMüFìORJÄRT.'}},{{'sEÙKE'},{m=10,t=5},{'ıG-GChöÿORÔãS.'}}})
A.reg('chance',{})
end
do
local a=A.V
local O,K,w,L,S=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,M=a.L,a.Scene
local n,aH,u=a.World,a.Hero,M.dice
local function C()return a.elapsed or 0 end
local p={last={}}a.Care=p
local bg={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function F(G)return b(G[1],G[2])end
local function bV(c,f)return L(f==1 and c.health or f==2 and c.energy or f==3 and c.satiety or c.stress or 0)end
local function ak(c,f)local G=bV(c,f);if f==4 then return G>=70 end;return G<=({35,18,25})[f]end
local function an(a8,dy,a3,bm,cy)
return{a8,function()local c=a.person
if c.cash<a3 then a.err=b('ø ')..a.dollars(a3)..'.';return end
if not a.Week.spend(dy)then return end
A.tx(function()c.cash=c.cash-a3
c.stress=S((c.stress or 0)-(bm.n or 0),0,100);c.satiety=S(c.satiety+(bm.s or 0),0,100)
c.energy=S(c.energy+(bm.e or 0),0,100);c.mood=S((c.mood or 60)+(bm.m or 0),0,100)if bm.h then aH.heal(c,bm.h)end
if cy then cy(c)end
a.err=a.err or b('÷*W yã.')end)end}end
local function a6(a8,h,dS)return{a8,function()a.open(h,dS or 1)end}end
local function ch(a8)return{a8,function()A.tx(function()a.Week.restDay()end)end}end
local function cR(f)local c,g=a.person,n.S(a.hero)local r=g and n.Cities()[g];if r and r.ghost then g,r=nil,nil end
local ac={}local function R(j)if j and#ac<7 then ac[#ac+1]=j end end
local cT=a.Week.tempo=='hard'and{b('÷Ù Ê×Ì'),function()A.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('Ğ¢N×Ì*QAPT Ê.')end}local bz=a.Jobs.current
if f==4 then
R(cT)if r then
R(an(b('Àz 1ÄzDN -10'),60,0,{n=10,m=6,s=-2}))R(an(b('Ğ‘z 1Ä 30jV$4zDN -18'),90,4,{n=18,m=10,s=12}))R(an(b('Ğ‘ Â· 2 , $3 Â·  -15,  +5'),120,3,{n=15,m=8,e=5,s=-6}))
if r.class>=2 then R(an(b('Ğ GIz 1Ä 30jV$9zDN -14'),90,9,{n=14,m=14,s=65}))end
R(a6(b('ı ö:d[zDN -3'),'place',3))else R(an(b('sÒHiPz 1ÄzDN -7'),60,0,{n=7,m=4}))end
R(ch(b('şfŞzDN -12')))elseif f==3 then
if(c.rations or 0)>0 then R({b('÷ÑŠHBÁz H ')..c.rations,function()a.UI.eatRation()end})end
if r then
R(an(b('÷ Â· 45 , $2 Â·  +42'),45,2,{s=42,m=5}))
if r.class>=2 then R(an(b('Ğ  Â· 1  30 , $9 Â·  +65'),90,9,{s=65,m=14,n=14}))end
R(an(b('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if p.guest and C()-p.guest<6 then a.person.satiety=w(0,a.person.satiety-25);a.err=b('õuiZ~éJ^áGDhyFşJCLOÅqJ^Äu.')else a.err=b('ß~éJFĞ˜×MXJİğC]dyU.')end;p.guest=C()end))
R(a6(b('ıÙ hAtE'),'shop'))end
R(a6(b('Ğ•Hd=ZMKf:BY h'),'week_plan'))elseif f==2 then
R(cT)if c.napDay~=C()then R({b('À Â· 2  Â·  +')..(A.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;A.tx(function()c.napDay=C();c.energy=S(c.energy+(A.cfg.napEnergy or 12),0,100)end);a.err=b('ş@ÄuòKZéÎ.')end})end
if r and p.cup~=C()then R(an(b('ı Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()p.cup=C()end))end
R({b('Ğ›CHBÅCu'),function()a.Week.advanceTurn(1)end})
R(ch(b('şfŞdCf')))if g and c.housing~='own'then R(a6(b('Ğ–=ÁOÍ:ñ ä'),'housing'))end
else
if(c.meds or 0)>0 and(c.illness or 0)>0 then R({b('À&H yMR]z H ')..c.meds,function()a.UI.takeMeds()end})end
R(a6(b('Ğ§GdJLò yÙ'),'body'))if r then R(a6(b('ı '),'clinic'))end
if r and p.walk~=C()then R(an(b('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()p.walk=C()end))end
R(ch(b('şfAORJ')))R(a6(b('À*He Í:BY h'),'week_plan'))end
return ac
end
local function aM(c,f)local B,dO,cB=a.Week.shelterInfo(c)if f==4 then
local k=(c.housing=='own'or c.housing=='relatives')and 8 or c.housing=='rent'and 5 or 2
return b('Ğ§d=ÍVÊ äFsZ70 qïW×RÁA]ZhfÜL yZXÌyHFøCÛCUÛQ ')..k..b(',^Çóö Á Ê,t,CÖL &.')..(c.traits and c.traits.shell and b(' ıtQ 2AKf.')or'')
elseif f==3 then return b('÷GH IoeòKfFĞœfZ35:ñ äL ÚEZÓoFø=áGÔW.')elseif f==2 then return b('Ğ‘EHAIÿQñF÷uÉîQZ*w')..a.lower(tostring(dO))..(type(cB)=='number'and', +'..cB or'')..b('F÷ï+ŞUÛQŞ 32t 56.')end
return b('Ğ—ÚEZIdyUVSWVILîà^iJùFĞ RÁPTjhfT:ñV[,AI.')end
local function bk()local c=a.person
local f=S(a.filter or 4,1,4)a.header(b('ıCèçRAOÚ'),F(bg[f])..': '..bV(c,f)..b('  100'))a.tabs({F(bg[1]),F(bg[2]),F(bg[3]),F(bg[4])})a.box(8,206,464,18);a.ink(10,208,O(460*S(bV(c,f),0,100)/100),14)
local d=a.wrap(aM(c,f),232,444,22,4)+8
a.bold(16,d,b('Ğ§GOÅQCu:'),448,19);d=d+27
for B,E in ipairs(cR(f))do if d+48<=700 then a.btn(8,d,464,48,E[1],E[2]);d=d+53 end end
a.bottom(a.go('hero'))end
local function ce()a.screen='care';a.filter=4;bk()end
local function a1(f)return{{'sMXHğC'},function()a.Scene.after=function()a.open('care',f)end;return b('ìtØJ JGLÉJVGOÅíQ.')end}end
local function bK(f)return function(c)if u(3)>1 then return b('÷ÅÆİW,îL äÆC*W.')end
if f==4 then c.mood=S((c.mood or 60)-8,0,100);c.stress=K(100,c.stress+6);return b('õãEÉ^&åJ^AÕFõMİÅåY,ñhDQ.')end
if f==1 then c.health=w(8,c.health-4);return b('ıANC*W äFúíUAhÁp.')end
c.health=w(8,c.health-3);return b('õ YXOÊÜWBÅ^ yRUùFsÒJ,ŞRW.')end end
M.add({care_4={t={'øN^Bhy'},x={'Ğ§UCôRÎ,LÉOÖÎJFĞ›M çUPC*MCÛFsIÄG-GKYH,OMÆCÒYWrCÅ.'},o={
{{'õ ,  ö Â· $4'},{cash=-4,stress=-20,mood=10,satiety=8},{'Ğ¢Q GRdp ÏÎFĞ•Sæ&åJ.'}},{{'Ğ‘LAUz $3'},{cash=-3,stress=-18,energy=4},{'ìÉJæIËVÁÈLD~DãSÆtË.'}},
{{'ĞœÎH Ç~'},bK(4)},a1(4)}},care_3={t={'Ğ–]^é+QPC'},x={'ìOÛJC^ GVGÄ*QZföAÄPÜFõF÷ÉIäU.'},o={
{{'÷GW@z $2'},{cash=-2,satiety=45,mood=5},{'Ğ©VMV~FĞ–ANÎYr^jG.'}},{{'ÃÏæ +~ û+jÎÕü'},{satiety=26,stress=3},{'ĞœÎMpY & *qÈ.'}},
{{'ÃÎH qf'},bK(3)},a1(3)}},care_2={t={'÷ÆPØWr'},x={'ìCJpXH ÎELOJVGİWK@ùHjÎFĞ¨ÎEDZXX.'},o={
{{'úEÙeLÉHe'},{energy=34,stress=-6,trust=-2},{'÷J *VGñhCåJİNÙ.'}},{{'ıÑ„VÿÁêÑ„ZÂ· $1'},{cash=-1,energy=14,stress=8},{'Ğ ÈKEóVXGdRE.'}},
{{'Ğ¢'},bK(2)},a1(2)}},care_1={t={'Ğ—ÚEC[Á'},x={'ßAGECfÉPØTôJrOöÌ@HeAÚFõ[^ yRUùDQ.'},o={
{{'şG^tz $8'},{cash=-8,health=12},{'şGO,AÚÎLİ GVGÉL * +J.'}},{{'ş@KAORJCd=T'},{health=7,energy=12,mood=-3,trust=-2},{'Ğ‘=èÜYñhMFú yoLŞPTãR@.'}},
{{'÷ÅİÁ'},bK(1)},a1(1)}},})local function dh(c,ab)if not c.alive or a.noEvents or a.Army and a.Army.f or not n.S(a.hero)or a.EduLaw.prisonDays>0 or M.q[1]or a.Way and a.Way.cur then return end
local r=n.city(a.hero);if not r or r.ghost then return end
for B,f in ipairs({1,4,3,2})do
if ak(c,f)and C()-(p.last[f]or-99)>=12 and C()-(p.any or-99)>=4 then
p.last[f],p.any=C(),C();M.push('care_'..f,{})if ab and not ab.stopReason then ab.stopReason=F(bg[f])..': '..bV(c,f)..'.'end
return
end
end
end
p.remedies=cR
A.reg('care',{reset=function()p.last,p.any,p.guest,p.cup,p.walk={},nil,nil,nil,nil end,day_step=dh,extra=function()return{l=p.last,a=p.any,g=p.guest}end,setExtra=function(j)p.last,p.any,p.guest=j.l or{},j.a,j.g end,screens={care=bk,nerves=ce}})
end
do
local a=A.V
local O,K,w,L,S=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b=a.L
local n,bW,c5,M,T,bG,Y,P=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function F(G)return b(G[1],G[2])end
local function C()return a.elapsed or 0 end
local function u(k)return M.dice(k)end
local l={}a.Purse=l
local _
local function b4()return{g={},t=0}end
_=b4()l.short=a.money
local b0={care={{{'õ'},0.42,2.2},{{'ĞœhÁRÖ,CU*Ö'},0.30,0.9},{{'Ğ›MR@Ld'},0.16},{{'Ğ Å,PGyUV['},0.12}},
edu={{{'Ğ£'},0.62,1.3},{{'÷GEóVÌM'},0.12,0.6},{{'ıU,PGyUVqÅ'},0.26}},safe={{{'Àù'},0.48,1.1},{{'À'},0.26,1},{{'ĞœËVÑ„ÛVIù'},0.26}},
clean={{{'÷y&,LfN'},0.28,1.1},{{'ş]UÈVÿÈ'},0.34,0.65},{{'Ğ¢Ç,^VÇôÈ'},0.38}},road={{{'şEËZIÌà'},0.46,0.9},{{'Ğ©fVuÑ„=VMÈ'},0.54}},
social={{{'såöO'},0.72,0.25},{{'÷ÒÈ,A*ÊJ'},0.16,0.8},{{'Ğ•[LiS=èö*'},0.12}},}l.STAFF=b0
local function bN(ae)for B,ay in ipairs(Y.LINES)do if ay[1]==ae then return ay end end end
function l.staff(g,ae,f)local z,aQ=b0[ae][f],Y.cost(g,bN(ae))local av=aQ*z[2]if not z[3]then return nil,nil,L(av)end
local aT=w(1,L(T.flow(g).wage*z[3]))return av>0 and w(1,L(av/aT))or 0,aT,L(av)end
function l.doctors(g)
local r=n.Cities()[g]if(r.d and r.d.doctors or 0)<=0 then return 0 end
return(l.staff(g,'care',1))end
l.sum=0
local function cg(d,bA)l.sum=S(l.sum,0,w(0,bA))a.box(8,d,464,56);a.bold(16,d+12,a.dollars(l.sum),448,30,true)local function ae(e,E,i,a8,by)a.btn(8+e*93,d+62+E*54,i,50,a8,by)end
local function R(t)return function()l.sum=K(bA,l.sum*(t=='00'and 100 or 10)+(tonumber(t)or 0))end end
for E=0,2 do for e=0,2 do local t=tostring(E*3+e+1);ae(e,E,89,t,R(t))end end
ae(0,3,89,'0',R('0'));ae(1,3,89,'00',R('00'));ae(2,3,89,b('÷'),function()l.sum=O(l.sum/10)end)
ae(3,0,182,b('õÁ'),function()l.sum=bA end)ae(3,1,182,b('sWô+'),function()l.sum=O(bA/2)end)ae(3,2,182,b('şe*ÄuH'),function()l.sum=O(bA/10)end)ae(3,3,182,b('÷'),function()l.sum=0 end)
return d+62+4*54+4
end
function l.noise(ar,k)return S(6+L(120*(k/w(1,ar))^0.7),7,100)end
function l.steal(g,k)local c=a.person
local B,ar=T.ensureCityGov(g)k=O(k)if T.mayorCid~=g or k<1 then return false,b('ø .')end
if k>ar then return false,b('õòÜCG=~DQ.')end
return A.tx(function()local aK=k/w(1,ar)T.treasury[g]=ar-k;c.cash=c.cash+k
Y.took=Y.took+k;Y.susp=K(100,Y.susp+l.noise(ar,k))
c.stress=K(100,(c.stress or 0)+4+O(aK*14))if aK>=0.3 then T.changeApproval(g,-O(aK*20))end
a.err=aK>=0.8 and b('õCÑ„PØYrCqMFĞ‘íNCÅ&^ÆÁLjoFş qôCà*ËKU.')
or aK>=0.3 and b('Ğ§Å[ ZXÖeFĞ£opNópY,LPUPáGCEe.')or aK>=0.05 and b('ÀEçJò ûqÅ Ñ„*+üFĞ¤*+AÔEÒDQ.')
or b('øGDZXQFıQe.')a.log(b('ı'),b('õ : ')..a.dollars(k)..'.')return true
end)end
function l.term(g,aC)return a.Code.term(g,aC)end
function l.owed()return _.back and _.back[2]or 0 end
function l.clear()_.back=nil end
function l.owe(g,k)if k>0 then _.back={g,k}end end
function l.seize()local I,c=_.back,a.person
if not I then return 0 end
_.back=nil
local k=K(w(0,c.cash),I[2])if k<1 then return 0 end
c.cash=c.cash-k
if n.Cities()[I[1]]then local B,dT=T.ensureCityGov(I[1]);T.treasury[I[1]]=dT+k end
a.log(b('÷'),b('Ğ£IfTANÎJAòÎw')..a.dollars(k)..'.')return k
end
local b1={{{'øTOVBu'},66,{'Àu^LÄWçMCiéFĞ£èÁeŞIRÙ.'}},
{{'Ğ›MêIG'},84,{'ßÁT,îA ÍRöÄuHğSVGèAu.'}},{{'úÑ„ù=ËAo'},78,{'Ğ‘YTLCPREFĞ•JAu ÿÁDAÄÁÆOÚq@ö.'}},
}l.WAY=b1
function l.fare(f,g)if f==1 then return(T.flow(g).wage)*6 elseif f==2 then return w(50,O(a.person.cash/6))end
return 0
end
function l.chance(f)return S(L((a.Odds.sneak(b1[f][2]))-Y.susp*(f==3 and 0.75 or f==1 and 0.35 or 0.2)),5,95)
end
function l.havens(g)local b8,j,d=n.Cities()[g].country,n.xy(n.cityHex(g))local a2={}for f,r in ipairs(n.Cities())do
if r.country~=b8 and not r.ghost then
local x,I=n.xy(n.cityHex(f));local y=(x-j)^2+(I-d)^2
local t=a2[r.country]if not t or y<t[2]then a2[r.country]={f,y}end
end
end
local ac={}for B,t in pairs(a2)do ac[#ac+1]=t end
table.sort(ac,function(x,I)return x[2]<I[2]or x[2]==I[2]and x[1]<I[1]end)for f=1,#ac do ac[f]=ac[f][1]end
while#ac>3 do ac[#ac]=nil end
return ac
end
local function dB(aG)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(aG);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()c5.onArrive(aG);if a.Store.swapActiveTown then a.Store.swapActiveTown(aG)end
end
function l.flee(g,f,aG)local c=a.person
if T.mayorCid~=g or n.S(a.hero)~=g then return false,b('Ğ‘óH^ÚLC]SÔE[.')end
if not n.Cities()[aG or 0]then return false,b('Ğ‘óHÆÕ[:KÇCIDQ.')end
local bl,dE,aC=l.fare(f,g),l.chance(f),Y.took
if c.cash<bl then return false,b('ø ')..a.dollars(bl)..'.'end
if not a.Week.spend(240)then return false,a.err end
return A.tx(function()c.cash=c.cash-bl;c.stress=K(100,(c.stress or 0)+15)local aY=aC>0 and b('ıTIR]')or b('Ğ‘R]COØ')local bx,ag=120+O(K(aC,4000000)/4),aC>0 and l.term(g,aC)or 14
local b8=n.Cities()[g].country
if a.Odds.hit(dE)then
l.owe(g,aC)dB(aG)local o=P.openCase(g,aY,bx,ag,7);if a.Code.grand(g,aC)then o.grand=1 end
Y.fall(b('ĞœÑiLÆANÎeFßCGyPØJræöàLDhoÄ.'))
T.addFame(g,-60)if aC>0 then _.hunt={b8,aC,C()+25+u(40)}end
if a.Past then a.Past.add(b('sp IUùCòTw')..n.title(n.Cities()[aG])..', '..a.dollars(aC)..'.',true)end
a.err=b('Ğ“IUùOXF')..n.title(n.Cities()[aG])..b(':îÔE,C*ÖÄÅ[FşÅ ÊNÆ=V*C.')
a.log(b('À'),a.err)a.screen='place'else
l.owe(g,aC);l.seize()local o=P.openCase(g,aY,bx,ag,3);if a.Code.grand(g,aC)then o.grand=1 end
Y.fall(b('ĞœÑICJC IUùAïRCÄÅ[T.'))
T.addFame(g,-40)a.err=f==1 and b('sIUUOÅq^Bu,^AuLCEVZFşfpIJVë &KC.')
or f==2 and b('Ğ›MCY^j=OİäGEFşfpIJVë &KC.')or b('úRLI,OMÄÅ[ŞÖ@JFşfpIJVë &KC.')
a.log(b('À'),a.err)a.screen='place'end
return true
end)end
M.add({p_hunt={t={'Ğ§WçACEBYÿ'},x={'úCoe^EÏLæYÁ^CGA Ñ„GIÑ„öFûĞ“EİoANÎH {m}FĞ¯İjfÍü.'},
o={{{'úÕÙeBGÄuHö'},function(c,x)local k=K(w(0,c.cash),O((tonumber(x.s)or 0)/5));c.cash=c.cash-k;if k>=O((tonumber(x.s)or 0)/10)then _.hunt=nil end
if _.hunt then _.hunt[3]=C()+30 end
return a.dollars(k)..(_.hunt and b('FúBëà*LOÅÿewûĞ¯ ÿÁpü.')or b('FĞ¤GIÑ„öPO@FúÖÈpICñÌ.'))end},
{{'Ğ£ÏÄë Õö'},function(c)c.energy=w(0,c.energy-15)if a.Odds.hit((a.Odds.sneak(62)))then if _.hunt then _.hunt[3]=C()+60+u(60)end;return b('s@OMXÄÁË ÓLOE qùiFĞ§ëBÇjeùAu^CT@.')end
local k=l.seize();_.hunt=nil;c.stress=K(100,(c.stress or 0)+25)return b('Ğ£ÄÁTS Ó[ [AGEFÃIJğÁVG^Jw')..a.dollars(k)..'.'end},{{'õNÎHğÁVGPØWr'},function(c)
local k=l.seize();_.hunt=nil;P.legalCase=nil;c.stress=w(0,(c.stress or 0)-20)return b('ìANÎJ ')..a.dollars(k)..b('FşWpÖJF÷HC*W yãVÙtEä.')end}}},
})local c3={0.8,1,1.3,1.7,2,2.5}local function cY(g,k)return 7*math.log(1+k/(2*T.flow(g).wage))/(c3[n.Cities()[g].class or 1]or 1)end
local bw={{50,{'^ *J'}},{500,{'ÁË I[U'}},{5000,{'JùAÍSLïU'}}}
function l.given(g)return _.g[g]or 0 end
function l.rank(g,k)local E
for B,t in ipairs(bw)do if(k or l.given(g))>=t[1]*T.flow(g).wage then E=t end end
return E
end
function l.note(g,k)local bd=l.given(g)local ai=w(k>=20 and 1 or 0,L(cY(g,bd+k))-L(cY(g,bd)))
if bd>0 and k<20 then ai=0 end
local dL=l.rank(g,bd)_.g[g]=bd+k
T.addFame(g,ai)if T.mayorCid==g then T.changeApproval(g,K(15,L(ai/2)))end
local E=l.rank(g)if E and E~=dL then
a.log(b('Ğ‘YS[TH'),n.title(n.Cities()[g])..': '..F(E[2])..'.')
if a.Past then a.Past.add(b('Ğœù, ')..n.title(n.Cities()[g])..': '..F(E[2])..'.')end
return ai,E
end
return ai
end
local bX={{'town',{'ı'},{'Ğ“E qoC,^ÄGOIÏHFĞ­GATOtEí.'}},
{'care',{'Ğ‘ù'},{'Ğ›MR@,AIàV~ÈFĞœhù+AÔEÒC*Q Í,OM @oKf.'}},{'edu',{'Ğ¨'},{'ıU,BàVoFĞ¨~dŞÖ,OM @oKf.'}},
{'clean',{'À'},{'şë,K]UÈVàØA[FĞ“EC*QÄÿ,OM @oKf.'}},{'poor',{'Ğ‘'},{'÷+ ÕLiS=^ FĞ‘YS[Æğ,îOğ.'}},
}l.GIFT=bX
function l.weeks(g,ae,k)local ay=bN(ae);if not ay then return 0 end
local e=w(1,T.base(g)*0.92*ay[3]*0.1)return K(104,O(k/e))end
function l.give(g,bf,k)local c=a.person
k=O(k)if k<1 then return false,b('ø .')end
if k>c.cash then return false,b('øZ@*QKf.')end
local B,ar=T.ensureCityGov(g)return A.tx(function()c.cash=c.cash-k
local h
if bf=='town'then
T.treasury[g]=ar+k
if T.mayorCid==g and Y.took>0 then
local I=K(k,Y.took);Y.susp=w(0,Y.susp-L(40*I/Y.took));Y.took=Y.took-I
h=b('şfANÎJrACÑ„FĞ‘íNÉÚÎLOÁBÙÄ.')else h=b('õòÎ yW ')..a.dollars(k)..'.'end
elseif bf=='poor'then
if a.Power then a.Power.honor=a.Power.honor+K(5,1+O(k/200))end
c.mood=K(100,(c.mood or 60)+K(15,3+O(k/100)));c.stress=w(0,(c.stress or 0)-K(12,2+O(k/100)))local dv=O(k/w(0.2,T.flow(g).wage/60))h=b('úh @o^ ')..a.num(dv)..b('FúNhAJ@,C G.')
else
local i=l.weeks(g,bf,k)if i>=1 then
local x=T.acts[g]or{};T.acts[g]=x
local az=x[bf]x[bf]={w(az and az[1]or 0,i>=26 and 2 or 1),K(104,(az and az[1]>0 and az[2]or 0)+i)}bW.refresh();bG.touch()h=b('Ğ¥@o^ÚS,Dh=w')..x[bf][2]..'.'
else h=({care=b('ıJdL IUFĞ“IUOJALf.'),edu=b('ıJ WFßDÁiäLÿ,ŞÕ[É.'),clean=b('sJ JFÀN@ñMiäPÚ&Y.')})[bf]end
end
local ai,E=l.note(g,k)a.err=h..(ai>0 and b(' Ğ˜ +')..ai..'.'or'')..(E and b(' Ğ¢NÉw')..F(E[2])..'.'or'')a.log(b('Ğœù'),n.title(n.Cities()[g])..': '..a.dollars(k)..'. '..h)l.sum=0
return true
end)end
function l.go(dz,x)l.mode,l.arg,l.sum,l.way,l.to,l.from=dz,x,0,1,1,a.screen
l.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function ca()local I=l.back or{'politics'};a.screen=I[1];a.filter=I[2]end
local function Z(by)return function()local aq,U=by();if not aq then a.err=U or b('÷uÆ=.')end end end
local function bp(d,x,I,e)a.text(16,d,x,292,18);if I then a.bold(312,d,I,152,19,true)end;if e then a.text(16,d+24,e,448,16)end end
local function cQ(k)local h=string.format('%.1f',k):gsub('%.0$','');return b((h:gsub('%.',',')),h)..'%'end
local aZ={}function aZ.flow(g,r)
local m=T.flow(g)local cV,ar=T.ensureCityGov(g)local cS,bU,cP=T.cityBudgetNumbers(g)local au=bG.revenue(g)local b7=cS-w(0,au)local b3=m.people+m.firms+m.land
a.header(b('şfÔE['),n.title(r)..b('zò+ ')..l.short(ar))
local d=78
a.bold(16,d,b('À&ÓopDhö ')..l.short(cS),448,21);d=d+32
bp(d,b('÷pYV')..cQ(cV*0.6),l.short(b7*m.people/b3),a.num(m.work)..b('Ä.OåöAChÜ ')..a.dollars(m.wage));d=d+50
bp(d,b('÷Bh&ÏV')..cQ(cV*0.25),l.short(b7*m.firms/b3),b(' ')..a.num(r.firms or 0)..b(',İ[ö^ ')..l.short(m.sales));d=d+50
bp(d,b('÷ JLtÅ'),l.short(b7*m.land/b3));d=d+28
if au>0 then bp(d,b('sREÈÔE['),l.short(au));d=d+28 end
a.line(16,d+2,464,d+2);d=d+12
a.bold(16,d,b('Ğ£ÓopDhö ')..l.short(bU),448,21);d=d+32
for B,ay in ipairs(Y.LINES)do
a.card(8,d-4,464,38,function()l.mode,l.arg,l.up='line',ay[1],'flow'end)
a.text(18,d+4,F(ay[2]),270,18);a.bold(300,d+4,l.short(Y.cost(g,ay)),130,19,true);a.bold(448,d+2,'â€º',20,22)d=d+42
end
if au<0 then bp(d,b('sREÈÔE['),l.short(-au));d=d+28 end
if Y.debt>0 and T.mayorCid==g then bp(d,b('Ğ—Á'),l.short(Y.debtWk or 0));d=d+28 end
a.bold(16,d+4,b('Ğ˜GDhJ ')..(cP>=0 and'+'or'')..l.short(cP),448,20)end
function aZ.line(g,r)local ay=bN(l.arg)or Y.LINES[1]local ae=ay[1]a.header(F(ay[2]),n.title(r)..b(' Â·  ')..Y.level(g,ae)..'%')
a.bold(16,80,b('õ ö ')..a.dollars(Y.cost(g,ay)),448,24)local d=124
if Y.cost(g,ay)==0 then d=a.wrap(b('÷uÔEpáGÆBYow*ÈiqÒUDQLJKfPØTf.'),d,444,24)
else for f,z in ipairs(b0[ae])do
local k,aT,av=l.staff(g,ae,f)a.card(8,d,464,74)a.bold(18,d+9,F(z[1]),300,20);a.bold(322,d+9,l.short(av),140,20,true)a.text(18,d+42,k and(a.num(k)..b('ÄFÂ·O ')..a.dollars(aT)..b('  ö'))or b('çÿVDZö'),440,18)
d=d+82
end end
a.wrap(b('÷hpY*AÔEZ')..a.dollars(T.flow(g).wage)..b('ADhöFĞ£qQKf,L öÒC*QjfÍ.'),d+8,444,24)end
function aZ.steal(g,r)
local B,ar=T.ensureCityGov(g)ar=w(0,ar)a.header(b('õHLòË'),b('  ')..a.dollars(ar))local d=a.wrap(Y.took>0 and b('ìiäAJ ')..a.dollars(Y.took)..'. '..b('÷ ÿÁ?')or b('÷~=~? Ğ§d=ÍtòËVÊdRqZÁ @e.'),80,444,25,3)+8
d=cg(d,ar)local k=l.sum
local aK=k/w(1,ar)a.bold(16,d+6,k<1 and' 'or aK>=0.5 and b('ÃQOÏCIFĞ•H Õ[dóH?')or aK>=0.15 and b('ÃQC~E')or aK>=0.03 and b('ĞœpQÙ')or b('sNQeAdÛí'),448,19)
a.btn(8,d+38,464,64,k>0 and b('õ ')..a.dollars(k)or b('ßNoC'),function()if k<1 then a.err=b('ßNoC.');return end
a.confirm(b('õ ')..a.dollars(k)..'?',b('şfA,OMÆèY qôFsGC,t ')..a.Code.threat(g,Y.took+k)..b('ViIfTZXN.'),Z(function()local aq,U=l.steal(g,k);if aq then l.sum=0 end;return aq,U end),b('õ'))
end)end
function aZ.gift(g,r)local c=a.person
local E=l.rank(g)a.header(b('sN]@HÔE'),b('  ')..a.dollars(c.cash)..(l.given(g)>0 and b('ziäKJ ')..l.short(l.given(g))or''))
if E then a.text(16,112,b('Ğ“EOUw')..F(E[2]),448,19)else a.text(16,112,b('Ğ¥HCGVÓHKeH e:C^@QÉ.'),448,19)end
local cN={}for f,V in ipairs(bX)do cN[f]=F(V[2])end
a.tabs(cN)local V=bX[a.filter]local d=a.wrap(F(V[3]),210,444,24,2)+8
d=cg(d,w(0,c.cash))local i=l.weeks(g,V[1],l.sum)if bN(V[1])and l.sum>0 then a.text(16,d+2,i>=1 and b('Ğ¥@o^Dh=w')..i or b('ß *~ÔEáGjW,îCuÌCM.'),448,18)end
a.btn(8,d+30,464,62,l.sum>0 and b('sN]@H ')..a.dollars(l.sum)or b('ßNoC'),Z(function()return l.give(g,V[1],l.sum)end))end
function aZ.great(g,r)local i,c=l.arg,a.person
if not i or i.e then ca();return end
a.header(a.Great.name(i),b('  ')..a.dollars(c.cash))local d=a.wrap(b('õeCEMCGo ')..a.dollars(a.Great.total(i.c,i.k))..b('FõKfi~ ÁVLpAæUK&Êy.'),80,444,25,3)+8
d=cg(d,w(0,c.cash))a.btn(8,d+20,464,64,l.sum>0 and b('ş ')..a.dollars(l.sum)or b('ßNoC'),function()if l.sum<1 then a.err=b('ßNoC.')elseif a.Great.give(i,l.sum)then ca()end
end)end
function aZ.flee(g,r)
local c=a.person
a.header(b('Ğ‘óHp IUù'),b('  ')..a.dollars(c.cash)..b('zLòË ')..l.short(Y.took))local d=78
local bO=l.havens(g)if#bO==0 then a.wrap(b('şÇCIAáGjqÆPØWrFĞ‘óHÆÕ[.'),d,444,26);return end
l.to=S(l.to or 1,1,#bO)a.bold(16,d,b('ı'),448,20);d=d+30
for f,e in ipairs(bO)do
a.card(8,d,464,54,function()l.to=f end)if l.to==f then a.ink(8,d,8,54)end
a.bold(26,d+5,n.title(n.Cities()[e]),430,19);a.text(26,d+29,n.title(n.Countries()[n.Cities()[e].country]),430,16)
d=d+60
end
a.bold(16,d+4,b('ı'),448,20);d=d+34
for f,t in ipairs(b1)do
a.card(8,d,464,92,function()l.way=f end)if l.way==f then a.ink(8,d,8,92)end
local bl=l.fare(f,g)a.bold(26,d+6,F(t[1]),430,19)a.wrapAt(F(t[3]),26,d+29,430,19,2)a.text(26,d+69,b(' ')..l.chance(f)..'% Â· '..(bl>0 and a.dollars(bl)or b('')),430,16)
d=d+98
end
a.btn(8,d+2,464,56,b('Ğ‘'),function()local aG=bO[l.to]a.confirm(b('Ğ‘?'),n.title(n.Cities()[aG])..'. '..b('Ğ£ ')..l.chance(l.way)..b('%FşÅANÎHedQÆ=w*CFĞ•JOÛö,KfpN.'),Z(function()return l.flee(g,l.way,aG)end),b('Ğ‘'))
end)end
local function bk()local g=l.mode=='great'and l.arg and l.arg.c or(l.mode=='flow'or l.mode=='line')and(T.mayorCid>0 and T.mayorCid or bG.cid)or n.S(a.hero)if l.mode=='flow'and l.back and l.back[1]=='town_sum'then g=bG.cid or g end
local r=g and n.Cities()[g]
if not r or r.ghost or not aZ[l.mode or'']or(l.mode=='steal'or l.mode=='flee')and T.mayorCid~=g then a.screen=a.hero and n.S(a.hero)and'place'or'map';return end
aZ[l.mode](g,r)if a.screen~='purse'then return end
a.bottom(function()if l.mode=='line'and l.up then l.mode,l.up=l.up,nil else ca()end end)
end
local function bE(c)if _.back and not _.hunt and not P.legalCase and not a.jailed()then _.back=nil end
local X=_.hunt
if X and not a.noEvents and not a.jailed()and C()>=X[3]and n.S(a.hero)and n.Cities()[n.S(a.hero)].country~=X[1]then
if M.push('p_hunt',{c=n.S(a.hero),m=a.dollars(X[2]),s=X[2]})then X[3]=C()+45 end
end
end
A.reg('purse',{reset=function()_=b4();l.mode,l.sum,l.up,l.back=nil,0,nil,nil end,week_end=bE,extra=function()return _ end,setExtra=function(j)_=b4();for f,G in pairs(j)do _[f]=G end;local V={};for f,G in pairs(_.g or{})do V[tonumber(f)or f]=G end;_.g=V end,
screens={purse=bk},})
end
do
local a=A.V
local O,K,w,L,S=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b=a.L
local n,P,q,M,ao,T=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local u=M.dice
local function F(G)return b(G[1],G[2])end
local function C()return a.elapsed or 0 end
local p={};a.Code=p
local N,bu=365,99999
p.YEAR,p.EVER=N,bu
function p.law(aP)aP=aP or 1
local function E(t,k)return a.roll(aP*131+17,870+t,k)end
local h=E(1,10)local aJ=h<=3 and 1 or h<=7 and 2 or 3
local z=E(2,10)
local bn=z<=2 and 1868+E(3,50)or z<=8 and 1920+E(3,75)or 9999
if aJ==3 then bn=bn+25 elseif aJ==1 then bn=bn-15 end
local dr=not(aJ==1 and a.year>=1975)return{harsh=aJ,death=a.year<bn,gone=bn,life=dr,top=aJ==1 and 21 or aJ==2 and 25 or 30,
k=aJ==1 and 0.7 or aJ==2 and 1 or 1.4,board=aJ==1 and 12 or aJ==2 and 18 or 25}end
local function dV(k,x,I,e)local U,f=k%10,k%100;return k..' '..(U==1 and f~=11 and x or U>=2 and U<=4 and(f<12 or f>14)and I or e)end
function p.span(y)if y>=90000 then return b('')end
if y<60 then return y..b(' .')end
local d=O(y/N);local U=O((y-d*N)/30.5)local h=d>0 and(a.ru and dV(d,'Ğ³Ğ¾Ğ´','Ğ³Ğ¾Ğ´Ğ°','Ğ»ĞµÑ‚')or d..(d==1 and' year'or' years'))or''if U>0 and d<10 then h=h..(h~=''and' 'or'')..(a.ru and U..' Ğ¼ĞµÑ.'or U..(U==1 and' month'or' months'))end
return h
end
local at={{{'Ğ£'},15*N,1},{{'Ğ¢~BqRyU'},15*N,1},{{'õÇÁË^Á'},6*N},{{'øÁ'},2*N},{{'sM^Á*'},300},{{'Ğ“Á'},500},{{'sM Ió'},120},{{'Ğ ÌLÉÅíÊ=R]'},4*N},
{{'ìÅíÊ=R]'},300},{{'Ğ£ELÉÅíÊ=R]'},240},{{'ıIóñAWÅ'},270},{{'øyí=Ëİ'},300},{{'À'},60},{{'ş '},150},{{'õ'},2*N},
{{'şNÏR]'},2*N,2},{{'ÀE]æIÒTS'},60},{{'Ğ¥IÜUZIÒTS'},90},{{'Ğ¯MCOôT'},200},{{'şTdÍSOÒ=UM'},N},
}local function aS(h)for B,f in ipairs(at)do if F(f[1])==h then return f end end end
function p.theft(g,k)local r=n.Cities()[g]local aT=w(500,(a.Civic.meanWeeklyWage(r)or 40)*52)return L(1.2*N*(w(0,k)/aT)^0.5)end
function p.term(g,k)return S(p.theft(g,k),45,30*N)end
function p.grand(g,k)return k>=T.base(g)*2 end
function p.threat(g,k)local J=p.law(n.Cities()[g].country)if p.grand(g,k)and J.harsh==3 and J.death then return b('NTòU')end
local y=p.term(g,k)*J.k*1.25
if J.life and y>J.top*N then return b('fTSCEM')end
y=K(L(y),J.top*N)if not a.ru then return p.span(y)end
local d=O(y/N+0.5)return d>=1 and d..(d%10==1 and d%100~=11 and' Ğ³Ğ¾Ğ´Ğ° Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'or' Ğ»ĞµÑ‚ Ñ‚ÑÑ€ÑŒĞ¼Ñ‹')or O(y/30)..' Ğ¼ĞµÑ. Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'end
function P.openCase(g,aY,bx,ag,dl)local f=aS(aY)
if f then ag=w(ag,f[2])end
local c=a.person
ag=L(ag*(1+0.25*K(4,q.terms)))if c and(c.probation or 0)>C()then ag=ag+w(10,O(ag/4));c.probation=nil end
if a.Mayor then a.Mayor.onCase(aY,ag)end
local r=n.Cities()[g]local aP=r and r.country or 1
local o=P.legalCase
if o and o.country==aP then
if not o.charge:find(aY,1,true)then o.charge=o.charge..', '..a.lower(aY)end
o.fine=o.fine+bx
o.prisonDays=w(o.prisonDays,ag)+O(K(o.prisonDays,ag)/2)else
o={country=aP,cid=g,charge=aY,dueDay=C()+(dl or 3),fine=bx,prisonDays=ag,hasLawyer=false}
P.legalCase=o
end
if f and f[3]==1 then o.kills=(o.kills or 0)+1 end
if f and f[3]==2 and a.Army and a.Army.war()then o.war=1 end
return o
end
function p.capital(o,J)J=J or p.law(o.country)return J.death and((o.kills or 0)>=2 or J.harsh>=2 and(o.kills or 0)>=1 or o.war==1 or J.harsh==3 and o.grand==1)or false
end
function p.range(o)local J=p.law(o.country)local y=o.prisonDays*J.k*p.soft(o)local x,I=L(y*0.75),L(y*1.25)local dH=I>J.top*N or(o.kills or 0)>=1
return K(x,J.top*N),K(I,J.top*N),p.capital(o,J)and'death'or dH and J.life and(I>J.top*N or(o.kills or 0)>=2 or J.harsh>=2)and'life'or nil
end
function p.soft(o)local f=1
if o.hasLawyer then f=f*(o.star and 0.6 or 0.78)end
if o.speech then f=f*(o.speech>=26 and 0.6 or o.speech>=16 and 0.75 or o.speech>0 and 0.88 or 1.1)end
if o.plea=='guilty'then f=f*0.7 elseif o.plea=='back'then f=f*0.55 end
return f
end
function p.fee(o,aF)return L((35+K(o.prisonDays,25*N)*0.25)/5)*5*(aF and 4 or 1)end
local dw=P.mercy
function P.mercy(o)local k,aM=dw(o)local V=o.prisonDays>10*N and 0.45 or o.prisonDays>2*N and 0.65 or o.prisonDays>200 and 0.85 or 1
if o.plea then V=0 end
return L((k+(o.star and 10 or 0))*V),aM
end
local function a_(ab,h)a.log(b('÷'),h);if ab then ab.stopReason=h end;a.err=h end
local function bM(c,ag,aS,o)P.prisonDays=ag;P.servedDays=0
c.traits=c.traits or{};c.traits.record=true
P.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
q.enter(ag)q.kind,q.kills,q.crime,q.co,q.day=aS,o.kills,o.charge,o.country,C()q.kill=aS=='death'and C()+90+u(60)or nil
q.app,q.beg=nil,nil
M.push('law_said',{m=o.charge,s=aS or p.span(ag),d=ag})
if#M.q>1 then table.insert(M.q,1,table.remove(M.q))end
end
p.jail=bM
local function ds(o,J)local k=o.kills or 0;return k>=2 and 50 or k==1 and(J.harsh==3 and 35 or J.harsh==2 and 14)or 0 end
function p.verdict(c,ab)local o=P.legalCase
local J=p.law(o.country)
if ao.hit((P.mercy(o)))then
P.legalCase=nil;ao.xp(6)if a.Purse then a.Purse.clear()end
return a_(ab,b('÷AuPI[w')..o.charge..b('F÷OEd=ÍÆO[He ^ YX.'))
end
local y=L(o.prisonDays*J.k*p.soft(o)*(0.75+u(50)/100))local dd=p.capital(o,J)local dm=not c.probation and q.terms==0 and not(c.traits and c.traits.record)if dd and u(100)<=(J.harsh==3 and 60 or 35)*p.soft(o)+((o.kills or 0)>=2 and 20 or 0)then bM(c,bu,'death',o);return a_(ab,b('÷èS]&AuæCNTòUFĞ•HAq^ óWLİÍU.'))end
if J.life and(y>J.top*N or u(100)<=ds(o,J)*p.soft(o))then bM(c,bu,'life',o);return a_(ab,b('À&S]:OfTZXöãU.'))end
y=K(y,J.top*N)if dm and y<=90 and c.cash<o.fine then
P.legalCase=nil;c.probation=C()+180
return a_(ab,b('ÀN×:CEiWËFsS[ ÍÆO[He,L+ãt.'))elseif c.cash>=o.fine and y<=21 or o.hasLawyer and y<=120 and a.roll(o.cid,C(),10)<=P.countryLaw(o.country).courtIndep then
local k=K(c.cash,y<=21 and o.fine or o.fine+y*4)c.cash=c.cash-k;P.legalCase=nil
return a_(ab,b('÷PIUàe IÑ„w')..a.dollars(k)..'.')end
bM(c,w(1,y),nil,o)a_(ab,b('À&S]w')..p.span(y)..b(' ö.'))
end
function P.hearing(c,ab)local o=P.legalCase
if not o or P.prisonDays>0 then return end
if n.C(a.hero)~=o.country then
if not o.absent and C()>=o.dueDay+30 then
o.absent=C();o.prisonDays=L(o.prisonDays*1.15)+7;o.fine=O(o.fine*1.5)if ab then ab.stopReason=b('÷İÁdAu:ANÁÊr,LèS]LCEä.')end
elseif o.absent and not o.kills and C()>(tonumber(o.absent)or o.dueDay)+p.limit(o)then
P.legalCase=nil
a_(ab,b('÷EKTRLRÁ:tÛAud=ÍÆLÿF÷h@Ê=KäèYŞÖÕ.'))
end
return
end
if C()<o.dueDay then return end
if o.prisonDays>60 and not o.asked and not a.noEvents then
o.asked=1
if M.push('law_day',{c=o.cid,m=o.charge})then return end
end
p.verdict(c,ab)end
function p.limit(o)return S(o.prisonDays,3*N,15*N)end
M.add({law_day={must=true,t={'ş '},x={'ÃOWVG-GèÁdNEF÷QÄ*Qw{m}F÷OUÛQ YXwûs{|}VGCMQ?ü şiIC qo.'},
o=function(c)local o=P.legalCase or{prisonDays=1,cid=1,country=1}local az={{{'õÎÆè+öF÷W]pÿo'},function()if o.speech or o.hasLawyer then return b('Ğ“]&JtSFúèeËBYM,KÇSCà*j.')end
o.speech=ao.hit((ao.calc(25,{{k=5,w=5},{k=4,w=3}})))and 8 or-6
return o.speech>0 and b('Ğ]M*DQVS]&JCéFìWêE~LO-ãWçãÈ.')or b('Ğ]M*DQVS]&JCéF÷K@OÅq^Äu.')end},
{{'À&+öAÎL×M@ör'},function()o.plea='guilty';return b('õpyC*W ÏÓFúI[UDZQ,îCEC*QêEã.')end}}
local bR=a.Purse and a.Purse.owed()or 0
if bR>0 and c.cash>=bR*0.5 then az[3]={{'Ğ’ĞµÑ€Ğ½ÑƒÑ‚ÑŒ Ğ´ĞµĞ½ÑŒĞ³Ğ¸: '..a.dollars(K(c.cash,bR)),'Give the money back: '..a.dollars(K(c.cash,bR))},function()a.Purse.seize();o.plea='back';o.grand=nil;return b('Ğ§Å[ANÎeAòÎF÷ANZXKfiÎe.')end}end
return az
end},law_said={must=true,jail=true,quiet=true,t={'À'},x={'{m}FõAØJ,KZÊVGCF÷Ä* ETVp.'},o=function(B,x)
local h=x.s=='death'and b('÷N+òFĞ§ë &-QZïeùèS]LFşáGSjTPóW@H SLİÙPOéW@UFĞ˜JiÏ×Í.')
or x.s=='life'and b('sfTZXöãUFıéANÉQAuÄëjTS QFÀ&S]jTPóW@H.')or b('÷: ')..tostring(x.s)..b('FúóW@HjTA ÊãUZïeù.')
return{{{'ìHCG'},function()return h end},{{'sEÙOG&H'},function()return h..b(' sG&JFøLïUWr.')end}}end},law_eve={must=true,jail=true,quiet=true,t={'shUAN'},x={'úIUèÁÄAC*MÜVÆAæÇ,LtSDZÓFÃIiEFÃPTæG-GioeLIH^ íÅU.'},
o={{{'ßHtÅ'},{stress=-20,mood=10},{'ÀrÅÉWKJËFÀEpI *DCW@.'}},{{'÷ '},{stress=-15},{'ıîàjWOàYr.'}}}},
})local function a4(k,h)q.kind,q.kill=nil,nil
q.total=q.served+k;P.prisonDays=w(1,k)a.log(b('÷'),h);a.err=h
end
function p.appeal(aF)local c=a.person
if q.app then return false,b('Ğ–WiZIÅqJ.')end
if not q.kind and C()-(q.day or-99)>31 then return false,b('Ğœeù^ óWİÁ.')end
local aQ=p.appealFee(aF)if c.cash<aQ then return false,b('ø ')..a.dollars(aQ)..'.'end
return A.tx(function()
c.cash=c.cash-aQ;q.app=1
local k=p.appealOdds(aF)if not ao.hit(k)then a.err=b('Ğ–WŞWUJFĞ‘ÛíæI@,C NÌ.');a.log(b('÷'),a.err);return true end
local J=p.law(q.co)
if q.kind=='death'and J.life then q.kind,q.kill='life',nil;a.err=b('ıpïUJOfËpöãU.');a.log(b('÷'),a.err)elseif q.kind then a4(L(J.top*N*0.8),b('ìC^+àKÇSCEw')..p.span(L(J.top*N*0.8))..'.')
else local y=w(1,L(P.prisonDays*(0.45+u(30)/100)));a4(y,b('ìCñIÏCEFúØWrw')..p.span(y)..'.')end
return true
end)end
function p.appealFee(aF)return L((60+K(q.total,25*N)*0.15)/5)*5*(aF and 4 or 1)end
function p.appealOdds(aF)return S(14+P.countryLaw(q.co).courtIndep*3+(aF and 22 or 0)+ao.s(4)*2,5,80)end
function p.begOdds()local c,d=a.person,q.served/N
return S(L(6+d*3+ao.fame(n.S(a.hero))/8+(q.guard-50)/5+(c.vet and 8 or 0)-(q.kills or 0)*8+((c.mood or 50)>60 and 2 or 0)),2,70)
end
function p.beg()if q.beg and C()-q.beg<180 then return false,b('ÀEÍUÄ*ö×AOS[FşÜtChöÿSw').. 180-(C()-q.beg)..'.'end
return A.tx(function()q.beg=C()if not ao.hit(p.begOdds())then a.err=b('úQwûĞ uÅqTüFĞ‘=ÍABrïDãSDQ.');return true end
if q.kind=='death'then q.kind,q.kill='life',nil;a.err=b('séW@U:AïGòUOfTZXöãU.');a.log(b('÷'),a.err)elseif q.kind=='life'then a4(15*N,b('séW@U:AïGOfTSPØWr 15 Q.'))
else a4(w(1,O(P.prisonDays/2)),b('séW@U:PØGCEMñIÿÁA].'))end
return true
end)end
function p.board()if q.kind=='death'then return bu end
if q.kind=='life'then return p.law(q.co).board*N end
return L(q.total*(q.total>8*N and 0.66 or 0.5))end
function p.day(c,ab)if q.kind then P.prisonDays=bu end
if q.kill then
if C()>=q.kill-1 and not q.eve and not a.noEvents then q.eve=1;M.push('law_eve',{})end
if C()>=q.kill and not(M.q[1]and M.q[1].k=='law_eve')then
q.kill=nil
if u(100)<=8 then q.kind='life';a_(ab,b('ß×QèÁ ÕNVXeLd ÈwMŞf+FĞ¢NáGOfT.'));return end
c.alive=false;c.health=0;c.deathCause='verdict';P.prisonDays=0
P.checkDeathBio()return
end
end
if q.served%90==0 and q.served>0 and u(28)==1 and q.kind~='death'then
if q.kind=='life'then a4(20*N,b('ĞUR:OfTZXïUJK@ùHöÔ[é.'))
elseif(q.kills or 0)>0 then a4(w(1,L(P.prisonDays*0.8)),b('ĞUR:CEC*^BöÄuHêEã.'))else a4(P.prisonDays<N and 1 or L(P.prisonDays*0.6),b('ĞUR:ACIÜBIU,CEÈñIÿö.'))end
if ab then ab.stopReason=a.err end
end
end
function p.left()if q.kill then return b('MÄëKÜw')..w(0,q.kill-C())end
if q.kind=='life'then return b('fTzŞäT ')..p.span(q.served)end
return b('ØWr ')..p.span(P.prisonDays)..b('  ')..p.span(w(q.total,P.prisonDays+q.served))
end
local function b2()a.screen=a.jailed()and'prison'or'law'end
local function dJ()if not a.jailed()then b2();return end
a.header(b('Ğ–WLİÍU'),p.left())local d=a.wrap(b('À&S]w')..(q.crime or b(''))..'. '..(q.kind=='death'and b('÷N+ò.')or q.kind=='life'and b('sfTZXöãU.')or p.span(q.total)..'.'),76,444,25,3)+10
local function Z(by)return function()local aq,U=by();if not aq then a.err=U end end end
a.bold(16,d,b('úóW@HèS]'),448,20)local cI=not q.kind and C()-(q.day or-99)>31
d=a.wrap(q.app and b('Ğ–WiZIÅqJ,AGE×DZN.')or cI and b('Ğ–WdNABNjeùFúİÁ.')
or b('ú+OMFĞ£:CEêEãA]VMjfö^OfT,OfT^CE.'),d+28,444,23)+6
if not q.app and not cI then
a.btn(8,d,464,56,b('úË ]Mz ')..a.dollars(p.appealFee())..' Â· '..p.appealOdds()..'%',Z(function()return p.appeal()end))
a.btn(8,d+62,464,56,b('Ğ—+ïUz ')..a.dollars(p.appealFee(true))..' Â· '..p.appealOdds(true)..'%',Z(function()return p.appeal(true)end));d=d+128
end
a.bold(16,d,b('ÀEÙPOéW@U'),448,20)d=a.wrap(b('Ğ‘YTVIAOS[FsÅíöŞfËZS,LçRTH,AfËZXLtÖŞTÍUCPIT.'),d+28,444,23)+6
a.btn(8,d,464,56,b('ßHİÍUZÂ· ')..p.begOdds()..'%',Z(p.beg));d=d+70
a.bold(16,d,b('şETP]ÌÒU'),448,20)local I=p.board()-q.served
d=a.wrap(q.kind=='death'and b('À&S]ÁËæòUêéÆCQ.')or I>0 and b('ıéÉQAuÄëw')..p.span(I)..'.'or b('ıéÔG@AuÉH.'),d+28,444,23)+6
if I<=0 then a.btn(8,d,464,56,b('ÀEÙtET'),Z(q.parole))end
a.bottom(b2)end
local function df()local aP=n.C(a.hero)local J=p.law(aP)a.header(b('Ğ£SWËêÒ'),n.title(n.Countries()[aP]or{})or'')
local d=a.wrap((J.harsh==1 and b('Ã~ËjÈF')or J.harsh==2 and b('Ã~ËPËF')or b('Ã~ËCEF'))..(J.death and b('÷N+ò H:piR]')..(J.harsh==1 and b('Æ~=ÈÄWç')or'')..b(',KNÏR]AAÎ')..(J.harsh==3 and b('LæIğòËF')or'. ')or b('÷NTòUDQF'))
..(J.life and b('Ğ•HOfTF')or b('sfTSDQF'))..b('÷tCEw')..p.span(J.top*N)..'.',74,444,24)+10
local g=n.S(a.hero)or 1
local br=(a.Civic.meanWeeklyWage(n.Cities()[g])or 40)
local dN={{{'ĞœMæIó'},12},{{'ıIóñAWÅ'},270},{{'Ğ“Á'},500},{{'õÇÁË^Á'},6*N},{{'Ğ£'},15*N},{{'õÈ^OR'},2*N},{{'s=TKW'},300},{{'şNÏR]'},2*N},
{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(br*52),'Treasury: taking '..a.money(br*52)},p.theft(g,br*52)},{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(br*5200),'Treasury: taking '..a.money(br*5200)},p.theft(g,br*5200)},}for B,E in ipairs(dN)do
a.text(16,d,F(E[1]),270,18);a.bold(290,d,'~ '..p.span(K(J.top*N,w(1,L(E[2]*J.k)))),182,18);a.line(14,d+25,466,d+25);d=d+30
end
a.wrap(b('õGECEKJÜ^ÄQNHFø~=~KCY@öFÀ&+UV]MVqLAIKfñIÿöFÃ IUùKWC*qQwëÆ~=~ Q SpEöVJDGÆO.'),d+6,444,22)
a.bottom(b2)end
function p.card(o,d)local c=a.person
local x,I,bc=p.range(o)a.card(8,d,464,118)a.bold(16,d+8,b('ş: ')..o.charge,444,19)a.text(16,d+36,b('÷: ')..(x>=I and p.span(I)or p.span(x)..' â€“ '..p.span(I))..(I<=30 and b('  Ñ„ ')..a.dollars(o.fine)or''),444,17)
a.text(16,d+60,bc=='death'and b('õÅ+CN+ò')or bc=='life'and b('õÅTOfT')or b('ìjIDZEo'),444,17)local y=o.dueDay-C()
a.text(16,d+86,o.absent and b('fpT,tÅÆ=')or y>0 and b('  ')..y..b(' .')or b('  Á'),444,17)d=d+126
if not o.hasLawyer then
local function cF(aF)return function()
local k=p.fee(o,aF)if c.cash<k then a.err=b('ø ')..a.dollars(k)..'.';return end
A.tx(function()c.cash=c.cash-k;o.hasLawyer=true;o.star=aF and 1 or nil end)end end
a.btn(8,d,228,58,b('Ğ Â· ')..a.money(p.fee(o)),cF());a.btn(244,d,228,58,b('Ğ˜çRËz ')..a.money(p.fee(o,true)),cF(true))
else a.text(16,d+16,o.star and b('Ğ—+ïU ]M GoBE.')or b('Ğ]MÔGoeæp[Uö.'),448,18)end
d=d+64
if P.defend and not o.speech then a.btn(8,d,464,58,b('sSGÙ qCÅz 2Ä'),P.defend);d=d+66 end
local du,dC=P.mercy(o);a.text(16,d,b('úö: ')..du..b('  100 Â· ')..ao.why(dC,2),448,15)return d+24
end
A.reg('code',{extra=function()return{k=q.kind,n=q.kills,c=q.crime,o=q.co,d=q.day,x=q.kill,a=q.app,b=q.beg,e=q.eve}end,
setExtra=function(j)q.kind,q.kills,q.crime,q.co,q.day,q.kill,q.app,q.beg,q.eve=j.k,j.n,j.c,j.o,j.d,j.x,j.a,j.b,j.e end,reset=function()q.kind,q.kills,q.crime,q.co,q.day,q.kill,q.app,q.beg,q.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=dJ,law_code=df},})
end
do
local a=A.V
local O,K,w,L,S=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,dM=a.L,a.roll
local n,bW,aH,M,bh,bv,a0,db,aj=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local u=M.dice
local function F(G)return b(G[1],G[2])end
local function C()return a.elapsed or 0 end
local function aB(g)return n.title(n.Cities()[g])end
local function aV(c,dA,dR)c.mood=S((c.mood or 60)+dA,0,100);c.stress=S((c.stress or 0)+dR,0,100)end
local function a7(g,k)if a.Politics then a.Politics.addFame(g,k)end end
local ad
local function b5()return{hits={},plan=nil,met={}}end
ad=b5()local aW={}a.Doom=aW
function aW.hits()return ad.hits end
local function ba(cE,aq,E)local bT,t={[cE]=0},{cE};local f=1
while t[f]do local v=t[f];f=f+1
if aq(v)then return v end
if bT[v]<(E or 1)then for y=1,6 do local Q=n.near(v,y);if Q and not bT[Q]then bT[Q]=bT[v]+1;t[#t+1]=Q end end end
end
end
local at={tsunami={{'Ğ¦'},{'÷+åYjZW,LKQOóJñIH ÖFsGPTANÎWrÉZÖFøÜSÔE[ {c}d=ÍDQ.'},150,0.55,45,function(X)return ba(X,function(v)return n.W(v)==0 end)end},
quake={{'Ğ—'},{'÷ECÕF÷+åYpfYO[,OGpÅåYFõÔEZ{c}PØYrCGHò[ qHCÊ+.'},130,0.62,40,function(X)return ba(X,function(v)return n.T(v)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“I,^êGÇöAJáÕ,İÎYrFßÔEÚ {c} QKfî,LCÆLÁCNCÜ.'},170,0.5,35,function(X)return ba(X,function(v)return n.T(v)==3 end)end},
storm={{'Ğ£'},{'õQNCæÖCÔE[ {c}LCWLAñhÜOy,OÏOOÕ.'},60,0.85,25,function()return true end},blaze={{'õJÈOó'},{'ÃSqWr^CYÒCçãFıiÇÔE[ {c}C*WA]ZfÍV ÇBãCGò y.'},100,0.75,30,function(B,r)return r.class>=2 end},
dam={{'ÀEÖBWÏË'},{'ÀWÏ+ÉZSE[ {c}ÆÉNóYAËFõ[èYîöLpIYjR,CLBNZÑ*.'},110,0.7,35,function(X)return ba(X,function(v)return n.W(v)and n.W(v)~=0 or n.T(v)==2 end)end},
stone={{'Ğœ'},{'õOf^ÔEÚ {c}C*WK@ñùFúTiW^ ÖTÎöBWÿFÀEÑ„I hñğSjI.'},80,0.8,20,function(X)return dM(X,771,4)==1 end},
}local c6={'tsunami','quake','volcano','storm','blaze','dam','stone'}aW.KIND=at
local function bU(c,k)if c.energy<k+4 then a.err=b('ø .');return false end;c.energy=c.energy-k;return true end
local c7={{{'ì*È@H öÒLp@W (30C)'},function(c,ah)
if not bU(c,30)then return false end
local k=1+u(4);a7(ah.cid,14);aV(c,12,8);aH.gainCraft(c,12,3)if aj then aj.add(b('Ğ‘[AÔEZ')..aB(ah.cid)..b('FĞ˜-p@WÉÉ*ÿJ öÒw')..k..'.')end
a.err=b('ìÉ*ÿJ öÒw')..k..b('FúCE,^Ö JCG.')end},{{'÷uHC]ÁtE'},function(c)ad.keep=C();aV(c,-6,4);a.err=b('ìÉÜJÄÅ[V~*LÄ-GCÅ@.')end},
{{'Ğ£ÏLÔE[Cdfùé'},function(c)c.satiety=w(10,(c.satiety or 50)-15);aV(c,-8,6);a.err=b('şEíO+ ÊyFìNo^òÊVÕ[LÏ.')end},
}for f,y in pairs(at)do bv.KINDS[f]={weeks=4,care=-1,econ=-4,t=y[1],x=y[2],e={'Ğ“EA Ç+^jTSjeù:OWô+iqÒUpÖ*,DË ÇÈV ùfL ö .'},o=c7}end
function aW.strike(aS,g)local y,r,c=at[aS],n.Cities()[g],a.person
if not y or not r or r.ghost then return false end
local cD=n.S(a.hero)==g and not(a.jailed and a.jailed())for v=#bh.mods,1,-1 do local U=bh.mods[v];if U.cid==g and U.ruin then table.remove(bh.mods,v)end end
ad.hits[g]={k=aS,d=C(),y=a.year,n=r.live or r.pop}bh.mods[#bh.mods+1]={cid=g,clean=-5,care=-5,safe=-3,econ=-26,left=y[3],total=y[3],ruin=1}r.basePop=r.basePop or r.pop;r.live=w(40,O((r.live or r.pop)*y[4]));r.pop=r.live;r.children,r.seniors=nil,nil
local au=a0.ownedHome[g];local bP
if au then au.cond=w(1,(au.cond or 5)-3-u(4));au.tenant=false;bP=b('õtOqÁ.')end
for B,m in ipairs(a.Biz.firms)do if m.cid==g then m.cond=w(1,m.cond-4);m.stock=O(m.stock/3);m.idle=2;bP=b('õÍKWORI[W.')end end
for B,e in ipairs(a.Know.contacts)do if e.cid==g then e.trust=S((e.trust or 20)+(cD and 8 or 0),0,100)end end
bv.spawn(aS,g)a.layerKey=nil
if bP then a.log(b('À'),aB(g)..': '..bP)end
if cD then
if a0.lease and a0.lease.cid==g and u(2)==1 then a0.lease=nil;a0.syncHousing()end
local dQ=a.Goods and a.Goods.has('safe')and 8 or 0
if u(100)<=y[5]-dQ then c.health=w(4,c.health-14-u(16));a.Body.hurt(c,({'ribs','arm','leg','head'})[u(4)],F(y[1])..'.')end
if c.alive and u(100)<=2 then a.Body.die('luck',F(y[1])..b('FĞ“ECEJKçR Q.'));return true end
if aj then aj.add(F(y[1])..': '..aB(g)..b('FìdJ *.'),true)end
end
return true
end
function aW.text(g)local X=ad.hits[g]if not X or aj.ruinLevel(g)<=0 then return nil end
return F(at[X.k][1])..', '..X.y,M.say(at[X.k][2],{c=g})..b(' şdh Òr J ')..a.num(X.n)..b(' .')
end
local dG=aj.ruinText
function aj.ruinText(g)local x,I=aW.text(g);if x then return x,I end;return dG(g)end
M.add({dm_omen={thing=true,t={'÷ '},x={'Ğ“E {c}VIÜZEF÷ÈjåiÓOtEVXDéêÈFÀÏùDQñAãIÜSKF÷*&ÈCÅLñIöi.'},o={
{{'÷*HKfLAÿOÍ'},function(c)ad.keep=C();aV(c,0,6);return b('÷hCïJrFúCEVÅT JL SCNô.')end},
{{'Ğ£H^Dhö'},{stress=-2},{'Ğ‘Q H^AXyVE H^òÊFĞ HdRE.'}},{{'ÀhhÙ×'},function(c)if u(10)<=c.stats[5]then ad.warn=true;a7(n.S(a.hero)or 1,8);return b('õuÉJLŞÖJO@FßAeÈCå.')end;return b('÷Qpwû÷ÈFÀ&GæChUöü.')end}}},
dm_come={t={'Ğ“EV~GESDQ'},x={'ìÄ*JPáG,îA íQDZWpF{c}:iJù^à+QeVtÅiÆÁDQFĞ£êWùPNhFûìOÅíHLJCÅqH?ü'},o={
{{'Ğ IHp@z 25C'},function(c)if not bU(c,25)then return false end;local e=n.S(a.hero);a7(e,10);aV(c,10,0);for B,U in ipairs(bh.mods)do if U.cid==e and U.ruin then U.left=w(1,U.left-6)end end;return b('ıANŞÖYr ùYiJùFsÆ^JÉçÕ ûúÖGü.')end},
{{'ú[HKf^ yz $20'},{cash=-20,fame=12,mood=10,honor=3},{'Ğ¥y×[JpÄuFõ GäKJ Õ.'}},{{'Ğ˜MHVGPØWrd Ó'},function(c)local k=6+u(24);c.cash=c.cash+k;aV(c,-14,10);if a.Street then local h=a.Street.get();h.rep=K(100,h.rep+2)end;if u(4)==1 then a.EduLaw.openCase(n.S(a.hero),b('ĞœÁ'),60,30,3);return b('ø ')..a.dollars(k)..b('FsGAu^ÁBÇ=.')end;return b('ø ')..a.dollars(k)..b('AKQ~ê.')end},
{{'ÀEGİÏOiJù'},{mood=-8},{'ßCfZïWwûĞœi ÁÏFıö * äü.'}}}},})local dF=a0.onHexEnter
function a0.onHexEnter(X)dF(X)
local e=n.S(X);local t=e and ad.hits[e]if t and aj.ruinLevel(e)>25 and ad.met[e]~=t.d and t.d<C()then ad.met[e]=t.d;if M.push('dm_come',{c=e})then ad.door=true end end
end
function aW.door()if ad.door then ad.door=nil;return M.q[1]~=nil end end
local function di(c)
local z=ad.plan
if z then
if C()<z.d then return end
ad.plan=nil
if z.c==n.S(a.hero)and ad.warn then ad.warn=nil;a7(z.c,15)end
local a3=c.cash
aW.strike(z.k,z.c)if c.alive and z.c==n.S(a.hero)and not(ad.keep and C()-ad.keep<15)then local k=K(O(a3*0.2),150);if k>0 then c.cash=c.cash-k;a.log(b('À'),b('sp@WPØWr ')..a.dollars(k))end end
return
end
if C()<60 or u(64)>1 or bv.pending then return end
local a1=n.Cities()local g=u(7)==1 and n.S(a.hero)or u(#a1)local r=a1[g]if r.ghost or aj.ruinLevel(g)>0 then return end
local aq={}for B,f in ipairs(c6)do if at[f][6](r.cells[1],r)then aq[#aq+1]=f end end
if#aq==0 then return end
ad.plan={k=aq[u(#aq)],c=g,d=C()+7+u(7)}if g==n.S(a.hero)and u(3)>1 then M.push('dm_omen',{c=g})end
end
local D={list={},next=90}local s={}a.Great=s
local ap={rail={{'Ğ–y+tEí'},90,{'[tCÅSÔE['},1840},
road={{'Ğ‘=tEí'},70,{'wHdRqLKÍy'},1900},dam={{'ÀWÏ+CáyEØù'},110,{'IÌ*LCQKğSæI'},1890},
light={{'Ğœ'},40,{'uËdëL GS'},0},mast={{'Ğ '},60,{'Y@×ToeK=Í'},1922},air={{'ĞÑ'},100,{'ÅÁAd=j'},1925},
stat={{'Ğœ'},35,{'SÚHLèC Ñ„GI*é'},0},park={{'Ğ—'},45,{'àRAL Ï+'},1880},star={{'úN@G&'},55,{'ÁËV~L Ëîà'},0},
}local bZ={'rail','road','dam','light','mast','air','stat','park','star'}s.WORK=ap
local c2={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function s.mast()for B,i in ipairs(D.list)do if i.k=='mast'and i.e then return true end end end
local function bJ(g,f)for B,i in ipairs(D.list)do if i.c==g and(not f or i.k==f)then return i end end end
s.of=bJ
local function ci(g,f)local X=n.cityHex(g)if f=='rail'or f=='road'then return X end
local cU={};for B,i in ipairs(D.list)do cU[i.h]=true end
local function a5(v)if n.S(v)or n.W(v)~=nil or cU[v]then return false end;for y=1,6 do local Q=n.near(v,y);if Q and n.road(v,Q)then return false end end;return true end
local cX={light=function(v)return ba(v,function(Q)return n.W(Q)==0 end)end,star=function(v)return n.T(v)>=2 end,dam=function(v)return n.T(v)>=2 or ba(v,function(Q)return n.W(Q)end)end,park=function(v)return n.B(v)==1 or n.T(v)==3 end,air=function(v)return n.T(v)==1 end}
return ba(X,function(v)return a5(v)and(not cX[f]or cX[f](v))end,2)end
local function bS(g,f)return n.roadPath(n.cityHex(g),f=='rail'and function(v)local e=n.S(v);return e and e~=g and n.Cities()[e].station end or function(v)local e=n.S(v);return e and e~=g and n.Cities()[e].class>=K(3,n.Cities()[g].class+1)end)end
function s.fits(g,f)local r,i=n.Cities()[g],ap[f]if r.ghost or a.year<i[4]or bJ(g,f)then return false end
if f=='rail'then return not r.station and bS(g,f)~=nil end
if f=='air'then return not r.air and r.class>=2 and ci(g,f)~=nil end
if f=='road'then return bS(g,f)~=nil end
return ci(g,f)~=nil
end
local function bQ(i)return ap[i.k][2]end
function s.start(g,f,dx)local i={k=f,c=g,h=ci(g,f),p=0,y=a.year,me=0,st=0,my=dx or nil}D.list[#D.list+1]=i;a.layerKey=nil
a.log(b('õJMCEM'),F(ap[f][1])..': '..aB(g)..b('FĞ Ì^åJr.'))
bv.news=F(ap[f][1])..': '..aB(g)return i
end
local function cs(i)local r=n.Cities()[i.c]if i.k=='rail'then local t=bS(i.c,'rail');if i.r then t=i.r elseif t then i.r=t end;if t then n.layRail(t)end
elseif i.k=='air'then r.air,r.futureAir=true,nil
elseif i.k=='road'and not i.r then i.r=bS(i.c,'road');if i.r then n.paveRoad(i.r,4)end end
end
function s.name(i)return F(ap[i.k][1])..(i.nm and' Â«'..i.nm..'Â»'or'')end
local function aR(i)i.e=a.year;cs(i)if i.me>=25 then i.nm=a.person.name;a7(i.c,25);aV(a.person,20,-15);if aj then aj.add(b('şRETw')..F(ap[i.k][1])..', '..aB(i.c)..b('FßBJÊAÍL.'))end end
a.log(b('õJMCEM'),s.name(i)..', '..aB(i.c)..b(':ŞÖGFĞ¢N Òr ')..F(ap[i.k][3])..'.')bv.news=s.name(i)..': '..aB(i.c);a.layerKey=nil;bW.refresh()if n.S(a.hero)==i.c then M.push('gw_open',{n=F(ap[i.k][1]),c=i.c})end
end
local function bC(i,k)i.p=i.p+k;if i.p>=bQ(i)and not i.e then aR(i)end end
function s.give(i,k)local c=a.person
if c.cash<k then a.err=b('øZ@*QKf.');return false end
return A.tx(function()c.cash=c.cash-k;i.me=i.me+O(k/40);a.Purse.note(i.c,k);a.err=b('şfiJAdGFõupJAæUK&Êy.');bC(i,k/s.point(i.c));return true end)
end
function s.point(g)return a.Politics.big(g,100)end
function s.total(g,f)return ap[f][2]*s.point(g)end
function s.work(i)local c=a.person
if n.S(a.hero)~=i.c then a.err=b('÷EMAÔEZ')..aB(i.c)..'.';return false end
if i.day==C()then a.err=b('÷ï+iäŞIÌ*+.');return false end
if c.energy<30 then a.err=b('øT 30dER.');return false end
if not db.spend(300)then return false end
return A.tx(function()i.day=C();c.energy=c.energy-26;local aT=6+n.Cities()[i.c].class;c.cash=c.cash+aT;i.me=i.me+1;aH.gainCraft(c,4,1)
a.err=b('÷  : +')..a.dollars(aT)..'. '..F(({{'ìOWJCGKç+ùH ÈãLPÉÎJ:ODC Á.'},{'ÀEI^&@ñùAïGO.'},{'÷ yATñhUÔEFújQd=Á.'}})[u(3)])
bC(i,1.5);if u(5)==1 then M.push('gw_'..({'find','risk','song'})[u(3)],{c=i.c,n=F(ap[i.k][1])})end
return true
end)end
s.COST=600
function s.propose(g,f)local c=a.person
local dt=a.Politics and a.Politics.mayorCid==g
if#D.list>0 then for B,i in ipairs(D.list)do if i.c==g and not i.e then a.err=b('Ğ“EiäCEoFşçAJÈCEÈCIPÆOQ.');return false end end end
if not dt and a.Politics and a.Politics.getFame(g)<25 then a.err=b('õuÉöV~[d +H:D+LçRTH 25.');return false end
if c.cash<s.COST then a.err=b('ÀELBNATw')..a.dollars(s.COST)..'.';return false end
return A.tx(function()c.cash=c.cash-s.COST;local i=s.start(g,f,true);i.me=15;bC(i,12);a7(g,8);a.err=b('Ğ§NÁèJFÀNêÍpJÉ.');return true end)end
local function dg()for B,i in ipairs(D.list)do if i.c==n.S(a.hero)and not i.e then return i end end end
local function bs(k)return function()local i=dg();if i then bC(i,k)end end end
M.add({gw_open={t={'ú'},x={'úRVfGMVq^ñEjÎF{n}wSG]FøUùDZqVfBëÖYêX.'},o={
{{'Ğ‘HABN] '},{mood=12,fame=3},{'ßPÿ Ñ„GIÑ„É ÚCêFıi+öÄÿ.'}},{{'À&ÏîöV~[D~S'},{mood=10,stress=-14},{'÷GECMXwûĞ¯ GZööV~[ ÏÓü.'}}}},
gw_find={t={'s Ñ„[fG'},x={'ıOCFõÎ& J+BÏùV eå Q,LP+CôRo.'},o={{{'ú[HAj'},function(c)bs(-3)();a7(n.S(a.hero)or 1,8);aV(c,10,0);return b('÷EMAØY^DhöFÀÏùCôRoOCÊWVJOEÙ.')end},{{'ÀE[H Ï@Ç'},{cash=35,honor=-3},{'ĞÏ@CôRÎLiÁdRqPTS.'}},{{'ÃE@HPIT,^CuH'},function()bs(4)();return b('÷ GSKDPT @&FsAQfîåCÊ+OÁ.')end}}},
gw_risk={t={'÷EÔ&'},x={'ÀEI ÍQ:jTiHæBIUÕVJDZ[H,OMdGC@oe.'},o={{{'Ğ–[H,C~=~^Ú'},function()bs(1)();return b('Ğ‘GC@ÏeFÀEI Gä,îOGPR.')end},{{'Ğ£HæBIUÕ'},function(c)if u(2)==1 then bs(10)();return b('úÌWrFì ÿÁtSPÓJ GiS.')end;bs(-12)();c.health=w(5,c.health-10);return b('Ğ£SPîöFĞ¥EVGîö.')end}}},
gw_song={t={'úh^ y'},x={'÷EÄWçC^dL h FıG-Gp,LæIPØTôeOH.'},o={
{{'À'},function(c)aV(c,12,-12);bs(2)();return b('syP[×Ì* YA *.')end},{{'Ğ uMXHİÔEAU'},{fame=4,mood=6},{'÷JLOM@JB=ùwûĞAjtü.'}}}},
})local cp={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local cq={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local cj={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local da={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function s.sign(f,j,d,bb)for B,t in ipairs(cp[f]or cj)do bb(j,d,t)end
for B,t in ipairs(cq[f]or cq.crane)do a.ink(j+t[1],d+t[2],t[3],t[4])end
end
function s.busy(v)for B,i in ipairs(D.list)do if i.h==v then return true end end end
local function dI(j,d,t)for f=1,#t-3,2 do a.line(j+t[f],d+t[f+1],j+t[f+2],d+t[f+3])end end
function s.mark(v,j,d,bb)for B,i in ipairs(D.list)do if i.h==v then
local h=not i.e and cj or cp[i.k]if h then
local cw,cx=0,0
if i.k=='rail'or i.k=='road'then cw,cx=-30,12 else a.cut(j-24,d-20,48,38)end
s.sign(not i.e and'crane'or i.k,j+cw,d+cx,bb)end
end end
local e=n.S(v)if e and aj.ruinLevel(e)>10 then
for B,t in ipairs(da)do bb(j,d,t)end
a.cut(j+4,d-14,13,15);bb(j,d,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bb(j,d,{6,2,15,-9});bb(j,d,{8,-8,14,2})end
end
function s.note(v)for B,i in ipairs(D.list)do if i.h==v and not n.S(v)then return s.name(i)..', '..aB(i.c)..'. '..(i.e and b('ú  ')..i.e..b('. şÁ: ')..F(ap[i.k][3])or b('÷EMVSG]^ ')..K(99,O(i.p/bQ(i)*100))..'%')..'.'end end
end
local function bE(c)if not a.noEvents and c.alive then di(c)end
for B,i in ipairs(D.list)do if not i.e then bC(i,(0.5+n.Cities()[i.c].class*0.22)*(aj.ruinLevel(i.c)>30 and 0.3 or 1))end end
if a.noEvents or C()<D.next then return end
D.next=C()+420+u(420)
local cf=0;for B,i in ipairs(D.list)do if not i.e then cf=cf+1 end end
if cf>=3 or#D.list>=24 then return end
for B=1,12 do
local g=u(5)<=2 and n.S(a.hero)or u(#n.Cities());local f=bZ[u(#bZ)]if s.fits(g,f)and not(bJ(g)and not bJ(g).e)then s.start(g,f);return end
end
end
local function de(r)for B,i in ipairs(D.list)do if i.c==r.id then
local V=i.e and c2[i.k]or{econ=7}r.econMod=(r.econMod or 0)+V.econ
for B,j in ipairs({'clean','care','safe'})do if V[j]and r.d[j]then r.d[j]=S(r.d[j]+V[j],1,10)end end
end end
end
local function bk()
local g,c=n.S(a.hero),a.person
if g and n.Cities()[g].ghost then g=nil end
a.header(b('õJÈCEÈ'),b('GVGPØÁe^òÊ'))for f,i in ipairs({'dam','light','crane','mast','star','stat','park'})do s.sign(i,42+(f-1)*66,122,dI)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜  '),b('ÀhWÙ')})if s.sel and D.list[s.sel]then
local i=D.list[s.sel]a.bold(16,212,s.name(i),448,22);a.text(16,242,aB(i.c)..(i.e and b('zŞÖGA ')..i.e or b('z^åGA ')..i.y),448,18)
a.bar(272,b('Ğ“'),i.e and 100 or K(99,O(i.p/bQ(i)*100)),100)local d=a.wrap(b('şÁ: ')..F(ap[i.k][3])..b('FõeCEMw')..a.Purse.short(s.total(i.c,i.k))..b('. õ  ')..i.me..(i.me>=25 and b('FĞ˜dQ^BJÊ.')or b('L 25VGLOW^BJ.')),306,444,26)+10
if not i.e then
a.btn(8,d,464,60,b('úIÌ*HCfz 5Ä'),function()s.work(i)end)a.btn(8,d+68,464,60,b('şHKf^CEÕ'),function()a.Purse.go('great',i)end)end
a.btn(8,d+136,464,60,b('sMXH^òÊ'),function()a.sel,a.center,a.layerKey=i.h,i.h,nil;a.screen='map'end)
a.bottom(function()s.sel=nil end);return
end
if a.filter==1 then
if#D.list==0 then a.wrap(b('sMDGDãSAJ~SÆCEoFĞ AÔ-@p *~ZNÁeCI+VjTBhWÙCÅ.'),220,444,26)end
local x,I=a.pager(620,#D.list,6)for f=x,I do local i=D.list[#D.list+1-f];local d=208+(f-x)*67
a.card(8,d,464,61,function()s.sel=#D.list+1-f end)a.bold(20,d+7,s.name(i),440,19);a.text(20,d+34,aB(i.c)..' Â· '..(i.e and b(' ')..i.e or b('SG]^ ')..K(99,O(i.p/bQ(i)*100))..'%'),440,17)end
elseif not g then a.wrap(b('ÀhYíH^ÚÔEV S ÒrDQ.'),220,444,26)else
local d=a.wrap(aB(g)..b('FĞ§NÊL WPYà@QÉw$600F÷CEÕPYà@öÔELCI+Ô-&FĞ‘RqVJOÅíH.'),210,444,24)+6
s.c=s.c and s.c.d==C()and s.c.i==g and s.c.n==#D.list and s.c or(function()local b9={};for B,f in ipairs(bZ)do if s.fits(g,f)then b9[#b9+1]=f end end;return{d=C(),i=g,n=#D.list,l=b9}end)()for B,f in ipairs(s.c.l)do if d<650 then a.btn(8,d,464,44,F(ap[f][1]),function()
a.confirm(F(ap[f][1])..'?',b('Ğ“EáGKRw')..F(ap[f][3])..b('FõeCEMCGo ')..a.Purse.short(s.total(g,f))..b('F÷AupÄNÊ ')..a.dollars(s.COST)..'.',function()if s.propose(g,f)then s.sel=#D.list end end,b('ÀhWÙ'))end);d=d+49 end end
end
a.bottom(a.back)end
A.reg('great',{reset=function()ad=b5();D={list={},next=90};s.sel,s.c=nil,nil end,week_end=bE,city_mod=de,extra=function()return{q=ad,g=D}end,setExtra=function(j)ad=b5();for f,G in pairs(j.q or{})do ad[f]=G end
D=j.g or{list={},next=C()+90};D.list=D.list or{};s.sel,s.c=nil,nil
if#n.Cities()>0 then for B,i in ipairs(D.list)do if i.e then cs(i)end end end
end,deal_cards=function(cu)cu[#cu+1]={b('õJÈCEÈCIË'),function()s.sel=nil;a.open('great',1)end}end,screens={great=bk},})
end
