return function()
local c=L17
do
local a=c.V
local Q,H,w,A,I,eS=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,L,bF,dq,aB,u=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local X,bt,b6,s=L.G,L.finish,L.act,u.dice
local n,ai,b1,ay,b0=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local Y,e={},{}a.Army,a.Maim=Y,e
local al={arm={{'ø '},{'÷ZBAVáIUCÆ2GĞ¢Áà OXBAÅIsåFKíN*Hs.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›VáIAÄ]ÙØDIUGĞ¨PØCSF*HÕ^ Ïó'},{{3,2},{2,1}}},eye={{'øNÜàs'},{'õÓzÇCUCÆ2Gõ~MStq DHRCØÔ.'},{{6,2}}},
blind={{'÷'},{'õÓzÇCUCÆ4GĞ XBçEFCöqViÇfYFOFSÑ„uFTFOÊG÷j^ BÅIS.'},{{6,4}}},
}e.KIND=al
for h,G in pairs(al)do a.Story.TRAITS[h]={G[1],G[2]}end
function e.has(j,h)local D=j and j.traits;return D and D[h]or nil end
function e.any(j)for h in pairs(al)do if e.has(j,h)then return true end end return false end
function e.give(...)return(c.F[7008]or c.cold(7008,function()return Y,al,b,e,ay,u,F,a,n,I,w,A end))(...)end
local ef={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function e.unfit(j,a_,br,cU)local b7,cT,dH,dy=e.has(j,'arm'),e.has(j,'leg'),e.has(j,'eye'),e.has(j,'blind')if dy and not(ef[a_]or br==25 or br==13 or br==16 or br==15)then return b('ïÎÜàs')end
if dH and(br==19 or a_==60)then return b(' ~&Üà^ BÅIÉö')end
if b7 and(a_==14 or a_==15 or a_==72 or a_==50)then return b('ïÎ yCÅğ')end
if b7==1 and((cU or 1)>=2 or br==19 or a_==60)then return b('Õ*HÕB ÑRCOM[')end
if cT==1 and(cU or 1)>=2 then return b('Õ*HÕBÌIUIÆ]RCäDÇ')end
if(b7 or cT)and(cU or 1)>=3 then return b('Ù^ÒS')end
if(b7 or cT or dH or dy)and a_ and a_>=116 and a_<=118 then return b(' DHRCLÔ')end
end
function e.noWheel(j)return e.has(j,'blind')and b('ÛRCMCeGĞ•DIZNFKÔAAÅ.')or e.has(j,'arm')==1 and b('ú]hÅhÅIÉLQGøU*HÕ.')or nil end
function e.step(j)return(e.has(j,'leg')==2 and 1.3 or e.has(j,'leg')and 2 or 1)*(e.has(j,'blind')and 1.4 or 1)end
function e.price()return w(12,A((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or 1])or 20)*1.6))end
function e.aid(...)return(c.F[7009]or c.cold(7009,function()return c,al,b,e,a,H end))(...)end
function e.sight(...)return(c.F[7010]or c.cold(7010,function()return c,b,e,ay,a,s,H end))(...)end
function e.rows(j,E)for K,h in ipairs({'arm','leg'})do if e.has(j,h)==1 then
a.btn(8,E,464,52,(h=='arm'and b('ÀHÕ ÅAÂ· ')or b('ÀHÕRÚAÂ· '))..(j.vet and b('NL×ÍÌQ]')or a.dollars(e.price())),function()e.aid(h)end);E=E+58
end end
if e.has(j,'blind')and j.cat and a.year>=1950 then a.btn(8,E,464,52,b('úLùëàsã ')..a.dollars(e.price()*2),e.sight);E=E+58 end
return E
end
u.later('maimed:big:must pension_first',117,function()return u end)
local function av(j)if not j.alive then return end
if j.pension then j.cash=j.cash+j.pension;if not j.pen1 then j.pen1=1;u.push('pension_first')end end
if a.noEvents then return end
if ai.age(j)>=60 and not j.traits.blind and a.Body.lot(0.045)then
j.cat=1;e.give(j,'blind',b('ĞœèÔSÜ~ B~^FT DHCLJFA~= ÔHrd.'))
end
Y.week(j)end
local el,ei,eQ,eR,bE,a5=64,44,16,96,7,8
X.soldier={name={'À '},at={440,480}}dq.add('soldier',X.soldier.name,{'ıAEOÌhOA=ñGĞ›CÄqÉ ~]Ë.'},
{'Ğ—B~P@SNCëÓ+ööİNËGĞ¨zVhKTs]FËBNÍÖtÁP Ñ^ ~FÅ^ XUFËBÁW=GõPeCAÉáöF=@áÁGĞ›ÁBKDIÅGøMCÆtÁ:PÙAKNMÜOQFòÄDSFAuë~ jYMGøMCÆOUÚE^Fy*LQGÀHYË Ô ~o ~.'},
{'Ğ¢AOÎ:PdP][WrGĞ¢Áà OÆæN áQ[ëö G÷ÒtXhQíuN[.'})local function bM(x,E)return x+(E-1)*bE end
local function dY(v,x,E)for h,ae in ipairs(v.ne)do if ae[1]==x and E==1 and ae[2]==1 then return h end end end
local function dW(v,x,E)for h,p in ipairs(v.fr)do if p[1]==x and p[2]==E then return h end end end
function X.soldier.aim(...)return(c.F[7011]or c.cold(7011,function()return bE,a5,I,s,bM,w,H end))(...)end
function X.soldier.new(v,bf)
v.lv,v.m,v.ne,v.fr,v.gr,v.t,v.hit,v.sv,v.low=bf,{},{},{},2,17-bf,0,0,nil
for E=1,a5 do for x=1,bE do v.m[bM(x,E)]=E>1 and E<a5 and(s(100)<=24 and 1 or s(100)<=13 and 2 or 0)or 0 end end
v.x,v.y=4,a5
local a2={1,2,3,4,5,6,7}for K=1,bf+1 do local h=s(#a2);v.ne[#v.ne+1]={table.remove(a2,h),1,0}end
for h=1,3 do v.fr[h]={({2,3,6})[h],a5,1}end
X.soldier.aim(v)end
local function gp(v,aU)v.hit=v.hit+1
v.msg=aU
if v.hit>=3 then bt(0,b('ıJCÄrMCçEEA-wÅAKèT.'));return true end
end
local eu={{'úæEGĞ¢LNIæ]FØÈæó'},{'Ğ£êZEÍéGĞ¤BoBKVoë.'}}local function d8(...)return(c.F[7012]or c.cold(7012,function()return X,eu,b,bE,a5,aB,F,I,s,bt,bM,dW,H,dY,gp end))(...)end
function X.soldier.tap(...)return(c.F[7013]or c.cold(7013,function()return b,aB,a,eS,s,bM,dW,w,dY,d8 end))(...)end
local function fs(x,E,cH,e6)if e6 then a.ink(x-13,E+8,26,4);a.box(x-18,E+4,9,8);a.line(x-4,E-8,x+4,E-8);a.line(x,E-12,x,E-4);return end
local j={x-12,E-2,x-10,E-10,x-4,E-15,x+4,E-15,x+10,E-10,x+12,E-2,x-12,E-2}a.cut(x-12,E-15,24,32)if cH then a.ink(x-10,E-10,21,8);a.ink(x-5,E-14,11,4);a.ink(x-9,E+7,19,9)else a.box(x-9,E+7,19,9)end
a.g:polyline(j);a.box(x-6,E-2,13,9)end
function X.soldier.draw(...)return(c.F[7014]or c.cold(7014,function()return ei,el,X,b,bE,a5,a,eQ,eR,b6,bt,Q,fs,bM,A,d8 end))(...)end
local cs={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}X.command={name={'ş '},at={440,64}}dq.add('command',X.command.name,{'ÀHÈÑ„H XÍP ~^èÃCZAX~oÔIÏEİuù ÃÚE.'},
{'õORñFÄP&GÛLMCDéqXêÊCzîfA@UGĞ§pEÆÑ„àCÑwQJuFPOBÃEpBØäFKíN O+ğGĞ +íKTNqZFACOÜXVMŞêFDSGúeÇ[ ÏfYqe@ö@ÊFÌqí~oFé ÿÁ ~o.'},
{'øö*zî pKö[G÷O&Êö[WZqt]EêGĞ¢ABLÁë~^ŞDCÑwäåqK+FAB=s OHGĞ—BTÍQJu^Ò[BSV.'})
function X.command.plan(v)local aG,cl
for h,l in ipairs(v.s)do l.hit=nil;local i=l.e-l.u-(l.p>0 and-1 or 0)-cs[l.t][2]*0.5+s(3);if l.e>=2 and(not cl or i>cl)then aG,cl=h,i end end
if aG and(cl>=1 or s(3)>1)then v.s[aG].hit=1 end
if v.lv==3 and s(2)==1 then local h=s(5);if v.s[h].e>=3 then v.s[h].hit=1 end end
end
function X.command.new(v,bf)v.lv,v.s,v.r,v.o,v.d,v.gun,v.lost,v.sel,v.log=bf,{},4,3,1,3,0,3,{}for h=1,5 do v.s[h]={u=2,e=2+(s(3)==1 and 1 or 0)-(s(4)==1 and 1 or 0),p=0,t=s(5)}end
for K=1,bf do local l=v.s[s(5)];l.e=l.e+1 end
v.er=1+bf
X.command.plan(v)
end
local eC={add=function(v,l)if v.r<1 then return b('Ğ ÕL*D.')end;if l.u>=6 then return b('Ğ‘çCÌIÉKÃM[.')end;v.r=v.r-1;l.u=l.u+1 end,back=function(v,l)if l.u<1 then return b('Ğ—ÌI&ÚEN.')end;v.r=v.r+1;l.u=l.u-1;l.atk=nil end,
see=function(v,l)if l.see then return b('Ğ—ÌICXS.')end;l.see=1 end,gun=function(v,l)if v.gun<1 then return b('÷=İuZp.')end;v.gun=v.gun-1;l.e=w(0,l.e-1);l.fire=1;l.see=1 end,dig=function(v,l)if l.dig then return b('Ğ—ÌICéJp.')end;if l.u<1 then return b('Ğ—ÌI&ÚEN.')end;l.dig=1;l.atk=nil end,
atk=function(v,l)if l.atk then return b('ÀzîŞCX×.')end;if l.u<1 then return b('Ğ—ÌI&ÚEN.')end;l.atk=1 end,}function X.command.order(v,f)if v.o<1 then a.err=b('øBÏ~*zîVÍçCN:@CØTR.');return end
local bp=eC[f](v,v.s[v.sel]);if bp then a.err=bp;return end
v.o=v.o-1
end
function X.command.night(...)return(c.F[7015]or c.cold(7015,function()return X,b,cs,aB,s,bt,w,H,A end))(...)end
local eK,ey,ex,eJ=91,12,250,26
local function fv(...)return(c.F[7016]or c.cold(7016,function()return bF end))(...)end
local function fw(D,x,E)local ac=pcall(fv,D,x,E);if not ac and D==5 then for h=0,1 do local k=x-24+h*28;bF.shape({k,E+10,k,E-4,k+10,E-12,k+20,E-4,k+20,E+10},3);bF.solid(k+7,E+2,6,8)end end end
local function fl(x,E,l,cH)a.cut(x-20,E-13,40,26);a.box(x-20,E-13,40,26);a.box(x-19,E-12,38,24)if cH then a.ink(x-17,E-10,10,20)else a.line(x-18,E-11,x-8,E+11);a.line(x-8,E-11,x-18,E+11);a.line(x-7,E-11,x-7,E+11)end
a.bold(x-6,E-11,l,24,18,true)
end
function X.command.draw(...)return(c.F[7017]or c.cold(7017,function()return X,b,cs,ex,ey,bF,eJ,eK,F,a,b6,I,Q,fl,fw end))(...)end
local bG={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function Y.war()local d=n.S(a.hero);for K,ad in ipairs(a.Events.list)do if ad.k=='war'and(ad.co==nil or ad.co==n.C(a.hero)or ad.cid==d)then return ad end end end
function Y.inArmy()local P=a.Jobs.current;return P and P.roleId>=116 and P.roleId<=120 and P.roleId or nil end
function Y.locked()return Y.f~=nil end
local eD={{{'ÀLÊR+SfQİQGşÈîJÓIàÎPUÎ tÌ^.'},{'ş XDJFQEiÃ@ÚJGĞœÅNCKèqY~.'},{'õ CV TG÷Åö XòKÊÅFÆháJpIÇÆ=U.'}},
{{'ıæINöR+SöG÷KAÔWØhöq~Ç XS].'},{'øöWÒhDeÎ*SGĞœS~ =^FVBó'},{'ÀzBKGş^-wpò]ğFA[ HB yêN.'}},
{{'Ğ“ViÇFÑwK+C=DUGõ*HhOÒæCViZ.'},{'õÌ=FA=RhtÁhKÁ e]GúCDeÎWö.'},{'ş-wKZëÅDñCGúPÁ OCzTs.'}},
}function Y.start(...)return(c.F[7018]or c.cold(7018,function()return Y,b,e,a,n,s end))(...)end
local function fF(...)return(c.F[7019]or c.cold(7019,function()return Y,a,w end))(...)end
function Y.fighting()local v=L.cur;return v and not v.stars and v.gig and v.gig.id=='front'end
function Y.battle(...)return(c.F[7020]or c.cold(7020,function()return Y,c,L,ai,a,I,fF end))(...)end
local function e4(j,aU)j.alive=false;j.health=0;j.deathCause='violence';j.deathNote=aU;Y.f=nil;b0.checkDeathBio()end
local dk={{'+JIûĞ—BOHDü'},{'+JIBdUCVzÿ'},{'iUFÁhAÆà'}}b1.NAMES.front={'ø Ñ„'}function b1.ENDS.front(...)return(c.F[7021]or c.cold(7021,function()return Y,ai,b,e,bG,F,a,I,s,e4,w end))(...)end
function Y.home(...)return(c.F[7022]or c.cold(7022,function()return Y,c,ai,al,b,e,dk,ay,bG,u,F,a,n,w end))(...)end
function Y.promote(q)local P=a.Jobs.current;local m=a.Jobs.role(q);if not P or not m then return end
local bY=a.Jobs.role(P.roleId);local h=m[6]/bY[6]P.roleId,P.posTitle,P.tier,P.load=q,b(m[4],m[5]),m[3],m[8];P.basePay=A((P.basePay or P.weeklyPay)*h);P.weeklyPay=A(P.weeklyPay*h)
a.person.job,a.person.jobTitle=q,P.posTitle..' Â· '..(P.employer or'')end
function Y.desert(...)return(c.F[7023]or c.cold(7023,function()return Y,c,b0,b,aB,ay,a,n end))(...)end
local function fa(...)return(c.F[7024]or c.cold(7024,function()return Y,ai,b,dk,eD,bF,bG,F,a,n,H end))(...)end
u.later('army_call:big',118,function()return Y,b,u,a,n end)
function Y.week(j)local ad=Y.war()if ad and Y.inArmy()and not Y.f and not ad.served and not u.q[1]and n.S(a.hero)then ad.served=1;u.push('army_call',{})end
end
L.ROLE[116],L.ROLE[117],L.ROLE[118],L.ROLE[119],L.ROLE[120]='seek','seek','truth','truth','truth'
L.CALL.soldier,L.CALL.command={'Ğ NBNSfKO.'},{'şBOæUFTOêAáå.'}L.THANKS.soldier,L.THANKS.command={'ú]K&RÁPdôLÕÒAeêGÀoÁÒWjö Ñ„Ë.'},{'÷YQ XJPjôÃIÆåF TDhKè.'}
b1.GAME.soldier,b1.GAME.command={''},{'^×V&'}c.reg('army',{reset=function()Y.f=nil end,week_end=av,extra=function()return{f=Y.f}end,setExtra=function(x)Y.f=x.f end,screens={front=fa},})
end
do
local a=c.V
local b,u,bB=a.L,a.Scene,a.Days
local s,aL,cP=u.dice,bB.try,u.fx
local function F(J)return b(J[1],J[2])end
local function fz(aD,cb,fq,bp,eW)return function(j,k)if s(100)<=aD then return F(fq)..' '..cP(j,cb,k)end;return F(eW)..' '..cP(j,bp,k)end end
u.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,u,a,s,cP,fz,aL end)for K,h in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bB.STREET[#bB.STREET+1]=h end
local bn=bB.TRADE
bn[16],bn[23],bn[24],bn[25],bn[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bn[14]={'d_case','q_defend'}function bB.fits(h)local G,z=u.mark(h),a.heat(a.hero)return not(G.cold and z>-1 or G.hot and z<22 or G.when and a.year<G.when or h=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local cw=a.Runs.EV
local function au(ag,g)if cw[ag]then cw[ag][#cw[ag]+1]=g end end
for K,ag in ipairs({'lorry','bus','call'})do
au(ag,{{'õL+AeÎCOGúAöFyRFCòL.'},{{'Ğ–ÈR'},{t=20,m=3,z=-6},{'Ğ£áZAt ô&TF=U]Ej ó'}},{{'úÑŠÈEKö'},{t=4,l=-6,z=4},{'ÀYCîJÓIÚe^GĞ§FjİzïÙ.'}}})
au(ag,{{'øBLÁDCÏÙHÿÒ×ùNGıUCDMqXM.'},{{'À'},{t=12,m=10},{'úruZ[qäDZPd*LÄ.'}},{{'ÀHÈKèË'},{t=1,z=2},{'ÛròÒ.'}}})
au(ag,{{'øByoC=F-KRÁÒiQRÚGøÚAÔ.'},{{'úD×VM[qK'},{t=18,m=10},{'úYZAöë[GøÚAîòd.'}},{{'ÀÓJÖAQ'},{m=-4},{'øÚAXNZAÃ^GÛRCJFw]AŞö.'}}})
au(ag,{{'Ğ“AÔôLÕ@e DHtGÀÓ+&há×VZ[qXMëÊR^L.'},{{'ÀHDÖ'},{t=8,m=4},{'ÀHÙGÀÓ+&hğï.'}},{{'ÀzQ[İİOö'},{t=2,l=-4},{'Ğ pIijGĞ“IÉDZRAL.'}}})
end
local V=a.Way.EV
local function bl(ag,g)V[ag][#V[ag]+1]=g end
bl('foot',{{'ÀÓ+AK DM@ñGÀHDEñI OFÕ@^.'},{{'õ'},{m=10,st=-8},{'÷ÒhDeÎÒCCKFß=DHUCÅó'}},{{'À'},{m=6,t=5},{'øwÉXåGõÙØDI&ÏEÉDM.'}}})
bl('foot',{{'şÓAy+örÍLÁhAÔPj æ.'},{{'÷ÃIR'},{t=40,s=35,m=8},{'şdFJFÚùqVáABA~.'}},{{'À^IÓM'},{t=90,e=-14,c=4,m=5},{'ÀHABêGìQZAA=ZAÖÓ.'}}})
bl('foot',{{'ĞœJADHÇ sÅqö*Q Bä~f~ïÒï.'},{{'Ğ dîÈï'},{m=10,st=-10},{'Ğ›ÏCDJEjGĞ¢ÆÁRCJCÅ.'}},{{'À '},{t=10,h=-1},{'ĞœéåC]FQEÆAd.'}}})
bl('foot',{{'øBDYCyÑŠUfûúDe]FJCoLÌ]ü.'},{{'ÀAáe]'},{t=20,m=5},{'Ğ‘EoLÌ]fÕFOBA-w×ùöÿCVù.'}},{{'ıpÈûUü'},{m=8},{'÷+öÿ*Ô& á×VZ[qKOZ .'}}})
bl('wheels',{{'øBáPDNZpICSÏGøA~ÆÉDNW ÔOGĞ£RŞCyÿháÁ.'},{{'À'},{t=15,m=8},{'Ğ‘HZAuNGúÆJB ËFAyBKÕAáQ.'}},{{'Ğ˜ÈH'},{t=35,k=-1},{'Ğ‘HÍGĞ ^WÒÙhûHBNü.'}}})
bl('wheels',{{'ıLUT íEÆeGõd éÅZAOğ.'},{{'şÖÏEKt]'},{c=-3,s=30,m=10,t=25},{'÷ËÍO]rÌZAÆLJGĞ¢LIÑwOUó'}},{{'Ğœ+UßÈ=Ø'},{t=15},{'øBÄÕC ËVC=pIØCNhANGõLïÙ.'}}})
bl('wheels',{{'Ğ£@eADM*GÀHDEFÁàFARÁ*N.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀHqspíû~o ËéWôSVTüGÛrDZAÃ].'}},{{'À~HÖH'},{m=10,t=5},{'ş-w+öÿhKÃÜiÏ.'}}})
c.reg('chance',{})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,u=a.L,a.Scene
local n,ai,s=a.World,a.Hero,u.dice
local function t()return a.elapsed or 0 end
local N={last={}}a.Care=N
local dm={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function F(J)return b(J[1],J[2])end
local function c7(j,h)return A(h==1 and j.health or h==2 and j.energy or h==3 and j.satiety or j.stress or 0)end
local function bp(j,h)local J=c7(j,h);if h==4 then return J>=70 end;return J<=({35,18,25})[h]end
local function b6(...)return(c.F[7025]or c.cold(7025,function()return c,ai,b,a,I end))(...)end
local function fp(bd,l,gb)return{bd,function()a.open(l,gb or 1)end}end
local function f_(bd)return{bd,function()c.tx(function()a.Week.restDay()end)end}end
local function d2(...)return(c.F[7026]or c.cold(7026,function()return c,N,b,a,n,b6,I,fp,w,t,f_ end))(...)end
local function aU(...)return(c.F[7027]or c.cold(7027,function()return b,a end))(...)end
local function ap(...)return(c.F[7028]or c.cold(7028,function()return b,dm,F,a,I,Q,d2,c7,aU end))(...)end
local function ce()a.screen='care';a.filter=4;ap()end
local function ak(h)return{{'ÀîÈCKy'},function()a.Scene.after=function()a.open('care',h)end;return b('Û@áòÙDéqÄpJFwKÚN.')end}end
local function fi(h)return function(j)if s(3)>1 then return b('÷jEÉäFßACÉDJ.')end
if h==4 then j.mood=I((j.mood or 60)-8,0,100);j.stress=H(100,j.stress+6);return b('õHPRzòÆJËGõJíäYJFÓ+AN.')end
if h==1 then j.health=w(8,j.health-4);return b('şPL DJEGú&P+Á sp.')end
j.health=w(8,j.health-3);return b('õÜàsrtSEEÆÃ&ùGÀÓSFXDZ.')end end
u.later('care_4 care_3 care_2 care_1',120,function()return u,ak,fi end)local function cI(j,af)if not j.alive or a.noEvents or a.Army and a.Army.f or not n.S(a.hero)or a.EduLaw.prisonDays>0 or u.q[1]or a.Way and a.Way.cur then return end
local D=n.city(a.hero);if not D or D.ghost then return end
for K,h in ipairs({1,4,3,2})do
if bp(j,h)and t()-(N.last[h]or-99)>=12 and t()-(N.any or-99)>=4 then
N.last[h],N.any=t(),t();u.push('care_'..h,{})if af and not af.stopReason then af.stopReason=F(dm[h])..': '..c7(j,h)..'.'end
return
end
end
end
N.remedies=d2
c.reg('care',{reset=function()N.last,N.any,N.guest,N.cup,N.walk={},nil,nil,nil,nil end,day_step=cI,extra=function()return{l=N.last,a=N.any,g=N.guest}end,setExtra=function(x)N.last,N.any,N.guest=x.l or{},x.a,x.g end,screens={care=ap,nerves=ce}})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,aE,u,ah,R,aW,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local function s(i)return u.dice(i)end
local U={}a.Purse=U
local r
local function aQ()return{g={},t=0}end
r=aQ()U.short=a.money
local cx={care={{{'õ'},0.42,2.2},{{'Ğœ+ÁDåF×Må'},0.30,0.9},{{'Ğ›TDBAo'},0.16},{{'Ğ tuFXUF+'},0.12}},
edu={{{'Ğ£'},0.62,1.3},{{'÷eFiT'},0.12,0.6},{{'ş&FXUFtu'},0.26}},safe={{{'Àù'},0.48,1.1},{{'À'},0.26,1},{{'ĞœoFÑ„iFOù'},0.26}},
clean={{{'÷ÌzFoUL'},0.28,1.1},{{'ıi&ğFiÿğ'},0.34,0.65},{{'Ğ¢ÅF=ÓFÅVğ'},0.38}},road={{{'ıeÎCO'},0.46,0.9},{{'Ğ©UFdÑ„JFQğ'},0.54}},
social={{{'ÀYöry'},0.72,0.25},{{'÷SğFÓMQS'},0.16,0.8},{{'Ğ•BAYIzöj'},0.12}},}U.STAFF=cx
local function a3(W)for K,bO in ipairs(aW.LINES)do if bO[1]==W then return bO end end end
function U.staff(d,W,h)local g,a1=cx[W][h],aW.cost(d,a3(W))local Z=a1*g[2]if not g[3]then return nil,nil,A(Z)end
local cg=w(1,A(ah.flow(d).wage*g[3]))return Z>0 and w(1,A(Z/cg))or 0,cg,A(Z)end
function U.doctors(d)
local D=n.Cities()[d]if(D.d and D.d.doctors or 0)<=0 then return 0 end
return(U.staff(d,'care',1))end
U.sum=0
local function c0(...)return(c.F[7029]or c.cold(7029,function()return b,U,a,I,Q,w,H end))(...)end
function U.noise(gj,i)return I(6+A(120*(i/w(1,gj))^0.7),7,100)end
function U.steal(...)return(c.F[7030]or c.cold(7030,function()return c,b,aW,U,ah,a,Q,w,H end))(...)end
function U.term(d,gf)return a.Code.term(d,gf)end
function U.owed()return r.back and r.back[2]or 0 end
function U.clear()r.back=nil end
function U.owe(d,i)if i>0 then r.back={d,i}end end
function U.seize()local M,j=r.back,a.person
if not M then return 0 end
r.back=nil
local i=H(w(0,j.cash),M[2])if i<1 then return 0 end
j.cash=j.cash-i
if n.Cities()[M[1]]then local K,gh=ah.ensureCityGov(M[1]);ah.treasury[M[1]]=gh+i end
a.log(b('÷'),b('Ğ£OU]CñïA îïf')..a.dollars(i)..'.')return i
end
local cy={{{'ø]hKÕF*dK'},66,{'ÀdKëôSVíŞjGĞ£*zÁ[ XODM.'}},
{{'Ğ›~íuO×DV'},84,{'øÁ]FßØÔ ÃöôDIÏFwAd.'}},{{'úÑ„ùJÎPM'},78,{'Ğ‘ÌQßA iÃHGĞ•Ad ÿÁRAôÁRCKÊö.'}},
}U.WAY=cy
function U.fare(h,d)if h==1 then return(ah.flow(d).wage)*6 elseif h==2 then return w(50,Q(a.person.cash/6))end
return 0
end
function U.chance(h)return I(A((a.Odds.sneak(cy[h][2]))-aW.susp*(h==3 and 0.75 or h==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7031]or c.cold(7031,function()return n end))(...)end
local function fC(bX)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(bX);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aE.onArrive(bX);if a.Store.swapActiveTown then a.Store.swapActiveTown(bX)end
end
function U.flee(...)return(c.F[7032]or c.cold(7032,function()return c,b,_,aW,U,ah,r,a,n,s,Q,H,fC,t end))(...)end
u.later('p_hunt',121,function()return b,_,U,r,u,a,s,Q,w,H,t end)local es={0.8,1,1.3,1.7,2,2.5}local function gm(d,i)return 7*math.log(1+i/(2*ah.flow(d).wage))/(es[n.Cities()[d].class or 1]or 1)end
local bG={{50,{'ëÙ'}},{500,{'KÁÎhOê&'}},{5000,{'ÙùBÊÏEU'}}}
function U.given(d)return r.g[d]or 0 end
function U.rank(d,i)local q
for K,m in ipairs(bG)do if(i or U.given(d))>=m[1]*ah.flow(d).wage then q=m end end
return q
end
function U.note(...)return(c.F[7033]or c.cold(7033,function()return b,U,ah,r,F,a,n,w,H,A,gm end))(...)end
local de={{'town',{'ş'},{'Ğ“e MWjFÆwKOMGĞ­wßEej.'}},
{'care',{'Ğ‘ù'},{'Ğ›TDÊFOFğGĞœ+ùoBÜeCD×N FKíQM@UÏ.'}},{'edu',{'Ğ¨'},{'ş&FFMSGĞ¨YÍÔ XåFKíQM@UÏ.'}},
{'clean',{'À'},{'ıLFi&ğFDP~GĞ“e D×NôÿFKíQM@UÏ.'}},{'poor',{'Ğ‘'},{'÷= ËqYIÆGĞ‘à~ÇRCFßKÇPó'}},
}U.GIFT=de
function U.weeks(d,W,i)local bO=a3(W);if not bO then return 0 end
local v=w(1,ah.base(d)*0.92*bO[3]*0.1)return H(104,Q(i/v))end
function U.give(...)return(c.F[7034]or c.cold(7034,function()return c,aj,b,aW,U,ah,F,R,a,n,Q,w,H,A end))(...)end
function U.go(fB,k)U.mode,U.arg,U.sum,U.way,U.to,U.from=fB,k,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function dV()local M=U.back or{'politics'};a.screen=M[1];a.filter=M[2]end
local function aL(bL)return function()local ac,ag=bL();if not ac then a.err=ag or b('÷ .')end end end
local function aK(E,k,M,v)a.text(16,E,k,292,18);if M then a.bold(312,E,M,152,19,true)end;if v then a.text(16,E+24,v,448,16)end end
local function ch(i)local l=string.format('%.1f',i):gsub('%.0$','');return b((l:gsub('%.',',')),l)..'%'end
local a9={}function a9.flow(...)return(c.F[7035]or c.cold(7035,function()return b,aW,U,ah,F,R,a,n,w,ch,aK end))(...)end
function a9.line(...)return(c.F[7036]or c.cold(7036,function()return b,aW,U,ah,cx,F,a,n,a3 end))(...)end
function a9.steal(...)return(c.F[7037]or c.cold(7037,function()return b,aW,U,ah,a,w,c0,aL end))(...)end
function a9.gift(...)return(c.F[7038]or c.cold(7038,function()return de,b,U,F,a,a3,w,c0,aL end))(...)end
function a9.great(...)return(c.F[7039]or c.cold(7039,function()return b,U,a,dV,w,c0 end))(...)end
function a9.flee(...)return(c.F[7040]or c.cold(7040,function()return b,aW,U,F,a,n,cy,I,aL end))(...)end
local function ap(...)return(c.F[7041]or c.cold(7041,function()return U,ah,R,a,n,a9,dV end))(...)end
local function av(j)if r.back and not r.hunt and not _.legalCase and not a.jailed()then r.back=nil end
local z=r.hunt
if z and not a.noEvents and not a.jailed()and t()>=z[3]and n.S(a.hero)and n.Cities()[n.S(a.hero)].country~=z[1]then
if u.push('p_hunt',{c=n.S(a.hero),m=a.dollars(z[2]),s=z[2]})then z[3]=t()+45 end
end
end
c.reg('purse',{reset=function()r=aQ();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=av,extra=function()return r end,setExtra=function(x)r=aQ();for h,J in pairs(x)do r[h]=J end;local ae={};for h,J in pairs(r.g or{})do ae[tonumber(h)or h]=J end;r.g=ae end,
screens={purse=ap},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,T,u,aB,ah=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local N={};a.Code=N
local aa,b_=365,99999
N.YEAR,N.EVER=aa,b_
function N.law(...)return(c.F[7042]or c.cold(7042,function()return a end))(...)end
local function co(i,k,M,v)local ag,h=i%10,i%100;return i..' '..(ag==1 and h~=11 and k or ag>=2 and ag<=4 and(h<12 or h>14)and M or v)end
function N.span(G)if G>=90000 then return b('')end
if G<60 then return G..b(' .')end
local E=Q(G/aa);local ag=Q((G-E*aa)/30.5)local l=E>0 and(a.ru and co(E,'Ğ³Ğ¾Ğ´','Ğ³Ğ¾Ğ´Ğ°','Ğ»ĞµÑ‚')or E..(E==1 and' year'or' years'))or''if ag>0 and E<10 then l=l..(l~=''and' 'or'')..(a.ru and ag..' Ğ¼ĞµÑ.'or ag..(ag==1 and' month'or' months'))end
return l
end
local al={{{'Ğ£'},15*aa,1},{{'Ğ¢CÃU'},15*aa,1},{{'õiÁÎRJÁ'},6*aa},{{'øÁ'},2*aa},{{'À Á'},300},{{'Ğ“Á'},500},{{'À '},120},{{'Ğ hAÄÚQSDØ'},4*aa},
{{'ÛÚQSDØ'},300},{{'Ğ£HqÄÚQSDØ'},240},{{'şOBE^^'},270},{{'øSÏJÎ*HS'},300},{{'À'},60},{{'ı '},150},{{'õ'},2*aa},
{{'ıÕLDØ'},2*aa,2},{{'ÀHØİOUÚ'},60},{{'Ğ¥OUCOUÚ'},90},{{'Ğ¯íro]'},200},{{'ı]ÍÏEKS&T'},aa},
}local function aF(l)for K,h in ipairs(al)do if F(h[1])==l then return h end end end
function N.theft(d,i)local D=n.Cities()[d]local cg=w(500,(a.Civic.meanWeeklyWage(D)or 40)*52)return A(1.2*aa*(w(0,i)/cg)^0.5)end
function N.term(d,i)return I(N.theft(d,i),45,30*aa)end
function N.grand(d,i)return i>=ah.base(d)*2 end
function N.threat(d,i)local am=N.law(n.Cities()[d].country)if N.grand(d,i)and am.harsh==3 and am.death then return b('L]hî&')end
local G=N.term(d,i)*am.k*1.25
if am.life and G>am.top*aa then return b('KU]EHT')end
G=H(A(G),am.top*aa)if not a.ru then return N.span(G)end
local E=Q(G/aa+0.5)return E>=1 and E..(E%10==1 and E%100~=11 and' Ğ³Ğ¾Ğ´Ğ° Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'or' Ğ»ĞµÑ‚ Ñ‚ÑÑ€ÑŒĞ¼Ñ‹')or Q(G/30)..' Ğ¼ĞµÑ. Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'end
function _.openCase(...)return(c.F[7043]or c.cold(7043,function()return _,T,a,n,Q,aF,w,H,t,A end))(...)end
function N.capital(S,am)am=am or N.law(S.country)return am.death and((S.kills or 0)>=2 or am.harsh>=2 and(S.kills or 0)>=1 or S.war==1 or am.harsh==3 and S.grand==1)or false
end
function N.range(S)local am=N.law(S.country)local G=S.prisonDays*am.k*N.soft(S)local k,M=A(G*0.75),A(G*1.25)local fL=M>am.top*aa or(S.kills or 0)>=1
return H(k,am.top*aa),H(M,am.top*aa),N.capital(S,am)and'death'or fL and am.life and(M>am.top*aa or(S.kills or 0)>=2 or am.harsh>=2)and'life'or nil
end
function N.soft(S)local h=1
if S.hasLawyer then h=h*(S.star and 0.6 or 0.78)end
if S.speech then h=h*(S.speech>=26 and 0.6 or S.speech>=16 and 0.75 or S.speech>0 and 0.88 or 1.1)end
if S.plea=='guilty'then h=h*0.7 elseif S.plea=='back'then h=h*0.55 end
return h
end
function N.fee(S,bU)return A((35+H(S.prisonDays,25*aa)*0.25)/5)*5*(bU and 4 or 1)end
local cW=_.mercy
function _.mercy(S)local i,aU=cW(S)local ae=S.prisonDays>10*aa and 0.45 or S.prisonDays>2*aa and 0.65 or S.prisonDays>200 and 0.85 or 1
if S.plea then ae=0 end
return A((i+(S.star and 10 or 0))*ae),aU
end
local function as(af,l)a.log(b('÷'),l);if af then af.stopReason=l end;a.err=l end
local function dQ(...)return(c.F[7044]or c.cold(7044,function()return N,_,T,u,a,s,aF,t end))(...)end
N.jail=dQ
local function fx(S,am)local i=S.kills or 0;return i>=2 and 50 or i==1 and(am.harsh==3 and 35 or am.harsh==2 and 14)or 0 end
function N.verdict(...)return(c.F[7045]or c.cold(7045,function()return N,b_,b,_,aB,T,a,aa,s,dQ,fx,w,H,t,A,as end))(...)end
function _.hearing(j,af)local S=_.legalCase
if not S or _.prisonDays>0 then return end
if n.C(a.hero)~=S.country then
if not S.absent and t()>=S.dueDay+30 then
S.absent=t();S.prisonDays=A(S.prisonDays*1.15)+7;S.fine=Q(S.fine*1.5)if af then af.stopReason=b('÷*HÁÍÕPd:PLÁÌFAzVi pKÇ DHó')end
elseif S.absent and not S.kills and t()>(tonumber(S.absent)or S.dueDay)+N.limit(S)then
_.legalCase=nil
as(af,b('÷H@]DADÁ:@^BdÍçCÉÿÔG÷+VQSIêCpJ XåË.'))
end
return
end
if t()<S.dueDay then return end
if S.prisonDays>60 and not S.asked and not a.noEvents then
S.asked=1
if u.push('law_day',{c=S.cid,m=S.charge})then return end
end
N.verdict(j,af)end
function N.limit(S)return I(S.prisonDays,3*aa,15*aa)end
u.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,aB,u,a,H end)local function bs(i,l)T.kind,T.kill=nil,nil
T.total=T.served+i;_.prisonDays=w(1,i)a.log(b('÷'),l);a.err=l
end
function N.appeal(...)return(c.F[7046]or c.cold(7046,function()return c,N,b,_,aB,T,a,aa,bs,s,w,t,A end))(...)end
function N.appealFee(bU)return A((60+H(T.total,25*aa)*0.15)/5)*5*(bU and 4 or 1)end
function N.appealOdds(bU)return I(14+_.countryLaw(T.co).courtIndep*3+(bU and 22 or 0)+aB.s(4)*2,5,80)end
function N.begOdds()local j,E=a.person,T.served/aa
return I(A(6+E*3+aB.fame(n.S(a.hero))/8+(T.guard-50)/5+(j.vet and 8 or 0)-(T.kills or 0)*8+((j.mood or 50)>60 and 2 or 0)),2,70)
end
function N.beg(...)return(c.F[7047]or c.cold(7047,function()return c,N,b,_,aB,T,a,aa,bs,Q,w,t end))(...)end
function N.board()if T.kind=='death'then return b_ end
if T.kind=='life'then return N.law(T.co).board*aa end
return A(T.total*(T.total>8*aa and 0.66 or 0.5))end
function N.day(...)return(c.F[7048]or c.cold(7048,function()return b_,b,_,T,u,a,aa,bs,s,w,t,A,as end))(...)end
function N.left()if T.kill then return b('îILÕ@f')..w(0,T.kill-t())end
if T.kind=='life'then return b('KUßÂ· XUE')..N.span(T.served)end
return b('áJÓI')..N.span(_.prisonDays)..b('  ')..N.span(w(T.total,_.prisonDays+T.served))
end
local function dx()a.screen=a.jailed()and'prison'or'law'end
local function fQ(...)return(c.F[7049]or c.cold(7049,function()return N,b,T,a,dx,t end))(...)end
local function e2(...)return(c.F[7050]or c.cold(7050,function()return N,b,F,a,n,aa,dx,w,H,A end))(...)end
function N.card(...)return(c.F[7051]or c.cold(7051,function()return c,N,b,_,aB,a,t end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(x)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=x.k,x.n,x.c,x.o,x.d,x.x,x.a,x.b,x.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=fQ,law_code=e2},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local n,aj,ai,u,bm,bC,aN,aP,ay=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local function aT(d)return n.title(n.Cities()[d])end
local function bA(j,bx,f8)j.mood=I((j.mood or 60)+bx,0,100);j.stress=I((j.stress or 0)+f8,0,100)end
local function bw(d,i)if a.Politics then a.Politics.addFame(d,i)end end
local an
local function cE()return{hits={},plan=nil,met={}}end
an=cE()local y={}a.Doom=y
function y.hits()return an.hits end
local function bg(dN,ac,q)local bi,m={[dN]=0},{dN};local h=1
while m[h]do local o=m[h];h=h+1
if ac(o)then return o end
if bi[o]<(q or 1)then for G=1,6 do local P=n.near(o,G);if P and not bi[P]then bi[P]=bi[o]+1;m[#m+1]=P end end end
end
end
local al={tsunami={{'Ğ¦'},{'÷=JBiCFANAKòyOIåGÀX^ uEñïÓIÄCåGøÏEeB{c}ÍçCN.'},150,0.55,45,function(z)return bg(z,function(o)return n.W(o)==0 end)end},
quake={{'Ğ—'},{'÷eWËG÷=JBsUSBKêFK^ jYJGõÜeC{c} áJdIDÇITêÒN DU.'},130,0.62,40,function(z)return bg(z,function(o)return n.T(o)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“OFÆXiöP~ZAÑËFäïdGøÜe^ {c}ÒN@UI]FARBÁWLWÏ.'},170,0.5,35,function(z)return bg(z,function(o)return n.T(o)==3 end)end},
storm={{'Ğ£'},{'õNLWİåAÜeB{c}qæZ PWÓ+trFKAEKË.'},60,0.85,25,function()return true end},blaze={{'õSğhK'},{'ìiSÓIÆàCGş ÔÅÜeB{c} DJEØCUFBÅ*hDÇ T Ì.'},100,0.75,30,function(K,D)return D.class>=2 end},
dam={{'ÀHå*Xo'},{'ÀXoBÄCeB{c}RCÄLJBÌÎGõ~BzB]öqsJBáFqLÄCÑ.'},110,0.7,35,function(z)return bg(z,function(o)return n.W(o)and n.W(o)~=0 or n.T(o)==2 end)end},
stone={{'Ğœ'},{'õrUI=Üe^ {c} DJEBYùGúßJEÆå]ïö*ÿGÀHÑ„ÌiB+ÔWEÏEO.'},80,0.8,20,function(z)return ar(z,771,4)==1 end},
}local ez={'tsunami','quake','volcano','storm','blaze','dam','stone'}y.KIND=al
local function d5(j,i)if j.energy<i+4 then a.err=b('ø .');return false end;j.energy=j.energy-i;return true end
local eB={{{'ÛdğÈöh sJV (30WZ)'},function(j,ad)
if not d5(j,30)then return false end
local i=1+s(4);bw(ad.cid,14);bA(j,12,8);ai.gainCraft(j,12,3)if ay then ay.add(b('Ğ‘+BÜeC')..aT(ad.cid)..b('GĞ˜-K sJVPPÿZAöf')..i..'.')end
a.err=b('ÛPÿZAöf')..i..b('GúoWäZF=å ADY.')end},{{'÷dÈØÁ@yH'},function(j)an.keep=t();bA(j,-6,4);a.err=b('ÛPÌAt~×FXBA-wjV.')end},
{{'Ğ£AÜeBÍUùj'},function(j)j.satiety=w(10,(j.satiety or 50)-15);bA(j,-8,6);a.err=b('ıeBKÆSÏGÛLMCÆTFËB.')end},
}for h,G in pairs(al)do bC.KINDS[h]={weeks=4,care=-1,econ=-4,t=G[1],x=G[2],e={'Ğ“eP Å=ë]E[ùfKVoBUhsåFïÎ ÅğFBùUqöAó'},o=eB}end
function y.strike(aF,d)local G,D,j=al[aF],n.Cities()[d],a.person
if not G or not D or D.ghost then return false end
local dM=n.S(a.hero)==d and not(a.jailed and a.jailed())for o=#bm.mods,1,-1 do local ag=bm.mods[o];if ag.cid==d and ag.ruin then table.remove(bm.mods,o)end end
an.hits[d]={k=aF,d=t(),y=a.year,n=D.live or D.pop}bm.mods[#bm.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=G[3],total=G[3],ruin=1}D.basePop=D.basePop or D.pop;D.live=w(40,Q((D.live or D.pop)*G[4]));D.pop=D.live;D.children,D.seniors=nil,nil
local by=aN.ownedHome[d];local cd
if by then by.cond=w(1,(by.cond or 5)-3-s(4));by.tenant=false;cd=b('õ@^rÁ.')end
for K,p in ipairs(a.Biz.firms)do if p.cid==d then p.cond=w(1,p.cond-4);p.stock=Q(p.stock/3);p.idle=2;cd=b('õCSEKDOJ.')end end
for K,v in ipairs(a.Know.contacts)do if v.cid==d then v.trust=I((v.trust or 20)+(dM and 8 or 0),0,100)end end
bC.spawn(aF,d)a.layerKey=nil
if cd then a.log(b('À'),aT(d)..': '..cd)end
if dM then
if aN.lease and aN.lease.cid==d and s(2)==1 then aN.lease=nil;aN.syncHousing()end
local f3=a.Goods and a.Goods.has('safe')and 8 or 0
if s(100)<=G[5]-f3 then j.health=w(4,j.health-14-s(16));a.Body.hurt(j,({'ribs','arm','leg','head'})[s(4)],F(G[1])..'.')end
if j.alive and s(100)<=2 then a.Body.die('luck',F(G[1])..b('GĞ“e DHZAÃAN.'));return true end
if ay then ay.add(F(G[1])..': '..aT(d)..b('GÛÍAj.'),true)end
end
return true
end
function y.text(d)local z=an.hits[d]if not z or ay.ruinLevel(d)<=0 then return nil end
return F(al[z.k][1])..', '..z.y,u.say(al[z.k][2],{c=d})..b(' ıE+ ÌIZA')..a.num(z.n)..b(' .')
end
local fJ=ay.ruinText
function ay.ruinText(d)local k,M=y.text(d);if k then return k,M end;return fJ(d)end
u.later('dm_omen:thing dm_come',123,function()return b,an,u,bm,a,n,s,bw,w,H,t,d5,bA end)local fI=aN.onHexEnter
function aN.onHexEnter(z)fI(z)
local v=n.S(z);local m=v and an.hits[v]if m and ay.ruinLevel(v)>25 and an.met[v]~=m.d and m.d<t()then an.met[v]=m.d;if u.push('dm_come',{c=v})then an.door=true end end
end
function y.door()if an.door then an.door=nil;return u.q[1]~=nil end end
local function e5(j)
local g=an.plan
if g then
if t()<g.d then return end
an.plan=nil
if g.c==n.S(a.hero)and an.warn then an.warn=nil;bw(g.c,15)end
local eZ=j.cash
y.strike(g.k,g.c)if j.alive and g.c==n.S(a.hero)and not(an.keep and t()-an.keep<15)then local i=H(Q(eZ*0.2),150);if i>0 then j.cash=j.cash-i;a.log(b('À'),b('À~ sJ^ áJÓI')..a.dollars(i))end end
return
end
if t()<60 or s(64)>1 or bC.pending then return end
local ak=n.Cities()local d=s(7)==1 and n.S(a.hero)or s(#ak)local D=ak[d]if D.ghost or ay.ruinLevel(d)>0 then return end
local ac={}for K,h in ipairs(ez)do if al[h][6](D.cells[1],D)then ac[#ac+1]=h end end
if#ac==0 then return end
an.plan={k=ac[s(#ac)],c=d,d=t()+7+s(7)}if d==n.S(a.hero)and s(3)>1 then u.push('dm_omen',{c=d})end
end
local X={list={},next=90}local e={}a.Great=e
local aO={rail={{'Ğ–SÕ=@e'},90,{'KÕBEjÚEeê'},1840},
road={{'Ğ‘ç@e'},70,{'ÓfÈDCA'},1900},dam={{'ÀXoB ÑHD×ù'},110,{'OXBAN@PÏEO'},1890},
light={{'Ğœ'},40,{'ÕdÎhLÏqiV'},0},mast={{'Ğ '},60,{'àBO]M[@J'},1922},air={{'ĞÑ'},100,{'jYÁPÍçh'},1925},
stat={{'Ğœ'},35,{'iáIAzÕC Ñ„XOj'},0},park={{'ìK+&'},45,{'DPq='},1880},star={{'ú'},55,{'ÁÎFYqÎC]'},0},
}local cv={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=aO
local eq={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for K,B in ipairs(X.list)do if B.k=='mast'and B.e then return true end end end
local function b8(d,h)for K,B in ipairs(X.list)do if B.c==d and(not h or B.k==h)then return B end end end
e.of=b8
local function c4(d,h)local z=n.cityHex(d)if h=='rail'or h=='road'then return z end
local d7={};for K,B in ipairs(X.list)do d7[B.h]=true end
local function a2(o)if n.S(o)or n.W(o)~=nil or d7[o]then return false end;for G=1,6 do local P=n.near(o,G);if P and n.road(o,P)then return false end end;return true end
local ec={light=function(o)return bg(o,function(P)return n.W(P)==0 end)end,star=function(o)return n.T(o)>=2 end,dam=function(o)return n.T(o)>=2 or bg(o,function(P)return n.W(P)end)end,park=function(o)return n.B(o)==1 or n.T(o)==3 end,air=function(o)return n.T(o)==1 end}
return bg(z,function(o)return a2(o)and(not ec[h]or ec[h](o))end,2)end
local function cf(d,h)return n.roadPath(n.cityHex(d),h=='rail'and function(o)local v=n.S(o);return v and v~=d and n.Cities()[v].station end or function(o)local v=n.S(o);return v and v~=d and n.Cities()[v].class>=H(3,n.Cities()[d].class+1)end)end
function e.fits(d,h)local D,B=n.Cities()[d],aO[h]if D.ghost or a.year<B[4]or b8(d,h)then return false end
if h=='rail'then return not D.station and cf(d,h)~=nil end
if h=='air'then return not D.air and D.class>=2 and c4(d,h)~=nil end
if h=='road'then return cf(d,h)~=nil end
return c4(d,h)~=nil
end
local function aA(B)return aO[B.k][2]end
function e.start(d,h,fA)local B={k=h,c=d,h=c4(d,h),p=0,y=a.year,me=0,st=0,my=fA or nil}X.list[#X.list+1]=B;a.layerKey=nil
a.log(b('õST DHT'),F(aO[h][1])..': '..aT(d)..b('GĞ XRJp.'))
bC.news=F(aO[h][1])..': '..aT(d)return B
end
local function dw(B)local D=n.Cities()[B.c]if B.k=='rail'then local m=cf(B.c,'rail');if B.r then m=B.r elseif m then B.r=m end;if m then n.layRail(m)end
elseif B.k=='air'then D.air,D.futureAir=true,nil
elseif B.k=='road'and not B.r then B.r=cf(B.c,'road');if B.r then n.paveRoad(B.r,4)end end
end
function e.name(B)return F(aO[B.k][1])..(B.nm and' Â«'..B.nm..'Â»'or'')end
local function bt(...)return(c.F[7052]or c.cold(7052,function()return aj,bC,b,e,ay,u,F,a,n,aO,dw,bw,aT,bA end))(...)end
local function at(B,i)B.p=B.p+i;if B.p>=aA(B)and not B.e then bt(B)end end
function e.give(B,i)local j=a.person
if j.cash<i then a.err=b('øCQN@UÏ.');return false end
return c.tx(function()j.cash=j.cash-i;B.me=B.me+Q(i/40);a.Purse.note(B.c,i);a.err=b('ıUAAÍNuGõd spòİ&@MS.');at(B,i/e.point(B.c));return true end)
end
function e.point(d)return a.Politics.big(d,100)end
function e.total(d,h)return aO[h][2]*e.point(d)end
function e.work(...)return(c.F[7053]or c.cold(7053,function()return c,ai,b,u,F,a,n,aO,aP,s,t,at,aT end))(...)end
e.COST=600
function e.propose(...)return(c.F[7054]or c.cold(7054,function()return c,X,b,e,a,bw,at end))(...)end
local function cG()for K,B in ipairs(X.list)do if B.c==n.S(a.hero)and not B.e then return B end end end
local function go(i)return function()local B=cG();if B then at(B,i)end end end
u.later('gw_open gw_find gw_risk gw_song',124,function()return b,u,a,n,s,bw,w,bA,go end)local dr={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local ds={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local da={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local eP={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(h,x,E,bj)for K,m in ipairs(dr[h]or da)do bj(x,E,m)end
for K,m in ipairs(ds[h]or ds.crane)do a.ink(x+m[1],E+m[2],m[3],m[4])end
end
function e.busy(o)for K,B in ipairs(X.list)do if B.h==o then return true end end end
local function fP(x,E,m)for h=1,#m-3,2 do a.line(x+m[h],E+m[h+1],x+m[h+2],E+m[h+3])end end
function e.mark(o,x,E,bj)for K,B in ipairs(X.list)do if B.h==o then
local l=not B.e and da or dr[B.k]if l then
local dF,dG=0,0
if B.k=='rail'or B.k=='road'then dF,dG=-30,12 else a.cut(x-24,E-20,48,38)end
e.sign(not B.e and'crane'or B.k,x+dF,E+dG,bj)end
end end
local v=n.S(o)if v and ay.ruinLevel(v)>10 then
for K,m in ipairs(eP)do bj(x,E,m)end
a.cut(x+4,E-14,13,15);bj(x,E,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bj(x,E,{6,2,15,-9});bj(x,E,{8,-8,14,2})end
end
function e.note(o)for K,B in ipairs(X.list)do if B.h==o and not n.S(o)then return e.name(B)..', '..aT(B.c)..'. '..(B.e and b('ú  ')..B.e..b('. ıÁ: ')..F(aO[B.k][3])or b('÷HTFXVEÆ')..H(99,Q(B.p/aA(B)*100))..'%')..'.'end end
end
local function av(j)if not a.noEvents and j.alive then e5(j)end
for K,B in ipairs(X.list)do if not B.e then at(B,(0.5+n.Cities()[B.c].class*0.22)*(ay.ruinLevel(B.c)>30 and 0.3 or 1))end end
if a.noEvents or t()<X.next then return end
X.next=t()+420+s(420)
local aY=0;for K,B in ipairs(X.list)do if not B.e then aY=aY+1 end end
if aY>=3 or#X.list>=24 then return end
for K=1,12 do
local d=s(5)<=2 and n.S(a.hero)or s(#n.Cities());local h=cv[s(#cv)]if e.fits(d,h)and not(b8(d)and not b8(d).e)then e.start(d,h);return end
end
end
local function e1(D)for K,B in ipairs(X.list)do if B.c==D.id then
local ae=B.e and eq[B.k]or{econ=7}D.econMod=(D.econMod or 0)+ae.econ
for K,x in ipairs({'clean','care','safe'})do if ae[x]and D.d[x]then D.d[x]=I(D.d[x]+ae[x],1,10)end end
end end
end
local function ap(...)return(c.F[7055]or c.cold(7055,function()return X,b,e,cv,F,a,n,aO,Q,H,aA,t,fP,aT end))(...)end
c.reg('great',{reset=function()an=cE();X={list={},next=90};e.sel,e.c=nil,nil end,week_end=av,city_mod=e1,extra=function()return{q=an,g=X}end,setExtra=function(x)an=cE();for h,J in pairs(x.q or{})do an[h]=J end
X=x.g or{list={},next=t()+90};X.list=X.list or{};e.sel,e.c=nil,nil
if#n.Cities()>0 then for K,B in ipairs(X.list)do if B.e then dw(B)end end end
end,deal_cards=function(ao)ao[#ao+1]={b('õSğCDHADOÎ'),function()e.sel=nil;a.open('great',1)end}end,screens={great=ap},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,ai,u=a.World,a.Hero,a.Scene
local s=u.dice
local function F(J)return b(J[1],J[2])end
local cq={{'Ğ£ Ó]BALùBAYİH.'},
{'ĞœÁRCKM[:P@&ÜH&ùR~ZAÑŠ+yÎ.'},{'Ğ‘=WÒAUÍX&A~FB&íN.'},
{'ıUIÆõULCoCÁÜ~.'},{'ĞœY&PRÌçEOÜiCKñ]DA÷Yù.'},{'Ğ­Ñ„SB N^PFt fSÕEON[.'},
{'÷LùCNA=~M[PÜYVó'},{'õ^Q áörÁ ËT.'},{'Ğ£ OÑ„BDçECÎruVFçEôSVT:Wt.'},
{'õeÎŞ=ö ÙùBöhAKÇ yÜ~j.'},{'ĞœiğCÄåPEÉLQ[ BàFyRCIÅ X@Å.'},
{'ıLëĞ—tCçFt ÁPRhĞ“Jó'},{'÷jİeTPÆ DiAZdIUCdfĞ—×F1896Ü~.'},
{'úÑ„iğh&ñMN DCLAùV.'},{'şQBZBÙCrÁëĞ›ïFtİrDHCO Ğ¥.'},
{'÷AKZpIKCsJéf1826Ü~*H 1823-.'},{'şuLïöÍ×Ë ySAÆKíOFt XåJË.'},
{'ÀLÄWNÑ„irDZA Ğ›uuC 1868Ü~GúÍÜVqiJ[.'},{'úQAJùİJrAÉXÙÖXôSVÌğ.'},
{'Ğ¨SINİåAéYEX OPWË.'},{'úßyàE+& OHPÌMWXAu.'},{'Ğ“iP~BKHhjLsNÍDCY~]GÀtFKÇ@Er.'},
{'Ğœ++-× +Ç*EUùÈdVP@U.'},{'Ğ‘Aäö + àT.'},{'Ğ§SVôÔIÄCÔHFtPH.'},
{'Ğ¨QÎ*PæßçFt Q^VPPhõSU].'},{'õ ĞDJA ~=PSBØUïö Lùö*H DOV ÑGĞ­ŞDÙ.'},
{'ÀsTÍRJBUM[ ÿÁPEtrDHğ.'},{'şAä~ÇPEÉCNA&.'},{'Ğ£ŞMA[AVFCÆó'},
{'Ğ—YXEÃIèiP~FßyÈÏEeFt uEDM.'},{'Ğ‘èæßàÈKKjFßiPÏEUùÈO.'},
{'şMröFAÌAEtUtèUö[FTè~.'},{'Ğ¢~íLÊNqğÇéFAXåhÓÓ.'},{'õ ĞCÃI~İO]EùN:PP~C]ESs.'},
{'Ğ›UùèæN sLÈ&CçCSÑ„=.'},{'À-×ÙAûsQüqûçüWV-HDU&ğfX z.'},{'÷Q ÏC~:P ÚH]P×ÉuÍ*àJ.'},
{'ĞœOAÃIÆèQLTFHCĞ.'},{'Ğ£ÍLÁÍLÃèæßsIêCéH.'},{'Ğ VCÑ„joEHÇ[WL.'},
{'ÀLÄPèCH×RpJBUÿoB Ğ¯K&A[ NRs.'},{'Ğ›ÆJN[ X Ğ—tAKAÆNC×NBÜ~.'},
{'ìÍMPÓK=&WZFt ToT.'},}local aa={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
{1844,'ĞœĞ¾Ñ€Ğ·Ğµ Ğ¿ĞµÑ€ĞµĞ´Ğ°Ğ» Ğ¿Ğ¾ Ğ¿Ñ€Ğ¾Ğ²Ğ¾Ğ´Ñƒ Ğ¿ĞµÑ€Ğ²ÑƒÑ Ñ‚ĞµĞ»ĞµĞ³Ñ€Ğ°Ğ¼Ğ¼Ñƒ Ğ¼ĞµĞ¶Ğ´Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°Ğ¼Ğ¸.','Morse sent the first telegram between two cities.'},{1846,'Ğ’Ñ€Ğ°Ñ‡Ğ¸ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑÑ‹Ğ¿Ğ¸Ğ»Ğ¸ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ ÑÑ„Ğ¸Ñ€Ğ¾Ğ¼ Ğ¿ĞµÑ€ĞµĞ´ Ğ¾Ğ¿ĞµÑ€Ğ°Ñ†Ğ¸ĞµĞ¹.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'Ğ’ Ğ›Ğ¾Ğ½Ğ´Ğ¾Ğ½Ğµ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¶ĞµĞ»ĞµĞ·Ğ½ÑƒÑ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ñƒ Ğ¿Ğ¾Ğ´ Ğ·ĞµĞ¼Ğ»Ñ‘Ğ¹.','London opened a railway under the ground.'},{1869,'ĞœĞµĞ½Ğ´ĞµĞ»ĞµĞµĞ² Ñ€Ğ°Ğ·Ğ»Ğ¾Ğ¶Ğ¸Ğ» ÑĞ»ĞµĞ¼ĞµĞ½Ñ‚Ñ‹ Ğ¿Ğ¾ Ñ‚Ğ°Ğ±Ğ»Ğ¸Ñ†Ğµ Ğ¸ Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ» Ğ¿ÑƒÑÑ‚Ñ‹Ğµ Ğ¼ĞµÑÑ‚Ğ°. Ğ˜Ñ… Ğ·Ğ°Ğ¿Ğ¾Ğ»Ğ½ÑÑ‚.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Ğ‘ĞµĞ»Ğ» Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ» Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½.','Bell patented the telephone.'},{1879,'Ğ­Ğ´Ğ¸ÑĞ¾Ğ½ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ» Ğ»Ğ°Ğ¼Ğ¿Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€Ğ°Ñ Ğ³Ğ¾Ñ€Ğ¸Ñ‚ Ğ½Ğ¾Ñ‡ÑŒ Ğ½Ğ°Ğ¿Ñ€Ğ¾Ğ»Ñ‘Ñ‚.','Edison showed a lamp that burns all night.'},{1885,'ĞŸĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿Ñ€Ğ¸Ğ²Ğ¸Ğ» Ñ‡ĞµĞ»Ğ¾Ğ²ĞµĞºĞ° Ğ¾Ñ‚ Ğ±ĞµÑˆĞµĞ½ÑÑ‚Ğ²Ğ°.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Ğ‘ĞµĞ½Ñ† Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ» Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚ Ğ½Ğ° ĞºĞ¾Ğ»ÑÑĞºÑƒ Ğ±ĞµĞ· Ğ»Ğ¾ÑˆĞ°Ğ´Ğ¸.','Benz patented a carriage without a horse.'},{1895,'Ğ ĞµĞ½Ñ‚Ğ³ĞµĞ½ ÑƒĞ²Ğ¸Ğ´ĞµĞ» ĞºĞ¾ÑÑ‚Ğ¸ ÑĞºĞ²Ğ¾Ğ·ÑŒ ĞºĞ¾Ğ¶Ñƒ. Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ›ÑĞ¼ÑŒĞµÑ€ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ ĞºĞ¸Ğ½Ğ¾.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Ğ’Ñ€ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ĞĞ¾Ğ±ĞµĞ»ĞµĞ²ÑĞºĞ¸Ğµ Ğ¿Ñ€ĞµĞ¼Ğ¸Ğ¸.','The first Nobel Prizes were awarded.'},{1903,'Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ Ğ°Ğ¹Ñ‚ Ğ¿Ñ€Ğ¾Ğ»ĞµÑ‚ĞµĞ»Ğ¸ Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ ÑĞµĞºÑƒĞ½Ğ´.','The Wright brothers flew for twelve seconds.'},{1911,'ĞĞ¼ÑƒĞ½Ğ´ÑĞµĞ½ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ Ğ®Ğ¶Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ»ÑÑĞ°.','Amundsen reached the South Pole.'},
{1912,'Â«Ğ¢Ğ¸Ñ‚Ğ°Ğ½Ğ¸ĞºÂ» Ğ½Ğµ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ ĞÑŒÑ-Ğ™Ğ¾Ñ€ĞºĞ°.','The Titanic never reached New York.'},{1922,'Ğ˜Ğ½ÑÑƒĞ»Ğ¸Ğ½ ÑĞ¿Ğ°Ñ Ğ¿ĞµÑ€Ğ²Ğ¾Ğ³Ğ¾ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ğ´Ğ¸Ğ°Ğ±ĞµÑ‚Ğ¾Ğ¼.','Insulin saved the first patient with diabetes.'},{1927,'Ğ›Ğ¸Ğ½Ğ´Ğ±ĞµÑ€Ğ³ Ğ¿ĞµÑ€ĞµĞ»ĞµÑ‚ĞµĞ» Ğ¾ĞºĞµĞ°Ğ½ Ğ¾Ğ´Ğ¸Ğ½. ĞšĞ¸Ğ½Ğ¾ Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ»Ğ¾.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Ğ¤Ğ»ĞµĞ¼Ğ¸Ğ½Ğ³ Ğ·Ğ°Ğ±Ñ‹Ğ» Ğ²Ñ‹Ğ¼Ñ‹Ñ‚ÑŒ Ğ¿Ğ¾ÑÑƒĞ´Ñƒ Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ» Ğ¿ĞµĞ½Ğ¸Ñ†Ğ¸Ğ»Ğ»Ğ¸Ğ½.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'ĞĞ°ÑˆĞ»Ğ¸ ĞŸĞ»ÑƒÑ‚Ğ¾Ğ½. Ğ˜Ğ¼Ñ Ğ¿Ñ€ĞµĞ´Ğ»Ğ¾Ğ¶Ğ¸Ğ»Ğ° ÑˆĞºĞ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğ°.','Pluto was found. A schoolgirl suggested the name.'},{1937,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¼Ğ¾ÑÑ‚ Ğ—Ğ¾Ğ»Ğ¾Ñ‚Ñ‹Ğµ Ğ’Ğ¾Ñ€Ğ¾Ñ‚Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ²ÑˆĞ¸Ñ… Ğ½Ğ° Ğ½Ñ‘Ğ¼ ÑĞ¿Ğ°ÑĞ°Ğ»Ğ° ÑĞµÑ‚ĞºĞ°.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'Ğ’ Ğ’ĞµĞ½Ğ³Ñ€Ğ¸Ğ¸ Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ»Ğ¸ ÑˆĞ°Ñ€Ğ¸ĞºĞ¾Ğ²ÑƒÑ Ñ€ÑƒÑ‡ĞºÑƒ.','The ballpoint pen was patented in Hungary.'},{1947,'Ğ˜Ğ·Ğ¾Ğ±Ñ€ĞµĞ»Ğ¸ Ñ‚Ñ€Ğ°Ğ½Ğ·Ğ¸ÑÑ‚Ğ¾Ñ€. ĞĞ½ Ğ¼ĞµĞ½ÑŒÑˆĞµ ÑĞ¿Ğ¸Ñ‡ĞºĞ¸.','The transistor was invented. It is smaller than a match.'},{1953,'Ğ›ÑĞ´Ğ¸ Ğ¿Ğ¾Ğ´Ğ½ÑĞ»Ğ¸ÑÑŒ Ğ½Ğ° Ğ­Ğ²ĞµÑ€ĞµÑÑ‚ Ğ¸ Ğ¿Ñ€Ğ¾Ñ‡Ğ»Ğ¸, ĞºĞ°Ğº ÑĞ²Ñ‘Ñ€Ğ½ÑƒÑ‚Ğ° Ğ¼Ğ¾Ğ»ĞµĞºÑƒĞ»Ğ° Ğ¶Ğ¸Ğ·Ğ½Ğ¸.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'ĞŸĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ¿ÑƒÑ‚Ğ½Ğ¸Ğº Ğ¿Ğ¸Ñ‰Ğ¸Ñ‚ Ğ½Ğ°Ğ´ Ğ³Ğ¾Ğ»Ğ¾Ğ²Ğ¾Ğ¹. Ğ•Ğ³Ğ¾ ÑĞ»Ñ‹ÑˆĞ½Ğ¾ Ğ¿Ğ¾ Ñ€Ğ°Ğ´Ğ¸Ğ¾.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Ğ“Ğ°Ğ³Ğ°Ñ€Ğ¸Ğ½ Ğ¾Ğ±Ğ»ĞµÑ‚ĞµĞ» Ğ—ĞµĞ¼Ğ»Ñ Ğ·Ğ° 108 Ğ¼Ğ¸Ğ½ÑƒÑ‚.','Gagarin went round the Earth in 108 minutes.'},{1967,'Ğ’ ĞšĞµĞ¹Ğ¿Ñ‚Ğ°ÑƒĞ½Ğµ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿ĞµÑ€ĞµÑĞ°Ğ´Ğ¸Ğ»Ğ¸ ÑĞµÑ€Ğ´Ñ†Ğµ.','The first heart transplant was done in Cape Town.'},
{1969,'Ğ§ĞµĞ»Ğ¾Ğ²ĞµĞº Ğ½Ğ°ÑÑ‚ÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ›ÑƒĞ½Ñƒ. Ğ¡Ğ»ĞµĞ´Ñ‹ Ğ¾ÑÑ‚Ğ°Ğ½ÑƒÑ‚ÑÑ Ğ½Ğ° Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ¾Ğ½Ñ‹ Ğ»ĞµÑ‚.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'ĞŸĞ¾ ÑĞµÑ‚Ğ¸ Ğ¾Ñ‚Ğ¿Ñ€Ğ°Ğ²Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ğ¾Ğµ ÑĞ»ĞµĞºÑ‚Ñ€Ğ¾Ğ½Ğ½Ğ¾Ğµ Ğ¿Ğ¸ÑÑŒĞ¼Ğ¾. Ğ¢ĞµĞºÑÑ‚ ĞµĞ³Ğ¾ Ğ·Ğ°Ğ±Ñ‹Ğ»Ğ¸.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Ğ¡Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ Ğ·Ğ²Ğ¾Ğ½Ğ¾Ğº Ñ Ğ¼Ğ¾Ğ±Ğ¸Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğ°. ĞŸĞ¾Ğ·Ğ²Ğ¾Ğ½Ğ¸Ğ»Ğ¸ ĞºĞ¾Ğ½ĞºÑƒÑ€ĞµĞ½Ñ‚Ñƒ.','The first mobile phone call was made. It was to a rival.'},{1980,'ĞÑĞ¿Ñ‹ Ğ½Ğ° Ğ—ĞµĞ¼Ğ»Ğµ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½ĞµÑ‚: Ğ¾Ğ±ÑŠÑĞ²Ğ¸Ğ»Ğ¸ Ğ²Ñ€Ğ°Ñ‡Ğ¸ Ğ²ÑĞµĞ³Ğ¾ Ğ¼Ğ¸Ñ€Ğ°.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'ĞšĞ¾Ğ¼ĞµÑ‚Ğ° Ğ“Ğ°Ğ»Ğ»ĞµÑ Ğ²ĞµÑ€Ğ½ÑƒĞ»Ğ°ÑÑŒ, ĞºĞ°Ğº Ğ¾Ğ±ĞµÑ‰Ğ°Ğ»Ğ°.','Halley\'s comet came back as promised.'},{1989,'Ğ¡Ñ‚ĞµĞ½Ğ° Ğ² Ğ‘ĞµÑ€Ğ»Ğ¸Ğ½Ğµ Ğ¿Ğ°Ğ»Ğ° Ğ·Ğ° Ğ¾Ğ´Ğ½Ñƒ Ğ½Ğ¾Ñ‡ÑŒ.','The wall in Berlin fell in one night.'},{1990,'ĞĞ° Ğ¾Ñ€Ğ±Ğ¸Ñ‚Ñƒ Ğ²Ñ‹Ğ²ĞµĞ»Ğ¸ Ñ‚ĞµĞ»ĞµÑĞºĞ¾Ğ¿ Â«Ğ¥Ğ°Ğ±Ğ±Ğ»Â». ĞĞ½ Ğ±Ğ»Ğ¸Ğ·Ğ¾Ñ€ÑƒĞº, ĞµĞ¼Ñƒ ÑĞ´ĞµĞ»Ğ°ÑÑ‚ Ğ¾Ñ‡ĞºĞ¸.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ°Ğ¹Ñ‚. ĞĞ° Ğ½Ñ‘Ğ¼ Ğ½Ğ°Ğ¿Ğ¸ÑĞ°Ğ½Ğ¾, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°ĞºĞ¾Ğµ ÑĞ°Ğ¹Ñ‚.','The first website opened. It explains what a website is.'},{1997,'ĞšĞ¾Ğ¼Ğ¿ÑŒÑÑ‚ĞµÑ€ Ğ¾Ğ±Ñ‹Ğ³Ñ€Ğ°Ğ» Ñ‡ĞµĞ¼Ğ¿Ğ¸Ğ¾Ğ½Ğ° Ğ¼Ğ¸Ñ€Ğ° Ğ¿Ğ¾ ÑˆĞ°Ñ…Ğ¼Ğ°Ñ‚Ğ°Ğ¼.','A computer beat the world chess champion.'},{2001,'ĞĞ°Ñ‡Ğ°Ğ»Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ ÑĞ½Ñ†Ğ¸ĞºĞ»Ğ¾Ğ¿ĞµĞ´Ğ¸Ñ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ²ÑĞµ.','An encyclopedia that everybody writes has started.'},
{2004,'Ğ”Ğ²Ğ° Ğ¼Ğ°Ñ€ÑĞ¾Ñ…Ğ¾Ğ´Ğ° Ñ€Ğ°ÑÑÑ‡Ğ¸Ñ‚Ğ°Ğ½Ñ‹ Ğ½Ğ° Ğ´ĞµĞ²ÑĞ½Ğ¾ÑÑ‚Ğ¾ Ğ´Ğ½ĞµĞ¹. ĞĞ´Ğ¸Ğ½ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°ĞµÑ‚ Ñ‡ĞµÑ‚Ñ‹Ñ€Ğ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ğ»ĞµÑ‚.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'ĞĞ°ÑˆĞ»Ğ¸ Ñ‡Ğ°ÑÑ‚Ğ¸Ñ†Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¸ÑĞºĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ¿Ğ¾Ğ»Ğ²ĞµĞºĞ°.','A particle sought for almost half a century was found.'},
{2015,'Ğ“Ñ€Ğ°Ğ²Ğ¸Ñ‚Ğ°Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğµ Ğ²Ğ¾Ğ»Ğ½Ñ‹ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑĞ»Ñ‹ÑˆĞ°Ğ»Ğ¸: Ğ´Ğ²Ğµ Ñ‡Ñ‘Ñ€Ğ½Ñ‹Ğµ Ğ´Ñ‹Ñ€Ñ‹ ÑÑ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ»Ğ¸ÑÑŒ Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ°Ñ€Ğ´ Ğ»ĞµÑ‚ Ğ½Ğ°Ğ·Ğ°Ğ´.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'ĞŸĞ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº Ñ‡Ñ‘Ñ€Ğ½Ğ¾Ğ¹ Ğ´Ñ‹Ñ€Ñ‹. ĞŸĞ¾Ñ…Ğ¾Ğ¶Ğµ Ğ½Ğ° Ğ±ÑƒĞ±Ğ»Ğ¸Ğº.','The first picture of a black hole was shown. It looks like a bagel.'},
}local C={n=0}local e={}a.Facts=e
local function fH(...)return(c.F[7056]or c.cold(7056,function()return b,a,n,s end))(...)end
function e.take()C.n=C.n%#cq+1;return C.n%4==0 and fH()or F(cq[(C.n*17+(a.seed or 1))%#cq+1])end
function e.line()local B=Q((a.elapsed or 0)/7);if C.w~=B or not C.s then C.w,C.s=B,e.take()end;return C.s end
local r={{{'À'},{'øÕ=^ùëTC=N DO]fû{n}ü Ğ˜WXMFKñZAAÄ.'},true,
{{'Ğ dîÈØÁ'},{mood=8,fame=1},{'ú spJë×Nó'}},{{'ÀÓKÖÆ$2'},{cash=-2,mood=4},{'ÀAÍÙXËGúÍ*O.'}}},
{{'Ğ§ '},{'Ğ£HPPA*zæhuGõHrÙ:RCÊGõ ÅCspTfûõLMFu*zÄü.'},nil,
{{'õ'},{mood=8,fame=2},{'Ğ¥íñïBjPGúÒæCzÄ.'}},{{'ú'},{mood=2,stress=3},{'ú OåÊN[FÚBN.'}}},
{{'Ğ¦ '},{'ÀEà]hÙùCäSA=Gú á×VZ[ŞÍ]hADFKíÉÄÌAË.'},nil,
{{'şÖtPiöã $1'},{cash=-1,mood=12},{'úræZ yXPjëGÀEKM.'}},{{'Ğ˜AESj'},{stress=-2},{'÷u Á*ESjPÒ CDeï.'}}},
{{'Ğ‘'},{'õ T=CÔTFÍÔCT:PÜeFÃFKpIûÌIEeü.'},nil,{{'øAÑwÃ'},{mood=12,energy=-10,stress=-8},{'÷TTFëËF&ÚGĞ‘Ee.'}},{{'şÈKİÃ^'},function(j)if s(3)==1 then j.cash=j.cash+22;return b('Ğ–ÃíA$22GĞ˜ ÿÁ ~ÆT.')end;j.energy=w(0,j.energy-14);return b('Ğ§LAXSAŞÊUt.')end}},
{{'şXëK'},{'şX ÁëÊCpEAÉ~MGÀDLÜViMfûúWiÅNGĞ—=MFÉ=EXOÇü.'},nil,
{{'ÀVLÖX'},{mood=7,stress=-6},{'Ğ§LÕR+SöPÍAOFwÉXOZ.'}},{{'úOÖSÏOã $2'},{cash=-2,mood=3},{'şX ÁëSÏOÑ„D.'}}},
{{'Ğ›'},{'øBÿAÅÇÍO×GĞ“àÎ*zfØhGõe*z:@B[.'},nil,{{'Ğ‘  $2'},function(j)if j.cash<2 then a.err=b('ø $2.');return false end;j.cash=j.cash-2;local q=s(10);if q==1 then j.cash=j.cash+45;return b('ÛPòUF$45GĞ“AKXSA yÏUt.')elseif q<5 then j.rations=(j.rations or 0)+3;return b('Ğ“Gú DJÒt y+jAAYŞåUt.')end;return b('ÀDGĞ“IKï.')end},{{'ÀHDEXN'},{mood=5},{'õe*zPJôSVFXihCÄJ*LÄ.'}}},
{{'ø]RDHÿ'},{'õ@BdB]A-w=DOÊN HI*D^@^C=äGúoqX CFAThOôÔIñó'},nil,
{{'À~A éï'},{mood=10,energy=-6},{'Ğ¢jRÚFßàBÿÁ Jd.'}},{{'÷ÈAÔ'},{energy=12,stress=-10},{'Ğ£HP*HïpIÒuJ]D.'}}},
{{'Ğ§dë'},{'Ğ‘UÎCd*HZAz=ùQGĞ“e ZWMÈÑXôdrê^.'},nil,{{'ÀXOÖÏEÆu'},{energy=15},{'Ğ›hd B[ù.'}},{{'ÀXOÖÏEÆäË'},{mood=12,stress=-6},{'õCAAeJpGìBSöPFwÉ.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤XÚOÑ„*HMrDÇI^WôWtÁ:@ H]EÁ.'},nil,{{'õ'},{mood=9,fame=1},{'şË*pJGøByefûFTN[FÀÁü.'}},{{'úîQ['},{stress=-1},{'õÃEdrDZADGúPS C.'}}},
{{'ıÑIÆQ'},{'÷zPEiCÁWL&íPÌÎGıÓíDMF~ÍSFÆàCÕ.'},nil,
{{'÷ÃIO'},function(j)if s(12)<=j.stats[4]then j.mood=I((j.mood or 60)+12,0,100);return b('ÛPJFÉHï àöG÷zrJ ÅËPjqùó')end;j.mood=I((j.mood or 60)+5,0,100);return b('ĞœQGûÀz~MCÓUöFUùŞNÇü.')end},{{'ÀéiÖù'},{mood=6},{'÷z dMJ ÑwB~.'}}},
{{'Ğ§t~×ëØJ'},{'øÓZÿPÅZPjôt~×qJGõÔAe Ä*LQé.'},nil,{{'úÃA DYR~é'},{mood=5,fame=2},{'Ğ¢jŞCNh~ QWe*OÄ.'}},{{'ÀHÈÆå'},{cash=11,stress=2},{'Ğ˜ ËZ ~]ÅğhAÉiVJ[.'}}},
{{'÷ÎhSV'},{'øöPEiCZAÏVíPhGĞ¨íÆdGĞ˜ÒLIó'},'winter',{{'ÀeQ['},{mood=10},{'şPÌÉurSFßLJ[.'}},{{'À^UÇ[ T'},{mood=6,health=1},{'Ğ•Eíó'}}},
{{'Ğ—'},{'ĞDFEN[GøBåCCÇWÓ+FA&wÉViMPFwsJ.'},'august',{{'ìÈUÏ'},function(j)local i=s(12);j.cash=j.cash+i;return b('Ğ£HP DH*Jw=ÓI')..a.dollars(i)..'.'end},{{'ìÈK'},{stress=-20,mood=8},{'÷ÓIOqEÔO.'}}},
}for h,G in ipairs(r)do u.add({['fc_'..h]={thing=true,t=G[1],x=G[2],o={G[4],G[5]}}})end
local function av(j)if not j.alive then return end
if a.noEvents or u.q[1]or not n.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(C.next or 20)or a.Trip and a.Trip.away()then return end
C.next=(a.elapsed or 0)+28+s(30)C.seen=C.seen or{}for K=1,8 do
local h=s(#r);local B=r[h][3];local ag=a.current()if not C.seen[h]and(B~='winter'or(ag==12 or ag<=2)and a.heat(a.hero)<=2)and(B~='august'or ag==8)then
local i=0;C.seen[h]=true;for K in pairs(C.seen)do i=i+1 end;if i>=#r-2 then C.seen={[h]=true}end
u.push('fc_'..h,{n=B==true and e.take()or nil});return
end
end
end
local function cI()if C.y==a.year then return end
if not C.y then C.y=a.year;return end
if a.current()<3 then return end
C.y=a.year
for K,E in ipairs(aa)do if E[1]==a.year then a.log(b('Ğœ'),b(E[2],E[3]));if a.Events then a.Events.news=b(E[2],E[3])end end end
end
c.reg('facts',{reset=function()C={n=0}end,week_end=av,day_step=cI,extra=function()return C end,setExtra=function(x)C=x or{};C.n=C.n or 0 end})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local n,aj,ai,u,aP=a.World,a.Civic,a.Hero,a.Scene,a.Week
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local r
local function aQ()return{own={},ipo={}}end
r=aQ()local e={}a.Stock=e
function e.get()return r end
local eg={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ø'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local dl={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function dA(i)return'$'..Q(i/100)..'.'..string.format('%02d',i%100)end
function e.name(k)
if k.k=='co'then return'Â«'..F(eg[k.b])..'Â»'end
if k.k=='fx'then return F(dl[(k.c-1)%#dl+1])..' Â· '..n.title(n.Countries()[k.c])end
return k.k=='bond'and b('Ğ“ÓêDUÎhsÁ')or k.k=='fund'and b('Ğ¤uPÏEåT')or b('Ğ¦Ñ„HÊèuN')
end
local function du(k)if k.k=='co'then return n.product(n.Cities()[k.c],k.u)..', '..n.title(n.Cities()[k.c])end
return k.k=='fx'and b('ö')or k.k=='bond'and b('4%PÜ~FùUBKAÉ~M')or k.k=='fund'and b('Kt] X TÚEs~')or b('LM[ëÃ^WV')
end
local function cL()if not r.a then
r.a={{k='bond',p=2500,v=2500,h={2500}}}local bi,i={},#n.Cities()for m=1,i do local v=(ar(m,901,i)+m*7)%i+1;local D=n.Cities()[v]if#r.a<11 and not bi[v]and not D.ghost and D.items and D.items[1]then
bi[v]=true;local J=800+ar(v,902,40)*100
r.a[#r.a+1]={k='co',c=v,u=1,b=#r.a,p=A(J*(70+ar(v,903,70))/100),v=J,h={}}end end
if#r.a>4 then r.a[4].x=t()+250+s(300)end
end
local function cQ(h)for K,k in ipairs(r.a)do if k.k==h then return true end end end
local function au(h,v,J)r.a[#r.a+1]={k=h,c=v,p=J,v=J,h={}}end
if a.year>=1971 and not cQ('fx')then for v=1,H(6,#n.Countries())do au('fx',v,40+ar(v,905,30)*12)end end
if a.year>=1976 and not cQ('fund')then au('fund',nil,5000)end
if a.year>=2010 and not cQ('coin')then au('coin',nil,900)end
end
function e.fee()local D=n.city(a.hero)
if a.year>=1998 then return 3 elseif D and not D.ghost and D.class>=3 then return 10 elseif a.year>=1905 and D and not D.ghost then return 25 end end
local er={{'KZ sî X Ñ„X'},{'=RïöWU'},{'ÄDZRVoËFÁ OËZAEy+'},{'OQZ[W@Yj'}}
local ee={{'Këà'},{'iŞJqÉáZ Ì'},{'öPLïAùS^'},{'OCá×VZAD×ğ'}}
local function f7(j)cL()local dC=s(420)==1
local Z,bq=0,0
for K,k in ipairs(r.a)do
local bY=k.p
if k.k=='co'then
local D=n.Cities()[k.c];local aC=aj.econState(D).id
k.v=w(60,A(k.v*(10000+({boom=k.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aC]+s(131)-66)/10000))
if a.Doom and a.Doom.hits()[k.c]and t()-a.Doom.hits()[k.c].d<7 then k.v=A(k.v*0.5);k.p=A(k.p*0.6)end
if s(60)==1 then local c6=s(2)==1;k.v=A(k.v*(c6 and 1.2 or 0.8));k.p=A(k.p*(c6 and 1.1 or 0.88));r.news={d=t(),s=e.name(k)..': '..F((c6 and er or ee)[s(4)])}end
if k.x then k.p=A(k.p*1.008)+1
if t()>k.x then k.p,k.v,k.x,k.dead=4,60,nil,true;r.news={d=t(),s=e.name(k)..b('fs~BÉÿÃVJGĞ‘AeBAÄÌT.')}end
else k.p=k.p+A((k.v-k.p)*0.05)end
k.p=w(4,A(k.p*(970+s(59))/1000));Z=Z+k.p;bq=bq+1
elseif k.k=='fx'then k.v=I(A(k.v*(995+s(9))/1000),10,4000);if s(220)==1 then k.v=A(k.v*0.6);r.news={d=t(),s=e.name(k)..b('fË yÅZAî^F*Ç&ùPH.')}end;k.p=w(5,k.p+A((k.v-k.p)*0.3)+s(5)-3)
elseif k.k=='coin'then k.p=I(A(k.p*(860+s(287))/1000),20,900000)end
if dC and k.k~='bond'and k.k~='fx'then k.p=w(4,A(k.p*0.62))end
k.h[#k.h+1]=bY;if#k.h>24 then table.remove(k.h,1)end
end
for K,k in ipairs(r.a)do if k.k=='fund'and bq>0 then local ag=Z/bq;if r.mean then k.p=w(50,A(k.p*I(ag/r.mean,0.5,1.5)))end end end
r.mean=bq>0 and A(Z/bq)or nil
if dC then r.news={d=t(),s=b('úJëGĞœLWMöFçEDM TOê.')}end
if r.news and r.news.d==t()and next(r.own)then a.log(b('Ğ‘'),r.news.s)end
r.q=(r.q or 0)+1
if r.q>=13 then r.q=0;local aI=0
for o,f in pairs(r.own)do local k=r.a[o];if k and f.n>0 then if k.k=='bond'then aI=aI+f.n*25 elseif k.k=='co'and not k.dead and not k.x then aI=aI+f.n*k.v*0.009 elseif k.k=='fund'then aI=aI+f.n*k.p*0.007 end end end
aI=A(aI/100);if aI>0 then j.cash=j.cash+aI;a.log(b('Ğ‘'),b('ıUqäùUf')..a.dollars(aI)..'.')end
end
end
function e.buy(...)return(c.F[7057]or c.cold(7057,function()return c,ai,b,e,r,a,s,Q,H end))(...)end
function e.sell(...)return(c.F[7058]or c.cold(7058,function()return c,b,e,r,a,Q,w,A end))(...)end
function e.look(o)local k,j=r.a[o],a.person
if n.S(a.hero)~=k.c then a.err=b('ì~PÜeC')..n.title(n.Cities()[k.c])..'.';return false end
if not aP.spend(120)then return false end
return c.tx(function()k.s=t();k.r=k.x and 0 or A(k.v*100/k.p);j.energy=w(0,j.energy-8);return true end)
end
function e.seen(k)if not k.s or t()-k.s>120 then return b('ĞùAÜNC~]FBs~@ÅG÷ÑŠÕMCAKXMCj.')end
if k.r==0 then return b('ÛPS:WCeFÄÌTFB&ADIADeG÷×A=pVÎësió')end
return k.r>=115 and b('ÛPSfAUFL+IÅVVF DYVWö[GĞùADÇ@Cs~.')or k.r<=87 and b('ÛPSfKVoBùVr j^FiWRV ^yZtGĞùALùUU.')
or b('ÛPSfyÎhs~FyÎ@GĞ¦UBÃ=.')end
function e.expose(o)local k,j=r.a[o],a.person
if not(k.x and k.s and t()-k.s<=120)then return false end
return c.tx(function()k.p,k.v,k.x,k.dead=4,60,nil,true;j.cash=j.cash+60;a.Politics.addFame(n.S(a.hero)or k.c,10);a.err=b('Ğ“   Ñ„Ñ„ . õ $60   +10.');if a.Past then a.Past.add(b('Û OyàZAs~FXeEÉf')..e.name(k)..'.')end;return true end)
end
function e.worth(p)return w(0,a.Biz.liquidationValue(p))+w(0,A((r.avg and r.avg[p.id]or p.lastProfit or 0)*45))end
function e.issue(...)return(c.F[7059]or c.cold(7059,function()return c,b,e,r,a,A end))(...)end
function e.buyback(p)local m,j=r.ipo[p.id],a.person;local v=A(e.worth(p)*m.s/100*1.1)if j.cash<v then a.err=b('ø ')..a.dollars(v)..'.';return false end
return c.tx(function()j.cash=j.cash-v;r.ipo[p.id]=nil;return true end)end
local f1=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dP)local p=a.Biz.firms[dP];local m=p and r.ipo[p.id];local B=m and a.Biz.liquidationValue(p)local ac,aI=f1(dP)if ac and m then a.person.cash=w(0,a.person.cash-A(B*m.s/100));r.ipo[p.id]=nil end
return ac,aI
end
local function ft(j,af)r.avg=r.avg or{}for h=#a.Biz.firms,1,-1 do local p=a.Biz.firms[h]r.avg[p.id]=A((r.avg[p.id]or p.lastProfit or 0)*0.85+(p.lastProfit or 0)*0.15)local m=r.ipo[p.id]if m then
local b9=A(w(0,p.lastProfit or 0)*m.s/100);local k=H(b9,w(0,p.cash));p.cash=p.cash-k;j.cash=w(0,j.cash-(b9-k))
m.m=I(m.m+((p.lastProfit or 0)>0 and 1 or-3),0,100)if m.s>50 and m.m<15 then
local l=p.name..b('fùuLWAdWrDGõjPQZAÊ@Yö.');a.Biz.closeAndSellFirm(h);a.log(b('Ğ‘'),l);if af then af.stopReason=l end
elseif not a.noEvents and not u.q[1]and s(40)==1 and n.S(a.hero)then u.push('sx_meet',{f=p.id,n=p.name})end
end
end
end
local function bx(k,i)local m=r.ipo[k.f];if m then m.m=I(m.m+i,0,100)end end
u.later('sx_meet sx_tip',125,function()return b,r,u,a,s,cL,Q,w,H,bx,A end)local function dB(k,x,E,B,z)local i=#k.h+1;local be,bu=k.p,k.p
for K,m in ipairs(k.h)do be,bu=H(be,m),w(bu,m)end
if bu-be<k.p*0.06 then be,bu=be-k.p*0.05,bu+k.p*0.05 end
local ci,c3
for h=1,i do local m=k.h[h]or k.p;local cz,cA=x+A((h-1)*B/w(1,i-1)),E+z-A((m-be)*z/w(1,bu-be));if ci then a.line(ci,c3,cz,cA);a.line(ci,c3+1,cz,cA+1)end;ci,c3=cz,cA end
end
local function ch(k)local f=k.h[w(1,#k.h-3)]or k.p;local i=A((k.p-f)*100/w(1,f));return(i>0 and'+'or'')..i..'%'end
local function fd(...)return(c.F[7060]or c.cold(7060,function()return b,e,r,a,n,du,dA,dB,Q,t,ch end))(...)end
local function ap(...)return(c.F[7061]or c.cold(7061,function()return b,e,r,a,du,dA,dB,fd,cL,Q,t,ch,A end))(...)end
c.reg('stock',{reset=function()r=aQ()end,week_end=function(j,af)
if not j.alive then return end
f7(j);ft(j,af)if next(r.own)and not a.noEvents and not u.q[1]and s(30)==1 and e.fee()and n.S(a.hero)then local o=1+s(H(9,#r.a-1));if r.a[o].k=='co'and not r.a[o].dead then u.push('sx_tip',{i=o,n=e.name(r.a[o])})end end
end,extra=function()return r end,setExtra=function(x)r=aQ();for h,J in pairs(x)do r[h]=J end end,deal_cards=function(ao)ao[#ao+1]={b('Ğ‘fùFsFJö'),function()r.i=nil;a.open('stock',1)end}end,
screens={stock=ap},})
end
do
local a=c.V
local H,w,I=c.math.min,c.math.max,c.math.clamp
local b,ar=a.L,a.roll
local n,aj,R,bo,u=a.World,a.Civic,a.Town,a.Works,a.Scene
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local Y={log={}}local e={}a.Alive=e
local cu={{'ÀjÇ&İXWPéJ'},{'ÀjÇ&RÃ^@i&Ë'},{'Ğ‘HVP&ÍÕİu'},{'ÀjÇ&*L^ÒOÊö'},
{'ıí u^'},{'ÀjÇ&ÍCûĞü'},{'Ğ“OMÎh'},{'ÀjÇ&ÒtFwÁ'}}function e.monument(i)return F(cu[(i-1)%#cu+1])end
local dn={flat={']éÊÎ@^'},bc={'-ù'},['13']={'Vhs~'},sq={''},['9']={''}}local b4={[13]={''},[19]={''},[20]={''}}
local function bS(d)local q=R.own[d];if not q then q={};R.own[d]=q end;return q end
local function aZ(d,cN)local aS=R.plan(d);local aq={}for o=1,aS.n do if cN(aS[o],o)then aq[#aq+1]=o end end
if#aq>0 then local o=aq[s(#aq)];return o,aS[o]end
end
local function as(d,l)table.insert(Y.log,1,{c=d,d=t(),s=l});Y.log[13]=nil
if d==n.S(a.hero)then a.log(b('Ğ“'),l)end
end
local function cF(d,o,W)local cX=W=='9'and s(#cu)or nil
bS(d)[o]={k='m',s=W,w=({['9']=6,sq=5,flat=14,bc=20})[W]or 16,ci=1,mn=cX}
return cX and e.monument(cX)or F(dn[W])end
local function dK(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function cC(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function ed(d)local v=n.Cities()[d].class
local aJ={'flat'}if v>=2 then aJ[2]='13'end
if v>=3 and a.year>=1925 then aJ[#aJ+1]='bc';aJ[#aJ+1]='bc'end
return aJ[s(#aJ)]end
function e.replace(d,o,W)local f=R.plan(d)[o]if not f or not dK(f)then return end
local bY=a.lower(R.nameOf(d,o))bo.drop(d,f);local l=cF(d,o,W)as(d,b('÷: ')..bY..b('GøBÑ^èÃCN ')..l..'.')R.touch();aj.refresh()end
local aV={}function aV.fix(d)
local o,f=aZ(d,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not o then return end
bS(d)[o]={k='alt',tt='house',cc=H(10,(f.c or 5)+3)}return b('÷å@^ XtuHJGĞ–Zù ÿÔWØAé=.')
end
function aV.new(d)local o=aZ(d,cC);if o then return b('øòDHMf')..cF(d,o,ed(d))..'.'end end
function aV.mon(d)local o=aZ(d,cC);if o then return b('Ğ‘N Xåf')..cF(d,o,s(2)==1 and'9'or'sq')..'.'end end
function aV.open(d)for h,G in pairs(bo.gone[d]or{})do local i=tonumber(h:match('^(%d+):'))if G~='x'and b4[i]then bo.gone[d][h]=nil;return b('÷VBXåf')..F(b4[i])..'.'end end
end
function aV.green(d)local o,f=aZ(d,dK);if not o then return end
local W=ed(d)if d==n.S(a.hero)and not a.noEvents and not u.q[1]and not(a.jailed and a.jailed())then u.push('al_green',{c=d,i=o,k=W,m=F(dn[W]),n=R.nameOf(d,o)});return end
e.replace(d,o,W)end
function aV.void(d)local o=aZ(d,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not o then return end
bS(d)[o]={k='alt',tt='ruin'}return b('Ğ•ÿÁ ~o@^ DSGõ é=@ÓğFÆåùCT.')end
function aV.worn(d)local o,f=aZ(d,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not o then return end
bS(d)[o]={k='alt',tt='house',cc=w(1,(f.c or 5)-2)}end
function aV.shut(d)local o,f=aZ(d,function(f)return f.t=='obj'and f.open and b4[f.k]and f.u>1 end);if not o then return end
bo.gone[d]=bo.gone[d]or{};bo.gone[d][f.k..':'..f.u]=t()
return b('ìHUf')..F(b4[f.k])..b('G÷e áJ[FEzÄó')end
function aV.lose(d)local o,f=aZ(d,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not o then return end
local l=a.lower(R.nameOf(d,o));bS(d)[o]={k='clear'}return b('Ğ yòÆTUf')..l..'.'end
local df,c9={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,aM)
local D=n.Cities()[d]if not D or D.ghost then return end
local aC=aj.econState(D).id
local i=0;for K,f in pairs(R.own[d]or{})do if f.k=='alt'or f.ci then i=i+1 end end
local cb=aC=='boom'or aC=='stable'and s(3)>1 or aC=='stagnant'and s(4)==1
aM=aM or cb and df[s(#df)]or not cb and c9[s(#c9)]
if i>=16 and aM~='green'and aM~='lose'and aM~='open'then return end
if aM=='new'or aM=='mon'then
local a2,aS=0,R.plan(d);for o=1,aS.n do if cC(aS[o])then a2=a2+1 end end
if a2<5 then return end
end
local l=aV[aM](d)if l then as(d,l)end
R.touch();if aM=='shut'or aM=='open'then aj.refresh()end
return l
end
function e.news()local g=Y.log[1];if g and t()-g.d<7 then return n.title(n.Cities()[g.c])..': '..g.s end end
function e.last(d)for K,g in ipairs(Y.log)do if g.c==d then return g.s end end end
local function fV(k)e.replace(k.c,k.i,k.k)end
u.later('al_green',126,function()return b,u,a,s,w,H,fV,as end)c.reg('alive',{reset=function()Y={log={}}end,week_end=function(j)
if not j.alive then return end
local d,i=n.S(a.hero),#n.Cities()if d and s(3)==1 then e.change(d)end
for K=1,2 do local v=s(i);if v~=d then e.change(v)end end
end,extra=function()return Y end,setExtra=function(x)Y=x or{};Y.log=Y.log or{}end,})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,R,aN=a.World,a.Civic,a.Town,a.Items
local function F(J)return b(J[1],J[2])end
local e={}a.Block=e
local bH={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'şÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ù'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}e.USE=bH
local b2=9
local function cm(O)return O==b2 and b('õ ')or F(bH[O][1])end
local cr={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aK(O)return{O,O,O}end
local dt={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local em=5
local function cJ(f)return f and f.k=='home'and 1.4 or em end
function e.large(bc)if bc.a=='build'then return bc.key=='rent'or tostring(bc.key):sub(1,2)=='g:'end
local f=bc.a=='floor'and R.own[bc.cid]and R.own[bc.cid][bc.i]return f and f.k~='home'or false
end
local function fX(d)return(aN.weeklyRoomRent(n.Cities()[d])or 6)/5 end
function e.fit(d,O)return(n.Cities()[d].class or 1)>=bH[O][6]end
function e.grid(d,o)
local f=R.own[d]and R.own[d][o]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={aK(1),aK(1),aK(1)}elseif f.k=='home'then local z=a.Works.homeAt(d,o);local i=z and a.Home.shape and#a.Home.shape(z)or 1;f.g={};for p=1,w(1,H(5,i))do f.g[p]=aK(b2)end
else return nil end
end
return f.g,f
end
local function dU(W)if W=='rent'then return{aK(1),aK(1),aK(1)}end
local O=cr[W:sub(3)]or 1
local ae={aK(O),aK(O==2 and 1 or O==4 and 1 or O==6 and 5 or O)}if O==5 or O==7 then ae[3]=aK(O)end
return ae
end
function e.made(f)f.g=dU(f.k);if f.k~='rent'then f.k='block'end;f.oc,f.q,f.z,f.pr=20,10,nil,nil end
local function cp(d)return aN.homePrice(n.Cities()[d])or 400 end
function e.cost(d,ae,f)local i=0
for p,q in ipairs(ae)do for K,O in ipairs(q)do i=i+(1+(p-1)*0.12)*(dt[math.abs(O)]or 1)/3 end end
return A(cp(d)*1.1*cJ(f)*i)end
function e.name(f)
if f.k~='block'then return b('Ğ—: ')..a.lower(cm(cr[f.k:sub(3)]or 1))end
local i,aG={},8
for K,q in ipairs(f.g)do for K,O in ipairs(q)do O=math.abs(O);i[O]=(i[O]or 0)+1;if O~=8 and i[O]>(i[aG]or 0)then aG=O end end end
return b('õCê&f')..a.lower(cm(aG))
end
local function a8(ae)local i={};for K,q in ipairs(ae)do for K,O in ipairs(q)do O=math.abs(O);i[O]=(i[O]or 0)+1 end end return i end
e.count=a8
function e.where(d,f)for o,m in pairs(R.own[d]or{})do if m==f then return o end end end
local ct={[-1]={{''},0.8,12},[0]={{''},1,0},[1]={{''},1.25,-19}}
function e.level(f,O)return ct[f.pr and f.pr[O]or f.rl or 0]or ct[0]end
function e.busy(f,O)return f.z and f.z[O]or f.oc or 70 end
local function gg(d,O)local i=0
for K,m in pairs(R.own[d]or{})do if m.g and not m.w then for K,q in ipairs(m.g)do for K,x in ipairs(q)do if math.abs(x)==O then i=i+1 end end end end end
return i
end
local eh={12,4,3,3,4,4,4}local ep={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bD={{{'÷eWÒNO'},0.7,0,{'ıLMréFKídRNGĞ˜]BÔNP TWEØ.'}},
{{'ú öÿ'},1.2,5,{'ş^QrFtu sîÊNÍÕRK=&FBÊWÁ.'}},{{'ı  ù'},2.2,10,{'Ğ“áhjNßçGĞ§oM ê&CAjèUN ùUFTP~ó'}},
}e.MGR=bD
local function gi(i)local h=0;for O=2,7 do h=h+(i[O]or 0)end return h end
function e.needsMan(f)return f.k~='home'and gi(a8(f.g))>3 end
function e.manPay(d,D)return w(5,A(a.Works.wage(d)*bD[D][2]))end
function e.fill(...)return(c.F[7062]or c.cold(7062,function()return eh,aj,b,e,bD,R,a,n,I,a8,H,gg end))(...)end
function e.take1(d,f,O,c1,i)if not e.fit(d,O)then return 0 end
local G,Z=bH[O],0
for p,q in ipairs(f.g)do for K,x in ipairs(q)do if x==O then Z=Z+G[2]*(p==1 and G[3]or G[4])end end end
if Z==0 then return 0 end
local o=e.where(d,f)return Z*ep[O]*(1+H(8,(i[O]or 1)-1)*G[5])*fX(d)*(aj.econState(n.Cities()[d]).mult or 1)*(o and R.address(d,o)or 1)*c1*(f.k=='home'and 0.5 or 1)end
function e.keep(d,f,i)i=i or a8(f.g)local ak=0;for O=1,7 do if i[O]then ak=ak+e.take1(d,f,O,1,i)end end
return A(ak*0.2),f.mg and f.mg.y or 0
end
function e.income(d,f)local i,Z=a8(f.g),0
for O=1,7 do if i[O]then Z=Z+e.take1(d,f,O,e.level(f,O)[2]*e.busy(f,O)/100,i)end end
local k,M=e.keep(d,f,i)return A(Z-k-M)end
function e.fixCost(d,f)return w(4,A(e.cost(d,f.g,f)*0.011*(10-(f.q or 8))))end
function e.fix(d,o)local ae,f=e.grid(d,o);local i,j=e.fixCost(d,f),a.person
if(f.q or 8)>=10 then return false end
if j.cash<i then a.err=b('ø ')..a.dollars(i)..'.';return false end
return c.tx(function()j.cash=j.cash-i;f.q=10;R.touch();return true end)
end
function e.value(d,o)local f=R.own[d]and R.own[d][o];if not f then return 0 end
local dS=A(R.land(d,o))if not f.g then return w(6,A(w(f.c or 0,dS+(f.b=='bld'and cp(d)*0.3 or 0))*0.9))end
local g=aj.econState(n.Cities()[d]).id
local a7=w(f.c or 0,dS+e.cost(d,f.g,f)*0.55)return A(a7*(0.55+0.04*(f.q or 8))*(0.85+0.002*(f.oc or 70))*(g=='boom'and 1.1 or g=='decline'and 0.8 or 1))end
function e.live(...)return(c.F[7063]or c.cold(7063,function()return b,ct,e,a,I,a8,Q,w,H,A end))(...)end
function e.hire(d,o,D)local K,f=e.grid(d,o);if not f then return false end
return c.tx(function()f.mg=D and{t=D,n=e.man(d,o,D),y=e.manPay(d,D)}or nil;R.touch()if D then a.log(b('ş'),e.name(f)..': '..a.lower(F(bD[D][1]))..', '..f.mg.n..'.')end
return true
end)end
function e.man(d,o,D)return aj.mayor({originId=d*23+o*5+D})end
function e.week(j,af)local ak=0
for d,by in pairs(R.own)do for K,f in pairs(by)do if f.g and not f.w then
ak=ak+e.income(d,f)for K,q in ipairs(f.g)do for h,O in ipairs(q)do if O<0 then q[h]=-O end end end
e.live(d,f,j)local k=f.add
if k and a.Works.tick(d,k,af)then
f.g[#f.g+1]={8,8,8};f.c=(f.c or 0)+(k.c or 0);f.add=nil;R.touch()local l=e.name(f)..b('fÑÜXVF^QríDó')a.log(b('÷'),l);if af and not af.stopReason then af.stopReason=l end
end
end end end
ak=A(ak-w(0,ak-250)*0.4)if ak<0 and j.cash+ak<0 then ak=-w(0,j.cash)end
j.cash=j.cash+ak
if af and ak>0 then af.earned=(af.earned or 0)+ak end
end
function e.fitCost(d,O,f)return w(4,A(cp(d)*cJ(f)*(0.02+0.3*w(0,dt[O]-0.5))))end
function e.set(...)return(c.F[7064]or c.cold(7064,function()return c,b,e,b2,R,a,A end))(...)end
function e.floorCost(d,ae,f)return A(cp(d)*0.75*cJ(f)*(1+#ae*0.12))end
function e.maxFloors(d)return H(5,2+(n.Cities()[d].class or 1))end
function e.addFloor(d,o)local ae,f=e.grid(d,o)
if not ae then return false end
if f.add and f.add.ct then a.err=b('Ğ­ŞCDHÇ.');return false end
if#ae>=e.maxFloors(d)then a.err=b('ÛCÌIDHÖÉOö.');return false end
a.Works.tender(a.Works.plan(d,o,'floor',nil,'me'));return true
end
local function d4(d,M)local ae={};for p=1,H(e.maxFloors(d),M=='bld'and 3 or 2)do ae[p]={-8,-8,-8}end;return ae end
function e.takeCost(d,M)return A(e.cost(d,d4(d,M))*0.4)end
function e.take(d,o)local f,j=R.own[d][o],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local a1=e.takeCost(d,f.b)if j.cash<a1 then a.err=b('ø ')..a.dollars(a1)..'.';return false end
return c.tx(function()
j.cash=j.cash-a1
R.own[d][o]={k='block',g=d4(d,f.b),c=(f.c or 0)+a1,oc=10,q=7};R.touch();e.open(d,o);return true
end)end
function e.has(d)for K,f in pairs(R.own[d]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function e.open(d,o)e.at={d,o};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function e_(...)return(c.F[7065]or c.cold(7065,function()return b2,a,cm end))(...)end
local function ap(...)return(c.F[7066]or c.cold(7066,function()return b,e,F,bH,a,n,e_,Q,H end))(...)end
local dc={{4,{'ù '}},{40,{'KËQSP@UI'}},{30,{'y+VP@UI'}},{70,{'áP@UI'}},{3,{'Ñ„ '}},{7,{'sîVPR+Sö '}},{6,{'ù '}}}
function e.figure(O,i,fG)return F(dc[O][2])..A(dc[O][1]*i*fG/100)end
local function fb(...)return(c.F[7067]or c.cold(7067,function()return c,aj,b,e,F,R,a,n,a8,w,H,A,cm end))(...)end
local function fc(...)return(c.F[7068]or c.cold(7068,function()return b,e,bD,F,a end))(...)end
local dj={{'home',{'ı  '}},{'rent',{'ı~Î@^'}},{'g:shop',{'ĞœoFñ ZÁ'}},{'g:rest',{'Ğ ÃOP@BÑ'}},{'g:cafe',{'şÑ„CZAT'}},
{'g:office',{'úÑ„p]Cê&'}},{'g:work',{'ĞœDLTWİue'}},{'g:hotel',{'Ğ“ù'}}}function e.label(W)for K,G in ipairs(dj)do if G[1]==W then return a.lower(F(G[2]))end end return W end
function e.price(d,W)return e.cost(d,dU(W))end
function e.raise(d,o)e.at={d,o};a.screen='raise'end
local function ff(...)return(c.F[7069]or c.cold(7069,function()return cr,b,dj,e,F,R,a end))(...)end
c.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(j,af)if j.alive then e.week(j,af)end end,screens={block=ap,raise=ff,lets=fb,letsman=fc}})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local n,aj,R,u,aP,a0,b0,aE=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local e={}a.Owner=e
local function aQ()return{o={},j={},v={},gone={}}end
local r=aQ()function e.get()return r end
local b5={{'ÎföM ùÑ„å'},{'fÑw^ ÏE+'},{'yå:WN ö'},{'HğfM[ÒtX'}}
local ev={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local eo={{'õ'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function c2(d,d3,ae)local z=ar(d*97+d3,951+ae,960)local aR=z%5<2
local bk=aj.mayor({originId=z}):match('%S+$')or''local az=F((aR and eo or ev)[z%8+1])..' '..a.Family.surname(bk,aR)return{cid=d,name=az,trust=a0.findTrust(d,az),role='',fem=aR,age=30+z%41,slot=6+d3%50,tr=z%6+1,tm=Q(z/8)%4+1,craftId=9}
end
local function fu(f,o)return f.t=='obj'and f.k..':'..f.u or'h'..o end
local function fE(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function gn(d,o,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return aj.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return ar(d*31+o,955,2)==1 and'm'or'p'end
if R.LAND[f.t]then return ar(d*31+o,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return w(0,(r.v[d]or 0)-t())end
function e.gone(az)return w(0,(r.gone[az]or 0)-t())end
function e.bury(az)r.gone[az]=t()+7 end
local dg={bank={'iÍ×T'},club={' '},church={'=DÇS'},field={'o ÚeV'},wood={' ÿ'},ruin={'=+& OJo'},free={'oŞDT'},house={' '}}
function e.mayor(d)local D=n.Cities()[d]if not D or D.ghost or a.Politics.mayorCid==d then return nil end
local g=a.Power.epoch(d);local W=d..':mayor';local l=r.o[W]or{}local m=c2(d,4000,g)local az=aj.mayor(D,true)m.name,m.fem,m.trust,m.craftId,m.slot=az,false,a0.findTrust(d,az),16,61
m.key,m.s,m.town,m.gone=W,l,true,e.vacant(d)m.role,m.place,m.trait=b('ÑÜeê'),b('Ğ '),a.Power.known(d)==nil and b('LÁ ÙFÃ]')or a.Power.known(d)and b('Á')or b(' Á')
return m
end
function e.of(d,o)local f=R.plan(d)[o];local B=f and gn(d,o,f)if not B or n.Cities()[d].ghost then return nil end
local m
if B=='m'then
m=e.mayor(d);if not m then return nil end
local W=d..':t'..o;m.deal=r.o[W]or{};m.dealKey=W
else
local W=d..':'..fu(f,o);local l=r.o[W]or{}
m=c2(d,f.t=='obj'and f.k*40+f.u or 2000+o,l.g or 0)m.key,m.s,m.deal,m.dealKey,m.gone=W,l,l,W,w(0,(l.v or 0)-t())m.role=dg[f.t]and F(dg[f.t])or b('ù: ')..a.lower(aj.placeName(f.k))m.place,m.trait=b('Ğ£ '),F(b5[m.tm]);if f.t~='obj'then m.craftId=ar(d+o,952,8)end
end
m.i,m.o,m.never=o,f,fE(f)return m
end
local function bN(m)r.o[m.key]=m.s;if m.dealKey then r.o[m.dealKey]=m.deal end;return m.s end
local eU=a.Market.homes
function e.notice(...)return(c.F[7070]or c.cold(7070,function()return aj,R,eU,Q,t,ar end))(...)end
function a.Market.homes(d)local ax={}for K,z in pairs(e.notice(d))do if z~=true then ax[#ax+1]=z end end
table.sort(ax,function(k,M)return k.price<M.price or k.price==M.price and k.tp<M.tp end)return ax
end
function e.ad(m)return m.o and not m.never and(m.o.t=='free'or m.o.t=='own'and m.o.o.k=='clear'or e.notice(m.cid)[m.i]~=nil)or false end
function e.sells(m)return m.o~=nil and m.gone==0 and(m.deal.a~=nil or e.ad(m))end
function e.worth(...)return(c.F[7071]or c.cold(7071,function()return e,R,a,n,w,A end))(...)end
function e.price(m)return m.deal.a or e.worth(m)end
function e.least(m)local h=e.ad(m)and 1 or m.town and 1.5 or({1.35,1.8,1.1,1.15})[m.tm]h=h*(1-(a.Odds.s(5)-5)*0.03)*(1-I(a.Odds.fame(m.cid),-60,60)/600)*(1-a0.findTrust(m.cid,m.name)/450)*(1-(m.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return w(3,A(e.worth(m)*h*(({0.55,0.3})[m.deal.f or 0]or 1)))end
local function eT(m,i)bN(m);m.deal.a=i;m.s.no=nil end
local function cj(m,bI)if m.key then bN(m).no=t()+bI end end
local function bT(m)if(m.gone or 0)>0 then a.err=b('Ğ—ÌIKí&ÚGøVhSV*z+NôLÕ@f')..m.gone..'.';return true end
if(m.s.no or 0)>t()then a.err=b('ıñIsåGÀäCLÕ@f')..m.s.no-t()..'.';return true end
if m.never then e.line=m.o.t=='hall'and b('ûĞ Q? Ğ ÜCNI? øBØJ? õéJÒæCÉäêÁ[ü.')or b('ûĞ­wÉeqÉGĞ­wÓêDØFBuE&ÏEÉäêÁFçELNü.');return true end
end
function e.bid(...)return(c.F[7072]or c.cold(7072,function()return c,b,e,a,aP,eT,bN,cj,bT end))(...)end
function e.coaxOdds(m)return a.Odds.talk(m.cid,({35,18,55,45})[m.tm]-(m.town and 5 or 0),a0.findTrust(m.cid,m.name))end
function e.coax(...)return(c.F[7073]or c.cold(7073,function()return c,b,e,a,aP,s,bN,H,t,cj,bT end))(...)end
local function dD(m,az,cM,bI,v)a.Politics.addFame(m.cid,-3)if a.Odds.hit((a.Odds.caught(m.cid,v)))then b0.openCase(m.cid,az,cM,bI,4);return true end
end
local function dL(m,i)local l=a.Street.get();local aJ=n.Cities()[m.cid].country;l.heat[aJ]=I((l.heat[aJ]or 0)+i,0,100)end
function e.pressOdds(m,fr)return a.Odds.scare(m.cid,22+(fr==2 and 25 or 0)+({0,-18,5,30})[m.tm]-(m.town and 12 or 0))end
function e.press(...)return(c.F[7074]or c.cold(7074,function()return c,b,e,a0,a,aP,dD,dL,bN,H,cj,bT end))(...)end
function e.kill(...)return(c.F[7075]or c.cold(7075,function()return c,aE,b,e,r,a,aP,I,dD,s,dL,w,H,t,cj,bT end))(...)end
function e.buy(...)return(c.F[7076]or c.cold(7076,function()return c,b,e,r,R,a end))(...)end
function e.go(d,o)e.at,e.line,e.sum={d,o},nil,nil;a.screen='owner'end
local et={{'ûúÇIKËQS? ÷MÌG÷MÈtPü.'},{'ûĞ•AÄRdÁ*HêFwEê&GĞ•A=ÁôFwODü.'},{'ûì~MGúDe]FTü.'},{'ûÛ XİÚ? øAXİÚ? Ğ­wÿÁ DOü.'}}
local function dz(aq)for h,M in ipairs(aq)do if M then a.btn(8+(h-1)%2*236,420+Q((h-1)/2)*62,228,56,M[1],M[2])end end end
local function cR(m,f9,gd)a.header(m.name,f9)a.card(8,72,116,132);a.Face.who(11,79,1.1,m,m.s and m.s.f and 2 or nil)a.bold(136,80,m.age..b(' '),330,19);a.text(136,108,m.trait,330,17)
a.text(136,134,b('ı ')..(m.r or a0.findTrust(m.cid,m.name))..b('  100'),330,17)a.wrap(e.line or gd,220,444,26,5)end
local function dR(m,aM)return function()a.confirm(b('ÀAÆDØ?'),m.name..b('GÀYùÍN pQFB]ö*zÔWÎ.'),function()e.kill(m,aM)end,b('Ğ˜'))end end
local function dO(m)local k,M=a.Odds.guess(e.worth(m),m.cid*41+m.i)return k and b('À-ÊtFÃEDM ')..a.dollars(k)..b('â€“')..a.dollars(M)..'.'or b('øDÿhùUPRC=NfJEMJ.')
end
local function dE()local m=e.at and e.of(e.at[1],e.at[2])if not m or n.S(a.hero)~=m.cid then a.screen=n.S(a.hero)and'town'or'map';return end
return m
end
local function ap(...)return(c.F[7077]or c.cold(7077,function()return et,b,e,a0,F,R,a,dz,dE,Q,cR,dO,dR,w,H,bT end))(...)end
local function e8(...)return(c.F[7078]or c.cold(7078,function()return b,e,R,a,I,dE,Q,cR,dO,w end))(...)end
local function e7(...)return(c.F[7079]or c.cold(7079,function()return b,e,F,R,a,n end))(...)end
function e.reporter(d)local D=n.Cities()[d]if not D or D.ghost or D.class<2 then return nil end
local P=r.j[d]or{g=0,r=0}if(P.v or 0)>t()then return nil end
local m=c2(d,3000,P.g or 0);m.s,m.j,m.craftId,m.slot={},P,15,60
m.r=I(50+Q(P.r/2),0,100);m.honest=m.tm==2 or m.tm==3
m.role,m.place,m.trait=b(''),b('Ğ ù'),m.honest and b('NFwM')or b('NFwsTÔ')return m
end
local eG={{'û{n}fSVFXiPLï uü'},{'ûĞ“e@LM[ëğFT {n}ü'},{'û{n}İiMÜYhFTN[F=Pü'},{'ûĞ˜LöW {n}fEFVÃAAK~ü'}}
local ej={{'ûúËBUF{n}?ü'},{'û{n}qUIÆsiü'},{'û÷tIØäVFÆXiC{n}RCXNMü'},{'ûõLB{n}RCKeJ[W*jÇ&^ü'}}
local function cB(...)return(c.F[7080]or c.cold(7080,function()return ej,b,eG,r,F,a,n,I,s,H,t end))(...)end
local function fe(...)return(c.F[7081]or c.cold(7081,function()return c,b,e,r,a0,a,n,aP,cB,dz,s,cR,dR,w,H,t end))(...)end
local function av(j)for h,l in pairs(r.o)do if not l.g and not l.a and not l.f and not l.m and(l.no or 0)<t()then r.o[h]=nil end end
for h,G in pairs(r.gone)do if G<t()-1 then r.gone[h]=nil end end
for h,G in pairs(r.v)do if G<=t()then r.v[h]=nil;if h==n.S(a.hero)then a.log(b('ĞœÑ'),b('õ OCVhÑf')..aj.mayor(n.Cities()[h])..'.')end end end
local d=n.S(a.hero);local m=d and j.alive and e.reporter(d)
if not m then return end
local P=m.j
if a0.findTrust(d,m.name)>=55 and P.r<25 then P.r=25;r.j[d]=P end
if a.Street.get().rep>=25 and s(3)==1 then P.r=w(-100,P.r-3);r.j[d]=P end
if P.r~=0 and(P.hush or 0)<t()and s(6)==1 then
if(P.paid or 0)>t()or P.r>=25 then cB(d,P,true)elseif P.r<=-25 then cB(d,P,false)end end
end
function e.news()if r.last and t()-r.last.d<7 then return b('Ğ“: ')..r.last.s end end
c.reg('owner',{reset=function()r=aQ();e.at,e.sum,e.line=nil,nil,nil end,week_end=av,extra=function()return r end,setExtra=function(x)r=aQ();for h,J in pairs(x or{})do r[h]=J end end,
deal_cards=function(ao)local d=n.S(a.hero);local D=d and n.Cities()[d];if not D or D.ghost then return end
ao[#ao+1]={b('úÑŠU:@^FSFt'),a.go('ads')}local m=e.reporter(d);if m then ao[#ao+1]={b('Ğ–: ')..m.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=ap,bid=e8,ads=e7,press_man=fe},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local n,aj,aN,R,aw=a.World,a.Civic,a.Items,a.Town,a.Biz
local function F(J)return b(J[1],J[2])end
local b3=36
local y={pick=nil}a.Ward=y
local di={{'ù'},{''},{' '},{''}}local eH={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘ö'},{'ı'}}
local eF={{'÷'},{'Ğ—'},{'õ'},{'ş'},{'À'},{'ú'}}local en={{'õÁ'},{'À'},{'Ğœù'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function y.count(d)return R.districts(n.Cities()[d])end
local function bR(d,G)local i=y.count(d)if i<2 then return 0 end
local q=ar(d*37,981,100)<=45 and 1 or 1+ar(d*41,982,i-1)local l=ar(d*43,983,i-1)local j=(q+l-1)%i+1
return G==q and 1 or G==j and-1 or 0
end
function y.name(d,G)local i=y.count(d)if i<2 then return b('ı')end
if G==1 then return b('Ğ¦')end
local q=bR(d,G)local fR=q>0 and eH or q<0 and eF or en
return F(fR[(ar(d*47,984,6)+G)%6+1])end
function y.kind(G)return F(di[G]or di[4])end
function y.of(o)return Q((o-1)/b3)+1 end
function y.base(d,G)local D=n.Cities()[d]local fS=D.d and D.d.poor and D.d.poor/w(1,D.d.pop or 1)or 0.3
local J=4.2+(D.class or 1)*0.6-fS*3+bR(d,G)*3+ar(d*53+G,985,3)-2
return I(A(J),1,10)end
function y.shift(d,G)return bR(d,G)*3 end
local dX={}function y.info(...)return(c.F[7082]or c.cold(7082,function()return y,b3,R,n,I,w,dX,H,A end))(...)end
function y.word(B)return B>=9 and b('UIÚQ')or B>=7 and b('')or B>=5 and b('+ÏEáQT')or B>=3 and b('')or b('ÿ')end
function y.land(d,o)local G=y.of(o);return(0.7+0.06*y.base(d,G))*(G==1 and y.count(d)>1 and 1.1 or 1)end
local function ca(p)for o,f in pairs(R.own[p.cid]or{})do if f.f==p.id and f.k=='firm'then return o end end
end
function y.firm(p)if not p.id then return p.d or 1 end
local o=ca(p)if not o then R.settle(p.cid);o=ca(p)end
return I(o and y.of(o)or 1,1,y.count(p.cid))
end
function y.trade(p)local G=y.firm(p);local o=p.id and ca(p)return(0.8+0.04*y.info(p.cid,G).wealth)*(o and 1+(R.address(p.cid,o)-1)/3 or 1)end
function y.raid(...)return(c.F[7083]or c.cold(7083,function()return y,a,n end))(...)end
function y.open(d,bK,G)local ac,p
if bK==6 and a.Under then ac,p=a.Under.openBookie(d,false,aw.start(6))else ac,p=aw.openNew(d,bK,aw.start(bK))end
if not ac then return false,p end
a.Power.settle(aw.firms[#aw.firms],{d=G})return true
end
function y.moveCost(p)return w(20,A(aw.FORMATS[p.fmt][4]*0.25))end
function y.move(...)return(c.F[7084]or c.cold(7084,function()return c,y,b,R,a,ca end))(...)end
local function bb()for i,p in ipairs(aw.firms)do if y.pick and p.id==y.pick.id then return p,i end end end
local function fg(...)return(c.F[7085]or c.cold(7085,function()return aw,y,b,a,n,bb end))(...)end
function y.choose(bK)y.pick={fmt=bK};a.screen='shady'end
function y.risk(p)y.pick={id=p.id};a.screen='shady'end
local function fK(f)if f.t=='own'then return f.o.k=='m'and 3 or(f.o.k=='lot'or f.o.k=='clear')and 99 or 1 end
if f.t=='obj'then return aj.private(f.k)and 4 or 2 end
if f.t=='house'then return 5 end
if f.t=='free'or f.t=='wood'or f.t=='field'or f.t=='ruin'then return 99 end
return 2
end
function y.list(d,G)local aS,aq=R.plan(d),{}for o=(G-1)*b3+1,H(aS.n,G*b3)do
local l=fK(aS[o])if l<99 then aq[#aq+1]={i=o,s=l,c=aS[o].c or 0,k=aS[o].k or 0}end
end
table.sort(aq,function(k,M)if k.s~=M.s then return k.s<M.s end;if k.k~=M.k then return k.k<M.k end;if k.c~=M.c then return k.c>M.c end;return k.i<M.i end)return aq
end
local function a3(...)return(c.F[7086]or c.cold(7086,function()return b,R,a end))(...)end
local function fh(...)return(c.F[7087]or c.cold(7087,function()return y,b,R,a,n,a3 end))(...)end
function y.show(d,G)R.cid=d;a.open('wards',G or 1)end
c.reg('ward',{reset=function()y.pick,dX=nil,{}end,screens={wards=fh,shady=fg}})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local n,ai,u,aP=a.World,a.Hero,a.Scene,a.Week
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local al={{{'şÑ„'},160,26,1,0,{{'À  '},{'ú  '},{'şÑ„CAHÎ'},{'Ğ  '}},9},{{'À'},90,15,1,0,{{'şeT DzT'},{'Ğ—'},{'Ğ‘MÁqVá'},{'ÀEToC J'}},2},
{{'Ğ“ù'},700,92,2,0,{{'ıÁ  '},{'÷tÎC^Q'},{'ø^LBP^'},{'ıİ^×HØÎ'}},9},{{'ş'},900,120,2,1908,{{'ş'},{'ıOBEÕj'},{'À '},{'÷îí@N'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“eğCVá'},{'Ğ ^×W*HYUt'},{'Ğ¦UqyÑŠU'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'ĞœSIALÕ'},{'ĞœYéEEÔO'},{'Ğ›Ìqğ'},{'ÀBAKğ'}},19},
{{'Ğ¤'},350,48,1,0,{{'şÑ„  '},{'ĞœYéEA'},{'Ğ¯  Á'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ ö'},{'÷ '},{'ĞœíA×ù'},{'ú+@@SV ö'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘  ö'},{'Ğ¢iësî'},{'ÀHWè^'}},20},{{'şÑ„'},240,37,2,0,{{'şğhADH'},{'÷èYé^qN'},{'şÑ„  '},{'Ğ“ihéY'}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥FçFğ'},{'ú  '},{'õÁ  '},{'À~AAàá'}},9},{{'Ğ‘-ù'},1900,225,3,1925,{{'ĞØQqXz'},{'÷OVCyÿÃÊ'},{'Ğ˜ULqLÁ&ğ'},{'ĞœSğCÑ„FE^Q'}},11},
}local r={l={}}local e={}a.Serv=e
e.KIND=al
function e.list()return r.l end
local function bW(z,f)return(ar(z.c*13+z.k*7,861+a.year*12+a.current(),4)+f*(z.c%2==0 and 1 or 3))%4 end
local function d_(z)local i=0;for K,x in ipairs(r.l)do if x~=z and x.k==z.k and x.c~=z.c then i=i+1 end end;return i end
function e.cost(z)return A(al[z.k][2]*0.6*z.v)end
function e.week(...)return(c.F[7088]or c.cold(7088,function()return ai,al,a,n,s,H,d_,A,bW end))(...)end
function e.open(...)return(c.F[7089]or c.cold(7089,function()return c,al,b,r,F,a,n end))(...)end
function e.stand(...)return(c.F[7090]or c.cold(7090,function()return c,al,b,F,a,n,aP,H,t,bW end))(...)end
local function cG()return r.l[r.who or 1]end
local function fY(i)local z=cG();if z then z.r=I(z.r+i,5,100)end end
u.ext.hrep=function(K,J)fY(J);return b('ıyHC s+U ')..(J>0 and'+'or'')..J..'.'end
u.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return u end)local dh={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function av(j,af)if not j.alive then return end
local Z=0
for h=#r.l,1,-1 do local z=r.l[h]local k,M=e.week(z);z.last=k-M;Z=Z+k-M
z.same=(z.was==z.o)and H(5,(z.same or 0)+0.5)or 0;z.was=z.o
local cN=bW(z,z.o)z.r=I(z.r+({-2,0,1,2})[cN+1],5,(n.S(a.hero)==z.c or z.m)and 100 or w(45,z.r-2))if z.m and z.r<80 and s(3)==1 then local aG=1;for f=2,4 do if bW(z,f)>bW(z,aG)then aG=f end end;if s(3)>1 then z.o=aG end end
end
if Z>250 then Z=Z-A((Z-250)*0.35)end
r.sum=Z
if Z>=0 then j.cash=j.cash+Z;if af and Z>0 then af.earned=(af.earned or 0)+Z end
else
local aA=-Z
if j.cash>=aA then j.cash=j.cash-aA
else j.cash=0;local B=1;for h,z in ipairs(r.l)do if(z.last or 0)<(r.l[B].last or 0)then B=h end end
local z=table.remove(r.l,B);local l=F(al[z.k][1])..', '..n.title(n.Cities()[z.c])..b(':Rt*QMFs+UCsåÓ.');a.log(b('÷Á '),l);if af then af.stopReason=l end end
end
if a.noEvents or u.q[1]or t()<(r.next or 0)then return end
for h,z in ipairs(r.l)do if z.c==n.S(a.hero)and s(4)==1 then r.who=h;r.next=t()+28;u.push(dh[s(#dh)],{c=z.c});return end end
end
local function e9(...)return(c.F[7091]or c.cold(7091,function()return al,b,e,r,F,a,n end))(...)end
local function ap(...)return(c.F[7092]or c.cold(7092,function()return c,al,b,e,r,F,a,n,e9,d_,A end))(...)end
c.reg('serv',{reset=function()r={l={}}end,week_end=av,extra=function()return r end,setExtra=function(x)r=x or{};r.l=r.l or{}end,deal_cards=function(ao)ao[#ao+1]={#r.l>0 and b('ì+Uf')..#r.l..b('ãR+S ')..a.dollars(r.sum or 0)or b('úåIÃOFoFTöFğ]'),function()r.i,r.far=nil,nil;a.open('serv',#r.l>0 and 1 or 2)end}end,
screens={serv=ap},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,aB,ah,ai,aj,aE=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local C={next=120};a.Foe=C
local eA={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function r()return C.e or eA end
local eE={law={{''},{'+VQS'},{'=J&rÙù'},{''}},
trade={{''},{' '},{'oÒÁèoV'},{'ù Ñ„'}},power={{'pIŞO'},{'=J& XSBŞO'},{'jÃMSIÑO'},{'ÔQP DYù'}},
street={{''},{''},{' '},{']]hoÜeê'}},}local ew={{'Ğ'},{'õ'},{'Ğ“'},{'Ğ—'},{'Ğœ'},{'Ğ '},{'÷Á'},{'Ğ­'}}
local eN={{'Ğ'},{'õ'},{'Ğ—'},{'Ğ˜'},{'Ğœ'},{'Ğ '},{'÷'},{'Ğ­'}}local function ck(bk,aR)if aR==nil then aR=s(3)==1 end
bk=bk or aj.mayor({originId=400+s(900)}):match('%S+$')or'ĞÑ€Ğ»Ğ¾Ğ²'
return F((aR and eN or ew)[s(8)])..' '..(aR and a.Family and a.Family.surname(bk,true)or bk),aR
end
C.somebody=ck
function C.title(g)g=g or r();return F(eE[g.p][g.r])end
function C.age(g)return a.year-(g or r()).by end
function C.alive()return C.e and not C.e.st end
local function eX(l)return(l:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function cZ(l)local g=C.e;if not g then return end;g.hist[#g.hist+1]={a.year,l};if#g.hist>6 then table.remove(g.hist,1)end end
local function aX(i)local g=r();g.h=I(g.h+i,0,100);return i<0 and b('õOBáÊN.')or b('õ .')end
u.ext.hate=function(K,J)return aX(J)end
local function aA(j,i)if j.cash<i then a.err=b('øCQN@UÏ:Rß')..a.dollars(i);return true end end
local function cD(j,aD,bP)return w(bP,H(A(j.cash*aD),50000))end
local function aL(o,a7)return s(100)<=I(a7+((a.person.stats or{})[o]or 5)*6,8,92)end
local function bb()for K,p in ipairs(a.Biz and a.Biz.firms or{})do if not p.illegal and not p.conserved then return p end end end
local function bJ(i)local v=n.S(a.hero);if v then ah.addFame(v,i)end end
local eM={post={'õj@áJÓIÃFXeE{u|=} {J|J}Ü~j.'},till={'ÛPSFT {u|=}ÍLÁ@UAôhTFAÉäYJ.'},
share={'ÛrVòYö XŞOU]GĞ­w{u|=} {sKZ|sKZ}.'},cards={'Û sòBTÎ DY^PÁFw {Ï|Á}Í.'},
truth={'õAKTs& XOZA{Ï|Á} BÁË.'},lie={'ÛWYòWFABLIOB&wÉXNZ.'},shop={'õCSEOiZE{Ï|Á} àË.'},
love={'ÛPÃCÒtôSV^FXeE{u|=} {öZ|öZ}.'},blood={'õOBáJdIE=+D.'},}local function cV(k,j,z,aU,bk,bR)local v=n.S(a.hero)or a.person.home
C.e={n=k.n,f=k.f and true or false,by=a.year-I(ai.age(a.person)-4+s(9),17,60),p=j,r=bR or 1,h=z,why=aU,b=t(),d=0,c=v,hist={}}C.next=t()+150+s(120)a.Past.add(b('øMPOf')..k.n..'.',true)return b('Ğ£PdrZ[POGú ODÁPÃCPjfûıSüFûõOü.')
end
C.make=cV
local function fm(k)local v=aE.addContact(k.n,b('DHC=^DØ'),n.S(a.hero)or 1,35);C.next=t()+300+s(200);return v.name..b('ÒLIP =^.')end
u.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return C,b,u,a,cD,s,bJ,bb,fm,cV,w,H,t,ck,aL end)local function fy(j,i)i=H(w(0,j.cash),i);j.cash=j.cash-i;return b('ÀXLß')..a.dollars(i)..'.'end
u.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return C,ai,b,_,aB,ah,r,u,a,n,cD,I,s,bJ,bb,Q,aX,fy,w,H,aA,t,A,aL end)function C.burn()local p=bb();if p then p.cond=w(1,p.cond-3);return end
local z=a.Items.ownedHome[n.S(a.hero)or 0];if z then z.cond=w(1,(z.cond or 8)-3)end
end
function C.gone(f6)local g=C.e;if not g then return end;g.st=f6;g.end_=t();C.next=t()+1500+s(1200)end
function C.peace(j,cS)local g=C.e;if not g then return b('Ğœ.')end
g.h=0;C.gone(cS and'kin'or'peace');C.ally=t()+200
aE.addContact(g.n,cS and b('')or C.title(g),n.S(a.hero)or g.c,50)j.stress=w(0,(j.stress or 0)-20)a.Past.add((cS and b('õO DJ HÁf')or b('À^ZpIKCYPOf'))..g.n..'.',true)
return b('õOBuZdGĞ¢LIPd ÃIY&qyÌ+&.')end
local function at(h,k)local g=r();k=k or{};k.n,k.f,k.c=k.n or g.n,k.f==nil and g.f or k.f,n.S(a.hero);return u.push(h,k)end
local function cY(aD,bP)local i=cD(a.person,aD,bP);return{m=a.dollars(i),v=i}end
function C.meet()local ab={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ab[#ab+1]='fo_post';ab[#ab+1]='fo_post'end
if bb()then ab[#ab+1]='fo_shop';ab[#ab+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ab[#ab+1]='fo_love'end
local i,p=ck()if u.push(ab[s(#ab)],{n=i,f=p,c=n.S(a.hero)})then C.next=t()+260+s(200)end
end
function C.options()
local g,j,ab=r(),a.person,{'fo_rumor'}local function au(h,i)if h~=g.last then for K=1,i or 1 do ab[#ab+1]=h end end end
local P,p,bv=a.Jobs.current,bb(),a.Items.ownedHome[n.S(a.hero)or 0]if ah.mayorCid>0 then au('fo_audit',3)end
if P and ah.mayorCid==0 then au('fo_boss')end
if g.p=='law'then au('fo_fine',2);if g.r>=2 then au('fo_search',3)end
elseif g.p=='trade'then if p then if a.Biz.retail(p)then au('fo_price',3)end;au('fo_master',2)elseif P and g.r>=3 then au('fo_owner',3)end
elseif g.p=='power'then if p or bv then au('fo_permit',3)end
else au('fo_night',3);if(p or bv)and g.h>=55 then au('fo_burn',2)end end
return ab
end
function C.act()local g,j=C.e,a.person
C.next=t()+280+s(220)-g.h
local cc;for o,h in ipairs(a.Family and a.Family.kids or{})do if not g.kin and a.Family.kidAge(h)>=19 and not h.away then cc=o end end
if cc and s(3)==1 then g.kin=1;return at('fo_kin',{m=a.Family.kids[cc].n,k=cc})end
if g.h<=18 then return at('fo_peace')end
if g.r==4 and g.h>=60 and t()-g.b>=4000 and not g.fin then g.fin=1;g.used={};return at('fo_end')end
if g.weak then g.weak=nil;return at('fo_down',cY(0.08,12))end
local ab,cn={},g.used or{};g.used=cn
for K,h in ipairs(C.options())do if(cn[h]or 0)<3 then ab[#ab+1]=h end end
if not ab[1]then g.used={};C.next=t()+700+s(400);return at(g.h>=50 and'fo_end'or'fo_peace')end
local h=ab[s(#ab)]cn[h]=(cn[h]or 0)+1;g.last=h;cZ(F(u.defs[h].t))
local x=(h=='fo_fine'or h=='fo_permit')and cY(0.03,8)or h=='fo_master'and cY(0.05,20)or nil
return at(h,x)end
local function av(j)local d=n.S(a.hero)if not j.alive or a.noEvents or not d or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local g=C.e
if C.heir and t()>=C.heir[3]and not C.alive()then
local z=C.heir;C.heir=nil;local i,p=ck(z[1]:match('%S+$'),false)cV({n=i,f=p},z[2],45,'blood',nil,2);C.e.by=a.year-26
at('fo_news',{m=C.title()});return
end
if not g or g.st then
if g and(g.st=='peace'or g.st=='kin')and t()>=(C.ally or 0)and s(4)==1 then C.ally=t()+700+s(500);at('fo_ally');return end
if t()>=C.next and ai.age(j)>=18 and ai.age(j)<68 then C.meet()end
return
end
if(g.away or 0)>t()or(g.quiet or 0)>t()then return end
local v=a.Mayor and a.Mayor.camp
if v and v.cid==d and g.p=='power'and g.voted~=v.day then g.voted=v.day;at('fo_vote');return end
if g.news then g.news=nil;if at('fo_news',{m=C.title()})then return end end
if t()>=C.next and n.C(a.hero)==(n.Cities()[g.c]or{}).country then C.act()end
end
local function gq()local g=C.e
if not g or g.st=='dead'or g.st=='shot'then return end
local k=C.age(g)if k>58 and s(100)<=(k-57)*1.3 then local fj=not g.st;C.gone('dead');a.Past.add(b('Ğ£L DåPOf')..g.n..'.',true);if fj then at('fo_dead',{m=C.title(g)})end;return end
if g.st or(g.away or 0)>t()then return end
if g.r<4 and s(100)<=30 then g.r=g.r+1;if g.r>(g.top or 1)then g.top=g.r;g.news=1 end;a.log(b('õ'),g.n..b(':  ')..C.title(g)..'.');cZ(b('øV@Y]Df')..C.title(g))
elseif s(100)<=12 then g.weak=1;g.r=w(1,g.r-1)end
g.h=w(0,g.h-1)end
local cW=_.mercy
function _.mercy(S)local i,aU=cW(S);local g=C.e
if g and g.p=='law'and g.r>=3 and g.st~='dead'and g.st~='shot'and(n.Cities()[g.c]or{}).country==S.country then i=g.st and i+12 or(g.away or 0)<=t()and A(i*0.6)or i end
return i,aU
end
local function a1()return w(12,A(a.person.cash*0.02))*r().r end
C.DO={{{'ÀÈÆOVi'},function(g)return I(38+a.person.stats[5]*5-Q(g.h/2),5,90)end,nil,function(j,g,ac)return ac and b('Ğ“ViZAEsåGøAORCzïÙ.')..' '..aX(-16)or b('ÀLÄC[IoÔ Ee.')..' '..aX(5)end},
{{'÷yOI^äQ'},function()return I(40+a.person.stats[4]*5,20,92)end,a1,function(j,g,ac)local i=ac and 18+s(14)or 4;g.d=H(100,g.d+i);return(ac and b('øÁ[ôSVW*jÇöqÁ]h&.')or b('ú .'))..b(' ş +')..i..'.'end},
{{'úÈ^äQPÜN'},function()return 100 end,nil,function(j,g)g.d=g.d-40;g.r=w(1,g.r-1);bJ(4);return b('õÌIeôMJPGõOrL@Y]D.')..' '..aX(14)end,40},
{{'ÀîÈ^äQqKVÈo'},function(g)return I(50+g.d/3,20,90)end,nil,function(j,g,ac)if ac then g.quiet=t()+730;return b('ıB~BdRCHÔ.')end;g.d=g.d-20;return b('ÀËPò Å.')..' '..aX(10)end,40},
{{'ÀL+ÈË*HËHÅ'},function(g)return I(30+Q(g.d/2),20,85)end,nil,function(j,g,ac)g.d=0;if ac then g.away=t()+1095;g.r=w(1,g.r-2);a.Past.add(b('õO ÓÁëA~f')..g.n..'.',true);return b('Ğ¢A~BöGÛN ó')..' '..aX(20)end;return b('ÀíKLdI@ DYj.')..' '..aX(15)end,80},
{{'ø×ÇIÙ×V'},function(g)return I((aB.sneak(52))-g.r*4,10,85)end,a1,function(j,g,ac)if ac then g.r=w(1,g.r-1);return b('õMoFqÔùGĞ§oÖÔ@Y.')..' '..aX(20)end;_.openCase(n.S(a.hero)or 1,b('Ğ£HqÄÚQSDØ'),80,60,7);return b('Ğ¥ÙÎRòÊ Ñ„jZö OFt WäZGĞ‘NW.')..' '..aX(12)end},
}function C.ready()return C.alive()and t()-(r().did or-99)>=28 end
function C.doit(...)return(c.F[7093]or c.cold(7093,function()return c,C,b,F,a,n,s,aA,cZ,t end))(...)end
local function bx(g)return g.st=='dead'and b(' ')or g.st=='shot'and b('áJ[ëá')or g.st=='kin'and b(' ')or g.st and b(' ')
or(g.away or 0)>t()and b(' ö')or(g.quiet or 0)>t()and b('')or g.h>=75 and b('')or g.h>=45 and b('ÉäDZ')or g.h>=20 and b('')or b('KAá')end
local function ap(...)return(c.F[7094]or c.cold(7094,function()return C,b,u,F,a,eM,eX,Q,w,bx,t,A end))(...)end
c.reg('foe',{reset=function()C.e,C.next,C.heir,C.ally,C.say=nil,90+s(160),nil,nil,nil end,week_end=av,year_end=gq,extra=function()return{e=C.e,n=C.next,h=C.heir,a=C.ally}end,
setExtra=function(x)C.e,C.next,C.heir,C.ally,C.say=x.e,x.n or t()+120,x.h,x.a,nil;if C.e then C.e.hist=C.e.hist or{}end end,deal_cards=function(ao)local g=C.e;if g then ao[#ao+1]={b('õ: ')..g.n..' Â· '..bx(g),function()C.say=nil;a.screen='foe'end}end end,
screens={foe=ap},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,ai,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local s=u.dice
local function t()return a.elapsed or 0 end
local V={due={},next=150,sown={},n=0};a.Echo=V
local function aL(o,a7)return s(100)<=I(a7+((a.person.stats or{})[o]or 5)*6,8,92)end
local function aA(j,i)if j.cash<i then a.err=b('øCQN@UÏ:Rß')..a.dollars(i);return true end end
local function aD(j,c1,bP)return w(bP,H(A(j.cash*c1),60000))end
local function fo(j,i)j.cash=j.cash+i;return a.dollars(i)end
local function bJ(i)local v=n.S(a.hero);if v then ah.addFame(v,i)end end
local function fU(h)local P=a.Jobs.current;if not P then return''end
P.basePay=w(4,A((P.basePay or P.weeklyPay)*h));P.weeklyPay=w(4,a.Jobs.effectivePay(a.person,P.basePay,P.craftId or 3))return b('Ğ–JV×CLI')..a.dollars(P.weeklyPay)..b('PR+Sö.')end
local function fN(k,bh,ba,gk)aE.addContact(k.n,b(bh,ba),n.S(a.hero)or 1,gk or 40);return k.n..b('ÒLIP =^.')end
local function eY(bh,ba,cM,bI,b9)_.openCase(n.S(a.hero)or 1,b(bh,ba),cM,bI,b9 or 14);return b('Ğ‘ .')end
local c8={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}V.BACK=c8
function V.remember(W,az,p)local M=c8[W]if not M or#V.due>=24 then return false end
for K,g in ipairs(V.due)do if g.k==M[1]then return false end end
if V.sown[M[1]]then return false end
if M[4]~=nil then p=M[4]end
if not az or p==nil or M[4]~=nil then az,p=a.Foe.somebody(nil,p)end
local E=M[2]+s(M[3]-M[2]+1)-1
V.due[#V.due+1]={k=M[1],d=t()+E*365+s(300),y=a.year,n=az,f=p and true or false,j=M.job and 1 or nil}return true
end
local e0=u.choose
function u.choose(o)local g=u.q[1]local ac=e0(o)if ac and g then
g.i=o;V.remember(g.k..o,type(g.a.n)=='string'and g.a.n~=''and g.a.f~=nil and g.a.n or nil,g.a.f)
if a.Habit then a.Habit.scene(g,o)end
end
return ac
end
u.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return V,ai,b,_,u,a,eY,s,bJ,fo,w,H,aA,fN,fU,A,aD,aL end)local eI={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function av(j)local d=n.S(a.hero)if not j.alive or a.noEvents or not d or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local v=a.Mayor and a.Mayor.camp
if v and V.voted~=v.day then
V.voted=v.day
local r=a.Street and a.Street.get and a.Street.get()local ab={}if(a.Mayor.took or 0)>0 then ab[#ab+1]='ec_ledger'end
if r and(r.rep or 0)>=6 or j.traits and j.traits.record then ab[#ab+1]='ec_theft'end
if ab[1]then local i,p=a.Foe.somebody();if u.push(ab[s(#ab)],{n=i,f=p,c=d})then return end end
end
for o,g in ipairs(V.due)do
if t()>=g.d then
if g.j and not a.Jobs.current then g.d=t()+180;g.w=(g.w or 0)+1;if g.w>12 then table.remove(V.due,o)end;return end
V.f=g.f
if u.push(g.k,{n=g.n,f=g.f,c=d,m=tostring(g.y)})then
table.remove(V.due,o);V.sown[g.k]=1;V.n=V.n+1
a.Past.add(u.say(u.defs[g.k].t,{})..b(':PLï[ ')..g.y..b(' .'),true)end
return
end
end
if V.doc and t()>=(V.docDay or 0)then
V.docDay=t()+365
if j.health<85 or(j.illness or 0)>0 then j.illness=0;ai.heal(j,20);a.log(b('Ğ—'),V.doc..b('PJPdWjFÓXSqÄZGĞ‘ÌQ].'))end
end
if t()>=V.next then
V.next=t()+260+s(300)local dv,ab=ai.age(j),{}for K,l in ipairs(eI)do if not V.sown[l[1]]and dv>=l[2]and dv<=l[3]then ab[#ab+1]=l[1]end end
local h=ab[1]and ab[s(#ab)]if h then local i,p=a.Foe.somebody();if u.push(h,{n=i,f=p,c=d})then V.sown[h]=1 end end
end
end
c.reg('echo',{reset=function()V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted={},80+s(200),{},0,nil,nil,nil end,week_end=av,extra=function()return{d=V.due,n=V.next,s=V.sown,k=V.n,o=V.doc,p=V.docDay,v=V.voted}end,setExtra=function(x)V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted=x.d or{},x.n or t()+100,x.s or{},x.k or 0,x.o,x.p,x.v end,
})
end
do
local a=c.V
local H,w,A,I=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,u,ai,a4=a.World,a.Scene,a.Hero,a.Jobs
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local L={on={},seen={},no={},lines={}};a.Habit=L
local eL=3
local a6={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for h=2,13 do a6['fc_'..h]=2 end
for K,h in ipairs(u.names())do if h:match('^q_')or h:match('^d_')then a6[h]=a6[h]or 2 end end
L.ROUTINE=a6
local eO={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function W(g)return g.k=='trip_offer'and'trip_offer:'..g.a.k or g.k=='trip_end'and'trip_end:'..(g.a.g or 1)or g.k end
local function as(l)L.lines[#L.lines+1]={t(),l};if#L.lines>8 then table.remove(L.lines,1)end end
local function bs(l)return(l:gsub(' Â· .*$',''))end
function L.did(h,o,aT,bd,ge)if L.off or L.no[h]or L.on[h]then return false end
local l=L.seen[h]if l and l[1]==o then l[2]=l[2]+1 else l={o,1};L.seen[h]=l end
if l[2]<(ge or eL)then return false end
L.on[h]={o,aT,bs(bd)};L.seen[h]=nil;a.dirty=true
return true
end
local dp={'ıJCÑwN[WjF~]hDHP MÚC+SGúUMfûıSüFûÀzÄğü.'}local function eb(g,o)return a6[g.k]and not(g.k=='hand_call'and o==1)and not(g.k:match('^care_')and o==#u.options(g))end
function L.scene(g,o)if L.busy or not eb(g,o)then return end
local f=u.options(g)[o]if L.did(W(g),o,u.say(u.defs[g.k].t,g.a),f and u.say(f[1],g.a)or'',a6[g.k])then g.r=g.r..'\n'..F(dp)end
end
function L.button(g,E)if L.off or not g.i or not eb(g,g.i)or L.on[W(g)]then return end
local h,l=W(g),u.options(g)[g.i]if not l then return end
a.btn(8,H(E,640),464,54,b('õ+IÈ FÕPä'),function()c.tx(function()L.no[h]=nil;L.on[h]={g.i,u.say(u.defs[g.k].t,g.a),bs(u.say(l[1],g.a))};L.seen[h]=nil;g.r=g.r..'\n'..F(dp);return true end)
end)end
function L.trip(...)return(c.F[7095]or c.cold(7095,function()return ai,a4,b,a,n,I,s,w,A end))(...)end
local at=u.push
local function f2(...)return(c.F[7096]or c.cold(7096,function()return L,u,a,as end))(...)end
function u.push(h,k)local z=not L.off and a6[h]and L.on[W({k=h,a=k or{}})]if not z or L.busy then return at(h,k)end
local i=#u.q
if not at(h,k)then return false end
local g=u.q[i+1]if not g then return true end
if h=='trip_offer'and z[1]<=2 then local l=L.trip(g.a,z[1]==2);if l then table.remove(u.q,i+1);as(l);a.log(b('ş^×HT'),l)end
else table.remove(u.q,i+1);if not f2(g,z)then table.insert(u.q,i+1,g)end end
return true
end
local f4=a4.workShift
function a4.workShift(gc)local k,M=f4(gc)local ad=a4.pendingEvent
if ad then
ad.key='shift:'..(a4.lastEventIdx or 0)local z=not L.off and L.on[ad.key];local f=z and ad.opts[z[1]]if f then
local cK=a.err
if f[2]then f[2]()end
a4.pendingEvent=nil;a.err=cK;as(ad.title..': '..a.lower(z[3]))end
end
return k,M
end
local fZ=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bL)local ad=a4.pendingEvent
if ad and ad.key then for o,f in ipairs(ad.opts)do if f[2]==bL and bL then
if L.did(ad.key,o,ad.title,f[1]:gsub(' %(.*$',''))then as(ad.title..b(':@JCN[Wj'))end
end end end
return fZ(bL)end
local f5=a.Events.spawn
function a.Events.spawn(aF,d)local ad=f5(aF,d)local z=not L.off and L.on['world:'..aF]
if z and a.Events.pending==ad and ad then
local h=a.Events.KINDS[aF];local f=h.o[z[1]];local cK=a.err
if f and f[2]and f[2](a.person,{cid=ad.cid or ad.seen or n.S(a.hero)or 1,left=ad.left})==false then f=h.o[#h.o];if f[2]then f=nil end;z={0,'',f and F(f[1])or''}elseif f then f={f[1]}end
if f and(not f[2]or f[2](a.person,{cid=ad.cid or ad.seen or n.S(a.hero)or 1,left=ad.left})~=false)then a.Events.pending=nil;as(F(h.t)..': '..a.lower(z[3]))end
a.err=cK
end
return ad
end
function L.world(aF,o)if not eO[aF]then return end
local h=a.Events.KINDS[aF]
if L.did('world:'..aF,o,F(h.t),(F(h.o[o][1]):gsub(' %(.*$','')))then as(F(h.t)..b(':@JCN[Wj'))end
end
function L.friend(d9,o,bd)local l=b('À ')..': '..F(a.Social.ASKS[d9])
if L.did('friend:'..d9,o,l,(bd:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then as(l..b(':@JCN[Wj'))end
end
function L.settleFriend()local q=a.Social.pendingReq;local z=not L.off and q and L.on['friend:'..q.tpl]
if not z then return false end
local az=q.name
if not a.Social.settle(z[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
as(az..', '..F(a.Social.ASKS[q.tpl])..': '..a.lower(z[3]));return true
end
function L.line()local l={}for K,x in ipairs(L.lines)do if t()-x[1]<=8 then l[#l+1]=x[2]end end
L.lines={}return l[1]and b('ş . ')..table.concat(l,'; ')..'.'or nil
end
local function aq()local ax={};for h,z in pairs(L.on)do ax[#ax+1]={h,z}end;table.sort(ax,function(k,M)return k[1]<M[1]end);return ax end
local function ap(...)return(c.F[8001]or c.cold(8001,function()return c,L,b,a,aq end))(...)end
c.reg('habit',{reset=function()L.on,L.seen,L.no,L.lines,L.busy,L.off={},{},{},{},nil,nil end,extra=function()return{o=L.on,s=L.seen,n=L.no,x=L.off and 1 or nil}end,setExtra=function(x)L.on,L.seen,L.no,L.lines=x.o or{},x.s or{},x.n or{},{};L.off=x.x==1 or nil end,
deal_cards=function(ao)local i=#aq();if i>0 or L.off then ao[#ao+1]={L.off and b('ÀzÄAÄöU')or b('ÀzÄğfN[WjEÂ· ')..i,a.go('habits')}end end,screens={habits=ap},})
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,ai,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local y={past={}};a.Dream=y
local function r()return y.s end
function y.on()local l=y.s;return l and not l.st and l or nil end
local function aG(j)local M=0;for K,J in pairs(j.crafts or{})do M=w(M,J)end;return M end
local function fO()local i=0;for K,v in ipairs(aE.contacts)do if(v.trust or 0)>=35 then i=i+1 end end;return i end
function y.towns()local i=0;for K,D in ipairs(n.Cities())do if not D.ghost then i=i+1 end end;return i end
local ek={fund=function(l,i)return b('úæUEÆ'),l.fund,i,true end,fame=function(l,i)return b('Ğ˜Ã]DIÜG')..n.title(n.Cities()[l.home]),w(0,ah.getFame(l.home)),i end,
pals=function(K,i)return b('Ğ—=^W@VLt X 35'),fO(),i end,craft=function(K,i)return b('Ğ› '),aG(a.person),i end,fight=function(K,i)return b('ø '),ai.craftLevel(a.person,24),i end,
wins=function(K,i)return b('Ày+ëo'),a.Ring.get().w,i end,seen=function(K,i)return b('ÀÓSUhKJ'),#aE.visitedCityIds(),H(i,w(2,Q(y.towns()*i/18)))end,here=function(l)return b('Ğ‘IÜeC')..n.title(n.Cities()[l.c]),n.S(a.hero)==l.c and 1 or 0,1 end,
home=function(l)return b('Ğ‘IÜeC')..n.title(n.Cities()[l.home]),n.S(a.hero)==l.home and 1 or 0,1 end,fit=function(K,i)return b('Ğ—'),A(a.person.health),i end,days=function(l,i)return b('À '),H(i,t()-l.since),i end,
}local bZ={{id='th',t={'÷ '},x={'ıÃAÃFOÎhs=ÌqeFXi*LÃJWËQGøÎ@UFöAA.'},cost=2500,
w={'Ğ NHÈÒÅK'},b={{'÷OIEÆÿ'},5},ch={{{'÷OW s=Ì^'},{'Ğ¢ÅBNÅNPWOG{n} ONİeFqK~.'},{{'pals',3},{'fund',80}}},
{{'Ğ '},{'Ğ£OBOÊNFstÜeÒQFÌAÃI×Gø]FyPd J.'},{{'fame',25},{'fund',220}}},{{'÷'},{'Ğ¤jU JMGĞ¢LITêR+S ÃİqU.'},{{'fund',1600}}},
{{'À'},{'Ğ—JÜXVFZNRQÎG{n}ÒN@UIÉæN sKÖWyDU]EH.'},{{'fund',600},{'home',1}}}}},
{id='br',t={'ø '},x={'õd OZAÆØJFÚBjÍEtGĞ£PdrVoBÑ„XÚOÑ„AAGøÎ@eAALUó'},cost=190,
w={'ÀpÈ Äqzö'},b={{'Ğ dOÈÆØJ'},5},ch={{{'ÀYVoBÑ„XÚOÑ„'},{'øByeCj Ñ„XÚOÑ„GĞ“e*HMÈæ]F~RSGĞ‘OBVÔ {n}.'},{{'here',1}}},
{{'ÀzöTİ&'},{'õ*zöh&CÄÊÆDO&ùG÷erMFËBÕAJV.'},{{'fund',40},{'here',1}}},{{'Ğ§ Ñ„'},{'Ğ‘OBVZAALUVJGĞ˜ÿNCLIÉFBORÍHö.'},{{'pals',4},{'fund',60}}},
{{'ÀÓ+&hÌ'},{'Ğ•DIÙùBA^GÛÒNöR+SöRCNÌIËÖZN.'},{{'fund',90},{'here',1}}}}},{id='ch',t={'÷Ètu^'},x={'ÀFXiPPSAPMoC@NDGĞ¢SEÈÉNfKCeír].'},cost=330,last=42,
w={'Ğ‘ÏÈEÔOqÖé'},b={{'÷oWÒtFwZ'},2},ch={{{'À~JWÜÅ'},{'Ğ¢ULBVÔ {n}G{ú|ú=} {KXS|KXS}ëÊAÅAA{ï|ïà}.'},{{'fight',25},{'fund',20}}},
{{'ÀLÄCK+'},{'Ğ˜*ÔëÑ„W&FSGøFy*pòñ.'},{{'wins',5},{'fight',40}}},{{'Ğ‘çhJ'},{'Ğ—BjAzJôSVP@e^*JG÷L&ALI=Dÿó'},{{'wins',14},{'fund',110}}},
{{'À'},{'Ğ‘R=UGıUùÈOVFKÎhJqKP D^ ÿó'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={'õLÔI^@+'},x={'ı^WÍUhXABYFXeEÉGøÎÍFUAADØ.'},cost=1350,
w={'Ğ [P DåÍ'},b={{'ÀzA oqäÖ'},5},ch={{{'şöÍÕ@ñ'},{'Ğ£Pd@+VİöGĞ—jéWUZFoBVÔ {n}.'},{{'fund',50},{'home',1}}},
{{'Ğ '},{'ıYÍŞàUGĞ­wKÇ@ØFAyBÉöÇWV.'},{{'pals',4},{'fund',150}}},{{'õ'},{'{n} {ÚdU|Úd=}*HQGĞ¦U {=J|=J}ÒËöFwUíYX.'},{{'fund',900}}},
{{'ş  '},{'ı^PqäTNGĞ“YA~ÖXîJp.'},{{'fund',250},{'home',1}}}}},{id='ex',t={'Ğ˜ëT'},x={'øBTCÃISCÇ]GĞ¢jÜOFEXeRwÉÁGøÎRÚFeCA=Uó'},cost=1250,
w={'Ğ˜ÈTq~ÖÜi'},b={{'Ğ—&*L~RJÏ'},2},ch={{{'Ğ‘SCÇ]'},{'ÀH~&íVÔ {n}G{ú|ú=}ÒjÍ{|}qViM y Ñ^RX].'},{{'seen',5},{'fund',60}}},
{{'÷'},{'ÀJQğFñÁğFAACzğGõiöWzËRwÉz=Á.'},{{'fund',390},{'fit',60}}},{{'ÀLÊrT'},{'õd á×VMr~FÑw=öPGøENFCU].'},{{'seen',12},{'craft',35}}},
{{'õ'},{'úDJÓIÃXèNHFXiRNRAÆ~]hTó'},{{'fund',800},{'fit',75}}}}},{id='fo',t={'ÀÓÖÌ'},x={'Ğ—Be^*DFCe NRÏEÉODÁGıUÏrAÉï]FïÎÜ~.'},cost=90,
w={'÷ÈAKÙQ'},b={{'Ğ—ÈÆKËPÌIe'},5},ch={{{'÷ ù'},{'Ğ›Ì& {n}@J{|}WUùqVNfûøCOVzÊCRAAsü.'},{{'fund',10},{'home',1}}},
{{'À '},{'ÀYVoBjÁàGõOrVoBSNPFwjÁà.'},{{'days',300},{'fund',30}}},{{'ÛCSVT'},{'ÀZNS*LÄ@ÇSGúXS OXFKDJFáJ[.'},{{'days',900},{'pals',3}}},
{{'Ğ¢'},{'ÀEÌ ~Ç öAAViÇ û=üGøBCMİYWR^HŞDT.'},{{'fame',15},{'days',900},{'fund',50}}}}},}y.LIST=bZ
local function aH(l)l=l or r();return l and bZ[l.k]end
function y.title(l)local G=aH(l);return G and F(G.t)end
function y.conds()local l,ax,ak=y.on(),{},true
if not l then return ax,false end
for K,v in ipairs(aH(l).ch[l.ch][3])do local aJ,k,M,ag=ek[v[1]](l,v[2]);ax[#ax+1]={aJ,k,M,ag};if k<M then ak=false end end
return ax,ak
end
local function fn(j,g,k)local l=r();local ax=''if g.fund then l.fund=w(0,l.fund+g.fund);ax=ax..(g.fund>0 and'+'or'-')..a.dollars(math.abs(g.fund))..b('PİZCG')end
if g.cut then l.cut=g.cut end
local q={};for h,J in pairs(g)do if h~='fund'and h~='cut'then q[h]=J end end
return ax..u.fx(j,q,k)end
local dZ
local function ea(W,D,x,c_)local f={}for o,m in ipairs(c_)do
local q=m[2]f[o]={m[1],function(j,k)local l=r();if not l then return''end
local ac=q[1]==0 or s(100)<=I(q[2]+(j.stats[q[1]]or 5)*6,8,92)l.q=I(l.q+(ac and q[3]or q[4]),0,100)
local f0=u.say((ac or not m[4])and m[3]or m[4],k)local g=ac and q[5]or q[6]return f0..(g and' '..fn(j,g,k)or'')..' '..dZ()end}end
u.add({[W]={must=true,t=D,x=x,o=f}})end
u.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:? dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:?',201,function()return ea end)u.later('dr_fo4:?',202,function()return ea end)local dd={
th={{'Ğ¢Q*HiS BÕuGõ ê&ALIàWYGøEDe*ELjôMNèuYÚFAËDíe.'},{'Ğ¢Q ON*EXjGĞ—JruRKVoFQEÏB~&AAtACöFAuA=öPCHÙ.'},{'ì=Ìr&òtIOGøBÓhMSAKpIÆùUWjGĞ¢QRòÊ UtFAÄRCSAXîQ[.'}},
br={{'Ğ‘OPJFXJ Ñ„XÚOÑ„öqsåİJMËGĞ§LÕÜ~*zBXåíÕWVF@L]hö.'},{'Û*NCÅ@Å OPè[ùGĞ£MÌIIHÁh+U]FTô^ Ë.'},{'úWîJfûúKJ<|>ëKÕüFAÄ yBdpFBK^RNGĞ¢LIÆO&ABDY^RCQN D.'}},
ch={{'À áJ[P ÿGÛŞÌA oB^×ÎRÓqzÄËPDÈ Ã.'},{'÷AKZAdqò&öGÀP@Lò ÅTFuÒSFt TN[.'},{'ÀPGõÒWjPMoCLIÊBÑ„XÚOÑ„FAL+RhDMèJ.'}},
ho={{'Ğ‘UíÅïB*Lö CÓUGÛ ÁCÒ^FwáJÓFAöRAôtRCK~M.'},{'ı^ DMGĞ—hÁC@İ^QFN^PEFAYAQÇè.'},{'õ éÉUAiM jFADzAÆÙùCeÊö[W@^^GşöWVBK~Mİ@ñfjéPWSòKRÏ.'}},
ex={{'Ğ“iRJGøCjAAÉPôÃ:PRCÙFB+öÿ@Á*EÊW+j.'},{'øBTCKZ[ ÅWP UtGúèJUğFQEêNPRDÿö Ë.'},{'øBV TÜiB]MPCGõ YCÏEÔW FAÑwAÃIàÊ.'}},
fo={{'÷àrDHZGúßLEáJÓIPeFAÅVAyÑŠÕö ÏFjAÉ=rt.'},{'Ğ›ÌèJUğFÏEä~Ç B[IoÔGõCä~Ç Bd.'},{'Ğ›ÌPÌA TGøBCTTFÆRÏEÉ=p]:PCA =öFhu.'}},
}local db={{'øCFTèJÓ'},{'ÀATèJÓ'},{'Ğœ '}}for aC,g in pairs(dd)do for ae=1,3 do
u.add({['dr_'..aC..'_'..ae]={must=true,quiet=true,t=db[ae],x=g[ae],o=ae==1 and{
{{'õÁ OßDZEKäVQ'},{stress=-10,mood=4},{'ÛriZAÑwFADJEKæCÆO.'}},{{'Ğ‘çCAEÁRCQ'},{mood=-15,stress=-15},{'øöPj*pZÓFwÑwÉ.'}}}or{
{{'úOVÈEt'},{mood=20,stress=-20,trust=8,satiety=20},{'Ğ d~ZpIK ÔHGÛ áJpIAYEXS.'}},{{'ÀyI Ñ <~^|~]>'},{mood=14,stress=-30},{'Ğ¢GõXFîÊN[FT ÑwM.'}}}}})
end end
function y.another()if y.s and y.s.st and t()-(y.s.end_ or 0)>=365 then y.past[#y.past+1]={y.s.k,y.s.st};y.s=nil;return true end end
local function dI(...)return(c.F[8002]or c.cold(8002,function()return y,aE,b,ah,r,u,a,aH,t end))(...)end
function dZ()local l=r()local fM=l.need or 0
l.fund=w(0,l.fund-fM);l.need=nil
if l.ch>=4 then dI();return b('ÀÓ+ÜàBså.')end
l.ch,l.pr,l.rest,l.since=l.ch+1,0,t()+(aH(l).last and 200+s(250)or 450+s(600)),t()
if aH(l).id=='br'then l.c=y.far(l.c)end
return b('Ğ“àBsåG÷+öÿfû')..F(aH(l).ch[l.ch][1])..b('Â».')end
function y.far(cO)local aq,ga={},n.Cities()[cO]for d,D in ipairs(n.Cities())do if d~=cO and not D.ghost and D.country==ga.country then aq[#aq+1]=d end end
return aq[1]and aq[s(#aq)]or cO
end
function y.start(h)local bv=n.S(a.hero)or a.person.home
local i,p=a.Foe.somebody(nil,(h~=2)and s(2)==1);if h==2 then i=i:match('^%S+')end
y.s={k=h,ch=1,pr=0,fund=0,q=50,n=i,f=p and true or false,home=bv,c=bv,since=t(),rest=0,did=-99}
if h==2 then y.s.c=y.far(bv)end
y.say=nil
a.Past.add(b('ÀZdIf')..y.title()..'.',true)a.log(b('Ğœ'),y.title()..'.')end
function y.work(...)return(c.F[8003]or c.cold(8003,function()return c,y,b,a,aH,s,w,H,t end))(...)end
function y.odds()local G=aH();return I(28+(a.person.stats[G.b[2]]or 5)*6,10,90)end
function y.save(i)local l,j=y.on(),a.person
i=H(i,j.cash);if not l or i<=0 then return false end
return c.tx(function()j.cash=j.cash-i;l.fund=l.fund+i;return true end)
end
function y.drop()local l,j=y.on(),a.person;if not l then return end
c.tx(function()j.cash=j.cash+l.fund;l.fund=0;j.mood=w(0,(j.mood or 60)-10);a.Past.add(b('ĞœBáUf')..y.title()..'.',true);y.s=nil;y.free=t()+365;return true end)
a.screen='deals'end
u.later('dr_ask dr_dust:must',203,function()return y,b,u,a,w,H,t end)local function av(j)local l=y.on()
if not j.alive then return end
if y.s and(y.s.st or 0)>1 then j.stress=w(0,(j.stress or 0)-(y.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not l then
if not y.s and not y.asked and not a.noEvents and ai.age(j)>=17 and t()>=60 and not u.q[1]and n.S(a.hero)then y.asked=1;u.push('dr_ask',{})end
return
end
if l.auto and j.energy>=40 then y.work(1,true)end
if u.q[1]or not n.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local dT=aH(l).last
if dT and ai.age(j)>dT then l.q=w(0,l.q-40);l.ch=4;a.log(b('Ğœ'),b('õ .'));dI();return end
if t()-l.since>1825+(l.ch==1 and 365 or 0)then u.push('dr_dust',{m=y.title()});return end
if l.pr>=100 and t()>=l.rest then y.ripe()end
end
function y.ripe()local l=y.on();if not l or l.pr<100 then return false end
local K,ak=y.conds();if not ak then return false end
local i=0;for K,v in ipairs(aH(l).ch[l.ch][3])do if v[1]=='fund'then i=v[2]end end
l.need=i
return u.push('dr_'..aH(l).id..l.ch,{n=l.n,f=l.f,c=aH(l).id=='br'and l.c or l.home})end
function y.heir()if y.s and(y.s.st or y.s.k==2)then y.s=nil;y.asked=nil end;y.past,y.free={},nil;if y.s then y.s.did=-99;y.s.since=t()end end
local function aZ(...)return(c.F[8004]or c.cold(8004,function()return c,y,bZ,ai,b,F,a,t end))(...)end
local function ap(...)return(c.F[8005]or c.cold(8005,function()return c,y,db,dd,b,u,F,a,n,aH,Q,w,t,aZ end))(...)end
c.reg('dream',{reset=function()y.s,y.asked,y.free,y.say,y.past=nil,nil,nil,nil,{}end,week_end=av,extra=function()return{s=y.s,a=y.asked,f=y.free,p=y.past}end,setExtra=function(x)y.s,y.asked,y.free,y.past,y.say=x.s,x.a,x.f,x.p or{},nil end,
deal_cards=function(ao)local l=y.s
table.insert(ao,H(#ao+1,3),{l and b('Ğœ: ')..y.title()..(l.st and''or b('ãÜàB')..l.ch)or b('Ğ‘çè:PO'),function()y.say=nil;a.screen='dream'end})end,
screens={dream=ap},})local a3=a.Story.epitaphLine
function a.Story.epitaphLine()local k,l=a3(),y.s
for K,m in ipairs(y.past)do k=(k and k..' 'or'')..b('Ğœ û')..F(bZ[m[1]].t)..(m[2]==3 and b('ü .')or m[2]==2 and b('üWdI=KVo.')or b('ü  .'))end
if not l then return k end
local M=b('Ğœ û')..y.title()..(l.st==3 and b('ü .')or l.st==2 and b('üWdI=KVo.')or l.st and b('ü  .')or b('ü áJdIÆàC')..l.ch..'.')
return k and k..' '..M or M
end
end
do
local a=c.V
local Q,H,w,A,I=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,aE,aw=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local s=u.dice
local function F(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local e={r={}};a.Rival=e
local b5={{'LMWV'},{' '},{'ö '},{'ÕNP@OË'}}e.TEMPER=b5
function e.firm(aC)for K,p in ipairs(aw.firms)do if p.id==aC then return p end end end
function e.of(p)return p and e.r[p.id]end
function e.turn(p)return w(120,aw.weekNeed(p)*(p.sellPrice or 8))end
local function Z(i)local l=i>=10000 and 500 or i>=1000 and 50 or i>=100 and 10 or 5;return w(5,A(i/l)*l)end
local function fT(p)return w(0,p.cash)+w(0,a.person.cash)end
local function aA(p,i)if fT(p)<i then a.err=b('øCQN@UÏ:Rß')..a.dollars(i);return true end end
local function fk(p)return p and not p.illegal and(p.cond or 0)>0 and not p.conserved end
local function bV(o)return a.person.stats[o]or 5 end
local function aL(o,a7)return s(100)<=I(a7+bV(o)*6,8,92)end
local function aD(q,i)q.sh=I(q.sh+i,5,95);return b(' õ  ')..(i>0 and'+'or'')..i..'%.'end
local function c5(q,i)q.s=I(q.s+i,5,95)end
local function co(q)return q.s>=75 and b('ÚQqKU')or q.s>=50 and b(' ')or q.s>=28 and b('MN TöèuN')or b('+BLM[')end
e.word=co
function e.make(p,ce)local g=a.Foe.e
local q
if g and g.p=='trade'and not g.st and not g.riv then
g.riv=p.id;q={n=g.n,f=g.f,t=4,s=60+s(15),foe=true}else local i,aR=a.Foe.somebody(nil,s(2)==1);q={n=i,f=aR and true or false,t=s(4),s=I(26+s(30)+(ce or 0)*8,20,85)}end
q.sh,q.l,q.d,q.old=50,t(),-99,ce or 0
e.r[p.id]=q
return q
end
function e.mult(p)local q=e.r[p.id]if not q then return 1,1 end
if q.m=='gone'then return 1,1.06 end
local x=q.sh
local e3=H(1.1,0.36+0.0106*x)local bQ=0.71+0.0033*x
if q.m=='war'then bQ=bQ*0.88 elseif q.m=='pact'then bQ=bQ*1.1 end
local h=p.fmt==1 and 0.5 or p.fmt==5 and 0.85 or 1
return 1-(1-e3)*h,1-(1-bQ)*h
end
function e.pull(p,q)local k=44+(54-q.s)*0.6+((p.cond or 5)-8)*3+(p.hasManager and({0,5,10})[p.mgrTier or 1]or 4)+(p.priceMode==1 and 14 or p.priceMode==3 and-14 or 0)if q.m=='war'then k=k+(q.mine and 20 or-14)end
if q.bw and q.bw>0 then k=k+(q.b or 0)end
return I(k,5,95)end
local function aY(p)return{n=e.r[p.id].n,f=e.r[p.id].f,c=p.cid,id=p.id,m=p.name}end
local function eV(k)local p=e.firm(k.id);return p,p and e.r[p.id]end
local function dJ(p,q,gl)q.m,q.u='gone',t()+gl*7;q.sh=80;local g=a.Foe.e;if q.foe and g and not g.st then g.h=H(100,g.h+15);g.riv=nil end end
local function d0(W,D,x,c_,fD)local f={}for o,m in ipairs(c_)do f[o]={m[1],function(j,k)local p,q=eV(k);if not p or not q then return b('ıSBÑÚEçCN.')end;local l=m[2](p,q,j,k);if l==false then return false end;return u.say(l,k)end}end
u.add({[W]={quiet=true,must=fD,t=D,x=x,o=f}})end
local function r(bh,ba)return{bh,ba}end
local function d1(J,d6)return{J[1]..d6,J[2]..d6}end
u.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',204,function()return aw,aE,b,_,e,ah,r,a,I,s,w,aA,t,d0,d1,aD,bV,c5,Z,aL end)
u.later('rv_fall:? rv_back:?',205,function()return aw,e,ah,r,a,s,dJ,w,aA,t,d0,d1,A,aD,Z end)
local function fW(...)return(c.F[8006]or c.cold(8006,function()return s,t end))(...)end
local function as(p,bh,ba)a.log(b('÷'),p.name..': '..u.say({bh,ba},aY(p)))end
local function av(j,af)if not j.alive then return end
local bz=e.last and t()-e.last<28
for aC in pairs(e.r)do local p=e.firm(aC);if not p or(p.cond or 0)<=0 then if e.r[aC].foe and a.Foe.e then a.Foe.e.riv=nil end;e.r[aC]=nil end end
for K,p in ipairs(aw.firms)do if fk(p)then
local q=e.r[p.id]p.age=(p.age or 0)+1
if not q then
if p.age>=8 then e.make(p);if not bz and not u.q[1]and u.push('rv_new',aY(p))then e.last=t();bz=true end end
elseif q.m=='gone'then
if t()>=q.u then local i=(q.old or 0)+1;q=e.make(p,i);if not bz and not u.q[1]and u.push('rv_new',aY(p))then e.last=t();bz=true end end
else
if q.bw then q.bw=q.bw-1;if q.bw<=0 then q.b,q.bw=nil,nil end end
local bX=e.pull(p,q)q.sh=I(q.sh+I((bX-q.sh)*0.12,-4,4)+s(5)-3,5,95)q.s=I(q.s+(50-q.sh)*0.012+(q.m=='war'and-0.9 or 0)+(q.s<45 and 0.3 or q.s<64 and 0.16 or q.s>78 and-0.12 or 0),5,95)
if q.m=='war'and t()>=q.u then q.m,q.mine=nil,nil;as(p,'Ğ²Ğ¾Ğ¹Ğ½Ğ° Ñ†ĞµĞ½ ĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»Ğ°ÑÑŒ. ĞĞ±Ğ° Ğ²Ñ‹Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ¸ Ğ¸ Ğ¿Ğ¾ÑÑ‡Ğ¸Ñ‚Ğ°Ğ»Ğ¸ ÑƒĞ±Ñ‹Ñ‚ĞºĞ¸.','the price war is over. Both sides breathed out and counted their losses.')end
if q.m=='pact'then
if s(1000)<=11 then q.m=nil;q.sh=I(q.sh-4,5,95);_.openCase(p.cid,b('÷Vi EùU'),Z(e.turn(p)*0.9),10,3);as(p,'Ğ¾ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€Ğµ ÑƒĞ·Ğ½Ğ°Ğ»Ğ¸. ĞšĞ¾Ñ‚ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ğ», Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ±ÑƒÑ…Ğ³Ğ°Ğ»Ñ‚ĞµÑ€.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif q.t==2 and s(100)<=2 then q.m=nil;q.sh=I(q.sh-12,5,95);as(p,'{n} Ñ‚Ğ°Ğ¹ĞºĞ¾Ğ¼ {ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»|ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°} Ñ†ĞµĞ½Ñƒ. Ğ’Ğ¾Ñ‚ Ğ¸ Ğ²ĞµÑÑŒ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€.','{n} quietly cut the price. So much for the pact.')elseif t()>=q.u then q.m=nil;as(p,'ÑÑ€Ğ¾Ğº ÑƒĞ³Ğ¾Ğ²Ğ¾Ñ€Ğ° Ğ²Ñ‹ÑˆĞµĞ», Ñ†ĞµĞ½Ñ‹ ÑĞ½Ğ¾Ğ²Ğ° Ñƒ ĞºĞ°Ğ¶Ğ´Ğ¾Ğ³Ğ¾ ÑĞ²Ğ¾Ğ¸.','the agreement has run out; each sets his own prices again.')end
end
if not bz and not u.q[1]and t()-(q.l or 0)>(q.s<=12 and 14 or 84)and s(5)==1 then
local h=fW(p,q)if h then local k=aY(p);if h=='rv_buy'then k.sum=Z(e.value(p)*(0.8+q.s/200));k.m=a.dollars(k.sum)end
if u.push(h,k)then q.l,q.last,e.last=t(),h,t();bz=true end end
end
end
end end
end
function e.value(p)local G=aw.FORMATS[p.fmt];return G[4]*(p.cond or 5)/10*(0.6+0.2*(p.level or 1))+(p.stock or 0)*(p.unitCost or 0)end
e.DO={{{'Ğ jBEtÜe'},function(p)return Z(e.turn(p)*0.2)end,function()return 100 end,
function(p,q)q.b,q.bw=10,10;return r('ĞĞ° ĞºĞ°Ğ¶Ğ´Ğ¾Ğ¼ ÑÑ‚Ğ¾Ğ»Ğ±Ğµ Ğ²Ğ°ÑˆĞµ Ğ¸Ğ¼Ñ. Ğ¡Ñ‚Ğ¾Ğ»Ğ±Ñ‹ Ğ´Ğ¾Ğ²Ğ¾Ğ»ÑŒĞ½Ñ‹.','Your name is on every post. The posts are pleased.'),aD(q,7)end},{{'õÆùUë8R+S'},function()return 0 end,function()return 100 end,
function(p,q)q.m,q.u,q.mine='war',t()+56,true;return r('Ğ’Ñ‹ ÑƒÑ€Ğ¾Ğ½Ğ¸Ğ»Ğ¸ Ñ†ĞµĞ½Ñ‹. ĞŸÑ€Ğ¸Ğ±Ñ‹Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ½Ğµ Ğ±ÑƒĞ´ĞµÑ‚, Ğ½Ğ¾ Ğ¸ {n} Ñ‚ĞµÑ€ÑĞµÑ‚ ĞºĞ°Ğ¶Ğ´Ñ‹Ğ¹ Ğ´ĞµĞ½ÑŒ.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(q)return q.m~='war'end},
{{'ÀLt×ÖDL'},function(p)return Z(e.turn(p)*0.3)end,function()return I(20+bV(5)*6,8,90)end,function(p,q)c5(q,-13);q.b,q.bw=8,16;return r('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ¿ĞµÑ€ĞµÑˆÑ‘Ğ» ÑƒĞ»Ğ¸Ñ†Ñƒ ÑĞ¾ ÑĞ²Ğ¾Ğ¸Ğ¼ Ğ¼Ğ¾Ğ»Ğ¾Ñ‚ĞºĞ¾Ğ¼. {n} {ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»|ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°} Ğ¸Ğ· Ğ¾ĞºĞ½Ğ°.','The foreman crossed the street with his hammer. {n} watched from the window.'),aD(q,6)end,
function(p,q)return r('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ·ÑĞ» Ğ·Ğ°Ğ´Ğ°Ñ‚Ğ¾Ğº Ğ¸ ĞºÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ½ĞµĞ³Ğ¾ Ğ²ĞµĞ»Ğ¾ÑĞ¸Ğ¿ĞµĞ´. Ğ•Ğ·Ğ´Ğ¸Ñ‚ Ğ¼Ğ¸Ğ¼Ğ¾ Ğ²Ğ°Ñ Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ, Ñ‚ÑƒĞ´Ğ°.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{'ÀDÖ'},function()return 0 end,function()return I(16+bV(4)*6,8,88)end,
function(p,q)c5(q,-8);q.k=(q.k or 0)-1;return r('Ğš Ğ²ĞµÑ‡ĞµÑ€Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ·Ğ½Ğ°Ğ», Ñ‡Ñ‚Ğ¾ Ñƒ {g} Ğ² Ğ¼ÑƒĞºĞµ Ğ¼Ñ‹ÑˆĞ¸. Ğš ÑƒÑ‚Ñ€Ñƒ Ğ¼Ñ‹ÑˆĞ¸ Ğ½Ğ¾ÑĞ¸Ğ»Ğ¸ Ñ„Ğ°Ğ¼Ğ¸Ğ»Ğ¸Ñ {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aD(q,8)end,
function(p,q)ah.addFame(p.cid,-5);q.k=(q.k or 0)-1;return r('Ğ¡Ğ»ÑƒÑ… Ğ¾Ğ±Ğ¾ÑˆÑ‘Ğ» Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ¸ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ Ñ Ğ²Ğ°ÑˆĞ¸Ğ¼ Ğ¸Ğ¼ĞµĞ½ĞµĞ¼. ĞœÑ‹ÑˆĞ¸ Ñ‚ĞµĞ¿ĞµÑ€ÑŒ Ñƒ Ğ²Ğ°Ñ.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aD(q,-7)end},{{'À+æÖ~ï ùUëØ'},function()return 0 end,function(p,q)return I(18+bV(5)*5+(q.k or 0)*8+(q.t==3 and 18 or q.t==4 and-20 or 0),4,92)end,
function(p,q)q.m,q.u,q.mine='pact',t()+364,nil;return r('{n} {Ğ·Ğ°ĞºÑ€Ñ‹Ğ»|Ğ·Ğ°ĞºÑ€Ñ‹Ğ»Ğ°} ÑÑ‚Ğ°Ğ²Ğ½Ğ¸ Ğ¸ {Ğ¿Ğ¾Ğ¶Ğ°Ğ»|Ğ¿Ğ¾Ğ¶Ğ°Ğ»Ğ°} Ğ²Ğ°Ğ¼ Ñ€ÑƒĞºÑƒ. Ğ“Ğ¾Ğ´ Ğ²Ñ‹ Ğ±ĞµÑ€Ñ‘Ñ‚Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ¶Ğµ. Ğ•ÑĞ»Ğ¸ ÑƒĞ·Ğ½Ğ°ÑÑ‚, Ğ±ÑƒĞ´ĞµÑ‚ ÑÑƒĞ´.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(p,q)return r('Â«Ğ¯ Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°ÑÂ», {ÑĞºĞ°Ğ·Ğ°Ğ»|ÑĞºĞ°Ğ·Ğ°Ğ»Ğ°} {n} Ğ¸ {Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»|Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»Ğ°} Ğ²ÑĞ»ÑƒÑ…, Ğ¿Ñ€Ğ¸ Ğ¿Ğ¾ĞºÑƒĞ¿Ğ°Ñ‚ĞµĞ»ÑÑ….','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aD(q,-2)end,function(q)return not q.m end},}function e.act(...)return(c.F[8007]or c.cold(8007,function()return c,aw,b,e,u,F,a,s,aA,t,aY end))(...)end
function e.ask(p)local q=e.of(p);return e.turn(p)*(2.5+q.s/10)*({1,1.25,0.95,1.2})[q.t]*w(0.7,1-0.06*(q.k or 0))end
function e.bid(...)return(c.F[8008]or c.cold(8008,function()return c,aw,b,e,ah,r,u,a,s,dJ,aA,t,aY end))(...)end
local function ap(...)return(c.F[8009]or c.cold(8009,function()return aw,b,e,F,b5,a,I,Q,w,t,A,Z,co end))(...)end
function e.show()e.say,e.sum=nil,nil;a.screen='rival'end
function e.button(p)local q=e.of(p);if p.illegal then return b('÷L&VRN')end
return q and q.m~='gone'and b('÷L&Rä:PBY ')..A(q.sh)..'%'or b('÷L&VríN')end
c.reg('rival',{reset=function()e.r,e.last,e.say,e.sum={},nil,nil,nil end,week_end=av,
extra=function()local f={};for aC,q in pairs(e.r)do q.id=aC;f[#f+1]=q end;table.sort(f,function(k,M)return k.id<M.id end);return{r=f,l=e.last}end,setExtra=function(x)e.r={};for K,q in ipairs(x.r or{})do e.r[q.id]=q end;e.last,e.say,e.sum=x.l,nil,nil end,screens={rival=ap}})
end

end