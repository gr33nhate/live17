local F=L17
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,bi,N,b6,E,bD=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local D=E.dice
local function G(w)return c(w[1],w[2])end
local q={own={},before={},life={},seen={},ruin=nil}a.Past=q
local bI,cd
local function B()return a.elapsed or 0 end
local function au(j)local t=p.Countries()[j];return t and p.title(t)or'?'end
local function bn(b,V,x)return b.sex==2 and x or V end
local bF={{'ALÌõ JOù'},{'AzOæ'},{'AÆÏyBLÏÇ'},{'-A×DPA*J'},{'AÇCôÏ'}}
local ap={{'÷J~ÏJT'},{'ÀãZ×^i'},{'ü '},{'Ğ— '}}function q.world()local aI=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bI and cd==aI then return bI end
local P,aG={},p.Countries()local j=#aG
for i=1,4 do
local h=a.base-84+(i-1)*20+W(i,901,13)if W(i,902,100)<=(i==4 and 85 or 72)and j>0 then
local m,z=W(i,903,j),nil
for O=0,j-1 do local s=(m+O+W(i,904,j))%j+1;if s~=m and(not z or aG[m].adj and aG[m].adj[s])then z=s;if aG[m].adj and aG[m].adj[s]then break end end end
local g=H(a.base-1,h+1+W(i,905,5))if h<a.base-1 then P[#P+1]={k='war',y=h,e=g,a=m,b=z,w=z and(W(i,906,2)==1 and m or z)or m,why=W(i,907,#bF)}end
end
end
for i=1,3 do
if W(i,911,100)<=80 then local h=a.base-76+(i-1)*25+W(i,912,18);if h<a.base then P[#P+1]={k='flu',y=h,e=H(a.base-1,h+W(i,913,2)-1),nm=W(i,914,#ap)}end end
if W(i,915,100)<=70 then local h=a.base-70+(i-1)*24+W(i,916,16);if h<a.base then P[#P+1]={k='slump',y=h,e=H(a.base-1,h+1+W(i,917,3))}end end
end
for t=1,j do
for i=1,2 do if W(t*10+i,921,100)<=45 then local h=a.base-66+(i-1)*32+W(t*10+i,922,26);if h<a.base then P[#P+1]={k='hunger',y=h,e=h,a=t}end end end
end
table.sort(P,function(s,h)if s.y==h.y then return s.k<h.k end;return s.y<h.y end)bI,cd=P,aI
return P
end
local function de(g)return g.y==g.e and tostring(g.y)or g.y..'-'..g.e end
function q.eventText(g)if g.k=='war'then
if not g.b then return c('Ğ“JÓTRYF')..au(g.a)end
return c('ö: ')..au(g.a)..c('  ')..au(g.b)..', '..G(bF[g.why or 1])..c('HÀÈs&')..au(g.w)elseif g.k=='flu'then return G(ap[g.nm])..c('FÑôRE DJY')
elseif g.k=='slump'then return c('ĞœGw^iÃFpXdDŞ')end
return c('øG^B[XF')..au(g.a)end
local function az(g,t)return g.k=='war'and(g.a==t or g.b==t)or g.k=='hunger'and g.a==t or g.k=='flu'or g.k=='slump'end
function q.recentWar(t,dn)local a7
for I,aT in ipairs({q.world(),q.own})do for I,g in ipairs(aT)do if g.k=='war'and az(g,t)and a.year-g.e<=dn then a7=g end end end
return a7
end
local b3={war={'Ğ¤GKÆÁ NÛ j oHĞ¦P Ü LBhDMİFL=*SP^hòÌË.'},
quake={'Ğ—ôVOC@İIjuåHĞ£DBJF+WEDe BFÄéLñ'},fire={'ó Á KËAuËrGCZFLêhÁßéÅåH÷ãPECVBÕ=.'},
flood={'ÀfrÆMEUõHöXAAA+Íõ B+îAOOCÏùRÉCqÒç.'},}local cA={war={''},quake={''},fire={' '},flood={'ÆÜyfÇ'}}
function q.makeRuin(d)local v=p.Cities()[d]local b1=q.recentWar(v.country,9)local i=b1 and'war'or({'quake','fire','flood'})[W(d,931,3)]q.ruin={cid=d,k=i,y=b1 and b1.e or a.base-1,n=v.pop}local az=#q.before+1;while az>1 and q.before[az-1][1]>q.ruin.y do az=az-1 end
table.insert(q.before,az,{q.ruin.y,p.title(v)..': '..G(b3[i])})v.basePop=v.basePop or v.pop
v.live=r(60,aa(v.pop*0.42));v.children,v.seniors=nil,nil
end
function q.ruinText(d)local C=q.ruin
if not C or C.cid~=d or q.ruinLevel(d)<=0 then return nil end
return G(cA[C.k])..', '..C.y,G(b3[C.k])..c(' şEsdÎI@B')..a.num(C.n)..c(' .')end
function q.ruinLevel(d)for I,V in ipairs(bD.mods)do if V.cid==d and V.ruin and V.left>0 then return aa(100*V.left/V.total)end end
return 0
end
local function da(v,A)local Y=q.ruinLevel(v.id or 0)if Y<=0 or v.ghost then return end
for i,U in pairs(v.services)do
local c0=i==1 and Y<85 or i==10 or i==4 and Y<70 or i==3 and Y<55 or i==16 or Y<25
ai.setOpen(v,i,c0 and r(1,U.open-aa(U.open*Y/130))or 0)
end
end
local cF={{1,{''},1},{2,{'yU^áDNW'},1},{3,{'îÎÅéáDNW'},1},{4,{''},1},{5,{' '},1},{5,{'ÿ'},1},{6,{'OW]BáY'},1,1905},{7,{' õ'},1},{7,{'rä=ÿT'},1},
{8,{'yLCB*WU]wÅ'},1},{9,{' '},1},{9,{'JUW]qfW'},1},{10,{'wOW]BÑ„YÿW'},1},{11,{'V=XéWZÅ'},2},{12,{'OÙGé[Où'},1},{12,{'Ñ„'},3},{13,{'SPôéN+'},2},{14,{'ÃÅ]rUÙi'},2},
{15,{'yjW^V'},2},{16,{'yJFáBBQ'},2},{17,{'ÒÁG]*ÏO'},1,1910,1},{18,{'XÆXW'},1,1900,1},{19,{'Ñ„Á'},1,1925,1},{20,{'*åhD[='},1},{20,{'yT+F*qÁ U'},1},{21,{'*DG'},1},{23,{' Ñ„Ñ„'},1,1895},
{25,{'ÙÁG]B*o'},1},{26,{'*ÜùW^X'},1,1800,1},{22,{'*×ÃSPU]ùeÅ'},3,1965},}local bB={village={fam=1,only=1,who={''},jobs={{8,{'yLCB*WU]wÅ'}},{4,{'fOW]Eİs'}}}},
lame={fam=3,unfit=1,child={9,{'Ğ£M{a} qHøAGËFÔL-wô.'}}},face={fam=3,last={2,{'óéÕHö+îBLîs{}FÏùEDBhP.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'*pXFr'}},{6,{'BáYéù'}}},last={1,{'üPIKpXWEáHöJ YÃM ûOIwı BLNÌ o.'}}},
deaf={unfit=1,jobs={{7,{'rä=ÿT'}}},child={6,{'ÀİCãBÆM îHĞœ DM FMùdDMB+ñ'}}},debt={fam=1,noDad=1,last={0,{'Ğ£N fùHúDMÃIÑ„@Fo~AB$180 [.'}}},
prison={stop=3,last={2,{'÷HşAXAAÅÁWFSM{a} æ& Ù]4112.'}}},heir={last={0,{'ÀÃEKUÙi&wõGY~Áêç@AÕHú ÁCJChîM{a}.'}}},
refugee={last={0,{'Ğ“JOùAUõFXÚP *w qİsH÷İs LòÌ Yp.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'÷ÃMB äDHĞ¨PIç@FLBpJÏ.'}}},
sailor={fam=2,jobs={{26,{'QG]*ûĞ§ı'}},{6,{'yáU]fÍOBûĞ§æı'}}},last={0,{'ûĞ§åı ÃMB*NàHöÉCqWáÕ.'}}},
outcast={fam=3,edu=3,who={'Ñ„'},jobs={{16,{'LÁÇ]VÁ]ËfwSPUEÈÿÉo'}},{11,{'yWZCfù&LÃFSFÈs'}}},last={0,{'÷ãAqfù]BDHØÿOCğÃMBEÎNÙ.'}}},
artist={fam=1,jobs={{5,{'ÀÃM{a}RÎBBWJù'},0,1},{5,{'èÃM{a} äBECWæ'},0,1}},last={1,{'üsSã pJ õ TrA[é$12.'}}},
exile={fam=2,edu=3,jobs={{13,{'SP]î=ÎUD'}},{15,{'yVFWêEJo'}}},last={0,{'ú*DQFXÚFXÚôXHöîMBAJOù.'}}},
farmer={fam=1,who={''},jobs={{8,{'*w^ôCÉCqs'}}},last={1,{'Ğ£N sHúDMÃILFWGABpËYéñ'}}},
}local b5={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function q.noDad(aH)return bB[aH]and bB[aH].noDad~=nil end
function q.compose(b,d,aH)local an,bZ,o=aH=='plain',aH=='soldier',bB[aH]or{}
if o.fam then b.familyTier=o.fam end
if o.only then b.edu=o.only elseif o.edu or b.familyTier==3 then b.edu=r(o.edu or 2,b.edu or 1)end
q.before,b.vet,b.noDad={},nil,nil
local P=q.before
local bU=p.Cities()[b.home]local aG=bU.country
local M=b.birthY
local db=M*13+(b.day or 1)*31+(b.m or 7)*7+b.stats[1]*3+b.stats[4]+(a.hr or 1)%997
local i=0
local function C(j)i=i+1;return W(db+i*17,940+i%37,j)end
local function L(h,be,ba)P[#P+1]={h,c(be,ba)}end
local Q=bn(b,'','Ğ°')local function U(V,x)return bn(b,V,x)end
local ci=b.familyTier or 2
local bx=ci==1 and({{''},{'zêBJæ'},{'Á'}})[C(3)]or ci==2 and({{''},{'ù'},{''},{'áOç'}})[C(4)]or({{''},{'ËÍùAáY'},{''}})[C(3)]
bx=o.who or bx
L(M,'Ğ Ğ¾Ğ´Ğ¸Ğ»'..U('ÑÑ','Ğ°ÑÑŒ')..' Ğ² Ğ³. '..p.title(bU)..', Ğ² ÑĞµĞ¼ÑŒĞµ '..G(bx)..'.','Born in '..p.title(bU)..', the child of '..tostring(bx[2])..'.')local aV,aQ,av,aX=o.orphan~=nil,false,nil,nil
local a0=0
local function bt(w)local n=G(w);if a.ru then n=n:gsub('{a}',Q):gsub('{Ğ¸Ğ¼}',U('Ğ¸Ğ¼','ĞµĞ¹'))end;return n end
if o.child then P[#P+1]={M+o.child[1],bt(o.child[2])}end
if aV then L(M+7,'Ğ Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹ Ğ½Ğµ ÑÑ‚Ğ°Ğ»Ğ¾. Ğ¡ ÑĞµÑÑ‚Ñ€Ğ¾Ğ¹ Ñ€Ğ°Ğ·Ğ²ĞµĞ»Ğ¸ Ğ¿Ğ¾ Ñ€Ğ°Ğ·Ğ½Ñ‹Ğ¼ Ğ¿Ñ€Ğ¸ÑÑ‚Ğ°Ğ¼.','The parents were gone. The sister was sent to another orphanage.')end
local aT={}for I,g in ipairs(q.world())do if az(g,aG)and g.e>=M and g.y<a.year then aT[#aT+1]=g end end
local function c3(g)return g.k=='war'and g.b~=nil and g.w~=aG end
local cr=false
local function cq(h)if cr then return end
cr=true
if(b.edu or 1)>=2 then L(H(h,M+16),'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..Q..' ÑˆĞºĞ¾Ğ»Ñƒ.','Finished school.')else L(H(h,M+12),'Ğ¨ĞºĞ¾Ğ»Ñƒ Ğ¿Ñ€Ğ¸Ñˆ'..'Ğ»Ğ¾ÑÑŒ Ğ±Ñ€Ğ¾ÑĞ¸Ñ‚ÑŒ: Ğ½Ğ°Ğ´Ğ¾ Ğ±Ñ‹Ğ»Ğ¾ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ñ‚ÑŒ.','Had to leave school and work.')end
end
local function di(g,aq)aQ=true
local n,x=r(g.y,M+18),g.e
av,aX=n,x
local aB=C(5)if b.sex==2 and aB<=2 then aB=3 end
local aw=({{' '},{''},{''},{'BáY BÒZJ'},{''}})[aB]
if b.sex==2 and aB==3 then aw={'sÉG'}end
if(b.edu or 1)>=3 and not o.edu and n<=M+22 and C(100)<=70 then
b.edu=2
L(n,'Ğ£Ñ‡Ğ¸Ğ»'..U('ÑÑ','Ğ°ÑÑŒ')..' Ğ² ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ğ¾Ğ¹Ğ½Ğ° Ğ½Ğµ Ğ´Ğ°Ğ»Ğ° Ğ·Ğ°ĞºĞ¾Ğ½Ñ‡Ğ¸Ñ‚ÑŒ: Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..G(aw)..'.','Was at college, but the war cut it short: the front, '..tostring(aw[2])..'.')
else L(n,'Ğ’Ğ¾Ğ¹Ğ½Ğ°: '..au(g.a)..(g.b and' Ğ¸ '..au(g.b)or'')..'. Ğ£Ñˆ'..U('Ñ‘Ğ»','Ğ»Ğ°')..' Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..G(aw)..'.','War: '..au(g.a)..(g.b and' and '..au(g.b)or'')..'. Went to the front, '..tostring(aw[2])..'.')end
local bh=r(1,x-n+1)N.gainCraft(b,24,H(46,16+bh*6+(aB==2 and 8 or 0)))
if aB==3 then N.gainCraft(b,12,14)elseif aB==4 then N.gainCraft(b,6,12);N.gainCraft(b,19,12)elseif aB==5 then N.gainCraft(b,17,14)end
b.stats[2]=H(10,b.stats[2]+1)local am=bZ and 60 or C(100)if am<=28 then
L(H(x,n+1),'Ğ Ğ°Ğ½ĞµĞ½Ğ¸Ğµ. Ğ§ĞµÑ‚Ñ‹Ñ€Ğµ Ğ¼ĞµÑÑÑ†Ğ° Ğ² Ğ³Ğ¾ÑĞ¿Ğ¸Ñ‚Ğ°Ğ»Ğµ, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ ÑĞ½Ğ¾Ğ²Ğ° ÑÑ‚Ñ€Ğ¾Ğ¹.','Wounded. Four months in hospital, then back to the ranks.');if an then b.health=84 end
elseif am<=38 and an then
L(H(x,n+1),'ĞšĞ¾Ğ½Ñ‚ÑƒĞ·Ğ¸Ñ Ğ¿Ğ¾Ğ´ Ğ¾Ğ±ÑÑ‚Ñ€ĞµĞ»Ğ¾Ğ¼. Ğ¡ Ñ‚ĞµÑ… Ğ¿Ğ¾Ñ€ Ğ¿Ğ»Ğ¾Ñ…Ğ¾ ÑĞ¿Ğ¸Ñ‚'..U('ÑÑ','ÑÑ')..'.','Shell shock under fire. Sleep has been poor since.');b.traits.shell=true;b.stress=26
elseif am<=44 and an then
L(H(x,n+1),'ĞÑĞºĞ¾Ğ»Ğ¾Ğº Ğ² ĞºĞ¾Ğ»ĞµĞ½Ğµ. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¾Ğ²Ğ°Ğ»Ğ¸, Ñ…Ñ€Ğ¾Ğ¼Ğ¾Ñ‚Ğ° Ğ¾ÑÑ‚Ğ°Ğ»Ğ°ÑÑŒ.','A splinter in the knee. Discharged with a limp.');b.traits.lame=true
end
local cx=not c3(g)local aZ=C(100)<=24+(aB==2 and 14 or 0)b.vet={y=x,w=cx and 1 or 0,m=aZ and 1 or 0}if cx then L(x,'ĞŸĞ¾Ğ±ĞµĞ´Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..U('ÑÑ','Ğ°ÑÑŒ')..(aZ and' Ñ Ğ¼ĞµĞ´Ğ°Ğ»ÑŒÑ: Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²Ğ°ÑÑ‚ÑÑ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼Ğ¸.'or' Ğ´Ğ¾Ğ¼Ğ¾Ğ¹: Ğ²ĞµÑ‚ĞµÑ€Ğ°Ğ½Ğ¾Ğ² Ğ·Ğ´ĞµÑÑŒ ÑƒĞ²Ğ°Ğ¶Ğ°ÑÑ‚.'),'Victory. Came home'..(aZ and' with a medal: people greet you first.'or': veterans are respected here.'))
else L(x,'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾Ğ¸Ğ³Ñ€Ğ°Ğ½Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..U('ÑÑ','Ğ°ÑÑŒ')..' Ñ‚Ğ¸Ñ…Ğ¾: Ğ¾ Ñ„Ñ€Ğ¾Ğ½Ñ‚Ğµ Ğ·Ğ´ĞµÑÑŒ Ğ½Ğµ ÑĞ¿Ñ€Ğ°ÑˆĞ¸Ğ²Ğ°ÑÑ‚. ĞĞ¾ ÑÑ‚Ñ€ĞµĞ»ÑÑ‚ÑŒ Ğ¸ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ñ‚ÑŒ Ğ½Ğ°ÑƒÑ‡'..U('Ğ¸Ğ»ÑÑ','Ğ¸Ğ»Ğ°ÑÑŒ')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for I,g in ipairs(aT)do
local aq=g.y-M
local ca=g.e-M
if g.k=='war'then
local aL=b.familyTier==3
if ca<16 then
local f=C(100)if aL and(f>40 or not an)then L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ¾ÑĞ»ÑŒ Ğ·Ğ°ĞºĞ¾Ğ»Ğ¾Ñ‚Ğ¸Ğ»Ğ¸ Ğ´Ğ¾ÑĞºĞ°Ğ¼Ğ¸ Ğ¸ Ğ³Ğ¾Ğ´ Ğ¶Ğ¸Ğ»Ğ¸ Ğ½Ğ° Ğ´Ğ°Ñ‡Ğµ.','War. The piano was boarded up and the family spent a year in the country.')
elseif an and f<=12 and not aV then
aV=true;L(r(M,g.y),'Ğ’ Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ğ¾Ğ³Ğ¸Ğ±Ğ»Ğ¸ Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»Ğ¸. Ğ”Ğ°Ğ»ÑŒÑˆĞµ Ğ´ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼.','Both parents were killed in the war. Then came the orphanage.')elseif an and f<=40 then L(r(M,g.y),'ĞÑ‚ĞµÑ† ÑƒÑˆÑ‘Ğ» Ğ½Ğ° Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¸ Ğ½Ğµ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ. ĞœĞ°Ñ‚ÑŒ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»Ğ° Ğ² Ğ´Ğ²Ğµ ÑĞ¼ĞµĞ½Ñ‹.','Father went to war and never returned. Mother worked two shifts.');b.noDad=true;b.familyTier=r(1,b.familyTier-1)
elseif f<=70 then L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ­Ğ²Ğ°ĞºÑƒĞ°Ñ†Ğ¸Ñ, Ñ‡ÑƒĞ¶Ğ¾Ğ¹ Ğ´Ğ²Ğ¾Ñ€, Ñ…Ğ»ĞµĞ± Ğ¿Ğ¾ ĞºĞ°Ñ€Ñ‚Ğ¾Ñ‡ĞºĞ°Ğ¼.','War. Evacuation, a strange yard, bread on coupons.');b.stats[2]=H(10,b.stats[2]+1)else L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾ÑˆĞ»Ğ° ÑÑ‚Ğ¾Ñ€Ğ¾Ğ½Ğ¾Ğ¹, Ğ½Ğ¾ Ğ¸Ğ³Ñ€ÑƒÑˆĞºĞ¸ Ğ±Ñ‹Ğ»Ğ¸ Ğ¸Ğ· Ğ³Ğ¸Ğ»ÑŒĞ·.','The war passed at a distance, but the toys were shell cases.')end
elseif not aQ and ca>=18 and aq<=42 and b.age>g.e-M-1 then
cq(g.y)local f=bZ and(g.e>=a.year-3 and 1 or 75)or C(100)if o.unfit then L(r(g.y,M+18),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¸Ñ Ğ¿Ğ¾ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°, Ğ²Ğ·Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ° Ğ¸ Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ²Ğ·ÑĞ»Ğ°.','War. The medical board looked, sighed and did not send you to the front.')
elseif f<=(b.sex==2 and 38 or 62)then di(g,aq)elseif aL and f<=88 then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ğ²Ğµ'..U('Ğ»','Ğ»Ğ°')..' Ğ² Ğ¾Ñ‚Ğ´ĞµĞ»Ğµ ÑĞ½Ğ°Ğ±Ğ¶ĞµĞ½Ğ¸Ñ: Ğ±ÑƒĞ¼Ğ°Ğ³Ğ¸, Ğ¿ĞµÑ‡Ğ°Ñ‚Ğ¸ Ğ¸ Ñ‡ÑƒĞ¶Ğ¸Ğµ ÑĞ°Ğ¿Ğ¾Ğ³Ğ¸.','Spent the war in the supply office: papers, stamps and other people\'s boots.');N.gainCraft(b,11,14)
elseif aL then L(r(g.y,M+18),'ĞĞ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ¿Ğ¾Ğ¿Ğ°Ğ»'..Q..': ÑĞµĞ¼ĞµĞ¹Ğ½Ñ‹Ğ¹ Ğ²Ñ€Ğ°Ñ‡ Ğ½Ğ°ÑˆÑ‘Ğ» Ğ¿Ğ»Ğ¾ÑĞºĞ¾ÑÑ‚Ğ¾Ğ¿Ğ¸Ğµ ÑÑ€Ğ°Ğ·Ñƒ Ñ‚Ñ€Ñ‘Ñ… ÑÑ‚ĞµĞ¿ĞµĞ½ĞµĞ¹.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif f<=88 and o.jobs then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ñ‹ Ğ¿Ñ€Ğ¸Ğ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ, Ğ»ÑĞ´ĞµĞ¹ ÑƒĞ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ.','War. More work and fewer people to do it.')
elseif f<=88 then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..Q..' Ğ½Ğ° Ğ·Ğ°Ğ²Ğ¾Ğ´Ğµ: Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ñ‡Ğ°ÑĞ¾Ğ² Ñƒ ÑÑ‚Ğ°Ğ½ĞºĞ°.','Spent the war in a factory: twelve hours a day at the machine.');N.gainCraft(b,3,16);b.stress=18
else L(r(g.y,M+18),'ĞÑ‚ Ğ¿Ñ€Ğ¸Ğ·Ñ‹Ğ²Ğ° ÑĞºÑ€Ñ‹Ğ»'..U('ÑÑ','Ğ°ÑÑŒ')..' Ñƒ Ğ»ĞµÑĞ¾Ñ€ÑƒĞ±Ğ¾Ğ². ĞĞ± ÑÑ‚Ğ¾Ğ¼ Ğ½Ğµ Ñ€Ğ°ÑÑĞºĞ°Ğ·Ñ‹Ğ²Ğ°ĞµÑ‚.','Hid from the draft with lumberjacks. Does not talk about it.');N.gainCraft(b,4,14)end
elseif not aQ and aq>17 then L(g.y,'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ”ĞµĞ¶ÑƒÑ€ÑÑ‚Ğ²Ğ° Ğ½Ğ° ĞºÑ€Ñ‹ÑˆĞ°Ñ…, Ğ¿Ğ¸ÑÑŒĞ¼Ğ° Ğ¸ Ğ¾Ñ‡ĞµÑ€ĞµĞ´Ğ¸.','War. Night watches on the roofs, letters and queues.')elseif not aQ and aL then L(r(g.y,M+14),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ£Ñ€Ğ¾ĞºĞ¸ Ğ¿ĞµÑ€ĞµĞ½ĞµÑĞ»Ğ¸ Ğ² Ğ¿Ğ¾Ğ´Ğ²Ğ°Ğ», Ğ´Ğ¸ĞºÑ‚Ğ°Ğ½Ñ‚Ñ‹ Ğ¿Ğ¸ÑĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ğ´ ÑĞ¸Ñ€ĞµĞ½Ñƒ.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not aQ then L(r(g.y,M+14),'Ğ’Ğ¾ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´, Ğ½Ğ¾Ñ€Ğ¼Ğ° Ğ²Ğ·Ñ€Ğ¾ÑĞ»Ğ¾Ğ³Ğ¾ Ğ¸ Ğ¿Ğ°Ñ‘Ğº Ğ¿Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ĞºĞ°.','A war plant: an adult quota and a teenager\'s ration.');N.gainCraft(b,3,8)end
elseif g.k=='flu'then
local f=C(100)if aq<=15 and an and f<=26 and not aV then aV=true;L(r(M+1,g.y),G(ap[g.nm])..' ÑƒĞ½ĞµÑĞ»Ğ° Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹. Ğ”ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼, ĞºĞ¾Ğ¹ĞºĞ° Ñƒ Ğ¾ĞºĞ½Ğ°.',G(ap[g.nm])..' took both parents. An orphanage, a bed by the window.')
elseif f<=50 and an and f>42 then L(r(M+1,g.y),G(ap[g.nm])..': Ğ±Ğ¾Ğ»ĞµĞ»'..Q..' Ñ‚ÑĞ¶ĞµĞ»Ğ¾, Ğ»Ñ‘Ğ³ĞºĞ¸Ğµ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ ÑĞ»Ğ°Ğ±Ñ‹Ğ¼Ğ¸.',G(ap[g.nm])..': a hard illness that left weak lungs.');b.traits.lungs=true
elseif f<=75 and aq>17 then L(r(M+1,g.y),G(ap[g.nm])..'. ĞŸĞ¾Ğ²ÑĞ·ĞºĞ¸, Ğ¿ÑƒÑÑ‚Ñ‹Ğµ ÑƒĞ»Ğ¸Ñ†Ñ‹, Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ° Ñ‡ĞµÑ€ĞµĞ· Ğ´ĞµĞ½ÑŒ.',G(ap[g.nm])..'. Masks, empty streets, work every other day.')
elseif f<=75 then L(r(M+1,g.y),G(ap[g.nm])..'. ĞŸĞ¾Ğ»Ğ³Ğ¾Ğ´Ğ° Ğ±ĞµĞ· ÑˆĞºĞ¾Ğ»Ñ‹ Ğ¸ Ğ³Ğ¾ÑÑ‚ĞµĞ¹.',G(ap[g.nm])..'. Half a year without school or visitors.')elseif aq>=16 then L(g.y,G(ap[g.nm])..': Ğ¿Ğ¾Ğ¼Ğ¾Ğ³Ğ°Ğ»'..Q..' Ğ² Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğµ, Ğ½Ğ¾ÑĞ¸Ğ»'..Q..' Ğ²Ñ‘Ğ´Ñ€Ğ° Ğ¸ Ğ¿Ğ¸ÑÑŒĞ¼Ğ°.',G(ap[g.nm])..': helped in the hospital, carrying buckets and letters.');N.gainCraft(b,12,10)end
elseif g.k=='slump'then
if aq<=16 and an and C(100)<=55 then L(r(M+1,g.y),'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ: Ğ¾Ñ‚ĞµÑ† Ğ¿Ğ¾Ñ‚ĞµÑ€ÑĞ» Ğ¼ĞµÑÑ‚Ğ¾, Ğ¼ĞµĞ±ĞµĞ»ÑŒ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»Ğ¸.','The crisis: father lost his job and the furniture was sold.');b.familyTier=r(1,b.familyTier-1)elseif aq>16 and a0>=1 then a0=a0+1;if a0==2 then L(g.y,'ĞĞ¿ÑÑ‚ÑŒ ĞºÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ¡Ğ±ĞµÑ€ĞµĞ¶ĞµĞ½Ğ¸Ñ ÑĞ³Ğ¾Ñ€ĞµĞ»Ğ¸ Ğ·Ğ° Ğ¼ĞµÑÑÑ†, Ñ€ÑƒĞºĞ¸ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aq>16 and b.familyTier==3 then a0=1;L(g.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. ĞÑ‚ĞµÑ† Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ» '..(g.y<1920 and'Ğ²Ñ‚Ğ¾Ñ€Ğ¾Ğ¹ ÑĞºĞ¸Ğ¿Ğ°Ğ¶'or'Ğ²Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñƒ')..' Ğ¸ Ğ½ĞµĞ´ĞµĞ»Ñ Ğ½Ğ¸ Ñ ĞºĞµĞ¼ Ğ½Ğµ Ñ€Ğ°Ğ·Ğ³Ğ¾Ğ²Ğ°Ñ€Ğ¸Ğ²Ğ°Ğ».','The crisis. Father sold the second '..(g.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aq>16 then a0=1;L(g.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ‘Ñ€Ğ°Ğ»'..U('ÑÑ','Ğ°ÑÑŒ')..' Ğ·Ğ° Ğ»ÑĞ±ÑƒÑ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ: Ñ€Ğ°Ğ·Ğ³Ñ€ÑƒĞ·ĞºĞ°, Ğ³Ğ°Ğ·ĞµÑ‚Ñ‹, Ğ´Ğ²Ğ¾Ñ€.','The crisis. Took any work: unloading, newspapers, yards.');N.gainCraft(b,10,8)end
elseif g.k=='hunger'and C(100)<=70 then
if b.familyTier==3 then L(r(M+1,g.y),'ĞĞµÑƒÑ€Ğ¾Ğ¶Ğ°Ğ¹. Ğš Ğ¾Ğ±ĞµĞ´Ñƒ Ğ¿Ğ¾Ğ´Ğ°Ğ²Ğ°Ğ»Ğ¸ ÑĞµÑ€Ñ‹Ğ¹ Ñ…Ğ»ĞµĞ± Ğ¸ Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ²Ğ¸Ğ´, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°Ğº Ğ¼Ğ¾Ğ´Ğ½Ğ¾.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif b.familyTier==2 then L(r(M+1,g.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ¥Ğ»ĞµĞ± Ñ€ĞµĞ·Ğ°Ğ»Ğ¸ Ğ½Ğ¸Ñ‚ĞºĞ¾Ğ¹, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ½Ğµ Ğ±Ñ‹Ğ»Ğ¾ ĞºÑ€Ğ¾ÑˆĞµĞº.','A hungry year. Bread was cut with a thread to save the crumbs.')else L(r(M+1,g.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ’Ğ°Ñ€Ğ¸Ğ»Ğ¸ Ğ»ĞµĞ±ĞµĞ´Ñƒ Ğ¸ Ğ±ĞµÑ€ĞµĞ³Ğ»Ğ¸ ÑĞ¾Ğ»ÑŒ.','A hungry year. Goosefoot soup, and salt was precious.')end
if aq<=14 and b.familyTier<3 then b.stats[1]=r(2,b.stats[1]-1);b.stats[2]=H(10,b.stats[2]+1)end
end
end
if M+16<a.year then cq(M+16)end
if bZ and not aQ then
av,aX=a.year-2,a.year-1
L(a.year-2,'ĞŸĞ¾Ğ³Ñ€Ğ°Ğ½Ğ¸Ñ‡Ğ½Ğ°Ñ Ğ²Ğ¾Ğ¹Ğ½Ğ°. Ğ’ Ğ³Ğ°Ğ·ĞµÑ‚Ğ°Ñ… Ğ¾ Ğ½ĞµĞ¹ Ñ‚Ñ€Ğ¸ ÑÑ‚Ñ€Ğ¾ĞºĞ¸, Ğ²Ğ°Ğ¼ Ñ…Ğ²Ğ°Ñ‚Ğ¸Ğ»Ğ¾ Ğ½Ğ° Ğ²ÑÑ Ğ¶Ğ¸Ğ·Ğ½ÑŒ.','A border war. Three lines in the papers, enough for a lifetime.');N.gainCraft(b,24,24)
elseif b.age>=20 and not aQ and not o.unfit and not aV and b.sex~=2 and C(100)<=45 then L(M+19,'ĞÑ‚ÑĞ»ÑƒĞ¶Ğ¸Ğ» ÑÑ€Ğ¾Ñ‡Ğ½ÑƒÑ: ĞºĞ°Ñ€Ğ°ÑƒĞ»Ñ‹, ĞºĞ°Ñ€Ñ‚Ğ¾ÑˆĞºĞ°, ÑÑ‚Ñ€ĞµĞ»ÑŒĞ±Ñ‹.','Served his term: guard duty, potatoes, target practice.');N.gainCraft(b,24,10)end
local aY=M+((b.edu or 1)>=4 and 22 or 19)
if av and av<=aY and aX>=M+17 then aY=H(a.year-1,r(aY,aX+2))end
if(b.edu or 1)>=4 then L(aY,'Ğ”Ğ¸Ğ¿Ğ»Ğ¾Ğ¼ ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚Ğ°.','A university degree.')elseif b.edu==3 then L(aY,'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..Q..' ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶.','Finished college.')end
if aV then
b.noKin,b.familyTier=true,1
b.edu=H(b.edu or 1,2)b.stats[2]=H(10,b.stats[2]+1)if C(100)<=45 then L(M+15,'Ğ£Ğ»Ğ¸Ñ‡Ğ½Ğ°Ñ ĞºĞ¾Ğ¼Ğ¿Ğ°Ğ½Ğ¸Ñ: Ğ½Ğ°ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ²Ğ°Ñ‚ÑŒ Ñ‡ÑƒĞ¶Ğ¸Ğµ Ğ·Ğ°Ğ¼ĞºĞ¸ Ğ¸ Ğ´ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ÑĞ·Ñ‹Ğº Ğ·Ğ° Ğ·ÑƒĞ±Ğ°Ğ¼Ğ¸.','A street gang taught how to open locks and keep quiet.');N.gainCraft(b,24,6);N.gainCraft(b,3,6)end
b.cash=12+C(14)if b.housing=='relatives'then b.housing,b.homeCid='none',0 end
elseif an and b.familyTier==1 and b.cash>24 then b.cash=14+C(10)end
local h=b.edu>=3 and aY+1 or M+16
local ag,bp={},a.year-(o.stop or 0)for I,f in ipairs(o.jobs or{})do ag[#ag+1]=f end
if not o.jobs then for I,f in ipairs(cF)do if not(b.familyTier==3 and b5[f[1]])and(b.edu or 1)>=f[3]and(f[4]or 0)<=a.year-4 and not(f[5]==1 and b.sex==2 and M<1935)then ag[#ag+1]=f end end end
if b.edu>=3 and not o.jobs then for ck=#ag,1,-1 do if ag[ck][3]<2 and C(3)~=1 then table.remove(ag,ck)end end end
local cW=h
while h<bp-1 and#ag>0 and#P<15 do
if av and h>=av and h<=aX then h=aX+1;if h>=bp-1 then break end end
local bu=o.jobs and 1 or C(#ag);for I=1,6 do if not o.jobs and(ag[bu][4]or 0)>h then bu=bu%#ag+1 end end
local f=table.remove(ag,bu);if not o.jobs and(f[4]or 0)>h then break end
local j=H(bp-h,(h==cW and 1 or 2)+C(b.edu>=3 and 11 or 8))if o.jobs and#ag==0 then j=bp-h end
local cb=av and h<av and h+j>av
if cb then j=av-h;if o.jobs and#ag==0 then ag[1]=f end end
local Y=_(Z(j*4+C(7)-r(0,a.year-h-j)*0.5),4,62)N.gainCraft(b,f[1],Y)
local ar=not o.jobs and not cb and h+j<a.year-1
local S=ar and({{'ØsOCpÜÏ.'},{'Ğ¥ÚJã@ß.'},{'ĞĞ°Ğ´Ğ¾ĞµĞ»Ğ¾, ÑƒÑˆ'..U('Ñ‘Ğ»','Ğ»Ğ°')..'.','Grew tired of it and left.'},{'÷.'},b5[f[1]]and{'Ğ˜DzeKJOKE L.'}or{'öLYÖsEBÛ È.'}})[C(5)]or nil
local bh=j==1 and c('')or a.years(j)if o.jobs and f[4]then P[#P+1]={h,bt(f[2])..', '..bh..'.'}else L(h,'Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..Q..' '..bt(f[2])..', '..bh..'.'..(S and' '..G(S)or''),'Worked '..tostring(f[2][2])..', '..bh..'.'..(S and' '..tostring(S[2])or''))end
b.lastCraft=not ar and f[1]or b.lastCraft
h=h+j+(C(3)==1 and 1 or 0)end
b.weeksExp=r(b.weeksExp or 0,H(10,r(0,b.age-18)))if o.last then P[#P+1]={r(M+17,a.year-o.last[1]),bt(o.last[2])}end
if b.startCid~=b.home and aH~='refugee'and aH~='exile'then L(a.year,'ĞŸĞµÑ€ĞµĞµĞ·Ğ´ Ğ² Ğ³. '..p.title(p.Cities()[d])..'.','Moved to '..p.title(p.Cities()[d])..'.')end
local bG={};for J,g in ipairs(P)do bG[g]=J end
table.sort(P,function(m,z)if m[1]==z[1]then return bG[m]<bG[z]end;return m[1]<z[1]end)for J=2,#P do if P[J][1]==M and P[J][2]:find(c('Ğ '),1,true)then table.insert(P,1,table.remove(P,J))end end
q.add(c('øMEÒDŞPU^O&')..p.title(p.Cities()[d])..'.',true)end
function q.hero(b)local w=b and b.vet;return w and w.w==1 and(w.m==1 and 14 or 8)or 0 end
function q.vetText(b)local w=b and b.vet
if not w then return nil end
return w.w==1 and(w.m==1 and c('Ğ“GRÇFsM')or c('öVJFLsSP'))or c('öVJÚÆJURÇ')end
function q.add(bw,al)q.life[#q.life+1]={B(),a.year,bw,al and 1 or nil}
if#q.life>60 then for J=2,#q.life do if not q.life[J][4]then table.remove(q.life,J);return end end;table.remove(q.life,2)end
a.dirty=true
end
function q.standing(dq)local b=a.person
local b4,e,o,bC=a.EduLaw,a.Politics,a.Biz,a.Jobs
if b4 and(b4.prisonDays or 0)>0 then return c('Ğ—õÁ')end
if e and e.mayorCid>0 then return c('ĞœÑ . ')..p.title(p.Cities()[e.mayorCid])end
local al,j,cf
for I,x in ipairs(o and o.firms or{})do if x.illegal then cf=true else j=(j or 0)+1;if not al or x.fmt*10+(x.level or 1)>al.fmt*10+(al.level or 1)then al=x end end end
if al then
local dl=al.fmt==9 and c('Ğ¥ÚOòá')or al.fmt>=5 and((al.level or 1)>=3 and c('Ğ—')or c('öËÍù Ñ„iæ'))or al.fmt>=3 and c('Ğ¥ÚáDNW')or c('ÀsëOQP')
return dl..(j>1 and c('FÍ&')..j or'')end
if cf then return c('Ğ¢+w^Íù')end
if bC and bC.current then return bC.current.posTitle or b.jobTitle or''end
if b.traits and b.traits.record and q.freed then return c('Ğ‘ õÁ')end
return q.vetText(b)or bD.originTitle()end
local function dd()local b=a.person
local bQ,Y=0,0
for I,x in ipairs(a.Biz and a.Biz.firms or{})do if not x.illegal then bQ=bQ+1;Y=r(Y,not a.Biz.retail(x)and(x.level or 1)or 0)end end
local aM=a.Family
local cl=0
for t,w in pairs(b.crafts or{})do if w>=75 then cl=t end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=bQ,l=Y,h=#b6.allProps(),e=b.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aM and aM.p and aM.p.st or 0,k=aM and#aM.kids or 0,n=aM and#aM.kin or 0,r=b.cash>=2000 and 1 or 0,w=cl,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function dk(b)local n,u=dd(),q.seen
local a3=a.Family
if u.m then
if n.m~=u.m then
if n.m>0 then q.add(c('Ğ˜'..bn(b,'','Ğ°')..' Ñ . ')..p.title(p.Cities()[n.m])..'.',true);E.push('fate_mayor',{c=n.m})else q.add(c('Ğ‘[ChÑ H')..p.title(p.Cities()[u.m])..'.',true)end
end
if n.f>u.f and not u.f1 then n.f1=1;q.add(c('÷wÁ Í&DM')..(a.ru and bn(b,'','Ğ°')or'')..c(' sëOQPô.'),true);E.push('fate_firm',{c=p.S(a.hero)})elseif n.f>u.f then q.add(c('Ğ•ÿÁ XÔÍFà&')..n.f..'.')end
if n.f==0 and u.f>0 then q.add(c('Àİs+CÍEpÜZ.'),true)end
if n.l>=3 and(u.l or 0)<3 and not u.l3 then n.l3=1;q.add(c('ØXRGqEÁ ù=.'),true);E.push('fate_plant',{c=p.S(a.hero)})end
if n.h>u.h then q.add(n.h==1 and c('üeEwÁ @Á.')or c('øsÒDBDME[&')..n.h..'.',n.h==1)end
if n.e>u.e then q.add(n.e==4 and c('À[e ]OòSV.')or n.e==3 and c('úWe Ws.')or c('À[e WÇ^QÉQ.'),true)end
if n.j>u.j then q.add(c('Ài=ã Bõá&')..(a.Prison.kind=='death'and c('NY~T')or a.Code.span(a.EduLaw.prisonDays))..'.',true)elseif n.j<u.j then q.freed=B();q.add(c('÷UA*wXñ'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then E.push('fate_free',{c=p.S(a.hero)})end end
if n.s>u.s and a3.p then q.add(n.s==3 and c('÷: ')..a3.p.n..'.'or n.s==2 and c('Ğ–ÁCÉ&')..a3.p.n..'.'or c('Ğ : ')..a3.p.n..'.',n.s==3)elseif n.s<u.s then q.add(c('ödUAXÚP=éÕñ'),true)end
if n.k>u.k then q.add(c('Ğ X@íÅÁU&')..a3.kids[n.k].n..'.',true)end
if n.n<u.n then q.add(c('øCDMEÏWEP=T.'),true)end
if n.r>u.r and not u.r1 then n.r1=1;q.add(c('ÀN×C$2000 *zT.'),true);E.push('fate_rich',{c=p.S(a.hero)})end
if n.w>0 and u.w==0 then q.add(c('ĞœDN wàEÍ&')..N.craftName(n.w)..'.',true)end
if n.v>u.v and not u.v1 then n.v1=1;q.add(c('öT~[UD&')..(a.Jobs.current.posTitle or'')..'.',true)end
if n.u>u.u then q.add(c('À=OCyO&')..a.Under.rankTitle()..'.',true)end
end
for I,i in ipairs({'f1','l3','r1','v1'})do n[i]=n[i]or u[i]end
q.seen=n
end
E.add({fate_mayor={t={'üõBKjÓ'},x={'öRz@Bõ JG]qWHúÚOàEhfÜoVHĞ—QErTVAïCNsFA*D[Cêû÷GUıFL +^ÿÁ XYFZCû÷GUıH÷ àEYÁ?'},
o={{{'úBj W'},{mood=8,energy=-12,fame=8},{'üRNRdMBTõ rEO.'}},{{'öÊ YMOW'},{craft={16,5},stress=5},{'öCpò@FÄrO LÕHúYW×Bî=.'}},{{'ú '},{mood=16,stress=-10,cash=-5},{'ÀGêLMAyLÅKsÿàEÑJ.'}}}},
fate_firm={t={'÷wRÎT'},x={'ĞœM pW@RÎåHøA+RAÑ„@FÛ FBKÑZE+UEDJU&ğIÁFÄîSíAÑZ^òõFoñ'},
o={{{'ÀN×^eIJfÊÒ'},{craft={9,5},energy=-14,mood=8},{'ÀN×^LåQPILÆ@ ÓrqÙW^åõÜFÄëİIÊuİs.'}},{{'óÊÎIoM'},{cash=-6,fame=8,mood=10},{'÷ÑŠPBÁFå@BMHøEğIoqYõ.'}},{{'úçìğõ ÒVr'},{mood=12,stress=-6},{'ú*KL DHĞ˜UAdq+^=VVÎ.'}}}},
fate_plant={t={'Ğ¢ '},x={'Ğ¢ğIj ÆVíEoôråHèCOáõKæFÓdpÜoõKÑ„ãZæHşPàù~ÆS&ÍCZ-OIB~Y.'},
o={{{'óDGìD[=õ t$40'},{cash=-40,fame=14,mood=8},{'÷ TMíFôéÅDJhYÆHĞ ÉJÚÈÍß.'}},{{'ÀXŞI]M=CJ=Et$25'},{cash=-25,fame=8,stress=-5},{'øsPõ OÄhM.'}},{{'öÏEfTQ'},{stress=6,fame=1},{'şPàù~ËHøApãCL@ITiQJF=[ÔL.'}}}},
fate_free={t={'Ğ—AjÙ'},x={'öjApÜÃIAUHö TáhJTF*ÏùCÈÇ^e&Z-ÄzVíqwOWF+KHøÄhfSHüAğ?'},
o={{{'øÊÉU'},{mood=10,stress=-12},{'ÀN×^fT  NÛ äHöZG^NÛ oHĞ¢V^M äõ.'}},{{'øBYW  TN'},{cash=10,stress=6,craft={24,3}},{'óÒBeH÷ÁFTMFëõKLZ.'}},{{'ÀGDEBBfV'},{mood=18,stress=-18,energy=-8},{'úTMİFÄN~AÑÄÅRGÏ.'}}}},
fate_rich={t={'ş '},x={'ödğÎSMBoHèCÙæCdMBZEyï J=JHşeBK*D[CB[QFÔT-ÄUYSPU.'},
o={{{'úìB[Q'},{stress=-6,mood=6},{'Ğœ[ÊTMİIz+F]WS.'}},{{'üDõFïFÙBt$45'},{cash=-45,mood=26,stress=-16},{'úÑ„ùKëRqAW-ÄoUHödhL@.'}},{{'óÒIëõrt$60'},{cash=-60,fame=18,mood=14},{'şVBYi=MBoH÷ WGU^BLô-ÄqwD.'}}}},
draft={t={'À=ÉT'},x={'öYHøAD[CÏD qQõ&SípARİôFVIBCrBerPHĞ—AU]Z-ÄïCLÁ.'},
o={{{'Ğ˜B*Ñ„GK(AÎù)'},function(b)if a.Army then return a.Army.start(b)end;return q.serve(b,60)end},{{'úåSít$80'},{cash=-80,stress=8,mood=-8},{'öJ YÁ Rq[ÛFYoO~WZG^hM .'}},
{{'øAweÇ^pX'},{craft={3,6},energy=-20,stress=10,cash=8},{'şYùÊä=éeIdZSCXÔBÄHüAÔVSFChQ.'}}}},
})function q.serve(b,aP)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c('ĞœÑAhëoõ.');return false end
local aF,bY,cg=a.Jobs and a.Jobs.current,b.cash,b.rentDebt
if aF then a.Jobs.quit();aF.shiftsDone,aF.owed,bY=0,0,b.cash end
local aj=a.noEvents;a.noEvents=true
local R=a.Week.newLedger(b)for I=1,aP do
b.satiety=r(b.satiety,60);b.energy=r(b.energy,60);b.illness=0;b.health=r(b.health,45)R.stopReason=nil;b.cash,b.rentDebt=r(b.cash,bY),cg
if a.Week.passNight(R,'dorm')=='dead'then break end
end
a.noEvents=aj
if not b.alive then return''end
N.gainCraft(b,24,18);b.cash=r(b.cash,bY)+45;b.rentDebt=cg
b.stress=_((b.stress or 0)+28,0,100)local P,f='',D(100)local aZ=D(100)<=25+N.craftLevel(b,24)/4
if f<=5 then b.alive=false;b.health=0;b.deathCause='violence';a.EduLaw.checkDeathBio();return c('ödhòÌÃ.')
elseif f<=30 then b.health=r(20,b.health-30);P=c('è+O&ÎùéİSMH')end
if aF and p.S(a.hero)==aF.cid then a.Jobs.current=aF;b.job,b.jobTitle=aF.roleId,aF.posTitle..' Â· '..(aF.employer or'');P=P..c('ĞœÉE*JfCJOÏH')end
b.vet={y=a.year,w=1,m=aZ and 1 or 0,live=1}q.add(c('Ğ¤. ')..P,true)return c('şAÎùAFáãBBÇFKWZG^OKyH')..P..(aZ and c('øAzBsMH')or'')..c('Ğ§]WSßRYFÅKÛR.')
end
function q.warStart(aj)local t=aj.co
local j=#p.Countries()aj.foe=j>1 and(t+D(j-1)-1)%j+1 or nil
aj.y0=a.year
end
function q.warEnd(aj)local bz=D(100)<=55+(aj.tilt or 0)local g={k='war',y=aj.y0 or a.year,e=a.year,a=aj.co,b=aj.foe,w=(bz or not aj.foe)and aj.co or aj.foe,why=1+(aj.y0 or 0)%#bF}
q.own[#q.own+1]=g
local b=a.person
if b and b.vet and b.vet.live then
b.vet.live=nil;b.vet.w=bz and 1 or 0
q.add(bz and c('ö*×JY:éjCoRDÅäõKTuG.')or c('ö*ÆJYHú +^çJõíh=ãS.'),true)
if bz and p.S(a.hero)then a.Politics.addFame(p.S(a.hero),b.vet.m==1 and 25 or 14)end
end
a.log(c('Ğœ'),q.eventText(g)..'.')end
local function cQ()local b=a.person
a.header(c('÷'),q.standing())a.tabs({c('Ğœ '),c('ş '),c('Ğ˜Di~J')})
local ax={}if a.filter==1 then for J=#q.life,1,-1 do local g=q.life[J];ax[#ax+1]={g[2],g[3],g[4]}end
elseif a.filter==2 then for I,g in ipairs(q.before)do ax[#ax+1]={g[1],g[2]}end
else
for I,bo in ipairs({q.world(),q.own})do for I,g in ipairs(bo)do ax[#ax+1]={de(g),q.eventText(g)..'.',az(g,p.C(a.hero))and g.k~='slump'and g.k~='flu'and 1 or nil}end end
table.sort(ax,function(m,z)return tostring(m[1])>tostring(z[1])end)end
if#ax==0 then a.wrap(a.filter==2 and c('ú ÑZ]GCçÜCáBhJOÃ.')or c('óêD.'),216,444,26)end
local bW=B()==0 and bD.pending
local m,z=a.pager(bW and 640 or 716,#ax,bW and 6 or 7)if bW then a.btn(8,700,464,64,c('şM&ğ×^e'),a.go('story'))end
for i=m,z do
local h,g=208+(i-m)*71,ax[i]local by=#tostring(g[1])>4
a.bold(16,h+2,tostring(g[1]),by and 96 or 56,by and 17 or 20)a.ink(by and 116 or 78,h+2,g[3]and 6 or 2,60)local s=by and 130 or 94
a.wrapAt(g[2],s,h,470-s,21,3)end
a.bottom(a.go('hero'))end
local function at()q.own,q.before,q.life,q.seen,q.ruin,q.freed={},{},{},{},nil,nil end
F.reg('past',{reset=at,city_mod=da,day_step=function(b)if b.alive then dk(b)end end,extra=function()return{w=q.own,b=q.before,l=q.life,s=q.seen,r=q.ruin,f=q.freed,v=a.person and a.person.vet}end,setExtra=function(s)at()
q.own,q.before,q.life,q.seen,q.ruin,q.freed=s.w or{},s.b or{},s.l or{},s.s or{},s.r,s.f
if a.person then a.person.vet=s.v end
if q.ruin and#p.Cities()>0 then ai.refresh()end
end,screens={life=cQ},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c=a.L
local p,bi,N,E,ad=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local D=E.dice
local function G(w)return c(w[1],w[2])end
local l={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=l
local function B()return a.elapsed or 0 end
function a.jailed()return(ad.prisonDays or 0)>0 end
local cy={{'quiet',{'÷ '},{'Nd-4éeFJ*=[Y'}},
{'work',{'èfÊyù'},{'$1  ,  +,  '}},{'books',{'Ğ‘'},{'JEBYêJDFNd-3ée'}},
{'gym',{'ş  '},{'@ABOCJßFj'}},{'gang',{'şNQíQÇ'},{' +,  -,  '}},
{'dig',{'Ğ“ZìLà'},{' Á,   :  +10%'}},}E.ext.resp=function(I,w)l.resp=_(l.resp+w,0,100);return c('Ğ£ ')..(w>0 and'+'or'')..w..'.'end
E.ext.guard=function(I,w)l.guard=_(l.guard+w,0,100);return c('ú ')..(w>0 and'+'or'')..w..'.'end
E.ext.days=function(I,w)if not a.jailed()then return end;ad.prisonDays=r(1,ad.prisonDays+w);return(w>0 and c('÷ +')or c('÷ '))..w..c(' .')end
local function bP(b,m,cX,cH)local K=D(100)<=30+b.stats[1]*4+N.craftLevel(b,24)/2
return E.fx(b,K and cX or cH,m)..(K and c(' ö .')or c(' ö .'))end
E.add({jail_first={jail=true,t={'ü'},x={'şòIpÜËIÙFÄYàÓHĞ¨ÉIWFŞI ËH÷ÙFqYWf]WÅFæoÖ*ÉErò&ûø=eæ^K*wHĞ˜BÉIÄTQ?ı'},
o={{{'Ğ›Irò'},{guard=4,health=-3,resp=2},{'øsPõRdMBwHúÚëX@ GÔyi.'}},{{'èTÊDiõ'},{resp=10,mood=6},{'÷MBEJHĞœÉEMBrY&AÆ[Oñ'}},{{'ûĞ•D&Lßı'},function(b,m)return bP(b,m,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'À'},x={'Ğ—ju İs+^TNdpJR  BfSFÄVHöÎID[ ZCfSHĞ›BpNÏ.'},
o={{{'öNÌI@'},function(b,m)return bP(b,m,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'úÊBZzõ L=Ì'},{satiety=-14,resp=6},{'úÚJDNßHøpAëÁq.'}},{{'óÊJÌ'},{guard=10,resp=-16},{'Ğ¥RNÌÏHè=ãdAD[]DBY[.'}}}},
jail_letter={jail=true,t={'À'},x={'üòKÜKBpe iwHóNuYWFCDGB×áJdNOËFQEDMUCùPWR&ÕAÕFİs pÁ ßFoq.'},
o={{{'ÀNSÊBfVS'},{stress=-14,mood=12},{'úÖdÃMBBJHÀEßRECà.'}},{{'Ğ§SÊî TN'},{resp=8,stress=-8},{'Ğ—AíğMBHĞ˜~ôRJB[İ=Oô.'}}}},
jail_shiv={jail=true,t={'ú'},x={'øõ ğòÌBõ TNHÀXR]QJ]QTHöRSCÁRğ×FAP=uqWÅ]Lô-ÄfiKyLZ.'},
o={{{'öŞI*'},{days=7,resp=22,guard=-14},{'üùNF[X BæZuoéeHĞ—QE*ğIëÜÙ.'}},{{'ûø Áı'},{guard=-4,resp=2,stress=8},{'øCLò@FÔBhÕTM.'}},{{'óTÊ*İs'},{guard=14,resp=-26,health=-8},{'öqğPByzõ TNH÷ ÕÁ AJñ'}}}},
jail_chess={jail=true,t={'À~qYMOW'},x={'øMOuõdÿVFq]JIyQHöCfTMÃ:RJIUFÆJIÈUHşİêïCJçY.'},
o={{{'Ğ˜JIÉU'},function(b,m)local K=D(12)<=b.stats[4];return E.fx(b,K and{guard=16,resp=8}or{guard=8,mood=4},m)..(K and c(' ĞœK*iùQ]XHúÚ[M ÌFLZ]LÆ@ Åo.')or c(' ödÆJBJwHúÚÑÄùO.'))end},{{'À'},{guard=10,mood=-4},{'úÚpV@HøEôrEëŞU.'}},{{'ú'},{resp=5},{'ö TNCXÈ@HşİêENADAç.'}}}},
jail_card={jail=true,t={'ü  '},x={'ü[XA×* æABLJ*ÁHøAWrFUBBNsIy.'},
o={{{'÷ÉIJ'},function(b,m)local K=D(2)==1;return E.fx(b,K and{resp=8,satiety=12}or{satiety=-8,stress=4},m)..(K and c(' öRJBWõ ÓrBÑŠPBÁ.')or c(' øİBÏHĞ¥jCBUæ.'))end},{{'÷ìz'},{resp=6,stress=-4},{'÷~KLW+C.'}}}},
jail_riot={jail=true,t={'Ğ‘'},x={'Ğ˜ D[=^VKÃæHüZ-ÄLÁ QJFZ-ÄfÜ ïõ òHúJ*fD@ARjÙ]BDGSß.'},
o={{{'Ğ£ÉBJ+UEJOT'},{guard=30,days=-10,resp=-8,health=-4},{'úÚLMR]zrNÛ ÅÁåHĞ‘áBLBYò.'}},{{'ØğVíBQ'},{stress=8},{'ü rEõ BT.'}},{{'Ğ‘Iğs'},{resp=28,guard=-30,days=14,health=-10},{'ödÆNMÃIUHú +^KJTÊ[ñ'}}}},
jail_teach={jail=true,t={'Ğ“'},x={'÷Ùiuqİs+^WBMíÁLZ&ÚhÖSQH÷juÖôrSMBzFBÚLÕÅoVFÄJÏ.'},
o={{{'Ğ£ìàEEJ'},{craft={13,6},resp=10,mood=10},{'ÀN×]ÚÆÁ w^ë=ãH÷TM&û÷ËÔYÃUı.'}},{{'Ğ§SÊôrÒ'},{resp=5,stress=-6},{'ödSMBÉUHşCåÇCÉ.'}}}},
jail_deal={jail=true,t={'À'},x={'Ğ§P=éj]MÄëÁ *ÓOFfRdàEhYVHûöVFfÛÁCôXHúÚJHĞ LêoqÎIOÄhGVı.'},
o={{{'÷'},{cash=18,resp=20,guard=-8,stress=6},{'ö]ğsMBVdBïõ Ñ„@õ.'}},{{'ú'},{stress=4,mood=4},{'úÚhÈÍßHúÚpÃM.'}}}},
})E.add({jail_back={jail=true,t={'÷ '},x={'÷Ù^qWÅ]ÓCh@ßHûürNMHÀXåFJÓFÆJÏıHøADeCÁ ÿÁRBpzæ.'},
o={{{'úŞIç'},{resp=12,mood=4},{'ö]M@BäõFÁUFTuë=ã.'}},{{'úJILå'},function(b,m)local K=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return E.fx(b,K and{resp=14,stress=-6}or{resp=2,satiety=-6},m)..(K and c(' ÀXêòÌËFBq+^X.')or c(' Ğ¢ğIBXEhoñ'))end},{{'Ğ›IÏù]uD+'},{stress=-4,guard=4},{'ØzBëİIÆ[S.'}}}},
jail_rat={jail=true,t={'üÜAĞœQ@Ó'},x={'üÜAëXKTRNFSíròBBîÖJ=ÜHüNALS&ÕUK@BåäV.'},
o={{{'şPSíWW'},{satiety=-5,mood=12},{'øAVRN *ë+îA=ùHúKYMOT.'}},{{'Ğ£ìÁ UìpÃæ'},function(b,m)local K=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return E.fx(b,K and{resp=16,mood=6}or{mood=2},m)..(K and c(' óApJfMHĞ‘NÁKG.')or c(' ØÃr*ÑŠPHöÒFÆË.'))end}}},
jail_tooth={jail=true,t={'Ğ—'},x={'Ğ£ İsAJEÿÁåHöJ ÖyVòFAàX~ŞOùHĞ•DIOTFòIBÉI=VW.'},
o={{{'öŞíÒ'},{craft={12,4},resp=12,stress=4},{'Ğ—RVPéWiÕHúJ*LAÅw.'}},{{'Ğ¢Å=ÊJä'},{guard=-6,resp=8},{'÷MB^TGHöJ ëÁéÙT.'}}}},
jail_choir={jail=true,t={'Ğ¥'},x={'÷ÿeOuÈJÖã uJOåHĞ¢UGyVFÉIAÿêBXÚeIGæ^ÒeO.'},
o={{{'À'},{craft={25,4},guard=8,mood=8},{'øA×W^UCÅÌEDHĞ ÁTFuMOõFV.'}},{{'ÀNwJÊU'},{guard=5,stress=-4},{'ödğòÌBCJHøÄhpV@.'}}}},
jail_wall={jail=true,t={'÷éD+'},x={'Ğ—ADU^Z-Ä×DæoÖåHĞ¢BUBL XÔBÄCî=.'},o={{{'èÈJIî='},function(b,m)local K=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if K then l.dig=H(100,l.dig+12)end;return K and c('ûü V^îoıHü BJAQVß.')or c('öXKûTıHöÒUFÚÆDE[Xe.')end},{{'óDÊyfV'},{mood=10,stress=-4},{'ödÈeÃI+ÕZH÷ÃIÈFNÛ V æä.'}},{{'÷TÊJ+'},{guard=14,resp=-18},{'÷uÅJ@ßHĞ¢*TMIïñ'}}}},
jail_cook={jail=true,t={'À= p[P'},x={'À= îÁFfsywàHøAåhiDAÃFuzdBL=*T.'},
o={{{'öDÊuW'},{craft={20,6},resp=12,satiety=18,guard=6},{'şÈBÆ@BÓCRæ.'}},{{'Ğ£ '},{resp=6,satiety=6},{'Ğ•EÍ@BOWF*wô.'}}}},
jail_tailor={jail=true,t={'Ğœ YMOT'},x={'øMOuJD[DPFAf pJHúÚDKyWiÕCBNKõBzT.'},
o={{{'èçì×'},{craft={2,5},guard=16},{'øAfCÚMHöğ×CAX.'}},{{'ØìyLËrMÈ'},{resp=18,guard=-6,mood=10},{'Ğ˜Z YÁ ÁFWAM HürDMB[S.'}}}},
jail_snow={jail=true,t={'ş'},x={'øAÆCMBQHşw MeæF+E[FJOuÁ+K@+Co.'},
o={{{'èfÊyfå'},{health=4,guard=6,stress=-8},{'Ğ BLOÏFÄBzæ.'}},{{'÷ìYMOT'},{resp=12,guard=-4,mood=8},{'öP LHúÈeÔfHúÚ]ëX@ fV.'}}}},
jail_judge={jail=true,t={'÷-'},x={'ø=^İs ] ÁHĞ“=ãSFÄM AeFBÆKòõõ Wå.'},
o={{{'Ğ£DìAGBJo'},{craft={14,8},resp=-2},{'úÚJJRCÍEANABYÁéÁ]BæHşCo.'}},{{'Ğ£DGìôr'},{resp=14,mood=8},{'Ài=ã@Buõ L=HúM=ÊÚhDM.'}}}},
jail_boots={jail=true,t={'÷'},x={'Ğ§P=uXK*[õ BçÖLHĞ¥jFLBÛ DiH÷fK*ORñ'},
o={{{'Ğ‘jíAO'},function(b,m)return bP(b,m,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'ÀsìÅ'},{resp=8},{'öJ P=uqNU^UHúR X.'}}}},
jail_doctor={jail=true,t={'Ğ‘'},x={'şZ DM BÈÜHûĞ–MÈdÉ?ı Ğ¢]DCÆDBBÔ*Åå.'},
o={{{'üŞIsSPU'},function(b,m)local K=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return E.fx(b,K and{health=10,stress=-12}or{guard=-5,stress=3},m)..(K and c(' øsP~rÅæHÀGXdÍBo]ÏU.')or c(' ûüPIQJÇFŞ^ıFpÃM ÕZ.'))end},{{'óÒIôrq[Ç'},{craft={12,6},guard=10},{'úÚY@RqZÊB[Q.'}}}},
jail_paint={jail=true,t={'À'},x={'úJOuÆKYi=Ê+ÉrEÃOõHúÃO&ûJoı.'},o={{{'ø'},{guard=12,mood=6},{'øÉATMFÄLH÷oAhfOË.'}},{{'öŞIRğÁ'},{satiety=16,resp=6},{'Ğ Ã=MBVGHøİRP WÇ.'}}}},
jail_bird={jail=true,t={'ÀùAyWiÕÅ'},x={'ö WqMVPAMêBhÒÖYB×XHöíõA[ÖA+Á [ä.'},
o={{{'öDìNÛ ÔJU'},{mood=14,resp=6},{'Ğ£VPHö ZKN OÄhzMß.'}},{{'ØLOFCU'},function(b,m)l.dig=H(100,l.dig+10);return E.fx(b,{mood=4},m)..c(' ÀùALTMAjHúDMİIDÊZñ')end}}},
})local bE={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function l.has(d)local v=p.Cities()[d]return v and not v.ghost and(p.Countries()[v.country].cap==d or v.class>=3 and a.roll(d,611,3)==1)or false
end
function l.town(d)if not d or l.has(d)then return d end
local s,h=p.xy(p.cityHex(d));local a7,bH
for i,v in ipairs(p.Cities())do if v.country==p.Cities()[d].country and l.has(i)then local m,z=p.xy(p.cityHex(i));local A=(m-s)^2+(z-h)^2;if not bH or A<bH then a7,bH=i,A end end end
return a7 or d
end
function l.enter(aP)local d=p.S(a.hero)local a2=aP>7 and l.town(d)or d
l.from=nil
if a2 and a2~=d then
l.from=d
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=p.cityHex(a2);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();p.updateRoutes()bi.onArrive(a2);if a.Store.swapActiveTown then a.Store.swapActiveTown(a2)end
a.log(c('÷'),c('öR]jCõdVHĞ­ÙLFRhqÅÁWFoqëÛByj ')..p.title(p.Cities()[a2])..'.')end
if aP>7 and a.Purse then a.Purse.seize()end
l.act,l.resp,l.guard,l.dig,l.total,l.served='quiet',15+H(25,(a.Under and a.Under.rank or 0)*10),50,0,aP,0
l.terms,l.asked,l.next=l.terms+1,-99,B()+8+D(4)E.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local e=a.Politics
if e then
for d,x in pairs(e.fame)do e.fame[d]=x<0 and x or aa(x*0.45)end
if a.Mayor then a.Mayor.fall(c('Ài=ãRD@é@:Rd[ChÑ.'))end
end
for I,t in ipairs(bi.contacts)do t.trust=r(5,aa((t.trust or 14)*0.75))end
if l.terms<=2 then E.push(l.terms==2 and'jail_back'or'jail_first',{})else l.next=B()+3 end
end
function l.parole()local b=a.person
local z=a.Code.board()-l.served
if z>0 then return false,l.kind=='death'and c('Ài=ãÁÇ uTBWÃ~hîV.')or c('ÀGìÒÔNÛ&')..a.Code.span(z)..'.'end
if B()-l.asked<14 then return false,c('üÃ~ÈJVíJéC+Í.')end
return F.tx(function()l.asked=B()local cJ=_(l.guard-10+b.stats[5]*2+aa(N.craftLevel(b,14)/3)-l.terms*8-(l.kills or 0)*12,3,92)
if D(100)<=cJ then
ad.prisonDays=1;l.kind,l.kill=nil,nil
a.err=c('üÃ~Ë@&pAdwXÇ.')else a.err=c('üÃ~fTMHóÒõKJfABjCfUO~qJU.')end
return true
end)end
function l.late(j)return r(j,aa(H(l.total,9000)/10))end
function l.escape()return F.tx(function()l.e=a.Escape.new();a.screen='escape';return true end)end
function l.escaped(K)local b=a.person
return F.tx(function()l.e=nil
if K then
local ar=ad.prisonDays
ad.prisonDays=0
local d=p.S(a.hero)or 1
local aS=ad.openCase(d,c('À'),200,H(25*365,ar)+40+H(365,aa(ar/4)),10)aS.kills=l.kills;l.kind,l.kill,l.kills=nil,nil,nil
if a.Past then a.Past.add(c('ÀÈà  õHĞ¢ğIoqÿKyÑZ^DJ+.'),true)end
a.err=c('öd*[HĞ—AÎŞI+^CğÎIJOù.')a.screen=p.S(a.hero)and'place'or'map'else
l.dig=20;l.guard=r(0,l.guard-30)local aN=l.late(25);ad.prisonDays=ad.prisonDays+aN;l.total=l.total+aN;b.health=r(8,b.health-10)
a.err=c('À  . ÷ +')..a.Code.span(aN)..'.';a.screen='prison'end
return true
end)end
local function aO(b)if not a.jailed()then
if l.from and l.total>0 then local j=8;b.cash=b.cash+j;a.err=c('ödwXÇHöéjC')..p.title(p.city(a.hero))..c('F*jrÕÒRMB$8.');a.log(c('Ğ¢õ'),a.err);l.from=nil end
return
end
l.served=l.served+1
local m=l.act
local function a1(j)b.stress=_((b.stress or 0)+j,0,100)end
if m=='quiet'then a1(-4);if l.served%3==0 then l.guard=H(100,l.guard+1)end
elseif m=='work'then b.cash=b.cash+1;a1(-1);l.guard=H(100,l.guard+1);if l.served%4==0 then N.gainCraft(b,3,1)end
elseif m=='books'then a1(-3);if l.served%3==0 then N.gainCraft(b,l.served%2==0 and 14 or 13,1)end
elseif m=='gym'then a1(-2);N.heal(b,1);if l.served%4==0 then N.gainCraft(b,24,1)end;a.Odds.grow(1,3)elseif m=='gang'then
l.resp=H(100,l.resp+1);if l.served%2==0 then l.guard=r(0,l.guard-1)end
if l.served%5==0 then N.gainCraft(b,24,1)end
elseif m=='dig'then
l.dig=H(100,l.dig+4+aa(b.stats[1]/4));a1(1)if D(100)<=(l.guard<35 and 5 or 3)then
local aN=l.late(20);ad.prisonDays=ad.prisonDays+aN;l.total=l.total+aN;l.dig,l.guard,l.act=0,r(0,l.guard-25),'quiet'
a.log(c('Ğ¢õ'),c('Ğ› . ÷ +')..a.Code.span(aN)..'.')end
end
if l.resp<12 and D(12)==1 then b.health=r(8,b.health-6);a1(6);a.log(c('Ğ¢õ'),c('øõ ZJBXEBLå.'))end
if B()>=l.next and ad.prisonDays>2 and not E.q[1]then
l.told=l.told or{}local ar={};for J,f in ipairs(bE)do if not l.told[J]then ar[#ar+1]=J end end
if#ar==0 then l.told={};for J=1,#bE do ar[J]=J end end
local J=ar[D(#ar)];local i=bE[J]
if E.push(i,{})then l.told[J]=1;l.last=i;l.next=B()+7+D(6)+aa(H(l.total,9000)/60)end
end
end
local function bM()local b=a.person
if not a.jailed()then a.screen=p.S(a.hero)and'place'or'map';return end
if l.e then a.screen='escape';return end
local A=ad.prisonDays
a.header(c('Ğ¢õAjA')..p.title(p.city(a.hero)),a.Code.left()..(l.terms>1 and c(' tGuUN ')..l.terms or''))a.bar(70,c('Ğ—'),b.health,100)a.bar(102,c('ø'),b.stress or 0,100)
a.bar(134,c('Ğ£'),l.resp,100)a.bar(166,c('ú'),l.guard,100)a.bold(16,202,c('Ğ§]pŞdO'),448,19)for J,m in ipairs(cy)do
local h=230+(J-1)*60
local co=l.act==m[1]a.card(8,h,464,55,function()F.tx(function()l.act=m[1]end)end)
if co then a.box(11,h+3,458,49);a.box(12,h+4,456,47)end
a.bold(20,h+5,(co and'â— 'or'')..G(m[2])..(m[1]=='dig'and l.dig>0 and' Â· '..l.dig..'%'or''),440,19)a.text(20,h+30,G(m[3]),440,16)end
a.btn(8,598,110,56,c('ş'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,c('ø'),function()a.Week.advanceTurn(H(7,A))end)a.btn(244,598,110,56,c('Ğœù'),function()a.Week.advanceTurn(H(30,A))end)a.btn(362,598,110,56,A<365 and c('ş ù')or c('Ğ“'),function()a.Week.advanceTurn(H(365,A))end)
if l.dig>=100 then a.btn(8,660,149,56,c('Ğ‘!'),function()a.confirm(c('Ğ‘ÊàX~Uõ?'),c('Ğ•îBLáõFGRJDÖ*ÎŞõ äDHĞ•îBÁFoqKÃÊyÑZ^DJ+.'),l.escape,c('Ğ‘'))end)
else a.btn(8,660,149,56,c('ş'),function()local K,V=l.parole();if not K then a.err=V end end)end
a.btn(165,660,150,56,c('À'),a.go('plea'))a.btn(323,660,149,56,c('Ğœõ'),a.go('menu'))a.text(16,728,c('øA[CÍAKÛRH÷ÒDIpGÖÑiõ'),448,17)
a.text(16,750,c('Bîïr*BX.'),448,17)end
local function at()l.from,l.e=nil,nil;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last='quiet',15,50,0,0,0,0,-99,0,nil end
F.reg('prison',{reset=at,day_step=aO,extra=function()return{a=l.act,r=l.resp,g=l.guard,d=l.dig,t=l.total,s=l.served,n=l.terms,k=l.asked,x=l.next,l=l.last,f=l.from,e=l.e}end,setExtra=function(s)at();l.from,l.e=s.f,s.e;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last=s.a or'quiet',s.r or 15,s.g or 50,s.d or 0,s.t or 0,s.s or 0,s.n or 0,s.k or-99,s.x or 0,s.l end,
screens={prison=bM},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,bi,N,E,y=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local D=E.dice
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local k={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=k
local a5={{'care',{'Ğ‘ù'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'À[ùFLÇ'},0.18,{4,11},2,'safe'},{'clean',{'öXABãT'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'ÀİÈ~Bëõ'},0.12,{23},3,nil},
}k.LINES=a5
function k.level(d,aI)local z=k.budget[d];return z and z[aI]or 100 end
local function bN(v,T)if not T[4]or T[1]=='social'then return true end
for I,i in ipairs(T[4])do local U=v.services[i];if U and U.count>0 then return true end end
return false
end
function k.cost(d,T,Y)local v=p.Cities()[d]if not bN(v,T)then return 0 end
local ay,j=0,0
for I,i in ipairs(T[4]or{})do if v.services[i]then j=j+1;ay=ay+a.Works.loss(d,i)end end
return Z(y.base(d)*0.92*T[3]*(Y or k.level(d,T[1]))/100*(j>0 and 1-0.8*ay/j or 1))
end
function k.spending(d)local j=0;for I,T in ipairs(a5)do j=j+k.cost(d,T)end;return j+(k.debt>0 and y.mayorCid==d and k.debtWk or 0)end
function k.change(d,aI,A)if y.mayorCid~=d then return false end
local cw=k.level(d,aI)local Y=_(cw+A,0,150)
if Y==cw then return false end
return F.tx(function()k.budget[d]=k.budget[d]or{}k.budget[d][aI]=Y~=100 and Y or nil
if A<0 then y.changeApproval(d,-2)end
ai.refresh();a.Town.touch()if Y==0 then a.log(c('ĞœÑ'),c('Ğ¤YGoOCçUU&')..aI..'.')end
return true
end)end
function k.mood(d)local j,v=0,p.Cities()[d]for I,T in ipairs(a5)do
if bN(v,T)then j=j+T[5]*(k.level(d,T[1])-100)/100
elseif T[1]=='care'or T[1]=='edu'then j=j-0.5 end
end
return j+a.Works.mood(d)end
local function cK(v,A)
local z=k.budget[v.id or 0]if not z or v.ghost then return end
for I,T in ipairs(a5)do
local Y=z[T[1]]if Y then
local x=T[6]if x then A[x]=_((A[x]or 5)+Z((Y-100)/25*(x=='care'and 0.9 or 0.7)),0,10)end
if Y<50 and T[4]then for I,i in ipairs(T[4])do local U=v.services[i];if U then ai.setOpen(v,i,Y==0 and 0 or math.ceil(U.open/2))end end end
end
end
end
function k.deposit(d)return 50+(p.Cities()[d].class or 1)*35 end
function k.checks(d)local b=a.person
local bT=a.Past and a.Past.hero(b)or 0
local aU=bT>0 and 35 or 45
local cL=not(b.traits and b.traits.record)or B()-(a.Past and a.Past.freed or 0)>=1095
return{{c('QÉKW'),(b.edu or 1)>=2},{c('ÉUDI')..y.getFame(d)..c('  ')..aU,y.getFame(d)>=aU},{c('LXAç')..(bT>0 and c(' (GõRdhÌU)')or''),bT>0 or(b.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c('ÁCyÑZ]j'),b.housing~='none'and b.homeCid==d},{c('+KÒDBALîsOC3 X'),cL},{c('+KÍAy'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(' ')..a.dollars(k.deposit(d)),b.cash>=k.deposit(d)},}end
function k.nominate(d)for I,t in ipairs(k.checks(d))do if not t[2]then return false,c('øC×L+Ôî=&')..t[1]..'.'end end
if y.mayorCid>0 then return false,c('ö  Ñ.')end
if B()-y.lastRunDay<182 then return false,c('÷sõÿC×ãdNÛ ')..(182-B()+y.lastRunDay)..c(' .')end
return F.tx(function()local b=a.person
b.cash=b.cash-k.deposit(d)y.lastRunDay=B()k.camp={cid=d,day=B()+28,pts=0,deb=B()+12}
a.log(c('ö'),c('ödTÓKyÑÜHĞ“[İ=OCNÛ 4 +ÍFğOu')..ai.mayor(p.Cities()[d])..'.')return true
end)end
E.ext.appr=function(I,w)local t=y.mayorCid;if t>0 then y.changeApproval(t,w);return c('úÈÅOC')..(w>0 and'+'or'')..w..'%.'end end
E.ext.treas=function(I,w)local t=y.mayorCid;if t>0 then y.ensureCityGov(t);w=y.big(t,w);y.treasury[t]=y.treasury[t]+w;return c('ü ')..(w>0 and'+'or'')..a.dollars(w)..'.'end end
E.ext.kick=function(b,w)local j=y.big(r(1,y.mayorCid),w);b.cash=b.cash+j;k.took=k.took+j;return c('ö ')..a.dollars(j)..'.'end
E.ext.susp=function(I,w)k.susp=_(k.susp+w,0,100);return w>0 and c('ú ÑZ]ÒKQ.')or nil end
E.ext.votes=function(I,w)if k.camp then k.camp.pts=k.camp.pts+w;return c('Ğ“ ')..(w>0 and'+'or'')..w..'.'end end
E.add({debate={t={'ş'},x={'Ğ—M LFyğw]RMÿùH÷ğOuVíB=ãS&ûĞ Ä×FÈDeUFÍMB~jÓ?ı Ğ—M LwJoVíR.'},
o={{{'øÊùÑ„Ü'},function(b,m)local K=D(12)<=b.stats[4];return E.fx(b,{votes=K and 8 or-3,stress=5},m)..(K and c(' öMÿùdf@Bù.')or c(' øAV^ùÑ„CZ-ÄÌ.'))end},
{{'À'},function(b,m)local K=D(12)<=b.stats[5];return E.fx(b,{votes=K and 9 or-4},m)..(K and c(' ÷íÓCğOHóZ]LMP.')or c(' Ğ¨rLBMU.'))end},
{{'ÀiLOIôrçG'},{votes=4,fame=-3,stress=8},{'úÚëLORéfVHĞ—M DMí=[e È.'}},{{'èTÊEw+'},function(b,m)local aE=a.Past and a.Past.hero(b)or 0;return E.fx(b,{votes=aE>0 and 11 or b.vet and-5 or-6},m)..(aE>0 and c(' Ğ—MRDM.')or b.vet and c(' ú ÆJURhîÊhfŞ.')or c(' ÷Æ@FCdîï@HöEP=W.'))end}}},
m_bribe={t={'ü'},x={'ÀXuMK  *BpoÖ*D[CWòHö Á]{$15} BVA*ÒDFyWZG^ÒD DKTuo.'},
o={{{'ö'},{kick=15,susp=28,treas=-70},{'ĞœD LDGŞHúHøòUñ'}},{{'öNÌIBVP'},{appr=7,stress=4},{'ÀXuTMFÄÑÄBÑ„ZJÑ„H÷VPBpÃM.'}},{{'úÊyTÌ'},{treas=15,appr=3,susp=4},{'Ğ‘MN [EÃMFTuÑÄYQHøM ûÆı.'}}}},
m_nurse={t={'Ğ‘PCMQ'},x={'ĞœsÁDdëBL *Û iTFqNÒHĞ­ÄïF]iHÀGßKërBU×^ZË.'},
o={{{'şÊ{$60}  TÇ'},{treas=-60,appr=8},{'ö]ç@BNÒHĞ§^ fÏÇ.'}},{{'óÈÿÊRÎ+'},{appr=-3,stress=4},{'úBpÃMBoCÈÿOH÷ Q.'}},{{'Ğ£[ìpÿù'},{appr=-12,treas=15},{'Ğ§NÛ +Íõé[OùC+WrEÍÊW.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘PÁ rØÅ~+KNHØX ÓÁKVIM= BL=ráHşÅZ ïCKyëÁU^BfiK*ä.'},
o={{{'ØçìçìÑ„@Ü'},{appr=9,treas=-30},{'÷+ LPPHşÅZ Zñ'}},{{'öŞIqpXA{$80}éTÌ'},{treas=80,appr=-5},{'Ğ¢ğIÑÄYoVíûÑWÎæ^ãı.'}},{{'üì]'},{treas=-12,appr=-1,mood=4},{'ĞœEW@İIDÅF].'}}}},
m_dogs={t={'÷ÈRÆ'},x={'÷Ù~pAÜUHÀ[=*jAÅÖÁ JFz~L=*WKBMA]Y.'},
o={{{'óDGìëõKt{$40} TÇ'},{treas=-40,appr=6},{'şÅZG]YY@BeÿÌFWZJ~LOK EY.'}},{{'èÊEwJ'},{appr=4,energy=-8},{'úÌRRBHöÅeUHú*ÙuhSV.'}},{{'øàEhÍQ'},{appr=-4},{'öuçBğIDÅäÖoqrÑiBTuJU.'}}}},
m_press={t={'Ğ–'},x={'Ğœ[X^ÅLÁ JoVFWED@ U×^Ñ„ÙÚBLôrÚL *oàEÉHüJÓ YZñ'},
o={{{'óTÊCV'},function(b,m)return E.fx(b,k.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(k.susp>20 and c(' úÚYÁéO Ï+ñ')or c(' ÷QRAåU^BÉUHö]Lò@.'))end},{{'ö'},{appr=-6,stress=4},{'øpAÑ„ÙÚ *ğw^Lİñ'}},{{'Àsìôr[UD'},{susp=8,treas=-15},{'úÚË@ßHĞ˜ DM ÃÊpVÔïñ'}}}},
m_evict={t={'ş]*U'},x={'ÀX Uõ ÏùrYE+DBÕFCÁKçzAqJõHÀGKLÃFJZ ïCÅVß.'},
o={{{'ÀGÉBÏùéÈX'},{treas=-35,appr=8},{'Ğ£ÏùA×Aio~Bá~Joéjñ'}},{{'ÀNÎPìÁ F]'},{treas=-20,appr=4},{'Ğ“JIMA*ğs+]eñ'}},{{'÷'},{appr=-10,treas=20},{'Ğ£ÏùAáHÀE+^Lô-ÄXKDG.'}}}},
m_party={t={'÷ZÏÇ^D'},x={'ĞœOD psÖ*äHĞ“=ãŞFÚÅVFWrÊ+HĞ•ÿÁ =ãŞFÚõKÜMrBhõKÅ.'},
o={{{'À=ÛB*Åå'},{treas=90,energy=-10,mood=8},{'úÚLM fUuB äDÏHşeBëByŞOù.'}},{{'óTÊ[OùrB'},{treas=50,appr=6},{'úÚÉÔMéHĞ­ÄLÒ.'}},{{'À  '},{treas=-20,appr=2},{'úÚM qfÜBËpHöUFÄ.'}}}},
})local a6={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function k.fall(aJ)k.camp=nil
if y.mayorCid<=0 then return end
y.mayorCid=0;y.lastRunDay=B()a.person.jobTitle=nil
y.lastActionMsg=aJ
k.susp,k.took,k.terms,k.debt,k.debtWk=0,0,0,0,nil
a.log(c('ú'),aJ)end
function k.onCase(cc,aP)if k.camp then
k.camp=nil
a.log(c('ö'),c('öqBRjy-A[=UEÍ.'))end
local d=y.mayorCid
if d<=0 then return end
y.changeApproval(d,-25)a.log(c('÷'),c('Ğ“V&*ÑApPBÍF')..a.lower(cc)..c('HúÈÅOC-25%.'))if aP>=21 or y.approval[d]<35 then k.fall(c('÷=ÖRqq[UDBEÓ&')..a.lower(cc)..'.')end
end
function k.reelect(b,d)local I,I,bj=y.ensureCityGov(d)local ay=_(Z(bj*0.82+8-k.susp/4)+D(9)-5,5,92)k.terms=k.terms+1
if k.terms>=3 then k.fall(c('Ğ¢BGêLp&EpWr[CPHĞ“j ËXiKo.'));return end
if ay>=51 then
y.termWeeksLeft=52
a.log(c('ö'),c('öqğJÏ&')..ay..'%.')if a.Past then a.Past.add(c('ÀNJOCÑG&')..ay..'%.')end
else k.fall(c('÷GuWeF×ãdÆJÇ&')..ay..'%.')end
end
local function aO(b,R)local t=k.camp
if not t then return end
if B()>=t.deb and not t.done and p.S(a.hero)==t.cid then t.done=1;E.push('debate',{c=t.cid})end
if B()>=t.day then
k.camp=nil
y.campPts=t.pts
if p.S(a.hero)~=t.cid then y.lastActionMsg=c('öqhEyjCyeI×j:RqhJÏ.');a.log(c('ö'),y.lastActionMsg)
else y.runForMayor(t.cid,true)end
y.campPts=nil
if R then R.stopReason=y.lastActionMsg end
end
end
function k.week(b,d,R)local j=k.mood(d)if y.approval[d]>65 then j=j-1 end
if p.S(a.hero)~=d then k.away=k.away+1;if k.away>=2 then j=j-4 end else k.away=0 end
if k.debt>0 then k.debt=r(0,k.debt-(k.debtWk or 1));if k.debt==0 then k.debtWk=nil end end
k.susp=r(0,k.susp-1)if k.susp>8 and D(100)<=k.susp/3+H(10,k.took/y.base(d)*20)then
local bg=k.took
a.Purse.owe(d,bg)local aS=a.EduLaw.openCase(d,bg>0 and c('üUJDw')or c('ö'),120+aa(H(bg,4000000)/4),a.Purse.term(d,bg),7);if a.Code.grand(d,bg)then aS.grand=1 end
if R then R.stopReason=c('Ğ ~YAîsRZHøYe .')end
k.susp=0
return 0
end
if B()>=k.next and p.S(a.hero)==d and y.mayorCid==d then
local i=a6[D(#a6)]if i~=k.last and E.push(i,{c=d})then k.last=i;k.next=B()+12+D(12)end
end
return j
end
local function cR()local d=y.mayorCid
local b=a.person
if d<=0 or p.S(a.hero)~=d then a.screen='politics';return end
local v=p.Cities()[d]local dh,b_,bj=y.ensureCityGov(d)local c9,df,cm=y.cityBudgetNumbers(d)
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c('÷ .')end end end
a.header(c('ĞœÑ: ')..p.title(v),c(' ')..a.Purse.short(b_)..c(' tXÈÅOC')..bj..'%')
a.tabs({c('Ğ‘õ'),c('÷'),c('ş'),c('Ğ“')})if a.filter==1 then
local h=206
for I,T in ipairs(a5)do
local Y,cU=k.level(d,T[1]),bN(v,T)a.bold(14,h+4,G(T[2]),226,19)if cU then
for i=1,6 do local s=14+(i-1)*26;if Y>=i*25 then a.ink(s,h+33,22,12)else a.box(s,h+33,22,12)end end
a.text(176,h+29,Y..'%',50,18)a.bold(222,h+28,a.Purse.short(k.cost(d,T)),92,18,true)a.hit(8,h,306,56,function()a.Purse.go('line',T[1])end,G(T[2]))a.btn(318,h+4,74,48,'-',ae(function()return k.change(d,T[1],-25)end))a.btn(398,h+4,74,48,'+',ae(function()return k.change(d,T[1],25)end))
else
a.text(14,h+30,c('yjCVFõBÛKuİs'),296,16)a.btn(318,h+4,154,48,c('óDGS'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,c('ø ')..dh..'%',226,20)
a.btn(244,h+4,110,48,'-2%',ae(function()return y.adjustTax(d,-2)end))a.btn(362,h+4,110,48,'+2%',ae(function()return y.adjustTax(d,2)end))h=h+60
a.text(14,h,c(' ')..a.Purse.short(c9)..c(' tJXd')..a.Purse.short(df)..c(' Â·  ')..(cm>=0 and'+'or'')..a.Purse.short(cm)..c('/'),452,18)
local bV=k.mood(d)a.wrap(c('øDGOCKõV&')..(bV==0 and'0'or(bV>0 and'+'or'')..string.format('%.1f',bV))..c('%é+ÍõHøC50% L=*ÅO^pÜoVßFB0% pÜoõßRñ'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local aT,m,z=a.Town.menu(d,0,7,606)local ct=a.Town.site(d)for f=m,z do
local V=aT[f]local n=V[1]local U=type(n)=='number'and(v.services[n]or v.business[n])local bl,bA=0,nil
for I,u in pairs(a.Town.own[d]or{})do if u.k=='m'and u.s==tostring(n)then if u.w then bA=H(bA or 99,u.w)else bl=bl+1 end end end
local cj=n=='park'and bl+((v.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or r(U and U.open or 0,bl)a.bold(14,h+3,G(V[2]),300,19)a.text(14,h+28,(bA and(c('DGSßF+Í&')..bA)or(cj>0 and c(': ')..cj or c('')))..' Â· '..a.Town.effect(d,V),316,16)
local aw=ct and a.Works.plan(d,ct,'build',tostring(n),'city')a.btn(336,h+2,136,48,aw and a.Purse.short(a.Works.usual(d,aw))or c('+KôÏ'),function()if aw then a.Works.tender(aw)else a.err=c('÷wXU^ôByjChDMİ&Z-ÄYE+D.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,c('ÀË&UFÅÒ'),function()a.Town.show(d)end)a.btn(244,664,228,56,c('ö '),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c('ú'),bj,100)a.text(16,246,c('şE×jy+Í&')..y.termWeeksLeft..c(' tM=C$')..y.mayorSalary()..c('/+ tGu')..(k.terms+1)..c('  3'),448,17)
local h=276
local function z(c2,aD)a.btn(8,h,464,54,c2,aD);h=h+60 end
z(c('À  Â· 3  Â·  +4'),ae(function()if B()-k.meet<7 then return false,c('ÀiÁÇ^eIJé+Íõ.')end
if not a.Week.spend(180)then return false,a.err end
return F.tx(function()k.meet=B();y.changeApproval(d,4);N.gainCraft(b,16,2);b.stress=H(100,(b.stress or 0)+5);a.err=c('÷juP=FiùÊwôIÆ BX*ËXUD.');return true end)
end))z(c('ÀGì+ rD[ùdt2 '),ae(function()if B()-k.grant<90 then return false,c('ÀGìÒÔJéBÎùHĞ•ÿÁ ')..(90-B()+k.grant)..c(' .')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()k.grant=B()local K=D(100)<=35+aa(N.craftLevel(b,16)/2)+b.stats[5]*2
local j=y.big(d,120+(v.class or 1)*110)if K then y.treasury[d]=b_+j;a.err=c('÷ZÏùAMA')..a.dollars(j)..'.'else a.err=c('÷ZÏùAfV@&ûşNSÎı.')end
return true
end)end))z(k.debt>0 and c('Ğ“jW^pÁ&DMİI')..a.dollars(k.debt)or c('öŞIjW^pÁ]')..a.dollars(y.big(d,600)),ae(function()if k.debt>0 then return false,c('Ğ“SíE')..a.dollars(k.debtWk or 1)..c('é+Íõ.')end
return F.tx(function()k.debt,k.debtWk=y.big(d,690),y.big(d,24);y.treasury[d]=b_+y.big(d,600);a.err=c('ü*LL+YHöJKE')..a.dollars(k.debtWk)..c('é+ÍõFqÆùeÙ.');return true end)
end))a.btn(8,h,228,54,c('öŞI Td'),function()a.Purse.go('steal')end)a.btn(244,h,228,54,c('Ğ‘ÊAJOù'),function()a.Purse.go('flee')end);h=h+60
a.btn(8,h,228,54,c('óN=Êj'),function()a.Purse.go('gift')end)
a.btn(244,h,228,54,c('Ğ£Byfçå'),function()a.confirm(c('Ğ£BqLDAÑJ?'),c('÷sõÿC×ãdhJC]NÛ LX.'),function()F.tx(function()k.fall(c('ödByfçå.'));a.screen='politics';return true end)end,c('Ğ£'))
end);h=h+60
if y.lastActionMsg then h=a.wrap(y.lastActionMsg,h+6,444,22,3)end
a.wrap(c('úÈÅOCOC22% @BT*OC+ÍUEãAyÌ&=ÖOÖoHşC+ÍBhjAZCDK[İ=.'),r(h+6,660),444,21,3)
else
local A=v.d
local h=212
local function bv(j,w)a.bold(16,h,j,170,19);for i=1,10 do local s=190+(i-1)*22;if i<=w then a.ink(s,h+4,18,14)else a.box(s,h+4,18,14)end end;a.bold(416,h,tostring(w),50,20,true);h=h+36 end
bv(c('Ğœù'),A.care);bv(c('Ğ§'),A.clean);bv(c('À'),A.safe);bv(c('ş'),A.road)
h=h+6
local function bd(m,z)a.text(16,h,m,270,18);a.bold(280,h,tostring(z),186,19,true);h=h+30 end
bd(c('Ğ–'),a.num(A.pop));bd(c('Ğ˜ÿ '),a.num(A.seek));bd(c('Ğ‘'),a.num(A.poor));bd(c('ÀsëŞ'),a.num(v.firms))
bd(c('Ğ X@İIBNEAX'),a.num(A.births)..' / '..a.num(A.deaths))local C,S=a.Past.ruinText(d)if C then h=a.wrap(c('Ğ“jRİçYÏoVß&')..C..'.',h+4,444,22,2)end
a.btn(8,648,228,60,c('ÀËÚjÓ'),function()a.Town.show(d)end)
a.btn(244,648,228,60,c('À[Y~XT'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function at()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last,k.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
F.reg('mayor',{reset=at,day_step=aO,city_mod=cK,extra=function()return{b=k.budget,c=k.camp,s=k.susp,t=k.took,n=k.terms,x=k.next,m=k.meet,g=k.grant,d=k.debt,a=k.away,l=k.last,p=k.debtWk}end,setExtra=function(s)at()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last=s.b or{},s.c,s.s or 0,s.t or 0,s.n or 0,s.x or 0,s.m or-99,s.g or-99,s.d or 0,s.a or 0,s.l
k.debtWk=s.p
if next(k.budget)and#p.Cities()>0 then ai.refresh()end
end,deal_cards=function(aC)if k.camp then aC[#aC+1]={c('öãdÑANÛ ')..r(0,k.camp.day-B())..c(' HtAoq')..y.pollSupport(k.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cR},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c,W=a.L,a.roll
local p,ai,b6,X,aW,y,k,ab,E=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=E.dice
local e={}a.Power=e
local function at()e.st,e.dirt,e.honor,e.next,e.know,e.fell,e.no,e.app,e.perm,e.deny,e.trail,e.deal,e.pick,e.ch,e.sack,e.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
at()function e.epoch(d)return d and e.fell[d]or 0 end
function e.law(d)return W(p.Cities()[d].country or 1,971,10)end
function e.takes(d)local v=p.Cities()[d]if not v or v.ghost or y.mayorCid==d then return false end
local bc,bf=e.law(d),v.d and v.d.safe or 5
if bc>=8 or bf>=9 then return false end
return W(d*61+e.epoch(d),972,60)+(8-bc)*5+(8-bf)*3>=44
end
local cB={{''},{' '},{''}}function e.lawWord(d)local j=e.law(d);return G(cB[j<=3 and 1 or j<=7 and 2 or 3])end
local function cp(d,al)local j=5+e.law(d)*3+(p.Cities()[d].d.safe or 5);return _(al and aa(j/2)or j,3,45)end
e.risk=cp
local function c7(d,J)local c4=aW.razeMan(X.plan(d)[J])return Z((p.Cities()[d].class or 1)*18+c4*2*aW.wage(d)*0.35+aW.anger(d,J)*7)
end
function e.price(d,f)local v=p.Cities()[d]local t=v.class or 1
local j=f.k=='chief'and 30+t*25 or f.k=='roof'and 40+t*40 or f.k=='plot'and c7(d,f.i)or f.k=='case'and Z(a.EduLaw.legalCase.fine*0.8+H(a.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(v.class or 1)*30)*(f.f==4 and 2 or 1)+r(0,60-e.chance(d,f.f,f.b,f.d))*2
return r(20,Z(j/5)*5)end
function e.take(d,J,c5)local u=X.plan(d)[J]local C={k='lot',c=c5}if u.t=='obj'then C.b,C.bk='bld',u.k
elseif u.t=='park'or u.t=='church'or u.t=='bank'or u.t=='club'then C.b,C.bk='bld',u.t
elseif u.t=='own'and u.o.k=='m'then C.b,C.bk='bld',tonumber(u.o.s)or u.o.s
elseif u.t=='own'and u.o.k=='clear'then C.b=nil
elseif u.t=='free'then C.b=nil
elseif X.LAND[u.t]then C.b=u.t
else return false end
aW.drop(d,u)X.own[d]=X.own[d]or{}X.own[d][J]=C
X.touch();ai.refresh()return true
end
function e.forSale(u)return u.t=='obj'and ai.private(u.k)end
function e.unseat(d)e.fell[d]=(e.fell[d]or 0)+1;e.no[d]=nil;if e.app and e.app.c==d then e.app=nil end end
function e.canAsk(d,J)local u=X.plan(d)[J]
if y.mayorCid==d then return false end
return u.t=='obj'and not(u.k>=5 and u.k<=8 or u.k==14)or u.t=='park'or u.t=='church'or u.t=='own'and u.o.k=='m'and not u.o.w
end
function e.buyPrice(d,J)local u=X.plan(d)[J]local v=p.Cities()[d]local au=X.land(d,J)*1.3
local U,cM=X.grade(d,u.k,u.u)local cI=(u.k==13 and ab.FORMATS[5][4]or u.k==21 and 160000 or ab.FORMATS[2][4])*(cM and 0.6 or 0.6+U*0.05)return Z((au+cI)/5)*5
end
function e.buy(d,J)local u,b=X.plan(d)[J],a.person
if not e.forSale(u)then return false,c('Ğ­ÄÓOChÆÓÁß.')end
local j=e.buyPrice(d,J)if b.cash<j then return false,c('øCQÖ')..a.dollars(j-b.cash)..'.'end
return F.tx(function()b.cash=b.cash-j
a.log(c('Ğ—'),c('öåeEÉCqäDW&')..ai.placeName(u.k)..', '..a.dollars(j)..'.')
return e.take(d,J,j)end)end
function e.shut(d,J)local u=X.plan(d)[J]local f=u.t=='own'and u.o
if not f or f.k~='firm'then return false end
local x,j=aW.firm(f.f)if not x then return false end
return F.tx(function()if(x.acqK or 0)>0 then aW.drop(d,{t='obj',k=x.acqK,u=x.acqU})end
local dc=ab.retail(x)ab.closeAndSellFirm(j)X.own[d][J]={k='lot',b='bld',bk=dc and 19 or 13,c=X.landPrice(d,J)or 20}for O,g in pairs(X.own[d])do if g.f==x.id and g.k~='lot'then X.own[d][O]={k='lot',b='bld',bk=13,c=20}end end
X.touch()
return true
end)end
local function bS(j)return j<=50 and 1 or j<=80 and 1.8 or 4 end
function e.chiefEra(d)return aa((a.year+W(d,975,4))/4)*100+e.epoch(d)*10+(e.sack[d]or 0)%10 end
function e.chief(d)return ai.mayor({originId=d*23+e.chiefEra(d)%9973})end
function e.chiefTakes(d)local v=p.Cities()[d]if not v or v.ghost then return false end
local bc,bf=e.law(d),v.d and v.d.safe or 5
if bc>=9 or bf>=10 then return false end
return W(d*67+e.chiefEra(d),976,60)+(8-bc)*4+(8-bf)*3>=36
end
function e.knownChief(d)local t=e.ch[d];if t and t.e==e.chiefEra(d)and t.k then return t.k==1 end end
function e.chiefFee(d)return Z((4+(p.Cities()[d].class or 1)*4)*bS(W(d*71+e.chiefEra(d),977,100)))end
function e.paid(d)return a.Street and a.Street.get().cop[d]and true or false end
function e.roofed(d)local C=e.roof[d];if C and C.e==e.epoch(d)and C.t>B()then return C.t-B()end end
local function ac(f)return f.k=='chief'end
local function cu(d,f)if ac(f)then return e.chiefTakes(d)end;return e.takes(d)end
local function c1(d,f)if ac(f)then return e.knownChief(d)end;return e.known(d)end
local function bq(d,f,w)
if ac(f)then e.ch[d]={e=e.chiefEra(d),k=w,no=e.ch[d]and e.ch[d].no}else e.know[d]={e.epoch(d),w}end
end
local function a_(d,f)if ac(f)then return e.chief(d)end;return ai.mayor(p.Cities()[d])end
local function cO(d,f)if ac(f)then local t=e.ch[d];return t and t.e==e.chiefEra(d)and t.no or-999 end;return e.no[d]or-999 end
local function cs(d,f)if ac(f)then local t=e.ch[d]or{};e.ch[d]={e=e.chiefEra(d),k=t.e==e.chiefEra(d)and t.k or nil,no=B()}else e.no[d]=B()end
end
function e.need(d,f)local U=ac(f)and bS(W(d*71+e.chiefEra(d),977,100))or bS(W(d*59+e.epoch(d),974,100))
return r(20,Z(e.price(d,f)*U/5)*5)end
local function cV(d,f,j)return _(Z(cp(d)*e.need(d,f)/r(1,j)),3,45)end
function e.offer(d,f,j)local b=a.person
if b.cash<j then return false,c('øCQÖ')..a.dollars(j-b.cash)..'.'end
if B()-cO(d,f)<60 then return false,c('öqïC×ç@BAòHÀXSCrÎù.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return F.tx(function()local aK,aU=a_(d,f),e.need(d,f)
f.n=(f.n or 0)+1
if not cu(d,f)then
bq(d,f,0);cs(d,f)y.addFame(d,-5)if D(100)<=20+e.law(d)*5 then
a.EduLaw.openCase(d,c('À'),Z(H(j,400)/2),15,7)e.msg=ac(f)and aK..c(' ğÎSoÖeBîFBLŞHóŞCDBATÑ„HşeBòÌÏF NÛ +Íõ.')
or aK..c(' YáÖUrL D[HöXK@ùNHşeBDMÃIRFÔ NÛ +Íõ.')else e.msg=aK..c(' fiK*WòFLZ]*o&ûØNSHĞ˜ òIpGCqZ^DjÇı.')end
a.log(ac(f)and c('Àù')or c('ĞœÑ'),c('öŞrhëÏ.'))return true
end
if j<aU then
bq(d,f,1)if f.n>=4 or j<aU*0.2 and f.n>=2 then
cs(d,f)e.msg=aK..c('RçÁ&ûĞœdRBJ]TÁUCÅıHÀrÎùyõAChXS.')
else
f.say=j<aU*0.35 and c('ûĞ­Ä*ä? Ğ¯ hõ äıH÷AàEÈÍ.')or j<aU*0.7 and c('ûĞ¯ EîHĞ“=ãSCGFYUEGı.')
or c('ûóBJîMHĞ•ÿÁ -IGı.')end
return true
end
b.cash=b.cash-j
bq(d,f,1)if f.k=='plot'then e.take(d,f.i,j)elseif f.k=='permit'then e.perm[e.key(d,f.f,f.b)]={t=B()+180,d=f.d};if e.app and e.app.c==d then e.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then e.roof[d]={e=e.epoch(d),t=B()+180}elseif ac(f)then local ak=a.Street.get();ak.cop[d]=e.chiefEra(d);local bo=p.Cities()[d].country;ak.heat[bo]=r(0,(ak.heat[bo]or 0)-20)end
e.trail[#e.trail+1]={c=d,s=j,r=cV(d,f,j),w=12,h=ac(f)and 1 or nil}e.msg=aK..(f.k=='plot'and c(' OáÖzå&ûĞ—ÓOCëÊoiÇHşFàXıHĞ£äDRFMCÍEALW.')
or f.k=='permit'and c(' çKÊh&ûĞ­WéYÁÇ zTıHèÅOCDÖLX.')or f.k=='roof'and c(' iÖ*TCjAzuBÖyÁ&ûĞ—ÎIÁ LWUıHÀ[XAÙuBV.')
or ac(f)and c(' ËÁKWòKyÑ„FAByTáHĞ‘Û WyRKJEïHĞ¢ğIWòKÌe Tõ +Íõ&')..a.dollars(e.chiefFee(d))..'.'
or c(' ÏçÖrBGÖÁéTHûüWCÍ? øCrOTWEÍı.'))a.log(ac(f)and c('Àù')or c('ĞœÑ'),(ac(f)and c('ödÕ=ã@ÃIqYMOW]LÏù&')or c('ödÕ=ã@ÃIqÑG&'))..a.dollars(j)..'.')
return true
end)end
function e.ask(d,f)local b=a.person
if b.cash<5 then return false,c('øïÔ$5 *ÿOñ')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-5
bq(d,f or{},cu(d,f or{})and 1 or 0)
return true
end)end
function e.known(d)local i=e.know[d];if i and i[1]==e.epoch(d)then return i[2]==1 end end
function e.go(f)e.deal=f;e.msg=nil;a.screen='bribe'end
local function cP()local d,f,b=p.S(a.hero),e.deal,a.person
if not d or not f or y.mayorCid==d and not ac(f)or f.k=='case'and not a.EduLaw.legalCase and not e.msg then a.screen=d and'place'or'map';return end
local v=p.Cities()[d]local bk=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(c('è=ã Û VP'),p.title(v))local aK,i=a_(d,f),c1(d,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aK,cid=d,craftId=ac(f)and 24 or 16,slot=ac(f)and 71 or 70},nil)
a.bold(136,78,(ac(f)and c('øMOuLÏùB')or c('ĞœÑ '))..aK,334,20)a.text(136,108,i==nil and c('Ğ‘NÁKÏFdhYV')or i and c('Ğ“=ãŞFNÁHĞ˜ ÓrDGS')or c('Ğ“=ãŞFÉÇHşCÈU'),334,17)
a.text(136,134,c('ÀãÕéDJ+&')..e.lawWord(d),334,17)a.text(136,160,c('ö  ')..v.d.safe..'/10 Â· '..c('  ')..a.dollars(b.cash),334,17)if e.msg then
local h=a.wrap(e.msg,216,444,27)
a.btn(8,r(380,h+24),464,68,c('ş'),function()e.msg,e.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or bk end)a.bottom(function()e.msg,e.deal=nil,nil;a.screen=bk end)return
end
if ac(f)and e.paid(d)then
a.wrap(c('ûöÁ LWUFj SHĞRdSFSıHüõ +Íõ XK')..a.dollars(e.chiefFee(d))..'.',216,444,27)
a.btn(8,400,464,62,c('ÀNÉÊQS'),function()F.tx(function()a.Street.get().cop[d]=nil;return true end)end)a.bottom(a.go(bk));return
end
local b0=f.k=='plot'and c('øïe äDuùPWFL U&')..X.nameOf(d,f.i)or f.k=='case'and c('øïÔpÜIÍ&')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and c('øïÔJÅO&')..e.title(f.f,f.b)or f.k=='roof'and(e.roofed(d)and c('úÚïCëÜoÖoFÿÁ +&')..e.roofed(d)..c('HĞœÔÆS')or c('ÀDILXAhpäÖo +pWÇ Í'))
or c('ÀDILÏù~fiKyzõ DjÌ&ÅCÈË×FeCG')local h=a.wrap(f.say or b0..'.',208,444,24,3)local m,z=a.Odds.guess(e.need(d,f),d*83+(ac(f)and 1 or 2))
h=a.wrap(m and i~=false and c('ó-oôFÙWrP=rÌÔ')..a.dollars(m)..c('â€“')..a.dollars(z)..'.'or c('÷WEÚVF+ÉUHúO]QKÈUEWòÙFz]MEBæ.'),r(h+4,262),444,21,2)
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c('÷ .')end end end
h=r(h+6,312)if i==nil then a.btn(8,h,464,52,c('÷YMAJÊt2 F$5'),ae(function()return e.ask(d,f)end))end
f.sum=_(f.sum or 50,5,r(5,b.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local dj=b.cash>=15000 and 100 or b.cash>=1500 and 10 or 5
for O=0,2 do local j=dj*({1,5,20})[O+1]a.btn(8+O*156,428,152,50,'+'..j,function()f.sum=f.sum+j end)
a.btn(8+O*156,482,152,50,'-'..j,function()f.sum=r(5,f.sum-j)end)end
a.btn(8,540,464,64,c('À[ìyWòK')..a.dollars(f.sum),function()if(f.n or 0)>0 then ae(function()return e.offer(d,f,f.sum)end)();return end
a.confirm(c('şÊŞå?'),a.dollars(f.sum)..c('HĞ§ÉÇ^fTÖBÒÖLÊLÏùõHüÄNÁFÍÖÁ JFÔÿÁ BÎùAÑÄÒÖ&ZA.'),ae(function()return e.offer(d,f,f.sum)end),c('ş'))
end)a.wrap(c('Ğ©sÜ^WòKLäÖBV&][CMF]eC[ÙõH÷ U×]P=WéTVCÁ YÊpUw.'),612,444,21,4)
a.bottom(a.go(bk))end
local cD={3,1,1,1,2}function e.key(d,x,z)return d..':'..x..':'..z end
function e.needs(x)return x==3 or x==4 or x==5 end
function e.title(x,z)return a.lower(c(ab.FORMATS[x][2],ab.FORMATS[x][3]))..', '..a.lower(ab.branchName(z))end
function e.granted(d,x,z)local s=e.perm[e.key(d,x,z)];return s and s.t>B()and s or nil end
function e.chance(d,x,z,A,bK)local v=p.Cities()[d]local t,j=v.class or 1,X.districts(v)local a8,ch=A==1 and j>1,A==j and j>1 or j==1
local a9=v.d or{}local c8=(a9.poor or 0)/r(1,a9.pop or 1)
local c_=(a9.seek or 0)/r(1,(a9.seek or 0)+(a9.work or 0))local S={}local function Q(w,be,ba)w=Z(w);if w~=0 then S[#S+1]={w,be,ba}end;return w end
local n=62
n=n+Q(-cD[z]*(x==3 and 6 or 11)*(a8 and 1.7 or ch and 0.6 or 1)*(bK and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
n=n+Q(-(t-1)*(a8 and 13 or ch and 2 or 6),a8 and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',a8 and'the centre of a rich town'or'the town is not poor')n=n+Q(H(26,c8*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')n=n+Q(H(24,c_*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local aL=a.Ward.info(d,A).wealth
if j>1 then n=n+Q((5-aL)*2,aL>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',aL>5 and'a rich district'or'a poor district')end
if a8 and t>=2 then n=n+Q(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
n=n+Q(H(8,y.getFame(d)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then n=n+Q(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(S,function(s,h)return math.abs(s[1])>math.abs(h[1])end)return _(n,2,97),S
end
function e.fee(d)return 8+(p.Cities()[d].class or 1)*8 end
function e.filterCost(x)return Z(ab.FORMATS[x][4]*0.22)end
function e.file(d,x,z,A,bK)local b,j=a.person,e.fee(d)if e.app then return false,c('úrárïCJQioõ.')end
local i=e.key(d,x,z)if(e.deny[i..':'..A]or 0)>B()then return false,c('Ğ—ÎIïCfTMH÷UANÛ ')..(e.deny[i..':'..A]-B())..c(' .F@Bz^J.')end
if b.cash<j then return false,c('ø ')..a.dollars(j)..'.'end
if not a.Week.spend(60)then return false,a.err end
return F.tx(function()b.cash=b.cash-j
e.app={c=d,f=x,b=z,d=A,k=bK and 1 or nil,t=B()+6+D(9)}a.log(c('Ğ‘'),c('ÀXÔÆO&')..e.title(x,z)..'.')return true
end)end
function e.answer()local m=e.app
if not m then return end
e.app=nil
local i=e.key(m.c,m.f,m.b)local t,S=e.chance(m.c,m.f,m.b,m.d,m.k)local n
if D(100)<=t then e.perm[i]={t=B()+180,d=m.d,k=m.k};n=c('èÅOCLU&')..e.title(m.f,m.b)..c('HşDÖLX.')
else
e.deny[i..':'..m.d]=B()+60
local C;for I,s in ipairs(S)do if s[1]<0 then C=c(s[2],s[3]);break end end
n=c('ú: ')..e.title(m.f,m.b)..(C and c('HÀiY&')..C or'')..'.'end
a.log(c('Ğ‘'),n)return n
end
function e.sign(d,x,z,A)
local t=e.chance(d,x,z,A)return F.tx(function()e.perm[e.key(d,x,z)]={t=B()+180,d=A}local j=4+aa(r(0,70-t)/6)y.changeApproval(d,-j);k.susp=H(100,k.susp+12)a.err=c('ÀXÃUHĞ“j ÑÄpV@&XÈÅOC-')..j..'%.'
return true
end)end
function e.settle(x,s)local v=p.Cities()[x.cid]local A=_(s and s.d or 1,1,X.districts(v))local c6=X.plan(x.cid)local n=W(x.cid*7+x.id,973,36)for I,b0 in ipairs({'free','field','wood','ruin','house'})do
for O=0,35 do
local J=(A-1)*36+(n+O-1)%36+1
if c6[J].t==b0 then X.own[x.cid]=X.own[x.cid]or{};X.own[x.cid][J]={k='firm',f=x.id};X.touch();return J end
end
end
end
function e.open(d,x,z)local s=e.granted(d,x,z)if not s then return false,c('øïÔJÅOCjÓ.')end
local bO=s.k and e.filterCost(x)or 0
if a.person.cash<ab.FORMATS[x][4]+ab.start(x)+bO then return false,c('ø ')..a.dollars(ab.FORMATS[x][4]+ab.start(x)+bO)..'.'end
local K,g=ab.openNew(d,x,ab.start(x),nil,false,z)if not K then return false,g end
a.person.cash=a.person.cash-bO
e.perm[e.key(d,x,z)]=nil
e.settle(ab.firms[#ab.firms],s)return true
end
local function cS()local d,f=p.S(a.hero),e.pick
local v=d and p.Cities()[d]if not v or v.ghost or not f then a.screen='business';return end
local j=X.districts(v)f.d=_(f.d or j,1,j)local aA=ab.chosenBranch or 1
a.header(c('èÅOC*ÆXDw'),e.title(f.f,aA))local m=e.app
if m then
a.wrap(c('üÃ~JQioV&')..e.title(m.f,m.b)..', '..p.title(p.Cities()[m.c])..c('HúÖ+^NÛ ')..r(1,m.t-B())..'.',90,444,28)
if m.c==d and y.mayorCid~=d then a.btn(8,230,464,62,c('ó=ãìqÑG'),function()e.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,c('úZÊÆO'),function()F.tx(function()e.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local s=e.granted(d,f.f,aA)if s then
a.wrap(c('èÅOCÉ&')..a.Ward.name(d,s.d or 1)..c(', ÿÁ  ')..s.t-B()..c('HşPEfGVßéÑZ]J+FäDuL +Ej ïCfÁ.')..(s.k and c(' ÀEáCÌdÑ„@Ü&ÿÁ ')..a.dollars(e.filterCost(f.f))..'.'or''),90,444,27)
local an=ab.FORMATS[f.f][4]+ab.start(f.f)+(s.k and e.filterCost(f.f)or 0)a.btn(8,260,464,70,c('ú Â· ')..a.dollars(ab.FORMATS[f.f][4]+ab.start(f.f)+(s.k and e.filterCost(f.f)or 0)),function()if a.person.cash<an then ab.credit(an,a.upper(e.title(f.f,aA)),function()return e.open(d,f.f,aA)end);return end
local K,V=e.open(d,f.f,aA)if K then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c('Ğ“CçS'),448,20)local Q=aa(464/j)for i=1,j do
a.btn(8+(i-1)*Q,102,Q-4,54,j==1 and c('Ğ£ ')or a.Ward.name(d,i),function()f.d=i end)
if i==f.d then a.ink(14+(i-1)*Q,148,Q-16,5)end
end
a.btn(8,166,464,54,(f.k and'â— 'or'â—‹ ')..c('óçìÑ„@dt')..a.dollars(e.filterCost(f.f)),function()f.k=not f.k end)local t,S=e.chance(d,f.f,aA,f.d,f.k)a.bar(236,c('Ğ¨'),t,100)
local h=280
for i=1,H(5,#S)do a.bold(16,h,(S[i][1]>0 and'+'or'')..S[i][1],60,19);a.text(80,h,c(S[i][2],S[i][3]),384,19);h=h+28 end
h=432
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c('÷ .')end end end
a.btn(8,h,464,62,c('ÀXÊÆOCt1 F')..a.dollars(e.fee(d)),ae(function()return e.file(d,f.f,aA,f.d,f.k)end))if y.mayorCid==d then
a.btn(8,h+72,464,62,c('ÀXÃÊÒr'),function()
a.confirm(c('ÀXÃÊÒr?'),c('Ğ‘DGFÔj SFTuÑRÓÁKáBHĞ£ÁKXÈÅOFBÑ]ÒÖpŞíÅ.'),function()e.sign(d,f.f,aA,f.d)end,c('À'))
end)else a.btn(8,h+72,464,62,c('ó=ãìqÑG'),function()e.go({k='permit',f=f.f,b=aA,d=f.d})end)end
a.wrap(c('úÖëÁKNÛ XÌ-C+ÍHÀİCfTAÒÔ×JIz^JÚ@Bzõ fJîFAÎILÆ=ÊUANÛ AÎù.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function e.clerk()local O=a.Jobs and a.Jobs.current;return O and O.craftId==16 and O or nil end
function e.office()return y.mayorCid>0 and'mayor'or e.clerk()and'clerk'or nil end
function e.dirty()return e.st=='take'end
local function b9(w)if y.mayorCid>0 then k.susp=_(k.susp+w,0,100)else e.dirt=_(e.dirt+w,0,100)end end
E.ext.dirt=function(I,w)b9(w);return w>0 and c('ú ÑZ]ÒKQ.')or nil end
E.ext.honor=function(I,w)e.honor=e.honor+w end
E.ext.pay=function(I,w)local O=e.clerk();if O then O.weeklyPay=Z(O.weeklyPay*(1+w/100));return c('Ğ– +')..w..'%.'end end
E.add({g_permit={t={'úNsIyWiÕÅ'},x={'Ğ¥ÚÎ@BÁKárVõ +ÍõH÷àX~ÚëÁ qZZHĞ¢ãKÁ^BS.'},
o={{{'ö '},{cash=45,dirt=14,honor=-3},{'Ğ‘áAYËIJHüÅAyZChE=ô.'}},{{'öÊárÛ ZÙ'},{fame=3,honor=2,energy=-5},{'úÚJDNíBZKÑŠP FE*ÉOùñ'}},
{{'ÀDIÁFTR'},{honor=1,stress=2},{'Ğ‘áA×ANÛ +ÍõHĞ¢ãKuZRÅeBLMBzrfÍ.'}}}},g_land={t={'üJY~T'},x={'ØDGÿuÆKSÊò DÁHøATC~ÑZEQKXU^ZæHö CK$90.'},
o={{{'óçìZå'},{cash=90,dirt=24,fame=-3,honor=-4},{'öÎU^TBÛÏH÷ÙiuqV^ğIDS.'}},{{'ö+DBÍE*ÈJO'},{fame=6,honor=3,stress=6},{'ÀiBFÓC[H÷ò DMíG.'}}}},
g_nephew={t={'À'},x={'øMOuÆKŞI*JfrôOTHÀôOuÖDVIB[COàEhÜoV.'},o={{{'ö'},{dirt=6,pay=4,stress=3},{'úÚDKyHĞåDêÙF=ãSFÅJY.'}},
{{'Ğ£DGìÉÇ^Ñpe'},{honor=2,fame=2,stress=5},{'ÀÈs@Aê ØÅHÀôOuDÌ RîsFÔqoOô.'}}}},g_folder={t={'Ğ§ï^D['},x={'ödÃMBÅBBYBrİsAETVrÃ&Ñ„@FFQHöAÑ„@~ZCÉFÆy+Á DKûLêhNÁı.'},
o={{{'ú+DBÃuÆåGz'},function(b,m)e.honor=e.honor+4;local t=m.c or p.S(a.hero);if t and y.mayorCid~=t and e.takes(t)and D(2)==1 then e.ousted(t);return c('ÀfÌBAOrB×ÌBÑJHö jCU×^ÑH')..E.fx(b,{fame=10,stress=10},m)end;return E.fx(b,{fame=6,stress=10},m)end,{'÷İs ğIKyz]TVHĞ¢]ÅÁT.'}},
{{'óÆì[õ'},{cash=70,dirt=20,honor=-4},{'ÀGR^Ñ„@BÃJ@BfVåHóNuJ×.'}},{{'À[ì*É'},{stress=7},{'÷ÅBdÙuBhYÏ.'}}}},
g_black={t={'ÀÃEÛ LÃ'},x={'ûĞœRÁ Y]EorTH$80éErzÓFYCYõKDMÇıHÀQY~áêÛ dûı.'},
o={{{'À[ìeBy'},{cash=-80,stress=6},{'Ğ§NÛ eIyCMAJÃTHÀãÕÇCõ.'}},{{'ø '},{dirt=15,stress=10},{'ÀÃEE×HĞ¢]àELêSõ.'}},
{{'À=OíBòÌIäD'},function(b,m)if b.cash<120 then a.err=c('ø $120.');return false end;b9(-60);e.honor=0;return E.fx(b,{cash=-120,fame=-6,stress=-8},m)end,{'öqfzMBğsRôBBÆD@H÷ÊDMEàñ'}}}},
g_pie={t={'ÀG *LÕWO'},x={'üZ-Äç@ G qpÃW&ûödğ×FÄhıHØÃrLÃMAíÏù.'},
o={{{'èÍìqfÍ'},{mood=12,stress=-8,fame=4},{'ÀG qTDHúÍRğ×CAX p[M.'}},{{'öNÌ&LÓBpÅÿe'},{honor=3,fame=2,mood=-4},{'Ğ£ÏùAÈÍFLZ]poMAÿÁ [ñ'}}}},
})local a6={'g_permit','g_land','g_nephew','g_folder'}function e.ousted(d)e.fell[d]=e.epoch(d)+1
a.log(c('÷'),c('ĞœÑABAŞæ&')..p.title(p.Cities()[d])..c('Hø=^Ñ&')..ai.mayor(p.Cities()[d])..'.')
end
local b8={{'honest',{'Ğ§'},{'øBZZFBWòZHèéBÎùAëêBÉUDFÑrJDÁKXÈÅOFçÜCîsdpoõß.'}},
{'mid',{'üuLSß'},{'÷BhÆSFÔÅVCT^J EÉ.'}},{'take',{'Ğ‘'},{'üõ +Íõ +KeFÔJDÁKiuÅFAB[+OHĞœÑ ÒÖfŞIBäDUCÓOñ'}},
}function e.income(d)local t,O=p.Cities()[d].class or 1,e.clerk();return y.mayorCid==d and 20+t*15 or 4+t*3+(O and O.tier or 1)*4 end
local function cT()local u=e.office()if not u then a.screen='deals';return end
local d=u=='mayor'and y.mayorCid or e.clerk().cid
a.header(c('üRdîïS'),u=='mayor'and c(' Ñ')or e.clerk().posTitle)local h=78
for I,n in ipairs(b8)do
a.card(8,h,464,124,function()F.tx(function()e.st=n[1];return true end)end)if e.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(e.st==n[1]and'â— 'or'â—‹ ')..G(n[2])..(n[1]=='take'and' Â· +'..a.dollars(e.income(d))..c('/')or''),430,21)a.wrap(G(n[3]),h+42,432,23,3)h=h+134
end
local A=u=='mayor'and k.susp or e.dirt
a.bar(h+6,c('÷'),A,100)a.wrap((e.st=='honest'and u=='clerk'and c('şEëB+Í&')..r(1,12-e.honor)..'. 'or'')
..c('ÀãÕéDJ+&')..e.lawWord(d)..c('HĞ§]ÚDGF]DÅCYXKîs.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function b2(b,R)local function ah(n)if R and not R.stopReason then R.stopReason=n end end
for i=#e.trail,1,-1 do
local z=e.trail[i]z.w=z.w-1
if D(1000)<=z.r*10/12 then
table.remove(e.trail,i)if z.h then e.sack[z.c]=(e.sack[z.c]or 0)+1;a.Street.get().cop[z.c]=nil;a.log(c('÷'),c('øMOêLÏùBBAŞæ&')..p.title(p.Cities()[z.c])..'.')
elseif y.mayorCid~=z.c then e.ousted(z.c)end
a.EduLaw.openCase(z.c,c('ş '),z.s,20,7)ah(z.h and c('öŞêË&YMOêLÏùBÏFoqÁK.')or c('öŞêË&ÑAÏFoqÁK.'))
elseif z.w<=0 then table.remove(e.trail,i)end
end
local bL=a.Street.get().cop
for t,g in pairs(bL)do
local cn=e.chiefEra(t)if g==true then bL[t]=cn elseif g~=cn then bL[t]=nil;a.log(c('Àù'),p.title(p.Cities()[t])..c('&U×^YMOuLÏùF')..e.chief(t)..c('Hú çÜ WòÙ ÚhYV.'))end
end
for t,C in pairs(e.roof)do if C.t<=B()or C.e~=e.epoch(t)then e.roof[t]=nil end end
for i,s in pairs(e.perm)do if s.t<=B()then e.perm[i]=nil end end
for i,A in pairs(e.deny)do if A<=B()then e.deny[i]=nil end end
local u=e.office()if not u then e.dirt=r(0,e.dirt-1);e.honor=0;return end
local d=u=='mayor'and y.mayorCid or e.clerk().cid
local dg=0.5+e.law(d)/10
if e.st=='take'then
local j=e.income(d)b.cash=b.cash+j;if R then R.earned=(R.earned or 0)+j end
e.honor=0
if u=='mayor'then k.susp,k.took=H(100,k.susp+3),k.took+j else e.dirt=H(100,e.dirt+3)end
elseif e.st=='honest'then
e.honor=e.honor+1
if u=='mayor'then k.susp=r(0,k.susp-1);if e.honor%2==0 then y.changeApproval(d,1)end
else
e.dirt=r(0,e.dirt-2)if e.honor>=12 then
e.honor=0;local O=e.clerk();O.weeklyPay=Z(O.weeklyPay*1.06);y.addFame(d,4)
a.log(c('÷'),c('Ğ—AÉÌõ îïrë@BM=&')..a.dollars(O.weeklyPay)..c('é+Íõ.'))end
end
else e.dirt=r(0,e.dirt-1)end
if u=='clerk'and e.dirt>8 and D(1000)<=e.dirt*2.2*dg then
a.EduLaw.openCase(d,c('ö'),60+e.dirt*2,30,7)a.Jobs.quit();e.dirt=0
ah(c('ÀGòêYAîsRZ:Rd[eFYYe .'))return
end
if B()>=e.next and p.S(a.hero)==d then
local A=u=='mayor'and k.susp or e.dirt
local i=A>=22 and D(2)==1 and'g_black'or e.st=='honest'and D(4)==1 and'g_pie'or a6[D(#a6)]if i~=e.last and E.push(i,{c=d})then e.last=i;e.next=B()+18+D(16)end
end
end
local function aO(b,R)if e.app and B()>=e.app.t then local n=e.answer();if R and n and not R.stopReason then R.stopReason=n end end
end
local b7={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}F.reg('power',{reset=function()at();e.last=nil end,week_end=b2,day_step=aO,extra=function()local s={};for I,i in ipairs(b7)do s[i]=e[i]end;return s end,
setExtra=function(s)at();for I,i in ipairs(b7)do if s[i]~=nil then e[i]=s[i]end end end,deal_cards=function(aC)if e.app then aC[#aC+1]={c('èÅO&fÖ+^NÛ ')..r(1,e.app.t-B()),function()e.pick={f=e.app.f,d=e.app.d};a.screen='permit'end}end
local u=e.office()if u then local n;for I,g in ipairs(b8)do if g[1]==e.st then n=G(g[2])end end;aC[#aC+1]={c('÷: ')..a.lower(n),a.go('stance')}end
local aS=a.EduLaw.legalCase
if aS and p.S(a.hero)==aS.cid and y.mayorCid~=aS.cid then aC[#aC+1]={c('ØŞIÍENÛ ÑJ'),function()e.go({k='case'})end}end
end,screens={bribe=cP,permit=cS,stance=cT},})
end
do
local a=F.V
local aa,H,r,Z,_=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local c=a.L
local p,N,E,ad=a.World,a.Hero,a.Scene,a.EduLaw
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=E.dice
local af=12345
local function as(ay)af=af%44488*48271-af//44488*3399;if af<=0 then af=af+2147483647 end;af=af-(a.hr or 1)%100003;if af<=0 then af=af+2147483646 end;return af/2147483647*100<ay end
local o={next=40,seen={},msg=nil}
a.Body=o
o.lot=as
function o.die(bJ,bs)local b=a.person
if not b or not b.alive then return end
b.alive,b.health,b.deathCause,b.deathNote=false,0,bJ,bs
ad.checkDeathBio()end
local ao={heart={{'Ğ‘[UCNù'},{'XTFÓKyz'},1.2,25,nil,{'TBBÅ'}},
tb={{'Ğ¢Á'},{'TPF EJ'},2,40,nil,{' Á'}},ulcer={{'Ğ¯ '},{' ÿ'},1.6,45,true,{'ù'}},
tumor={{'ú'},{'VCÛ ëÇ'},4,80,true,{'ù'}},sugar={{'ş'},{'ABËD'},2.6,22,nil,{'WdBV'}},
back={{'Ğ‘[Y~Y'},{'G]hJÌß'},0,15,nil,{'  '}},}o.AIL=ao
local cC={'heart','tb','ulcer','tumor','sugar','back'}local cE={{''},{''},{'Á'}}
function o.yearly(b,i)local m,v=N.age(b),p.city(a.hero)local A=v and v.d or{}local ak,O=b.stress or 0,a.Jobs and a.Jobs.current
if i=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+ak/60)elseif i=='tb'then return(a.year<1950 and 1.1 or 0.25)*((A.clean or 5)<=4 and 1.6 or 1)*(b.housing=='none'and 3 or 1)*(N.trait(b,'lungs')and 2 or 1)*((b.satiety or 60)<35 and 1.6 or 1)
elseif i=='ulcer'then return 0.9*(ak>50 and 2.5 or 1)*((b.satiety or 60)<40 and 2 or 1)elseif i=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((A.clean or 5)<=3 and 1.5 or 1)elseif i=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(O and O.load==3 and 2.5 or 0)end
end
function o.odds(i,n)local h=a.year
if i=='heart'then return 0,h<1950 and 65 or h<1980 and 80 or 93,0
elseif i=='tb'then if h<1946 then return 34-n*6,45,0 end;return 96-n*4,4,0
elseif i=='ulcer'then return h<1945 and 80 or 93,10,h<1930 and 6 or h<1945 and 3 or 1
elseif i=='tumor'then return _(Z(50+(h-1930)*0.5-n*14),8,85),12,(h<1945 and 6 or 2)+n
elseif i=='sugar'then return 0,h<1923 and 35 or 95,0
else return 10,80,0 end
end
function o.find(b,i)for J,g in ipairs(b.ail or{})do if g.k==i then return g,J end end end
local function aR(g)return(g.h or 0)>B()end
function o.catch(b,i)b.ail=b.ail or{};if not o.find(b,i)then b.ail[#b.ail+1]={k=i,s=1};a.dirty=true end end
function o.treat(i)local b,d=a.person,p.S(a.hero)local g,J=o.find(b,i)if not g or not d then return false end
if aR(g)then return false,c('Ğ›OCÿÁ DV.')end
local ak,aJ=ad.localClinicState(d)if ak~='open'then return false,aJ end
local j=o.price(i,g.s)if b.cash<j then return false,c('ø ')..a.dollars(j)..'.'end
if not a.Week.spend(240)then return false,a.err end
return F.tx(function()b.cash=b.cash-j
local ce,cY,cN=o.odds(i,g.s)local C=D(100)if C<=cN then o.die(i,c('úJù~ABäHĞ¥z ÍMRÁFÄÒ.'));return true end
if ao[i][5]then b.energy=r(5,b.energy-40)end
local f=D(100)if f<=ce then table.remove(b.ail,J);o.msg=G(ao[i][1])..c(': .')elseif f<=ce+cY then g.h=B()+182;g.s=r(1,g.s-1);o.msg=G(ao[i][1])..c('&[ÛISËHĞ§NÛ LXAOCYELZS.')
else g.f=B();o.msg=G(ao[i][1])..c('&hLÒHĞœÔLÆ=ÊÿÁ J.')end
a.log(c('Ğ‘ù'),o.msg)return true
end)end
function o.price(i,n)return Z(ao[i][4]*(0.7+n*0.3))end
function o.exam()
local b,d=a.person,p.S(a.hero)if not d then return false,c('öJBÉIZEyjÓ.')end
local ak,aJ=ad.localClinicState(d)if ak~='open'then return false,aJ end
if b.cash<8 then return false,c('ú  $8.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-8;b.exam=B()local j=0
for I,g in ipairs(b.ail or{})do if not g.v then j=j+1;g.v=1 end end
o.msg=j>0 and c('öJ Y@íBZ-ÄpÃMHøB[ÛFEWZGRdhM.')or c('öJ LîMFLDM BTM&ûĞ“XeıHø=EhYÏ.')
return true
end)end
local a4={leg={{'÷áY~U'},7,2},arm={{'÷áY~zT'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“T~JY'},3,1},ribs={{'÷áÇCÁJ'},4,1},
}function o.hurt(b,i,S)local A=a4[i]if b.inj and b.inj.w>=A[2]then return end
b.inj={k=i,w=A[2]}b.health=r(8,b.health-8*A[3]);b.energy=r(5,b.energy-20)a.log(c('Ğ¢'),G(A[1])..'. '..(S or''))return G(A[1])..'. '..(S or'')end
function o.heal()
local b,d=a.person,p.S(a.hero)local f=b.inj
if not f or f.c then return false,c('Ğ¢JrïCQ.')end
if not d then return false,c('öJBÉIZEyjÓ.')end
local ak,aJ=ad.localClinicState(d)
if ak~='open'then return false,aJ end
if b.cash<12 then return false,c('ø $12.')end
if not a.Week.spend(120)then return false,a.err end
return F.tx(function()b.cash=b.cash-12;f.c=1;f.w=r(1,math.ceil(f.w*0.6));o.msg=c('øM@BqBHØÁKDÅCBÛ İ+O.');return true end)
end
local function cG(b,R)local ah
local br=R and R.loadToday
local cv=(b.energy or 50)<30 and 1.6 or 1
local O=a.Jobs and a.Jobs.current
if br and br>=2 and O and as((br==3 and 0.1 or 0.035)*cv*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if D(100)<=4 then return o.die('work',c('÷ÙUuhçU@B=ÅH÷erfD@BÕÒ.'))end
ah=o.hurt(b,({'arm','cut','burn','leg','ribs'})[D(5)],c('÷@İI*+HĞ¦ ÈJR]')..a.dollars(O.weeklyPay)..'.')
b.cash=b.cash+O.weeklyPay
if a.Maim and D(100)<=(br==3 and 7 or 4)then ah=a.Maim.give(b,b.inj and b.inj.k=='burn'and'eye'or b.inj and b.inj.k=='leg'and'leg'or'arm',c('÷ÙUuçU@B*årLF]YÕ.'))or ah end
end
local V,v=a.current(),p.city(a.hero)if(V==12 or V<=2)and a.heat(a.hero)<=2 and as(0.03*cv*(N.age(b)>60 and 2.5 or 1))then
ah=o.hurt(b,D(2)==1 and'leg'or'arm',c('Ğ“[[ÁFÜùFBDeæ.'))end
if not a.Street and v and not v.ghost and v.d and v.d.safe<=4 and as(0.02*(5-v.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if D(100)<=3 then return o.die('crime',c('Ğ¢ÁÇ^ğFwC+ÉÇH÷VPBOàEhÍ.'))end
local j=H(b.cash,10+aa(b.cash*0.15));if j>120 then j=120 end
b.cash=b.cash-j
ah=o.hurt(b,D(2)==1 and'ribs'or'head',c('öq@BBpJB')..a.dollars(j)..'.')
end
if as(0.0006)then
local n=({{'Ğœ[O~Ó@AyNwHÀX Nw]B×.'},{'÷ ÜBM İW^åuÓHĞœ.'},{'Ğ£õFMQFÆXH÷İsBLZ]Æò@Bw.'},{'ÀIpÜBÏW]JUF ëÁRE+.'}})[D(4)]
return o.die('luck',G(n))end
return ah
end
function o.road(cZ)local b=a.person
if not b or not b.alive or a.noEvents then return end
if as(cZ*0.012*(a.year<1960 and 1.3 or 1))then
if D(100)<=14 then o.die('crash',c('ĞœJ~jFDÅÇ^z=HĞ§dçU@ÃIy16:40.'));return end
a.err=o.hurt(b,({'ribs','head','leg','arm'})[D(4)],c('Ğoi~Ejñ'))if a.Maim and D(100)<=7 then a.err=a.Maim.give(b,({'leg','lame','eye','arm'})[D(4)],c('Ğoi~Ejñ'))or a.err end
end
end
function o.ageRisk(b)local m=N.age(b)return m<50 and 0 or H(60,1.5*1.1^(m-55)*(1.7-(b.health or 80)/130))end
function o.risk(b)local S,n={},0
local function Q(j,be,ba)if j>=0.1 then n=n+j;S[#S+1]={j,c(be,ba)}end end
Q(o.ageRisk(b),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')
for I,g in ipairs(b.ail or{})do
if g.v or g.s>=2 then local A=ao[g.k];if A[3]>0 and not aR(g)then Q(g.s==3 and H(90,A[3]*40)or g.s==2 and A[3]*9 or A[3]*2.5,a.lower(G(A[1])),a.lower(G(A[1])))end end
end
local O,v=a.Jobs and a.Jobs.current,p.city(a.hero)if O and(O.load or 1)>=2 then Q((O.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(b.health or 80)<40 then Q((40-b.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(b.illness or 0)>=2 then Q(b.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(b.satiety or 60)<20 then Q(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if b.housing=='none'and not b.tent then Q(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if v and v.d and v.d.safe and v.d.safe<=4 then Q((5-v.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
Q(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(S,function(s,h)return s[1]>h[1]end)return H(99,n),S
end
local function aO(b,R)if not b.alive then return end
if b.inj then b.energy=r(0,b.energy-5*a4[b.inj.k][3])end
for I,g in ipairs(b.ail or{})do if g.s>=2 and not aR(g)then b.energy=r(0,b.energy-(g.s==3 and 10 or 4))end end
if a.noEvents then return end
local n=cG(b,R)if n and R and not R.stopReason then R.stopReason=n end
end
local cz={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function b2(b,R)if not b.alive then return end
local function ah(n)a.log(c('Ğ—'),n);if R and not R.stopReason then R.stopReason=n end end
local f=b.inj
if f then
if not f.c and(f.k=='cut'or f.k=='burn')and as(a.year<1943 and 14 or 6)and(b.illness or 0)<2 then b.illness=2;ah(c('è*wM@HøïeRJ.'))
elseif a.Maim and not f.c and f.k=='cut'and(b.illness or 0)>=2 and as(a.year<1943 and 16 or 5)then ah(a.Maim.give(b,D(2)==1 and'arm'or'leg',c('èrpD@HĞ¥zRJ .'))or'')end
f.w=f.w-1
if f.w<=0 then
b.inj=nil
if not f.c and(f.k=='leg'or f.k=='arm')and D(100)<=30 then
local j=f.k=='leg'and 2 or 3;b.stats[j]=r(1,b.stats[j]-1)ah(G(a4[f.k][1])..c('&GîİIiwH')..N.statNames()[j]..' -1.')else ah(G(a4[f.k][1])..c(': .'))end
end
end
if a.noEvents then return end
if as(o.ageRisk(b)/52)then
return o.die(N.age(b)>=65 and'age'or'heart',N.age(b)>=65 and c('öE+Fyw^LDPHøAD[CDMí+ÕS^ä.')or c('÷NùCçU@İI*XFLsBÈUE.'))
end
for I,i in ipairs(cC)do if not o.find(b,i)and as(o.yearly(b,i)/52)then o.catch(b,i)end end
for I,g in ipairs(b.ail or{})do
local A=ao[g.k]if aR(g)then
elseif g.s==3 then
b.health=r(5,b.health-1)if A[3]>0 and as(A[3])then return o.die(g.k,c('Ğ‘[ÛIA[CoFÔ+YU.'))end
elseif as(g.k=='tumor'and 4 or 1.3)then
g.s=g.s+1;g.v=1
ah(G(A[1])..': '..G(A[2])..'. '..(g.s==3 and c('Ğ­ÄïCÔ~O.')or c('÷ZKLTQßRJ.')))end
end
if B()>=o.next and p.S(a.hero)then
local aE=o.find(b,'heart')local bb={}for I,i in ipairs(cz)do if i=='b_side'and not o.seen[i]and D(4)==1 or i~='b_side'and(not o.seen[i]or B()-o.seen[i]>900)then bb[#bb+1]=i end end
local i=aE and aE.s>=2 and not aR(aE)and D(3)==1 and'b_heart'or bb[1]and bb[D(#bb)]
if i=='b_heart'and not aE and(N.age(b)<48 or D(3)>1)then i=nil end
if not i then o.next=B()+60 elseif E.push(i,{c=p.S(a.hero)})then o.seen[i]=B();o.next=B()+80+D(110)end
end
end
local function bm(m)local ak=m.c and ad.localClinicState(m.c);return ak=='open'end
local function am(bX,bJ,bs,bR,bw)return function(b,m)local j=type(bX)=='function'and bX(b,m)or bX
if D(100)<=j then o.die(bJ,G(bs));return G(bs)end
return E.fx(b,type(bR)=='function'and bR(b,m)or bR,m)..(bw and' '..G(bw)or'')end
end
local function dp(i)return function(b)return o.hurt(b,i)or''end end
E.ext.hurt=function(b,w)return o.hurt(b,w)end
E.add({b_side={t={'ü[ÖJo'},x={'øõ ÆÌÃ&JAOrfAÄwHü rwIDM [ñ'},
o={{{'ö [OùFäqCt$30'},function(b,m)if b.cash<30 and bm(m)then b.cash=0 elseif b.cash>=30 then b.cash=b.cash-30 end
local j=bm(m)and(a.year<1945 and 3 or 1)or 12
if D(100)<=j then o.die('side',c('şEJùBhQ@Eä.'));return''end
b.energy=20;return E.fx(b,{health=-6,stress=6},m)..(bm(m)and c(' ĞeùSHĞ¥z LTM àEyCBs@ pJ.')or c(' Ğ‘[OùdÕ]VFÅM Ñ„PN *åU]D[HÀ=Û.'))end},
{{'Ğ“PêBNO'},am(30,'side',{'Ğ“Pr*eùKhËHĞ­ÄYõKFÄÆ=MFGCFÄÆ=M.'},{health=-20,stress=8},{'úD@HöJBLZ]YMBÑÄÕ]BLÆ@B[CÙuhÍQ.'})}}},
b_heart={t={'Ğ¢ÉIyz'},x={'øAÉOùCz DME+]QHĞ›o~zêïFğ@AXKO.'},o={{{'÷ÉIBÊ*LÒÿIt$20'},function(b,m)b.cash=r(0,b.cash-20);if D(100)<=(bm(m)and(a.year<1960 and 8 or 4)or 18)then o.die('heart',c('óÒÿIMAEÉOùHøCÈMAXÚÑÙ.'));return''end;o.catch(b,'heart');local g=o.find(b,'heart');g.v=1;return E.fx(b,{health=-18,stress=5},m)..c(' úTMH÷NùCğIYENIBS.')end},
{{'şBEoÜ'},am(28,'heart',{'üõ YBypFïCLÁÌ.'},function(b)o.catch(b,'heart');o.find(b,'heart').v=1;return{health=-25}end,{'şBBàÏHĞ£GRÁ ENFÔ.'})}}},
b_gas={t={'÷JÇ^p'},x={'ö åh+KÄBFÄBİsæ]LHĞ¢ôUFL zW^æ.'},o={{{'ÀİVìW'},am(14,'fire',{'Ğ­Ä h.'},{hurt='burn',stress=8},{'Ğ­Ä h=]HĞ‘G^LêV.'})},
{{'úÜIÔB×'},{stress=3,fame=2},{'úTMİFH÷İs ÈÍßFÔCÙ.'}}}},b_river={t={'üiuqÅæ'},x={'ĞœMêÆM@íL XÇ^ÒDHøG DKB=VVHöXA[XY.'},
o={{{'À'},am(function(b)return r(2,12-b.stats[2]-aa(b.energy/20))end,'river',{'ĞœMåRRZÌB*ÒDæH÷Bh×JÃHĞ•EY=KLZR]+Fò+FàEY.'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœÊMB+Íõ U@Ao]G.'})},
{{'üÌIòÁå'},{fame=5,mood=5,energy=-8},{'öNÁê[VPAqVàEJpHĞ¥Q@.'}},{{'óÊGî'},{fame=-3,mood=-8},{'ödBÉIGîHöÙÿ@ Ü.'}}}},
b_mush={t={'Ğ‘PFÅæ'},x={'÷İs ëÁqWri=HúÚLÕSPÔJ×HûĞ¯ ÙæCõ IôıFTM İsFWZGroùQ.'},
o={{{'óìÁ'},am(7,'food',{'÷İsAfTM&ôrJ×^i hÕDMß.'},function(b)if D(3)==1 then b.illness=r(b.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷ TZWREpQPUHóBE.'})},
{{'üJ×RGS'},{satiety=22,mood=5},{'÷İs oSPÔLz@ Mù]RÃT.'}}}},b_dog={t={'Ğ§ï~ÈT'},x={'÷ÈêqU^*ÒCå@AoqAUrBAEÍHè*MeT.'},
o={{{'Ğ£WéwKt$15'},function(b,m)if b.cash<15 then a.err=c('øïÔ$15HĞœÔf~dÆ.');return false end;return E.fx(b,{cash=-15,energy=-10,stress=5},m)end,{'÷juW=H÷ÈåRdğIYÁCMêBğ×]ğXSCÏù.'}},
{{'ÀGIBp'},am(9,'rabies',{'Ğ§NÛ ÎùRdÃMÃIçT*XHĞ‘ELU.'},{hurt='cut'},{'÷ÈêÆDEPAHĞ‘oV.'})}}},
b_roof={t={'ü Á'},x={'üÖGÔ*LåHĞ›ÉOùAÉFÕIÿÁ ÁFáDN ëÁKyVò.'},o={{{'Ğ—MÛIÒ'},am(function(b)return r(1,5-aa(b.stats[3]/2))end,'fall',{'üÜRdLOÏH÷RP WGCLÑŠÁá.'},function(b)return D(12)>b.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'ÀXçìÙ'},{mood=-3},{'ü rÙ J CÑ„O.'}}}},b_bone={t={'Ğ Y~WD'},x={'úsFÿTFBz BÕÌFBTQH÷İsBED[rÆ[õKLìELXñ'},
o={{{'÷ÊED['},am(1,'bone',{'ú LXCL@BÿÁ ÌHóZ]pV@.'},{health=-5,stress=6},{'À= ÈRqpBÙFÄWDIVPAyJÑ„.'})},
{{'ØÉI'},am(5,'bone',{'Ğ¥ WDBhLÒFo]Zñ'},{health=-9,satiety=5},{'ÀGHĞ©åRdq L hoVñ'})}}},
})local function bM()local b=a.person
local C,S=o.risk(b)a.header(c('Ğ—'),a.years(N.age(b))..c(' tsP j~')..N.healthCap(b))a.bar(76,c('Ğ—'),b.health,100)a.bold(16,108,c('Ğ ÃuNVIAX&')..(C<1 and'<1'or tostring(Z(C)))..'%',448,22)
local n=''for i=1,H(4,#S)do n=n..(i>1 and', 'or'')..S[i][2]..' '..(S[i][1]<1 and'<1'or tostring(Z(S[i][1])))end
local h=a.wrap(c('Ğ˜ àEËoVß&')..n..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function ae(aD)return function()local K,V=aD();if not K then a.err=V or c('÷ .')else a.err=o.msg end;o.msg=nil end end
if(b.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,N.illName(b.illness),420,19);a.text(18,h+32,c('ÆDA@B:RJ @BTDw'),420,16);a.bold(446,h+12,'â€º',22,26);h=h+64
end
if b.inj then
a.card(8,h,464,58);a.bold(18,h+6,G(a4[b.inj.k][1]),300,19);a.text(18,h+32,c('pÁKNÛ +Í&')..b.inj.w..(b.inj.c and c(' Â· ')or''),310,16)if not b.inj.c then a.btn(344,h+6,122,46,c('Ğ“ Â· $12'),ae(o.heal))end
h=h+64
end
if a.Maim and p.S(a.hero)then local dm=a.Maim.rows(b,h);if o.msg then a.err=o.msg;o.msg=nil end;h=dm end
local a_=0
for I,g in ipairs(b.ail or{})do
if(g.v or g.s>=2)and h<540 then
a_=a_+1
a.card(8,h,464,58);a.bold(18,h+6,G(ao[g.k][1])..' Â· '..G(cE[g.s]),320,18)
a.text(18,h+32,aR(g)and c('SËFÿÁ +&')..g.h-B()or G(ao[g.k][2]),320,16)if not aR(g)then
a.btn(344,h+6,122,46,c('Ğ›'),function()local t,aE,A=o.odds(g.k,g.s)a.confirm(G(ao[g.k][1]),a.upper(G(ao[g.k][6]))..', '..a.dollars(o.price(g.k,g.s))..c('HöK=ô&')..t..c('%F+K*LX&')..H(100-t,aE)..'%'..(A>0 and c('HĞ ÃuNVI*D[&')..A..'%'or'')..'.',ae(function()return o.treat(g.k)end),c('Ğ›'))
end)end
h=h+64
end
end
if a_==0 and not b.inj and(b.illness or 0)==0 then h=a.wrap(c('ödOàEhDVHĞ­ÄjFÔ+WZÜC[ÛBYMA[Q&JéX DKÆBİf.'),h+6,444,24)+8 end
a.btn(8,610,228,62,c('ú Â· 2 , $8'),ae(o.exam))a.btn(244,610,228,62,c('Ğ‘ù'),a.go('clinic'))if b.exam then a.text(16,582,c('ÀİsO^İf +^Yp&')..B()-b.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
F.reg('body',{reset=function()o.next,o.seen,o.msg=40,{},nil end,day_step=aO,week_end=b2,extra=function()return{n=o.next,l=o.seen,r=af}end,setExtra=function(s)o.next,o.seen,o.msg=s.n or B()+20,type(s.l)=='table'and s.l or{},nil;af=s.r or af end,
screens={body=bM},})
end
