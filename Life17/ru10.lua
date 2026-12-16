local C=L17
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,a2,O,bj,B,bl=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local K=B.dice
local function N(v)return b(v[1],v[2])end
local p={own={},before={},life={},seen={},ruin=nil}a.Past=p
local bq,bU
local function A()return a.elapsed or 0 end
local function am(k)local r=o.Countries()[k];return r and o.title(r)or'?'end
local function a6(e,V,u)return e.sex==2 and u or V end
local bn={{'BMÕõ JOø'},{'BÉOä'},{'BËÔÃAMÔÄ'},{'-BÖDQB[J'},{'BÄCwÔ'}}
local aj={{'÷J^ÔJT'},{'ÀpZ~i'},{'ı '},{'Ğ— '}}function p.world()local ay=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bq and bU==ay then return bq end
local L,aw={},o.Countries()local k=#aw
for l=1,4 do
local h=a.base-84+(l-1)*20+R(l,901,13)if R(l,902,100)<=(l==4 and 85 or 72)and k>0 then
local m,x=R(l,903,k),nil
for U=0,k-1 do local s=(m+U+R(l,904,k))%k+1;if s~=m and(not x or aw[m].adj and aw[m].adj[s])then x=s;if aw[m].adj and aw[m].adj[s]then break end end end
local i=I(a.base-1,h+1+R(l,905,5))if h<a.base-1 then L[#L+1]={k='war',y=h,e=i,a=m,b=x,w=x and(R(l,906,2)==1 and m or x)or m,why=R(l,907,#bn)}end
end
end
for l=1,3 do
if R(l,911,100)<=80 then local h=a.base-76+(l-1)*25+R(l,912,18);if h<a.base then L[#L+1]={k='flu',y=h,e=I(a.base-1,h+R(l,913,2)-1),nm=R(l,914,#aj)}end end
if R(l,915,100)<=70 then local h=a.base-70+(l-1)*24+R(l,916,16);if h<a.base then L[#L+1]={k='slump',y=h,e=I(a.base-1,h+1+R(l,917,3))}end end
end
for r=1,k do
for l=1,2 do if R(r*10+l,921,100)<=45 then local h=a.base-66+(l-1)*32+R(r*10+l,922,26);if h<a.base then L[#L+1]={k='hunger',y=h,e=h,a=r}end end end
end
table.sort(L,function(s,h)if s.y==h.y then return s.k<h.k end;return s.y<h.y end)bq,bU=L,ay
return L
end
local function cQ(i)return i.y==i.e and tostring(i.y)or i.y..'-'..i.e end
function p.eventText(i)if i.k=='war'then
if not i.b then return b('Ğ“JÎTRXG')..am(i.a)end
return b('ö: ')..am(i.a)..b('  ')..am(i.b)..', '..N(bn[i.why or 1])..b('HÀus&')..am(i.w)elseif i.k=='flu'then return N(aj[i.nm])..b('GÑwRE DJX')
elseif i.k=='slump'then return b('ĞœFÏ~iÆGoYdDÚ')end
return b('ùF~AWYG')..am(i.a)end
local function as(i,r)return i.k=='war'and(i.a==r or i.b==r)or i.k=='hunger'and i.a==r or i.k=='flu'or i.k=='slump'end
function p.recentWar(r,c_)local aU
for H,aG in ipairs({p.world(),p.own})do for H,i in ipairs(aG)do if i.k=='war'and as(i,r)and a.year-i.e<=c_ then aU=i end end end
return aU
end
local bL={war={'Ğ¤FKËÁ N× ê hHĞ¦Q Ü MAfİLÙGMZ[SQ~fóÕÌ.'},
quake={'Ğ—wVOC*ÙI]tçHĞ£DôJG=ÛEDe AGÈéM.'},fire={'À Á KÌBtÌqFCåGMñfÁáéæçH÷pQECVA+Z.'},
flood={'À@qËLEUõHöYBBB=Åõ A=BOOCÔøRzCrİÓ.'},}local cg={war={''},quake={''},fire={'Û~M'},flood={'ËÜÃ@Ä'}}
function p.makeRuin(c)local w=o.Cities()[c]local bK=p.recentWar(w.country,9)local l=bK and'war'or({'quake','fire','flood'})[R(c,931,3)]p.ruin={cid=c,k=l,y=bK and bK.e or a.base-1,n=w.pop}local as=#p.before+1;while as>1 and p.before[as-1][1]>p.ruin.y do as=as-1 end
table.insert(p.before,as,{p.ruin.y,o.title(w)..': '..N(bL[l])})w.basePop=w.basePop or w.pop
w.live=t(60,ab(w.pop*0.42));w.children,w.seniors=nil,nil
end
function p.ruinText(c)local z=p.ruin
if not z or z.cid~=c or p.ruinLevel(c)<=0 then return nil end
return N(cg[z.k])..', '..z.y,N(bL[z.k])..b(' şEsdÊI*A')..a.num(z.n)..b(' .')end
function p.ruinLevel(c)for H,V in ipairs(bl.mods)do if V.cid==c and V.ruin and V.left>0 then return ab(100*V.left/V.total)end end
return 0
end
local function cM(w,G)local S=p.ruinLevel(w.id or 0)if S<=0 or w.ghost then return end
for l,P in pairs(w.services)do
local cC=l==1 and S<85 or l==10 or l==4 and S<70 or l==3 and S<55 or l==16 or S<25
ad.setOpen(w,l,cC and t(1,P.open-ab(P.open*S/130))or 0)
end
end
local cj={{1,{''},1},{2,{'ÃU~DNy'},1},{3,{'ÊwéDNy'},1},{4,{''},1},{5,{' '},1},{5,{'DÛÿ+'},1},{6,{'O+ AX'},1,1905},{7,{' õ'},1},{7,{'qèZÿT'},1},
{8,{'ÃMCA[@U p'},1},{9,{' '},1},{9,{'JU+ r@+'},1},{10,{'pO+ AÑ„Xÿ+'},1},{11,{'VZY+éyp'},2},{12,{'OëFéÛOø'},1},{12,{'Ñ„'},3},{13,{'SQwéN='},2},{14,{'Æw qUëi'},2},
{15,{'Ãêy~V'},2},{16,{'ÃJGAAP'},2},{17,{'ÁF [ÔO'},1,1910,1},{18,{'YËY+'},1,1900,1},{19,{'Ñ„Á'},1,1925,1},{20,{'[çfDWZ'},1},{20,{'ÃT=G[rÁ U'},1},{21,{'[DF'},1},{23,{' Ñ„Ñ„'},1,1895},
{25,{'ëÁF A[h'},1},{26,{'[Üøy~Y'},1,1800,1},{22,{'[ÖÆSQU øeæ'},3,1965},}local bi={village={fam=1,only=1,who={''},jobs={{8,{'ÃMCA[@U p'}},{4,{'@O+ EÙs'}}}},
lame={fam=3,unfit=1,child={9,{'Ğ£L{a} rHùBFÌGÒM-Ïw.'}}},face={fam=3,last={2,{'Àé+Hö=ôMs{}GÔøEDAfQ.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'[oYGq'}},{6,{'AXéø'}}},last={1,{'ıQIKoYyEHöJ XÆL ûOIÏü AMNÕ h.'}}},
deaf={unfit=1,jobs={{7,{'qèZÿT'}}},child={6,{'ÀÙCpAËLãHĞœ DL GLødDLA=.'}}},debt={fam=1,noDad=1,last={0,{'Ğ£N @øHúDLÆIÑ„Ó*Gh^BA$180 W.'}}},
prison={stop=3,last={2,{'÷HşBYBBæÁyGSL{a} ä& Ó 4112.'}}},heir={last={0,{'ÀÆEKUëi&ÏõFX^Áñİ*B+Hú ÁCJCfL{a}.'}}},
refugee={last={0,{'Ğ“JOøBUõGYíQ [Ï rÙs+H÷Ùs MóÕ Xo.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'÷ÆLA èDHĞ¨QIİ*GMAoJÔ.'}}},
sailor={fam=2,jobs={{26,{'PF+ [ûĞ§ü'}},{6,{'ÃU @ÅOAûĞ§äü'}}},last={0,{'ûĞ§çüãÆLA[NàHözCr+.'}}},
outcast={fam=3,edu=3,who={'Ñ„'},jobs={{16,{'MÁÄãVÁ Ì@pSQUEuÿzh'}},{11,{'ÃypC@ø&MÆGSGus'}}},last={0,{'÷pBr@ø+ AİHØÿOCòÆLAEÊNë.'}}},
artist={fam=1,jobs={{5,{'ÀÆL{a}RÊAAyJø'},0,1},{5,{'ßÆL{a} èAECyä'},0,1}},last={1,{'ısSp oJ õ TqBWé$12.'}}},
exile={fam=2,edu=3,jobs={{13,{'SQwãZÊUD'}},{15,{'ÃVGWñEJh'}}},last={0,{'ú[DPGYãGYíwYHöLABJOø.'}}},
farmer={fam=1,who={''},jobs={{8,{'[Ï~wCzCrs+'}}},last={1,{'Ğ£N sHúDLÆIMG]BAoÌXé.'}}},
}local bN={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function p.noDad(ax)return bi[ax]and bi[ax].noDad~=nil end
function p.compose(e,c,ax)local ap,bH,M=ax=='plain',ax=='soldier',bi[ax]or{}
if M.fam then e.familyTier=M.fam end
if M.only then e.edu=M.only elseif M.edu or e.familyTier==3 then e.edu=t(M.edu or 2,e.edu or 1)end
p.before,e.vet,e.noDad={},nil,nil
local L=p.before
local bB=o.Cities()[e.home]local aw=bB.country
local F=e.birthY
local cN=F*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(a.hr or 1)%997
local l=0
local function z(k)l=l+1;return R(cN+l*17,940+l%37,k)end
local function E(h,bG,bt)L[#L+1]={h,b(bG,bt)}end
local W=a6(e,'','Ğ°')local function P(V,u)return a6(e,V,u)end
local bY=e.familyTier or 2
local be=bY==1 and({{''},{'ÉñAJä'},{'Á'}})[z(3)]or bY==2 and({{''},{'ø'},{''},{''}})[z(4)]or({{''},{'ÌÅøBX'},{''}})[z(3)]
be=M.who or be
E(F,'Ğ Ğ¾Ğ´Ğ¸Ğ»'..P('ÑÑ','Ğ°ÑÑŒ')..' Ğ² Ğ³. '..o.title(bB)..', Ğ² ÑĞµĞ¼ÑŒĞµ '..N(be)..'.','Born in '..o.title(bB)..', the child of '..tostring(be[2])..'.')local aI,aF,ao,aL=M.orphan~=nil,false,nil,nil
local aO=0
local function bb(v)local n=N(v);if a.ru then n=n:gsub('{a}',W):gsub('{Ğ¸Ğ¼}',P('Ğ¸Ğ¼','ĞµĞ¹'))end;return n end
if M.child then L[#L+1]={F+M.child[1],bb(M.child[2])}end
if aI then E(F+7,'Ğ Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹ Ğ½Ğµ ÑÑ‚Ğ°Ğ»Ğ¾. Ğ¡ ÑĞµÑÑ‚Ñ€Ğ¾Ğ¹ Ñ€Ğ°Ğ·Ğ²ĞµĞ»Ğ¸ Ğ¿Ğ¾ Ñ€Ğ°Ğ·Ğ½Ñ‹Ğ¼ Ğ¿Ñ€Ğ¸ÑÑ‚Ğ°Ğ¼.','The parents were gone. The sister was sent to another orphanage.')end
local aG={}for H,i in ipairs(p.world())do if as(i,aw)and i.e>=F and i.y<a.year then aG[#aG+1]=i end end
local function cF(i)return i.k=='war'and i.b~=nil and i.w~=aw end
local b7=false
local function b6(h)if b7 then return end
b7=true
if(e.edu or 1)>=2 then E(I(h,F+16),'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..W..' ÑˆĞºĞ¾Ğ»Ñƒ.','Finished school.')else E(I(h,F+12),'Ğ¨ĞºĞ¾Ğ»Ñƒ Ğ¿Ñ€Ğ¸Ñˆ'..'Ğ»Ğ¾ÑÑŒ Ğ±Ñ€Ğ¾ÑĞ¸Ñ‚ÑŒ: Ğ½Ğ°Ğ´Ğ¾ Ğ±Ñ‹Ğ»Ğ¾ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ñ‚ÑŒ.','Had to leave school and work.')end
end
local function cV(i,ak)aF=true
local n,u=t(i.y,F+18),i.e
ao,aL=n,u
local at=z(5)if e.sex==2 and at<=2 then at=3 end
local aq=({{' '},{''},{''},{'AX A@J'},{''}})[at]
if e.sex==2 and at==3 then aq={'szF'}end
if(e.edu or 1)>=3 and not M.edu and n<=F+22 and z(100)<=70 then
e.edu=2
E(n,'Ğ£Ñ‡Ğ¸Ğ»'..P('ÑÑ','Ğ°ÑÑŒ')..' Ğ² ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ğ¾Ğ¹Ğ½Ğ° Ğ½Ğµ Ğ´Ğ°Ğ»Ğ° Ğ·Ğ°ĞºĞ¾Ğ½Ñ‡Ğ¸Ñ‚ÑŒ: Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..N(aq)..'.','Was at college, but the war cut it short: the front, '..tostring(aq[2])..'.')
else E(n,'Ğ’Ğ¾Ğ¹Ğ½Ğ°: '..am(i.a)..(i.b and' Ğ¸ '..am(i.b)or'')..'. Ğ£Ñˆ'..P('Ñ‘Ğ»','Ğ»Ğ°')..' Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..N(aq)..'.','War: '..am(i.a)..(i.b and' and '..am(i.b)or'')..'. Went to the front, '..tostring(aq[2])..'.')end
local a1=t(1,u-n+1)O.gainCraft(e,24,I(46,16+a1*6+(at==2 and 8 or 0)))
if at==3 then O.gainCraft(e,12,14)elseif at==4 then O.gainCraft(e,6,12);O.gainCraft(e,19,12)elseif at==5 then O.gainCraft(e,17,14)end
e.stats[2]=I(10,e.stats[2]+1)local bw=bH and 60 or z(100)if bw<=28 then
E(I(u,n+1),'Ğ Ğ°Ğ½ĞµĞ½Ğ¸Ğµ. Ğ§ĞµÑ‚Ñ‹Ñ€Ğµ Ğ¼ĞµÑÑÑ†Ğ° Ğ² Ğ³Ğ¾ÑĞ¿Ğ¸Ñ‚Ğ°Ğ»Ğµ, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ ÑĞ½Ğ¾Ğ²Ğ° ÑÑ‚Ñ€Ğ¾Ğ¹.','Wounded. Four months in hospital, then back to the ranks.');if ap then e.health=84 end
elseif bw<=38 and ap then
E(I(u,n+1),'ĞšĞ¾Ğ½Ñ‚ÑƒĞ·Ğ¸Ñ Ğ¿Ğ¾Ğ´ Ğ¾Ğ±ÑÑ‚Ñ€ĞµĞ»Ğ¾Ğ¼. Ğ¡ Ñ‚ĞµÑ… Ğ¿Ğ¾Ñ€ Ğ¿Ğ»Ğ¾Ñ…Ğ¾ ÑĞ¿Ğ¸Ñ‚'..P('ÑÑ','ÑÑ')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif bw<=44 and ap then
E(I(u,n+1),'ĞÑĞºĞ¾Ğ»Ğ¾Ğº Ğ² ĞºĞ¾Ğ»ĞµĞ½Ğµ. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¾Ğ²Ğ°Ğ»Ğ¸, Ñ…Ñ€Ğ¾Ğ¼Ğ¾Ñ‚Ğ° Ğ¾ÑÑ‚Ğ°Ğ»Ğ°ÑÑŒ.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local ce=not cF(i)local aN=z(100)<=24+(at==2 and 14 or 0)e.vet={y=u,w=ce and 1 or 0,m=aN and 1 or 0}if ce then E(u,'ĞŸĞ¾Ğ±ĞµĞ´Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..P('ÑÑ','Ğ°ÑÑŒ')..(aN and' Ñ Ğ¼ĞµĞ´Ğ°Ğ»ÑŒÑ: Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²Ğ°ÑÑ‚ÑÑ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼Ğ¸.'or' Ğ´Ğ¾Ğ¼Ğ¾Ğ¹: Ğ²ĞµÑ‚ĞµÑ€Ğ°Ğ½Ğ¾Ğ² Ğ·Ğ´ĞµÑÑŒ ÑƒĞ²Ğ°Ğ¶Ğ°ÑÑ‚.'),'Victory. Came home'..(aN and' with a medal: people greet you first.'or': veterans are respected here.'))
else E(u,'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾Ğ¸Ğ³Ñ€Ğ°Ğ½Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..P('ÑÑ','Ğ°ÑÑŒ')..' Ñ‚Ğ¸Ñ…Ğ¾: Ğ¾ Ñ„Ñ€Ğ¾Ğ½Ñ‚Ğµ Ğ·Ğ´ĞµÑÑŒ Ğ½Ğµ ÑĞ¿Ñ€Ğ°ÑˆĞ¸Ğ²Ğ°ÑÑ‚. ĞĞ¾ ÑÑ‚Ñ€ĞµĞ»ÑÑ‚ÑŒ Ğ¸ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ñ‚ÑŒ Ğ½Ğ°ÑƒÑ‡'..P('Ğ¸Ğ»ÑÑ','Ğ¸Ğ»Ğ°ÑÑŒ')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for H,i in ipairs(aG)do
local ak=i.y-F
local bR=i.e-F
if i.k=='war'then
local aA=e.familyTier==3
if bR<16 then
local f=z(100)if aA and(f>40 or not ap)then E(t(F+1,i.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ¾ÑĞ»ÑŒ Ğ·Ğ°ĞºĞ¾Ğ»Ğ¾Ñ‚Ğ¸Ğ»Ğ¸ Ğ´Ğ¾ÑĞºĞ°Ğ¼Ğ¸ Ğ¸ Ğ³Ğ¾Ğ´ Ğ¶Ğ¸Ğ»Ğ¸ Ğ½Ğ° Ğ´Ğ°Ñ‡Ğµ.','War. The piano was boarded up and the family spent a year in the country.')
elseif ap and f<=12 and not aI then
aI=true;E(t(F,i.y),'Ğ’ Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ğ¾Ğ³Ğ¸Ğ±Ğ»Ğ¸ Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»Ğ¸. Ğ”Ğ°Ğ»ÑŒÑˆĞµ Ğ´ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼.','Both parents were killed in the war. Then came the orphanage.')elseif ap and f<=40 then E(t(F,i.y),'ĞÑ‚ĞµÑ† ÑƒÑˆÑ‘Ğ» Ğ½Ğ° Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¸ Ğ½Ğµ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ. ĞœĞ°Ñ‚ÑŒ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»Ğ° Ğ² Ğ´Ğ²Ğµ ÑĞ¼ĞµĞ½Ñ‹.','Father went to war and never returned. Mother worked two shifts.');e.noDad=true;e.familyTier=t(1,e.familyTier-1)
elseif f<=70 then E(t(F+1,i.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ­Ğ²Ğ°ĞºÑƒĞ°Ñ†Ğ¸Ñ, Ñ‡ÑƒĞ¶Ğ¾Ğ¹ Ğ´Ğ²Ğ¾Ñ€, Ñ…Ğ»ĞµĞ± Ğ¿Ğ¾ ĞºĞ°Ñ€Ñ‚Ğ¾Ñ‡ĞºĞ°Ğ¼.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=I(10,e.stats[2]+1)else E(t(F+1,i.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾ÑˆĞ»Ğ° ÑÑ‚Ğ¾Ñ€Ğ¾Ğ½Ğ¾Ğ¹, Ğ½Ğ¾ Ğ¸Ğ³Ñ€ÑƒÑˆĞºĞ¸ Ğ±Ñ‹Ğ»Ğ¸ Ğ¸Ğ· Ğ³Ğ¸Ğ»ÑŒĞ·.','The war passed at a distance, but the toys were shell cases.')end
elseif not aF and bR>=18 and ak<=42 and e.age>i.e-F-1 then
b6(i.y)local f=bH and(i.e>=a.year-3 and 1 or 75)or z(100)if M.unfit then E(t(i.y,F+18),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¸Ñ Ğ¿Ğ¾ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°, Ğ²Ğ·Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ° Ğ¸ Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ²Ğ·ÑĞ»Ğ°.','War. The medical board looked, sighed and did not send you to the front.')
elseif f<=(e.sex==2 and 38 or 62)then cV(i,ak)elseif aA and f<=88 then E(t(i.y,F+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ğ²Ğµ'..P('Ğ»','Ğ»Ğ°')..' Ğ² Ğ¾Ñ‚Ğ´ĞµĞ»Ğµ ÑĞ½Ğ°Ğ±Ğ¶ĞµĞ½Ğ¸Ñ: Ğ±ÑƒĞ¼Ğ°Ğ³Ğ¸, Ğ¿ĞµÑ‡Ğ°Ñ‚Ğ¸ Ğ¸ Ñ‡ÑƒĞ¶Ğ¸Ğµ ÑĞ°Ğ¿Ğ¾Ğ³Ğ¸.','Spent the war in the supply office: papers, stamps and other people\'s boots.');O.gainCraft(e,11,14)
elseif aA then E(t(i.y,F+18),'ĞĞ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ¿Ğ¾Ğ¿Ğ°Ğ»'..W..': ÑĞµĞ¼ĞµĞ¹Ğ½Ñ‹Ğ¹ Ğ²Ñ€Ğ°Ñ‡ Ğ½Ğ°ÑˆÑ‘Ğ» Ğ¿Ğ»Ğ¾ÑĞºĞ¾ÑÑ‚Ğ¾Ğ¿Ğ¸Ğµ ÑÑ€Ğ°Ğ·Ñƒ Ñ‚Ñ€Ñ‘Ñ… ÑÑ‚ĞµĞ¿ĞµĞ½ĞµĞ¹.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif f<=88 and M.jobs then E(t(i.y,F+16),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ñ‹ Ğ¿Ñ€Ğ¸Ğ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ, Ğ»ÑĞ´ĞµĞ¹ ÑƒĞ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ.','War. More work and fewer people to do it.')
elseif f<=88 then E(t(i.y,F+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..W..' Ğ½Ğ° Ğ·Ğ°Ğ²Ğ¾Ğ´Ğµ: Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ñ‡Ğ°ÑĞ¾Ğ² Ñƒ ÑÑ‚Ğ°Ğ½ĞºĞ°.','Spent the war in a factory: twelve hours a day at the machine.');O.gainCraft(e,3,16);e.stress=18
else E(t(i.y,F+18),'ĞÑ‚ Ğ¿Ñ€Ğ¸Ğ·Ñ‹Ğ²Ğ° ÑĞºÑ€Ñ‹Ğ»'..P('ÑÑ','Ğ°ÑÑŒ')..' Ñƒ Ğ»ĞµÑĞ¾Ñ€ÑƒĞ±Ğ¾Ğ². ĞĞ± ÑÑ‚Ğ¾Ğ¼ Ğ½Ğµ Ñ€Ğ°ÑÑĞºĞ°Ğ·Ñ‹Ğ²Ğ°ĞµÑ‚.','Hid from the draft with lumberjacks. Does not talk about it.');O.gainCraft(e,4,14)end
elseif not aF and ak>17 then E(i.y,'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ”ĞµĞ¶ÑƒÑ€ÑÑ‚Ğ²Ğ° Ğ½Ğ° ĞºÑ€Ñ‹ÑˆĞ°Ñ…, Ğ¿Ğ¸ÑÑŒĞ¼Ğ° Ğ¸ Ğ¾Ñ‡ĞµÑ€ĞµĞ´Ğ¸.','War. Night watches on the roofs, letters and queues.')elseif not aF and aA then E(t(i.y,F+14),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ£Ñ€Ğ¾ĞºĞ¸ Ğ¿ĞµÑ€ĞµĞ½ĞµÑĞ»Ğ¸ Ğ² Ğ¿Ğ¾Ğ´Ğ²Ğ°Ğ», Ğ´Ğ¸ĞºÑ‚Ğ°Ğ½Ñ‚Ñ‹ Ğ¿Ğ¸ÑĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ğ´ ÑĞ¸Ñ€ĞµĞ½Ñƒ.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not aF then E(t(i.y,F+14),'Ğ’Ğ¾ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´, Ğ½Ğ¾Ñ€Ğ¼Ğ° Ğ²Ğ·Ñ€Ğ¾ÑĞ»Ğ¾Ğ³Ğ¾ Ğ¸ Ğ¿Ğ°Ñ‘Ğº Ğ¿Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ĞºĞ°.','A war plant: an adult quota and a teenager\'s ration.');O.gainCraft(e,3,8)end
elseif i.k=='flu'then
local f=z(100)if ak<=15 and ap and f<=26 and not aI then aI=true;E(t(F+1,i.y),N(aj[i.nm])..' ÑƒĞ½ĞµÑĞ»Ğ° Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹. Ğ”ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼, ĞºĞ¾Ğ¹ĞºĞ° Ñƒ Ğ¾ĞºĞ½Ğ°.',N(aj[i.nm])..' took both parents. An orphanage, a bed by the window.')
elseif f<=50 and ap and f>42 then E(t(F+1,i.y),N(aj[i.nm])..': Ğ±Ğ¾Ğ»ĞµĞ»'..W..' Ñ‚ÑĞ¶ĞµĞ»Ğ¾, Ğ»Ñ‘Ğ³ĞºĞ¸Ğµ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ ÑĞ»Ğ°Ğ±Ñ‹Ğ¼Ğ¸.',N(aj[i.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif f<=75 and ak>17 then E(t(F+1,i.y),N(aj[i.nm])..'. ĞŸĞ¾Ğ²ÑĞ·ĞºĞ¸, Ğ¿ÑƒÑÑ‚Ñ‹Ğµ ÑƒĞ»Ğ¸Ñ†Ñ‹, Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ° Ñ‡ĞµÑ€ĞµĞ· Ğ´ĞµĞ½ÑŒ.',N(aj[i.nm])..'. Masks, empty streets, work every other day.')
elseif f<=75 then E(t(F+1,i.y),N(aj[i.nm])..'. ĞŸĞ¾Ğ»Ğ³Ğ¾Ğ´Ğ° Ğ±ĞµĞ· ÑˆĞºĞ¾Ğ»Ñ‹ Ğ¸ Ğ³Ğ¾ÑÑ‚ĞµĞ¹.',N(aj[i.nm])..'. Half a year without school or visitors.')elseif ak>=16 then E(i.y,N(aj[i.nm])..': Ğ¿Ğ¾Ğ¼Ğ¾Ğ³Ğ°Ğ»'..W..' Ğ² Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğµ, Ğ½Ğ¾ÑĞ¸Ğ»'..W..' Ğ²Ñ‘Ğ´Ñ€Ğ° Ğ¸ Ğ¿Ğ¸ÑÑŒĞ¼Ğ°.',N(aj[i.nm])..': helped in the hospital, carrying buckets and letters.');O.gainCraft(e,12,10)end
elseif i.k=='slump'then
if ak<=16 and ap and z(100)<=55 then E(t(F+1,i.y),'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ: Ğ¾Ñ‚ĞµÑ† Ğ¿Ğ¾Ñ‚ĞµÑ€ÑĞ» Ğ¼ĞµÑÑ‚Ğ¾, Ğ¼ĞµĞ±ĞµĞ»ÑŒ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»Ğ¸.','The crisis: father lost his job and the furniture was sold.');e.familyTier=t(1,e.familyTier-1)elseif ak>16 and aO>=1 then aO=aO+1;if aO==2 then E(i.y,'ĞĞ¿ÑÑ‚ÑŒ ĞºÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ¡Ğ±ĞµÑ€ĞµĞ¶ĞµĞ½Ğ¸Ñ ÑĞ³Ğ¾Ñ€ĞµĞ»Ğ¸ Ğ·Ğ° Ğ¼ĞµÑÑÑ†, Ñ€ÑƒĞºĞ¸ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif ak>16 and e.familyTier==3 then aO=1;E(i.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. ĞÑ‚ĞµÑ† Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ» '..(i.y<1920 and'Ğ²Ñ‚Ğ¾Ñ€Ğ¾Ğ¹ ÑĞºĞ¸Ğ¿Ğ°Ğ¶'or'Ğ²Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñƒ')..' Ğ¸ Ğ½ĞµĞ´ĞµĞ»Ñ Ğ½Ğ¸ Ñ ĞºĞµĞ¼ Ğ½Ğµ Ñ€Ğ°Ğ·Ğ³Ğ¾Ğ²Ğ°Ñ€Ğ¸Ğ²Ğ°Ğ».','The crisis. Father sold the second '..(i.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif ak>16 then aO=1;E(i.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ‘Ñ€Ğ°Ğ»'..P('ÑÑ','Ğ°ÑÑŒ')..' Ğ·Ğ° Ğ»ÑĞ±ÑƒÑ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ: Ñ€Ğ°Ğ·Ğ³Ñ€ÑƒĞ·ĞºĞ°, Ğ³Ğ°Ğ·ĞµÑ‚Ñ‹, Ğ´Ğ²Ğ¾Ñ€.','The crisis. Took any work: unloading, newspapers, yards.');O.gainCraft(e,10,8)end
elseif i.k=='hunger'and z(100)<=70 then
if e.familyTier==3 then E(t(F+1,i.y),'ĞĞµÑƒÑ€Ğ¾Ğ¶Ğ°Ğ¹. Ğš Ğ¾Ğ±ĞµĞ´Ñƒ Ğ¿Ğ¾Ğ´Ğ°Ğ²Ğ°Ğ»Ğ¸ ÑĞµÑ€Ñ‹Ğ¹ Ñ…Ğ»ĞµĞ± Ğ¸ Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ²Ğ¸Ğ´, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°Ğº Ğ¼Ğ¾Ğ´Ğ½Ğ¾.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif e.familyTier==2 then E(t(F+1,i.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ¥Ğ»ĞµĞ± Ñ€ĞµĞ·Ğ°Ğ»Ğ¸ Ğ½Ğ¸Ñ‚ĞºĞ¾Ğ¹, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ½Ğµ Ğ±Ñ‹Ğ»Ğ¾ ĞºÑ€Ğ¾ÑˆĞµĞº.','A hungry year. Bread was cut with a thread to save the crumbs.')else E(t(F+1,i.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ’Ğ°Ñ€Ğ¸Ğ»Ğ¸ Ğ»ĞµĞ±ĞµĞ´Ñƒ Ğ¸ Ğ±ĞµÑ€ĞµĞ³Ğ»Ğ¸ ÑĞ¾Ğ»ÑŒ.','A hungry year. Goosefoot soup, and salt was precious.')end
if ak<=14 and e.familyTier<3 then e.stats[1]=t(2,e.stats[1]-1);e.stats[2]=I(10,e.stats[2]+1)end
end
end
if F+16<a.year then b6(F+16)end
if bH and not aF then
ao,aL=a.year-2,a.year-1
E(a.year-2,'ĞŸĞ¾Ğ³Ñ€Ğ°Ğ½Ğ¸Ñ‡Ğ½Ğ°Ñ Ğ²Ğ¾Ğ¹Ğ½Ğ°. Ğ’ Ğ³Ğ°Ğ·ĞµÑ‚Ğ°Ñ… Ğ¾ Ğ½ĞµĞ¹ Ñ‚Ñ€Ğ¸ ÑÑ‚Ñ€Ğ¾ĞºĞ¸, Ğ²Ğ°Ğ¼ Ñ…Ğ²Ğ°Ñ‚Ğ¸Ğ»Ğ¾ Ğ½Ğ° Ğ²ÑÑ Ğ¶Ğ¸Ğ·Ğ½ÑŒ.','A border war. Three lines in the papers, enough for a lifetime.');O.gainCraft(e,24,24)
elseif e.age>=20 and not aF and not M.unfit and not aI and e.sex~=2 and z(100)<=45 then E(F+19,'ĞÑ‚ÑĞ»ÑƒĞ¶Ğ¸Ğ» ÑÑ€Ğ¾Ñ‡Ğ½ÑƒÑ: ĞºĞ°Ñ€Ğ°ÑƒĞ»Ñ‹, ĞºĞ°Ñ€Ñ‚Ğ¾ÑˆĞºĞ°, ÑÑ‚Ñ€ĞµĞ»ÑŒĞ±Ñ‹.','Served his term: guard duty, potatoes, target practice.');O.gainCraft(e,24,10)end
local aM=F+((e.edu or 1)>=4 and 22 or 19)
if ao and ao<=aM and aL>=F+17 then aM=I(a.year-1,t(aM,aL+2))end
if(e.edu or 1)>=4 then E(aM,'Ğ”Ğ¸Ğ¿Ğ»Ğ¾Ğ¼ ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚Ğ°.','A university degree.')elseif e.edu==3 then E(aM,'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..W..' ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶.','Finished college.')end
if aI then
e.noKin,e.familyTier=true,1
e.edu=I(e.edu or 1,2)e.stats[2]=I(10,e.stats[2]+1)if z(100)<=45 then E(F+15,'Ğ£Ğ»Ğ¸Ñ‡Ğ½Ğ°Ñ ĞºĞ¾Ğ¼Ğ¿Ğ°Ğ½Ğ¸Ñ: Ğ½Ğ°ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ²Ğ°Ñ‚ÑŒ Ñ‡ÑƒĞ¶Ğ¸Ğµ Ğ·Ğ°Ğ¼ĞºĞ¸ Ğ¸ Ğ´ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ÑĞ·Ñ‹Ğº Ğ·Ğ° Ğ·ÑƒĞ±Ğ°Ğ¼Ğ¸.','A street gang taught how to open locks and keep quiet.');O.gainCraft(e,24,6);O.gainCraft(e,3,6)end
e.cash=12+z(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif ap and e.familyTier==1 and e.cash>24 then e.cash=14+z(10)end
local h=e.edu>=3 and aM+1 or F+16
local ac,a8={},a.year-(M.stop or 0)for H,f in ipairs(M.jobs or{})do ac[#ac+1]=f end
if not M.jobs then for H,f in ipairs(cj)do if not(e.familyTier==3 and bN[f[1]])and(e.edu or 1)>=f[3]and(f[4]or 0)<=a.year-4 and not(f[5]==1 and e.sex==2 and F<1935)then ac[#ac+1]=f end end end
if e.edu>=3 and not M.jobs then for b0=#ac,1,-1 do if ac[b0][3]<2 and z(3)~=1 then table.remove(ac,b0)end end end
local cz=h
while h<a8-1 and#ac>0 and#L<15 do
if ao and h>=ao and h<=aL then h=aL+1;if h>=a8-1 then break end end
local bc=M.jobs and 1 or z(#ac);for H=1,6 do if not M.jobs and(ac[bc][4]or 0)>h then bc=bc%#ac+1 end end
local f=table.remove(ac,bc);if not M.jobs and(f[4]or 0)>h then break end
local k=I(a8-h,(h==cz and 1 or 2)+z(e.edu>=3 and 11 or 8))if M.jobs and#ac==0 then k=a8-h end
local bS=ao and h<ao and h+k>ao
if bS then k=ao-h;if M.jobs and#ac==0 then ac[1]=f end end
local S=X(_(k*4+z(7)-t(0,a.year-h-k)*0.5),4,62)O.gainCraft(e,f[1],S)
local an=not M.jobs and not bS and h+k<a.year-1
local aa=an and({{'ØsOCoÜÔ.'},{'Ğ¥íJp*á.'},{'ĞĞ°Ğ´Ğ¾ĞµĞ»Ğ¾, ÑƒÑˆ'..P('Ñ‘Ğ»','Ğ»Ğ°')..'.','Grew tired of it and left.'},{'÷.'},bN[f[1]]and{'Ğ˜DÉeKJOKE M.'}or{'öMXÍsEA× u.'}})[z(5)]or nil
local a1=k==1 and b('')or a.years(k)if M.jobs and f[4]then L[#L+1]={h,bb(f[2])..', '..a1..'.'}else E(h,'Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..W..' '..bb(f[2])..', '..a1..'.'..(aa and' '..N(aa)or''),'Worked '..tostring(f[2][2])..', '..a1..'.'..(aa and' '..tostring(aa[2])or''))end
e.lastCraft=not an and f[1]or e.lastCraft
h=h+k+(z(3)==1 and 1 or 0)end
e.weeksExp=t(e.weeksExp or 0,I(10,t(0,e.age-18)))if M.last then L[#L+1]={t(F+17,a.year-M.last[1]),bb(M.last[2])}end
if e.startCid~=e.home and ax~='refugee'and ax~='exile'then E(a.year,'ĞŸĞµÑ€ĞµĞµĞ·Ğ´ Ğ² Ğ³. '..o.title(o.Cities()[c])..'.','Moved to '..o.title(o.Cities()[c])..'.')end
local bo={};for D,i in ipairs(L)do bo[i]=D end
table.sort(L,function(m,x)if m[1]==x[1]then return bo[m]<bo[x]end;return m[1]<x[1]end)for D=2,#L do if L[D][1]==F and L[D][2]:find(b('Ğ '),1,true)then table.insert(L,1,table.remove(L,D))end end
p.add(b('ùLEÓİÚQU~O&')..o.title(o.Cities()[c])..'.',true)end
function p.hero(e)local v=e and e.vet;return v and v.w==1 and(v.m==1 and 14 or 8)or 0 end
function p.vetText(e)local v=e and e.vet
if not v then return nil end
return v.w==1 and(v.m==1 and b('Ğ“FRÄGsL')or b('öVJGMsSQ'))or b('öVJíËJURÄ')end
function p.add(cU,ah)p.life[#p.life+1]={A(),a.year,cU,ah and 1 or nil}
if#p.life>60 then for D=2,#p.life do if not p.life[D][4]then table.remove(p.life,D);return end end;table.remove(p.life,2)end
a.dirty=true
end
function p.standing(c0)local e=a.person
local bM,d,M,bk=a.EduLaw,a.Politics,a.Biz,a.Jobs
if bM and(bM.prisonDays or 0)>0 then return b('Ğ—õÁ')end
if d and d.mayorCid>0 then return b('ĞœÑ . ')..o.title(o.Cities()[d.mayorCid])end
local ah,k,bV
for H,u in ipairs(M and M.firms or{})do if u.illegal then bV=true else k=(k or 0)+1;if not ah or u.fmt*10+(u.level or 1)>ah.fmt*10+(ah.level or 1)then ah=u end end end
if ah then
local cZ=ah.fmt==9 and b('Ğ¥íOó')or ah.fmt>=5 and((ah.level or 1)>=3 and b('Ğ—')or b('öÌÅø Ñ„iä'))or ah.fmt>=3 and b('Ğ¥íDNy')or b('ÀsìOPQ')
return cZ..(k>1 and b('GÅ&')..k or'')end
if bV then return b('Ğ¢=Ï~Åø')end
if bk and bk.current then return bk.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and p.freed then return b('Ğ‘ õÁ')end
return p.vetText(e)or bl.originTitle()end
local function cP()local e=a.person
local by,S=0,0
for H,u in ipairs(a.Biz and a.Biz.firms or{})do if not u.illegal then by=by+1;S=t(S,not a.Biz.retail(u)and(u.level or 1)or 0)end end
local aC=a.Family
local b1=0
for r,v in pairs(e.crafts or{})do if v>=75 then b1=r end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=by,l=S,h=#bj.allProps(),e=e.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aC and aC.p and aC.p.st or 0,k=aC and#aC.kids or 0,n=aC and#aC.kin or 0,r=e.cash>=2000 and 1 or 0,w=b1,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function cX(e)local n,q=cP(),p.seen
local aR=a.Family
if q.m then
if n.m~=q.m then
if n.m>0 then p.add(b('Ğ˜'..a6(e,'','Ğ°')..' Ñ . ')..o.title(o.Cities()[n.m])..'.',true);B.push('fate_mayor',{c=n.m})else p.add(b('Ğ‘ÛCfÑ H')..o.title(o.Cities()[q.m])..'.',true)end
end
if n.f>q.f and not q.f1 then n.f1=1;p.add(b('÷ÏÁ Å&DL')..(a.ru and a6(e,'','Ğ°')or'')..b(' sìOPQw.'),true);B.push('fate_firm',{c=o.S(a.hero)})elseif n.f>q.f then p.add(b('Ğ•ÿÁ YÒÅGà&')..n.f..'.')end
if n.f==0 and q.f>0 then p.add(b('ÀÙs=CÅEoÜå.'),true)end
if n.l>=3 and(q.l or 0)<3 and not q.l3 then n.l3=1;p.add(b('ØYRFrEÁ øZ.'),true);B.push('fate_plant',{c=o.S(a.hero)})end
if n.h>q.h then p.add(n.h==1 and b('ıeEÏÁ *Á.')or b('ùsİADLEÛ&')..n.h..'.',n.h==1)end
if n.e>q.e then p.add(n.e==4 and b('ÀWe + OóSV.')or n.e==3 and b('úye Ws.')or b('ÀWe ÛÄ~PzP.'),true)end
if n.j>q.j then p.add(b('ÀiZp Aõ&')..a.EduLaw.prisonDays..b(' .'),true)elseif n.j<q.j then p.freed=A();p.add(b('÷UB[uY.'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then B.push('fate_free',{c=o.S(a.hero)})end end
if n.s>q.s and aR.p then p.add(n.s==3 and b('÷: ')..aR.p.n..'.'or n.s==2 and b('Ğ–ÁCz&')..aR.p.n..'.'or b('Ğ : ')..aR.p.n..'.',n.s==3)elseif n.s<q.s then p.add(b('ödUBYíQZé+.'),true)end
if n.k>q.k then p.add(b('Ğ Y*ïæÁU&')..aR.kids[n.k].n..'.',true)end
if n.n<q.n then p.add(b('ùCDLEÔyEQZT.'),true)end
if n.r>q.r and not q.r1 then n.r1=1;p.add(b('ÀNÖC$2000 [ÉT.'),true);B.push('fate_rich',{c=o.S(a.hero)})end
if n.w>0 and q.w==0 then p.add(b('ĞœDNãÏàEÅ&')..O.craftName(n.w)..'.',true)end
if n.v>q.v and not q.v1 then n.v1=1;p.add(b('öT^WUD&')..(a.Jobs.current.posTitle or'')..'.',true)end
if n.u>q.u then p.add(b('ÀZOCÃO&')..a.Under.rankTitle()..'.',true)end
end
for H,l in ipairs({'f1','l3','r1','v1'})do n[l]=n[l]or q[l]end
p.seen=n
end
B.add({fate_mayor={t={'ıõAK]Î'},x={'öÓRÉ*Aõ JF r@HúíOàEf@ÜhVHĞ—PEqTVBîCNsGB[DWCñû÷FUüGM =~ÿÁ YXGåCû÷FUüH÷ àEXÁ?'},
o={{{'úAê +'},{mood=8,energy=-12,fame=8},{'ıRNRdLATõ qEO.'}},{{'öÇ XLOZ'},{craft={16,5},stress=5},{'öCoó*GÈqO MHúXZAZÓ.'}},{{'úÜIÓy'},{mood=16,stress=-10,cash=-5},{'ÀFñMLBÃMÍsÿàEÑJ.'}}}},
fate_firm={t={'÷ÏRÊT'},x={'ĞœL oy*RÊçHùB=RBÑ„Ó*G× GAKÑåE=UEDJU&òIÁGÈSïBÑå~óõGh.'},
o={{{'ÀNÖ~eIJ@ÇÓ+'},{craft={9,5},energy=-14,mood=8},{'ÀNÖ~MçPQIMË*ãÎqrëy~çõÜGÈìÙIÇtÙs.'}},{{'ÀÇÊIhL'},{cash=-6,fame=8,mood=10},{'÷ÑŠQAÁGç*ALHùEòIhrXõ.'}},{{'úDŞòõ Vq'},{mood=12,stress=-6},{'ú[KM D+HĞ˜UBdr=~ZVVÊ.'}}}},
fate_plant={t={'Ğ¢ '},x={'Ğ¢òIê ËVïEhwqçHßCOõKäGÎdoÜhõKÑ„påäHşQàø^ËS&ÅCå-OIA^X.'},
o={{{'ÀİFŞDWZõ j$40'},{cash=-40,fame=14,mood=8},{'÷ TLïGwézJfXËHĞ zJíuÅá.'}},{{'ÀYÚIw LZCJZEj$25'},{cash=-25,fame=8,stress=-5},{'ùsQõ OÈfL.'}},{{'öÔE@TP'},{stress=6,fame=1},{'şQàø^ÌHùBopCM*ITiPJGZÛÒM.'}}}},
fate_free={t={'Ğ—B]Ó'},x={'ö]BoÜÆIBUHö TfJTG[ÔøCuÄ~e&å-ÈÉVïrpO+G=K+HùÈf@SHıBò?'},
o={{{'ùÇzU'},{mood=10,stress=-12},{'ÀNÖ~@T  N× èHö]~N× hHĞ¢V~L èõ.'}},{{'ùAX+  TN'},{cash=10,stress=6,craft={24,3}},{'À+ôeÓH÷ÁGTLGìõKM+.'}},{{'ÀFDEAA@V'},{mood=18,stress=-18,energy=-8},{'úTLÙGÈN^BÑÈwRFÔ.'}}}},
fate_rich={t={'ş '},x={'ödòÊSLAhHßCëäCdLAÛEÃî JZJHşeAK[DWCAWPGÒT-ÈUXSQU.'},
o={{{'úŞAWP'},{stress=-6,mood=6},{'ĞœWÇTLÙIÉ=Gw yS.'}},{{'ıİõGîGëAj$45'},{cash=-45,mood=26,stress=-16},{'úÑ„øKìRrBy-ÈhUHödfM*.'}},{{'À+Iìõqj$60'},{cash=-60,fame=18,mood=14},{'şVAXiZLAhH÷ ]U~AMw-ÈrÏD+.'}}}},
draft={t={'ÀZzT'},x={'öXHùBDWCÔD rPõ&SïoBRÙwGVIACqAeqQHĞ—BU å-ÈîCMÁ.'},
o={{{'Ğ˜A[Ñ„FK(BÊø)'},function(e)return p.serve(e,60)end},{{'úçSïj$80'},{cash=-80,stress=8,mood=-8},{'öJ XÁ RrW×GXhO^@]~fLãÓ.'}},
{{'ùBÏeÄ~oY'},{craft={3,6},energy=-20,stress=10,cash=8},{'şXøÇèZéeIdåSCYÒAÈHıBÒVSGCfP.'}}}},
})function p.serve(e,aK)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('ĞœÑBfìhõ.');return false end
local av,bF,bW=a.Jobs and a.Jobs.current,e.cash,e.rentDebt
if av then a.Jobs.quit();av.shiftsDone,av.owed,bF=0,0,e.cash end
local ai=a.noEvents;a.noEvents=true
local Z=a.Week.newLedger(e)for H=1,aK do
e.satiety=t(e.satiety,60);e.energy=t(e.energy,60);e.illness=0;e.health=t(e.health,45)Z.stopReason=nil;e.cash,e.rentDebt=t(e.cash,bF),bW
if a.Week.passNight(Z,'dorm')=='dead'then break end
end
a.noEvents=ai
if not e.alive then return''end
O.gainCraft(e,24,18);e.cash=t(e.cash,bF)+45;e.rentDebt=bW
e.stress=X((e.stress or 0)+28,0,100)local L,f='',K(100)local aN=K(100)<=25+O.craftLevel(e,24)/4
if f<=5 then e.alive=false;e.health=0;e.deathCause='violence';a.EduLaw.checkDeathBio();return b('ödfóÕÆ.')
elseif f<=30 then e.health=t(20,e.health-30);L=b('ß=O&ÊøéÙSLH')end
if av and o.S(a.hero)==av.cid then a.Jobs.current=av;e.job,e.jobTitle=av.roleId,av.posTitle..' Â· '..(av.employer or'');L=L..b('ĞœzE[J@CJOÔH')end
e.vet={y=a.year,w=1,m=aN and 1 or 0,live=1}p.add(b('Ğ¤. ')..L,true)return b('şBÊøBGpAAÄGK@]~OKÃH')..L..(aN and b('ùBÉAsLH')or'')..b('Ğ§w ySáRXGæK×R.')
end
function p.warStart(ai)local r=ai.co
local k=#o.Countries()ai.foe=k>1 and(r+K(k-1)-1)%k+1 or nil
ai.y0=a.year
end
function p.warEnd(ai)local bg=K(100)<=55
local i={k='war',y=ai.y0 or a.year,e=a.year,a=ai.co,b=ai.foe,w=(bg or not ai.foe)and ai.co or ai.foe,why=1+(ai.y0 or 0)%#bn}
p.own[#p.own+1]=i
local e=a.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=bg and 1 or 0
p.add(bg and b('ö[ÖJX:éêChRDæèõKTtF.')or b('ö[ËJXHú =~DJõïfZpS.'),true)
if bg and o.S(a.hero)then a.Politics.addFame(o.S(a.hero),e.vet.m==1 and 25 or 14)end
end
a.log(b('Ğœ'),p.eventText(i)..'.')end
local function ct()local e=a.person
a.header(b('÷'),p.standing())a.tabs({b('Ğœ '),b('ş '),b('Ğ˜Di^J')})
local ar={}if a.filter==1 then for D=#p.life,1,-1 do local i=p.life[D];ar[#ar+1]={i[2],i[3],i[4]}end
elseif a.filter==2 then for H,i in ipairs(p.before)do ar[#ar+1]={i[1],i[2]}end
else
for H,a7 in ipairs({p.world(),p.own})do for H,i in ipairs(a7)do ar[#ar+1]={cQ(i),p.eventText(i)..'.',as(i,o.C(a.hero))and i.k~='slump'and i.k~='flu'and 1 or nil}end end
table.sort(ar,function(m,x)return tostring(m[1])>tostring(x[1])end)end
if#ar==0 then a.wrap(a.filter==2 and b('ú Ñ+ FCDÜCAfJOÆ.')or b('À .'),216,444,26)end
local bE=A()==0 and bl.pending
local m,x=a.pager(bE and 640 or 716,#ar,bE and 6 or 7)if bE then a.btn(8,700,464,64,b('şL&òÖ~e'),a.go('story'))end
for l=m,x do
local h,i=208+(l-m)*71,ar[l]local bf=#tostring(i[1])>4
a.bold(16,h+2,tostring(i[1]),bf and 96 or 56,bf and 17 or 20)a.ink(bf and 116 or 78,h+2,i[3]and 6 or 2,60)local s=bf and 130 or 94
a.wrapAt(i[2],s,h,470-s,21,3)end
a.bottom(a.go('hero'))end
local function al()p.own,p.before,p.life,p.seen,p.ruin,p.freed={},{},{},{},nil,nil end
C.reg('past',{reset=al,city_mod=cM,day_step=function(e)if e.alive then cX(e)end end,extra=function()return{w=p.own,b=p.before,l=p.life,s=p.seen,r=p.ruin,f=p.freed,v=a.person and a.person.vet}end,setExtra=function(s)al()
p.own,p.before,p.life,p.seen,p.ruin,p.freed=s.w or{},s.b or{},s.l or{},s.s or{},s.r,s.f
if a.person then a.person.vet=s.v end
if p.ruin and#o.Cities()>0 then ad.refresh()end
end,screens={life=ct},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b=a.L
local o,a2,O,B,ag=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local K=B.dice
local function N(v)return b(v[1],v[2])end
local j={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=j
local function A()return a.elapsed or 0 end
function a.jailed()return(ag.prisonDays or 0)>0 end
local cf={{'quiet',{'÷ '},{'Nd-4éeGJ[ZÛX'}},
{'work',{'ß@ÇÃø'},{'$1  ,  +,  '}},{'books',{'Ğ‘'},{'JEAXñJDGNd-3ée'}},
{'gym',{'ş  '},{'*BAOCJáG]'}},{'gang',{'şNPïPÄ'},{' +,  -,  '}},
{'dig',{'Ğ“@ZŞMà'},{' Á,   : +20 '}},}B.ext.resp=function(H,v)j.resp=X(j.resp+v,0,100);return b('Ğ£ ')..(v>0 and'+'or'')..v..'.'end
B.ext.guard=function(H,v)j.guard=X(j.guard+v,0,100);return b('ú ')..(v>0 and'+'or'')..v..'.'end
B.ext.days=function(H,v)if not a.jailed()then return end;ag.prisonDays=t(1,ag.prisonDays+v);return(v>0 and b('÷ +')or b('÷ '))..v..b(' .')end
local function bx(e,m,cA,ck)local J=K(100)<=30+e.stats[1]*4+O.craftLevel(e,24)/2
return B.fx(e,J and cA or ck,m)..(J and b(' ö .')or b(' öEÛU.'))end
B.add({jail_first={jail=true,t={'ı'},x={'şóIoÜÌIëGÈXàÎHĞ¨zIyGÚI ÌH÷ëGrXW@ pwGähÍ[zEqó&ûùZeä~K[ÏHĞ˜ôzIÈTP?ü'},
o={{{'Ğ›Iqó'},{guard=4,health=-3,resp=2},{'ùsQõRdLAÏHúíìY* FÒÃi.'}},{{'ßTÇDiõ'},{resp=10,mood=6},{'÷LAEJHĞœzELAqX&BËWO.'}},{{'ûĞ•D&Máü'},function(e,m)return bx(e,m,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'À'},x={'Ğ—]tãÙs=~TNdoJR  A@SGÈVHöÊIDW åC@SHĞ›AoNÔ.'},
o={{{'öNÕI*'},function(e,m)return bx(e,m,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'úÇApõ MZÕ'},{satiety=-14,resp=6},{'úíJDNáHùoBìÁr.'}},{{'ÀÇJÕ'},{guard=10,resp=-16},{'Ğ¥RNÕÔHßZpdBDW+ DôXW.'}}}},
jail_letter={jail=true,t={'À'},x={'ıóKÜKAoe iÏHÀNtX+GCDFAÖJdNOÌGPEİLUCøQ+R&+BGÙs oÁ áGhr.'},
o={{{'ÀNSÇA@VS'},{stress=-14,mood=12},{'úÍdÆLAAJHÀEáRECà.'}},{{'Ğ§SÇ TN'},{resp=8,stress=-8},{'Ğ—BïòLAHĞ˜^wRJôWÙZOw.'}}}},
jail_shiv={jail=true,t={'ú'},x={'ùõ òóÕôõ TNHÀYR PJ+ PTHöRSCÁRòÖGBQZtrpw Mw-È@iKÃMW.'},
o={{{'öÚI['},{days=7,resp=22,guard=-14},{'ıøNGWY AäÚthéeHĞ—PE[òIìÜë.'}},{{'ûù Áü'},{guard=-4,resp=2,stress=8},{'ùCMó*GÒAfTL.'}},{{'ÀTÇ[Ùs'},{guard=14,resp=-26,health=-8},{'öròQAÃÉõ TNH÷ Á BJ.'}}}},
jail_chess={jail=true,t={'À^rXLO+'},x={'ùLOtõdÿVGrwãJIÃPHöC@TLÆ:RJIUGËJIuUHşÙñîCJDX.'},
o={{{'Ğ˜JIzU'},function(e,m)local J=K(12)<=e.stats[4];return B.fx(e,J and{guard=16,resp=8}or{guard=8,mood=4},m)..(J and b(' ĞœK[iøP+ YHúíWL ÕGM+ MË* æh.')or b(' ödËJôJÏHúíÑÈøO.'))end},{{'À'},{guard=10,mood=-4},{'úíoV*HùEwqEìÚU.'}},{{'ú'},{resp=5},{'ö TNCYu*HşÙñENBDBD.'}}}},
jail_card={jail=true,t={'ı  '},x={'ıWYBÖ[ äBAMJ[ÁHùByqGUAANsIÃ.'},
o={{{'÷zIJ'},function(e,m)local J=K(2)==1;return B.fx(e,J and{resp=8,satiety=12}or{satiety=-8,stress=4},m)..(J and b(' öRJôZõ ÎqAÑŠQAÁ.')or b(' ùÙAÔHĞ¥]CôUä.'))end},{{'÷ŞÉ'},{resp=6,stress=-4},{'÷^KMy=C.'}}}},
jail_riot={jail=true,t={'Ğ‘'},x={'Ğ˜ DWZ~VKÆäHıå-ÈMÁ PJGå-È@Ü îõ óHúJ[@D*BR]Ó ADFSá.'},
o={{{'Ğ£zAJ=UEJOT'},{guard=30,days=-10,resp=-8,health=-4},{'úíMLRÓ ÉqN× æÁçHĞ‘AMôXó.'}},{{'ØòVïAP'},{stress=8},{'ı qEõ AT.'}},{{'Ğ‘Iòs'},{resp=28,guard=-30,days=14,health=-10},{'ödËNLÆIUHú =~KJTÇÛ.'}}}},
jail_teach={jail=true,t={'Ğ“'},x={'÷ëitrÙs=~yALïÁM+&ífÍSPH÷]tÍwqSLAÉGAíMæhVGÈJÔ.'},
o={{{'Ğ£ŞàEEJ'},{craft={13,6},resp=10,mood=10},{'ÀNÖ íËÁãÏ~ìZpH÷TL&û÷ÌÒXÆUğ'}},{{'Ğ§SÇwqÓ+'},{resp=5,stress=-6},{'ödSLAzUHşCçÄCz.'}}}},
jail_deal={jail=true,t={'À'},x={'Ğ§QZé]w LÈìÁ [ÎOG@RdàEfXVHûöVG@×ÁCwYHúíJHĞ MñhrÊIOÈfFVğ'},
o={{{'÷'},{cash=18,resp=20,guard=-8,stress=6},{'öÓ òsLAVdAîõ Ñ„Ó*õ.'}},{{'ú'},{stress=4,mood=4},{'úífuÅáHúíoÆL.'}}}},
})B.add({jail_back={jail=true,t={'÷ '},x={'÷ë~rpw ÎCf*áHûıqNLHÀYçGJÎGËJÔüHùBDeCÁ ÿÁRAoÉä.'},
o={{{'ú '},{resp=12,mood=4},{'öÓ L*AèõGÁUGTtìZp.'}},{{'úJIMç'},function(e,m)local J=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return B.fx(e,J and{resp=14,stress=-6}or{resp=2,satiety=-6},m)..(J and b(' ÀYñóÕÌGAr=~Y.')or b(' Ğ¢òIAYEfh.'))end},{{'Ğ›IÔø+ tD='},{stress=-4,guard=4},{'ØÉAìÙIËWS.'}}}},
jail_rat={jail=true,t={'ıÜBĞœP*Î'},x={'ıÜBìYKTRNGSïqóAAÍJZpHıÓNBMS&UK*AçèV.'},
o={{{'şQSïpy'},{satiety=-5,mood=12},{'ùBVRN [ì=BZøHúKXLOT.'}},{{'Ğ£ŞÁ UŞoÆä'},function(e,m)local J=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return B.fx(e,J and{resp=16,mood=6}or{mood=2},m)..(J and b(' ÀBoJ@LHĞ‘NÁKF.')or b(' ØÆq[ÑŠQHöGËÌ.'))end}}},
jail_tooth={jail=true,t={'Ğ—'},x={'Ğ£ãÙsBJEÿÁçHöJ ÍÃVóGBàY^ÚOøHĞ•DIOTGóIAzIZVZ.'},
o={{{'öÚïÓ+'},{craft={12,4},resp=12,stress=4},{'Ğ—RVQéyipHúJ[MBæÏ.'}},{{'Ğ¢æZÇJè'},{guard=-6,resp=8},{'÷LA~TFHöJ ìÁéëT.'}}}},
jail_choir={jail=true,t={'Ğ¥'},x={'÷ÿeOtuJÍp tJOçHĞ¢UFÃVGzIB+ÿñAYíeIFä~eO.'},
o={{{'À'},{craft={25,4},guard=8,mood=8},{'ùBÖy~UCÊÕEDHĞ ÁTGtLOõGV.'}},{{'ÀNÏJÇU'},{guard=5,stress=-4},{'ödòóÕôCJHùÈfoV*.'}}}},
jail_wall={jail=true,t={'÷éD='},x={'Ğ—BDU~å-ÈÖDähÍçHĞ¢AUAM YÒAÈCZ.'},o={{{'ßuJIZ'},function(e,m)local J=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if J then j.dig=I(100,j.dig+12)end;return J and b('ûı V~hüHı AJBPVá.')or b('öYKûTüHöUGíËDEWYe.')end},{{'ÀİÇÃ@V'},{mood=10,stress=-4},{'ödueÆI=@+H÷ÆIuGN× V äè.'}},{{'÷TÇJ='},{guard=14,resp=-18},{'÷tæJ*áHĞ¢[TLIî.'}}}},
jail_cook={jail=true,t={'ÀZ oWQ'},x={'ÀZãÁG@sÃÏàHùBçfiDBÆGtÉdAMZ[T.'},
o={{{'öDÇt@'},{craft={20,6},resp=12,satiety=18,guard=6},{'şuAË*AÎCRä.'}},{{'Ğ£ '},{resp=6,satiety=6},{'Ğ•EÅ*AOyG[Ïw.'}}}},
jail_tailor={jail=true,t={'Ğœ XLOT'},x={'ùLOtJDWDQGB@ oJHúíDKÃyipCANKõAÉT.'},
o={{{'ßDŞÖ'},{craft={2,5},guard=16},{'ùB@CíLHöòÖCBY.'}},{{'ØŞÃMÌqLu'},{resp=18,guard=-6,mood=10},{'Ğ˜p XÁ ÁGyBL HıqDLAWS.'}}}},
jail_snow={jail=true,t={'ş'},x={'ùBËCLAPHşp LeäG=EÛGJOtÁ=K*=Ch.'},
o={{{'ß@ÇÃ@ç'},{health=4,guard=6,stress=-8},{'Ğ AMOÔGÈAÉä.'}},{{'÷ŞXLOT'},{resp=12,guard=-4,mood=8},{'öQ MHúueÒ@HúãÓ ìY*ã@V.'}}}},
jail_judge={jail=true,t={'÷-'},x={'ùZ~ÙsãÓ ãÁHĞ“ZpSGÈL BeGAËKóõõ yç.'},
o={{{'Ğ£DŞBFAJh'},{craft={14,8},resp=-2},{'úíJJRCÅEBNBAXÁéÁ AäHşCh.'}},{{'Ğ£DFŞwq'},{resp=14,mood=8},{'ÀiZp*Atõ MZHúLZÇífDL.'}}}},
jail_boots={jail=true,t={'÷'},x={'Ğ§QZtYK[Wõ AİÍMHĞ¥]GMA× DiH÷@K[OR.'},
o={{{'Ğ‘]ïBO'},function(e,m)return bx(e,m,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'ÀsŞæ'},{resp=8},{'öJ QZtrNU~UHúR Y.'}}}},
jail_doctor={jail=true,t={'Ğ‘ÛOT'},x={'şp DL AuÜHûĞ–Ludz?ü Ğ¢Ó DCËDAAÒ[æç.'},
o={{{'ıÚIsSQU'},function(e,m)local J=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return B.fx(e,J and{health=10,stress=-12}or{guard=-5,stress=3},m)..(J and b(' ùsQ^qæäHÀFYdÅAh ÔU.')or b(' ûıQIPJÄGÚ~üGoÆL p.'))end},{{'À+IwqrÛÄ'},{craft={12,6},guard=10},{'úíX*RrZÇAWP.'}}}},
jail_paint={jail=true,t={'À'},x={'úJOtËKXiZÇ=zqEÆOõHúÆO&ûJhğ'},o={{{'ù'},{guard=12,mood=6},{'ùzBTLGÈMH÷hBf@OÌ.'}},{{'öÚI+RòÁ'},{satiety=16,resp=6},{'Ğ ÆZLAVFHùÙRQ WÄ.'}}}},
jail_bird={jail=true,t={'ÀøBÃyip'},x={'ö prLVQBLñAfÍXAÖYHöïõBWÍB=Á Wè.'},
o={{{'öDŞN× ÒJU'},{mood=14,resp=6},{'Ğ£VQHö åKN OÈfÉLá.'}},{{'ØMOGCU'},function(e,m)j.dig=I(100,j.dig+10);return B.fx(e,{mood=4},m)..b(' ÀøBMTLB]HúDLÙIDÇå.')end}}},
})local bm={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function j.has(c)local w=o.Cities()[c]return w and not w.ghost and(o.Countries()[w.country].cap==c or w.class>=3 and a.roll(c,611,3)==1)or false
end
function j.town(c)if not c or j.has(c)then return c end
local s,h=o.xy(o.cityHex(c));local aU,bp
for l,w in ipairs(o.Cities())do if w.country==o.Cities()[c].country and j.has(l)then local m,x=o.xy(o.cityHex(l));local G=(m-s)^2+(x-h)^2;if not bp or G<bp then aU,bp=l,G end end end
return aU or c
end
function j.enter(aK)local c=o.S(a.hero)local aQ=aK>7 and j.town(c)or c
j.from=nil
if aQ and aQ~=c then
j.from=c
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(aQ);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()a2.onArrive(aQ);if a.Store.swapActiveTown then a.Store.swapActiveTown(aQ)end
a.log(b('÷'),b('öRw êCõdVHĞ­ëMGRfræÁyGhrì×ôÃê ')..o.title(o.Cities()[aQ])..'.')end
j.act,j.resp,j.guard,j.dig,j.total,j.served='quiet',15+I(25,(a.Under and a.Under.rank or 0)*10),50,0,aK,0
j.terms,j.asked,j.next=j.terms+1,-99,A()+8+K(4)B.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local d=a.Politics
if d then
for c,u in pairs(d.fame)do d.fame[c]=u<0 and u or ab(u*0.45)end
if a.Mayor then a.Mayor.fall(b('ÀiZpRD*Rã*:RdÛCfÑ.'))end
end
for H,r in ipairs(a2.contacts)do r.trust=t(5,ab((r.trust or 14)*0.75))end
if j.terms<=2 then B.push(j.terms==2 and'jail_back'or'jail_first',{})else j.next=A()+3 end
end
function j.parole()local e=a.person
if j.served*2<j.total then return false,b('ÀFŞUG@ÃMZqFT.')end
if A()-j.asked<14 then return false,b('ı+Æ^uJVïJéC=Å.')end
return C.tx(function()j.asked=A()local cm=X(j.guard-10+e.stats[5]*2+ab(O.craftLevel(e,14)/3)-j.terms*8,3,92)if K(100)<=cm then
ag.prisonDays=1
a.err=b('ı+Æ^Ì*&oBduYÄ.')else a.err=b('ı+Æ^@TLHÀ+õKJ@BA]C@UO^rJU.')end
return true
end)end
function j.escape()local e=a.person
return C.tx(function()local J=K(100)<=45+e.stats[2]*3+ab(O.craftLevel(e,24)/4)if J then
local an=ag.prisonDays
ag.prisonDays=0
local c=o.S(a.hero)or 1
ag.openCase(c,b('À'),200,I(120,an+40),10)
if a.Past then a.Past.add(b('Àuà  õHĞ¢òIhrÿKÃÑå~DJ=.'),true)end
a.err=b('öd[WHĞ—BÊÚI=~CòÊIJOø.')
a.screen=o.S(a.hero)and'place'or'map'else
j.dig=20;j.guard=t(0,j.guard-30)ag.prisonDays=I(160,ag.prisonDays+25);j.total=j.total+25;e.health=t(8,e.health-10)a.err=b('À  . ÷ +25 .')
end
return true
end)end
local function aW(e)if not a.jailed()then
if j.from and j.total>0 then local k=8;e.cash=e.cash+k;a.err=b('öduYÄHöéêC')..o.title(o.city(a.hero))..b('G[]q+RLA$8.');a.log(b('Ğ¢õ'),a.err);j.from=nil end
return
end
j.served=j.served+1
local m=j.act
local function aP(k)e.stress=X((e.stress or 0)+k,0,100)end
if m=='quiet'then aP(-4);if j.served%3==0 then j.guard=I(100,j.guard+1)end
elseif m=='work'then e.cash=e.cash+1;aP(-1);j.guard=I(100,j.guard+1);if j.served%4==0 then O.gainCraft(e,3,1)end
elseif m=='books'then aP(-3);if j.served%3==0 then O.gainCraft(e,j.served%2==0 and 14 or 13,1)end
elseif m=='gym'then aP(-2);O.heal(e,1);if j.served%4==0 then O.gainCraft(e,24,1)end;a.Odds.grow(1,3)elseif m=='gang'then
j.resp=I(100,j.resp+1);if j.served%2==0 then j.guard=t(0,j.guard-1)end
if j.served%5==0 then O.gainCraft(e,24,1)end
elseif m=='dig'then
j.dig=I(100,j.dig+4+ab(e.stats[1]/4));aP(1)if K(100)<=(j.guard<35 and 5 or 3)then
ag.prisonDays=I(160,ag.prisonDays+20);j.total=j.total+20;j.dig,j.guard,j.act=0,t(0,j.guard-25),'quiet'
a.log(b('Ğ¢õ'),b('Ğ› . ÷ +20 .'))end
end
if j.resp<12 and K(12)==1 then e.health=t(8,e.health-6);aP(6);a.log(b('Ğ¢õ'),b('ùõ @uJôYEAMç.'))end
if A()>=j.next and ag.prisonDays>2 and not B.q[1]then
j.told=j.told or{}local an={};for D,f in ipairs(bm)do if not j.told[D]then an[#an+1]=D end end
if#an==0 then j.told={};for D=1,#bm do an[D]=D end end
local D=an[K(#an)];local l=bm[D]
if B.push(l,{})then j.told[D]=1;j.last=l;j.next=A()+7+K(6)end
end
end
local function cr()local e=a.person
if not a.jailed()then a.screen=o.S(a.hero)and'place'or'map';return end
local G=ag.prisonDays
a.header(b('Ğ¢õBêB')..o.title(o.city(a.hero)),b('İLÙI')..G..b(' .  ')..t(j.total,G+j.served)..(j.terms>1 and b(' jFtUN ')..j.terms or''))
a.bar(70,b('Ğ—'),e.health,100)a.bar(102,b('ù'),e.stress or 0,100)a.bar(134,b('Ğ£'),j.resp,100)a.bar(166,b('ú'),j.guard,100)a.bold(16,202,b('Ğ§w oÚdO'),448,19)
for D,m in ipairs(cf)do
local h=230+(D-1)*60
local b4=j.act==m[1]a.card(8,h,464,55,function()C.tx(function()j.act=m[1]end)end)if b4 then a.box(11,h+3,458,49);a.box(12,h+4,456,47)end
a.bold(20,h+5,(b4 and'â— 'or'')..N(m[2])..(m[1]=='dig'and j.dig>0 and' Â· '..j.dig..'%'or''),440,19)
a.text(20,h+30,N(m[3]),440,16)end
a.btn(8,598,228,56,b('ÀFŞe'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,G>7 and b('ù')or b('şEyøBFT'),function()a.Week.advanceTurn(I(7,G))end)
if j.dig>=100 then a.btn(8,660,228,56,b('Ğ‘!'),function()a.confirm(b('Ğ‘ÇàY^Uõ?'),b('Ğ•ôMõGFRJDÍ[25 =HĞ•ôÁGhrKÆÇÃÑå~DJ=.'),j.escape,b('Ğ‘'))end)
else a.btn(8,660,228,56,b('ÀFŞÙFU'),function()local J,V=j.parole();if not J then a.err=V end end)end
a.btn(244,660,228,56,b('Ğœõ'),a.go('menu'))a.text(16,728,b('ùBWCÅBK×RH÷İIoFÍÑiõ'),448,17)
a.text(16,750,b('Aîq[AY.'),448,17)end
local function al()j.from=nil;j.act,j.resp,j.guard,j.dig,j.total,j.served,j.terms,j.asked,j.next,j.last='quiet',15,50,0,0,0,0,-99,0,nil end
C.reg('prison',{
reset=al,day_step=aW,extra=function()return{a=j.act,r=j.resp,g=j.guard,d=j.dig,t=j.total,s=j.served,n=j.terms,k=j.asked,x=j.next,l=j.last,f=j.from}end,setExtra=function(s)al();j.from=s.f;j.act,j.resp,j.guard,j.dig,j.total,j.served,j.terms,j.asked,j.next,j.last=s.a or'quiet',s.r or 15,s.g or 50,s.d or 0,s.t or 0,s.s or 0,s.n or 0,s.k or-99,s.x or 0,s.l end,
screens={prison=cr},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,a2,O,B,y=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local K=B.dice
local function N(v)return b(v[1],v[2])end
local function A()return a.elapsed or 0 end
local g={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=g
local aS={{'care',{'Ğ‘ø'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'ÀWøGMÄ'},0.18,{4,11},2,'safe'},{'clean',{'öYBApT'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'ÀÙu^Aìõ'},0.12,{23},3,nil},
}g.LINES=aS
function g.level(c,ay)local x=g.budget[c];return x and x[ay]or 100 end
local function bu(w,Q)if not Q[4]or Q[1]=='social'then return true end
for H,l in ipairs(Q[4])do local P=w.services[l];if P and P.count>0 then return true end end
return false
end
function g.cost(c,Q,S)local w=o.Cities()[c]if not bu(w,Q)then return 0 end
local aB,k=0,0
for H,l in ipairs(Q[4]or{})do if w.services[l]then k=k+1;aB=aB+a.Works.loss(c,l)end end
return _(y.potential(c)*0.92*Q[3]*(S or g.level(c,Q[1]))/100*(k>0 and 1-0.8*aB/k or 1))
end
function g.spending(c)local k=0;for H,Q in ipairs(aS)do k=k+g.cost(c,Q)end;return k+(g.debt>0 and y.mayorCid==c and 24 or 0)end
function g.change(c,ay,G)if y.mayorCid~=c then return false end
local cd=g.level(c,ay)local S=X(cd+G,0,150)
if S==cd then return false end
return C.tx(function()g.budget[c]=g.budget[c]or{}g.budget[c][ay]=S~=100 and S or nil
if G<0 then y.changeApproval(c,-2)end
ad.refresh();a.Town.touch()if S==0 then a.log(b('ĞœÑ'),b('Ğ¤XFhOCİUU&')..ay..'.')end
return true
end)end
function g.mood(c)local k,w=0,o.Cities()[c]for H,Q in ipairs(aS)do
if bu(w,Q)then k=k+Q[5]*(g.level(c,Q[1])-100)/100
elseif Q[1]=='care'or Q[1]=='edu'then k=k-0.5 end
end
return k+a.Works.mood(c)end
local function cn(w,G)
local x=g.budget[w.id or 0]if not x or w.ghost then return end
for H,Q in ipairs(aS)do
local S=x[Q[1]]if S then
local u=Q[6]if u then G[u]=X((G[u]or 5)+_((S-100)/25*(u=='care'and 0.9 or 0.7)),0,10)end
if S<50 and Q[4]then for H,l in ipairs(Q[4])do local P=w.services[l];if P then ad.setOpen(w,l,S==0 and 0 or math.ceil(P.open/2))end end end
end
end
end
function g.deposit(c)return 50+(o.Cities()[c].class or 1)*35 end
function g.checks(c)local e=a.person
local bA=a.Past and a.Past.hero(e)or 0
local aH=bA>0 and 35 or 45
local co=not(e.traits and e.traits.record)or A()-(a.Past and a.Past.freed or 0)>=1095
return{{b('PzKW'),(e.edu or 1)>=2},{b('zUDI')..y.getFame(c)..b('  ')..aH,y.getFame(c)>=aH},{b('MYBD')..(bA>0 and b(' (FõRdfÕU)')or''),bA>0 or(e.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('ÁCÃÑ+ ê'),e.housing~='none'and e.homeCid==c},{b('=KİABMsOC3 Y'),co},{b('=KÅBÃ'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(g.deposit(c)),e.cash>=g.deposit(c)},}end
function g.nominate(c)for H,r in ipairs(g.checks(c))do if not r[2]then return false,b('ùCÖM=ÒZ&')..r[1]..'.'end end
if y.mayorCid>0 then return false,b('ö  Ñ.')end
if A()-y.lastRunDay<182 then return false,b('÷sõÿCÖpdN× ')..(182-A()+y.lastRunDay)..b(' .')end
return C.tx(function()local e=a.person
e.cash=e.cash-g.deposit(c)y.lastRunDay=A()g.camp={cid=c,day=A()+28,pts=0,deb=A()+12}
a.log(b('ö'),b('ödTÎKÃÑÜHĞ“WÙZOCN× 4 =ÅGòOt')..ad.mayor(o.Cities()[c])..'.')return true
end)end
B.ext.appr=function(H,v)local r=y.mayorCid;if r>0 then y.changeApproval(r,v);return b('úuæOC')..(v>0 and'+'or'')..v..'%.'end end
B.ext.treas=function(H,v)local r=y.mayorCid;if r>0 then y.ensureCityGov(r);y.treasury[r]=y.treasury[r]+v;return b('ı ')..(v>0 and'+$'or'-$')..math.abs(v)..'.'end end
B.ext.susp=function(H,v)g.susp=X(g.susp+v,0,100);return v>0 and b('ú Ñ  .')or nil end
B.ext.votes=function(H,v)if g.camp then g.camp.pts=g.camp.pts+v;return b('Ğ“ ')..(v>0 and'+'or'')..v..'.'end end
B.add({debate={t={'ş'},x={'Ğ—L MGÃò+ RLÿøH÷òOtVïAZpS&ûĞ ÈÖGuDeUGÅLA^]Î?ü Ğ—L MÏJhVïRÓ.'},
o={{{'ùÇøÑ„Ü'},function(e,m)local J=K(12)<=e.stats[4];return B.fx(e,{votes=J and 8 or-3,stress=5},m)..(J and b(' öLÿød@*Aø.')or b(' ùBV~øÑ„Cå-ÈÕ.'))end},
{{'À'},function(e,m)local J=K(12)<=e.stats[5];return B.fx(e,{votes=J and 9 or-4},m)..(J and b(' ÷ïÎCòOHÀ@+ MLQ.')or b(' Ğ¨qMôLU.'))end},
{{'ÀiMOIwqDF'},{votes=4,fame=-3,stress=8},{'úíìMORÓé@VHĞ—L İLïZWe u.'}},{{'ßTÇEÏ='},function(e,m)local bZ=a.Past and a.Past.hero(e)or 0;return B.fx(e,{votes=bZ>0 and 11 or e.vet and-5 or-6},m)..(bZ>0 and b(' Ğ—LRDL.')or e.vet and b(' ú ËJURfÇf@Ú.')or b(' ÷Ë*GCdî*HöEQZy.'))end}}},
m_bribe={t={'ı'},x={'ÀYtLK  [AohÍ[DWCyóHö Á $120 AVB[İGÃ@]~İ DKTth.'},
o={{{'ö'},{cash=120,susp=28,treas=-70},{'Ğœİ MDFÚHúHùóU.'}},{{'öNÕIAVQ'},{appr=7,stress=4},{'ÀYtTLGÈÑÈôÑ„@JÑ„H÷VQAoÆL.'}},{{'úÇÃTÕ'},{treas=120,appr=3,susp=4},{'Ğ‘LN WEÆLGTtÑÈXPHùL ûËğ'}}}},
m_nurse={t={'Ğ‘QCLP'},x={'ĞœsÁDdìôM [× iTGrNÙÓHĞ­ÈîGw iHÀFáKìqAUÖ~åÌ.'},
o={{{'şÇ$60  TÄ'},{treas=-60,appr=8},{'öÓ İ*ANÙHĞ§~ @ÔÄ.'}},{{'ÀuÿÇRÊ='},{appr=-3,stress=4},{'úAoÆLAhCuÿOH÷ P.'}},{{'Ğ£WŞoÿø'},{appr=-12,treas=15},{'Ğ§N× =ÅõéÛOøC=+qEÅÇW.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘QÁ qØæ^=KNHØY ÎÁKVILZ AMZqHşæp îCKÃìÁU~A@iK[è.'},
o={{{'ØDŞDŞÑ„*Ü'},{appr=9,treas=-30},{'÷= MQQHşæp å.'}},{{'öÚIroYB$80éTÕ'},{treas=80,appr=-5},{'Ğ¢òIÑÈXhVïûÑWÊä~pğ'}},{{'ıŞw '},{treas=-12,appr=-1,mood=4},{'ĞœEy*ÙIDæGw .'}}}},
m_dogs={t={'÷uRË'},x={'÷ë^oBÜUHÀWZ[êBæÍÁ JGÉ^MZ[pKALBw X.'},
o={{{'ÀİFŞìõKj$40 TÄ'},{treas=-40,appr=6},{'şæ] XX*AeÿÕG@J^MOK EX.'}},{{'ßÇEÏJ'},{appr=4,energy=-8},{'úÕRRôHöweUHú[ëtfSV.'}},{{'ùàEfÅP'},{appr=-4},{'ötDAòIDæèÍhrqÑiATtJU.'}}}},
m_press={t={'Ğ–'},x={'ĞœWY~æMÁãJhVGÛED* UÖ~Ñ„ëíAMwqíM [hàEzHıJÎ X@Z.'},
o={{{'ÀTÇCV'},function(e,m)return B.fx(e,g.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(g.susp>20 and b(' úíXÁéO Ô=.')or b(' ÷PRBçU~AzUHöÓ Mó*.'))end},{{'ö'},{appr=-6,stress=4},{'ùoBÑ„ëí [òÏ~MÙ.'}},{{'ÀsŞwqWUD'},{susp=8,treas=-15},{'úãÌ*áHĞ˜ DL ÆÇoVÒî.'}}}},
m_evict={t={'ş+ [U'},x={'ÀY Uõ ÔøqXE=DA+GCÁKDÉBrJõHÀFKMÆGJp îCæVá.'},
o={{{'ÀFzAÔøéuY'},{treas=-35,appr=8},{'Ğ£ÔøBÖBih^AÓ^Jhéê.'}},{{'ÀNÊQŞÁ Gw '},{treas=-20,appr=4},{'Ğ“JILB[òs=ãe.'}},{{'÷'},{appr=-10,treas=20},{'Ğ£ÔøBHÀE=~Mw-ÈYKDF.'}}}},
m_party={t={'÷WÄ~İ'},x={'ĞœOD osÍ[èHĞ“ZpÚGíæVG+qÇ=HĞ•ÿÁ ZpÚGíõKÜLqAfõKæ.'},
o={{{'ÀZ×A[æç'},{treas=90,energy=-10,mood=8},{'úíML @UtAãèDÔHşeAìôÃÚOø.'}},{{'ÀTÇÛOøqA'},{treas=50,appr=6},{'úízÒLéHĞ­ÈM.'}},{{'À  '},{treas=-20,appr=2},{'úãL r@ÜAÌoHöUGÈ.'}}}},
})local aT={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function g.fall(b2)g.camp=nil
if y.mayorCid<=0 then return end
y.mayorCid=0;y.lastRunDay=A()a.person.jobTitle=nil
y.lastActionMsg=b2
g.susp,g.took,g.terms,g.debt=0,0,0,0
a.log(b('ú'),b2)end
function g.onCase(bT,aK)if g.camp then
g.camp=nil
a.log(b('ö'),b('örôR]Ã-BWZUEÅ.'))end
local c=y.mayorCid
if c<=0 then return end
y.changeApproval(c,-25)a.log(b('÷'),b('Ğ“V&[ÑBoQAÅG')..a.lower(bT)..b('HúuæOC-25%.'))if aK>=21 or y.approval[c]<35 then g.fall(b('÷ZÍRrrWUDAEÎ&')..a.lower(bT)..'.')end
end
function g.reelect(e,c)local H,H,a3=y.ensureCityGov(c)local aB=X(_(a3*0.82+8-g.susp/4)+K(9)-5,5,92)g.terms=g.terms+1
if g.terms>=3 then g.fall(b('Ğ¢AFñMo&EoyqÛCQHĞ“ê ÌYiKh.'));return end
if aB>=51 then
y.termWeeksLeft=52
a.log(b('ö'),b('öròJÔ&')..aB..'%.')if a.Past then a.Past.add(b('ÀNJOCÑF&')..aB..'%.')end
else g.fall(b('÷FtyeGÖpdËJÄ&')..aB..'%.')end
end
local function aW(e,Z)local r=g.camp
if not r then return end
if A()>=r.deb and not r.done and o.S(a.hero)==r.cid then r.done=1;B.push('debate',{c=r.cid})end
if A()>=r.day then
g.camp=nil
y.campPts=r.pts
if o.S(a.hero)~=r.cid then y.lastActionMsg=b('örfEÃêCÃeIÖ]:RrfJÔ.');a.log(b('ö'),y.lastActionMsg)
else y.runForMayor(r.cid,true)end
y.campPts=nil
if Z then Z.stopReason=y.lastActionMsg end
end
end
function g.week(e,c,Z)local k=g.mood(c)if y.approval[c]>65 then k=k-1 end
if o.S(a.hero)~=c then g.away=g.away+1;if g.away>=2 then k=k-4 end else g.away=0 end
if g.debt>0 then g.debt=t(0,g.debt-21)end
g.susp=t(0,g.susp-1)if g.susp>8 and K(100)<=g.susp/4 then
a.EduLaw.openCase(c,b('ö'),120+g.took*2,45,7)if Z then Z.stopReason=b('Ğ ^XBsRÚHùXeã.')end
g.susp=0
return 0
end
if A()>=g.next and o.S(a.hero)==c and y.mayorCid==c then
local l=aT[K(#aT)]if l~=g.last and B.push(l,{c=c})then g.last=l;g.next=A()+12+K(12)end
end
return k
end
local function cu()local c=y.mayorCid
local e=a.person
if c<=0 or o.S(a.hero)~=c then a.screen='politics';return end
local w=o.Cities()[c]local cT,a0,a3=y.ensureCityGov(c)local cL,cR,ba=y.cityBudgetNumbers(c)local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('÷ .')end end end
a.header(b('ĞœÑ: ')..o.title(w),b(' ')..a.dollars(a0)..(ba>=0 and' +'or' ')..ba..b('/= jYuæOC')..a3..'%')a.tabs({b('Ğ‘õ'),b('÷'),b('ş'),b('Ğ“')})
if a.filter==1 then
local h=206
for H,Q in ipairs(aS)do
local S,cx=g.level(c,Q[1]),bu(w,Q)a.bold(14,h+4,N(Q[2]),226,19)if cx then
for l=1,6 do local s=14+(l-1)*26;if S>=l*25 then a.ink(s,h+33,22,12)else a.box(s,h+33,22,12)end end
a.text(176,h+29,S..'%',64,18)
a.bold(240,h+16,'$'..g.cost(c,Q),74,20,true)a.btn(318,h+4,74,48,'-',ae(function()return g.change(c,Q[1],-25)end))a.btn(398,h+4,74,48,'+',ae(function()return g.change(c,Q[1],25)end))else
a.text(14,h+30,b('ÃêCVGõA×KtÙs'),296,16)
a.btn(318,h+4,154,48,b('ÀİFS'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,b('ù ')..cT..'%',226,20)a.btn(244,h+4,110,48,'-2%',ae(function()return y.adjustTax(c,-2)end))a.btn(362,h+4,110,48,'+2%',ae(function()return y.adjustTax(c,2)end))
h=h+60
a.text(14,h,b(' $')..cL..b(' jJYd$')..cR..b(' Â·  ')..(ba>=0 and'+'or'')..ba..b('é=Åõ'),452,18)local bD=g.mood(c)a.wrap(b('ùDFOCKõV&')..(bD==0 and'0'or(bD>0 and'+'or'')..string.format('%.1f',bD))..b('%é=ÅõHùC50% MZ[æO~oÜhVáGA0% oÜhõáR.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local aG,m,x=a.Town.menu(c,0,7,606)local ca=a.Town.site(c)for f=m,x do
local V=aG[f]local n=V[1]local P=type(n)=='number'and(w.services[n]or w.business[n])local a5,bh=0,nil
for H,q in pairs(a.Town.own[c]or{})do if q.k=='m'and q.s==tostring(n)then if q.w then bh=I(bh or 99,q.w)else a5=a5+1 end end end
local b_=n=='park'and a5+((w.class or 1)>=2 and not(a.Works.gone[c]or{})['park:1']and 1 or 0)or t(P and P.open or 0,a5)a.bold(14,h+3,N(V[2]),300,19)a.text(14,h+28,(bh and(b('DFSáG=Å&')..bh)or(b_>0 and b(': ')..b_ or b('')))..' Â· '..N(V[5]),316,16)
local aq=ca and a.Works.plan(c,ca,'build',tostring(n),'city')a.btn(336,h+2,136,48,aq and a.dollars(a.Works.usual(c,aq))or b('=KwÔ'),function()if aq then a.Works.tender(aq)else a.err=b('÷uYU~wôÃêCfİLÙ&å-ÈXE=D.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,b('ÀÌ&UGw'),function()a.Town.show(c)end)a.btn(244,664,228,56,b('ö '),function()a.Town.cid=c;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('ú'),a3,100)a.text(16,246,b('şEÖ]Ã=Å&')..y.termWeeksLeft..b(' jLZC$')..y.mayorSalary()..b('/= jFt')..(g.terms+1)..b('  3'),448,17)
local h=276
local function x(cE,aE)a.btn(8,h,464,54,cE,aE);h=h+60 end
x(b('À  Â· 3  Â·  +4'),ae(function()if A()-g.meet<7 then return false,b('ÀiÁÄ~eIJé=Åõ.')end
if not a.Week.spend(180)then return false,a.err end
return C.tx(function()g.meet=A();y.changeApproval(c,4);O.gainCraft(e,16,2);e.stress=I(100,(e.stress or 0)+5);a.err=b('÷]tQZGiøÇÏwIË AY[ÌYUD.');return true end)
end))x(b('ÀFŞ= qDWødj2 '),ae(function()if A()-g.grant<90 then return false,b('ÀFŞÒJéAÊøHĞ•ÿÁ ')..(90-A()+g.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()g.grant=A()local J=K(100)<=35+ab(O.craftLevel(e,16)/2)+e.stats[5]*2
local k=120+(w.class or 1)*110
if J then y.treasury[c]=a0+k;a.err=b('÷WøBLB')..a.dollars(k)..'.'else a.err=b('÷WøB@V*&ûşNSÊğ')end
return true
end)end))x(g.debt>0 and b('Ğ“êy~oÁ&İLÙI')..a.dollars(g.debt)or b('öÚIêy~oÁ $600'),ae(function()if g.debt>0 then return false,b('Ğ“SïE$24é=Åõ.')end
return C.tx(function()g.debt=690;y.treasury[c]=a0+600;a.err=b('ı[MM=XHöJKE$24é=Åõ.');return true end)end))x(b('öÚI TdC$60'),function()
a.confirm(b('ØDŞÉçéTÕ?'),b('şeAhGÒæ^ÍXAsHĞ¢BG@DñAEMpBÊøÃõ.'),ae(function()
if a0<60 then return false,b('ı .')end
return C.tx(function()y.treasury[c]=a0-60;e.cash=e.cash+60;g.took=g.took+60;g.susp=I(100,g.susp+22);a.err=b('ùÈfoV*HıVá.');return true end)
end),b('ö'))end)x(b('Ğ£AÃ@Dç'),function()a.confirm(b('Ğ£ArMDBÑJ?'),b('÷sõÿCÖpdfJCw N× MY.'),function()C.tx(function()g.fall(b('ödôÃ@DqÓ.'))end);a.screen='politics'end,b('Ğ£'))
end)if y.lastActionMsg then h=a.wrap(y.lastActionMsg,h+6,444,22,3)end
a.wrap(b('úuæOCOC22% *AT[OC-$300&ZÍOÍhHşC=ÅAfêBåCDKWÙZ.'),t(h+6,660),444,21,3)
else
local G=w.d
local h=212
local function bd(k,v)a.bold(16,h,k,170,19);for l=1,10 do local s=190+(l-1)*22;if l<=v then a.ink(s,h+4,18,14)else a.box(s,h+4,18,14)end end;a.bold(416,h,tostring(v),50,20,true);h=h+36 end
bd(b('Ğœø'),G.care);bd(b('Ğ§'),G.clean);bd(b('À'),G.safe);bd(b('ş'),G.road)
h=h+6
local function aZ(m,x)a.text(16,h,m,270,18);a.bold(280,h,tostring(x),186,19,true);h=h+30 end
aZ(b('Ğ–'),a.num(G.pop));aZ(b('Ğ˜ÿ '),a.num(G.seek));aZ(b('Ğ‘'),a.num(G.poor));aZ(b('ÀsìÚ'),a.num(w.firms))
aZ(b('Ğ Y*ÙIANEBY'),a.num(G.births)..' / '..a.num(G.deaths))local z,aa=a.Past.ruinText(c)if z then h=a.wrap(b('Ğ“êRÙDXÔhVá&')..z..'.',h+4,444,22,2)end
a.btn(8,648,228,60,b('ÀÌí]Î'),function()a.Town.show(c)end)
a.btn(244,648,228,60,b('ÀWX^YT'),function()a.Town.cid=c;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last={},nil,0,0,0,0,-99,-99,0,0,nil end
C.reg('mayor',{reset=al,day_step=aW,city_mod=cn,extra=function()return{b=g.budget,c=g.camp,s=g.susp,t=g.took,n=g.terms,x=g.next,m=g.meet,g=g.grant,d=g.debt,a=g.away,l=g.last}end,setExtra=function(s)al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last=s.b or{},s.c,s.s or 0,s.t or 0,s.n or 0,s.x or 0,s.m or-99,s.g or-99,s.d or 0,s.a or 0,s.l
if next(g.budget)and#o.Cities()>0 then ad.refresh()end
end,deal_cards=function(au)if g.camp then au[#au+1]={b('öpdÑBN× ')..t(0,g.camp.day-A())..b(' HjBhr')..y.pollSupport(g.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cu},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,bj,T,aJ,y,g,af,B=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function N(v)return b(v[1],v[2])end
local function A()return a.elapsed or 0 end
local K=B.dice
local d={}a.Power=d
local function al()d.st,d.dirt,d.honor,d.next,d.know,d.fell,d.no,d.app,d.perm,d.deny,d.trail,d.deal,d.pick,d.ch,d.sack,d.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
al()function d.epoch(c)return c and d.fell[c]or 0 end
function d.law(c)return R(o.Cities()[c].country or 1,971,10)end
function d.takes(c)local w=o.Cities()[c]if not w or w.ghost or y.mayorCid==c then return false end
local aY,a_=d.law(c),w.d and w.d.safe or 5
if aY>=8 or a_>=9 then return false end
return R(c*61+d.epoch(c),972,60)+(8-aY)*5+(8-a_)*3>=44
end
local ch={{''},{' '},{''}}function d.lawWord(c)local k=d.law(c);return N(ch[k<=3 and 1 or k<=7 and 2 or 3])end
local function b5(c,ah)local k=5+d.law(c)*3+(o.Cities()[c].d.safe or 5);return X(ah and ab(k/2)or k,3,45)end
d.risk=b5
local function cJ(c,D)local cG=aJ.razeMan(T.plan(c)[D])return _((o.Cities()[c].class or 1)*18+cG*2*aJ.wage(c)*0.35+aJ.anger(c,D)*7)
end
function d.price(c,f)local w=o.Cities()[c]local r=w.class or 1
local k=f.k=='chief'and 30+r*25 or f.k=='roof'and 40+r*40 or f.k=='plot'and cJ(c,f.i)or f.k=='case'and _(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(w.class or 1)*30)*(f.f==4 and 2 or 1)+t(0,60-d.chance(c,f.f,f.b,f.d))*2
return t(20,_(k/5)*5)end
function d.take(c,D,cH)local q=T.plan(c)[D]local z={k='lot',c=cH}if q.t=='obj'then z.b,z.bk='bld',q.k
elseif q.t=='park'or q.t=='church'or q.t=='bank'or q.t=='club'then z.b,z.bk='bld',q.t
elseif q.t=='own'and q.o.k=='m'then z.b,z.bk='bld',tonumber(q.o.s)or q.o.s
elseif q.t=='own'and q.o.k=='clear'then z.b=nil
elseif q.t=='free'then z.b=nil
elseif T.LAND[q.t]then z.b=q.t
else return false end
aJ.drop(c,q)T.own[c]=T.own[c]or{}T.own[c][D]=z
T.touch();ad.refresh()return true
end
function d.forSale(q)
return q.t=='obj'and ad.private(q.k)end
function d.unseat(c)d.fell[c]=(d.fell[c]or 0)+1;d.no[c]=nil;if d.app and d.app.c==c then d.app=nil end end
function d.canAsk(c,D)local q=T.plan(c)[D]if y.mayorCid==c then return false end
return q.t=='obj'and not(q.k>=5 and q.k<=8 or q.k==14)or q.t=='park'or q.t=='church'or q.t=='own'and q.o.k=='m'and not q.o.w
end
function d.buyPrice(c,D)local q=T.plan(c)[D]local w=o.Cities()[c]local am=(bj.homePrice(w)or 400)*0.06*a.Ward.land(c,D)local P,cp=T.grade(c,q.k,q.u)local cl=(q.k==13 and 1500 or q.k==21 and 4200 or 420)*(cp and 0.4 or 0.6+P*0.05)
return _((am+cl)/5)*5
end
function d.buy(c,D)local q,e=T.plan(c)[D],a.person
if not d.forSale(q)then return false,b('Ğ­ÈÎOCfËÎÁá.')end
local k=d.buyPrice(c,D)if e.cash<k then return false,b('ùCPÍ')..a.dollars(k-e.cash)..'.'end
return C.tx(function()e.cash=e.cash-k
a.log(b('Ğ—'),b('öçeEzCrèD+&')..ad.placeName(q.k)..', '..a.dollars(k)..'.')return d.take(c,D,k)end)end
function d.shut(c,D)local q=T.plan(c)[D]
local f=q.t=='own'and q.o
if not f or f.k~='firm'then return false end
local u,k=aJ.firm(f.f)if not u then return false end
return C.tx(function()if(u.acqK or 0)>0 then aJ.drop(c,{t='obj',k=u.acqK,u=u.acqU})end
local cO=af.retail(u)af.closeAndSellFirm(k)
T.own[c][D]={k='lot',b='bld',bk=cO and 19 or 13,c=T.landPrice(c,D)or 20}for U,i in pairs(T.own[c])do if i.f==u.id and i.k~='lot'then T.own[c][U]={k='lot',b='bld',bk=13,c=20}end end
T.touch()return true
end)end
local function bz(k)return k<=50 and 1 or k<=80 and 1.8 or 4 end
function d.chiefEra(c)return ab((a.year+R(c,975,4))/4)*100+d.epoch(c)*10+(d.sack[c]or 0)%10 end
function d.chief(c)return ad.mayor({originId=c*23+d.chiefEra(c)%9973})end
function d.chiefTakes(c)local w=o.Cities()[c]if not w or w.ghost then return false end
local aY,a_=d.law(c),w.d and w.d.safe or 5
if aY>=9 or a_>=10 then return false end
return R(c*67+d.chiefEra(c),976,60)+(8-aY)*4+(8-a_)*3>=36
end
function d.knownChief(c)local r=d.ch[c];if r and r.e==d.chiefEra(c)and r.k then return r.k==1 end end
function d.chiefFee(c)return _((4+(o.Cities()[c].class or 1)*4)*bz(R(c*71+d.chiefEra(c),977,100)))end
function d.paid(c)return a.Street and a.Street.get().cop[c]and true or false end
function d.roofed(c)local z=d.roof[c];if z and z.e==d.epoch(c)and z.t>A()then return z.t-A()end end
local function Y(f)return f.k=='chief'end
local function cc(c,f)if Y(f)then return d.chiefTakes(c)end;return d.takes(c)end
local function cD(c,f)if Y(f)then return d.knownChief(c)end;return d.known(c)end
local function a9(c,f,v)
if Y(f)then d.ch[c]={e=d.chiefEra(c),k=v,no=d.ch[c]and d.ch[c].no}else d.know[c]={d.epoch(c),v}end
end
local function b8(c,f)if Y(f)then return d.chief(c)end;return ad.mayor(o.Cities()[c])end
local function cq(c,f)if Y(f)then local r=d.ch[c];return r and r.e==d.chiefEra(c)and r.no or-999 end;return d.no[c]or-999 end
local function b9(c,f)if Y(f)then local r=d.ch[c]or{};d.ch[c]={e=d.chiefEra(c),k=r.e==d.chiefEra(c)and r.k or nil,no=A()}else d.no[c]=A()end
end
function d.need(c,f)local P=Y(f)and bz(R(c*71+d.chiefEra(c),977,100))or bz(R(c*59+d.epoch(c),974,100))
return t(20,_(d.price(c,f)*P/5)*5)end
local function cy(c,f,k)return X(_(b5(c)*d.need(c,f)/t(1,k)),3,45)end
function d.offer(c,f,k)local e=a.person
if e.cash<k then return false,b('ùCPÍ')..a.dollars(k-e.cash)..'.'end
if A()-cq(c,f)<60 then return false,b('örîCÖD*ABóHÀYSCqÊø.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return C.tx(function()local az,aH=b8(c,f),d.need(c,f)
f.n=(f.n or 0)+1
if not cc(c,f)then
a9(c,f,0);b9(c,f)y.addFame(c,-5)if K(100)<=20+d.law(c)*5 then
a.EduLaw.openCase(c,b('À'),_(I(k,400)/2),15,7)d.msg=Y(f)and az..b(' òÊShÍeAGAMÚHÀÚCDôBTÑ„+HşeAóÕÔG N× =Åõ.')
or az..b(' XÍUqM DW+HöYK*øNHşeAİLÆIRGÒ N× =Åõ.')else d.msg=az..b('ã@iK[yóGM+ [h&ûØNSHĞ˜ óIoFCrå~D]Äğ')end
a.log(Y(f)and b('Àø')or b('ĞœÑ'),b('öÚqfìÔ.'))return true
end
if k<aH then
a9(c,f,1)if f.n>=4 or k<aH*0.2 and f.n>=2 then
b9(c,f)d.msg=az..b('RDÁ&ûĞœdRÓAJ TÁUCwüHÀqÊøÃõBCfYS.')
else
f.say=k<aH*0.35 and b('ûĞ­È[è? Ğ¯ fõ èüH÷BàEuÅ.')or k<aH*0.7 and b('ûĞ¯ EHĞ“ZpSCFGXUEFğ')
or b('ûÀAJLHĞ•ÿÁ -IFğ')end
return true
end
e.cash=e.cash-k
a9(c,f,1)if f.k=='plot'then d.take(c,f.i,k)elseif f.k=='permit'then d.perm[d.key(c,f.f,f.b)]={t=A()+180,d=f.d};if d.app and d.app.c==c then d.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then d.roof[c]={e=d.epoch(c),t=A()+180}elseif Y(f)then local bI=a.Street.get();bI.cop[c]=d.chiefEra(c);local a7=o.Cities()[c].country;bI.heat[a7]=t(0,(bI.heat[a7]or 0)-20)end
d.trail[#d.trail+1]={c=c,s=k,r=cy(c,f,k),w=12,h=Y(f)and 1 or nil}d.msg=az..(f.k=='plot'and b('ãOÍÉç&ûĞ—ÎOCìÇhiÄHşGàYüHĞ£èDRGLCÅEBM+.')
or f.k=='permit'and b(' DKÇf&ûĞ­WéXÁÄ ÉTüHßæOCDÍMY.')or f.k=='roof'and b(' iÍ[TCêBÉtAÍÃÁ&ûĞ—ÊIÁãMyUüHÀWYBëtAV.')
or Y(f)and b(' ÌÁKyóKÃÑ„GBAÃTHĞ‘× Z RKJEîHĞ¢òIyóKÕe Tõ =Åõ&')..a.dollars(d.chiefFee(c))..'.'
or b(' ÔDÍqAFÍÁéTHûıyCÅ? ùCqOTyEÅğ'))a.log(Y(f)and b('Àø')or b('ĞœÑ'),(Y(f)and b('ödZp*ÆIrXLO+ MÔø&')or b('ödZp*ÆIrÑF&'))..a.dollars(k)..'.')
return true
end)end
function d.ask(c,f)local e=a.person
if e.cash<5 then return false,b('ùîÒ$5 [ÿO.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-5
a9(c,f or{},cc(c,f or{})and 1 or 0)
return true
end)end
function d.known(c)local l=d.know[c];if l and l[1]==d.epoch(c)then return l[2]==1 end end
function d.go(f)d.deal=f;d.msg=nil;a.screen='bribe'end
local function cs()local c,f,e=o.S(a.hero),d.deal,a.person
if not c or not f or y.mayorCid==c and not Y(f)or f.k=='case'and not a.EduLaw.legalCase and not d.msg then a.screen=c and'place'or'map';return end
local w=o.Cities()[c]local a4=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(b('ßZp ×ãVQ'),o.title(w))local az,l=b8(c,f),cD(c,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=az,cid=c,craftId=Y(f)and 24 or 16,slot=Y(f)and 71 or 70},nil)
a.bold(136,78,(Y(f)and b('ùLOtMÔøA')or b('ĞœÑ '))..az,334,20)a.text(136,108,l==nil and b('Ğ‘NÁKÔGdfXV')or l and b('Ğ“ZpÚGNÁHĞ˜ ÎqDFS')or b('Ğ“ZpÚGzÄHşCuU'),334,17)
a.text(136,134,b('ÀpéDJ=&')..d.lawWord(c),334,17)a.text(136,160,b('ö êC')..w.d.safe..'/10 Â· '..b('  ')..a.dollars(e.cash),334,17)if d.msg then
local h=a.wrap(d.msg,216,444,27)
a.btn(8,t(380,h+24),464,68,b('ş'),function()d.msg,d.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or a4 end)a.bottom(function()d.msg,d.deal=nil,nil;a.screen=a4 end)return
end
if Y(f)and d.paid(c)then
a.wrap(b('ûöÁãMyUGêãSHĞRdSGSüHıõ =Åõ YK')..a.dollars(d.chiefFee(c))..'.',216,444,27)
a.btn(8,400,464,62,b('ÀNzÇPS'),function()C.tx(function()a.Street.get().cop[c]=nil;return true end)end)a.bottom(a.go(a4));return
end
local bJ=f.k=='plot'and b('ùîe èDtøQ+GMãU&')..T.nameOf(c,f.i)or f.k=='case'and b('ùîÒoÜIÅ&')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and b('ùîÒJæO&')..d.title(f.f,f.b)or f.k=='roof'and(d.roofed(c)and b('úíîCìÜhÍhGÿÁ =&')..d.roofed(c)..b('HĞœÒËS')or b('ÀDIMYBfoèÍh =oyÄ Å'))
or b('ÀDIMÔø^@iKÃÉõ D]Õ&æCuÌÖGeCF')local h=a.wrap(f.say or bJ..'.',208,444,24,3)local m,x=a.Odds.guess(d.need(c,f),c*83+(Y(f)and 1 or 2))
h=a.wrap(m and l~=false and b('À-hwGë+qQZqÕÒ')..a.dollars(m)..b('â€“')..a.dollars(x)..'.'or b('÷ÛEíVG=zUHúO PKuUEyóëGÉ LEAä.'),t(h+4,262),444,21,2)
local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('÷ .')end end end
h=t(h+6,312)if l==nil then a.btn(8,h,464,52,b('÷XLBJÇj2 G$5'),ae(function()return d.ask(c,f)end))end
f.sum=X(f.sum or 50,5,t(5,e.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local cW=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for U=0,2 do local k=cW*({1,5,20})[U+1]a.btn(8+U*156,428,152,50,'+'..k,function()f.sum=f.sum+k end)
a.btn(8+U*156,482,152,50,'-'..k,function()f.sum=t(5,f.sum-k)end)end
a.btn(8,540,464,64,b('ÀWŞÃyóK')..a.dollars(f.sum),function()if(f.n or 0)>0 then ae(function()return d.offer(c,f,f.sum)end)();return end
a.confirm(b('şÇÚç?'),a.dollars(f.sum)..b('HĞ§zÄ~@TÍAÍMÇMÔøõHıÈNÁGÅÍÁãJGÒÿÁ AÊøBÑÈÍ&åB.'),ae(function()return d.offer(c,f,f.sum)end),b('ş'))
end)a.wrap(b('Ğ©sÜ~yóKMèÍAV&w ÛCLGw eCWëõH÷ UÖ QZ+éTVCÁ XÇoUÏ.'),612,444,21,4)
a.bottom(a.go(a4))end
local ci={3,1,1,1,2}function d.key(c,u,x)return c..':'..u..':'..x end
function d.needs(u)return u==3 or u==4 or u==5 end
function d.title(u,x)return a.lower(b(af.FORMATS[u][2],af.FORMATS[u][3]))..', '..a.lower(af.branchName(x))end
function d.granted(c,u,x)local s=d.perm[d.key(c,u,x)];return s and s.t>A()and s or nil end
function d.chance(c,u,x,G,br)local w=o.Cities()[c]local r,k=w.class or 1,T.districts(w)local aV,bX=G==1 and k>1,G==k and k>1 or k==1
local aX=w.d or{}local cK=(aX.poor or 0)/t(1,aX.pop or 1)
local cB=(aX.seek or 0)/t(1,(aX.seek or 0)+(aX.work or 0))local aa={}local function W(v,bG,bt)v=_(v);if v~=0 then aa[#aa+1]={v,bG,bt}end;return v end
local n=62
n=n+W(-ci[x]*(u==3 and 6 or 11)*(aV and 1.7 or bX and 0.6 or 1)*(br and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
n=n+W(-(r-1)*(aV and 13 or bX and 2 or 6),aV and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',aV and'the centre of a rich town'or'the town is not poor')n=n+W(I(26,cK*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')n=n+W(I(24,cB*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local aA=a.Ward.info(c,G).wealth
if k>1 then n=n+W((5-aA)*2,aA>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',aA>5 and'a rich district'or'a poor district')end
if aV and r>=2 then n=n+W(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
n=n+W(I(8,y.getFame(c)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then n=n+W(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(aa,function(s,h)return math.abs(s[1])>math.abs(h[1])end)return X(n,2,97),aa
end
function d.fee(c)return 8+(o.Cities()[c].class or 1)*8 end
function d.filterCost(u)return _(af.FORMATS[u][4]*0.22)end
function d.file(c,u,x,G,br)local e,k=a.person,d.fee(c)if d.app then return false,b('úqqîCJPihõ.')end
local l=d.key(c,u,x)if(d.deny[l..':'..G]or 0)>A()then return false,b('Ğ—ÊIîC@TLH÷UBN× ')..(d.deny[l..':'..G]-A())..b(' .G*AÉ~J.')end
if e.cash<k then return false,b('ù ')..a.dollars(k)..'.'end
if not a.Week.spend(60)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
d.app={c=c,f=u,b=x,d=G,k=br and 1 or nil,t=A()+6+K(9)}a.log(b('Ğ‘'),b('ÀYÒËO&')..d.title(u,x)..'.')return true
end)end
function d.answer()local m=d.app
if not m then return end
d.app=nil
local l=d.key(m.c,m.f,m.b)local r,aa=d.chance(m.c,m.f,m.b,m.d,m.k)local n
if K(100)<=r then d.perm[l]={t=A()+180,d=m.d,k=m.k};n=b('ßæOCMU&')..d.title(m.f,m.b)..b('HşDÍMY.')
else
d.deny[l..':'..m.d]=A()+60
local z;for H,s in ipairs(aa)do if s[1]<0 then z=b(s[2],s[3]);break end end
n=b('ú: ')..d.title(m.f,m.b)..(z and b('HÀiX&')..z or'')..'.'end
a.log(b('Ğ‘'),n)return n
end
function d.sign(c,u,x,G)
local r=d.chance(c,u,x,G)return C.tx(function()d.perm[d.key(c,u,x)]={t=A()+180,d=G}local k=4+ab(t(0,70-r)/6)y.changeApproval(c,-k);g.susp=I(100,g.susp+12)a.err=b('ÀYÆUHĞ“ê ÑÈoV*&YuæOC-')..k..'%.'
return true
end)end
function d.settle(u,s)local w=o.Cities()[u.cid]local G=X(s and s.d or 1,1,T.districts(w))local cI=T.plan(u.cid)local n=R(u.cid*7+u.id,973,36)for H,bJ in ipairs({'free','field','wood','ruin','house'})do
for U=0,35 do
local D=(G-1)*36+(n+U-1)%36+1
if cI[D].t==bJ then T.own[u.cid]=T.own[u.cid]or{};T.own[u.cid][D]={k='firm',f=u.id};T.touch();return D end
end
end
end
function d.open(c,u,x)local s=d.granted(c,u,x)if not s then return false,b('ùîÒJæOC]Î.')end
local bv=s.k and d.filterCost(u)or 0
if a.person.cash<af.FORMATS[u][4]+80+bv then return false,b('ù ')..a.dollars(af.FORMATS[u][4]+80+bv)..'.'end
local J,i=af.openNew(c,u,80,nil,false,x)if not J then return false,i end
a.person.cash=a.person.cash-bv
d.perm[d.key(c,u,x)]=nil
d.settle(af.firms[#af.firms],s)return true
end
local function cv()local c,f=o.S(a.hero),d.pick
local w=c and o.Cities()[c]if not w or w.ghost or not f then a.screen='business';return end
local k=T.districts(w)f.d=X(f.d or k,1,k)
local aD=af.chosenBranch or 1
a.header(b('ßæOC[ËYDÏ'),d.title(f.f,aD))local m=d.app
if m then
a.wrap(b('ı+Æ^JPihV&')..d.title(m.f,m.b)..', '..o.title(o.Cities()[m.c])..b('HúÍ=~N× ')..t(1,m.t-A())..'.',90,444,28)
if m.c==c and y.mayorCid~=c then a.btn(8,230,464,62,b('ÀZpŞrÑF'),function()d.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,b('úåÇËO'),function()C.tx(function()d.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local s=d.granted(c,f.f,aD)if s then
a.wrap(b('ßæOCz&')..a.Ward.name(c,s.d or 1)..b(', ÿÁ  ')..s.t-A()..b('HşQE@FVáéÑ+ J=GèDtM =Eê îC@Á.')..(s.k and b(' ÀECÕdÑ„*Ü&ÿÁ ')..a.dollars(d.filterCost(f.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b('ú Â· ')..a.dollars(af.FORMATS[f.f][4]+80+(s.k and d.filterCost(f.f)or 0)),function()local J,V=d.open(c,f.f,aD)if J then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('Ğ“ '),448,20)local W=ab(464/k)for l=1,k do
a.btn(8+(l-1)*W,102,W-4,54,k==1 and b('Ğ£ ')or a.Ward.name(c,l),function()f.d=l end)if l==f.d then a.ink(14+(l-1)*W,148,W-16,5)end
end
a.btn(8,166,464,54,(f.k and'â— 'or'â—‹ ')..b('ÀİŞÑ„*dj')..a.dollars(d.filterCost(f.f)),function()f.k=not f.k end)
local r,aa=d.chance(c,f.f,aD,f.d,f.k)a.bar(236,b('Ğ¨'),r,100)local h=280
for l=1,I(5,#aa)do a.bold(16,h,(aa[l][1]>0 and'+'or'')..aa[l][1],60,19);a.text(80,h,b(aa[l][2],aa[l][3]),384,19);h=h+28 end
h=432
local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('÷ .')end end end
a.btn(8,h,464,62,b('ÀYÇËOCj1 G')..a.dollars(d.fee(c)),ae(function()return d.file(c,f.f,aD,f.d,f.k)end))if y.mayorCid==c then
a.btn(8,h+72,464,62,b('ÀYÆÇÓ+q'),function()
a.confirm(b('ÀYÆÇÓ+q?'),b('Ğ‘DFGÒê SGTtÑRÎÁKAHĞ£ÁKYuæOGAÑ ÍoÚïæ.'),function()d.sign(c,f.f,aD,f.d)end,b('À'))
end)else a.btn(8,h+72,464,62,b('ÀZpŞrÑF'),function()d.go({k='permit',f=f.f,b=aD,d=f.d})end)end
a.wrap(b('úÍìÁKN× YÕ-C=ÅHÀÙC@TBÒÖJIÉ~Jí*AÉõ @JGBÊIMËZÇUBN× BÊø.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function d.clerk()local U=a.Jobs and a.Jobs.current;return U and U.craftId==16 and U or nil end
function d.office()return y.mayorCid>0 and'mayor'or d.clerk()and'clerk'or nil end
function d.dirty()return d.st=='take'end
local function bQ(v)if y.mayorCid>0 then g.susp=X(g.susp+v,0,100)else d.dirt=X(d.dirt+v,0,100)end end
B.ext.dirt=function(H,v)bQ(v);return v>0 and b('ú Ñ  .')or nil end
B.ext.honor=function(H,v)d.honor=d.honor+v end
B.ext.pay=function(H,v)local U=d.clerk();if U then U.weeklyPay=_(U.weeklyPay*(1+v/100));return b('Ğ– +')..v..'%.'end end
B.add({g_permit={t={'úNsIÃyip'},x={'Ğ¥íÊ*AÁKqVõ =ÅõH÷àY^íìÁ rp+HĞ¢pKÁ~AS.'},
o={{{'ö '},{cash=45,dirt=14,honor=-3},{'Ğ‘BXÌIJHıwBÃpCfEZw.'}},{{'öÇq× pë'},{fame=3,honor=2,energy=-5},{'úíJDNïApKÑŠQãÓGE[zOø.'}},
{{'ÀDIÁGTR'},{honor=1,stress=2},{'Ğ‘BÖBN× =ÅõHĞ¢pKt+RweAMLAÉ+q@Å.'}}}},g_land={t={'ıJX^T'},x={'ØDFÿtËKSÇó DÁHùBTC^ÑåEPKYU~åäHö CK$90.'},
o={{{'ÀİŞåç'},{cash=90,dirt=24,fame=-3,honor=-4},{'öÊU~TA×ÔH÷ëitrV~òIDS.'}},{{'ö=DAÅE[uJO'},{fame=6,honor=3,stress=6},{'ÀiôGÎCWH÷ó İLïF.'}}}},
g_nephew={t={'À'},x={'ùLOtËKÚI[J@qwOTHÀwOtÍDVIAÛCOàEfÜhV.'},o={{{'ö'},{dirt=6,pay=4,stress=3},{'úãDKÃHĞçDñÓGZpSGæJX.'}},
{{'Ğ£DFŞzÄ~Ñoe'},{honor=2,fame=2,stress=5},{'Àus*Bñ ØæHÀwOtDÕ RsGÒrhOw.'}}}},g_folder={t={'Ğ§î~DW'},x={'ödÆLAæAAXôqÙsBETVqÆ&Ñ„Ó*GGPHöBÑ„Ó*^åCzGËÃ=Á DKûMñfNÁğ'},
o={{{'ú=DAÆtËçFÉ'},function(e,m)d.honor=d.honor+4;local r=m.c or o.S(a.hero);if r and y.mayorCid~=r and d.takes(r)and K(2)==1 then d.ousted(r);return b('À@ÕôBOqAÖÕôÑJHö êCUÖ~ÑH')..B.fx(e,{fame=10,stress=10},m)end;return B.fx(e,{fame=6,stress=10},m)end,{'÷Ùs òIKÃÉ+ TVHĞ¢Ó æÁT.'}},
{{'ÀËŞWõ'},{cash=70,dirt=20,honor=-4},{'ÀFR~Ñ„Ó*AÆJ*A@VçHÀNtJÖ.'}},{{'ÀWŞ[z'},{stress=7},{'÷æAdëtAfXÔ.'}}}},
g_black={t={'ÀÆE× MÆ'},x={'ûĞœRÁ Xw EhqTH$80éEqÉÎGXCXõKİLÄüHÀPX^ñ× dûğ'},
o={{{'ÀWŞeAÃ'},{cash=-80,stress=6},{'Ğ§N× eIÃCLBJÆTHÀpÄCõ.'}},{{'ù '},{dirt=15,stress=10},{'ÀÆEEÖHĞ¢Ó àEMñSõ.'}},
{{'ÀZOïAóÕIèD'},function(e,m)if e.cash<120 then a.err=b('ù $120.');return false end;bQ(-60);d.honor=0;return B.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{'ör@ÉLAòsRwAAËD*H÷ÇDLEà.'}}}},
g_pie={t={'ÀF [MyO'},x={'ıå-Èİ* F roÆy&ûödòÖGÈfüHØÆqMÆLBïÔø.'},
o={{{'ßÅŞr@Å+'},{mood=12,stress=-8,fame=4},{'ÀF rTDHúÅRòÖCBY oWL.'}},{{'öNÕ&MÎAoæÿe'},{honor=3,fame=2,mood=-4},{'Ğ£ÔøBuÅGM+ ohLBÿÁ Û.'}}}},
})local aT={'g_permit','g_land','g_nephew','g_folder'}function d.ousted(c)d.fell[c]=d.epoch(c)+1
a.log(b('÷'),b('ĞœÑBôBÚä&')..o.title(o.Cities()[c])..b('HùZ~Ñ&')..ad.mayor(o.Cities()[c])..'.')
end
local bP={{'honest',{'Ğ§'},{'ùApZGAyóZHßéAÊøBìñAzUDGÑqJDÁKYuæOGDÜCsdohõá.'}},
{'mid',{'ıtMSá'},{'÷ÓAfËSGÒæVCT~J Ez.'}},{'take',{'Ğ‘'},{'ıõ =Åõ =KeGÒJDÁKitæGBAÛ=OHĞœÑ Í@ÚIAèDUCÎO.'}},
}function d.income(c)local r,U=o.Cities()[c].class or 1,d.clerk();return y.mayorCid==c and 20+r*15 or 4+r*3+(U and U.tier or 1)*4 end
local function cw()local q=d.office()if not q then a.screen='deals';return end
local c=q=='mayor'and y.mayorCid or d.clerk().cid
a.header(b('ıRdîS'),q=='mayor'and b(' Ñ')or d.clerk().posTitle)local h=78
for H,n in ipairs(bP)do
a.card(8,h,464,124,function()C.tx(function()d.st=n[1];return true end)end)if d.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(d.st==n[1]and'â— 'or'â—‹ ')..N(n[2])..(n[1]=='take'and' Â· +'..a.dollars(d.income(c))..b('/')or''),430,21)a.wrap(N(n[3]),h+42,432,23,3)h=h+134
end
local G=q=='mayor'and g.susp or d.dirt
a.bar(h+6,b('÷'),G,100)a.wrap((d.st=='honest'and q=='clerk'and b('şEìA=Å&')..t(1,12-d.honor)..'. 'or'')
..b('ÀpéDJ=&')..d.lawWord(c)..b('HĞ§w íDFGw DæCXYKs.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function cY(e,Z)local function cb(n)if Z and not Z.stopReason then Z.stopReason=n end end
for l=#d.trail,1,-1 do
local x=d.trail[l]x.w=x.w-1
if K(1000)<=x.r*10/12 then
table.remove(d.trail,l)if x.h then d.sack[x.c]=(d.sack[x.c]or 0)+1;a.Street.get().cop[x.c]=nil;a.log(b('÷'),b('ùLOñMÔøAôBÚä&')..o.title(o.Cities()[x.c])..'.')
elseif y.mayorCid~=x.c then d.ousted(x.c)end
a.EduLaw.openCase(x.c,b('ş '),x.s,20,7)cb(x.h and b('öÚñÌ&XLOñMÔøAÔGhrÁK.')or b('öÚñÌ&ÑBÔGhrÁK.'))
elseif x.w<=0 then table.remove(d.trail,l)end
end
local bs=a.Street.get().cop
for r,i in pairs(bs)do
local b3=d.chiefEra(r)if i==true then bs[r]=b3 elseif i~=b3 then bs[r]=nil;a.log(b('Àø'),o.title(o.Cities()[r])..b('&UÖ~XLOtMÔøG')..d.chief(r)..b('Hú DÜ yóë ífXV.'))end
end
for r,z in pairs(d.roof)do if z.t<=A()or z.e~=d.epoch(r)then d.roof[r]=nil end end
for l,s in pairs(d.perm)do if s.t<=A()then d.perm[l]=nil end end
for l,G in pairs(d.deny)do if G<=A()then d.deny[l]=nil end end
local q=d.office()if not q then d.dirt=t(0,d.dirt-1);d.honor=0;return end
local c=q=='mayor'and y.mayorCid or d.clerk().cid
local cS=0.5+d.law(c)/10
if d.st=='take'then
local k=d.income(c)e.cash=e.cash+k;if Z then Z.earned=(Z.earned or 0)+k end
d.honor=0
if q=='mayor'then g.susp,g.took=I(100,g.susp+3),g.took+k else d.dirt=I(100,d.dirt+3)end
elseif d.st=='honest'then
d.honor=d.honor+1
if q=='mayor'then g.susp=t(0,g.susp-1);if d.honor%2==0 then y.changeApproval(c,1)end
else
d.dirt=t(0,d.dirt-2)if d.honor>=12 then
d.honor=0;local U=d.clerk();U.weeklyPay=_(U.weeklyPay*1.06);y.addFame(c,4)
a.log(b('÷'),b('Ğ—BzÕõãîqì*ALZ&')..a.dollars(U.weeklyPay)..b('é=Åõ.'))end
end
else d.dirt=t(0,d.dirt-1)end
if q=='clerk'and d.dirt>8 and K(1000)<=d.dirt*2.2*cS then
a.EduLaw.openCase(c,b('ö'),60+d.dirt*2,30,7)a.Jobs.quit();d.dirt=0
cb(b('ÀFóñXBsRÚ:RdWeGXXeã.'))return
end
if A()>=d.next and o.S(a.hero)==c then
local G=q=='mayor'and g.susp or d.dirt
local l=G>=22 and K(2)==1 and'g_black'or d.st=='honest'and K(4)==1 and'g_pie'or aT[K(#aT)]if l~=d.last and B.push(l,{c=c})then d.last=l;d.next=A()+18+K(16)end
end
end
local function aW(e,Z)if d.app and A()>=d.app.t then local n=d.answer();if Z and n and not Z.stopReason then Z.stopReason=n end end
end
local bO={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}C.reg('power',{reset=function()al();d.last=nil end,week_end=cY,day_step=aW,extra=function()local s={};for H,l in ipairs(bO)do s[l]=d[l]end;return s end,
setExtra=function(s)al();for H,l in ipairs(bO)do if s[l]~=nil then d[l]=s[l]end end end,deal_cards=function(au)if d.app then au[#au+1]={b('ßæO&@Í=~N× ')..t(1,d.app.t-A()),function()d.pick={f=d.app.f,d=d.app.d};a.screen='permit'end}end
local q=d.office()if q then local n;for H,i in ipairs(bP)do if i[1]==d.st then n=N(i[2])end end;au[#au+1]={b('÷: ')..a.lower(n),a.go('stance')}end
local bC=a.EduLaw.legalCase
if bC and o.S(a.hero)==bC.cid and y.mayorCid~=bC.cid then au[#au+1]={b('Ğ—ÓÚIÅEN× ÑJ'),function()d.go({k='case'})end}end
end,screens={bribe=cs,permit=cv,stance=cw},})
end
