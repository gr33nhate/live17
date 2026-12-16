local E=L17
do
local a=E.V
local ac,I,r,Z,_=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c,W=a.L,a.roll
local p,ah,bg,N,bB,F,bD=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local D=F.dice
local function G(w)return c(w[1],w[2])end
local q={own={},before={},life={},seen={},ruin=nil}a.Past=q
local bI,cc
local function B()return a.elapsed or 0 end
local function as(j)local v=p.Countries()[j];return v and p.title(v)or'?'end
local function bl(b,V,x)return b.sex==2 and x or V end
local bF={{'ALÌõ JOù'},{'AzOê'},{'AÆÓtBLÓÉ'},{'-AÒDPA&J'},{'AÉCÓ'}}
local ao={{'÷J~ÓJT'},{'ÚZÒ^o'},{'ı '},{'Ğ— '}}function q.world()local aH=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bI and cc==aH then return bI end
local P,aF={},p.Countries()local j=#aF
for i=1,4 do
local h=a.base-84+(i-1)*20+W(i,901,13)if W(i,902,100)<=(i==4 and 85 or 72)and j>0 then
local m,y=W(i,903,j),nil
for O=0,j-1 do local s=(m+O+W(i,904,j))%j+1;if s~=m and(not y or aF[m].adj and aF[m].adj[s])then y=s;if aF[m].adj and aF[m].adj[s]then break end end end
local g=I(a.base-1,h+1+W(i,905,5))if h<a.base-1 then P[#P+1]={k='war',y=h,e=g,a=m,b=y,w=y and(W(i,906,2)==1 and m or y)or m,why=W(i,907,#bF)}end
end
end
for i=1,3 do
if W(i,911,100)<=80 then local h=a.base-76+(i-1)*25+W(i,912,18);if h<a.base then P[#P+1]={k='flu',y=h,e=I(a.base-1,h+W(i,913,2)-1),nm=W(i,914,#ao)}end end
if W(i,915,100)<=70 then local h=a.base-70+(i-1)*24+W(i,916,16);if h<a.base then P[#P+1]={k='slump',y=h,e=I(a.base-1,h+1+W(i,917,3))}end end
end
for v=1,j do
for i=1,2 do if W(v*10+i,921,100)<=45 then local h=a.base-66+(i-1)*32+W(v*10+i,922,26);if h<a.base then P[#P+1]={k='hunger',y=h,e=h,a=v}end end end
end
table.sort(P,function(s,h)if s.y==h.y then return s.k<h.k end;return s.y<h.y end)bI,cc=P,aH
return P
end
local function dc(g)return g.y==g.e and tostring(g.y)or g.y..'-'..g.e end
function q.eventText(g)if g.k=='war'then
if not g.b then return c('Ğ“JÕTRYF')..as(g.a)end
return c('ö: ')..as(g.a)..c('  ')..as(g.b)..', '..G(bF[g.why or 1])..c('HÀÖu*')..as(g.w)elseif g.k=='flu'then return G(ao[g.nm])..c('FÑREô DJY')
elseif g.k=='slump'then return c('ĞœG[^oÄFpXfîß')end
return c('øG^BdXF')..as(g.a)end
local function az(g,v)return g.k=='war'and(g.a==v or g.b==v)or g.k=='hunger'and g.a==v or g.k=='flu'or g.k=='slump'end
function q.recentWar(v,dl)local a5
for H,aQ in ipairs({q.world(),q.own})do for H,g in ipairs(aQ)do if g.k=='war'and az(g,v)and a.year-g.e<=dl then a5=g end end end
return a5
end
local b3={war={'Ğ¤GKÆÁ NÜ dè eHĞ¦P İ LBjDMFLÈ&SP^jïÌÊ.'},
quake={'Ğ—UôOC@IñGwôåHĞ£îBJF=WEDh BFÃéL.'},fire={'Ú Á KÊAwÊqGCZFLìjÁŞéÇåH÷dPECUB+Ï.'},
flood={'ÀiqÆMEVõHöXAAA=Îõ B=AOOCÓùRÅCrÏä.'},}local cy={war={''},quake={''},fire={' '},flood={'ÆİtiÉ'}}
function q.makeRuin(d)local u=p.Cities()[d]local b1=q.recentWar(u.country,9)local i=b1 and'war'or({'quake','fire','flood'})[W(d,931,3)]q.ruin={cid=d,k=i,y=b1 and b1.e or a.base-1,n=u.pop}local az=#q.before+1;while az>1 and q.before[az-1][1]>q.ruin.y do az=az-1 end
table.insert(q.before,az,{q.ruin.y,p.title(u)..': '..G(b3[i])})u.basePop=u.basePop or u.pop
u.live=r(60,ac(u.pop*0.42));u.children,u.seniors=nil,nil
end
function q.ruinText(d)local C=q.ruin
if not C or C.cid~=d or q.ruinLevel(d)<=0 then return nil end
return G(cy[C.k])..', '..C.y,G(b3[C.k])..c(' şEufÍI@B')..a.num(C.n)..c(' .')end
function q.ruinLevel(d)for H,V in ipairs(bD.mods)do if V.cid==d and V.ruin and V.left>0 then return ac(100*V.left/V.total)end end
return 0
end
local function c8(u,z)local X=q.ruinLevel(u.id or 0)if X<=0 or u.ghost then return end
for i,T in pairs(u.services)do
local cZ=i==1 and X<85 or i==10 or i==4 and X<70 or i==3 and X<55 or i==16 or X<25
ah.setOpen(u,i,cZ and r(1,T.open-ac(T.open*X/130))or 0)
end
end
local cD={{1,{''},1},{2,{'tV^àDNW'},1},{3,{'ÍÇéàDNW'},1},{4,{''},1},{5,{'qdáJ'},1},{5,{'ÿ'},1},{6,{'OW]BàY'},1,1905},{7,{' õ'},1},{7,{'qáñÿT'},1},
{8,{'tLCB&WV][Ç'},1},{9,{' '},1},{9,{'JVW]riW'},1},{10,{'[OW]BÑ„YÿW'},1},{11,{'UXéWZÇ'},2},{12,{'OÙGéyOù'},1},{12,{'Ñ„'},3},{13,{'SPéN='},2},{14,{'ÄÇ]qVÙo'},2},
{15,{'tdèW^U'},2},{16,{'tJFàBBQ'},2},{17,{'ÏÁG]&ÓO'},1,1910,1},{18,{'XÆXW'},1,1900,1},{19,{'Ñ„Á'},1,1925,1},{20,{'&åjDy['},1},{20,{'tT=F&rÁ V'},1},{21,{'&DG'},1},{23,{' Ñ„Ñ„'},1,1895},
{25,{'ÙÁG]B&e'},1},{26,{'&İùW^X'},1,1800,1},{22,{'&ÒÄSPV]ùhÇ'},3,1965},}local bA={village={fam=1,only=1,who={''},jobs={{8,{'tLCB&WV][Ç'}},{4,{'iOW]Eñu'}}}},
lame={fam=3,unfit=1,child={9,{'Ğ£M{a} rÈHøAGÊF×L-[.'}}},face={fam=3,last={2,{'Úé+Hö=BLu{}FÓùEDBjP.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'&pXFqó'}},{6,{'BàYéù'}}},last={1,{'ıPIKpXWçàHöJ YÄM ûOI[ü BLNÌ e.'}}},
deaf={unfit=1,jobs={{7,{'qáñÿT'}}},child={6,{'ÚCdBÆM HĞœ DM FMùfDMB=.'}}},debt={fam=1,noDad=1,last={0,{'Ğ£N iùHúDMÄIÑ„@Fe~AB$180 +.'}}},
prison={stop=3,last={2,{'÷HşAXAAÇÁWFSM{a} ê* Ù]4112.'}}},heir={last={0,{'ÀÄEKVÙo*[õèY~Áìä@A+Hú ÁCJCjM{a}.'}}},
refugee={last={0,{'Ğ“JOùAVõFXÛP &[ rñô+H÷u LïÌ Yp.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'÷ÄMB áDHĞ¨PIä@FLBpJÓ.'}}},
sailor={fam=2,jobs={{26,{'QGñ]&ûĞ§ü'}},{6,{'tàV]iÎOBûĞ§êü'}}},last={0,{'ûĞ§åü ÄMB&NHöÅCrWà+.'}}},
outcast={fam=3,edu=3,who={'Ñ„'},jobs={{16,{'LÁÉ]ôUÁ]Êd[SPVçÖÿÅe'}},{11,{'tWZCiù*LÄFSFÖu'}}},last={0,{'÷ñAriù]BdDHØÿOCòÄMBEÍNÙ.'}}},
artist={fam=1,jobs={{5,{'ÀÄM{a}RÍBBWJù'},0,1},{5,{'ãÄM{a} áBECWê'},0,1}},last={1,{'ıuS pJ õ TqA+é$12.'}}},
exile={fam=2,edu=3,jobs={{13,{'SP]ÈÍVD'}},{15,{'tUFWÈìEJe'}}},last={0,{'ú&DQFXÛFXÛóXHöMBAJOù.'}}},
farmer={fam=1,who={''},jobs={{8,{'&[^CÅCr+'}}},last={1,{'Ğ£N uHúDMÄILFWGABpÊYé.'}}},
}local b5={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function q.noDad(aG)return bA[aG]and bA[aG].noDad~=nil end
function q.compose(b,d,aG)local av,b_,o=aG=='plain',aG=='soldier',bA[aG]or{}
if o.fam then b.familyTier=o.fam end
if o.only then b.edu=o.only elseif o.edu or b.familyTier==3 then b.edu=r(o.edu or 2,b.edu or 1)end
q.before,b.vet,b.noDad={},nil,nil
local P=q.before
local bU=p.Cities()[b.home]local aF=bU.country
local M=b.birthY
local c9=M*13+(b.day or 1)*31+(b.m or 7)*7+b.stats[1]*3+b.stats[4]+(a.hr or 1)%997
local i=0
local function C(j)i=i+1;return W(c9+i*17,940+i%37,j)end
local function L(h,bc,a8)P[#P+1]={h,c(bc,a8)}end
local Q=bl(b,'','Ğ°')local function T(V,x)return bl(b,V,x)end
local ch=b.familyTier or 2
local bw=ch==1 and({{''},{'zìBJê'},{'Á'}})[C(3)]or ch==2 and({{''},{'ù'},{''},{'àOä'}})[C(4)]or({{''},{'ÊÎùAàY'},{''}})[C(3)]
bw=o.who or bw
L(M,'Ğ Ğ¾Ğ´Ğ¸Ğ»'..T('ÑÑ','Ğ°ÑÑŒ')..' Ğ² Ğ³. '..p.title(bU)..', Ğ² ÑĞµĞ¼ÑŒĞµ '..G(bw)..'.','Born in '..p.title(bU)..', the child of '..tostring(bw[2])..'.')local aS,aO,au,aV=o.orphan~=nil,false,nil,nil
local aZ=0
local function bs(w)local n=G(w);if a.ru then n=n:gsub('{a}',Q):gsub('{Ğ¸Ğ¼}',T('Ğ¸Ğ¼','ĞµĞ¹'))end;return n end
if o.child then P[#P+1]={M+o.child[1],bs(o.child[2])}end
if aS then L(M+7,'Ğ Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹ Ğ½Ğµ ÑÑ‚Ğ°Ğ»Ğ¾. Ğ¡ ÑĞµÑÑ‚Ñ€Ğ¾Ğ¹ Ñ€Ğ°Ğ·Ğ²ĞµĞ»Ğ¸ Ğ¿Ğ¾ Ñ€Ğ°Ğ·Ğ½Ñ‹Ğ¼ Ğ¿Ñ€Ğ¸ÑÑ‚Ğ°Ğ¼.','The parents were gone. The sister was sent to another orphanage.')end
local aQ={}for H,g in ipairs(q.world())do if az(g,aF)and g.e>=M and g.y<a.year then aQ[#aQ+1]=g end end
local function c1(g)return g.k=='war'and g.b~=nil and g.w~=aF end
local cp=false
local function co(h)if cp then return end
cp=true
if(b.edu or 1)>=2 then L(I(h,M+16),'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..Q..' ÑˆĞºĞ¾Ğ»Ñƒ.','Finished school.')else L(I(h,M+12),'Ğ¨ĞºĞ¾Ğ»Ñƒ Ğ¿Ñ€Ğ¸Ñˆ'..'Ğ»Ğ¾ÑÑŒ Ğ±Ñ€Ğ¾ÑĞ¸Ñ‚ÑŒ: Ğ½Ğ°Ğ´Ğ¾ Ğ±Ñ‹Ğ»Ğ¾ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ñ‚ÑŒ.','Had to leave school and work.')end
end
local function dg(g,ap)aO=true
local n,x=r(g.y,M+18),g.e
au,aV=n,x
local aA=C(5)if b.sex==2 and aA<=2 then aA=3 end
local aw=({{' '},{''},{''},{'BàY BÏZJ'},{''}})[aA]
if b.sex==2 and aA==3 then aw={'uÅG'}end
if(b.edu or 1)>=3 and not o.edu and n<=M+22 and C(100)<=70 then
b.edu=2
L(n,'Ğ£Ñ‡Ğ¸Ğ»'..T('ÑÑ','Ğ°ÑÑŒ')..' Ğ² ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ğ¾Ğ¹Ğ½Ğ° Ğ½Ğµ Ğ´Ğ°Ğ»Ğ° Ğ·Ğ°ĞºĞ¾Ğ½Ñ‡Ğ¸Ñ‚ÑŒ: Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..G(aw)..'.','Was at college, but the war cut it short: the front, '..tostring(aw[2])..'.')
else L(n,'Ğ’Ğ¾Ğ¹Ğ½Ğ°: '..as(g.a)..(g.b and' Ğ¸ '..as(g.b)or'')..'. Ğ£Ñˆ'..T('Ñ‘Ğ»','Ğ»Ğ°')..' Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..G(aw)..'.','War: '..as(g.a)..(g.b and' and '..as(g.b)or'')..'. Went to the front, '..tostring(aw[2])..'.')end
local bf=r(1,x-n+1)N.gainCraft(b,24,I(46,16+bf*6+(aA==2 and 8 or 0)))
if aA==3 then N.gainCraft(b,12,14)elseif aA==4 then N.gainCraft(b,6,12);N.gainCraft(b,19,12)elseif aA==5 then N.gainCraft(b,17,14)end
b.stats[2]=I(10,b.stats[2]+1)local am=b_ and 60 or C(100)if am<=28 then
L(I(x,n+1),'Ğ Ğ°Ğ½ĞµĞ½Ğ¸Ğµ. Ğ§ĞµÑ‚Ñ‹Ñ€Ğµ Ğ¼ĞµÑÑÑ†Ğ° Ğ² Ğ³Ğ¾ÑĞ¿Ğ¸Ñ‚Ğ°Ğ»Ğµ, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ ÑĞ½Ğ¾Ğ²Ğ° ÑÑ‚Ñ€Ğ¾Ğ¹.','Wounded. Four months in hospital, then back to the ranks.');if av then b.health=84 end
elseif am<=38 and av then
L(I(x,n+1),'ĞšĞ¾Ğ½Ñ‚ÑƒĞ·Ğ¸Ñ Ğ¿Ğ¾Ğ´ Ğ¾Ğ±ÑÑ‚Ñ€ĞµĞ»Ğ¾Ğ¼. Ğ¡ Ñ‚ĞµÑ… Ğ¿Ğ¾Ñ€ Ğ¿Ğ»Ğ¾Ñ…Ğ¾ ÑĞ¿Ğ¸Ñ‚'..T('ÑÑ','ÑÑ')..'.','Shell shock under fire. Sleep has been poor since.');b.traits.shell=true;b.stress=26
elseif am<=44 and av then
L(I(x,n+1),'ĞÑĞºĞ¾Ğ»Ğ¾Ğº Ğ² ĞºĞ¾Ğ»ĞµĞ½Ğµ. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¾Ğ²Ğ°Ğ»Ğ¸, Ñ…Ñ€Ğ¾Ğ¼Ğ¾Ñ‚Ğ° Ğ¾ÑÑ‚Ğ°Ğ»Ğ°ÑÑŒ.','A splinter in the knee. Discharged with a limp.');b.traits.lame=true
end
local cv=not c1(g)local aX=C(100)<=24+(aA==2 and 14 or 0)b.vet={y=x,w=cv and 1 or 0,m=aX and 1 or 0}if cv then L(x,'ĞŸĞ¾Ğ±ĞµĞ´Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..T('ÑÑ','Ğ°ÑÑŒ')..(aX and' Ñ Ğ¼ĞµĞ´Ğ°Ğ»ÑŒÑ: Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²Ğ°ÑÑ‚ÑÑ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼Ğ¸.'or' Ğ´Ğ¾Ğ¼Ğ¾Ğ¹: Ğ²ĞµÑ‚ĞµÑ€Ğ°Ğ½Ğ¾Ğ² Ğ·Ğ´ĞµÑÑŒ ÑƒĞ²Ğ°Ğ¶Ğ°ÑÑ‚.'),'Victory. Came home'..(aX and' with a medal: people greet you first.'or': veterans are respected here.'))
else L(x,'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾Ğ¸Ğ³Ñ€Ğ°Ğ½Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..T('ÑÑ','Ğ°ÑÑŒ')..' Ñ‚Ğ¸Ñ…Ğ¾: Ğ¾ Ñ„Ñ€Ğ¾Ğ½Ñ‚Ğµ Ğ·Ğ´ĞµÑÑŒ Ğ½Ğµ ÑĞ¿Ñ€Ğ°ÑˆĞ¸Ğ²Ğ°ÑÑ‚. ĞĞ¾ ÑÑ‚Ñ€ĞµĞ»ÑÑ‚ÑŒ Ğ¸ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ñ‚ÑŒ Ğ½Ğ°ÑƒÑ‡'..T('Ğ¸Ğ»ÑÑ','Ğ¸Ğ»Ğ°ÑÑŒ')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for H,g in ipairs(aQ)do
local ap=g.y-M
local b9=g.e-M
if g.k=='war'then
local aK=b.familyTier==3
if b9<16 then
local f=C(100)if aK and(f>40 or not av)then L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ¾ÑĞ»ÑŒ Ğ·Ğ°ĞºĞ¾Ğ»Ğ¾Ñ‚Ğ¸Ğ»Ğ¸ Ğ´Ğ¾ÑĞºĞ°Ğ¼Ğ¸ Ğ¸ Ğ³Ğ¾Ğ´ Ğ¶Ğ¸Ğ»Ğ¸ Ğ½Ğ° Ğ´Ğ°Ñ‡Ğµ.','War. The piano was boarded up and the family spent a year in the country.')
elseif av and f<=12 and not aS then
aS=true;L(r(M,g.y),'Ğ’ Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ğ¾Ğ³Ğ¸Ğ±Ğ»Ğ¸ Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»Ğ¸. Ğ”Ğ°Ğ»ÑŒÑˆĞµ Ğ´ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼.','Both parents were killed in the war. Then came the orphanage.')elseif av and f<=40 then L(r(M,g.y),'ĞÑ‚ĞµÑ† ÑƒÑˆÑ‘Ğ» Ğ½Ğ° Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¸ Ğ½Ğµ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ. ĞœĞ°Ñ‚ÑŒ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»Ğ° Ğ² Ğ´Ğ²Ğµ ÑĞ¼ĞµĞ½Ñ‹.','Father went to war and never returned. Mother worked two shifts.');b.noDad=true;b.familyTier=r(1,b.familyTier-1)
elseif f<=70 then L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ­Ğ²Ğ°ĞºÑƒĞ°Ñ†Ğ¸Ñ, Ñ‡ÑƒĞ¶Ğ¾Ğ¹ Ğ´Ğ²Ğ¾Ñ€, Ñ…Ğ»ĞµĞ± Ğ¿Ğ¾ ĞºĞ°Ñ€Ñ‚Ğ¾Ñ‡ĞºĞ°Ğ¼.','War. Evacuation, a strange yard, bread on coupons.');b.stats[2]=I(10,b.stats[2]+1)else L(r(M+1,g.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾ÑˆĞ»Ğ° ÑÑ‚Ğ¾Ñ€Ğ¾Ğ½Ğ¾Ğ¹, Ğ½Ğ¾ Ğ¸Ğ³Ñ€ÑƒÑˆĞºĞ¸ Ğ±Ñ‹Ğ»Ğ¸ Ğ¸Ğ· Ğ³Ğ¸Ğ»ÑŒĞ·.','The war passed at a distance, but the toys were shell cases.')end
elseif not aO and b9>=18 and ap<=42 and b.age>g.e-M-1 then
co(g.y)local f=b_ and(g.e>=a.year-3 and 1 or 75)or C(100)if o.unfit then L(r(g.y,M+18),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¸Ñ Ğ¿Ğ¾ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°, Ğ²Ğ·Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ° Ğ¸ Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ²Ğ·ÑĞ»Ğ°.','War. The medical board looked, sighed and did not send you to the front.')
elseif f<=(b.sex==2 and 38 or 62)then dg(g,ap)elseif aK and f<=88 then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ğ²Ğµ'..T('Ğ»','Ğ»Ğ°')..' Ğ² Ğ¾Ñ‚Ğ´ĞµĞ»Ğµ ÑĞ½Ğ°Ğ±Ğ¶ĞµĞ½Ğ¸Ñ: Ğ±ÑƒĞ¼Ğ°Ğ³Ğ¸, Ğ¿ĞµÑ‡Ğ°Ñ‚Ğ¸ Ğ¸ Ñ‡ÑƒĞ¶Ğ¸Ğµ ÑĞ°Ğ¿Ğ¾Ğ³Ğ¸.','Spent the war in the supply office: papers, stamps and other people\'s boots.');N.gainCraft(b,11,14)
elseif aK then L(r(g.y,M+18),'ĞĞ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ¿Ğ¾Ğ¿Ğ°Ğ»'..Q..': ÑĞµĞ¼ĞµĞ¹Ğ½Ñ‹Ğ¹ Ğ²Ñ€Ğ°Ñ‡ Ğ½Ğ°ÑˆÑ‘Ğ» Ğ¿Ğ»Ğ¾ÑĞºĞ¾ÑÑ‚Ğ¾Ğ¿Ğ¸Ğµ ÑÑ€Ğ°Ğ·Ñƒ Ñ‚Ñ€Ñ‘Ñ… ÑÑ‚ĞµĞ¿ĞµĞ½ĞµĞ¹.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif f<=88 and o.jobs then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ñ‹ Ğ¿Ñ€Ğ¸Ğ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ, Ğ»ÑĞ´ĞµĞ¹ ÑƒĞ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ.','War. More work and fewer people to do it.')
elseif f<=88 then L(r(g.y,M+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..Q..' Ğ½Ğ° Ğ·Ğ°Ğ²Ğ¾Ğ´Ğµ: Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ñ‡Ğ°ÑĞ¾Ğ² Ñƒ ÑÑ‚Ğ°Ğ½ĞºĞ°.','Spent the war in a factory: twelve hours a day at the machine.');N.gainCraft(b,3,16);b.stress=18
else L(r(g.y,M+18),'ĞÑ‚ Ğ¿Ñ€Ğ¸Ğ·Ñ‹Ğ²Ğ° ÑĞºÑ€Ñ‹Ğ»'..T('ÑÑ','Ğ°ÑÑŒ')..' Ñƒ Ğ»ĞµÑĞ¾Ñ€ÑƒĞ±Ğ¾Ğ². ĞĞ± ÑÑ‚Ğ¾Ğ¼ Ğ½Ğµ Ñ€Ğ°ÑÑĞºĞ°Ğ·Ñ‹Ğ²Ğ°ĞµÑ‚.','Hid from the draft with lumberjacks. Does not talk about it.');N.gainCraft(b,4,14)end
elseif not aO and ap>17 then L(g.y,'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ”ĞµĞ¶ÑƒÑ€ÑÑ‚Ğ²Ğ° Ğ½Ğ° ĞºÑ€Ñ‹ÑˆĞ°Ñ…, Ğ¿Ğ¸ÑÑŒĞ¼Ğ° Ğ¸ Ğ¾Ñ‡ĞµÑ€ĞµĞ´Ğ¸.','War. Night watches on the roofs, letters and queues.')elseif not aO and aK then L(r(g.y,M+14),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ£Ñ€Ğ¾ĞºĞ¸ Ğ¿ĞµÑ€ĞµĞ½ĞµÑĞ»Ğ¸ Ğ² Ğ¿Ğ¾Ğ´Ğ²Ğ°Ğ», Ğ´Ğ¸ĞºÑ‚Ğ°Ğ½Ñ‚Ñ‹ Ğ¿Ğ¸ÑĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ğ´ ÑĞ¸Ñ€ĞµĞ½Ñƒ.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not aO then L(r(g.y,M+14),'Ğ’Ğ¾ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´, Ğ½Ğ¾Ñ€Ğ¼Ğ° Ğ²Ğ·Ñ€Ğ¾ÑĞ»Ğ¾Ğ³Ğ¾ Ğ¸ Ğ¿Ğ°Ñ‘Ğº Ğ¿Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ĞºĞ°.','A war plant: an adult quota and a teenager\'s ration.');N.gainCraft(b,3,8)end
elseif g.k=='flu'then
local f=C(100)if ap<=15 and av and f<=26 and not aS then aS=true;L(r(M+1,g.y),G(ao[g.nm])..' ÑƒĞ½ĞµÑĞ»Ğ° Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹. Ğ”ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼, ĞºĞ¾Ğ¹ĞºĞ° Ñƒ Ğ¾ĞºĞ½Ğ°.',G(ao[g.nm])..' took both parents. An orphanage, a bed by the window.')
elseif f<=50 and av and f>42 then L(r(M+1,g.y),G(ao[g.nm])..': Ğ±Ğ¾Ğ»ĞµĞ»'..Q..' Ñ‚ÑĞ¶ĞµĞ»Ğ¾, Ğ»Ñ‘Ğ³ĞºĞ¸Ğµ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ ÑĞ»Ğ°Ğ±Ñ‹Ğ¼Ğ¸.',G(ao[g.nm])..': a hard illness that left weak lungs.');b.traits.lungs=true
elseif f<=75 and ap>17 then L(r(M+1,g.y),G(ao[g.nm])..'. ĞŸĞ¾Ğ²ÑĞ·ĞºĞ¸, Ğ¿ÑƒÑÑ‚Ñ‹Ğµ ÑƒĞ»Ğ¸Ñ†Ñ‹, Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ° Ñ‡ĞµÑ€ĞµĞ· Ğ´ĞµĞ½ÑŒ.',G(ao[g.nm])..'. Masks, empty streets, work every other day.')
elseif f<=75 then L(r(M+1,g.y),G(ao[g.nm])..'. ĞŸĞ¾Ğ»Ğ³Ğ¾Ğ´Ğ° Ğ±ĞµĞ· ÑˆĞºĞ¾Ğ»Ñ‹ Ğ¸ Ğ³Ğ¾ÑÑ‚ĞµĞ¹.',G(ao[g.nm])..'. Half a year without school or visitors.')elseif ap>=16 then L(g.y,G(ao[g.nm])..': Ğ¿Ğ¾Ğ¼Ğ¾Ğ³Ğ°Ğ»'..Q..' Ğ² Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğµ, Ğ½Ğ¾ÑĞ¸Ğ»'..Q..' Ğ²Ñ‘Ğ´Ñ€Ğ° Ğ¸ Ğ¿Ğ¸ÑÑŒĞ¼Ğ°.',G(ao[g.nm])..': helped in the hospital, carrying buckets and letters.');N.gainCraft(b,12,10)end
elseif g.k=='slump'then
if ap<=16 and av and C(100)<=55 then L(r(M+1,g.y),'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ: Ğ¾Ñ‚ĞµÑ† Ğ¿Ğ¾Ñ‚ĞµÑ€ÑĞ» Ğ¼ĞµÑÑ‚Ğ¾, Ğ¼ĞµĞ±ĞµĞ»ÑŒ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»Ğ¸.','The crisis: father lost his job and the furniture was sold.');b.familyTier=r(1,b.familyTier-1)elseif ap>16 and aZ>=1 then aZ=aZ+1;if aZ==2 then L(g.y,'ĞĞ¿ÑÑ‚ÑŒ ĞºÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ¡Ğ±ĞµÑ€ĞµĞ¶ĞµĞ½Ğ¸Ñ ÑĞ³Ğ¾Ñ€ĞµĞ»Ğ¸ Ğ·Ğ° Ğ¼ĞµÑÑÑ†, Ñ€ÑƒĞºĞ¸ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif ap>16 and b.familyTier==3 then aZ=1;L(g.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. ĞÑ‚ĞµÑ† Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ» '..(g.y<1920 and'Ğ²Ñ‚Ğ¾Ñ€Ğ¾Ğ¹ ÑĞºĞ¸Ğ¿Ğ°Ğ¶'or'Ğ²Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñƒ')..' Ğ¸ Ğ½ĞµĞ´ĞµĞ»Ñ Ğ½Ğ¸ Ñ ĞºĞµĞ¼ Ğ½Ğµ Ñ€Ğ°Ğ·Ğ³Ğ¾Ğ²Ğ°Ñ€Ğ¸Ğ²Ğ°Ğ».','The crisis. Father sold the second '..(g.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif ap>16 then aZ=1;L(g.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ‘Ñ€Ğ°Ğ»'..T('ÑÑ','Ğ°ÑÑŒ')..' Ğ·Ğ° Ğ»ÑĞ±ÑƒÑ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ: Ñ€Ğ°Ğ·Ğ³Ñ€ÑƒĞ·ĞºĞ°, Ğ³Ğ°Ğ·ĞµÑ‚Ñ‹, Ğ´Ğ²Ğ¾Ñ€.','The crisis. Took any work: unloading, newspapers, yards.');N.gainCraft(b,10,8)end
elseif g.k=='hunger'and C(100)<=70 then
if b.familyTier==3 then L(r(M+1,g.y),'ĞĞµÑƒÑ€Ğ¾Ğ¶Ğ°Ğ¹. Ğš Ğ¾Ğ±ĞµĞ´Ñƒ Ğ¿Ğ¾Ğ´Ğ°Ğ²Ğ°Ğ»Ğ¸ ÑĞµÑ€Ñ‹Ğ¹ Ñ…Ğ»ĞµĞ± Ğ¸ Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ²Ğ¸Ğ´, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°Ğº Ğ¼Ğ¾Ğ´Ğ½Ğ¾.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif b.familyTier==2 then L(r(M+1,g.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ¥Ğ»ĞµĞ± Ñ€ĞµĞ·Ğ°Ğ»Ğ¸ Ğ½Ğ¸Ñ‚ĞºĞ¾Ğ¹, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ½Ğµ Ğ±Ñ‹Ğ»Ğ¾ ĞºÑ€Ğ¾ÑˆĞµĞº.','A hungry year. Bread was cut with a thread to save the crumbs.')else L(r(M+1,g.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ’Ğ°Ñ€Ğ¸Ğ»Ğ¸ Ğ»ĞµĞ±ĞµĞ´Ñƒ Ğ¸ Ğ±ĞµÑ€ĞµĞ³Ğ»Ğ¸ ÑĞ¾Ğ»ÑŒ.','A hungry year. Goosefoot soup, and salt was precious.')end
if ap<=14 and b.familyTier<3 then b.stats[1]=r(2,b.stats[1]-1);b.stats[2]=I(10,b.stats[2]+1)end
end
end
if M+16<a.year then co(M+16)end
if b_ and not aO then
au,aV=a.year-2,a.year-1
L(a.year-2,'ĞŸĞ¾Ğ³Ñ€Ğ°Ğ½Ğ¸Ñ‡Ğ½Ğ°Ñ Ğ²Ğ¾Ğ¹Ğ½Ğ°. Ğ’ Ğ³Ğ°Ğ·ĞµÑ‚Ğ°Ñ… Ğ¾ Ğ½ĞµĞ¹ Ñ‚Ñ€Ğ¸ ÑÑ‚Ñ€Ğ¾ĞºĞ¸, Ğ²Ğ°Ğ¼ Ñ…Ğ²Ğ°Ñ‚Ğ¸Ğ»Ğ¾ Ğ½Ğ° Ğ²ÑÑ Ğ¶Ğ¸Ğ·Ğ½ÑŒ.','A border war. Three lines in the papers, enough for a lifetime.');N.gainCraft(b,24,24)
elseif b.age>=20 and not aO and not o.unfit and not aS and b.sex~=2 and C(100)<=45 then L(M+19,'ĞÑ‚ÑĞ»ÑƒĞ¶Ğ¸Ğ» ÑÑ€Ğ¾Ñ‡Ğ½ÑƒÑ: ĞºĞ°Ñ€Ğ°ÑƒĞ»Ñ‹, ĞºĞ°Ñ€Ñ‚Ğ¾ÑˆĞºĞ°, ÑÑ‚Ñ€ĞµĞ»ÑŒĞ±Ñ‹.','Served his term: guard duty, potatoes, target practice.');N.gainCraft(b,24,10)end
local aW=M+((b.edu or 1)>=4 and 22 or 19)
if au and au<=aW and aV>=M+17 then aW=I(a.year-1,r(aW,aV+2))end
if(b.edu or 1)>=4 then L(aW,'Ğ”Ğ¸Ğ¿Ğ»Ğ¾Ğ¼ ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚Ğ°.','A university degree.')elseif b.edu==3 then L(aW,'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..Q..' ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶.','Finished college.')end
if aS then
b.noKin,b.familyTier=true,1
b.edu=I(b.edu or 1,2)b.stats[2]=I(10,b.stats[2]+1)if C(100)<=45 then L(M+15,'Ğ£Ğ»Ğ¸Ñ‡Ğ½Ğ°Ñ ĞºĞ¾Ğ¼Ğ¿Ğ°Ğ½Ğ¸Ñ: Ğ½Ğ°ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ²Ğ°Ñ‚ÑŒ Ñ‡ÑƒĞ¶Ğ¸Ğµ Ğ·Ğ°Ğ¼ĞºĞ¸ Ğ¸ Ğ´ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ÑĞ·Ñ‹Ğº Ğ·Ğ° Ğ·ÑƒĞ±Ğ°Ğ¼Ğ¸.','A street gang taught how to open locks and keep quiet.');N.gainCraft(b,24,6);N.gainCraft(b,3,6)end
b.cash=12+C(14)if b.housing=='relatives'then b.housing,b.homeCid='none',0 end
elseif av and b.familyTier==1 and b.cash>24 then b.cash=14+C(10)end
local h=b.edu>=3 and aW+1 or M+16
local af,bn={},a.year-(o.stop or 0)for H,f in ipairs(o.jobs or{})do af[#af+1]=f end
if not o.jobs then for H,f in ipairs(cD)do if not(b.familyTier==3 and b5[f[1]])and(b.edu or 1)>=f[3]and(f[4]or 0)<=a.year-4 and not(f[5]==1 and b.sex==2 and M<1935)then af[#af+1]=f end end end
if b.edu>=3 and not o.jobs then for cj=#af,1,-1 do if af[cj][3]<2 and C(3)~=1 then table.remove(af,cj)end end end
local cU=h
while h<bn-1 and#af>0 and#P<15 do
if au and h>=au and h<=aV then h=aV+1;if h>=bn-1 then break end end
local bt=o.jobs and 1 or C(#af);for H=1,6 do if not o.jobs and(af[bt][4]or 0)>h then bt=bt%#af+1 end end
local f=table.remove(af,bt);if not o.jobs and(f[4]or 0)>h then break end
local j=I(bn-h,(h==cU and 1 or 2)+C(b.edu>=3 and 11 or 8))if o.jobs and#af==0 then j=bn-h end
local ca=au and h<au and h+j>au
if ca then j=au-h;if o.jobs and#af==0 then af[1]=f end end
local X=_(Z(j*4+C(7)-r(0,a.year-h-j)*0.5),4,62)N.gainCraft(b,f[1],X)
local at=not o.jobs and not ca and h+j<a.year-1
local S=at and({{'ØuOCpİÓ.'},{'Ğ¥ÛJ@Ş.'},{'ĞĞ°Ğ´Ğ¾ĞµĞ»Ğ¾, ÑƒÑˆ'..T('Ñ‘Ğ»','Ğ»Ğ°')..'.','Grew tired of it and left.'},{'÷.'},b5[f[1]]and{'Ğ˜DzhKJOKE L.'}or{'öLYÔuEBÜ Ö.'}})[C(5)]or nil
local bf=j==1 and c('')or a.years(j)if o.jobs and f[4]then P[#P+1]={h,bs(f[2])..', '..bf..'.'}else L(h,'Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..Q..' '..bs(f[2])..', '..bf..'.'..(S and' '..G(S)or''),'Worked '..tostring(f[2][2])..', '..bf..'.'..(S and' '..tostring(S[2])or''))end
b.lastCraft=not at and f[1]or b.lastCraft
h=h+j+(C(3)==1 and 1 or 0)end
b.weeksExp=r(b.weeksExp or 0,I(10,r(0,b.age-18)))if o.last then P[#P+1]={r(M+17,a.year-o.last[1]),bs(o.last[2])}end
if b.startCid~=b.home and aG~='refugee'and aG~='exile'then L(a.year,'ĞŸĞµÑ€ĞµĞµĞ·Ğ´ Ğ² Ğ³. '..p.title(p.Cities()[d])..'.','Moved to '..p.title(p.Cities()[d])..'.')end
local bG={};for J,g in ipairs(P)do bG[g]=J end
table.sort(P,function(m,y)if m[1]==y[1]then return bG[m]<bG[y]end;return m[1]<y[1]end)for J=2,#P do if P[J][1]==M and P[J][2]:find(c('Ğ '),1,true)then table.insert(P,1,table.remove(P,J))end end
q.add(c('øMEÏîßPV^O*')..p.title(p.Cities()[d])..'.',true)end
function q.hero(b)local w=b and b.vet;return w and w.w==1 and(w.m==1 and 14 or 8)or 0 end
function q.vetText(b)local w=b and b.vet
if not w then return nil end
return w.w==1 and(w.m==1 and c('Ğ“GRÉFuM')or c('öUJFLuSP'))or c('öUJÛÆJVRÉ')end
function q.add(bv,al)q.life[#q.life+1]={B(),a.year,bv,al and 1 or nil}
if#q.life>60 then for J=2,#q.life do if not q.life[J][4]then table.remove(q.life,J);return end end;table.remove(q.life,2)end
a.dirty=true
end
function q.standing(dn)local b=a.person
local b4,e,o,bC=a.EduLaw,a.Politics,a.Biz,a.Jobs
if b4 and(b4.prisonDays or 0)>0 then return c('Ğ—õÁ')end
if e and e.mayorCid>0 then return c('ĞœÑ . ')..p.title(p.Cities()[e.mayorCid])end
local al,j,ce
for H,x in ipairs(o and o.firms or{})do if x.illegal then ce=true else j=(j or 0)+1;if not al or x.fmt*10+(x.level or 1)>al.fmt*10+(al.level or 1)then al=x end end end
if al then
local dj=al.fmt==9 and c('Ğ¥ÛOïà')or al.fmt>=5 and((al.level or 1)>=3 and c('Ğ—')or c('öÊÎù Ñ„oê'))or al.fmt>=3 and c('Ğ¥ÛàDNW')or c('ÀuíOQP')
return dj..(j>1 and c('FÎ*')..j or'')end
if ce then return c('Ğ¢=[^Îù')end
if bC and bC.current then return bC.current.posTitle or b.jobTitle or''end
if b.traits and b.traits.record and q.freed then return c('Ğ‘ õÁ')end
return q.vetText(b)or bD.originTitle()end
local function db()local b=a.person
local bQ,X=0,0
for H,x in ipairs(a.Biz and a.Biz.firms or{})do if not x.illegal then bQ=bQ+1;X=r(X,not a.Biz.retail(x)and(x.level or 1)or 0)end end
local aL=a.Family
local ck=0
for v,w in pairs(b.crafts or{})do if w>=75 then ck=v end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=bQ,l=X,h=#bB.allProps(),e=b.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aL and aL.p and aL.p.st or 0,k=aL and#aL.kids or 0,n=aL and#aL.kin or 0,r=b.cash>=2000 and 1 or 0,w=ck,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function di(b)local n,t=db(),q.seen
local a1=a.Family
if t.m then
if n.m~=t.m then
if n.m>0 then q.add(c('Ğ˜'..bl(b,'','Ğ°')..' Ñ . ')..p.title(p.Cities()[n.m])..'.',true);F.push('fate_mayor',{c=n.m})else q.add(c('Ğ‘yCjÑ H')..p.title(p.Cities()[t.m])..'.',true)end
end
if n.f>t.f and not t.f1 then n.f1=1;q.add(c('÷[Á Î*DM')..(a.ru and bl(b,'','Ğ°')or'')..c(' uíOQP.'),true);F.push('fate_firm',{c=p.S(a.hero)})elseif n.f>t.f then q.add(c('Ğ•ÿÁ X×ÎFôd*')..n.f..'.')end
if n.f==0 and t.f>0 then q.add(c('Úu=CÎEpİZ.'),true)end
if n.l>=3 and(t.l or 0)<3 and not t.l3 then n.l3=1;q.add(c('ØXRGrEÁ ù.'),true);F.push('fate_plant',{c=p.S(a.hero)})end
if n.h>t.h then q.add(n.h==1 and c('ıhE[Á @Á.')or c('øuÏDBDMEy*')..n.h..'.',n.h==1)end
if n.e>t.e then q.add(n.e==4 and c('Àyh È]OïSU.')or n.e==3 and c('úWh Wu.')or c('Àyh WÉ^QÅQ.'),true)end
if n.j>t.j then q.add(c('Àod[ Bõà*')..a.EduLaw.prisonDays..c(' .'),true)elseif n.j<t.j then q.freed=B();q.add(c('÷VA&[X.'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then F.push('fate_free',{c=p.S(a.hero)})end end
if n.s>t.s and a1.p then q.add(n.s==3 and c('÷: ')..a1.p.n..'.'or n.s==2 and c('Ğ–ÁCÅ*')..a1.p.n..'.'or c('Ğ : ')..a1.p.n..'.',n.s==3)elseif n.s<t.s then q.add(c('öfVAXÛPé+.'),true)end
if n.k>t.k then q.add(c('Ğ X@ëÇÁV*')..a1.kids[n.k].n..'.',true)end
if n.n<t.n then q.add(c('øCDMEÓWçPT.'),true)end
if n.r>t.r and not t.r1 then n.r1=1;q.add(c('ÀNÒC$2000 &zT.'),true);F.push('fate_rich',{c=p.S(a.hero)})end
if n.w>0 and t.w==0 then q.add(c('ĞœDN [çÎ*')..N.craftName(n.w)..'.',true)end
if n.v>t.v and not t.v1 then n.v1=1;q.add(c('öñT~+VD*')..(a.Jobs.current.posTitle or'')..'.',true)end
if n.u>t.u then q.add(c('ÚÒOCtO*')..a.Under.rankTitle()..'.',true)end
end
for H,i in ipairs({'f1','l3','r1','v1'})do n[i]=n[i]or t[i]end
q.seen=n
end
F.add({fate_mayor={t={'ıõBKdGÕ'},x={'öRz@Bõ JG]rÈWHúÛOóçjiİeUHĞ—QEqTUAğCNuFA&DyCìû÷GVüFL =^ÿÁ XYFZCû÷GVüH÷ óçYÁ?'},
o={{{'úBdè W'},{mood=8,energy=-12,fame=8},{'ıRNRfMBTõ qEO.'}},{{'öËô YMOW'},{craft={16,5},stress=5},{'öCpï@FÃqO L+HúYWÒBÈe.'}},{{'ú '},{mood=16,stress=-10,cash=-5},{'ÀGìLMAtLÇKuÿçÑJ.'}}}},
fate_firm={t={'÷[RÍT'},x={'ĞœM pW@RÍåHøA=RAÑ„@FÜ FBKÑZç=VçDJV*òIÁFÃSëAÑZ^ïõFe.'},
o={{{'ÀNÒ^hIJiËÏ'},{craft={9,5},energy=-14,mood=8},{'ÀNÒ^LåQPILÆ@ ÕqrÙW^åõİFÃíÈIËwñu.'}},{{'ÚËÍIeM'},{cash=-6,fame=8,mood=10},{'÷ÑŠPBÁFå@BMHøEòIerYõ.'}},{{'úäæòõ ÏUqô'},{mood=12,stress=-6},{'ú&KL DÈHĞ˜VAfr=^ñUUÍ.'}}}},
fate_plant={t={'Ğ¢ '},x={'Ğ¢òIdè ÆUëEeqåHãCOàõKêFÕfpİeõKÑ„ZêHşPù~ÆS*ÎCZ-OIB~Y.'},
o={{{'ÚDGæDyõ s$40'},{cash=-40,fame=14,mood=8},{'÷ TMëFóéÅJjYÆHĞ ÅJÛÖÎŞ.'}},{{'ÀXßIô]MeCJEs$25'},{cash=-25,fame=8,stress=-5},{'øuPõ OÃjM.'}},{{'öÓEiTQ'},{stress=6,fame=1},{'şPù~ÊHøApCL@IToQJF+[×L.'}}}},
fate_free={t={'Ğ—A[GÙ'},x={'öGApİÄIAVHö TàjJTF&ÓùCÖÉ^h*Z-ÃzUër[OWF=KHøÃjiSHıAò?'},
o={{{'øËÅV'},{mood=10,stress=-12},{'ÀNÒ^iT  NÜ áHöZG^NÜ eHĞ¢U^M áõ.'}},{{'øBYW  TN'},{cash=10,stress=6,craft={24,3}},{'ÚÏBhH÷ÁFTMFíõKLZ.'}},{{'ÀGDEBBiU'},{mood=18,stress=-18,energy=-8},{'úTMFÃN~AÑÃÇRGÓ.'}}}},
fate_rich={t={'ş '},x={'öfòÍSMBeHãCÙêCfMBZEtğ Jd[JHşhBK&DyCByQF×T-ÃVdYSPV.'},
o={{{'úÈæByQ'},{stress=-6,mood=6},{'ĞœyËTMIz=Fó]WS.'}},{{'ıDõFğFÙBs$45'},{cash=-45,mood=26,stress=-16},{'úÑ„ùKíRrAWd-ÃeVdHöfjL@.'}},{{'ÚÏIíõqs$60'},{cash=-60,fame=18,mood=14},{'şUBYoñMBeH÷ WGV^BLó-Ãr[î.'}}}},
draft={t={'ÚÅT'},x={'öYHøADyCÓD rQõ*SëpARôFUIBôCÈqBhqPHĞ—AV]Z-ÃğCLÁ.'},
o={{{'Ğ˜B&Ñ„GK(AÍù)'},function(b)if a.Army then return a.Army.start(b)end;return q.serve(b,60)end},{{'úåSës$80'},{cash=-80,stress=8,mood=-8},{'öJ YÁ RryÜFYeO~WZG^jM .'}},
{{'øA[hÉ^pX'},{craft={3,6},energy=-20,stress=10,cash=8},{'şYùËáñéhIfZSCX×BÃHıA×USFCjQ.'}}}},
})function q.serve(b,aU)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c('ĞœÑAjíeõ.');return false end
local aE,bZ,cf=a.Jobs and a.Jobs.current,b.cash,b.rentDebt
if aE then a.Jobs.quit();aE.shiftsDone,aE.owed,bZ=0,0,b.cash end
local ai=a.noEvents;a.noEvents=true
local R=a.Week.newLedger(b)for H=1,aU do
b.satiety=r(b.satiety,60);b.energy=r(b.energy,60);b.illness=0;b.health=r(b.health,45)R.stopReason=nil;b.cash,b.rentDebt=r(b.cash,bZ),cf
if a.Week.passNight(R,'dorm')=='dead'then break end
end
a.noEvents=ai
if not b.alive then return''end
N.gainCraft(b,24,18);b.cash=r(b.cash,bZ)+45;b.rentDebt=cf
b.stress=_((b.stress or 0)+28,0,100)local P,f='',D(100)local aX=D(100)<=25+N.craftLevel(b,24)/4
if f<=5 then b.alive=false;b.health=0;b.deathCause='violence';a.EduLaw.checkDeathBio();return c('öfjïÌÄ.')
elseif f<=30 then b.health=r(20,b.health-30);P=c('ã=O*ÍùédSMH')end
if aE and p.S(a.hero)==aE.cid then a.Jobs.current=aE;b.job,b.jobTitle=aE.roleId,aE.posTitle..' Â· '..(aE.employer or'');P=P..c('ĞœÅE&JiCñJOÓH')end
b.vet={y=a.year,w=1,m=aX and 1 or 0,live=1}q.add(c('Ğ¤. ')..P,true)return c('şAÍùAFàBBÉFKWZG^OKtH')..P..(aX and c('øAzBuMH')or'')..c('Ğ§]WSŞRYFÇKÜR.')
end
function q.warStart(ai)local v=ai.co
local j=#p.Countries()ai.foe=j>1 and(v+D(j-1)-1)%j+1 or nil
ai.y0=a.year
end
function q.warEnd(ai)local by=D(100)<=55+(ai.tilt or 0)local g={k='war',y=ai.y0 or a.year,e=a.year,a=ai.co,b=ai.foe,w=(by or not ai.foe)and ai.co or ai.foe,why=1+(ai.y0 or 0)%#bF}
q.own[#q.own+1]=g
local b=a.person
if b and b.vet and b.vet.live then
b.vet.live=nil;b.vet.w=by and 1 or 0
q.add(by and c('ö&ÒJY:édèCeRDÇáõKTwG.')or c('ö&ÆJYHú =^äJõëjd[S.'),true)
if by and p.S(a.hero)then a.Politics.addFame(p.S(a.hero),b.vet.m==1 and 25 or 14)end
end
a.log(c('Ğœ'),q.eventText(g)..'.')end
local function cO()local b=a.person
a.header(c('÷'),q.standing())a.tabs({c('Ğœ '),c('ş '),c('Ğ˜îo~J')})
local ax={}if a.filter==1 then for J=#q.life,1,-1 do local g=q.life[J];ax[#ax+1]={g[2],g[3],g[4]}end
elseif a.filter==2 then for H,g in ipairs(q.before)do ax[#ax+1]={g[1],g[2]}end
else
for H,bm in ipairs({q.world(),q.own})do for H,g in ipairs(bm)do ax[#ax+1]={dc(g),q.eventText(g)..'.',az(g,p.C(a.hero))and g.k~='slump'and g.k~='flu'and 1 or nil}end end
table.sort(ax,function(m,y)return tostring(m[1])>tostring(y[1])end)end
if#ax==0 then a.wrap(a.filter==2 and c('ú ÑZ]GCäİCàBjñJOÄ.')or c('Úìî.'),216,444,26)end
local bX=B()==0 and bD.pending
local m,y=a.pager(bX and 640 or 716,#ax,bX and 6 or 7)if bX then a.btn(8,700,464,64,c('şM*òÒ^h'),a.go('story'))end
for i=m,y do
local h,g=208+(i-m)*71,ax[i]local bx=#tostring(g[1])>4
a.bold(16,h+2,tostring(g[1]),bx and 96 or 56,bx and 17 or 20)a.ink(bx and 116 or 78,h+2,g[3]and 6 or 2,60)local s=bx and 130 or 94
a.wrapAt(g[2],s,h,470-s,21,3)end
a.bottom(a.go('hero'))end
local function ar()q.own,q.before,q.life,q.seen,q.ruin,q.freed={},{},{},{},nil,nil end
E.reg('past',{reset=ar,city_mod=c8,day_step=function(b)if b.alive then di(b)end end,extra=function()return{w=q.own,b=q.before,l=q.life,s=q.seen,r=q.ruin,f=q.freed,v=a.person and a.person.vet}end,setExtra=function(s)ar()
q.own,q.before,q.life,q.seen,q.ruin,q.freed=s.w or{},s.b or{},s.l or{},s.s or{},s.r,s.f
if a.person then a.person.vet=s.v end
if q.ruin and#p.Cities()>0 then ah.refresh()end
end,screens={life=cO},})
end
do
local a=E.V
local ac,I,r,Z,_=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c=a.L
local p,bg,N,F,ab=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local D=F.dice
local function G(w)return c(w[1],w[2])end
local l={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=l
local function B()return a.elapsed or 0 end
function a.jailed()return(ab.prisonDays or 0)>0 end
local cw={{'quiet',{'÷ '},{'Nf-4éhFJ&+[Y'}},
{'work',{'ãiËtù'},{'$1  ,  +,  '}},{'books',{'Ğ‘'},{'JEBYìJDFNf-3éh'}},
{'gym',{'ş  '},{'@ABOCJŞF+G'}},{'gang',{'şNQëQÉ'},{' +,  -,  '}},
{'dig',{'Ğ“ZæL'},{' Á,   : +20 '}},}F.ext.resp=function(H,w)l.resp=_(l.resp+w,0,100);return c('Ğ£ ')..(w>0 and'+'or'')..w..'.'end
F.ext.guard=function(H,w)l.guard=_(l.guard+w,0,100);return c('ú ')..(w>0 and'+'or'')..w..'.'end
F.ext.days=function(H,w)if not a.jailed()then return end;ab.prisonDays=r(1,ab.prisonDays+w);return(w>0 and c('÷ +')or c('÷ '))..w..c(' .')end
local function bP(b,m,cV,cF)local K=D(100)<=30+b.stats[1]*4+N.craftLevel(b,24)/2
return F.fx(b,K and cV or cF,m)..(K and c(' öfîÓ.')or c(' ö .'))end
F.add({jail_first={jail=true,t={'ı'},x={'şïIpİÊIÙFÃYôÕHĞ¨ÅIWFßI ÊH÷ÙFrYWi]WÇFêeÔ&ÅEqï*ûøhê^K&[HĞ˜BÅIÃTQ?ü'},
o={{{'Ğ›Iqï'},{guard=4,health=-3,resp=2},{'øuPõRfMB[HúÛíX@ G×to.'}},{{'ãTËîoõ'},{resp=10,mood=6},{'÷MBEJHĞœÅEMBqY*AÆ+O.'}},{{'ûĞ•D*LŞü'},function(b,m)return bP(b,m,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'À'},x={'Ğ—+Gw ñu=^TNfpJR  BiSFÃUHöÍIDy ZCiSHĞ›BpNÓ.'},
o={{{'öNÌI@'},function(b,m)return bP(b,m,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'úËBZzõ LÈÌ'},{satiety=-14,resp=6},{'úÛJDNŞHøpAíÁr.'}},{{'ÚËJÌ'},{guard=10,resp=-16},{'Ğ¥RNÌÓHãd[fADy]DBY+d.'}}}},
jail_letter={jail=true,t={'À'},x={'ıïKİKBph o[HÚNwYWFCDGBÒàJfNOÊFQEDMVCùPWR*+A+Fñu pÁ ŞFer.'},
o={{{'ÀNSËBiUS'},{stress=-14,mood=12},{'úÔfÄMBBóJHÀEŞRECôd.'}},{{'Ğ§SË TN'},{resp=8,stress=-8},{'Ğ—AëòMBôHĞ˜~RJBdÈñeO.'}}}},
jail_shiv={jail=true,t={'ú'},x={'øõ òïÌBõ TNHÀXR]QJñ]QTHöRSCÁRòÒFAPwrWÇ]Ló-ÃioKtLZÈ.'},
o={{{'ößI&ô'},{days=7,resp=22,guard=-14},{'ıùNFyX BêZweéhHĞ—QE&òIíİÙ.'}},{{'ûø Áü'},{guard=-4,resp=2,stress=8},{'øCLï@F×Bj+TM.'}},{{'ÚTË&ñu'},{guard=14,resp=-26,health=-8},{'öròPBtzõ TNH÷ +Á AJ.'}}}},
jail_chess={jail=true,t={'À~rYMOW'},x={'øMOwõfÿUFr]JItQHöCiTMÄ:RJIVFÆJIÖVHşìğCJäY.'},
o={{{'Ğ˜JIÅV'},function(b,m)local K=D(12)<=b.stats[4];return F.fx(b,K and{guard=16,resp=8}or{guard=8,mood=4},m)..(K and c(' ĞœK&oùQ]XHúÛyM ÌFLZ]LÆ@ Çe.')or c(' öfÆJBJ[HúÛÑÃùO.'))end},{{'À'},{guard=10,mood=-4},{'úÛpU@HøEqEíßV.'}},{{'ú'},{resp=5},{'ö TNCXÖ@HşìENAîAä.'}}}},
jail_card={jail=true,t={'ı  '},x={'ıyXAÒ& êABLJ&ÁÈHøAWqFVBBNuIt.'},
o={{{'÷ÅIJ'},function(b,m)local K=D(2)==1;return F.fx(b,K and{resp=8,satiety=12}or{satiety=-8,stress=4},m)..(K and c(' öRJBWõ ÕqBÑŠPBÁ.')or c(' øBÓHĞ¥GCBVê.'))end},{{'÷æz'},{resp=6,stress=-4},{'÷~KLW=Cô.'}}}},
jail_riot={jail=true,t={'Ğ‘'},x={'Ğ˜ Dy[^UKÄêHıZ-ÃLÁ QJFZ-Ãiİ ğõ ïHúJ&iD@ARGÙ]BDGSŞ.'},
o={{{'Ğ£ÅBJ=VçJOT'},{guard=30,days=-10,resp=-8,health=-4},{'úÛLMR]zqNÜ ÇÁåHĞ‘àBLBYï.'}},{{'ØòUëBQ'},{stress=8},{'ı qEõ BT.'}},{{'Ğ‘Iòu'},{resp=28,guard=-30,days=14,health=-10},{'öfÆNMÄIVHú =^KJTË+.'}}}},
jail_teach={jail=true,t={'Ğ“'},x={'÷Ùowrñu=^WBñMëÁLZ*ÛjÔSQH÷GwÔqSMBzFBÛL+ÇeUFÃJÓ.'},
o={{{'Ğ£æçEóJ'},{craft={13,6},resp=10,mood=10},{'ÀNÒ]ÛÆÁ [^íd[H÷TM*û÷Ê×YÄVü.'}},{{'Ğ§SËqÏ'},{resp=5,stress=-6},{'öfSMBÅVHşCåÉCÅ.'}}}},
jail_deal={jail=true,t={'À'},x={'Ğ§PéG]MÃíÁ &ÕOFiRfçjYUHûöUFiÜÁCóXHúÛJHĞ LìerÍIOÃjGUü.'},
o={{{'÷'},{cash=18,resp=20,guard=-8,stress=6},{'ö]òuMBUfBğõ Ñ„@õ.'}},{{'ú'},{stress=4,mood=4},{'úÛjÖÎŞHúÛpÄM.'}}}},
})F.add({jail_back={jail=true,t={'÷ '},x={'÷Ù^rWÇ]ÕCj@ŞHûıqNMHÀXåFJÕFÆJÓüHøADhCÁ ÿÁRBpzê.'},
o={{{'úßIä'},{resp=12,mood=4},{'ö]M@BáõFÁVdFTwíd[.'}},{{'úJILå'},function(b,m)local K=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return F.fx(b,K and{resp=14,stress=-6}or{resp=2,satiety=-6},m)..(K and c(' ÀXìïÌÊFBr=^XÈ.')or c(' Ğ¢òIBXEje.'))end},{{'Ğ›IÓù]wD='},{stress=-4,guard=4},{'ØzBíÈIÆ+S.'}}}},
jail_rat={jail=true,t={'ıİAĞœQ@Õ'},x={'ıİAíXKTRNFSëqïBBÔJd[İHıNALS*+VK@BåáU.'},
o={{{'şPSëWW'},{satiety=-5,mood=12},{'øAURN &í=AdùHúKYMOT.'}},{{'Ğ£æÁ VæpÄê'},function(b,m)local K=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return F.fx(b,K and{resp=16,mood=6}or{mood=2},m)..(K and c(' ÚApJiMHĞ‘NÁKG.')or c(' ØÄq&ÑŠPHöÏFÆÊ.'))end}}},
jail_tooth={jail=true,t={'Ğ—'},x={'Ğ£ ñuAJEÿÁåHöJ ÔtUïFAôX~ßOùHĞ•DIOTFïIBÅIñUW.'},
o={{{'ößëÏ'},{craft={12,4},resp=12,stress=4},{'Ğ—RUPéWo+HúJ&LAÇ[.'}},{{'Ğ¢ÇËJá'},{guard=-6,resp=8},{'÷MBô^TGHöJ íÁéÙT.'}}}},
jail_choir={jail=true,t={'Ğ¥'},x={'÷ÿhOwÖJÔ wJOåHĞ¢VGtUFÅIAÈÿìBXÛhIGê^ÏhO.'},
o={{{'À'},{craft={25,4},guard=8,mood=8},{'øAÒñW^VCÇÌEDÈHĞ ÁTFwñMOõFU.'}},{{'ÀN[JËV'},{guard=5,stress=-4},{'öfòïÌBCJHøÃjpU@.'}}}},
jail_wall={jail=true,t={'÷éD='},x={'Ğ—ADV^Z-ÃÒDêeÔåHĞ¢BVBL X×BÃCÈ[.'},o={{{'ãÖJIÈ['},function(b,m)local K=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if K then l.dig=I(100,l.dig+12)end;return K and c('ûı U^eüHı BJAQUŞ.')or c('öXKûTüHöÏVFÛÆDEdXh.')end},{{'ÚDËtiU'},{mood=10,stress=-4},{'öfÖhÄI=+ZH÷ÄIÖFNÜ U êá.'}},{{'÷TËJ='},{guard=14,resp=-18},{'÷wÇJ@ŞHĞ¢&TMIğ.'}}}},
jail_cook={jail=true,t={'Úe pyP'},x={'Úe ÁFiut[dHøAåjoDAÄFwzfBLÈ&T.'},
o={{{'öDËwW'},{craft={20,6},resp=12,satiety=18,guard=6},{'şÖBÆ@BÕCRê.'}},{{'Ğ£ '},{resp=6,satiety=6},{'Ğ•çÎ@BOWF&[ô.'}}}},
jail_tailor={jail=true,t={'Ğœ YMOT'},x={'øMOwJDyDPFAi pJHúÛîKtWo+CBNKõBzT.'},
o={{{'ãäæÒ'},{craft={2,5},guard=16},{'øAiCÛMHöòÒCAX.'}},{{'ØætLÊqMÖ'},{resp=18,guard=-6,mood=10},{'Ğ˜Z YÁ ÁFWAM HıqDMByS.'}}}},
jail_snow={jail=true,t={'ş'},x={'øAÆCMBÈQHş[ MhêF=EyFJOwÁ=K@=Ce.'},
o={{{'ãiËtiå'},{health=4,guard=6,stress=-8},{'Ğ BLOÓFÃBzê.'}},{{'÷æYMOT'},{resp=12,guard=-4,mood=8},{'öP LHúÖh×[HúÛ]íX@ iU.'}}}},
jail_judge={jail=true,t={'÷-'},x={'øÒ^ñu ] ÁHĞ“[SFÃM AhFBÆKïõõ Wå.'},
o={{{'Ğ£DæAGBJe'},{craft={14,8},resp=-2},{'úÛJJRCÎEANABYÁéÁ]BêHşCe.'}},{{'Ğ£DGæq'},{resp=14,mood=8},{'Àod[@Bwõ LÈHúMËÛjDM.'}}}},
jail_boots={jail=true,t={'÷'},x={'Ğ§PwXK&[õ BäÔLHĞ¥GFLBÜ îoH÷iK&ORô.'},
o={{{'Ğ‘GëAO'},function(b,m)return bP(b,m,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'ÀuÈæÇ'},{resp=8},{'öJ PwrNV^VdHúR X.'}}}},
jail_doctor={jail=true,t={'Ğ‘'},x={'şZ DM B+İHûĞ–MÖfÅ?ü Ğ¢]DCÆDBB×&Çå.'},
o={{{'ıßIuSPV'},function(b,m)local K=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return F.fx(b,K and{health=10,stress=-12}or{guard=-5,stress=3},m)..(K and c(' øuP~qÇêHÀGXfÎBe]ÓV.')or c(' ûıPIQJÉFß^üFpÄM +Z.'))end},{{'ÚÏIqryÉ'},{craft={12,6},guard=10},{'úÛY@RrZËByQ.'}}}},
jail_paint={jail=true,t={'À'},x={'úJOwÆKYoñË=ÅqEÄOõHúÄO*ûJeü.'},o={{{'ø'},{guard=12,mood=6},{'øÅATMFÃLH÷eAjiOÊ.'}},{{'ößIRòÁ'},{satiety=16,resp=6},{'Ğ ÄMBUGHøRP WÉ.'}}}},
jail_bird={jail=true,t={'ÀùAtWo+Ç'},x={'ö WrMUPAMìBjÏÔYBÒXHöëõAyÔA=Á yá.'},
o={{{'öDæNÜ ×JóV'},{mood=14,resp=6},{'Ğ£UPHö ZKN OÃjzMŞ.'}},{{'ØLOFCV'},function(b,m)l.dig=I(100,l.dig+10);return F.fx(b,{mood=4},m)..c(' ÀùALTMA+GHúDMIDËZ.')end}}},
})local bE={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function l.has(d)local u=p.Cities()[d]return u and not u.ghost and(p.Countries()[u.country].cap==d or u.class>=3 and a.roll(d,611,3)==1)or false
end
function l.town(d)if not d or l.has(d)then return d end
local s,h=p.xy(p.cityHex(d));local a5,bH
for i,u in ipairs(p.Cities())do if u.country==p.Cities()[d].country and l.has(i)then local m,y=p.xy(p.cityHex(i));local z=(m-s)^2+(y-h)^2;if not bH or z<bH then a5,bH=i,z end end end
return a5 or d
end
function l.enter(aU)local d=p.S(a.hero)local a0=aU>7 and l.town(d)or d
l.from=nil
if a0 and a0~=d then
l.from=d
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=p.cityHex(a0);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();p.updateRoutes()bg.onArrive(a0);if a.Store.swapActiveTown then a.Store.swapActiveTown(a0)end
a.log(c('÷'),c('öR]dèCõfUHĞ­ÙLFRdjrÇÁWFeríÜBtdè ')..p.title(p.Cities()[a0])..'.')end
l.act,l.resp,l.guard,l.dig,l.total,l.served='quiet',15+I(25,(a.Under and a.Under.rank or 0)*10),50,0,aU,0
l.terms,l.asked,l.next=l.terms+1,-99,B()+8+D(4)F.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local e=a.Politics
if e then
for d,x in pairs(e.fame)do e.fame[d]=x<0 and x or ac(x*0.45)end
if a.Mayor then a.Mayor.fall(c('Àod[RD@é@:RfyCjÑ.'))end
end
for H,v in ipairs(bg.contacts)do v.trust=r(5,ac((v.trust or 14)*0.75))end
if l.terms<=2 then F.push(l.terms==2 and'jail_back'or'jail_first',{})else l.next=B()+3 end
end
function l.parole()local b=a.person
if l.served*2<l.total then return false,c('ÀGæÏVFitLÈqGT.')end
if B()-l.asked<14 then return false,c('ıÄ~ÖJUëJéC=Î.')end
return E.tx(function()l.asked=B()local cH=_(l.guard-10+b.stats[5]*2+ac(N.craftLevel(b,14)/3)-l.terms*8,3,92)if D(100)<=cH then
ab.prisonDays=1
a.err=c('ıÄ~ñÊ@*pAf[XÉ.')else a.err=c('ıÄ~iTMHÚÏõKJiABGCiVO~rJV.')end
return true
end)end
function l.escape()return E.tx(function()l.e=a.Escape.new();a.screen='escape';return true end)end
function l.escaped(K)local b=a.person
return E.tx(function()l.e=nil
if K then
local at=ab.prisonDays
ab.prisonDays=0
local d=p.S(a.hero)or 1
ab.openCase(d,c('À'),200,I(120,at+40),10)if a.Past then a.Past.add(c('ÀÖ  õHĞ¢òIerÿKtÑZ^DJ=.'),true)end
a.err=c('öf&[HĞ—AÍßI=^CòÍIJOù.')
a.screen=p.S(a.hero)and'place'or'map'else
l.dig=20;l.guard=r(0,l.guard-30)ab.prisonDays=I(160,ab.prisonDays+25);l.total=l.total+25;b.health=r(8,b.health-10)a.err=c('À  . ÷ +25 .');a.screen='prison'
end
return true
end)end
local function aN(b)if not a.jailed()then
if l.from and l.total>0 then local j=8;b.cash=b.cash+j;a.err=c('öf[XÉHöédèC')..p.title(p.city(a.hero))..c('F&+Gq+ÏRMB$8.');a.log(c('Ğ¢õ'),a.err);l.from=nil end
return
end
l.served=l.served+1
local m=l.act
local function a_(j)b.stress=_((b.stress or 0)+j,0,100)end
if m=='quiet'then a_(-4);if l.served%3==0 then l.guard=I(100,l.guard+1)end
elseif m=='work'then b.cash=b.cash+1;a_(-1);l.guard=I(100,l.guard+1);if l.served%4==0 then N.gainCraft(b,3,1)end
elseif m=='books'then a_(-3);if l.served%3==0 then N.gainCraft(b,l.served%2==0 and 14 or 13,1)end
elseif m=='gym'then a_(-2);N.heal(b,1);if l.served%4==0 then N.gainCraft(b,24,1)end;a.Odds.grow(1,3)elseif m=='gang'then
l.resp=I(100,l.resp+1);if l.served%2==0 then l.guard=r(0,l.guard-1)end
if l.served%5==0 then N.gainCraft(b,24,1)end
elseif m=='dig'then
l.dig=I(100,l.dig+4+ac(b.stats[1]/4));a_(1)if D(100)<=(l.guard<35 and 5 or 3)then
ab.prisonDays=I(160,ab.prisonDays+20);l.total=l.total+20;l.dig,l.guard,l.act=0,r(0,l.guard-25),'quiet'
a.log(c('Ğ¢õ'),c('Ğ› . ÷ +20 .'))end
end
if l.resp<12 and D(12)==1 then b.health=r(8,b.health-6);a_(6);a.log(c('Ğ¢õ'),c('øõ ZJBXEBLå.'))end
if B()>=l.next and ab.prisonDays>2 and not F.q[1]then
l.told=l.told or{}local at={};for J,f in ipairs(bE)do if not l.told[J]then at[#at+1]=J end end
if#at==0 then l.told={};for J=1,#bE do at[J]=J end end
local J=at[D(#at)];local i=bE[J]
if F.push(i,{})then l.told[J]=1;l.last=i;l.next=B()+7+D(6)end
end
end
local function bM()local b=a.person
if not a.jailed()then a.screen=p.S(a.hero)and'place'or'map';return end
if l.e then a.screen='escape';return end
local z=ab.prisonDays
a.header(c('Ğ¢õAdèA')..p.title(p.city(a.hero)),c(' ')..z..c(' .  ')..r(l.total,z+l.served)..(l.terms>1 and c(' sGwVN ')..l.terms or''))
a.bar(70,c('Ğ—'),b.health,100)a.bar(102,c('ø'),b.stress or 0,100)a.bar(134,c('Ğ£'),l.resp,100)a.bar(166,c('ú'),l.guard,100)a.bold(16,202,c('Ğ§]pßfO'),448,19)
for J,m in ipairs(cw)do
local h=230+(J-1)*60
local cm=l.act==m[1]a.card(8,h,464,55,function()E.tx(function()l.act=m[1]end)end)if cm then a.box(11,h+3,458,49);a.box(12,h+4,456,47)end
a.bold(20,h+5,(cm and'â— 'or'')..G(m[2])..(m[1]=='dig'and l.dig>0 and' Â· '..l.dig..'%'or''),440,19)
a.text(20,h+30,G(m[3]),440,16)end
a.btn(8,598,228,56,c('ÀGæh'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,z>7 and c('ø')or c('şEWùAGT'),function()a.Week.advanceTurn(I(7,z))end)
if l.dig>=100 then a.btn(8,660,228,56,c('Ğ‘!'),function()a.confirm(c('Ğ‘ËôX~Võ?'),c('Ğ•BLàõFGRJDÔ&25 =HĞ•BÁFerKÄËtÑZ^DJ=.'),l.escape,c('Ğ‘'))end)
else a.btn(8,660,228,56,c('ÀGæ+GV'),function()local K,V=l.parole();if not K then a.err=V end end)end
a.btn(244,660,228,56,c('Ğœõ'),a.go('menu'))a.text(16,728,c('øA[CÎAKÜRH÷ÏDIpGÔÑoõ'),448,17)
a.text(16,750,c('Bğq&BX.'),448,17)end
local function ar()l.from,l.e=nil,nil;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last='quiet',15,50,0,0,0,0,-99,0,nil end
E.reg('prison',{reset=ar,day_step=aN,extra=function()return{a=l.act,r=l.resp,g=l.guard,d=l.dig,t=l.total,s=l.served,n=l.terms,k=l.asked,x=l.next,l=l.last,f=l.from,e=l.e}end,setExtra=function(s)ar();l.from,l.e=s.f,s.e;l.act,l.resp,l.guard,l.dig,l.total,l.served,l.terms,l.asked,l.next,l.last=s.a or'quiet',s.r or 15,s.g or 50,s.d or 0,s.t or 0,s.s or 0,s.n or 0,s.k or-99,s.x or 0,s.l end,
screens={prison=bM},})
end
do
local a=E.V
local ac,I,r,Z,_=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c,W=a.L,a.roll
local p,ah,bg,N,F,A=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local D=F.dice
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local k={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=k
local a3={{'care',{'Ğ‘ù'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'ÀyùFLÉ'},0.18,{4,11},2,'safe'},{'clean',{'öXABT'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'ÚÖ~Bíõ'},0.12,{23},3,nil},
}k.LINES=a3
function k.level(d,aH)local y=k.budget[d];return y and y[aH]or 100 end
local function bN(u,U)if not U[4]or U[1]=='social'then return true end
for H,i in ipairs(U[4])do local T=u.services[i];if T and T.count>0 then return true end end
return false
end
function k.cost(d,U,X)local u=p.Cities()[d]if not bN(u,U)then return 0 end
local ay,j=0,0
for H,i in ipairs(U[4]or{})do if u.services[i]then j=j+1;ay=ay+a.Works.loss(d,i)end end
return Z(A.potential(d)*0.92*U[3]*(X or k.level(d,U[1]))/100*(j>0 and 1-0.8*ay/j or 1))
end
function k.spending(d)local j=0;for H,U in ipairs(a3)do j=j+k.cost(d,U)end;return j+(k.debt>0 and A.mayorCid==d and 24 or 0)end
function k.change(d,aH,z)if A.mayorCid~=d then return false end
local cu=k.level(d,aH)local X=_(cu+z,0,150)
if X==cu then return false end
return E.tx(function()k.budget[d]=k.budget[d]or{}k.budget[d][aH]=X~=100 and X or nil
if z<0 then A.changeApproval(d,-2)end
ah.refresh();a.Town.touch()if X==0 then a.log(c('ĞœÑ'),c('Ğ¤YGeOCäVV*')..aH..'.')end
return true
end)end
function k.mood(d)local j,u=0,p.Cities()[d]for H,U in ipairs(a3)do
if bN(u,U)then j=j+U[5]*(k.level(d,U[1])-100)/100
elseif U[1]=='care'or U[1]=='edu'then j=j-0.5 end
end
return j+a.Works.mood(d)end
local function cI(u,z)
local y=k.budget[u.id or 0]if not y or u.ghost then return end
for H,U in ipairs(a3)do
local X=y[U[1]]if X then
local x=U[6]if x then z[x]=_((z[x]or 5)+Z((X-100)/25*(x=='care'and 0.9 or 0.7)),0,10)end
if X<50 and U[4]then for H,i in ipairs(U[4])do local T=u.services[i];if T then ah.setOpen(u,i,X==0 and 0 or math.ceil(T.open/2))end end end
end
end
end
function k.deposit(d)return 50+(p.Cities()[d].class or 1)*35 end
function k.checks(d)local b=a.person
local bT=a.Past and a.Past.hero(b)or 0
local aR=bT>0 and 35 or 45
local cJ=not(b.traits and b.traits.record)or B()-(a.Past and a.Past.freed or 0)>=1095
return{{c('QÅKW'),(b.edu or 1)>=2},{c('ÅVDI')..A.getFame(d)..c('  ')..aR,A.getFame(d)>=aR},{c('LXAä')..(bT>0 and c(' (GõRfjÌV)')or''),bT>0 or(b.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c('ÁCtÑZ]dè'),b.housing~='none'and b.homeCid==d},{c('=KÏDBALuOC3 X'),cJ},{c('=KÎAt'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(' ')..a.dollars(k.deposit(d)),b.cash>=k.deposit(d)},}end
function k.nominate(d)for H,v in ipairs(k.checks(d))do if not v[2]then return false,c('øCÒL=×È*')..v[1]..'.'end end
if A.mayorCid>0 then return false,c('ö  Ñ.')end
if B()-A.lastRunDay<182 then return false,c('÷uõÿCÒfNÜ ')..(182-B()+A.lastRunDay)..c(' .')end
return E.tx(function()local b=a.person
b.cash=b.cash-k.deposit(d)A.lastRunDay=B()k.camp={cid=d,day=B()+28,pts=0,deb=B()+12}
a.log(c('ö'),c('öfTÕKtÑİHĞ“yñeOCNÜ 4 =ÎFñòOw')..ah.mayor(p.Cities()[d])..'.')return true
end)end
F.ext.appr=function(H,w)local v=A.mayorCid;if v>0 then A.changeApproval(v,w);return c('ú+ÇOC')..(w>0 and'+'or'')..w..'%.'end end
F.ext.treas=function(H,w)local v=A.mayorCid;if v>0 then A.ensureCityGov(v);A.treasury[v]=A.treasury[v]+w;return c('ı ')..(w>0 and'+$'or'-$')..math.abs(w)..'.'end end
F.ext.susp=function(H,w)k.susp=_(k.susp+w,0,100);return w>0 and c('ú ÑZ]ÏKQ.')or nil end
F.ext.votes=function(H,w)if k.camp then k.camp.pts=k.camp.pts+w;return c('Ğ“ ')..(w>0 and'+'or'')..w..'.'end end
F.add({debate={t={'ş'},x={'Ğ—M LÈFtò[]RMÿùH÷òOwUëBd[S*ûĞ ÃÒFÖDhVFÎMB~dGÕ?ü Ğ—M L[JeUëR.'},
o={{{'øËùÑ„İ'},function(b,m)local K=D(12)<=b.stats[4];return F.fx(b,{votes=K and 8 or-3,stress=5},m)..(K and c(' öMÿùfiÈ@Bù.')or c(' øAU^ùÑ„CZ-ÃÌ.'))end},
{{'À'},function(b,m)local K=D(12)<=b.stats[5];return F.fx(b,{votes=K and 9 or-4},m)..(K and c(' ÷ëÕCñòOHÚZ]LMP.')or c(' Ğ¨qLBMV.'))end},
{{'ÀoLOIqäG'},{votes=4,fame=-3,stress=8},{'úÛíLORéiUHĞ—M DMë+[h Ö.'}},{{'ãTËE[='},function(b,m)local aD=a.Past and a.Past.hero(b)or 0;return F.fx(b,{votes=aD>0 and 11 or b.vet and-5 or-6},m)..(aD>0 and c(' Ğ—MRDM.')or b.vet and c(' ú ÆJVRjËjiß.')or c(' ÷Æ@FCfğ@HöEPW.'))end}}},
m_bribe={t={'ı'},x={'ÀXwMK  &BpeÔ&DyCWïHö Á]$120 BUA&ÏDFtWZG^ÏD îKTwe.'},
o={{{'ö'},{cash=120,susp=28,treas=-70},{'ĞœD LDGßHúHøïV.'}},{{'öNÌIBUP'},{appr=7,stress=4},{'ÀXwTMFÃÑÃBÑ„ZJÑ„H÷UPBpÄM.'}},{{'úËtTÌ'},{treas=120,appr=3,susp=4},{'Ğ‘MN +çÄMFTwÑÃYQHøM ûÆóü.'}}}},
m_nurse={t={'Ğ‘PCMQ'},x={'ĞœuÁDfíBL &Ü oTFrNÏHĞ­ÃğFó]oHÀGŞKíqBVÒ^ZÊ.'},
o={{{'şË$60  TÉ'},{treas=-60,appr=8},{'ö]ä@BNÏHĞ§^ iÓÉ.'}},{{'ÚÖÿËRÍ='},{appr=-3,stress=4},{'úBpÄMBeCÖÿOH÷ Q.'}},{{'Ğ£[æpÿù'},{appr=-12,treas=15},{'Ğ§NÜ =ÎõéyOùC=WqEÎËW.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘PÁ qØÇ~ñ=KNHØX ÕÁKUIMdtBLÈqàHşÇZ ğCKtíÁV^BioK&á.'},
o={{{'ØäæäæÑ„@İ'},{appr=9,treas=-30},{'÷= LPPHşÇZ Z.'}},{{'ößIrpXA$80éTÌ'},{treas=80,appr=-5},{'Ğ¢òIÑÃYeUëûÑWÈÍê^ü.'}},{{'ıæô]È'},{treas=-12,appr=-1,mood=4},{'ĞœEW@IDÇFó].'}}}},
m_dogs={t={'÷ÖRÆ'},x={'÷Ù~pAİVHÀy&dèAÇÔÁ JFz~LÈ&WKBMAô]Y.'},
o={{{'ÚDGæíõKs$40 TÉ'},{treas=-40,appr=6},{'şÇZG]YY@BhÿÌFWZJ~LOKô EY.'}},{{'ãËE[J'},{appr=4,energy=-8},{'úÌRRBôHöÇhVHú&ÙwjSU.'}},{{'øóçjÎQ'},{appr=-4},{'öwäBòIDÇáÔerqÑoBTwJVd.'}}}},
m_press={t={'Ğ–'},x={'ĞœyX^ÇLÁ JeUFWEî@ VÒ^Ñ„ÙÛBLóqÛL &eçÅHıJÕ YdZ.'},
o={{{'ÚTËCU'},function(b,m)return F.fx(b,k.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(k.susp>20 and c(' úÛYÁéO Ó=.')or c(' ÷QRAåV^BÅVHö]Lï@.'))end},{{'ö'},{appr=-6,stress=4},{'øpAÑ„ÙÛ &ò[^LÈô.'}},{{'ÀuÈæq+VD'},{susp=8,treas=-15},{'úÛñÊ@ŞHĞ˜ DM ÄËpU×ğ.'}}}},
m_evict={t={'ş]&V'},x={'ÀX Võ ÓùqYE=DB+FCÁKäzArJõHÀGKLÄFJZ ğCÇUŞ.'},
o={{{'ÀGÅBÓùéÖX'},{treas=-35,appr=8},{'Ğ£ÓùAÒAoe~Bà~Jeédè.'}},{{'ÀNÍPæÁ Fó]È'},{treas=-20,appr=4},{'Ğ“JIMA&òu=]h.'}},{{'÷'},{appr=-10,treas=20},{'Ğ£ÓùAàHÀE=^Ló-ÃXKDG.'}}}},
m_party={t={'÷ZÓÉ^dD'},x={'ĞœOD puÔ&áHĞ“[ßFÛÇUFWqË=HĞ•ÿÁ d[ßFÛõKİMqBjõKÇ.'},
o={{{'ÚÜB&Çå'},{treas=90,energy=-10,mood=8},{'úÛLM iVwB áDÓHşhBíBtßOù.'}},{{'ÚTËyOùqB'},{treas=50,appr=6},{'úÛÅ×MéHĞ­ÃLÏÈ.'}},{{'À  '},{treas=-20,appr=2},{'úÛM riİBÊpHöVFÃ.'}}}},
})local a4={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function k.fall(aI)k.camp=nil
if A.mayorCid<=0 then return end
A.mayorCid=0;A.lastRunDay=B()a.person.jobTitle=nil
A.lastActionMsg=aI
k.susp,k.took,k.terms,k.debt=0,0,0,0
a.log(c('ú'),aI)end
function k.onCase(cb,aU)if k.camp then
k.camp=nil
a.log(c('ö'),c('örBRGt-AdÈVçÎ.'))end
local d=A.mayorCid
if d<=0 then return end
A.changeApproval(d,-25)a.log(c('÷'),c('Ğ“U*&ÑApPBÎF')..a.lower(cb)..c('Hú+ÇOC-25%.'))if aU>=21 or A.approval[d]<35 then k.fall(c('÷ÔRrr+VDBEÕ*')..a.lower(cb)..'.')end
end
function k.reelect(b,d)local H,H,bh=A.ensureCityGov(d)local ay=_(Z(bh*0.82+8-k.susp/4)+D(9)-5,5,92)k.terms=k.terms+1
if k.terms>=3 then k.fall(c('Ğ¢BGìLp*EpWqyCPHĞ“è ÊXoKe.'));return end
if ay>=51 then
A.termWeeksLeft=52
a.log(c('ö'),c('öròJÓ*')..ay..'%.')if a.Past then a.Past.add(c('ÀNJOCÑG*')..ay..'%.')end
else k.fall(c('÷GwWhFÒfÆJÉ*')..ay..'%.')end
end
local function aN(b,R)local v=k.camp
if not v then return end
if B()>=v.deb and not v.done and p.S(a.hero)==v.cid then v.done=1;F.push('debate',{c=v.cid})end
if B()>=v.day then
k.camp=nil
A.campPts=v.pts
if p.S(a.hero)~=v.cid then A.lastActionMsg=c('örjEtdèCthIÒG:RrjJÓ.');a.log(c('ö'),A.lastActionMsg)
else A.runForMayor(v.cid,true)end
A.campPts=nil
if R then R.stopReason=A.lastActionMsg end
end
end
function k.week(b,d,R)local j=k.mood(d)if A.approval[d]>65 then j=j-1 end
if p.S(a.hero)~=d then k.away=k.away+1;if k.away>=2 then j=j-4 end else k.away=0 end
if k.debt>0 then k.debt=r(0,k.debt-21)end
k.susp=r(0,k.susp-1)if k.susp>8 and D(100)<=k.susp/4 then
a.EduLaw.openCase(d,c('ö'),120+k.took*2,45,7)if R then R.stopReason=c('Ğ ~YAuRZHøYh .')end
k.susp=0
return 0
end
if B()>=k.next and p.S(a.hero)==d and A.mayorCid==d then
local i=a4[D(#a4)]if i~=k.last and F.push(i,{c=d})then k.last=i;k.next=B()+12+D(12)end
end
return j
end
local function cP()local d=A.mayorCid
local b=a.person
if d<=0 or p.S(a.hero)~=d then a.screen='politics';return end
local u=p.Cities()[d]local df,be,bh=A.ensureCityGov(d)local c7,dd,bq=A.cityBudgetNumbers(d)local function ad(aC)return function()local K,V=aC();if not K then a.err=V or c('÷ .')end end end
a.header(c('ĞœÑ: ')..p.title(u),c(' ')..a.dollars(be)..(bq>=0 and' +'or' ')..bq..c('/= sXÖÇOC')..bh..'%')a.tabs({c('Ğ‘õ'),c('÷'),c('ş'),c('Ğ“')})
if a.filter==1 then
local h=206
for H,U in ipairs(a3)do
local X,cS=k.level(d,U[1]),bN(u,U)a.bold(14,h+4,G(U[2]),226,19)if cS then
for i=1,6 do local s=14+(i-1)*26;if X>=i*25 then a.ink(s,h+33,22,12)else a.box(s,h+33,22,12)end end
a.text(176,h+29,X..'%',64,18)
a.bold(240,h+16,'$'..k.cost(d,U),74,20,true)a.btn(318,h+4,74,48,'-',ad(function()return k.change(d,U[1],-25)end))a.btn(398,h+4,74,48,'+',ad(function()return k.change(d,U[1],25)end))else
a.text(14,h+30,c('tdèCUFõBÜKwñu'),296,16)
a.btn(318,h+4,154,48,c('ÚDGS'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,c('ø ')..df..'%',226,20)a.btn(244,h+4,110,48,'-2%',ad(function()return A.adjustTax(d,-2)end))a.btn(362,h+4,110,48,'+2%',ad(function()return A.adjustTax(d,2)end))
h=h+60
a.text(14,h,c(' $')..c7..c(' sJXf$')..dd..c(' Â·  ')..(bq>=0 and'+'or'')..bq..c('é=Îõ'),452,18)local bW=k.mood(d)a.wrap(c('øDGOCKõU*')..(bW==0 and'0'or(bW>0 and'+'or'')..string.format('%.1f',bW))..c('%é=ÎõHøC50% LÈ&ÇO^pİeUŞFB0% pİeõŞRô.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local aQ,m,y=a.Town.menu(d,0,7,606)local cr=a.Town.site(d)for f=m,y do
local V=aQ[f]local n=V[1]local T=type(n)=='number'and(u.services[n]or u.business[n])local bj,bz=0,nil
for H,t in pairs(a.Town.own[d]or{})do if t.k=='m'and t.s==tostring(n)then if t.w then bz=I(bz or 99,t.w)else bj=bj+1 end end end
local ci=n=='park'and bj+((u.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or r(T and T.open or 0,bj)a.bold(14,h+3,G(V[2]),300,19)a.text(14,h+28,(bz and(c('DGSŞF=Î*')..bz)or(ci>0 and c(': ')..ci or c('')))..' Â· '..G(V[5]),316,16)
local aw=cr and a.Works.plan(d,cr,'build',tostring(n),'city')a.btn(336,h+2,136,48,aw and a.dollars(a.Works.usual(d,aw))or c(' '),function()if aw then a.Works.tender(aw)else a.err=c('÷[XV^BtdèCjDM*Z-ÃYE=D.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,c('ÀÊ*VFÇÏ'),function()a.Town.show(d)end)a.btn(244,664,228,56,c('ö '),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c('ú'),bh,100)a.text(16,246,c('şEÒGt=Î*')..A.termWeeksLeft..c(' sMeC$')..A.mayorSalary()..c('/= sGw')..(k.terms+1)..c('  3'),448,17)
local h=276
local function y(c0,aC)a.btn(8,h,464,54,c0,aC);h=h+60 end
y(c('À  Â· 3  Â·  +4'),ad(function()if B()-k.meet<7 then return false,c('ÀoÁÉ^hIJé=Îõ.')end
if not a.Week.spend(180)then return false,a.err end
return E.tx(function()k.meet=B();A.changeApproval(d,4);N.gainCraft(b,16,2);b.stress=I(100,(b.stress or 0)+5);a.err=c('÷GwPFoùË[ôIÆ BX&ÊXVD.');return true end)
end))y(c('ÀGæ= qDyùfs2 '),ad(function()if B()-k.grant<90 then return false,c('ÀGæÏ×JéBÍùHĞ•ÿÁ ')..(90-B()+k.grant)..c(' .')end
if not a.Week.spend(120)then return false,a.err end
return E.tx(function()k.grant=B()local K=D(100)<=35+ac(N.craftLevel(b,16)/2)+b.stats[5]*2
local j=120+(u.class or 1)*110
if K then A.treasury[d]=be+j;a.err=c('÷ZÓùAMA')..a.dollars(j)..'.'else a.err=c('÷ZÓùAiU@*ûşNSÍü.')end
return true
end)end))y(k.debt>0 and c('Ğ“èW^pÁ*DMI')..a.dollars(k.debt)or c('ößIdèW^pÁ]$600'),ad(function()if k.debt>0 then return false,c('Ğ“SëE$24é=Îõ.')end
return E.tx(function()k.debt=690;A.treasury[d]=be+600;a.err=c('ı&LL=YHöJKE$24é=Îõ.');return true end)end))y(c('ößI TfôC$60'),function()
a.confirm(c('ØDæzåéTÌ?'),c('şhBeF×Ç~ÏÔYBuHĞ¢AFiäìBELZAÍùtõ.'),ad(function()
if be<60 then return false,c('ı&ä.')end
return E.tx(function()A.treasury[d]=be-60;b.cash=b.cash+60;k.took=k.took+60;k.susp=I(100,k.susp+22);a.err=c('øÃjpU@HıUŞ.');return true end)
end),c('ö'))end)y(c('Ğ£Btiäå'),function()a.confirm(c('Ğ£BrLDAÑJ?'),c('÷uõÿCÒfjJCó]NÜ LX.'),function()E.tx(function()k.fall(c('öfBtiäq.'))end);a.screen='politics'end,c('Ğ£'))
end)if A.lastActionMsg then h=a.wrap(A.lastActionMsg,h+6,444,22,3)end
a.wrap(c('ú+ÇOCOC22% @BT&OC-$300*ñÔOÔeHşC=ÎBjdèAZCîKdÈñ.'),r(h+6,660),444,21,3)
else
local z=u.d
local h=212
local function bu(j,w)a.bold(16,h,j,170,19);for i=1,10 do local s=190+(i-1)*22;if i<=w then a.ink(s,h+4,18,14)else a.box(s,h+4,18,14)end end;a.bold(416,h,tostring(w),50,20,true);h=h+36 end
bu(c('Ğœù'),z.care);bu(c('Ğ§'),z.clean);bu(c('À'),z.safe);bu(c('ş'),z.road)
h=h+6
local function bb(m,y)a.text(16,h,m,270,18);a.bold(280,h,tostring(y),186,19,true);h=h+30 end
bb(c('Ğ–'),a.num(z.pop));bb(c('Ğ˜ÿ '),a.num(z.seek));bb(c('Ğ‘'),a.num(z.poor));bb(c('Àuíß'),a.num(u.firms))
bb(c('Ğ X@IBNEAX'),a.num(z.births)..' / '..a.num(z.deaths))local C,S=a.Past.ruinText(d)if C then h=a.wrap(c('Ğ“èRäYÓeUŞ*')..C..'.',h+4,444,22,2)end
a.btn(8,648,228,60,c('ÀÊÛdGÕ'),function()a.Town.show(d)end)
a.btn(244,648,228,60,c('ÀyY~XT'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function ar()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last={},nil,0,0,0,0,-99,-99,0,0,nil end
E.reg('mayor',{reset=ar,day_step=aN,city_mod=cI,extra=function()return{b=k.budget,c=k.camp,s=k.susp,t=k.took,n=k.terms,x=k.next,m=k.meet,g=k.grant,d=k.debt,a=k.away,l=k.last}end,setExtra=function(s)ar()k.budget,k.camp,k.susp,k.took,k.terms,k.next,k.meet,k.grant,k.debt,k.away,k.last=s.b or{},s.c,s.s or 0,s.t or 0,s.n or 0,s.x or 0,s.m or-99,s.g or-99,s.d or 0,s.a or 0,s.l
if next(k.budget)and#p.Cities()>0 then ah.refresh()end
end,deal_cards=function(aB)if k.camp then aB[#aB+1]={c('öfÑANÜ ')..r(0,k.camp.day-B())..c(' HsAer')..A.pollSupport(k.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cP},})
end
do
local a=E.V
local ac,I,r,Z,_=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c,W=a.L,a.roll
local p,ah,bB,Y,aT,A,k,ak,F=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=F.dice
local e={}a.Power=e
local function ar()e.st,e.dirt,e.honor,e.next,e.know,e.fell,e.no,e.app,e.perm,e.deny,e.trail,e.deal,e.pick,e.ch,e.sack,e.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
ar()function e.epoch(d)return d and e.fell[d]or 0 end
function e.law(d)return W(p.Cities()[d].country or 1,971,10)end
function e.takes(d)local u=p.Cities()[d]if not u or u.ghost or A.mayorCid==d then return false end
local ba,bd=e.law(d),u.d and u.d.safe or 5
if ba>=8 or bd>=9 then return false end
return W(d*61+e.epoch(d),972,60)+(8-ba)*5+(8-bd)*3>=44
end
local cz={{''},{' '},{''}}function e.lawWord(d)local j=e.law(d);return G(cz[j<=3 and 1 or j<=7 and 2 or 3])end
local function cn(d,al)local j=5+e.law(d)*3+(p.Cities()[d].d.safe or 5);return _(al and ac(j/2)or j,3,45)end
e.risk=cn
local function c5(d,J)local c2=aT.razeMan(Y.plan(d)[J])return Z((p.Cities()[d].class or 1)*18+c2*2*aT.wage(d)*0.35+aT.anger(d,J)*7)
end
function e.price(d,f)local u=p.Cities()[d]local v=u.class or 1
local j=f.k=='chief'and 30+v*25 or f.k=='roof'and 40+v*40 or f.k=='plot'and c5(d,f.i)or f.k=='case'and Z(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(u.class or 1)*30)*(f.f==4 and 2 or 1)+r(0,60-e.chance(d,f.f,f.b,f.d))*2
return r(20,Z(j/5)*5)end
function e.take(d,J,c3)local t=Y.plan(d)[J]local C={k='lot',c=c3}if t.t=='obj'then C.b,C.bk='bld',t.k
elseif t.t=='park'or t.t=='church'or t.t=='bank'or t.t=='club'then C.b,C.bk='bld',t.t
elseif t.t=='own'and t.o.k=='m'then C.b,C.bk='bld',tonumber(t.o.s)or t.o.s
elseif t.t=='own'and t.o.k=='clear'then C.b=nil
elseif t.t=='free'then C.b=nil
elseif Y.LAND[t.t]then C.b=t.t
else return false end
aT.drop(d,t)Y.own[d]=Y.own[d]or{}Y.own[d][J]=C
Y.touch();ah.refresh()return true
end
function e.forSale(t)
return t.t=='obj'and ah.private(t.k)end
function e.unseat(d)e.fell[d]=(e.fell[d]or 0)+1;e.no[d]=nil;if e.app and e.app.c==d then e.app=nil end end
function e.canAsk(d,J)local t=Y.plan(d)[J]if A.mayorCid==d then return false end
return t.t=='obj'and not(t.k>=5 and t.k<=8 or t.k==14)or t.t=='park'or t.t=='church'or t.t=='own'and t.o.k=='m'and not t.o.w
end
function e.buyPrice(d,J)local t=Y.plan(d)[J]local u=p.Cities()[d]local as=(bB.homePrice(u)or 400)*0.06*a.Ward.land(d,J)local T,cK=Y.grade(d,t.k,t.u)local cG=(t.k==13 and 1500 or t.k==21 and 4200 or 420)*(cK and 0.4 or 0.6+T*0.05)
return Z((as+cG)/5)*5
end
function e.buy(d,J)local t,b=Y.plan(d)[J],a.person
if not e.forSale(t)then return false,c('Ğ­ÃÕOCjÆÕÁŞ.')end
local j=e.buyPrice(d,J)if b.cash<j then return false,c('øCQÔ')..a.dollars(j-b.cash)..'.'end
return E.tx(function()b.cash=b.cash-j
a.log(c('Ğ—'),c('öåhEÅCráDW*')..ah.placeName(t.k)..', '..a.dollars(j)..'.')return e.take(d,J,j)end)end
function e.shut(d,J)local t=Y.plan(d)[J]
local f=t.t=='own'and t.o
if not f or f.k~='firm'then return false end
local x,j=aT.firm(f.f)if not x then return false end
return E.tx(function()if(x.acqK or 0)>0 then aT.drop(d,{t='obj',k=x.acqK,u=x.acqU})end
local da=ak.retail(x)ak.closeAndSellFirm(j)
Y.own[d][J]={k='lot',b='bld',bk=da and 19 or 13,c=Y.landPrice(d,J)or 20}for O,g in pairs(Y.own[d])do if g.f==x.id and g.k~='lot'then Y.own[d][O]={k='lot',b='bld',bk=13,c=20}end end
Y.touch()return true
end)end
local function bS(j)return j<=50 and 1 or j<=80 and 1.8 or 4 end
function e.chiefEra(d)return ac((a.year+W(d,975,4))/4)*100+e.epoch(d)*10+(e.sack[d]or 0)%10 end
function e.chief(d)return ah.mayor({originId=d*23+e.chiefEra(d)%9973})end
function e.chiefTakes(d)local u=p.Cities()[d]if not u or u.ghost then return false end
local ba,bd=e.law(d),u.d and u.d.safe or 5
if ba>=9 or bd>=10 then return false end
return W(d*67+e.chiefEra(d),976,60)+(8-ba)*4+(8-bd)*3>=36
end
function e.knownChief(d)local v=e.ch[d];if v and v.e==e.chiefEra(d)and v.k then return v.k==1 end end
function e.chiefFee(d)return Z((4+(p.Cities()[d].class or 1)*4)*bS(W(d*71+e.chiefEra(d),977,100)))end
function e.paid(d)return a.Street and a.Street.get().cop[d]and true or false end
function e.roofed(d)local C=e.roof[d];if C and C.e==e.epoch(d)and C.t>B()then return C.t-B()end end
local function aa(f)return f.k=='chief'end
local function cs(d,f)if aa(f)then return e.chiefTakes(d)end;return e.takes(d)end
local function c_(d,f)if aa(f)then return e.knownChief(d)end;return e.known(d)end
local function bo(d,f,w)
if aa(f)then e.ch[d]={e=e.chiefEra(d),k=w,no=e.ch[d]and e.ch[d].no}else e.know[d]={e.epoch(d),w}end
end
local function aY(d,f)if aa(f)then return e.chief(d)end;return ah.mayor(p.Cities()[d])end
local function cM(d,f)if aa(f)then local v=e.ch[d];return v and v.e==e.chiefEra(d)and v.no or-999 end;return e.no[d]or-999 end
local function cq(d,f)if aa(f)then local v=e.ch[d]or{};e.ch[d]={e=e.chiefEra(d),k=v.e==e.chiefEra(d)and v.k or nil,no=B()}else e.no[d]=B()end
end
function e.need(d,f)local T=aa(f)and bS(W(d*71+e.chiefEra(d),977,100))or bS(W(d*59+e.epoch(d),974,100))
return r(20,Z(e.price(d,f)*T/5)*5)end
local function cT(d,f,j)return _(Z(cn(d)*e.need(d,f)/r(1,j)),3,45)end
function e.offer(d,f,j)local b=a.person
if b.cash<j then return false,c('øCQÔ')..a.dollars(j-b.cash)..'.'end
if B()-cM(d,f)<60 then return false,c('örğCÒä@BAïHÀXSCqÍù.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return E.tx(function()local aJ,aR=aY(d,f),e.need(d,f)
f.n=(f.n or 0)+1
if not cs(d,f)then
bo(d,f,0);cq(d,f)A.addFame(d,-5)if D(100)<=20+e.law(d)*5 then
a.EduLaw.openCase(d,c('À'),Z(I(j,400)/2),15,7)e.msg=aa(f)and aJ..c(' òÍSeÔhBFBLßHÚßCîBATÑ„HşhBïÌÓF NÜ =Îõ.')
or aJ..c(' YàÔVqL DyHöXK@ùNHşhBDMÄIRF× NÜ =Îõ.')else e.msg=aJ..c(' ioK&WïFLZ]&e*ûØNSHĞ˜ ïIpGCrZ^îGÉü.')end
a.log(aa(f)and c('Àù')or c('ĞœÑ'),c('ößqjíÓ.'))return true
end
if j<aR then
bo(d,f,1)if f.n>=4 or j<aR*0.2 and f.n>=2 then
cq(d,f)e.msg=aJ..c('RäÁ*ûĞœfRBJ]TÁVCÇüHÀqÍùtõACjXS.')
else
f.say=j<aR*0.35 and c('ûĞ­Ã&á? Ğ¯ jõ áüH÷AçÖÎ.')or j<aR*0.7 and c('ûĞ¯ ÈEHĞ“[SCGóFYVçGóü.')
or c('ûÚBJMHĞ•ÿÁ -IGóü.')end
return true
end
b.cash=b.cash-j
bo(d,f,1)if f.k=='plot'then e.take(d,f.i,j)elseif f.k=='permit'then e.perm[e.key(d,f.f,f.b)]={t=B()+180,d=f.d};if e.app and e.app.c==d then e.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then e.roof[d]={e=e.epoch(d),t=B()+180}elseif aa(f)then local aj=a.Street.get();aj.cop[d]=e.chiefEra(d);local bm=p.Cities()[d].country;aj.heat[bm]=r(0,(aj.heat[bm]or 0)-20)end
e.trail[#e.trail+1]={c=d,s=j,r=cT(d,f,j),w=12,h=aa(f)and 1 or nil}e.msg=aJ..(f.k=='plot'and c(' OàÔzå*ûĞ—ÕOCíËeoÉHşFôXüHĞ£áîRFMCÎEALW.')
or f.k=='permit'and c(' äKËj*ûĞ­WÈéYÁÉ zTüHãÇOCDÔLX.')or f.k=='roof'and c(' oÔ&TCdèAzwBÔtÁ*ûĞ—ÍIÁ LWVüHÀyXAÙwBU.')
or aa(f)and c(' ÊÁKWïKtôÑ„FABtTàHĞ‘Ü WtRKdJEğHĞ¢òIWïKÌh Tõ =Îõ*')..a.dollars(e.chiefFee(d))..'.'
or c(' ÓäÔqBGÔÁéTHûıWCÎ? øCqOTWçÎü.'))a.log(aa(f)and c('Àù')or c('ĞœÑ'),(aa(f)and c('öf+d[@ÄIrYMOW]LÓù*')or c('öf+d[@ÄIrÑG*'))..a.dollars(j)..'.')
return true
end)end
function e.ask(d,f)local b=a.person
if b.cash<5 then return false,c('øğ×$5 &dÿO.')end
if not a.Week.spend(120)then return false,a.err end
return E.tx(function()b.cash=b.cash-5
bo(d,f or{},cs(d,f or{})and 1 or 0)
return true
end)end
function e.known(d)local i=e.know[d];if i and i[1]==e.epoch(d)then return i[2]==1 end end
function e.go(f)e.deal=f;e.msg=nil;a.screen='bribe'end
local function cN()local d,f,b=p.S(a.hero),e.deal,a.person
if not d or not f or A.mayorCid==d and not aa(f)or f.k=='case'and not a.EduLaw.legalCase and not e.msg then a.screen=d and'place'or'map';return end
local u=p.Cities()[d]local bi=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(c('ãd[ Ü UP'),p.title(u))local aJ,i=aY(d,f),c_(d,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aJ,cid=d,craftId=aa(f)and 24 or 16,slot=aa(f)and 71 or 70},nil)
a.bold(136,78,(aa(f)and c('øMOwLÓùB')or c('ĞœÑ '))..aJ,334,20)a.text(136,108,i==nil and c('Ğ‘NÁKÓFfjYU')or i and c('Ğ“[ßFNÁHĞ˜ ÕqDGS')or c('Ğ“[ßFÅÉHşCÖV'),334,17)
a.text(136,134,c('Ú+éDJ=*')..e.lawWord(d),334,17)a.text(136,160,c('ö dèC')..u.d.safe..'/10 Â· '..c('  ')..a.dollars(b.cash),334,17)if e.msg then
local h=a.wrap(e.msg,216,444,27)
a.btn(8,r(380,h+24),464,68,c('ş'),function()e.msg,e.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or bi end)a.bottom(function()e.msg,e.deal=nil,nil;a.screen=bi end)return
end
if aa(f)and e.paid(d)then
a.wrap(c('ûöÁ LWVFdè SHĞRfSFSüHıõ =Îõ XK')..a.dollars(e.chiefFee(d))..'.',216,444,27)
a.btn(8,400,464,62,c('ÀNÅËQS'),function()E.tx(function()a.Street.get().cop[d]=nil;return true end)end)a.bottom(a.go(bi));return
end
local b0=f.k=='plot'and c('øğh áîwùPWFL V*')..Y.nameOf(d,f.i)or f.k=='case'and c('øğ×pİIÎ*')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and c('øğ×JÇO*')..e.title(f.f,f.b)or f.k=='roof'and(e.roofed(d)and c('úÛğCíİeÔeFÿÁ =*')..e.roofed(d)..c('HĞœ×ÆS')or c('ÀDILXAjpáÔe =pWÉ Î'))
or c('ÀDILÓù~ioKtzõ îGÌ*ÇCÖÊÒFhCG')local h=a.wrap(f.say or b0..'.',208,444,24,3)local m,y=a.Odds.guess(e.need(d,f),d*83+(aa(f)and 1 or 2))
h=a.wrap(m and i~=false and c('Ú-eFÙWqPqÌ×')..a.dollars(m)..c('â€“')..a.dollars(y)..'.'or c('÷WEÛUF=ÅVHúO]QKÖVçWïÙFz]MEBê.'),r(h+4,262),444,21,2)
local function ad(aC)return function()local K,V=aC();if not K then a.err=V or c('÷ .')end end end
h=r(h+6,312)if i==nil then a.btn(8,h,464,52,c('÷YMAJËs2 F$5'),ad(function()return e.ask(d,f)end))end
f.sum=_(f.sum or 50,5,r(5,b.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local dh=b.cash>=15000 and 100 or b.cash>=1500 and 10 or 5
for O=0,2 do local j=dh*({1,5,20})[O+1]a.btn(8+O*156,428,152,50,'+'..j,function()f.sum=f.sum+j end)
a.btn(8+O*156,482,152,50,'-'..j,function()f.sum=r(5,f.sum-j)end)end
a.btn(8,540,464,64,c('ÀyætWïK')..a.dollars(f.sum),function()if(f.n or 0)>0 then ad(function()return e.offer(d,f,f.sum)end)();return end
a.confirm(c('şËßå?'),a.dollars(f.sum)..c('HĞ§ÅÉ^iTÔBÏÔLËLÓùõHıÃNÁFÎÔÁ JF×ÿÁ BÍùAÑÃÏÔ*ZA.'),ad(function()return e.offer(d,f,f.sum)end),c('ş'))
end)a.wrap(c('Ğ©uİ^WïKLáÔBôU*ó]yCMF]hCyÙõH÷ VÒ]PWéTUCÁ YËpV[.'),612,444,21,4)
a.bottom(a.go(bi))end
local cB={3,1,1,1,2}function e.key(d,x,y)return d..':'..x..':'..y end
function e.needs(x)return x==3 or x==4 or x==5 end
function e.title(x,y)return a.lower(c(ak.FORMATS[x][2],ak.FORMATS[x][3]))..', '..a.lower(ak.branchName(y))end
function e.granted(d,x,y)local s=e.perm[e.key(d,x,y)];return s and s.t>B()and s or nil end
function e.chance(d,x,y,z,bK)local u=p.Cities()[d]local v,j=u.class or 1,Y.districts(u)local a6,cg=z==1 and j>1,z==j and j>1 or j==1
local a7=u.d or{}local c6=(a7.poor or 0)/r(1,a7.pop or 1)
local cY=(a7.seek or 0)/r(1,(a7.seek or 0)+(a7.work or 0))local S={}local function Q(w,bc,a8)w=Z(w);if w~=0 then S[#S+1]={w,bc,a8}end;return w end
local n=62
n=n+Q(-cB[y]*(x==3 and 6 or 11)*(a6 and 1.7 or cg and 0.6 or 1)*(bK and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
n=n+Q(-(v-1)*(a6 and 13 or cg and 2 or 6),a6 and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',a6 and'the centre of a rich town'or'the town is not poor')n=n+Q(I(26,c6*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')n=n+Q(I(24,cY*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local aK=a.Ward.info(d,z).wealth
if j>1 then n=n+Q((5-aK)*2,aK>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',aK>5 and'a rich district'or'a poor district')end
if a6 and v>=2 then n=n+Q(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
n=n+Q(I(8,A.getFame(d)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then n=n+Q(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(S,function(s,h)return math.abs(s[1])>math.abs(h[1])end)return _(n,2,97),S
end
function e.fee(d)return 8+(p.Cities()[d].class or 1)*8 end
function e.filterCost(x)return Z(ak.FORMATS[x][4]*0.22)end
function e.file(d,x,y,z,bK)local b,j=a.person,e.fee(d)if e.app then return false,c('úqàqğCJQoeõ.')end
local i=e.key(d,x,y)if(e.deny[i..':'..z]or 0)>B()then return false,c('Ğ—ÍIğCiTMH÷VANÜ ')..(e.deny[i..':'..z]-B())..c(' .F@Bzd^J.')end
if b.cash<j then return false,c('ø ')..a.dollars(j)..'.'end
if not a.Week.spend(60)then return false,a.err end
return E.tx(function()b.cash=b.cash-j
e.app={c=d,f=x,b=y,d=z,k=bK and 1 or nil,t=B()+6+D(9)}a.log(c('Ğ‘'),c('ÀX×ÆO*')..e.title(x,y)..'.')return true
end)end
function e.answer()local m=e.app
if not m then return end
e.app=nil
local i=e.key(m.c,m.f,m.b)local v,S=e.chance(m.c,m.f,m.b,m.d,m.k)local n
if D(100)<=v then e.perm[i]={t=B()+180,d=m.d,k=m.k};n=c('ãÇOCLóV*')..e.title(m.f,m.b)..c('HşDÔLX.')
else
e.deny[i..':'..m.d]=B()+60
local C;for H,s in ipairs(S)do if s[1]<0 then C=c(s[2],s[3]);break end end
n=c('ú: ')..e.title(m.f,m.b)..(C and c('HÀoY*')..C or'')..'.'end
a.log(c('Ğ‘'),n)return n
end
function e.sign(d,x,y,z)
local v=e.chance(d,x,y,z)return E.tx(function()e.perm[e.key(d,x,y)]={t=B()+180,d=z}local j=4+ac(r(0,70-v)/6)A.changeApproval(d,-j);k.susp=I(100,k.susp+12)a.err=c('ÀXÄVHĞ“è ÑÃpU@*XÖÇOC-')..j..'%.'
return true
end)end
function e.settle(x,s)local u=p.Cities()[x.cid]local z=_(s and s.d or 1,1,Y.districts(u))local c4=Y.plan(x.cid)local n=W(x.cid*7+x.id,973,36)for H,b0 in ipairs({'free','field','wood','ruin','house'})do
for O=0,35 do
local J=(z-1)*36+(n+O-1)%36+1
if c4[J].t==b0 then Y.own[x.cid]=Y.own[x.cid]or{};Y.own[x.cid][J]={k='firm',f=x.id};Y.touch();return J end
end
end
end
function e.open(d,x,y)local s=e.granted(d,x,y)if not s then return false,c('øğ×JÇOCdGÕ.')end
local bO=s.k and e.filterCost(x)or 0
if a.person.cash<ak.FORMATS[x][4]+80+bO then return false,c('ø ')..a.dollars(ak.FORMATS[x][4]+80+bO)..'.'end
local K,g=ak.openNew(d,x,80,nil,false,y)if not K then return false,g end
a.person.cash=a.person.cash-bO
e.perm[e.key(d,x,y)]=nil
e.settle(ak.firms[#ak.firms],s)return true
end
local function cQ()local d,f=p.S(a.hero),e.pick
local u=d and p.Cities()[d]if not u or u.ghost or not f then a.screen='business';return end
local j=Y.districts(u)f.d=_(f.d or j,1,j)
local aM=ak.chosenBranch or 1
a.header(c('ãÇOC&ÆXD['),e.title(f.f,aM))local m=e.app
if m then
a.wrap(c('ıÄ~JQoeU*')..e.title(m.f,m.b)..', '..p.title(p.Cities()[m.c])..c('HúÔ=^NÜ ')..r(1,m.t-B())..'.',90,444,28)
if m.c==d and A.mayorCid~=d then a.btn(8,230,464,62,c('Úd[ærÑG'),function()e.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,c('úZËÆO'),function()E.tx(function()e.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local s=e.granted(d,f.f,aM)if s then
a.wrap(c('ãÇOCÅ*')..a.Ward.name(d,s.d or 1)..c(', ÿÁ  ')..s.t-B()..c('HşPEiGUŞéÑZ]J=FáîwL =çdè ğCiÁ.')..(s.k and c(' ÀEàCÌfÑ„@İ*ÿÁ ')..a.dollars(e.filterCost(f.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,c('ú Â· ')..a.dollars(ak.FORMATS[f.f][4]+80+(s.k and e.filterCost(f.f)or 0)),function()local K,V=e.open(d,f.f,aM)if K then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c('Ğ“CäS'),448,20)local Q=ac(464/j)for i=1,j do
a.btn(8+(i-1)*Q,102,Q-4,54,j==1 and c('Ğ£ ')or a.Ward.name(d,i),function()f.d=i end)if i==f.d then a.ink(14+(i-1)*Q,148,Q-16,5)end
end
a.btn(8,166,464,54,(f.k and'â— 'or'â—‹ ')..c('ÚäæÑ„@fs')..a.dollars(e.filterCost(f.f)),function()f.k=not f.k end)
local v,S=e.chance(d,f.f,aM,f.d,f.k)a.bar(236,c('Ğ¨'),v,100)local h=280
for i=1,I(5,#S)do a.bold(16,h,(S[i][1]>0 and'+'or'')..S[i][1],60,19);a.text(80,h,c(S[i][2],S[i][3]),384,19);h=h+28 end
h=432
local function ad(aC)return function()local K,V=aC();if not K then a.err=V or c('÷ .')end end end
a.btn(8,h,464,62,c('ÀXËÆOCs1 F')..a.dollars(e.fee(d)),ad(function()return e.file(d,f.f,aM,f.d,f.k)end))if A.mayorCid==d then
a.btn(8,h+72,464,62,c('ÀXÄËÏqô'),function()
a.confirm(c('ÀXÄËÏqô?'),c('Ğ‘DGF×dè SFTwÑRÕÁKàBôHĞ£ÁKXÖÇOFBÑ]ÏÔpßëÇ.'),function()e.sign(d,f.f,aM,f.d)end,c('À'))
end)else a.btn(8,h+72,464,62,c('Úd[ærÑG'),function()e.go({k='permit',f=f.f,b=aM,d=f.d})end)end
a.wrap(c('úÔíÁKNÜ XÌ-C=ÎHÚCiTAÏ×ÒJIzd^JÛ@Bzõ iJFAÍILÆËVANÜ AÍù.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function e.clerk()local O=a.Jobs and a.Jobs.current;return O and O.craftId==16 and O or nil end
function e.office()return A.mayorCid>0 and'mayor'or e.clerk()and'clerk'or nil end
function e.dirty()return e.st=='take'end
local function b8(w)if A.mayorCid>0 then k.susp=_(k.susp+w,0,100)else e.dirt=_(e.dirt+w,0,100)end end
F.ext.dirt=function(H,w)b8(w);return w>0 and c('ú ÑZ]ÏKQ.')or nil end
F.ext.honor=function(H,w)e.honor=e.honor+w end
F.ext.pay=function(H,w)local O=e.clerk();if O then O.weeklyPay=Z(O.weeklyPay*(1+w/100));return c('Ğ– +')..w..'%.'end end
F.add({g_permit={t={'úNuItWo+Ç'},x={'Ğ¥ÛÍ@BÁKàqUõ =ÎõH÷X~ÛíÁ rZZHĞ¢KÁ^BS.'},
o={{{'ö '},{cash=45,dirt=14,honor=-3},{'Ğ‘àAYÊIJHıÇAtZCjEñô.'}},{{'öËàqÜ ZÙ'},{fame=3,honor=2,energy=-5},{'úÛJDNëBZKÑŠP FE&ÅOù.'}},
{{'ÀDIÁFTRô'},{honor=1,stress=2},{'Ğ‘àAÒANÜ =ÎõHĞ¢KwZRÇhBLMBzdqiÎ.'}}}},g_land={t={'ıJY~T'},x={'ØDGÿwÆKSËï DÁHøATC~ÑZçQKXV^ZêHö CK$90.'},
o={{{'ÚäæZå'},{cash=90,dirt=24,fame=-3,honor=-4},{'öÍV^TBÜÓH÷ÙowrU^òIîS.'}},{{'ö=DBÎE&ÖJO'},{fame=6,honor=3,stress=6},{'ÀoBôFÕCdH÷ï DMëG.'}}}},
g_nephew={t={'À'},x={'øMOwÆKßI&JiqOTHÀOwÔDUIByCOóçjİeU.'},o={{{'ö'},{dirt=6,pay=4,stress=3},{'úÛDKtHĞåDìÙFd[SFÇJY.'}},
{{'Ğ£DGæÅÉ^Ñph'},{honor=2,fame=2,stress=5},{'ÀÖu@Aì ØÇHÀOwDÌ RuF×reO.'}}}},g_folder={t={'Ğ§ğ^Dy'},x={'öfÄMBÇBBYBqñuAETUqÄ*Ñ„@FFQHöAÑ„@~ZCÅFÆt=Á îKûLìjNÁü.'},
o={{{'ú=DBÄwÆåGz'},function(b,m)e.honor=e.honor+4;local v=m.c or p.S(a.hero);if v and A.mayorCid~=v and e.takes(v)and D(2)==1 then e.ousted(v);return c('ÀiÌBAOqBÒÌBÑJHö dèCVÒ^ÑH')..F.fx(b,{fame=10,stress=10},m)end;return F.fx(b,{fame=6,stress=10},m)end,{'÷u òIKtzd]TUHĞ¢]ÇÁT.'}},
{{'ÚÆæ+õ'},{cash=70,dirt=20,honor=-4},{'ÀGR^Ñ„@BÄJ@BiUåHÚNwJÒ.'}},{{'Àyæ&Å'},{stress=7},{'÷ÇBfÙwBjYÓ.'}}}},
g_black={t={'ÀÄEÜ LÄ'},x={'ûĞœRÁ Y]EeqTH$80éEqzÕFYCYõKDMÉüHÀQY~àìÜ fûü.'},
o={{{'ÀyæhBtÈ'},{cash=-80,stress=6},{'Ğ§NÜ hItCMAJÄTHÚ+ÉCõ.'}},{{'ø '},{dirt=15,stress=10},{'ÀÄEEÒHĞ¢]çLìSõ.'}},
{{'ÚOëBïÌIáD'},function(b,m)if b.cash<120 then a.err=c('ø $120.');return false end;b8(-60);e.honor=0;return F.fx(b,{cash=-120,fame=-6,stress=-8},m)end,{'örizMBòuRôBBÆD@H÷ËDMEó.'}}}},
g_pie={t={'ÀG &L+WO'},x={'ıZ-Ãä@ G rpÄW*ûöfòÒFÃjüHØÄqLÄMAëÓù.'},
o={{{'ãÎæriÎ'},{mood=12,stress=-8,fame=4},{'ÀG rTîHúÎRòÒCAX pyM.'}},{{'öNÌ*LÕBpÇÿh'},{honor=3,fame=2,mood=-4},{'Ğ£ÓùAÖÎFLZ]peMAÿÁ y.'}}}},
})local a4={'g_permit','g_land','g_nephew','g_folder'}function e.ousted(d)e.fell[d]=e.epoch(d)+1
a.log(c('÷'),c('ĞœÑABAßê*')..p.title(p.Cities()[d])..c('HøÒ^Ñ*')..ah.mayor(p.Cities()[d])..'.')
end
local b7={{'honest',{'Ğ§'},{'øBZZFBWïZHãéBÍùAíìBÅVDFÑqJDÁKXÖÇOFäİCufpeõŞ.'}},
{'mid',{'ıwLSŞ'},{'÷BjÆSF×ÇUCT^J EÅ.'}},{'take',{'Ğ‘'},{'ıõ =Îõ =KhF×JDÁKowÇFAB[=OHĞœÑ ÏÔißIBáDVCÕO.'}},
}function e.income(d)local v,O=p.Cities()[d].class or 1,e.clerk();return A.mayorCid==d and 20+v*15 or 4+v*3+(O and O.tier or 1)*4 end
local function cR()local t=e.office()if not t then a.screen='deals';return end
local d=t=='mayor'and A.mayorCid or e.clerk().cid
a.header(c('ıRfğS'),t=='mayor'and c(' Ñ')or e.clerk().posTitle)local h=78
for H,n in ipairs(b7)do
a.card(8,h,464,124,function()E.tx(function()e.st=n[1];return true end)end)if e.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(e.st==n[1]and'â— 'or'â—‹ ')..G(n[2])..(n[1]=='take'and' Â· +'..a.dollars(e.income(d))..c('/')or''),430,21)a.wrap(G(n[3]),h+42,432,23,3)h=h+134
end
local z=t=='mayor'and k.susp or e.dirt
a.bar(h+6,c('÷'),z,100)a.wrap((e.st=='honest'and t=='clerk'and c('şEíB=Î*')..r(1,12-e.honor)..'. 'or'')
..c('Ú+éDJ=*')..e.lawWord(d)..c('HĞ§]ÛDGF]DÇCYXKu.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function b2(b,R)local function ag(n)if R and not R.stopReason then R.stopReason=n end end
for i=#e.trail,1,-1 do
local y=e.trail[i]y.w=y.w-1
if D(1000)<=y.r*10/12 then
table.remove(e.trail,i)if y.h then e.sack[y.c]=(e.sack[y.c]or 0)+1;a.Street.get().cop[y.c]=nil;a.log(c('÷'),c('øMOìLÓùBBAßê*')..p.title(p.Cities()[y.c])..'.')
elseif A.mayorCid~=y.c then e.ousted(y.c)end
a.EduLaw.openCase(y.c,c('ş '),y.s,20,7)ag(y.h and c('ößìÊ*YMOìLÓùBÓFerÁK.')or c('ößìÊ*ÑAÓFerÁK.'))
elseif y.w<=0 then table.remove(e.trail,i)end
end
local bL=a.Street.get().cop
for v,g in pairs(bL)do
local cl=e.chiefEra(v)if g==true then bL[v]=cl elseif g~=cl then bL[v]=nil;a.log(c('Àù'),p.title(p.Cities()[v])..c('*VÒ^YMOwLÓùF')..e.chief(v)..c('Hú äİ WïÙ ÛjYU.'))end
end
for v,C in pairs(e.roof)do if C.t<=B()or C.e~=e.epoch(v)then e.roof[v]=nil end end
for i,s in pairs(e.perm)do if s.t<=B()then e.perm[i]=nil end end
for i,z in pairs(e.deny)do if z<=B()then e.deny[i]=nil end end
local t=e.office()if not t then e.dirt=r(0,e.dirt-1);e.honor=0;return end
local d=t=='mayor'and A.mayorCid or e.clerk().cid
local de=0.5+e.law(d)/10
if e.st=='take'then
local j=e.income(d)b.cash=b.cash+j;if R then R.earned=(R.earned or 0)+j end
e.honor=0
if t=='mayor'then k.susp,k.took=I(100,k.susp+3),k.took+j else e.dirt=I(100,e.dirt+3)end
elseif e.st=='honest'then
e.honor=e.honor+1
if t=='mayor'then k.susp=r(0,k.susp-1);if e.honor%2==0 then A.changeApproval(d,1)end
else
e.dirt=r(0,e.dirt-2)if e.honor>=12 then
e.honor=0;local O=e.clerk();O.weeklyPay=Z(O.weeklyPay*1.06);A.addFame(d,4)
a.log(c('÷'),c('Ğ—AÅÌõ ğqí@BMe*')..a.dollars(O.weeklyPay)..c('é=Îõ.'))end
end
else e.dirt=r(0,e.dirt-1)end
if t=='clerk'and e.dirt>8 and D(1000)<=e.dirt*2.2*de then
a.EduLaw.openCase(d,c('ö'),60+e.dirt*2,30,7)a.Jobs.quit();e.dirt=0
ag(c('ÀGïìYAuRZ:Rf[hFYYh .'))return
end
if B()>=e.next and p.S(a.hero)==d then
local z=t=='mayor'and k.susp or e.dirt
local i=z>=22 and D(2)==1 and'g_black'or e.st=='honest'and D(4)==1 and'g_pie'or a4[D(#a4)]if i~=e.last and F.push(i,{c=d})then e.last=i;e.next=B()+18+D(16)end
end
end
local function aN(b,R)if e.app and B()>=e.app.t then local n=e.answer();if R and n and not R.stopReason then R.stopReason=n end end
end
local b6={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}E.reg('power',{reset=function()ar();e.last=nil end,week_end=b2,day_step=aN,extra=function()local s={};for H,i in ipairs(b6)do s[i]=e[i]end;return s end,
setExtra=function(s)ar();for H,i in ipairs(b6)do if s[i]~=nil then e[i]=s[i]end end end,deal_cards=function(aB)if e.app then aB[#aB+1]={c('ãÇO*iÔ=^NÜ ')..r(1,e.app.t-B()),function()e.pick={f=e.app.f,d=e.app.d};a.screen='permit'end}end
local t=e.office()if t then local n;for H,g in ipairs(b7)do if g[1]==e.st then n=G(g[2])end end;aB[#aB+1]={c('÷: ')..a.lower(n),a.go('stance')}end
local bV=a.EduLaw.legalCase
if bV and p.S(a.hero)==bV.cid and A.mayorCid~=bV.cid then aB[#aB+1]={c('ØßIÎENÜ ÑJ'),function()e.go({k='case'})end}end
end,screens={bribe=cN,permit=cQ,stance=cR},})
end
do
local a=E.V
local ac,I,r,Z,_=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c=a.L
local p,N,F,ab=a.World,a.Hero,a.Scene,a.EduLaw
local function G(w)return c(w[1],w[2])end
local function B()return a.elapsed or 0 end
local D=F.dice
local ae=12345
local function aq(ay)ae=ae%44488*48271-ae//44488*3399;if ae<=0 then ae=ae+2147483647 end;ae=ae-(a.hr or 1)%100003;if ae<=0 then ae=ae+2147483646 end;return ae/2147483647*100<ay end
local o={next=40,seen={},msg=nil}
a.Body=o
o.lot=aq
function o.die(bJ,br)local b=a.person
if not b or not b.alive then return end
b.alive,b.health,b.deathCause,b.deathNote=false,0,bJ,br
ab.checkDeathBio()end
local an={heart={{'Ğ‘yVCNù'},{'XTFÕKtz'},1.2,25,nil,{'TBBÇ'}},
tb={{'Ğ¢Á'},{'TPF EóJ'},2,40,nil,{'óOCÁê'}},ulcer={{'Ğ¯ '},{' ÿ'},1.6,45,true,{'ù'}},
tumor={{'ú'},{'UCÜ íÉ'},4,80,true,{'ù'}},sugar={{'ş'},{'ABÊD'},2.6,22,nil,{'WfBU'}},
back={{'Ğ‘yY~Y'},{'G]jJÌŞ'},0,15,nil,{'  '}},}o.AIL=an
local cA={'heart','tb','ulcer','tumor','sugar','back'}local cC={{''},{''},{'Á'}}
function o.yearly(b,i)local m,u=N.age(b),p.city(a.hero)local z=u and u.d or{}local aj,O=b.stress or 0,a.Jobs and a.Jobs.current
if i=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+aj/60)elseif i=='tb'then return(a.year<1950 and 1.1 or 0.25)*((z.clean or 5)<=4 and 1.6 or 1)*(b.housing=='none'and 3 or 1)*(N.trait(b,'lungs')and 2 or 1)*((b.satiety or 60)<35 and 1.6 or 1)
elseif i=='ulcer'then return 0.9*(aj>50 and 2.5 or 1)*((b.satiety or 60)<40 and 2 or 1)elseif i=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((z.clean or 5)<=3 and 1.5 or 1)elseif i=='sugar'then return m<40 and 0.12 or 1.1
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
local function aP(g)return(g.h or 0)>B()end
function o.catch(b,i)b.ail=b.ail or{};if not o.find(b,i)then b.ail[#b.ail+1]={k=i,s=1};a.dirty=true end end
function o.treat(i)local b,d=a.person,p.S(a.hero)local g,J=o.find(b,i)if not g or not d then return false end
if aP(g)then return false,c('Ğ›óOCÿÁ DU.')end
local aj,aI=ab.localClinicState(d)if aj~='open'then return false,aI end
local j=o.price(i,g.s)if b.cash<j then return false,c('ø ')..a.dollars(j)..'.'end
if not a.Week.spend(240)then return false,a.err end
return E.tx(function()b.cash=b.cash-j
local cd,cW,cL=o.odds(i,g.s)local C=D(100)if C<=cL then o.die(i,c('úJù~ABáHĞ¥z ÎMRÁFÃÏ.'));return true end
if an[i][5]then b.energy=r(5,b.energy-40)end
local f=D(100)if f<=cd then table.remove(b.ail,J);o.msg=G(an[i][1])..c(': .')elseif f<=cd+cW then g.h=B()+182;g.s=r(1,g.s-1);o.msg=G(an[i][1])..c('*yÜISÊHĞ§NÜ LXAóOCYELZS.')
else g.f=B();o.msg=G(an[i][1])..c('*jLÏÈHĞœ×LÆËÿÁ J.')end
a.log(c('Ğ‘ù'),o.msg)return true
end)end
function o.price(i,n)return Z(an[i][4]*(0.7+n*0.3))end
function o.exam()
local b,d=a.person,p.S(a.hero)if not d then return false,c('öJBÅIZEtdGÕ.')end
local aj,aI=ab.localClinicState(d)if aj~='open'then return false,aI end
if b.cash<8 then return false,c('úi îK$8.')end
if not a.Week.spend(120)then return false,a.err end
return E.tx(function()b.cash=b.cash-8;b.exam=B()local j=0
for H,g in ipairs(b.ail or{})do if not g.v then j=j+1;g.v=1 end end
o.msg=j>0 and c('öJ Y@ëBZ-ÃpÄMHøByÜFEWZGRfjM.')or c('öJ LMFLDM BTM*ûĞ“XhüHø[çjYÓ.')
return true
end)end
local a2={leg={{'÷ÈàY~V'},7,2},arm={{'÷ÈàY~zT'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“T~JY'},3,1},ribs={{'÷ÈàÉCÁJ'},4,1},
}function o.hurt(b,i,S)local z=a2[i]if b.inj and b.inj.w>=z[2]then return end
b.inj={k=i,w=z[2]}b.health=r(8,b.health-8*z[3]);b.energy=r(5,b.energy-20)a.log(c('Ğ¢'),G(z[1])..'. '..(S or''))return G(z[1])..'. '..(S or'')end
function o.heal()
local b,d=a.person,p.S(a.hero)local f=b.inj
if not f or f.c then return false,c('Ğ¢JqğCQ.')end
if not d then return false,c('öJBÅIZEtdGÕ.')end
local aj,aI=ab.localClinicState(d)
if aj~='open'then return false,aI end
if b.cash<12 then return false,c('ø $12.')end
if not a.Week.spend(120)then return false,a.err end
return E.tx(function()b.cash=b.cash-12;f.c=1;f.w=r(1,math.ceil(f.w*0.6));o.msg=c('øM@BrBHØÁKDÇCBÜ È=O.');return true end)
end
local function cE(b,R)local ag
local bp=R and R.loadToday
local ct=(b.energy or 50)<30 and 1.6 or 1
local O=a.Jobs and a.Jobs.current
if bp and bp>=2 and O and aq((bp==3 and 0.1 or 0.035)*ct*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if D(100)<=4 then return o.die('work',c('÷ÙVwjäV@B[ÇH÷hqiD@B+Ï.'))end
ag=o.hurt(b,({'arm','cut','burn','leg','ribs'})[D(5)],c('÷@I&=HĞ¦ ÖJR]')..a.dollars(O.weeklyPay)..'.')
b.cash=b.cash+O.weeklyPay
if a.Maim and D(100)<=(bp==3 and 7 or 4)then ag=a.Maim.give(b,b.inj and b.inj.k=='burn'and'eye'or b.inj and b.inj.k=='leg'and'leg'or'arm',c('÷ÙVwäV@B&ôåqLFó]Y+.'))or ag end
end
local V,u=a.current(),p.city(a.hero)if(V==12 or V<=2)and a.heat(a.hero)<=2 and aq(0.03*ct*(N.age(b)>60 and 2.5 or 1))then
ag=o.hurt(b,D(2)==1 and'leg'or'arm',c('Ğ“yyÁFİùFBDhê.'))end
if not a.Street and u and not u.ghost and u.d and u.d.safe<=4 and aq(0.02*(5-u.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if D(100)<=3 then return o.die('crime',c('Ğ¢ÁÉ^òÈF[C=ÅÉH÷UPBOóçjÎ.'))end
local j=I(b.cash,10+ac(b.cash*0.15));if j>120 then j=120 end
b.cash=b.cash-j
ag=o.hurt(b,D(2)==1 and'ribs'or'head',c('ör@BBpJB')..a.dollars(j)..'.')
end
if aq(0.0006)then
local n=({{'ĞœyO~Õ@AtN[HÀX N[]BÒ.'},{'÷ İBM ñW^åñwÕHĞœ.'},{'Ğ£õFMQFÆXH÷uBLZ]Æï@B[.'},{'ÀIpİBÓW]JVF íÁRE=.'}})[D(4)]
return o.die('luck',G(n))end
return ag
end
function o.road(cX)local b=a.person
if not b or not b.alive or a.noEvents then return end
if aq(cX*0.012*(a.year<1960 and 1.3 or 1))then
if D(100)<=14 then o.die('crash',c('ĞœJ~+GFDÇÉ^zHĞ§fäV@ÄIt16:40.'));return end
a.err=o.hurt(b,({'ribs','head','leg','arm'})[D(4)],c('Ğeo~E+G.'))if a.Maim and D(100)<=7 then a.err=a.Maim.give(b,({'leg','lame','eye','arm'})[D(4)],c('Ğeo~E+G.'))or a.err end
end
end
function o.ageRisk(b)local m=N.age(b)return m<50 and 0 or I(60,1.5*1.1^(m-55)*(1.7-(b.health or 80)/130))end
function o.risk(b)local S,n={},0
local function Q(j,bc,a8)if j>=0.1 then n=n+j;S[#S+1]={j,c(bc,a8)}end end
Q(o.ageRisk(b),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')
for H,g in ipairs(b.ail or{})do
if g.v or g.s>=2 then local z=an[g.k];if z[3]>0 and not aP(g)then Q(g.s==3 and I(90,z[3]*40)or g.s==2 and z[3]*9 or z[3]*2.5,a.lower(G(z[1])),a.lower(G(z[1])))end end
end
local O,u=a.Jobs and a.Jobs.current,p.city(a.hero)if O and(O.load or 1)>=2 then Q((O.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(b.health or 80)<40 then Q((40-b.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(b.illness or 0)>=2 then Q(b.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(b.satiety or 60)<20 then Q(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if b.housing=='none'and not b.tent then Q(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if u and u.d and u.d.safe and u.d.safe<=4 then Q((5-u.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
Q(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(S,function(s,h)return s[1]>h[1]end)return I(99,n),S
end
local function aN(b,R)if not b.alive then return end
if b.inj then b.energy=r(0,b.energy-5*a2[b.inj.k][3])end
for H,g in ipairs(b.ail or{})do if g.s>=2 and not aP(g)then b.energy=r(0,b.energy-(g.s==3 and 10 or 4))end end
if a.noEvents then return end
local n=cE(b,R)if n and R and not R.stopReason then R.stopReason=n end
end
local cx={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function b2(b,R)if not b.alive then return end
local function ag(n)a.log(c('Ğ—'),n);if R and not R.stopReason then R.stopReason=n end end
local f=b.inj
if f then
if not f.c and(f.k=='cut'or f.k=='burn')and aq(a.year<1943 and 14 or 6)and(b.illness or 0)<2 then b.illness=2;ag(c('ã&[M@HøğhRJ.'))
elseif a.Maim and not f.c and f.k=='cut'and(b.illness or 0)>=2 and aq(a.year<1943 and 16 or 5)then ag(a.Maim.give(b,D(2)==1 and'arm'or'leg',c('ãqpD@HĞ¥zRJ .'))or'')end
f.w=f.w-1
if f.w<=0 then
b.inj=nil
if not f.c and(f.k=='leg'or f.k=='arm')and D(100)<=30 then
local j=f.k=='leg'and 2 or 3;b.stats[j]=r(1,b.stats[j]-1)ag(G(a2[f.k][1])..c('*GÈIo[H')..N.statNames()[j]..' -1.')else ag(G(a2[f.k][1])..c(': .'))end
end
end
if a.noEvents then return end
if aq(o.ageRisk(b)/52)then
return o.die(N.age(b)>=65 and'age'or'heart',N.age(b)>=65 and c('öE=Ft[^LDPHøADyCDMë=+S^á.')or c('÷NùCäV@I&XFLuBÖVç.'))
end
for H,i in ipairs(cA)do if not o.find(b,i)and aq(o.yearly(b,i)/52)then o.catch(b,i)end end
for H,g in ipairs(b.ail or{})do
local z=an[g.k]if aP(g)then
elseif g.s==3 then
b.health=r(5,b.health-1)if z[3]>0 and aq(z[3])then return o.die(g.k,c('Ğ‘yÜIA+CeF×=YVd.'))end
elseif aq(g.k=='tumor'and 4 or 1.3)then
g.s=g.s+1;g.v=1
ag(G(z[1])..': '..G(z[2])..'. '..(g.s==3 and c('Ğ­ÃğC×~O.')or c('÷ZKLTQŞRJ.')))end
end
if B()>=o.next and p.S(a.hero)then
local aD=o.find(b,'heart')local a9={}for H,i in ipairs(cx)do if i=='b_side'and not o.seen[i]and D(4)==1 or i~='b_side'and(not o.seen[i]or B()-o.seen[i]>900)then a9[#a9+1]=i end end
local i=aD and aD.s>=2 and not aP(aD)and D(3)==1 and'b_heart'or a9[1]and a9[D(#a9)]
if i=='b_heart'and not aD and(N.age(b)<48 or D(3)>1)then i=nil end
if not i then o.next=B()+60 elseif F.push(i,{c=p.S(a.hero)})then o.seen[i]=B();o.next=B()+80+D(110)end
end
end
local function bk(m)local aj=m.c and ab.localClinicState(m.c);return aj=='open'end
local function am(bY,bJ,br,bR,bv)return function(b,m)local j=type(bY)=='function'and bY(b,m)or bY
if D(100)<=j then o.die(bJ,G(br));return G(br)end
return F.fx(b,type(bR)=='function'and bR(b,m)or bR,m)..(bv and' '..G(bv)or'')end
end
local function dm(i)return function(b)return o.hurt(b,i)or''end end
F.ext.hurt=function(b,w)return o.hurt(b,w)end
F.add({b_side={t={'ıyÔJe'},x={'øõ ÆÌÄ*JAOq[AÃ[Hı q[IDM y.'},
o={{{'ö yOùFôárCs$30'},function(b,m)if b.cash<30 and bk(m)then b.cash=0 elseif b.cash>=30 then b.cash=b.cash-30 end
local j=bk(m)and(a.year<1945 and 3 or 1)or 12
if D(100)<=j then o.die('side',c('şEJùBjQ@Eá.'));return''end
b.energy=20;return F.fx(b,{health=-6,stress=6},m)..(bk(m)and c(' ĞhùSHĞ¥z LTM çtCBuÈ@ pJ.')or c(' Ğ‘yOùf+]UFÇM Ñ„PN &åV]DyHÚÜÈ.'))end},
{{'Ğ“PìBNO'},am(30,'side',{'Ğ“Pq&hùKjÊHĞ­ÃYõKôFÃÆMFGCFÃÆM.'},{health=-20,stress=8},{'úD@HöJBLZ]YMBÑÃ+]BLÆ@ByCÙwjÎQ.'})}}},
b_heart={t={'Ğ¢ÅItz'},x={'øAÅOùCz DME=ó]QHĞ›e~zìğFò@AXKO.'},o={{{'÷ÅIBË&LÏÿIs$20'},function(b,m)b.cash=r(0,b.cash-20);if D(100)<=(bk(m)and(a.year<1960 and 8 or 4)or 18)then o.die('heart',c('ÚÏÿIMAEÅOùHøC+MAXÛÑÙ.'));return''end;o.catch(b,'heart');local g=o.find(b,'heart');g.v=1;return F.fx(b,{health=-18,stress=5},m)..c(' úTMH÷NùCòIYENIBS.')end},
{{'şBEeİ'},am(28,'heart',{'ıõ YBtpFğCLÁÌ.'},function(b)o.catch(b,'heart');o.find(b,'heart').v=1;return{health=-25}end,{'şBBÓHĞ£GRÁ ENF×È.'})}}},
b_gas={t={'÷JÉ^p'},x={'ö åj=KÃBFÃBñuê]LHĞ¢VFL zW^ê.'},o={{{'ÚUæW'},am(14,'fire',{'Ğ­Ã j.'},{hurt='burn',stress=8},{'Ğ­Ã jñô]HĞ‘G^LìU.'})},
{{'úİI×BÒ'},{stress=3,fame=2},{'úTMFH÷u ÖÎŞF×CÙ.'}}}},b_river={t={'ıowrÇê'},x={'ĞœMìÆM@ëL XÉ^ÏDHøè îKBñUUHöXAyXY.'},
o={{{'À'},am(function(b)return r(2,12-b.stats[2]-ac(b.energy/20))end,'river',{'ĞœMåRRZÌB&ÏDêH÷BjÒJÄHĞ•çYKLZR]=Fï=FçY.'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœËMB=Îõ V@Ae]G.'})},
{{'ıÌIïÁå'},{fame=5,mood=5,energy=-8},{'öNÁì+UPArUçJpHĞ¥Q@.'}},{{'ÚËG'},{fame=-3,mood=-8},{'öfBÅIGHöÙÿ@ İ.'}}}},
b_mush={t={'Ğ‘PFÇê'},x={'÷u íÁrWqoHúÛL+SP×JÒHûĞ¯ ÙêCõ IüFTM ñuFWZGqeùQ.'},
o={{{'ÚæÁ'},am(7,'food',{'÷uAiTM*qJÒ^o j+DMŞ.'},function(b)if D(3)==1 then b.illness=r(b.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷ TZWREpQPVHÚBEô.'})},
{{'ıJÒRGS'},{satiety=22,mood=5},{'÷u eSP×Lz@ Mù]RÄT.'}}}},b_dog={t={'Ğ§ğ~ÖT'},x={'÷ÖìrV^&ÏCå@AerAVqBAEÎHã&MhT.'},
o={{{'Ğ£Wé[Ks$15'},function(b,m)if b.cash<15 then a.err=c('øğ×$15HĞœ×i~fÆ.');return false end;return F.fx(b,{cash=-15,energy=-10,stress=5},m)end,{'÷GwWÈH÷ÖåRfòIYÁCMìBòÒ]òXSCÓù.'}},
{{'ÀGIBp'},am(9,'rabies',{'Ğ§NÜ ÍùRfÄMÄIäT&XHĞ‘ELV.'},{hurt='cut'},{'÷ÖìÆDEPAÈHĞ‘eU.'})}}},
b_roof={t={'ı Á'},x={'ıÔG×&LåHĞ›ÅOùAÅF+IÿÁ ÁFàDN íÁKtUï.'},o={{{'Ğ—MÜIÏ'},am(function(b)return r(1,5-ac(b.stats[3]/2))end,'fall',{'ıİRfLOÓH÷RP WGCLÑŠÁà.'},function(b)return D(12)>b.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'ÀXäæÙ'},{mood=-3},{'ı qÙ J CÑ„O.'}}}},b_bone={t={'Ğ Y~WD'},x={'úuFÿTFBz B+ÌFBTQH÷uBEDyqÆ+õKLæELX.'},
o={{{'÷ËEDy'},am(1,'bone',{'ú LXCL@BÿÁ ÌHÚZ]pU@.'},{health=-5,stress=6},{'Úe ÖRrpBÙFÃWDIUPAtJÑ„.'})},
{{'ØÅI'},am(5,'bone',{'Ğ¥ WDBjLÏFe]Z.'},{health=-9,satiety=5},{'ÀGÈHĞ©åRfr L jeU.'})}}},
})local function bM()local b=a.person
local C,S=o.risk(b)a.header(c('Ğ—'),a.years(N.age(b))..c(' suP +G~')..N.healthCap(b))a.bar(76,c('Ğ—'),b.health,100)a.bold(16,108,c('Ğ ÄwNUIAX*')..(C<1 and'<1'or tostring(Z(C)))..'%',448,22)
local n=''for i=1,I(4,#S)do n=n..(i>1 and', 'or'')..S[i][2]..' '..(S[i][1]<1 and'<1'or tostring(Z(S[i][1])))end
local h=a.wrap(c('Ğ˜ óçÊeUŞ*')..n..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function ad(aC)return function()local K,V=aC();if not K then a.err=V or c('÷ .')else a.err=o.msg end;o.msg=nil end end
if(b.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,N.illName(b.illness),420,19);a.text(18,h+32,c('ÆDA@B:RJ @BTD['),420,16);a.bold(446,h+12,'â€º',22,26);h=h+64
end
if b.inj then
a.card(8,h,464,58);a.bold(18,h+6,G(a2[b.inj.k][1]),300,19);a.text(18,h+32,c('pÁKNÜ =Î*')..b.inj.w..(b.inj.c and c(' Â· ')or''),310,16)if not b.inj.c then a.btn(344,h+6,122,46,c('Ğ“ Â· $12'),ad(o.heal))end
h=h+64
end
if a.Maim and p.S(a.hero)then local dk=a.Maim.rows(b,h);if o.msg then a.err=o.msg;o.msg=nil end;h=dk end
local aY=0
for H,g in ipairs(b.ail or{})do
if(g.v or g.s>=2)and h<540 then
aY=aY+1
a.card(8,h,464,58);a.bold(18,h+6,G(an[g.k][1])..' Â· '..G(cC[g.s]),320,18)
a.text(18,h+32,aP(g)and c('SÊFÿÁ =*')..g.h-B()or G(an[g.k][2]),320,16)if not aP(g)then
a.btn(344,h+6,122,46,c('Ğ›'),function()local v,aD,z=o.odds(g.k,g.s)a.confirm(G(an[g.k][1]),a.upper(G(an[g.k][6]))..', '..a.dollars(o.price(g.k,g.s))..c('HöKñô*')..v..c('%F=K&LX*')..I(100-v,aD)..'%'..(z>0 and c('HĞ ÄwNUI&Dy*')..z..'%'or'')..'.',ad(function()return o.treat(g.k)end),c('Ğ›'))
end)end
h=h+64
end
end
if aY==0 and not b.inj and(b.illness or 0)==0 then h=a.wrap(c('öfOóçjDUHĞ­ÃGF×=WZİCyÜBYMAyQ*JéX îKÆBi.'),h+6,444,24)+8 end
a.btn(8,610,228,62,c('ú Â· 2 , $8'),ad(o.exam))a.btn(244,610,228,62,c('Ğ‘ù'),a.go('clinic'))if b.exam then a.text(16,582,c('ÚuO^i =^Yp*')..B()-b.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
E.reg('body',{reset=function()o.next,o.seen,o.msg=40,{},nil end,day_step=aN,week_end=b2,extra=function()return{n=o.next,l=o.seen,r=ae}end,setExtra=function(s)o.next,o.seen,o.msg=s.n or B()+20,type(s.l)=='table'and s.l or{},nil;ae=s.r or ae end,
screens={body=bM},})
end
