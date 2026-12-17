return function()
local c=L17
do
local a=c.V
local Q,I,t,A,K,by=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,y,ao,aY,aw=a.L,a.Hands,a.Pen,a.Rules,a.Odds
local E,aC,aI,q=y.G,y.finish,y.act,a.Scene.dice
local o,af,bw,ai=a.World,a.Hero,a.Transit,a.Gigs
local b2,bQ,cm=math.sin,math.cos,math.pi
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
E.wire={name={'˜ ˘'},at={438,64}}aY.add('wire',E.wire.name,{'˜=OIS*hp^u=NORs €ECZL.'},
{'¯TCohpFKZP=TC”X:WCoŸ=O*œÌ~ANWBJO*EG¿HXB≈LySˆ[A≈”XMœIJÁG¯Ûoœ*”X]È √N…V[E—ç€E∆FÿVuHﬁV.'},
{'¿HXP QCTÒG–ßs @CL◊JFsPC˘@S.'})local ep,eq={0,1,0,-1},{-1,0,1,0}function E.wire.new(...)return(c.F[7002]or c.cold(7002,function()return ep,eq,a,by,q,Q end))(...)end
local function d4(e,n)for f,i in ipairs(e.p)do if i[1]==n or i[2]==n then return f,true end;for L,P in ipairs(e.l[f])do if P==n then return f,false end end end
for L,P in ipairs(e.b)do if P==n then return 0,true end end
end
function E.wire.left(e)local k=e.m-e.cut;for L,aq in ipairs(e.l)do k=k-t(0,#aq-1)end;return k end
local function dV(e,f)local aq,i=e.l[f],e.p[f];return#aq>1 and(aq[#aq]==i[1]or aq[#aq]==i[2])end
E.wire.joined=dV
function E.wire.tap(...)return(c.F[7003]or c.cold(7003,function()return E,b,a,by,aC,Q,dV,t,d4 end))(...)end
local function fe(...)return(c.F[7004]or c.cold(7004,function()return ao,bQ,b2 end))(...)end
local function fz(e)local r=Q(I(438/e.w,400/e.h));return r,Q(240-r*e.w/2),130 end
local function gu(...)return(c.F[7005]or c.cold(7005,function()return a,by,t,I end))(...)end
function E.wire.draw(...)return(c.F[7006]or c.cold(7006,function()return E,b,ao,a,aI,fe,aC,Q,fz,d4,gu end))(...)end
E.wheel={name={'˜OIYy'},at={438,64}}
aY.add('wheel',E.wheel.name,{'˜⁄Iˇ@dCYyEAKDﬂqfdG˙zYÿÓI@CV¡.'},{'˜+JBTFƒoÚ≈KNG¿&Z &«…CÁ]rEoC—çt„EN ¡ ˇ¡‘ÍƒG¿ŸCSEKeBLTCÀ L’ XƒF≈Ÿ=ˆˆ‹≈ ]XÕCw=@G˝C+L¡FwWCqD⁄.'},
{'˛[fBX+]KC¡ ÿ⁄Iˆˆ ÀG–ë’ ÌA’F S*√*@Ù'})local cB={{'˙'},{'˙'},{'¿'},{'–ó'}}
local dv={{{'–ëË OËjBKQ~fIEeCAÊfIBKeZ.'},{'–úoKJB= B√G¿Û S+÷.'}},
{{'¯ˆ ¡zG˛Ì¡P wƒuEj*ƒH.'},{'˝ZNM¡P sˆFo‡JfIo∆G˙√J.'}},
{{'˜[H+[eF&I·˘G˛AÏC+J.'},{'¿X~FKD“FJG–óyIA·P¡ D.'}}}
function E.wheel.new(e,aF)e.st,e.where,e.n,e.err,e.oil,e.last=1,q(3),{0,0,0,0,0},0,1,nil
local f=q(5)local function cf(H)f=(f-1+H)%5+1;e.n[f]=e.n[f]+1 end
for L=1,5 do cf(2)end
for L=1,1+aF*2 do cf(q(2)==1 and 2 or 3)end
end
local function a_(e,aH)e.err=e.err+1;e.msg=aH
if e.err>=4 then aC(0,b('˛YyEL√~E+LœG–ìAMÂNFAC O ÀÁ.'));return true end
end
function E.wheel.prop(e,f)e.put=f~=3 and e.where==f and f or nil
if e.where==f then e.msg=f==3 and b('ıLd]yIA·ÌHd.')or f==1 and b('˛jAK Y¡G–úoL=JBQ.')or b('˝ŸËKzZNG–¢LIÈWC€V.')
else if a_(e,D(dv[e.where][2]))then return end;e.put=e.where~=3 and e.where or nil end
e.st=2
end
function E.wheel.across(e,f)return not e.last or(f-e.last)%5==2 or(f-e.last)%5==3 end
function E.wheel.nut(...)return(c.F[7007]or c.cold(7007,function()return E,b,a,a_,aC end))(...)end
function E.wheel.lift(e)e.st,e.last,e.msg=4,nil,nil;for l=1,5 do e.n[l]=1 end end
local function gr(s,z,J,fw)if fw then ao.ball(s,z,5,1);ao.ball(s,z,J*0.5,2);ao.ball(s,z+3,J+5,1,J-5);return end
ao.ball(s,z,5,1);for f=0,4 do local m=f*2*cm/5;ao.ball(s+bQ(m)*J*0.36,z+b2(m)*J*0.36,2.5,1)end
ao.ball(s,z,J*0.58,2);ao.ball(s,z,J,1)end
local function f7(...)return(c.F[7008]or c.cold(7008,function()return ao,a,bQ,cm,b2,gr end))(...)end
local bO,cE,bL=240,280,140
local function fc(...)return(c.F[7009]or c.cold(7009,function()return E,ao,bL,a,bO,cE,aI,bQ,cm,A,b2 end))(...)end
function E.wheel.draw(...)return(c.F[7010]or c.cold(7010,function()return E,b,dv,ao,cB,D,a,aI,fc,f7 end))(...)end
E.motor={name={'–ú&p YT'},at={438,64}}aY.add('motor',E.motor.name,{'¯FtZJŸFjOIAq∆.'},{'˜ÍuI@+FOuIrÊG¯TCo«ÌBVJˆ]TFEÚE—ç€E∆G–ìJË+MF∆WVG˜ZoBVJFE&e*FBKC¡ ÏCVG¯TCoVJIAjOC¡.'},
{'¿HÍËAƒFj@BœsG¯+C^L=Õ]·ÌÓDÙ'})local cy={{{'–ë'},{'˛'},{'¯'},{'–§'},{'˛ˆ'}},{{'–ë'},{'¿'},{'˛'},{'–¢¡'},{'˜'}}}
function E.motor.new(e,aF)local k=aF==1 and 1 or aF==2 and q(2)or 2
e.f,e.s={},{};while#e.f<k do local m,M=q(2),q(5);if not e.f[1]or e.f[1][1]~=m or e.f[1][2]~=M then e.f[#e.f+1]={m,M}end end
e.all,e.t,e.wrong,e.looks=k,14+k*21,0,0
end
local function dE(e,J,f)for n,F in ipairs(e.f)do if F[1]==J and F[2]==f then return n end end end
function E.motor.flows(e,J,f)for l=1,f do if dE(e,J,l)then return false end end;return true end
local function W(J,f)return J*10+f end
local function db(e,k)e.t=e.t-k;if e.t<=0 and not e.stars then aC(0,b('–ßfuH¡F&pWVG˛KMqÊÚ“EAKÛDL.'));return true end end
function E.motor.look(e,J,f)if e.s[W(J,f)]then return end;e.looks=e.looks+1;e.s[W(J,f)]=E.motor.flows(e,J,f)and 1 or 2;e.msg=e.s[W(J,f)]==1 and b('˝G–ó+TFE—ç€E∆B¡ ˘R.')or b('˜EAsdG¿YZË-tNÙ');db(e,3)end
function E.motor.swap(e)local J,f=e.pr,e.pk;if not J then return end
local n=dE(e,J,f);e.pr,e.pk=nil,nil
if n then
table.remove(e.f,n);for l=1,5 do if e.s[W(J,l)]==2 then e.s[W(J,l)]=nil end end
e.msg=b('˜·N[VJINJfIÂ«SG˙oAÓBUQ.')
else e.wrong=e.wrong+1;e.msg=b('˜“FK&RAoV]˘RG¿‡~AUˆFJ√.')end
db(e,8)end
function E.motor.start(e)if#e.f==0 then aC(e.wrong==0 and e.looks<=e.all*3 and 3 or e.wrong<=1 and 2 or 1,b('–ßƒFKJ‹qUp~ HdG¿˘PVRFi€CK.'));return end
e.msg=E.motor.sign(e);db(e,2)end
function E.motor.sign(e)local m,M=not E.motor.flows(e,1,5),not E.motor.flows(e,2,5)return m and M and b('¯CQ…VFACA¡Õ:W A@+FArÊ.')or m and b('–òB∆FBA]@WCXT.')or b('–ë@ZuVFBrÊWV.')
end
local function bZ(...)return(c.F[7011]or c.cold(7011,function()return ao,by end))(...)end
function E.motor.draw(...)return(c.F[7012]or c.cold(7012,function()return E,b,cy,ao,D,a,aI,bQ,W,bZ,cm,b2 end))(...)end
local u={}a.Fix=u
local cz={wheel={{'–•KFAoqHJG˛YyED~.'},{'˛YyEE÷E ÊG¯B¡Wrÿ˚d¸.'}},motor={{'–ú&p Sƒ‹jYJFtKO w.'},{'¿X SKZPƒFADJEÿÀU.'}}}
function u.breakdown(e,az)e.broken=az or(q(2)==1 and'wheel'or'motor');e.tried=nil
e.msg=(e.msg and e.msg..' 'or'')..D(cz[e.broken][q(2)])end
local function d8()local i=a.person;local k=t(af.craftLevel(i,6),af.craftLevel(i,19));return k>=35 and 1 or k>=12 and 2 or 3 end
u.level=d8
function u.begin(az,bi,ap,fM)if y.cur and not y.cur.stars then y.kept=y.cur end
y.cur=nil
local aa={id=bi,lv=d8(),back=ap,hard=1};for f,G in pairs(fM or{})do aa[f]=G end
return y.gig(az,aa)end
function u.price(e,ap)local P=a.Jobs.current;local G=ap=='way'and bw.getVehicle(e.v);return G and bw.fixCost(G)or t(2,A((P and P.weeklyPay or 30)*0.12))end
local function dY(e,ap,C)if ap=='run'then a.Runs.lose(e,C)else a.Way.apply(e,{t=C})end end
function u.self(e,ap)if e.tried then return false end;return c.tx(function()e.msg=nil;return u.begin(e.broken,'fix_'..ap,ap)end)end
function u.hire(e,ap)
local k=u.price(e,ap)if a.person.cash<k then a.err=b('–úDLuHM')..a.dollars(k)..b('G˜„EPfWV.');return false end
return c.tx(function()a.person.cash=a.person.cash-k;dY(e,ap,50);e.broken,e.tried=nil,nil;e.msg=b('–úDLuhJFƒFDƒ X NG˝@A B€FtJ Àﬁ.');return true end)
end
function u.wait(e,ap)return c.tx(function()if ap=='way'and(a.hour or 8)>=19 then a.Way.night();e=a.Way.cur;if not e then return true end else dY(e,ap,150)end
e.broken,e.tried=nil,nil;e.msg=b('–ßL’zB “O fBEJ RU^ ˆjG˝@ŒWCF^UFtKVC=ˆˇs.');return true
end)end
function u.panel(e,z,ap)if e.tried then z=a.wrap(b('˜jA≈N~rG˙D¡[DL.'),z,444,22,2)+4 end
local ba=560
if not e.tried then a.btn(8,ba,464,56,e.broken=='wheel'and b('˜OIYyEjZ')or b('–ò»KZÀ^jZ'),function()u.self(e,ap)end)end
a.btn(8,ba+62,464,56,b('ı»DLB›50 F')..a.dollars(u.price(e,ap)),function()u.hire(e,ap)end)a.btn(8,ba+124,464,56,b('–ñ»Kd*KˇA›2,5 '),function()u.wait(e,ap)end)
end
function u.service(G)local i,k=a.person,bw.fixCost(G)if G.cond>=9 then a.err=b('–ß .');return false end
if i.cash<k then a.err=b('¯ ')..a.dollars(k)..'.';return false end
return c.tx(function()i.cash=i.cash-k;G.cond=I(10,G.cond+4);bw.syncHere();a.err=b('¿O“G˜¡M“CrËKZ.');return true end)
end
function u.garage(G)local i=a.person
if G.cond>=9 then a.err=b('–ß .');return false end
if u.day==v()then a.err=b('˜ŒXPiÏCÛK d.');return false end
if i.energy<22 then a.err=b('¯Ïÿ22 XHD.');return false end
if not a.Week.spend(120)then return false end
return c.tx(function()u.day=v();i.energy=i.energy-12;return u.begin(G.kind=='car'and q(3)>1 and'motor'or'wheel','fix_home','transit',{v=G.id})end)end
ai.NAMES.fix_run,ai.NAMES.fix_way,ai.NAMES.fix_home={'¯ '},{'¯ '},{'˜œA«S'}
local function cY(av)if av>0 then af.gainCraft(a.person,6,av);return af.craftName(6)..' +'..av..'. 'end;return''end
local b7={40,35,25,15}function ai.ENDS.fix_run(e,av)local J=a.Runs.cur;if not J then return''end
a.Runs.lose(J,b7[av+1]);J.msg=nil
if av>0 then J.broken,J.tried=nil,nil;return cY(av)..b('–£ : ')..b7[av+1]..'.'end
J.tried=1;return b('¯Ï@ DLFBÈ L¡M@j.')end
function ai.ENDS.fix_way(e,av)
local J=a.Way.cur;if not J then return''end
a.Way.apply(J,{t=b7[av+1],e=-5});J.msg=nil
if av>0 then J.broken,J.tried=nil,nil;return cY(av)..b('–£ : ')..b7[av+1]..'.'end
J.tried=1;return b('¯Ï@ DLFBÈ L¡M@j.')
end
function ai.ENDS.fix_home(e,av,aa)local G=bw.getVehicle(aa.v);if not G then return''end
local k=({-1,2,4,6})[av+1];G.cond=K(G.cond+k,1,10);bw.syncHere()return av==0 and b('˜JEÏG–¢LI„EŸLr.')or cY(av)..b('˜‡O]')..G.cond..'/10.'
end
y.ROLE[34],y.ROLE[31],y.ROLE[110],y.ROLE[32],y.ROLE[33],y.ROLE[85]='motor','load','load','wheel','wheel','wheel'y.BY[17]='wire'y.CALL.wire={'ıWUZzZCsdFB~˘iÏC—äÛALMjKAÂ«S.'}
y.CALL.wheel={'˛YyEowXF L’ fFAKM”P.'}y.CALL.motor={'–úopBYTG˝p‘ËV.'}
y.THANKS.wire={'ızZFCiƒÚ”XFE‘WANWCLŒpRG˜Ÿ=AXM&V.'}y.THANKS.wheel={'–®—Ñ¡F&ePiD~AYyFhJ^ÎQFtÿˇ¡ «Ù'}
y.THANKS.motor={'–ú&pF&pPiK“FLIqXT[MﬁÔjuL=Ûh AÒÀ f◊.'}ai.GAME.wire,ai.GAME.wheel,ai.GAME.motor={'—çhyS[˘'},{''},{''}
ai.JOB[#ai.JOB+1]={'shed',{'¿H∆A ^N'},{'–• T[s&FeB—çh∆….'},'wire',150,12,1.1,17,nil,nil,nil,1895}ai.JOB[#ai.JOB+1]={'flat',{'˛YyE wÕ'},{'˜…+[oDTF∆BLM—Ñ+.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
ai.JOB[#ai.JOB+1]={'tractor',{'˙ﬂNp'},{'˜€MPyÕÔ S≈ÏC~A’F”~A≈V.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()u.day=nil end})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,y,ao,aY,aw=a.L,a.Hands,a.Pen,a.Rules,a.Odds
local E,aC,aI,q=y.G,y.finish,y.act,a.Scene.dice
local ai,a4=a.Gigs,a.EduLaw
local function D(G)return b(G[1],G[2])end
local bb={{{'–§¡ ˛'},false,52,1,{'–£¡^uˇAj⁄OÌŸ◊G¿j⁄OÌHUFyMSÌŸ¡.'},{
{{'˝'},{'ıRWˆ ·ÀFBÂ·C.'},{'–¢Wˆ È O ≈ÊzEN.'}},{{'˜ÀˇÌVJ◊'},{'¿hd~ √€G˜NJFL Ú‡JdÙ'},{'–ëH ≈h¡z«FÂÙ'}},
{{'˜'},{'ı^NCDM€-tKuHD¡*A∆T.'},{'¿XuHD¡P^NCZXG–Ø^jB+ÊJ.'}},
{{'˜'},{'˛Y[MˇA=¡MÌŒEej.'},{'˛Y[√V[ ÏPeFL’ “˘.'}}}},{{'˛ –úˆ'},true,44,2,{'¿HﬁJBTR ~VWB√˘^VG˛È˘^VB≈‡ÃF@A≈Íƒ◊.'},{
{{'¿'},{'ızB~VBuLÔMO.'},{'–ë~Vi”ﬁJB@ˇo÷CoYU.'}},{{'–¢—Ñ'},{'‰ÎWB~ViKrÒ ¡ «√.'},{'‰ÎJ Ï+FQ~ Rˆ.'}},
{{'˛TÒ˘AÒS'},{'ı◊Py¡WB«*@IKC”ﬁ.'},{'¯B¡^¡CyIX XAACCBY◊N.'}},{{'–ê'},{'˙oNJB @[wƒˆzQ.'},{'ıyI€ML oK~BEdFt√˘B≈V.'}}}},
{{'˜¡ ˝'},false,29,2,{'–£J N…*AN¡ufHuEZjFEjEK—ä’ﬁ.'},{{{'ı'},{'–£+ˆ Œ]È ˇ¡‘◊X~ Bˆ.'},{'–£ €EÓBeﬁG–≠€MVÃ^ HO.'}},
{{'¿'},{'˝U¡uEEÀOG–õ˘EqKO◊.'},{'ı¡z«FÈuRG–≠€MVI≈V.'}},{{'–§'},{'¯B+Z N…C+ÚŒE—ÑNÀ.'},{'–§NË N…[sWBANLBRS.'}},
{{'–ë—Ñ˘ '},{'˙PyIL …DJÃFtN…*”ˇCRŒ.'},{'˝EqÊ^R  @[A◊J E√S.'}}}},
{{'ı –¢'},true,61,1,{'¿XOBo÷DC&-soœG–ñˆAjV~EL’W=Rˆ.'},{{{'–•Ës+'},{'–ú*√M&…VÃWB–¶qG–≠€M&…VÃWB.'},{'˛&FSVÃF¡-·AG˙‘R M◊÷.'}},
{{'˜ePDÁ'},{'˙oœB Xd*pdF÷Bz«.'},{'˛pƒ [”Í~G–¢j ÓEqOÙ'}},{{'ı'},{'–£ &Bo÷DC NBs+.'},{'–®NWB∆G¿HDE&BK“.'}},
{{'–úJ^ =@˘Z'},{'–ëËÎJB&]˚–¢LFDÒIRÁ¸.'},{'˛&U @zP SG˙zJ ≈=@˘.'}}}},
{{'–ê –†˘'},false,38,3,{'¿X^wD@ƒˆ ◊ÀFwiKﬂDNUÀG˜pRBAŸ=.'},{{{'˜NU*@'},{'˜ È œ~ BA[EKN.'},{'˜NUË√~fIuHZ y˘FÈ qÓuHT.'}},
{{'¿'},{'‰pRŸIÂ¡ ◊^NG˜jE·WCV.'},{'¯JŸIuHXÁG–Ø‘ÎJ ÓFÿopR.'}},
{{'˜Ÿ=-◊œO'},{'¯Sƒ≈ÈPy  ◊AˆCy.'},{'˙P·ˇ~  [^FBœWCR.'}},
{{'–ë~ oK’'},{'–ë~ À@ qNFÂX √˘.'},{'¿E~V È ÓPz«Z eCyI@.'}}}},{{'–Ø ı'},false,24,3,{'˙N~ S ˘SG˛iy=UÛNTRFÿJFEh÷Ù'},{
{{'˛'},{'–úfËK◊G–≠tÈFAd €MÙ'},{'–ìNTRIÓ G–≠€M∆T[Nœ.'}},
{{'˜'},{'–ØzLJ ŒEB«SG–†SÂ‡J[ @FKXT.'},{'–†SÂ‡J[ @G–ï È J.'}},
{{'–•ËZQ'},{'‰Q~ BKXBL¡FyIRˆ.'},{'ıyIL È   @[KF[DBZ.'}},{{'¿ —Ñ'},{'¿UpV]˚–¢F–ØF¸.'},{'¿UpV]˚–ëDF–ìh¸.'}}}},
{{'˙ –ó'},true,35,2,{'–õ~BeÒ^dPX*KPZ —ç“NG–ìe≈DUÛ[Nd.'},{{{'–ê'},{'˜ oJB @[S.'},{'–¢NioJB @FeCA+DˇÙ'}},
{{'–ë'},{'ı~z…˘»G–ëYVIL∆JFUWV.'},{'–ú≈o∆ÿÎJ]˚–≠tHFTCPN¸.'}},
{{'–≠'},{'¯B—çV]˚˙MŒG–ò M—ç€E€¸.'},{'¯B—çVCR√Fÿ∆d]˚˜H¸.'}},{{'¿ˇ˘'},{'–úiN“ÛKuyOG–†˘MˇJÃWBdÙ'},{'–≠“P~ ¡ Ó*¡FÈ‹J^ S.'}}}},
{{'–ò –ì'},false,47,1,{'–¢AXB÷ﬁJ^[BeÁCf]œOP YYF√BVÃ.'},{{{'–ó'},{'ıL¡ËD¡BK ŒE„.'},{'–úYIWŒEMhÁFYY MAA¡.'}},
{{'˙Kﬁ*O'},{'–ØPR ŒEoG˙ ƒ‹”~u⁄G–ëEh.'},{'¯B≈Ó RU^ Ê*e.'}},
{{'–ñ '},{'¿XrIŒFs[ˆÙ'},{'¿EJP CAÈ JP „O˘Ù'}},{{'–ßˇ'},{'˙uhd~ DRAA”~ ˚qÓ¸.'},{'–ßf^ZJrIjG–Øz◊JFB —çN.'}}}},
{{'–ìL«Bı„—Ñ'},true,58,4,{'˙N~B¡ Ï*KÔCHCJ~A¡ hd^.'},{{{'–ê'},{'–úÌoJBMG–ú*W¡WV.'},{'–úÌJBŸ=SG–ØuLJzZ.'}},
{{'˛'},{'˜jBWCRBO√ﬁG–ìUp~FL¡M—Ñ«.'},{'˜ RAszZZG˝wA”~BA.'}},{{'˜NUCKr'},{'–¢AKrFX‘LFXo=R.'},{'¿Yri—Ñp^uLœEÏFo.'}},
{{'ı'},{'–£P H XÿAtG–ò XoABC·RS.'},{'˜·HDF”DBA∆O˘G–Ø^jurJ qˆO.'}}}},
{{'–† ˜'},false,33,4,{'˙N~ Ò‹qDR~ DeÔ HÿoUˆ .'},{{{'˛'},{'˙^ F√Bœ¡G–õ˘EPR d.'},{'–ìNTRIÓ OC~SG–≠€M÷CÍ.'}},
{{'–®'},{'¿Q~WUAÀˆNFZLBK.'},{'–® È qÎJ‹Q~ By˘.'}},{{'–†„Í'},{'¯@ WŒEK‘U˘FXd*ÚV.'},{'–†÷WfœG–òWŒE≈DRÚEs¡z=.'}},
{{'˜'},{'˙PLƒÃWˆ‹RR YQG–ØWCˆ.'},{'ı €ML ÈW~  HG˜”TC.'}}}},}
y.CASES=bb
local eU={{'˝ZBHCV*AË NHG–†ÒC^WChJ[OtÂH.'},{'–£ˇL ÏCœ∆~FﬁCuHZ.'},{'ıyIe‘rJurEuH*EOOG–ïDIXo◊.'}}
local ex={{'–≠tÏCV*NG¿HCBRBMyIFuCKYˇÙ'},{'¿‡Nﬁ[‡JfI’ OzH‹’PLP ˆ.'},{'¯B”CrG¿H€Y‘ÍﬁV:^rIH√.'}}
local eP={{'˙Ó+[FwÕ*YP ◊FwÕ*&.'}}local et={{'˙Dﬂu=Os'},{'–®—Ñ'},{'–òNTRÕCN&'},{'–¢ˆ'},{'ı '}}
local ej={{'¿Up UE^UEA&hM.'},{'˙VÃFÿAÂ¡WC…VÃ.'},{'˝w RFARIXTÃ.'}}
local eC={{'¿· @FKZ fFKZ J^ﬁ.'},{'˛N A”MXG–¢V*DS.'},{'ı«PK+VF€FwD@dFD^d.'}}
local eN={{'–ë‘RJ]LOBˇ¡uƒ.'},{'¯DˇG¿QFQFdC⁄dF¡WB∆Ù'}}local eX={['9:3']=1,['10:3']=1,['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
E.judge={name={'˜dCf=O'},at={438,64}}aY.add('judge',E.judge.name,{'–†TFU@ ÚRUFA++ﬂKXˇC+SqOÙ'},{'–•XU @Fs VÃÔ»VR[DMXF+»oŒEœ”jA€G˜=AVÍ ∆I˘]yÚ+ﬁTFÈAwˆÃG¿⁄[BNS w wD⁄RD….'},
{'‰√^UV wdC+SqOG˜ˆˇCwD⁄RDBRˆMŒEoD@IŒF&ˆˇCoD@IDHG˙TÃPP≈ÏCŒ.'})
function E.judge.new(...)return(c.F[7013]or c.cold(7013,function()return bb,y,aw,q end))(...)end
function E.judge.right(e)return K(1+bb[e.n][4]+e.cir,1,bb[e.n][4]==4 and 5 or 4)end
function E.judge.top()local aq=a.Code.law(a.World.C(a.hero));return aq.death and b('˜L+[Î')or aq.life and b('¿@dCqˆO')or b('˜j*Y^H]')..a.Code.span(aq.top*365)end
function E.judge.ask(e,f)if e.s[f]>=(f==5 and 1 or 2)then return end
if e.left<=0 then a.err=b('ısP]KBQ.');return end
e.s[f]=e.s[f]+1;e.left=e.left-1
end
function E.judge.rule(...)return(c.F[7014]or c.cold(7014,function()return E,b,aC end))(...)end
local function dA(l,z,a8)a.box(8,z,104,118);a.Face.who(10,z+2,1,{name=D(l[1]),fem=l[2],age=l[3]},a8)a.bold(122,z+2,D(l[1]),300,21)end
function E.judge.draw(...)return(c.F[7015]or c.cold(7015,function()return ej,bb,et,E,ex,b,eC,eN,eP,eU,D,eX,a,dA,aI end))(...)end
local bt={{1,{'˜VRIRP¡  +G˙dFNﬁF÷XMo«ˆ “˘.'}},
{1,{'˜VRO˘BJBYŸG˙oM÷ ZFBDBN….'}},{1,{'˜e ¡ÃFt≈JG¿H€Y^‡@^ ŒEUFKC+.'}},
{1,{'˜Ÿ=PR‘EdˆFAG–õÕP WI≈wˇJ.'}},{1,{'–òœÌqKO “˘G˙ qK+ FtY@ sz@.'}},
{2,{'¯B∆C+ÚLQÀ^ O˘JjAK.'}},{2,{'¯Sƒ≈K*À~PL¡ÀF‹—Ñ+.'}},
{2,{'¿ŸCŒŸ[K*AWC÷X~ zZ.'}},{2,{'ı S≈Ju◊ ﬁOF+hUÒÕ*M«Á.'}},
{2,{'¯B”CK*…WJ NdCs.'}},{3,{'¿X*h+¡:P ‹XG‰√ XzP.'}},
{3,{'˝FKPLƒ[Bw√*AKZ‘JÃG–≠tOŒE≈@V.'}},{3,{'˜s[KE◊ ÂVs G¿HWCwNˇ»OO.'}},
{3,{'¿X*”M”DTG˙OC”ˇ»≈KZ@.'}},{3,{'¿XZPŸs+˘» ABG–ó+TFH.'}},
{4,{'ı YCK*K~zœÀ BK=OÙ'}},{4,{'˝[KEJP SiFUp⁄F÷ÊJ.'}},{4,{'¿XWCˆMLG˝RC÷X.'}},
{4,{'¿HPƒIo—çAG–ß∆ÕCˆA·ÁWCdÃ.'}},{4,{'ı —çZ eC“Z dE∆OFA€-tY@ &VT.'}},
}y.CLAIM=bt
local cz={{'˝”ﬂVR'},{'˙—äOIK-”DZ'},{'˙NT[^L˘'},{'¿H∆]zRWC&dTÃ'}}local eK={{'˜VRI·VÃP “˘F+‹wD@Z O.'},{'˙—äOC·√C”DFtwORIqrJ ŒEÙ'},{'–¢V*hÃÕ*‡JuQF=*K”~  VŒ.'},{'˜^f~ÃG˙ORIR ED◊.'}}
local eI={{'˜VRIÎJ[¡CfG–óJ —çtjV~.'},{'–ßsz„Ciw—ä“FsPUCJ.'},{'¿hÃÕCK&RAofG˙Us@d.'},{'¿H∆ &È¡G˜[K”~WCV.'}}
local eB={{'¿hÃÕCŒX[&Õ]ˆ⁄F√BUMoUÙ'},{'¿hÃÕCŒX[sy@OÁ]ˆMdCw—äOÙ'},{'¿hÃÕCŒX[Á]KUohBPƒS.'},{'¿hÃÕCŒX[e⁄Ã]ˆ⁄F√B&SˆM“Ù'}}
E.plead={name={'–† ˇ'},at={438,64}}aY.add('plead',E.plead.name,{'–£=ﬂ&[Ó^sIhÃÕ z@˘Q.'},{'˙ORIh=¡M⁄IUXUG¯BSPLTC&V:^◊EVR[”TFKTRƒˆPˇIw—äOFo∆√C&VCERUFoKDeC”∆ÔLÕ*& hXMuhÃÕFÍÕ*XMXdG˙ N ÿKUˇQÃ]BÍÕ &VB&.'},
{'–£uhÃÕ^œPÀFÈWrÒ^Í]ˆ*&VFyÚÍ@FhXMHG˝y⁄IYŸU‹„C—çt∆ˇ[K=.'})
function E.plead.new(e,aF)e.c,e.j,e.i,e.like,e.n={},4-aF,1,q(4),q(#bb)local br,cX={},{}while#e.c<5 do local f=q(#bt);local C=bt[f][1];if not br[f]and(cX[C]or 0)<2 then br[f]=1;cX[C]=(cX[C]or 0)+1;e.c[#e.c+1]=f end end
end
function E.plead.reply(...)return(c.F[7016]or c.cold(7016,function()return bt,b,eI,aw,eK,D,K,q,aC end))(...)end
function E.plead.confer(e)if e.ask then return end
local C,ar=bt[e.c[e.i]][1],{}for f=1,4 do if f~=C then ar[#ar+1]=f end end
table.remove(ar,q(3));e.ask=1;e.two={ar[1],ar[2]}end
function E.plead.draw(...)return(c.F[7017]or c.cold(7017,function()return bb,bt,E,b,eB,ao,cz,D,a,dA,aI,I end))(...)end
y.ROLE[18],y.ROLE[114],y.ROLE[115],y.ROLE[19]='plead','plead','judge','judge'y.CALL.judge={'˝REoŒX]VCVRFA€-t Ouh¡G–óJ ÏCKÈF—Ñ €Ù'}
y.CALL.plead={'¿hÃÕCÏCRFKqˇTÕ*LMf B«SG˙ORI€MSNﬁ.'}y.THANKS.judge={'¯B“˘Cj‘OrIw]A&F√EiŸ~FA&F√EVG–ìUp⁄F÷EN=“œ.'}
y.THANKS.plead={'ı Ó*KqˇTÕ*&Ê ◊À‹+JuHP @sG¿H^ SD.'}ai.GAME.judge,ai.GAME.plead={''},{'ˇ'}
ai.JOB[#ai.JOB+1]={'jury',{'¿hÃÕWBXz@'},{'˙+˘»RUÌÏCfÕÔi@˘QFAf MÌw=.'},'judge',180,8,0.7,14}
ai.NAMES.own_case={'ıCwD@dCR'}function ai.ENDS.own_case(e,av)local O=a4.legalCase;if not O then return''end
O.speech=({-6,6,16,26})[av+1]return av==0 and b('˜[qrJ ˚+D… oœ¡¸‹KLƒ.')or b('–†Ihwˇ~AzRG˙oK z@Iﬁ.')
end
function a4.defend()local O=a4.legalCase
if not O or O.speech then return false end
if a.person.energy<20 then a.err=b('¯Ïÿ20 XHD.');return false end
if not a.Week.spend(120)then return false end
return c.tx(function()a.person.energy=a.person.energy-10;return y.gig('plead',{id='own_case',lv=O.prisonDays>1500 and 3 or O.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()y.lastCase=nil end})
end
do
local a=c.V
local Q,I,t,A,K,by=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,y,ao,aY,aw,x=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local E,aC,aI,q=y.G,y.finish,y.act,x.dice
local o,af,ai,aA,a4=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local Y,h={},{}a.Army,a.Maim=Y,h
local ak={arm={{'¯ «Á'},{'˜~BAU√DI@Co2G–¢¡◊[N&BA«IqÊFKË ”q.'},{{1,2},{3,2}}},
leg={{'¯ '},{'–õU√DIA÷d“œDI@G–®PœCRFuH’Z ŒÙ'},{{3,2},{2,1}}},eye={{'¯ ◊q'},{'ıŸh⁄C@Co2ÔXTRs‹ÂDHWCœ.'},{{6,2}}},
blind={{'˜'},{'ıŸh⁄C@Co4G–†&B„E·FCˆMAUp⁄]YFNFR—ÑÈFSFN…G˜jZ B«IR.'},{{6,4}}},
}h.KIND=ak
for f,H in pairs(ak)do a.Story.TRAITS[f]={H[1],H[2]}end
function h.has(i,f)local C=i and i.traits;return C and C[f]or nil end
function h.any(i)for f in pairs(ak)do if h.has(i,f)then return true end end return false end
function h.give(...)return(c.F[7018]or c.cold(7018,function()return Y,ak,b,h,aA,x,D,a,o,K,t,A end))(...)end
local eh={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function h.unfit(i,aW,bA,c_)local cb,cZ,dN,dD=h.has(i,'arm'),h.has(i,'leg'),h.has(i,'eye'),h.has(i,'blind')if dD and not(eh[aW]or bA==25 or bA==13 or bA==16 or bA==15)then return b('ƒi◊q')end
if dN and(bA==19 or aW==60)then return b(' XO ◊Z B«I≈ˆ')end
if cb and(aW==14 or aW==15 or aW==72 or aW==50)then return b('ƒiwC«Á')end
if cb==1 and((c_ or 1)>=2 or bA==19 or aW==60)then return b('’uH’B —çWCNTÃ')end
if cZ==1 and(c_ or 1)>=2 then return b('’uH’ByI@IodWC”D⁄')end
if(cb or cZ)and(c_ or 1)>=3 then return b(' ')end
if(cb or cZ or dN or dD)and aW and aW>=116 and aW<=118 then return b('ÂDHWCL')end
end
function h.noWheel(i)return h.has(i,'blind')and b('ıWCTCeG–ïDI~VFKAA«.')or h.has(i,'arm')==1 and b('˙d*«√*«I≈LQG¯Ï@uH’.')or nil end
function h.step(i)return(h.has(i,'leg')==2 and 1.3 or h.has(i,'leg')and 2 or 1)*(h.has(i,'blind')and 1.4 or 1)end
function h.price()return t(12,A((a.Civic.meanWeeklyWage(o.Cities()[o.S(a.hero)or 1])or 20)*1.6))end
function h.aid(...)return(c.F[7019]or c.cold(7019,function()return c,ak,b,h,a,I end))(...)end
function h.sight(...)return(c.F[7020]or c.cold(7020,function()return c,b,h,aA,a,q,I end))(...)end
function h.rows(i,z)for L,f in ipairs({'arm','leg'})do if h.has(i,f)==1 then
a.btn(8,z,464,52,(f=='arm'and b('¿H’ «A›')or b('¿H’WA›'))..(i.vet and b('VLƒ yQd')or a.dollars(h.price())),function()h.aid(f)end);z=z+58
end end
if h.has(i,'blind')and i.cat and a.year>=1950 then a.btn(8,z,464,52,b('˙L˘WB◊q ›')..a.dollars(h.price()*2),h.sight);z=z+58 end
return z
end
x.later('maimed:big:must pension_first',117,function()return x end)
local function aE(i)if not i.alive then return end
if i.pension then i.cash=i.cash+i.pension;if not i.pen1 then i.pen1=1;x.push('pension_first')end end
if a.noEvents then return end
if af.age(i)>=60 and not i.traits.blind and a.Body.lot(0.045)then
i.cat=1;h.give(i,'blind',b('–ú R X BXZFSÌDHCLJFAX+iH‘f.'))
end
Y.week(i)end
local en,el,e2,cE,bK,bd=64,44,16,96,7,8
E.soldier={name={'¿ '},at={440,480}}aY.add('soldier',E.soldier.name,{'˝AENy√*NA+ÍG–õC÷‹≈ÂXdÀ.'},
{'–óBXPiRVCWBŸ=ˆˆ VÀG–®hU√*KSqdFÀB ﬂs¡MÂ—çZ XF«Z &@FÀB¡M+ÔPeCÚ≈‡ˆF+z‡¡G–õ¡BKDI«G¯TCos¡:P“AKVMNQFÛ÷DRFAÈWBX jYTG¯TCoN@EZFwiLQG¿HYÀ MX X.'},
{'–¢ANÕ:PfPdÃM‘G–¢¡◊[No ‡QÃWBˆ G˜ s&*QË√VÃ.'})local function bV(s,z)return s+(z-1)*bK end
local function d2(e,s,z)for f,aa in ipairs(e.ne)do if aa[1]==s and z==1 and aa[2]==1 then return f end end end
local function d0(e,s,z)for f,F in ipairs(e.fr)do if F[1]==s and F[2]==z then return f end end end
function E.soldier.aim(...)return(c.F[7021]or c.cold(7021,function()return bK,bd,K,q,bV,t,I end))(...)end
function E.soldier.new(e,aF)
e.lv,e.m,e.ne,e.fr,e.gr,e.t,e.hit,e.sv,e.low=aF,{},{},{},2,17-aF,0,0,nil
for z=1,bd do for s=1,bK do e.m[bV(s,z)]=z>1 and z<bd and(q(100)<=24 and 1 or q(100)<=13 and 2 or 0)or 0 end end
e.x,e.y=4,bd
local a7={1,2,3,4,5,6,7}for L=1,aF+1 do local f=q(#a7);e.ne[#e.ne+1]={table.remove(a7,f),1,0}end
for f=1,3 do e.fr[f]={({2,3,6})[f],bd,1}end
E.soldier.aim(e)end
local function gx(e,aH)e.hit=e.hit+1
e.msg=aH
if e.hit>=3 then aC(0,b('˝JCiKOC„EEA-t«AK S.'));return true end
end
local eA={{'˙EG–¢LVIdFœ»€Ù'},{'–£ﬁ~EÂG–§BhBKUƒWB.'}}local function eb(...)return(c.F[7022]or c.cold(7022,function()return E,eA,b,bK,bd,aw,D,K,q,aC,bV,d0,I,d2,gx end))(...)end
function E.soldier.tap(...)return(c.F[7023]or c.cold(7023,function()return b,aw,a,by,q,bV,d0,t,d2,eb end))(...)end
local function fC(s,z,cL,fh)if fh then a.ink(s-13,z+8,26,4);a.box(s-18,z+4,9,8);a.line(s-4,z-8,s+4,z-8);a.line(s,z-12,s,z-4);return end
local i={s-12,z-2,s-10,z-10,s-4,z-15,s+4,z-15,s+10,z-10,s+12,z-2,s-12,z-2}a.cut(s-12,z-15,24,32)if cL then a.ink(s-10,z-10,21,8);a.ink(s-5,z-14,11,4);a.ink(s-9,z+7,19,9)else a.box(s-9,z+7,19,9)end
a.g:polyline(i);a.box(s-6,z-2,13,9)end
function E.soldier.draw(...)return(c.F[7024]or c.cold(7024,function()return el,en,E,b,bK,bd,a,e2,cE,aI,aC,Q,fC,bV,A,eb end))(...)end
local cu={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}E.command={name={'˛ '},at={440,64}}aY.add('command',E.command.name,{'¿H»—ÑHM&[ÓP XZ ∆C~A&XƒIŒEÌ√˘ ∆E.'},
{'ıNWÍF÷POÔLTCD‹&ﬁ…ChÎ]Az@G–ßrEo—Ñ◊C—çtQJÕFPNB∆ErBœ”FKË N=ÁG–†=ËKS A~FACN &UMﬁFDR√G˙e⁄[Œ]Y‹ezˆM…Fy‹ËXF√iˇ¡ X.'},
{'¯ˆuhÎirKˆÃG˜NO…ˆÃ^~iAsdEﬁG–¢ABL¡WBXZ DC—çt”Ê‹K=FAB+q NHG–óBS QJÈZ ÃBRU.'})
function E.command.plan(e)local aO,ba
for f,r in ipairs(e.s)do r.hit=nil;local k=r.e-r.u-(r.p>0 and-1 or 0)-cu[r.t][2]*0.5+q(3);if r.e>=2 and(not ba or k>ba)then aO,ba=f,k end end
if aO and(ba>=1 or q(3)>1)then e.s[aO].hit=1 end
if e.lv==3 and q(2)==1 then local f=q(5);if e.s[f].e>=3 then e.s[f].hit=1 end end
end
function E.command.new(e,aF)e.lv,e.s,e.r,e.o,e.d,e.gun,e.lost,e.sel,e.log=aF,{},4,3,1,3,0,3,{}for f=1,5 do e.s[f]={u=2,e=2+(q(3)==1 and 1 or 0)-(q(4)==1 and 1 or 0),p=0,t=q(5)}end
for L=1,aF do local r=e.s[q(5)];r.e=r.e+1 end
e.er=1+aF
E.command.plan(e)
end
local eM={add=function(e,r)if e.r<1 then return b('–†’LuD.')end;if r.u>=6 then return b('–ë„CyI≈K∆TÃ.')end;e.r=e.r-1;r.u=r.u+1 end,back=function(e,r)if r.u<1 then return b('–óyIO√EV.')end;e.r=e.r+1;r.u=r.u-1;r.atk=nil end,
see=function(e,r)if r.see then return b('–óyIÏC&R.')end;r.see=1 end,gun=function(e,r)if e.gun<1 then return b('˜+i√~r.')end;e.gun=e.gun-1;r.e=t(0,r.e-1);r.fire=1;r.see=1 end,dig=function(e,r)if r.dig then return b('–óyIÏC√Jr.')end;if r.u<1 then return b('–óyIO√EV.')end;r.dig=1;r.atk=nil end,
atk=function(e,r)if r.atk then return b('¿hÎ ÏC&ﬁ.')end;if r.u<1 then return b('–óyIO√EV.')end;r.atk=1 end,}function E.command.order(e,g)if e.o<1 then a.err=b('¯BŒX[hÎU „CV]ﬁCœSW.');return end
local a_=eM[g](e,e.s[e.sel]);if a_ then a.err=a_;return end
e.o=e.o-1
end
function E.command.night(...)return(c.F[7025]or c.cold(7025,function()return E,b,cu,aw,q,aC,t,I,A end))(...)end
local eV,eG,eF,cB=91,12,250,26
local function fF(...)return(c.F[7026]or c.cold(7026,function()return ao end))(...)end
local function fG(C,s,z)local ae=pcall(fF,C,s,z);if not ae and C==5 then for f=0,1 do local m=s-24+f*28;ao.shape({m,z+10,m,z-4,m+10,z-12,m+20,z-4,m+20,z+10},3);ao.solid(m+7,z+2,6,8)end end end
local function fv(s,z,r,cL)a.cut(s-20,z-13,40,26);a.box(s-20,z-13,40,26);a.box(s-19,z-12,38,24)if cL then a.ink(s-17,z-10,10,20)else a.line(s-18,z-11,s-8,z+11);a.line(s-8,z-11,s-18,z+11);a.line(s-7,z-11,s-7,z+11)end
a.bold(s-6,z-11,r,24,18,true)
end
function E.command.draw(...)return(c.F[7027]or c.cold(7027,function()return E,b,cu,eF,eG,ao,cB,eV,D,a,aI,K,Q,fv,fG end))(...)end
local bM={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function Y.war()local d=o.S(a.hero);for L,_ in ipairs(a.Events.list)do if _.k=='war'and(_.co==nil or _.co==o.C(a.hero)or _.cid==d)then return _ end end end
function Y.inArmy()local P=a.Jobs.current;return P and P.roleId>=116 and P.roleId<=120 and P.roleId or nil end
function Y.locked()return Y.f~=nil end
local cy={{{'¿L…W=R]M√QG˛»ÎJŸI◊ÕP@Õ syZ.'},{'˛[&DJFQEp∆zJG–ú«VCK ‹YX.'},{'ı ·CU[S·G˜·«ˆ &ÛK…«Fo*‡JrI⁄o+O.'}},
{{'˝IVˆW=RˆG˜KAMœ*ˆ‹XM&Rd.'},{'¯ˆ^ €*DeiRG–úRX[+ZFUBÏÙ'},{'¿hBK·G˛Z-thÛdÁFA[HB wÏﬁV.'}},
{{'–ìUp⁄F—çtK=C+DOÔuH*N €CUp~.'},{'ıy+FA+ O*s¡*K¡MedG˙CDeÕ^ˆ.'},{'˛€-tK~WB«DÍCG˙P¡ NChSq.'}},
}function Y.start(...)return(c.F[7028]or c.cold(7028,function()return Y,b,h,a,o,q end))(...)end
local function fP(...)return(c.F[7029]or c.cold(7029,function()return Y,a,t end))(...)end
function Y.fighting()local e=y.cur;return e and not e.stars and e.gig and e.gig.id=='front'end
function Y.battle(...)return(c.F[7030]or c.cold(7030,function()return Y,c,y,af,a,K,fP end))(...)end
local function ff(i,aH)i.alive=false;i.health=0;i.deathCause='violence';i.deathNote=aH;Y.f=nil;a4.checkDeathBio()end
local dq={{'=JI˚–óBNHD¸'},{'=JIBfOCUhˇ'},{'p@F¡*Ao◊'}}ai.NAMES.front={'¯ —Ñ'}function ai.ENDS.front(...)return(c.F[7031]or c.cold(7031,function()return Y,af,b,h,bM,D,a,K,q,ff,t end))(...)end
function Y.home(...)return(c.F[7032]or c.cold(7032,function()return Y,c,af,ak,b,h,dq,aA,bM,x,D,a,o,t end))(...)end
function Y.promote(J)local P=a.Jobs.current;local l=a.Jobs.role(J);if not P or not l then return end
local b5=a.Jobs.role(P.roleId);local f=l[6]/b5[6]P.roleId,P.posTitle,P.tier,P.load=J,b(l[4],l[5]),l[3],l[8];P.basePay=A((P.basePay or P.weeklyPay)*f);P.weeklyPay=A(P.weeklyPay*f)
a.person.job,a.person.jobTitle=J,P.posTitle..' ¬∑ '..(P.employer or'')end
function Y.desert(...)return(c.F[7033]or c.cold(7033,function()return Y,c,a4,b,aw,aA,a,o end))(...)end
local function fl(...)return(c.F[7034]or c.cold(7034,function()return Y,af,b,dq,cy,ao,bM,D,a,o,I end))(...)end
x.later('army_call:big',118,function()return Y,b,x,a,o end)
function Y.week(i)local _=Y.war()if _ and Y.inArmy()and not Y.f and not _.served and not x.q[1]and o.S(a.hero)then _.served=1;x.push('army_call',{})end
end
y.ROLE[116],y.ROLE[117],y.ROLE[118],y.ROLE[119],y.ROLE[120]='seek','seek','truth','truth','truth'
y.CALL.soldier,y.CALL.command={'–†VBVR]KN.'},{'˛BN@FSNﬁA‡Ê.'}y.THANKS.soldier,y.THANKS.command={'˙dKOW¡Pf L’ AeﬁG¿h¡ ^jˆ —ÑÀ.'},{'˜YﬁM&JPj ∆IoÊF SD*K √.'}
ai.GAME.soldier,ai.GAME.command={''},{'ZÒUO'}c.reg('army',{reset=function()Y.f=nil end,week_end=aE,extra=function()return{f=Y.f}end,setExtra=function(s)Y.f=s.f end,screens={front=fl},})
end
do
local a=c.V
local b,x,bH=a.L,a.Scene,a.Days
local q,aX,cT=x.dice,bH.try,x.fx
local function D(G)return b(G[1],G[2])end
local function fJ(bo,cg,fA,a_,e5)return function(i,m)if q(100)<=bo then return D(fA)..' '..cT(i,cg,m)end;return D(e5)..' '..cT(i,a_,m)end end
x.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,x,a,q,cT,fJ,aX end)for L,f in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bH.STREET[#bH.STREET+1]=f end
local bv=bH.TRADE
bv[16],bv[23],bv[24],bv[25],bv[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bv[14]={'d_case','q_defend'}function bH.fits(f)local H,w=x.mark(f),a.heat(a.hero)return not(H.cold and w>-1 or H.hot and w<22 or H.when and a.year<H.when or f=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local bL=a.Runs.EV
local function a6(ag,j)if bL[ag]then bL[ag][#bL[ag]+1]=j end end
for L,ag in ipairs({'lorry','bus','call'})do
a6(ag,{{'ıL=AeÕCNG˙A√ˆFwWFC√ÛL.'},{{'–ñ» O'},{t=20,m=3,z=-6},{'–£‡~As  OSF+@dEj Ù'}},{{'˙—ä»EKˆ'},{t=4,l=-6,z=4},{'¿YCÎJŸIeZG–ßFj hƒ“.'}}})
a6(ag,{{'¯BL¡DCŒ“HˇÌ·˘VG˝OCDMA&T.'},{{'¿'},{t=12,m=10},{'˙‘O[A”D~PfuL÷.'}},{{'¿H»K À'},{t=1,z=2},{'ıiKÛÂ·.'}}})
a6(ag,{{'¯Bw≈+F-KW¡ pMdG¯A.'},{{'˙DÒUT[AK'},{t=18,m=10},{'˙Y~AˆWBy⁄G¯AÎÛf.'}},{{'¿ŸJﬂAQ'},{m=-4},{'¯A&V~A∆ZÔWCJFtdA·Ìˆ.'}}})
a6(ag,{{'–ìAML’ze DHsG¿Ÿ=O*‡ÒU~[A&hMo…WZL.'},{{'¿HDﬂ'},{t=8,m=4},{'¿H“G¿Ÿ=O*Áƒ.'}},{{'¿hQ[ÌNˆ'},{t=2,l=-4},{'–†rIpjG–ìI≈D~WAL.'}}})
end
local V=a.Way.EV
local function bs(ag,j)V[ag][#V[ag]+1]=j end
bs('foot',{{'¿Ÿ=AK[DMÍG¿HDEÍIÂNF’zZ.'},{{'ı'},{m=10,st=-8},{'˜ €*Dei·√CCKFÿ+DHOC«Ù'}},{{'¿'},{m=6,t=5},{'¯t≈&ÊÔ“œDIOŒE≈DT.'}}})
bs('foot',{{'˛ŸAw=ˆMK L¡*AMj √.'},{{'˜∆I O'},{t=40,s=35,m=8},{'˛fFJF˘‹U‡ABAX.'}},{{'¿ZI√T'},{t=90,e=-14,c=4,m=5},{'¿HÚBﬁG‰Q~AA+~A€ﬂ√.'}}})
bs('foot',{{'–úJADHMq«‹ˆMQ B”X]Xƒ ·ƒ.'},{{'–†fÎ»·ƒ'},{m=10,st=-10},{'–õŒCDJEjG–¢o¡M≈JC«.'}},{{'¿ '},{t=10,h=-1},{'–úÊCdFQE·oAf.'}}})
bs('foot',{{'¯BDYCw—äO]˚˙DedFJCLyd¸.'},{{'¿A‡ed'},{t=20,m=5},{'–ëELyd]’FNBA-t·˘ˆˇCU˘.'}},{{'˝r»˚@¸'},{m=8},{'˜=ˆˇ*OÌ‡ÒU~[AKN~ .'}}})
bs('wheels',{{'¯B‡PDV~rICRŒG¯AXo≈D  NG–£ O ÏCwˇ*√D¡.'},{{'¿'},{t=15,m=8},{'–ëH~AÈVG˙oJBÂÀFAwBK’Ú‡Q.'}},{{'–ò»H'},{t=35,k=-1},{'–ëH ÓG–†Z^ ·“√*˚HBV¸.'}}})
bs('wheels',{{'˝L@S[ËEoeÔf «~ANÁ.'},{{'˛ﬂŒEKsd'},{c=-3,s=30,m=10,t=25},{'˜À Nd‘y~AoLJG–¢LI—çtNOÙ'}},{{'–ú=@ÿ»+œ'},{t=15},{'¯B÷’CÂÀUC+rIœCV*AVÔLƒ“.'}}})
bs('wheels',{{'–£zeADMG¿HDEF¡◊FAW¡uV.'},{{'–ó'},{s=25,m=8,t=8},{'¿H‹qrË˚X À^ RUS¸ÔiKD~A∆d.'}},{{'¿XHﬂH'},{m=10,t=5},{'˛€-t=ˆˇ*K∆ pŒ.'}}})
c.reg('chance',{})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,x=a.L,a.Scene
local o,af,q=a.World,a.Hero,x.dice
local function v()return a.elapsed or 0 end
local N={last={}}a.Care=N
local ds={{'–ó'},{'–ë'},{'˜'},{'¯'}}
local function D(G)return b(G[1],G[2])end
local function de(i,f)return A(f==1 and i.health or f==2 and i.energy or f==3 and i.satiety or i.stress or 0)end
local function a_(i,f)local G=de(i,f);if f==4 then return G>=70 end;return G<=({35,18,25})[f]end
local function aI(...)return(c.F[7035]or c.cold(7035,function()return c,af,b,a,K end))(...)end
local function cf(bk,r,gh)return{bk,function()a.open(r,gh or 1)end}end
local function f6(bk)return{bk,function()c.tx(function()a.Week.restDay()end)end}end
local function d5(...)return(c.F[7036]or c.cold(7036,function()return c,N,b,a,o,aI,K,cf,t,v,f6 end))(...)end
local function aH(...)return(c.F[7037]or c.cold(7037,function()return b,a end))(...)end
local function ay(...)return(c.F[7038]or c.cold(7038,function()return b,ds,D,a,K,Q,d5,de,aH end))(...)end
local function fS()a.screen='care';a.filter=4;ay()end
local function at(f)return{{'¿Î»CKw'},function()a.Scene.after=function()a.open('care',f)end;return b('ıi‡Û“D‹÷rJFtKV.')end}end
local function ft(f)return function(i)if q(3)>1 then return b('˜jE≈”FÿAÏC≈DJ.')end
if f==4 then i.mood=K((i.mood or 60)-8,0,100);i.stress=I(100,i.stress+6);return b('ıHPWhÛoJÀÔJË”YJFŸ=AV.')end
if f==1 then i.health=t(8,i.health-4);return b('˛PL DJEÏG˙OP=¡Mqr.')end
i.health=t(8,i.health-3);return b('ı ◊q‘sREEo∆O˘G¿ŸRF&D~.')end end
x.later('care_4 care_3 care_2 care_1',120,function()return x,at,ft end)local function cM(i,ad)if not i.alive or a.noEvents or a.Army and a.Army.f or not o.S(a.hero)or a.EduLaw.prisonDays>0 or x.q[1]or a.Way and a.Way.cur then return end
local C=o.city(a.hero);if not C or C.ghost then return end
for L,f in ipairs({1,4,3,2})do
if a_(i,f)and v()-(N.last[f]or-99)>=12 and v()-(N.any or-99)>=4 then
N.last[f],N.any=v(),v();x.push('care_'..f,{})if ad and not ad.stopReason then ad.stopReason=D(ds[f])..': '..de(i,f)..'.'end
return
end
end
end
N.remedies=d5
c.reg('care',{reset=function()N.last,N.any,N.guest,N.cup,N.walk={},nil,nil,nil,nil end,day_step=cM,extra=function()return{l=N.last,a=N.any,g=N.guest}end,setExtra=function(s)N.last,N.any,N.guest=s.l or{},s.a,s.g end,screens={care=ay,nerves=fS}})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,a5,x,am,S,aU,ab=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local function q(k)return x.dice(k)end
local U={}a.Purse=U
local p
local function aP()return{g={},t=0}end
p=aP()U.short=a.money
local cA={care={{{'ı'},0.42,2.2},{{'–ú=¡DÊFO·Ê'},0.30,0.9},{{'–õSDBA'},0.16},{{'–†sÈF&OF='},0.12}},
edu={{{'–£'},0.62,1.3},{{'˜eFpS'},0.12,0.6},{{'˛OF&OFsÈ'},0.26}},safe={{{'¿˘'},0.48,1.1},{{'¿'},0.26,1},{{'–úÕF—ÑpFN˘'},0.26}},
clean={{{'˜yhF@L'},0.28,1.1},{{'˝pOÁFpˇÁ'},0.34,0.65},{{'–¢«ÓF+ŸF«UÁ'},0.38}},road={{{'˝eÕCN'},0.46,0.9},{{'–©@Ff—ÑJFQÁ'},0.54}},
social={{{'¿YˆMKw'},0.72,0.25},{{'˜RÁFœTQR'},0.16,0.8},{{'–ïBAYIhˆj'},0.12}},}U.STAFF=cA
local function bE(W)for L,bX in ipairs(aU.LINES)do if bX[1]==W then return bX end end end
function U.staff(d,W,f)local j,a0=cA[W][f],aU.cost(d,bE(W))local ah=a0*j[2]if not j[3]then return nil,nil,A(ah)end
local ck=t(1,A(am.flow(d).wage*j[3]))return ah>0 and t(1,A(ah/ck))or 0,ck,A(ah)end
function U.doctors(d)
local C=o.Cities()[d]if(C.d and C.d.doctors or 0)<=0 then return 0 end
return(U.staff(d,'care',1))end
U.sum=0
local function c6(...)return(c.F[7039]or c.cold(7039,function()return b,U,a,K,Q,t,I end))(...)end
function U.noise(gp,k)return K(6+A(120*(k/t(1,gp))^0.7),7,100)end
function U.steal(...)return(c.F[7040]or c.cold(7040,function()return c,b,aU,U,am,a,Q,t,I end))(...)end
function U.term(d,gl)return a.Code.term(d,gl)end
function U.owed()return p.back and p.back[2]or 0 end
function U.clear()p.back=nil end
function U.owe(d,k)if k>0 then p.back={d,k}end end
function U.seize()local M,i=p.back,a.person
if not M then return 0 end
p.back=nil
local k=I(t(0,i.cash),M[2])if k<1 then return 0 end
i.cash=i.cash-k
if o.Cities()[M[1]]then local L,gn=am.ensureCityGov(M[1]);am.treasury[M[1]]=gn+k end
a.log(b('˜'),b('–£N@dCÍƒÚÂÎƒ]')..a.dollars(k)..'.')return k
end
local cC={{{'¯d*K’FÏ*fK'},66,{'¿fKMo[RUË jG–£ih¡[&NDT.'}},
{{'–õXË√NÒDU'},84,{'¯¡dFÿœM∆ˆ DIŒFtAf.'}},{{'˙—Ñ˘JÕPT'},78,{'–ëyQÿA p∆HG–ïÚf ˇ¡WAÂ¡WCK…ˆ.'}},
}U.WAY=cC
function U.fare(f,d)if f==1 then return(am.flow(d).wage)*6 elseif f==2 then return t(50,Q(a.person.cash/6))end
return 0
end
function U.chance(f)return K(A((a.Odds.sneak(cC[f][2]))-aU.susp*(f==3 and 0.75 or f==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7041]or c.cold(7041,function()return o end))(...)end
local function fN(dc)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(dc);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()a5.onArrive(dc);if a.Store.swapActiveTown then a.Store.swapActiveTown(dc)end
end
function U.flee(...)return(c.F[7042]or c.cold(7042,function()return c,b,ab,aU,U,am,p,a,o,q,Q,I,fN,v end))(...)end
x.later('p_hunt',121,function()return b,ab,U,p,x,a,q,Q,t,I,v end)local ey={0.8,1,1.3,1.7,2,2.5}local function gs(d,k)return 7*math.log(1+k/(2*am.flow(d).wage))/(ey[o.Cities()[d].class or 1]or 1)end
local bM={{50,{'WB·“'}},{500,{'K¡Õ*NﬁO'}},{5000,{'“˘B…ŒEO'}}}
function U.given(d)return p.g[d]or 0 end
function U.rank(d,k)local J
for L,l in ipairs(bM)do if(k or U.given(d))>=l[1]*am.flow(d).wage then J=l end end
return J
end
function U.note(...)return(c.F[7043]or c.cold(7043,function()return b,U,am,p,D,a,o,t,I,A,gs end))(...)end
local dj={{'town',{'˛'},{'–ìe MjFotKNTG–≠tÿEej.'}},
{'care',{'–ë˘'},{'–õSD…FNF√ÁG–ú=˘oÂeCDÒ FKËQM@Œ.'}},{'edu',{'–®'},{'˛OFFTRG–®YiM&ÊFKËQM@Œ.'}},
{'clean',{'¿'},{'˝LFpOÁFDPXG–ìe DÒ ˇFKËQM@Œ.'}},{'poor',{'–ë'},{'˜+[À[AYIoG–ë◊XM≈FÿKMÙ'}},
}U.GIFT=dj
function U.weeks(d,W,k)local bX=bE(W);if not bX then return 0 end
local e=t(1,am.base(d)*0.92*bX[3]*0.1)return I(104,Q(k/e))end
function U.give(...)return(c.F[7044]or c.cold(7044,function()return c,aj,b,aU,U,am,D,S,a,o,Q,t,I,A end))(...)end
function U.go(fL,m)U.mode,U.arg,U.sum,U.way,U.to,U.from=fL,m,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function d_()local M=U.back or{'politics'};a.screen=M[1];a.filter=M[2]end
local function aX(bU)return function()local ae,ag=bU();if not ae then a.err=ag or b('˜ .')end end end
local function aJ(z,m,M,e)a.text(16,z,m,292,18);if M then a.bold(312,z,M,152,19,true)end;if e then a.text(16,z+24,e,448,16)end end
local function cl(k)local r=string.format('%.1f',k):gsub('%.0$','');return b((r:gsub('%.',',')),r)..'%'end
local bg={}function bg.flow(...)return(c.F[7045]or c.cold(7045,function()return b,aU,U,am,D,S,a,o,t,cl,aJ end))(...)end
function bg.line(...)return(c.F[7046]or c.cold(7046,function()return b,aU,U,am,cA,D,a,o,bE end))(...)end
function bg.steal(...)return(c.F[7047]or c.cold(7047,function()return b,aU,U,am,a,t,c6,aX end))(...)end
function bg.gift(...)return(c.F[7048]or c.cold(7048,function()return dj,b,U,D,a,bE,t,c6,aX end))(...)end
function bg.great(...)return(c.F[7049]or c.cold(7049,function()return b,U,a,d_,t,c6 end))(...)end
function bg.flee(...)return(c.F[7050]or c.cold(7050,function()return b,aU,U,D,a,o,cC,K,aX end))(...)end
local function ay(...)return(c.F[7051]or c.cold(7051,function()return U,am,S,a,o,bg,d_ end))(...)end
local function aE(i)if p.back and not p.hunt and not ab.legalCase and not a.jailed()then p.back=nil end
local w=p.hunt
if w and not a.noEvents and not a.jailed()and v()>=w[3]and o.S(a.hero)and o.Cities()[o.S(a.hero)].country~=w[1]then
if x.push('p_hunt',{c=o.S(a.hero),m=a.dollars(w[2]),s=w[2]})then w[3]=v()+45 end
end
end
c.reg('purse',{reset=function()p=aP();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=aE,extra=function()return p end,setExtra=function(s)p=aP();for f,G in pairs(s)do p[f]=G end;local aa={};for f,G in pairs(p.g or{})do aa[tonumber(f)or f]=G end;p.g=aa end,
screens={purse=ay},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,ab,T,x,aw,am=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local N={};a.Code=N
local Z,b6=365,99999
N.YEAR,N.EVER=Z,b6
function N.law(...)return(c.F[7052]or c.cold(7052,function()return a end))(...)end
local function gv(k,m,M,e)local ag,f=k%10,k%100;return k..' '..(ag==1 and f~=11 and m or ag>=2 and ag<=4 and(f<12 or f>14)and M or e)end
function N.span(H)if H>=90000 then return b('')end
if H<60 then return H..b(' .')end
local z=Q(H/Z);local ag=Q((H-z*Z)/30.5)local r=z>0 and(a.ru and gv(z,'–≥–æ–¥','–≥–æ–¥–∞','–ª–µ—Ç')or z..(z==1 and' year'or' years'))or''if ag>0 and z<10 then r=r..(r~=''and' 'or'')..(a.ru and ag..' –º–µ—Å.'or ag..(ag==1 and' month'or' months'))end
return r
end
local ak={{{'–£'},15*Z,1},{{'–¢√C∆O'},15*Z,1},{{'ıpÏ¡ÕWJ¡'},6*Z},{{'¯¡'},2*Z},{{'¿ËJ¡·'},300},{{'–ì¡'},500},{{'¿ '},120},{{'–†*A÷QRDœ'},4*Z},
{{'ıQRDœ'},300},{{'–£HiA÷QRDœ'},240},{{'˛NBEZZ'},270},{{'¯RŒJÕ*”R'},300},{{'¿'},60},{{'˝ '},150},{{'ı'},2*Z},
{{'˝’LDœ'},2*Z,2},{{'¿Hœ N@'},60},{{'–•NOCN@'},90},{{'–ØË‘d'},200},{{'˝d ÓŒEKROS'},Z},
}local function az(r)for L,f in ipairs(ak)do if D(f[1])==r then return f end end end
function N.theft(d,k)local C=o.Cities()[d]local ck=t(500,(a.Civic.meanWeeklyWage(C)or 40)*52)return A(1.2*Z*(t(0,k)/ck)^0.5)end
function N.term(d,k)return K(N.theft(d,k),45,30*Z)end
function N.grand(d,k)return k>=am.base(d)*2 end
function N.threat(d,k)local al=N.law(o.Cities()[d].country)if N.grand(d,k)and al.harsh==3 and al.death then return b('Ld*ÎO')end
local H=N.term(d,k)*al.k*1.25
if al.life and H>al.top*Z then return b('K@dEHS')end
H=I(A(H),al.top*Z)if not a.ru then return N.span(H)end
local z=Q(H/Z+0.5)return z>=1 and z..(z%10==1 and z%100~=11 and' –≥–æ–¥–∞ —Ç—é—Ä—å–º—ã'or' –ª–µ—Ç —Ç—é—Ä—å–º—ã')or Q(H/30)..' –º–µ—Å. —Ç—é—Ä—å–º—ã'end
function ab.openCase(...)return(c.F[7053]or c.cold(7053,function()return ab,T,a,o,Q,az,t,I,v,A end))(...)end
function N.capital(O,al)al=al or N.law(O.country)return al.death and((O.kills or 0)>=2 or al.harsh>=2 and(O.kills or 0)>=1 or O.war==1 or al.harsh==3 and O.grand==1)or false
end
function N.range(O)local al=N.law(O.country)local H=O.prisonDays*al.k*N.soft(O)local m,M=A(H*0.75),A(H*1.25)local fW=M>al.top*Z or(O.kills or 0)>=1
return I(m,al.top*Z),I(M,al.top*Z),N.capital(O,al)and'death'or fW and al.life and(M>al.top*Z or(O.kills or 0)>=2 or al.harsh>=2)and'life'or nil
end
function N.soft(O)local f=1
if O.hasLawyer then f=f*(O.star and 0.6 or 0.78)end
if O.speech then f=f*(O.speech>=26 and 0.6 or O.speech>=16 and 0.75 or O.speech>0 and 0.88 or 1.1)end
if O.plea=='guilty'then f=f*0.7 elseif O.plea=='back'then f=f*0.55 end
return f
end
function N.fee(O,b3)return A((35+I(O.prisonDays,25*Z)*0.25)/5)*5*(b3 and 4 or 1)end
local c1=ab.mercy
function ab.mercy(O)local k,aH=c1(O)local aa=O.prisonDays>10*Z and 0.45 or O.prisonDays>2*Z and 0.65 or O.prisonDays>200 and 0.85 or 1
if O.plea then aa=0 end
return A((k+(O.star and 10 or 0))*aa),aH
end
local function aD(ad,r)a.log(b('˜'),r);if ad then ad.stopReason=r end;a.err=r end
local function dU(...)return(c.F[7054]or c.cold(7054,function()return N,ab,T,x,a,q,az,v end))(...)end
N.jail=dU
local function fH(O,al)local k=O.kills or 0;return k>=2 and 50 or k==1 and(al.harsh==3 and 35 or al.harsh==2 and 14)or 0 end
function N.verdict(...)return(c.F[7055]or c.cold(7055,function()return N,b6,b,ab,aw,T,a,Z,q,dU,fH,t,I,v,A,aD end))(...)end
function ab.hearing(i,ad)local O=ab.legalCase
if not O or ab.prisonDays>0 then return end
if o.C(a.hero)~=O.country then
if not O.absent and v()>=O.dueDay+30 then
O.absent=v();O.prisonDays=A(O.prisonDays*1.15)+7;O.fine=Q(O.fine*1.5)if ad then ad.stopReason=b('˜uH¡ ’Pf:PL¡yFAhUp rKMDHÙ')end
elseif O.absent and not O.kills and v()>(tonumber(O.absent)or O.dueDay)+N.limit(O)then
ab.legalCase=nil
aD(ad,b('˜HzdDAD¡]ZBf „C≈ˇG˜=UQRIﬁChJ &ÊÀ.'))
end
return
end
if v()<O.dueDay then return end
if O.prisonDays>60 and not O.asked and not a.noEvents then
O.asked=1
if x.push('law_day',{c=O.cid,m=O.charge})then return end
end
N.verdict(i,ad)end
function N.limit(O)return K(O.prisonDays,3*Z,15*Z)end
x.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,ab,aw,x,a,I end)local function bB(k,r)T.kind,T.kill=nil,nil
T.total=T.served+k;ab.prisonDays=t(1,k)a.log(b('˜'),r);a.err=r
end
function N.appeal(...)return(c.F[7056]or c.cold(7056,function()return c,N,b,ab,aw,T,a,Z,bB,q,t,v,A end))(...)end
function N.appealFee(b3)return A((60+I(T.total,25*Z)*0.15)/5)*5*(b3 and 4 or 1)end
function N.appealOdds(b3)return K(14+ab.countryLaw(T.co).courtIndep*3+(b3 and 22 or 0)+aw.s(4)*2,5,80)end
function N.begOdds()local i,z=a.person,T.served/Z
return K(A(6+z*3+aw.fame(o.S(a.hero))/8+(T.guard-50)/5+(i.vet and 8 or 0)-(T.kills or 0)*8+((i.mood or 50)>60 and 2 or 0)),2,70)
end
function N.beg(...)return(c.F[7057]or c.cold(7057,function()return c,N,b,ab,aw,T,a,Z,bB,Q,t,v end))(...)end
function N.board()if T.kind=='death'then return b6 end
if T.kind=='life'then return N.law(T.co).board*Z end
return A(T.total*(T.total>8*Z and 0.66 or 0.5))end
function N.day(...)return(c.F[7058]or c.cold(7058,function()return b6,b,ab,T,x,a,Z,bB,q,t,v,A,aD end))(...)end
function N.left()if T.kill then return b('ÎIL’z]')..t(0,T.kill-v())end
if T.kind=='life'then return b('K@ÿ›&@E')..N.span(T.served)end
return b('‡JŸI')..N.span(ab.prisonDays)..b('  ')..N.span(t(T.total,ab.prisonDays+T.served))
end
local function ap()a.screen=a.jailed()and'prison'or'law'end
local function fZ(...)return(c.F[7059]or c.cold(7059,function()return N,b,T,a,ap,v end))(...)end
local function fd(...)return(c.F[7060]or c.cold(7060,function()return N,b,D,a,o,Z,ap,t,I,A end))(...)end
function N.card(...)return(c.F[7061]or c.cold(7061,function()return c,N,b,ab,aw,a,v end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(s)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=s.k,s.n,s.c,s.o,s.d,s.x,s.a,s.b,s.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=fZ,law_code=fd},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,as=a.L,a.roll
local o,aj,af,x,bu,bI,aL,aN,aA=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local function aS(d)return o.title(o.Cities()[d])end
local function bG(i,a8,gf)i.mood=K((i.mood or 60)+a8,0,100);i.stress=K((i.stress or 0)+gf,0,100)end
local function bD(d,k)if a.Politics then a.Politics.addFame(d,k)end end
local an
local function cI()return{hits={},plan=nil,met={}}end
an=cI()local X={}a.Doom=X
function X.hits()return an.hits end
local function bm(dR,ae,J)local bn,l={[dR]=0},{dR};local f=1
while l[f]do local n=l[f];f=f+1
if ae(n)then return n end
if bn[n]<(J or 1)then for H=1,6 do local P=o.near(n,H);if P and not bn[P]then bn[P]=bn[n]+1;l[#l+1]=P end end end
end
end
local ak={tsunami={{'–¶'},{'˜+JBpCFAVAKÛwNIÊG¿&Z ÿÍƒŸI÷CÊG¯ŒEeB{c} „CV.'},150,0.55,45,function(w)return bm(w,function(n)return o.W(n)==0 end)end},
quake={{'–ó'},{'˜e^ÀG˜+JBq@RBKﬁFKZ jYJÔ eC{c} ‡JfID⁄ISﬁ[V[D@.'},130,0.62,40,function(w)return bm(w,function(n)return o.T(n)==3 end,2)end},
volcano={{'–ò'},{'–ìNFo&pˆPX~A—çÀF”ƒfG¯ eZ {c} V*@IdFAWB¡ML^Œ.'},170,0.5,35,function(w)return bm(w,function(n)return o.T(n)==3 end)end},
storm={{'–£'},{'ıVL^ ÊA eB{c}‹~ P^Ÿ=s‘FKAEKÀ.'},60,0.85,25,function()return true end},blaze={{'ıRÁ*K'},{'‰pRŸIo◊CG˛ « eB{c} DJEœC@FB«i*DMSÌy.'},100,0.75,30,function(L,C)return C.class>=2 end},
dam={{'¿HÊu&Õ'},{'¿&o÷CeB{c}WC÷LJByÕÔXBhBdˆ‹qJB‡FiAL÷C—ç·.'},110,0.7,35,function(w)return bm(w,function(n)return o.W(n)and o.W(n)~=0 or o.T(n)==2 end)end},
stone={{'–ú'},{'ı‘@I+ eZ {c} DJEBY˘G˙ÿJEoÊdƒˆuˇG¿H—ÑypB=MEŒEN.'},80,0.8,20,function(w)return as(w,771,4)==1 end},
}local eH={'tsunami','quake','volcano','storm','blaze','dam','stone'}X.KIND=ak
local function d9(i,k)if i.energy<k+4 then a.err=b('¯ .');return false end;i.energy=i.energy-k;return true end
local eL={{{'ıfÁ»ˆ* qJU (30^~)'},function(i,_)
if not d9(i,30)then return false end
local k=1+q(4);bD(_.cid,14);bG(i,12,8);af.gainCraft(i,12,3)if aA then aA.add(b('–ë=BÂeC')..aS(_.cid)..b('G–ò-K qJUPP·ˇ~Aˆ]')..k..'.')end
a.err=b('ıP·ˇ~Aˆ]')..k..b('G˙^”~F+ÊMÚDY.')end},{{'˜f»œ¡zwH'},function(i)an.keep=v();bG(i,-6,4);a.err=b('ıPyÚsXÒF&BA-tjU.')end},
{{'–£A eB @˘j'},function(i)i.satiety=t(10,(i.satiety or 50)-15);bG(i,-8,6);a.err=b('˝eBKoRŒÔLTCoSFÀB.')end},
}for f,H in pairs(ak)do bI.KINDS[f]={weeks=4,care=-1,econ=-4,t=H[1],x=H[2],e={'–ìeP «+WBdEy˘]KUoO*qÊ·Fƒi«ÁFB˘@iAˆAÙ'},o=eL}end
function X.strike(az,d)local H,C,i=ak[az],o.Cities()[d],a.person
if not H or not C or C.ghost then return false end
local dQ=o.S(a.hero)==d and not(a.jailed and a.jailed())for n=#bu.mods,1,-1 do local ag=bu.mods[n];if ag.cid==d and ag.ruin then table.remove(bu.mods,n)end end
an.hits[d]={k=az,d=v(),y=a.year,n=C.live or C.pop}bu.mods[#bu.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=H[3],total=H[3],ruin=1}C.basePop=C.basePop or C.pop;C.live=t(40,Q((C.live or C.pop)*H[4]));C.pop=C.live;C.children,C.seniors=nil,nil
local bF=aL.ownedHome[d];local ci
if bF then bF.cond=t(1,(bF.cond or 5)-3-q(4));bF.tenant=false;ci=b('ızZ‘¡.')end
for L,F in ipairs(a.Biz.firms)do if F.cid==d then F.cond=t(1,F.cond-4);F.stock=Q(F.stock/3);F.idle=2;ci=b('ıCREKDNJ.')end end
for L,e in ipairs(a.Know.contacts)do if e.cid==d then e.trust=K((e.trust or 20)+(dQ and 8 or 0),0,100)end end
bI.spawn(az,d)a.layerKey=nil
if ci then a.log(b('¿'),aS(d)..': '..ci)end
if dQ then
if aL.lease and aL.lease.cid==d and q(2)==1 then aL.lease=nil;aL.syncHousing()end
local ga=a.Goods and a.Goods.has('safe')and 8 or 0
if q(100)<=H[5]-ga then i.health=t(4,i.health-14-q(16));a.Body.hurt(i,({'ribs','arm','leg','head'})[q(4)],D(H[1])..'.')end
if i.alive and q(100)<=2 then a.Body.die('luck',D(H[1])..b('G–ìe DH~A∆AV.'));return true end
if aA then aA.add(D(H[1])..': '..aS(d)..b('ÔiÓÚj.'),true)end
end
return true
end
function X.text(d)local w=an.hits[d]if not w or aA.ruinLevel(d)<=0 then return nil end
return D(ak[w.k][1])..', '..w.y,x.say(ak[w.k][2],{c=d})..b(' ˝E=iyI~A')..a.num(w.n)..b(' .')
end
local fU=aA.ruinText
function aA.ruinText(d)local m,M=X.text(d);if m then return m,M end;return fU(d)end
x.later('dm_omen:thing dm_come',123,function()return b,an,x,bu,a,o,q,bD,t,I,v,d9,bG end)local fT=aL.onHexEnter
function aL.onHexEnter(w)fT(w)
local e=o.S(w);local l=e and an.hits[e]if l and aA.ruinLevel(e)>25 and an.met[e]~=l.d and l.d<v()then an.met[e]=l.d;if x.push('dm_come',{c=e})then an.door=true end end
end
function X.door()if an.door then an.door=nil;return x.q[1]~=nil end end
local function fg(i)
local j=an.plan
if j then
if v()<j.d then return end
an.plan=nil
if j.c==o.S(a.hero)and an.warn then an.warn=nil;bD(j.c,15)end
local e8=i.cash
X.strike(j.k,j.c)if i.alive and j.c==o.S(a.hero)and not(an.keep and v()-an.keep<15)then local k=I(Q(e8*0.2),150);if k>0 then i.cash=i.cash-k;a.log(b('¿'),b('¿X qJZ ‡JŸI')..a.dollars(k))end end
return
end
if v()<60 or q(64)>1 or bI.pending then return end
local at=o.Cities()local d=q(7)==1 and o.S(a.hero)or q(#at)local C=at[d]if C.ghost or aA.ruinLevel(d)>0 then return end
local ae={}for L,f in ipairs(eH)do if ak[f][6](C.cells[1],C)then ae[#ae+1]=f end end
if#ae==0 then return end
an.plan={k=ae[q(#ae)],c=d,d=v()+7+q(7)}if d==o.S(a.hero)and q(3)>1 then x.push('dm_omen',{c=d})end
end
local E={list={},next=90}local h={}a.Great=h
local aM={rail={{'–ñR’+[e'},90,{'K’BEjEeﬁ'},1840},
road={{'–ë„[e'},70,{'Ÿ]»ÓDCA'},1900},dam={{'¿&o —çHDÒ˘'},110,{'N&BA PŒEN'},1890},
light={{'–ú'},40,{'’fÕ*LŒ‹pU'},0},mast={{'–†'},60,{'◊BNdT[J'},1922},air={{'–ê—ç'},100,{'jY¡P „*'},1925},
stat={{'–ú'},35,{'p‡IAh’C —Ñ&Nj'},0},park={{'‰K=O'},45,{'DP‹+'},1880},star={{'˙'},55,{'¡ÕFYiAÕCd'},0},
}local cx={'rail','road','dam','light','mast','air','stat','park','star'}h.WORK=aM
local ev={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function h.mast()for L,B in ipairs(E.list)do if B.k=='mast'and B.e then return true end end end
local function cc(d,f)for L,B in ipairs(E.list)do if B.c==d and(not f or B.k==f)then return B end end end
h.of=cc
local function da(d,f)local w=o.cityHex(d)if f=='rail'or f=='road'then return w end
local ea={};for L,B in ipairs(E.list)do ea[B.h]=true end
local function a7(n)if o.S(n)or o.W(n)~=nil or ea[n]then return false end;for H=1,6 do local P=o.near(n,H);if P and o.road(n,P)then return false end end;return true end
local ee={light=function(n)return bm(n,function(P)return o.W(P)==0 end)end,star=function(n)return o.T(n)>=2 end,dam=function(n)return o.T(n)>=2 or bm(n,function(P)return o.W(P)end)end,park=function(n)return o.B(n)==1 or o.T(n)==3 end,air=function(n)return o.T(n)==1 end}
return bm(w,function(n)return a7(n)and(not ee[f]or ee[f](n))end,2)end
local function cj(d,f)return o.roadPath(o.cityHex(d),f=='rail'and function(n)local e=o.S(n);return e and e~=d and o.Cities()[e].station end or function(n)local e=o.S(n);return e and e~=d and o.Cities()[e].class>=I(3,o.Cities()[d].class+1)end)end
function h.fits(d,f)local C,B=o.Cities()[d],aM[f]if C.ghost or a.year<B[4]or cc(d,f)then return false end
if f=='rail'then return not C.station and cj(d,f)~=nil end
if f=='air'then return not C.air and C.class>=2 and da(d,f)~=nil end
if f=='road'then return cj(d,f)~=nil end
return da(d,f)~=nil
end
local function aQ(B)return aM[B.k][2]end
function h.start(d,f,fK)local B={k=f,c=d,h=da(d,f),p=0,y=a.year,me=0,st=0,my=fK or nil}E.list[#E.list+1]=B;a.layerKey=nil
a.log(b('ıRS[DHS'),D(aM[f][1])..': '..aS(d)..b('G–†&WJr.'))
bI.news=D(aM[f][1])..': '..aS(d)return B
end
local function dC(B)local C=o.Cities()[B.c]if B.k=='rail'then local l=cj(B.c,'rail');if B.r then l=B.r elseif l then B.r=l end;if l then o.layRail(l)end
elseif B.k=='air'then C.air,C.futureAir=true,nil
elseif B.k=='road'and not B.r then B.r=cj(B.c,'road');if B.r then o.paveRoad(B.r,4)end end
end
function h.name(B)return D(aM[B.k][1])..(B.nm and' ¬´'..B.nm..'¬ª'or'')end
local function aC(...)return(c.F[7062]or c.cold(7062,function()return aj,bI,b,h,aA,x,D,a,o,aM,dC,bD,aS,bG end))(...)end
local function au(B,k)B.p=B.p+k;if B.p>=aQ(B)and not B.e then aC(B)end end
function h.give(B,k)local i=a.person
if i.cash<k then a.err=b('¯CQ @Œ.');return false end
return c.tx(function()i.cash=i.cash-k;B.me=B.me+Q(k/40);a.Purse.note(B.c,k);a.err=b('˝@AÚÂVÈÔf qrÛÂOzTR.');au(B,k/h.point(B.c));return true end)
end
function h.point(d)return a.Politics.big(d,100)end
function h.total(d,f)return aM[f][2]*h.point(d)end
function h.work(...)return(c.F[7063]or c.cold(7063,function()return c,af,b,x,D,a,o,aM,aN,q,v,au,aS end))(...)end
h.COST=600
function h.propose(...)return(c.F[7064]or c.cold(7064,function()return c,E,b,h,a,bD,au end))(...)end
local function cK()for L,B in ipairs(E.list)do if B.c==o.S(a.hero)and not B.e then return B end end end
local function gw(k)return function()local B=cK();if B then au(B,k)end end end
x.later('gw_open gw_find gw_risk gw_song',124,function()return b,x,a,o,q,bD,t,bG,gw end)local dw={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dx={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local dh={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local e1={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function h.sign(f,s,z,bp)for L,l in ipairs(dw[f]or dh)do bp(s,z,l)end
for L,l in ipairs(dx[f]or dx.crane)do a.ink(s+l[1],z+l[2],l[3],l[4])end
end
function h.busy(n)for L,B in ipairs(E.list)do if B.h==n then return true end end end
local function fY(s,z,l)for f=1,#l-3,2 do a.line(s+l[f],z+l[f+1],s+l[f+2],z+l[f+3])end end
function h.mark(n,s,z,bp)for L,B in ipairs(E.list)do if B.h==n then
local r=not B.e and dh or dw[B.k]if r then
local dL,dM=0,0
if B.k=='rail'or B.k=='road'then dL,dM=-30,12 else a.cut(s-24,z-20,48,38)end
h.sign(not B.e and'crane'or B.k,s+dL,z+dM,bp)end
end end
local e=o.S(n)if e and aA.ruinLevel(e)>10 then
for L,l in ipairs(e1)do bp(s,z,l)end
a.cut(s+4,z-14,13,15);bp(s,z,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bp(s,z,{6,2,15,-9});bp(s,z,{8,-8,14,2})end
end
function h.note(n)for L,B in ipairs(E.list)do if B.h==n and not o.S(n)then return h.name(B)..', '..aS(B.c)..'. '..(B.e and b('˙ÊtÂ')..B.e..b('. ˝¡: ')..D(aM[B.k][3])or b('˜HSF&UEo')..I(99,Q(B.p/aQ(B)*100))..'%')..'.'end end
end
local function aE(i)if not a.noEvents and i.alive then fg(i)end
for L,B in ipairs(E.list)do if not B.e then au(B,(0.5+o.Cities()[B.c].class*0.22)*(aA.ruinLevel(B.c)>30 and 0.3 or 1))end end
if a.noEvents or v()<E.next then return end
E.next=v()+420+q(420)
local c5=0;for L,B in ipairs(E.list)do if not B.e then c5=c5+1 end end
if c5>=3 or#E.list>=24 then return end
for L=1,12 do
local d=q(5)<=2 and o.S(a.hero)or q(#o.Cities());local f=cx[q(#cx)]if h.fits(d,f)and not(cc(d)and not cc(d).e)then h.start(d,f);return end
end
end
local function fb(C)for L,B in ipairs(E.list)do if B.c==C.id then
local aa=B.e and ev[B.k]or{econ=7}C.econMod=(C.econMod or 0)+aa.econ
for L,s in ipairs({'clean','care','safe'})do if aa[s]and C.d[s]then C.d[s]=K(C.d[s]+aa[s],1,10)end end
end end
end
local function ay(...)return(c.F[7065]or c.cold(7065,function()return E,b,h,cx,D,a,o,aM,Q,I,aQ,v,fY,aS end))(...)end
c.reg('great',{reset=function()an=cI();E={list={},next=90};h.sel,h.c=nil,nil end,week_end=aE,city_mod=fb,extra=function()return{q=an,g=E}end,setExtra=function(s)an=cI();for f,G in pairs(s.q or{})do an[f]=G end
E=s.g or{list={},next=v()+90};E.list=E.list or{};h.sel,h.c=nil,nil
if#o.Cities()>0 then for L,B in ipairs(E.list)do if B.e then dC(B)end end end
end,deal_cards=function(ax)ax[#ax+1]={b('ıRÁCDHADNÕ'),function()h.sel=nil;a.open('great',1)end}end,screens={great=ay},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,af,x=a.World,a.Hero,a.Scene
local q=x.dice
local function D(G)return b(G[1],G[2])end
local cs={{'–£ ŸdBAL˘BAY[H.'},
{'–ú¡WCKTÃ:PzO HO˘WX~A—ä=wÕ.'},{'–ë+^ €AO[&OAXFBOËV.'},
{'˝@Ioı@LC“C¡ X.'},{'–úYOPWy„EN pCKÍdDA˜Y˘.'},{'–≠—ÑRB[VZPFs ]R’ENVÃ.'},
{'˜L˘CVA+XTÃP YUÙ'},{'ıZQi‡ˆMK¡MÀS.'},{'–£ N—ÑBD„ECÕ‘œUF„E RUS:^s.'},
{'ıei+ˆM“˘Bˆ*AKMwiXj.'},{'–úpÁC÷ÊPE≈LQ[B◊FwWCI« M«.'},
{'˝LWB–ósC„Fs ¡PW*–ìJÙ'},{'˜j[eSPoÂDhA~fI@Cf]‰F1896 X.'},
{'˙—ÑpÁ*OÍT DCLA˘U.'},{'˛QB~B“C‘¡WB–õƒFs ‘DHCNi–•.'},
{'˜AK~rIKCqJ]1826 XuHÂ1823-.'},{'˛ÈLƒˆ ÒÀ wRAoKËNFs &ÊJÀ.'},
{'¿L÷^V—Ñp‘D~AÂ–õÈ≈Â1868 XG˙ Ó U‹pJÃ.'},{'˙QAJ˘Â√JiKA≈&“ﬂMRUyÁ.'},
{'–®RI ÊAYEMNP^À.'},{'˙ÿw◊E=O NHPyM&A€.'},{'–ìpPXBKH*jLq ÓDCYXdG¿sFKME‘.'},
{'–ú==-Òi=ME@˘»fUPz@.'},{'–ëA”ˆM= ◊S.'},{'–ßRUÌI÷CHFsPH.'},
{'–®QÕuPÿ„Fs QZUPP*ıR@d.'},{'ı –êDJA[X+PRBœ@ƒˆ L˘ˆuHÂDNU —çG–≠ D“.'},
{'¿qS[WJBO[ˇ¡PEs[KDHÁ.'},{'˛A”XME≈CVAO.'},{'–£ TAÃAUFCoÙ'},
{'–óY&E∆IÂp√PXFÿw»ŒEeFs ÿDT.'},{'–ë ÿ◊»KKjFÿpPŒE@˘»N.'},
{'˛TiKˆFAyAEs@s @ˆÃFSÌX.'},{'–¢XËL… AÁ⁄FA&Ê*√Ÿ.'},{'ı –ê·C∆IX NdE˘V:PPXCdERq.'},
{'–õO˘  qL»OC„CR—Ñ+.'},{'¿-Ò“A˚qQ¸‹˚„¸^U-HD@OÁ]Mh.'},{'˜Q ŒCX:P HdPÒ≈È i◊J.'},
{'–úNA∆Io QLSFHC–ê·.'},{'–£ L¡iL∆ ÿqIﬁCH.'},{'–†UC—ÑjEH⁄Ã^L.'},
{'¿L÷P CHÒWrJB@ˇoÂ–ØKOAÃ  +q.'},{'–õoJV[M–ósÚKAoVCÒVBÂX.'},
{'‰ MœK+O^~Fs SS.'},}local Z={{1826,'–í–æ –§—Ä–∞–Ω—Ü–∏–∏ —Å–¥–µ–ª–∞–ª–∏ –ø–µ—Ä–≤—ã–π —Å–Ω–∏–º–æ–∫ —Å–≤–µ—Ç–æ–º. –í—ã–¥–µ—Ä–∂–∫–∞ –Ω–µ—Å–∫–æ–ª—å–∫–æ —á–∞—Å–æ–≤.','In France the first photograph was made. The exposure took hours.'},
{1844,'–ú–æ—Ä–∑–µ –ø–µ—Ä–µ–¥–∞–ª –ø–æ –ø—Ä–æ–≤–æ–¥—É –ø–µ—Ä–≤—É—é —Ç–µ–ª–µ–≥—Ä–∞–º–º—É –º–µ–∂–¥—É –≥–æ—Ä–æ–¥–∞–º–∏.','Morse sent the first telegram between two cities.'},{1846,'–í—Ä–∞—á–∏ –≤–ø–µ—Ä–≤—ã–µ —É—Å—ã–ø–∏–ª–∏ –±–æ–ª—å–Ω–æ–≥–æ —ç—Ñ–∏—Ä–æ–º –ø–µ—Ä–µ–¥ –æ–ø–µ—Ä–∞—Ü–∏–µ–π.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'–í –õ–æ–Ω–¥–æ–Ω–µ –æ—Ç–∫—Ä—ã–ª–∏ –∂–µ–ª–µ–∑–Ω—É—é –¥–æ—Ä–æ–≥—É –ø–æ–¥ –∑–µ–º–ª—ë–π.','London opened a railway under the ground.'},{1869,'–ú–µ–Ω–¥–µ–ª–µ–µ–≤ —Ä–∞–∑–ª–æ–∂–∏–ª —ç–ª–µ–º–µ–Ω—Ç—ã –ø–æ —Ç–∞–±–ª–∏—Ü–µ –∏ –æ—Å—Ç–∞–≤–∏–ª –ø—É—Å—Ç—ã–µ –º–µ—Å—Ç–∞. –ò—Ö –∑–∞–ø–æ–ª–Ω—è—Ç.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'–ë–µ–ª–ª –∑–∞–ø–∞—Ç–µ–Ω—Ç–æ–≤–∞–ª —Ç–µ–ª–µ—Ñ–æ–Ω.','Bell patented the telephone.'},{1879,'–≠–¥–∏—Å–æ–Ω –ø–æ–∫–∞–∑–∞–ª –ª–∞–º–ø—É, –∫–æ—Ç–æ—Ä–∞—è –≥–æ—Ä–∏—Ç –Ω–æ—á—å –Ω–∞–ø—Ä–æ–ª—ë—Ç.','Edison showed a lamp that burns all night.'},{1885,'–ü–∞—Å—Ç–µ—Ä –≤–ø–µ—Ä–≤—ã–µ –ø—Ä–∏–≤–∏–ª —á–µ–ª–æ–≤–µ–∫–∞ –æ—Ç –±–µ—à–µ–Ω—Å—Ç–≤–∞.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'–ë–µ–Ω—Ü –ø–æ–ª—É—á–∏–ª –ø–∞—Ç–µ–Ω—Ç –Ω–∞ –∫–æ–ª—è—Å–∫—É –±–µ–∑ –ª–æ—à–∞–¥–∏.','Benz patented a carriage without a horse.'},{1895,'–†–µ–Ω—Ç–≥–µ–Ω —É–≤–∏–¥–µ–ª –∫–æ—Å—Ç–∏ —Å–∫–≤–æ–∑—å –∫–æ–∂—É. –ë—Ä–∞—Ç—å—è –õ—é–º—å–µ—Ä –ø–æ–∫–∞–∑–∞–ª–∏ –∫–∏–Ω–æ.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'–í—Ä—É—á–∏–ª–∏ –ø–µ—Ä–≤—ã–µ –ù–æ–±–µ–ª–µ–≤—Å–∫–∏–µ –ø—Ä–µ–º–∏–∏.','The first Nobel Prizes were awarded.'},{1903,'–ë—Ä–∞—Ç—å—è –†–∞–π—Ç –ø—Ä–æ–ª–µ—Ç–µ–ª–∏ –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —Å–µ–∫—É–Ω–¥.','The Wright brothers flew for twelve seconds.'},{1911,'–ê–º—É–Ω–¥—Å–µ–Ω –¥–æ—à—ë–ª –¥–æ –Æ–∂–Ω–æ–≥–æ –ø–æ–ª—é—Å–∞.','Amundsen reached the South Pole.'},
{1912,'¬´–¢–∏—Ç–∞–Ω–∏–∫¬ª –Ω–µ –¥–æ—à—ë–ª –¥–æ –ù—å—é-–ô–æ—Ä–∫–∞.','The Titanic never reached New York.'},{1922,'–ò–Ω—Å—É–ª–∏–Ω —Å–ø–∞—Å –ø–µ—Ä–≤–æ–≥–æ –±–æ–ª—å–Ω–æ–≥–æ –¥–∏–∞–±–µ—Ç–æ–º.','Insulin saved the first patient with diabetes.'},{1927,'–õ–∏–Ω–¥–±–µ—Ä–≥ –ø–µ—Ä–µ–ª–µ—Ç–µ–ª –æ–∫–µ–∞–Ω –æ–¥–∏–Ω. –ö–∏–Ω–æ –∑–∞–≥–æ–≤–æ—Ä–∏–ª–æ.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'–§–ª–µ–º–∏–Ω–≥ –∑–∞–±—ã–ª –≤—ã–º—ã—Ç—å –ø–æ—Å—É–¥—É –∏ –æ—Ç–∫—Ä—ã–ª –ø–µ–Ω–∏—Ü–∏–ª–ª–∏–Ω.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'–ù–∞—à–ª–∏ –ü–ª—É—Ç–æ–Ω. –ò–º—è –ø—Ä–µ–¥–ª–æ–∂–∏–ª–∞ —à–∫–æ–ª—å–Ω–∏—Ü–∞.','Pluto was found. A schoolgirl suggested the name.'},{1937,'–û—Ç–∫—Ä—ã–ª–∏ –º–æ—Å—Ç –ó–æ–ª–æ—Ç—ã–µ –í–æ—Ä–æ—Ç–∞. –†–∞–±–æ—Ç–∞–≤—à–∏—Ö –Ω–∞ –Ω—ë–º —Å–ø–∞—Å–∞–ª–∞ —Å–µ—Ç–∫–∞.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'–í –í–µ–Ω–≥—Ä–∏–∏ –∑–∞–ø–∞—Ç–µ–Ω—Ç–æ–≤–∞–ª–∏ —à–∞—Ä–∏–∫–æ–≤—É—é —Ä—É—á–∫—É.','The ballpoint pen was patented in Hungary.'},{1947,'–ò–∑–æ–±—Ä–µ–ª–∏ —Ç—Ä–∞–Ω–∑–∏—Å—Ç–æ—Ä. –û–Ω –º–µ–Ω—å—à–µ —Å–ø–∏—á–∫–∏.','The transistor was invented. It is smaller than a match.'},{1953,'–õ—é–¥–∏ –ø–æ–¥–Ω—è–ª–∏—Å—å –Ω–∞ –≠–≤–µ—Ä–µ—Å—Ç –∏ –ø—Ä–æ—á–ª–∏, –∫–∞–∫ —Å–≤—ë—Ä–Ω—É—Ç–∞ –º–æ–ª–µ–∫—É–ª–∞ –∂–∏–∑–Ω–∏.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'–ü–µ—Ä–≤—ã–π —Å–ø—É—Ç–Ω–∏–∫ –ø–∏—â–∏—Ç –Ω–∞–¥ –≥–æ–ª–æ–≤–æ–π. –ï–≥–æ —Å–ª—ã—à–Ω–æ –ø–æ —Ä–∞–¥–∏–æ.','The first satellite beeps overhead. The radio picks it up.'},{1961,'–ì–∞–≥–∞—Ä–∏–Ω –æ–±–ª–µ—Ç–µ–ª –ó–µ–º–ª—é –∑–∞ 108 –º–∏–Ω—É—Ç.','Gagarin went round the Earth in 108 minutes.'},{1967,'–í –ö–µ–π–ø—Ç–∞—É–Ω–µ –≤–ø–µ—Ä–≤—ã–µ –ø–µ—Ä–µ—Å–∞–¥–∏–ª–∏ —Å–µ—Ä–¥—Ü–µ.','The first heart transplant was done in Cape Town.'},
{1969,'–ß–µ–ª–æ–≤–µ–∫ –Ω–∞—Å—Ç—É–ø–∏–ª –Ω–∞ –õ—É–Ω—É. –°–ª–µ–¥—ã –æ—Å—Ç–∞–Ω—É—Ç—Å—è –Ω–∞ –º–∏–ª–ª–∏–æ–Ω—ã –ª–µ—Ç.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'–ü–æ —Å–µ—Ç–∏ –æ—Ç–ø—Ä–∞–≤–∏–ª–∏ –ø–µ—Ä–≤–æ–µ —ç–ª–µ–∫—Ç—Ä–æ–Ω–Ω–æ–µ –ø–∏—Å—å–º–æ. –¢–µ–∫—Å—Ç –µ–≥–æ –∑–∞–±—ã–ª–∏.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'–°–¥–µ–ª–∞–ª–∏ –ø–µ—Ä–≤—ã–π –∑–≤–æ–Ω–æ–∫ —Å –º–æ–±–∏–ª—å–Ω–æ–≥–æ —Ç–µ–ª–µ—Ñ–æ–Ω–∞. –ü–æ–∑–≤–æ–Ω–∏–ª–∏ –∫–æ–Ω–∫—É—Ä–µ–Ω—Ç—É.','The first mobile phone call was made. It was to a rival.'},{1980,'–û—Å–ø—ã –Ω–∞ –ó–µ–º–ª–µ –±–æ–ª—å—à–µ –Ω–µ—Ç: –æ–±—ä—è–≤–∏–ª–∏ –≤—Ä–∞—á–∏ –≤—Å–µ–≥–æ –º–∏—Ä–∞.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'–ö–æ–º–µ—Ç–∞ –ì–∞–ª–ª–µ—è –≤–µ—Ä–Ω—É–ª–∞—Å—å, –∫–∞–∫ –æ–±–µ—â–∞–ª–∞.','Halley\'s comet came back as promised.'},{1989,'–°—Ç–µ–Ω–∞ –≤ –ë–µ—Ä–ª–∏–Ω–µ –ø–∞–ª–∞ –∑–∞ –æ–¥–Ω—É –Ω–æ—á—å.','The wall in Berlin fell in one night.'},{1990,'–ù–∞ –æ—Ä–±–∏—Ç—É –≤—ã–≤–µ–ª–∏ —Ç–µ–ª–µ—Å–∫–æ–ø ¬´–•–∞–±–±–ª¬ª. –û–Ω –±–ª–∏–∑–æ—Ä—É–∫, –µ–º—É —Å–¥–µ–ª–∞—é—Ç –æ—á–∫–∏.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'–û—Ç–∫—Ä—ã–ª–∏ –ø–µ—Ä–≤—ã–π —Å–∞–π—Ç. –ù–∞ –Ω—ë–º –Ω–∞–ø–∏—Å–∞–Ω–æ, —á—Ç–æ —Ç–∞–∫–æ–µ —Å–∞–π—Ç.','The first website opened. It explains what a website is.'},{1997,'–ö–æ–º–ø—å—é—Ç–µ—Ä –æ–±—ã–≥—Ä–∞–ª —á–µ–º–ø–∏–æ–Ω–∞ –º–∏—Ä–∞ –ø–æ —à–∞—Ö–º–∞—Ç–∞–º.','A computer beat the world chess champion.'},{2001,'–ù–∞—á–∞–ª–∞ —Ä–∞–±–æ—Ç—É —ç–Ω—Ü–∏–∫–ª–æ–ø–µ–¥–∏—è, –∫–æ—Ç–æ—Ä—É—é –ø–∏—à—É—Ç –≤—Å–µ.','An encyclopedia that everybody writes has started.'},
{2004,'–î–≤–∞ –º–∞—Ä—Å–æ—Ö–æ–¥–∞ —Ä–∞—Å—Å—á–∏—Ç–∞–Ω—ã –Ω–∞ –¥–µ–≤—è–Ω–æ—Å—Ç–æ –¥–Ω–µ–π. –û–¥–∏–Ω –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–µ—Ç —á–µ—Ç—ã—Ä–Ω–∞–¥—Ü–∞—Ç—å –ª–µ—Ç.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'–ù–∞—à–ª–∏ —á–∞—Å—Ç–∏—Ü—É, –∫–æ—Ç–æ—Ä—É—é –∏—Å–∫–∞–ª–∏ –ø–æ—á—Ç–∏ –ø–æ–ª–≤–µ–∫–∞.','A particle sought for almost half a century was found.'},
{2015,'–ì—Ä–∞–≤–∏—Ç–∞—Ü–∏–æ–Ω–Ω—ã–µ –≤–æ–ª–Ω—ã –≤–ø–µ—Ä–≤—ã–µ —É—Å–ª—ã—à–∞–ª–∏: –¥–≤–µ —á—ë—Ä–Ω—ã–µ –¥—ã—Ä—ã —Å—Ç–æ–ª–∫–Ω—É–ª–∏—Å—å –º–∏–ª–ª–∏–∞—Ä–¥ –ª–µ—Ç –Ω–∞–∑–∞–¥.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'–ü–æ–∫–∞–∑–∞–ª–∏ –ø–µ—Ä–≤—ã–π —Å–Ω–∏–º–æ–∫ —á—ë—Ä–Ω–æ–π –¥—ã—Ä—ã. –ü–æ—Ö–æ–∂–µ –Ω–∞ –±—É–±–ª–∏–∫.','The first picture of a black hole was shown. It looks like a bagel.'},
}local u={n=0}local h={}a.Facts=h
local function fR(...)return(c.F[7066]or c.cold(7066,function()return b,a,o,q end))(...)end
function h.take()u.n=u.n%#cs+1;return u.n%4==0 and fR()or D(cs[(u.n*17+(a.seed or 1))%#cs+1])end
function h.line()local B=Q((a.elapsed or 0)/7);if u.w~=B or not u.s then u.w,u.s=B,h.take()end;return u.s end
local p={{{'¿'},{'¯’+Z˘WBSC+ DNd]˚{n}¸ –ò^&TFKÍ~AÚ÷.'},true,
{{'–†fÎ»œ¡'},{mood=8,fame=1},{'˙ qrJWBÒVÙ'}},{{'¿ŸKﬂo$2'},{cash=-2,mood=4},{'¿ÚÂ“&ÀG˙ ÓuN.'}}},
{{'–ß '},{'–£HPPÚuh*ÈÔH‘“:WC…Ô «CqrS]˚ıLOFÈuh÷¸.'},nil,
{{'ı'},{mood=8,fame=2},{'–•ËÍƒBjPG˙ €Ch÷.'}},{{'˙'},{mood=2,stress=3},{'˙ NÊ…VÃF√BV.'}}},
{{'–¶ '},{'¿E◊d*“˘C”RA+G˙ ‡ÒU~[ d*ADFKË≈÷yÚÀ.'},nil,
{{'˛ﬂsPpˆ ›$1'},{cash=-1,mood=12},{'˙‘~ wMjWBG¿EKO.'}},{{'–òAERj'},{stress=-2},{'˜È ¡uERjP  CDeƒ.'}}},
{{'–ë'},{'ı S+CSFÂCS·:P eF∆FKrI˚yIÓEe¸.'},nil,{{'¯A—çt∆'},{mood=12,energy=-10,stress=-8},{'˜SSFWBÀFO√G–ëEe.'}},{{'˛»K ∆Z'},function(i)if q(3)==1 then i.cash=i.cash+22;return b('–ñ∆ËA$22G–ò ˇ¡ XoS·.')end;i.energy=t(0,i.energy-14);return b('–ßLA&RA …Os.')end}},
{{'˛MoK'},{'˛M¡WB…CrEA≈XTG¿DL UpT]˚˙^p«VG–ó+TF≈+E&N⁄¸.'},nil,
{{'¿ULﬂ&'},{mood=7,stress=-6},{'–ßL’W=RˆPiÓÚNFt≈&N~.'}},{{'˙NﬂRŒN ›$2'},{cash=-2,mood=3},{'˛M¡WBRŒN—ÑD.'}}},
{{'–õ'},{'¯BˇA«MNÒG–ì◊Õ*h]œ*Ôe*h]BÃ.'},nil,{{'–ë~ B$2'},function(i)if i.cash<2 then a.err=b('¯ $2.');return false end;i.cash=i.cash-2;local J=q(10);if J==1 then i.cash=i.cash+45;return b('ıPÛ@F$45G–ìAK&RA wŒOs.')elseif J<5 then i.rations=(i.rations or 0)+3;return b('–ìG˙ DJ s[w=jAAY ÊOs.')end;return b('¿DG–ìIKƒ.')end},{{'¿HDE&V'},{mood=5},{'ıe*hPJ RUF&p*ÏC÷JuL÷.'}}},
{{'¯dWDHˇ'},{'ızBfBdA€-t+DN… HIuDZzZC+”G˙‹€MCFAS*N IÍÙ'},nil,
{{'¿XAÌƒ'},{mood=10,energy=-6},{'–¢j O√Fÿ◊Bˇ¡ Jf.'}},{{'˜»Aƒ'},{energy=12,stress=-10},{'–£HPi”ƒrIÂ€JdD.'}}},
{{'–ß  '},{'–ë@ÕCfi”~Ah+˘QG–ìe ~^T»—ç€Mf‘ﬁZ.'},nil,{{'¿&NﬂŒEoÈ'},{energy=15},{'–õ*f By˘.'}},{{'¿&NﬂŒEo”À'},{mood=12,stress=-6},{'ıCÚAeJrG‰BRˆMFt≈Ó.'}}},
{{'–§—Ñ'},{'–§&N—ÑuHMKD⁄IZ^ Ï^s¡][HdE¡·.'},nil,{{'ı'},{mood=9,fame=1},{'˛€ÀuhJG¯Bwe]˚FSVÃF¿¡¸.'}},{{'˙ÎQÃ'},{stress=-1},{'ı∆Ef‘D~ADG˙PR C.'}}},
{{'˝—çIoQ'},{'˜·hPEpC¡MLOËPyÕG˝ŸËDTFX RFo◊C’.'},nil,
{{'˜∆IN'},function(i)if q(12)<=i.stats[4]then i.mood=K((i.mood or 60)+12,0,100);return b('ıPJF≈HƒÂ◊ˆG˜·h‘J «ÀPj‹˘Ù')end;i.mood=K((i.mood or 60)+5,0,100);return b('–úQG˚¿hXTCŸ@ˆF@˘iV⁄¸.')end},{{'¿pﬂ˘'},{mood=6},{'˜·hÌfTJ —çtBX.'}}},
{{'–ßsXÒWBœJ'},{'¯Ÿ~ˇP«~Pj sXÒ‹JÔƒAeÌ÷uLQ.'},nil,{{'˙∆AÂDYWX'},{mood=5,fame=2},{'–¢j ÏCV*X MeuN÷.'}},{{'¿H»oÊ'},{cash=11,stress=2},{'–ò À~ Xd«Á*A≈pUJÃ.'}}},
{{'˜Õ*RU'},{'¯ˆPEpC~AŒUËP*G–®ËofG–ò LIÙ'},'winter',{{'¿eQÃ'},{mood=10},{'˛Py≈È‘RFÿLJÃ.'}},{{'¿Z@⁄[S'},{mood=6,health=1},{'–ïEËÙ'}}},
{{'–ó'},{'–êDFEVÃG¯BÊCÏCMŸ=FAOt≈UhMFtqJ.'},'august',{{'‰»@Œ'},function(i)local k=q(12);i.cash=i.cash+k;return b('–£HP DHuJt+ŸI')..a.dollars(k)..'.'end},{{'‰»K√'},{stress=-20,mood=8},{'˜ÓŸIN‹EN.'}}},
}for f,H in ipairs(p)do x.add({['fc_'..f]={thing=true,t=H[1],x=H[2],o={H[4],H[5]}}})end
local function aE(i)if not i.alive then return end
if a.noEvents or x.q[1]or not o.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(u.next or 20)or a.Trip and a.Trip.away()then return end
u.next=(a.elapsed or 0)+28+q(30)u.seen=u.seen or{}for L=1,8 do
local f=q(#p);local B=p[f][3];local ag=a.current()if not u.seen[f]and(B~='winter'or(ag==12 or ag<=2)and a.heat(a.hero)<=2)and(B~='august'or ag==8)then
local k=0;u.seen[f]=true;for L in pairs(u.seen)do k=k+1 end;if k>=#p-2 then u.seen={[f]=true}end
x.push('fc_'..f,{n=B==true and h.take()or nil});return
end
end
end
local function cM()if u.y==a.year then return end
if not u.y then u.y=a.year;return end
if a.current()<3 then return end
u.y=a.year
for L,z in ipairs(Z)do if z[1]==a.year then a.log(b('–ú'),b(z[2],z[3]));if a.Events then a.Events.news=b(z[2],z[3])end end end
end
c.reg('facts',{reset=function()u={n=0}end,week_end=aE,day_step=cM,extra=function()return u end,setExtra=function(s)u=s or{};u.n=u.n or 0 end})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,as=a.L,a.roll
local o,aj,af,x,aN=a.World,a.Civic,a.Hero,a.Scene,a.Week
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local p
local function aP()return{own={},ipo={}}end
p=aP()local h={}a.Stock=h
function h.get()return p end
local ei={{'–ó'},{'¿'},{'–¢'},{'–ë –õ'},{'˜'},{'–§'},{'˙'},{'¯'},{'–ì'},{'–ú'},{'–ê'},{'–†'}}
local dr={{''},{''},{''},{'—Ñ'},{''},{''},{''},{''}}local function dG(k)return'$'..Q(k/100)..'.'..string.format('%02d',k%100)end
function h.name(m)
if m.k=='co'then return'¬´'..D(ei[m.b])..'¬ª'end
if m.k=='fx'then return D(dr[(m.c-1)%#dr+1])..' ¬∑ '..o.title(o.Countries()[m.c])end
return m.k=='bond'and b('–ìŸﬁD@Õ*q¡')or m.k=='fund'and b('–§ÈPŒEÊS')or b('–¶—ÑH…[ÈV')
end
local function dz(m)if m.k=='co'then return o.product(o.Cities()[m.c],m.u)..', '..o.title(o.Cities()[m.c])end
return m.k=='fx'and b('ˆ')or m.k=='bond'and b('4%P XF˘@BKA≈XT')or m.k=='fund'and b('Ksd MSEqX')or b('LTÃWB∆Z^U')
end
local function cQ()if not p.a then
p.a={{k='bond',p=2500,v=2500,h={2500}}}local bn,k={},#o.Cities()for l=1,k do local e=(as(l,901,k)+l*7)%k+1;local C=o.Cities()[e]if#p.a<11 and not bn[e]and not C.ghost and C.items and C.items[1]then
bn[e]=true;local G=800+as(e,902,40)*100
p.a[#p.a+1]={k='co',c=e,u=1,b=#p.a,p=A(G*(70+as(e,903,70))/100),v=G,h={}}end end
if#p.a>4 then p.a[4].x=v()+250+q(300)end
end
local function cU(f)for L,m in ipairs(p.a)do if m.k==f then return true end end end
local function a6(f,e,G)p.a[#p.a+1]={k=f,c=e,p=G,v=G,h={}}end
if a.year>=1971 and not cU('fx')then for e=1,I(6,#o.Countries())do a6('fx',e,40+as(e,905,30)*12)end end
if a.year>=1976 and not cU('fund')then a6('fund',nil,5000)end
if a.year>=2010 and not cU('coin')then a6('coin',nil,900)end
end
function h.fee()local C=o.city(a.hero)
if a.year>=1998 then return 3 elseif C and not C.ghost and C.class>=3 then return 10 elseif a.year>=1905 and C and not C.ghost then return 25 end end
local ew={{'K~ qÎ M—Ñ&'},{'+Wƒˆ^@'},{'÷D~WUÀF¡ NÀ~AEw='},{'NQ~Ã^zYj'}}
local eg={{'KWB◊'},{'p J‹≈‡~ y'},{'ˆPLƒÚ˘RZ'},{'NC‡ÒU~ADÒÁ'}}
local function ge(i)cQ()local dI=q(420)==1
local ah,bz=0,0
for L,m in ipairs(p.a)do
local b5=m.p
if m.k=='co'then
local C=o.Cities()[m.c];local bi=aj.econState(C).id
m.v=t(60,A(m.v*(10000+({boom=m.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[bi]+q(131)-66)/10000))
if a.Doom and a.Doom.hits()[m.c]and v()-a.Doom.hits()[m.c].d<7 then m.v=A(m.v*0.5);m.p=A(m.p*0.6)end
if q(60)==1 then local dd=q(2)==1;m.v=A(m.v*(dd and 1.2 or 0.8));m.p=A(m.p*(dd and 1.1 or 0.88));p.news={d=v(),s=h.name(m)..': '..D((dd and ew or eg)[q(4)])}end
if m.x then m.p=A(m.p*1.008)+1
if v()>m.x then m.p,m.v,m.x,m.dead=4,60,nil,true;p.news={d=v(),s=h.name(m)..b(']qXB≈ˇ∆UJG–ëÚeBA÷yS.')}end
else m.p=m.p+A((m.v-m.p)*0.05)end
m.p=t(4,A(m.p*(970+q(59))/1000));ah=ah+m.p;bz=bz+1
elseif m.k=='fx'then m.v=K(A(m.v*(995+q(9))/1000),10,4000);if q(220)==1 then m.v=A(m.v*0.6);p.news={d=v(),s=h.name(m)..b(']À w«~AÎZFu⁄O˘PH.')}end;m.p=t(5,m.p+A((m.v-m.p)*0.3)+q(5)-3)
elseif m.k=='coin'then m.p=K(A(m.p*(860+q(287))/1000),20,900000)end
if dI and m.k~='bond'and m.k~='fx'then m.p=t(4,A(m.p*0.62))end
m.h[#m.h+1]=b5;if#m.h>24 then table.remove(m.h,1)end
end
for L,m in ipairs(p.a)do if m.k=='fund'and bz>0 then local ag=ah/bz;if p.mean then m.p=t(50,A(m.p*K(ag/p.mean,0.5,1.5)))end end end
p.mean=bz>0 and A(ah/bz)or nil
if dI then p.news={d=v(),s=b('˙JWBG–úL^TˆF„EDMSNﬁ.')}end
if p.news and p.news.d==v()and next(p.own)then a.log(b('–ë'),p.news.s)end
p.q=(p.q or 0)+1
if p.q>=13 then p.q=0;local aG=0
for n,g in pairs(p.own)do local m=p.a[n];if m and g.n>0 then if m.k=='bond'then aG=aG+g.n*25 elseif m.k=='co'and not m.dead and not m.x then aG=aG+g.n*m.v*0.009 elseif m.k=='fund'then aG=aG+g.n*m.p*0.007 end end end
aG=A(aG/100);if aG>0 then i.cash=i.cash+aG;a.log(b('–ë'),b('˝@iA”˘@]')..a.dollars(aG)..'.')end
end
end
function h.buy(...)return(c.F[7067]or c.cold(7067,function()return c,af,b,h,p,a,q,Q,I end))(...)end
function h.sell(...)return(c.F[7068]or c.cold(7068,function()return c,b,h,p,a,Q,t,A end))(...)end
function h.look(n)local m,i=p.a[n],a.person
if o.S(a.hero)~=m.c then a.err=b('‰XP eC')..o.title(o.Cities()[m.c])..'.';return false end
if not aN.spend(120)then return false end
return c.tx(function()m.s=v();m.r=m.x and 0 or A(m.v*100/m.p);i.energy=t(0,i.energy-8);return true end)
end
function h.seen(m)if not m.s or v()-m.s>120 then return b('–ê˘AÂVCXdFBqXz«G˜—ä’TCAK&TCj.')end
if m.r==0 then return b('ıPR:^Ce·F÷ySFBOADIADeG˜·A+hUÕWBqpÙ')end
return m.r>=115 and b('ıPR]A@FL=I«UUFÂDYU^ˆÃG–ê˘ADMCqX.')or m.r<=87 and b('ıPR]KUo˘U‘ jZFp^WU Zw~sG–ê˘AL˘@@.')
or b('ıPR]wÕ*qXFwÕ*G–¶@B∆+.')end
function h.expose(n)local m,i=p.a[n],a.person
if not(m.x and m.s and v()-m.s<=120)then return false end
return c.tx(function()m.p,m.v,m.x,m.dead=4,60,nil,true;i.cash=i.cash+60;a.Politics.addFame(o.S(a.hero)or m.c,10);a.err=b('–ì   —Ñ—Ñ . ı $60   +10.');if a.Past then a.Past.add(b('ıiNw◊~AqXF&eE≈Ó]')..h.name(m)..'.')end;return true end)
end
function h.worth(F)return t(0,a.Biz.liquidationValue(F))+t(0,A((p.avg and p.avg[F.id]or F.lastProfit or 0)*45))end
function h.issue(...)return(c.F[7069]or c.cold(7069,function()return c,b,h,p,a,A end))(...)end
function h.buyback(F)local l,i=p.ipo[F.id],a.person;local e=A(h.worth(F)*l.s/100*1.1)if i.cash<e then a.err=b('¯ ')..a.dollars(e)..'.';return false end
return c.tx(function()i.cash=i.cash-e;p.ipo[F.id]=nil;return true end)end
local f8=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dT)local F=a.Biz.firms[dT];local l=F and p.ipo[F.id];local B=l and a.Biz.liquidationValue(F)local ae,aG=f8(dT)if ae and l then a.person.cash=t(0,a.person.cash-A(B*l.s/100));p.ipo[F.id]=nil end
return ae,aG
end
local function fD(i,ad)p.avg=p.avg or{}for f=#a.Biz.firms,1,-1 do local F=a.Biz.firms[f]p.avg[F.id]=A((p.avg[F.id]or F.lastProfit or 0)*0.85+(F.lastProfit or 0)*0.15)local l=p.ipo[F.id]if l then
local cd=A(t(0,F.lastProfit or 0)*l.s/100);local m=I(cd,t(0,F.cash));F.cash=F.cash-m;i.cash=t(0,i.cash-(cd-m))
l.m=K(l.m+((F.lastProfit or 0)>0 and 1 or-3),0,100)if l.s>50 and l.m<15 then
local r=F.name..b(']˘ÈL^Úf^‘DÔjPQ~A…zYˆ.');a.Biz.closeAndSellFirm(f);a.log(b('–ë'),r);if ad then ad.stopReason=r end
elseif not a.noEvents and not x.q[1]and q(40)==1 and o.S(a.hero)then x.push('sx_meet',{f=F.id,n=F.name})end
end
end
end
local function a8(m,k)local l=p.ipo[m.f];if l then l.m=K(l.m+k,0,100)end end
x.later('sx_meet sx_tip',125,function()return b,p,x,a,q,cQ,Q,t,I,a8,A end)local function dH(m,s,z,B,w)local k=#m.h+1;local bl,bC=m.p,m.p
for L,l in ipairs(m.h)do bl,bC=I(bl,l),t(bC,l)end
if bC-bl<m.p*0.06 then bl,bC=bl-m.p*0.05,bC+m.p*0.05 end
local cn,c8
for f=1,k do local l=m.h[f]or m.p;local bO,cD=s+A((f-1)*B/t(1,k-1)),z+w-A((l-bl)*w/t(1,bC-bl));if cn then a.line(cn,c8,bO,cD);a.line(cn,c8+1,bO,cD+1)end;cn,c8=bO,cD end
end
local function cl(m)local g=m.h[t(1,#m.h-3)]or m.p;local k=A((m.p-g)*100/t(1,g));return(k>0 and'+'or'')..k..'%'end
local function fo(...)return(c.F[7070]or c.cold(7070,function()return b,h,p,a,o,dz,dG,dH,Q,v,cl end))(...)end
local function ay(...)return(c.F[7071]or c.cold(7071,function()return b,h,p,a,dz,dG,dH,fo,cQ,Q,v,cl,A end))(...)end
c.reg('stock',{reset=function()p=aP()end,week_end=function(i,ad)
if not i.alive then return end
ge(i);fD(i,ad)if next(p.own)and not a.noEvents and not x.q[1]and q(30)==1 and h.fee()and o.S(a.hero)then local n=1+q(I(9,#p.a-1));if p.a[n].k=='co'and not p.a[n].dead then x.push('sx_tip',{i=n,n=h.name(p.a[n])})end end
end,extra=function()return p end,setExtra=function(s)p=aP();for f,G in pairs(s)do p[f]=G end end,deal_cards=function(ax)ax[#ax+1]={b('–ë]˘FqFJˆ·'),function()p.i=nil;a.open('stock',1)end}end,
screens={stock=ay},})
end
do
local a=c.V
local I,t,K=c.math.min,c.math.max,c.math.clamp
local b,as=a.L,a.roll
local o,aj,S,bx,x=a.World,a.Civic,a.Town,a.Works,a.Scene
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local Y={log={}}local h={}a.Alive=h
local cw={{'¿j⁄OÌ&^PJ'},{'¿j⁄OW∆ZzpOÀ'},{'–ëHUPOÌ’ √'},{'¿j⁄OuLZ N…ˆ'},
{'˝Ë ÈZ'},{'¿j⁄OÌC˚–Å¸'},{'–ìNOÕ*'},{'¿j⁄OÌsFt¡'}}function h.monument(k)return D(cw[(k-1)%#cw+1])end
local dt={flat={'d…Õ*Z'},bc={'-˘'},['13']={'U*qX'},sq={''},['9']={''}}local ca={[13]={''},[19]={''},[20]={''}}
local function b0(d)local J=S.own[d];if not J then J={};S.own[d]=J end;return J end
local function a9(d,cS)local aR=S.plan(d);local ar={}for n=1,aR.n do if cS(aR[n],n)then ar[#ar+1]=n end end
if#ar>0 then local n=ar[q(#ar)];return n,aR[n]end
end
local function aD(d,r)table.insert(Y.log,1,{c=d,d=v(),s=r});Y.log[13]=nil
if d==o.S(a.hero)then a.log(b('–ì'),r)end
end
local function cJ(d,n,W)local c2=W=='9'and q(#cw)or nil
b0(d)[n]={k='m',s=W,w=({['9']=6,sq=5,flat=14,bc=20})[W]or 16,ci=1,mn=c2}
return c2 and h.monument(c2)or D(dt[W])end
local function dO(g)return g.t=='park'or g.t=='own'and g.o.k=='m'and not g.o.w and(g.o.s=='park'or g.o.s=='sq'or g.o.s=='9')or g.t=='obj'and g.k==9 and g.u>1 end
local function cG(g)return g.t=='free'or g.t=='ruin'or g.t=='field'or g.t=='wood'or g.t=='own'and g.o.k=='clear'end
local function ef(d)local e=o.Cities()[d].class
local aq={'flat'}if e>=2 then aq[2]='13'end
if e>=3 and a.year>=1925 then aq[#aq+1]='bc';aq[#aq+1]='bc'end
return aq[q(#aq)]end
function h.replace(d,n,W)local g=S.plan(d)[n]if not g or not dO(g)then return end
local b5=a.lower(S.nameOf(d,n))bx.drop(d,g);local r=cJ(d,n,W)aD(d,b('˜: ')..b5..b('G¯B—çZ ∆C ')..r..'.')S.touch();aj.refresh()end
local aT={}function aT.fix(d)
local n,g=a9(d,function(g)return g.t=='house'and(g.c or 5)<=6 end);if not n then return end
b0(d)[n]={k='alt',tt='house',cc=I(10,(g.c or 5)+3)}return b('˜·Ê*Z &sÈHJG–ñ~˘iˇMœA+.')
end
function aT.new(d)local n=a9(d,cG);if n then return b('¯ÛDHT]')..cJ(d,n,ef(d))..'.'end end
function aT.mon(d)local n=a9(d,cG);if n then return b('–ë &Ê]')..cJ(d,n,q(2)==1 and'9'or'sq')..'.'end end
function aT.open(d)for f,H in pairs(bx.gone[d]or{})do local k=tonumber(f:match('^(%d+):'))if H~='x'and ca[k]then bx.gone[d][f]=nil;return b('˜UB&Ê]')..D(ca[k])..'.'end end
end
function aT.green(d)local n,g=a9(d,dO);if not n then return end
local W=ef(d)if d==o.S(a.hero)and not a.noEvents and not x.q[1]and not(a.jailed and a.jailed())then x.push('al_green',{c=d,i=n,k=W,m=D(dt[W]),n=S.nameOf(d,n)});return end
h.replace(d,n,W)end
function aT.void(d)local n=a9(d,function(g)return g.t=='house'and(g.c or 5)<=7 end);if not n then return end
b0(d)[n]={k='alt',tt='ruin'}return b('–ïˇ¡ XzZ DRÔ +zŸÁFoÊ˘C√S.')end
function aT.worn(d)local n,g=a9(d,function(g)return g.t=='house'and(g.c or 5)>=4 end);if not n then return end
b0(d)[n]={k='alt',tt='house',cc=t(1,(g.c or 5)-2)}end
function aT.shut(d)local n,g=a9(d,function(g)return g.t=='obj'and g.open and ca[g.k]and g.u>1 end);if not n then return end
bx.gone[d]=bx.gone[d]or{};bx.gone[d][g.k..':'..g.u]=v()
return b('‰H@]')..D(ca[g.k])..b('G˜e ‡JÃFEh÷Ù')end
function aT.lose(d)local n,g=a9(d,function(g)return g.t=='own'and g.o.k=='m'and g.o.ci and not g.o.w and(g.o.s=='9'or g.o.s=='sq')end);if not n then return end
local r=a.lower(S.nameOf(d,n));b0(d)[n]={k='clear'}return b('–†wÛoS@]')..r..'.'end
local dk,dg={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function h.change(d,aK)
local C=o.Cities()[d]if not C or C.ghost then return end
local bi=aj.econState(C).id
local k=0;for L,g in pairs(S.own[d]or{})do if g.k=='alt'or g.ci then k=k+1 end end
local cg=bi=='boom'or bi=='stable'and q(3)>1 or bi=='stagnant'and q(4)==1
aK=aK or cg and dk[q(#dk)]or not cg and dg[q(#dg)]
if k>=16 and aK~='green'and aK~='lose'and aK~='open'then return end
if aK=='new'or aK=='mon'then
local a7,aR=0,S.plan(d);for n=1,aR.n do if cG(aR[n])then a7=a7+1 end end
if a7<5 then return end
end
local r=aT[aK](d)if r then aD(d,r)end
S.touch();if aK=='shut'or aK=='open'then aj.refresh()end
return r
end
function h.news()local j=Y.log[1];if j and v()-j.d<7 then return o.title(o.Cities()[j.c])..': '..j.s end end
function h.last(d)for L,j in ipairs(Y.log)do if j.c==d then return j.s end end end
local function f2(m)h.replace(m.c,m.i,m.k)end
x.later('al_green',126,function()return b,x,a,q,t,I,f2,aD end)c.reg('alive',{reset=function()Y={log={}}end,week_end=function(i)
if not i.alive then return end
local d,k=o.S(a.hero),#o.Cities()if d and q(3)==1 then h.change(d)end
for L=1,2 do local e=q(k);if e~=d then h.change(e)end end
end,extra=function()return Y end,setExtra=function(s)Y=s or{};Y.log=Y.log or{}end,})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,S,aL=a.World,a.Civic,a.Town,a.Items
local function D(G)return b(G[1],G[2])end
local h={}a.Block=h
local bN={{{'–ñ¡'},1,0.9,1,0,1},{{'–ú'},1.9,1.2,0.6,0.06,1},{{'–†'},1.6,1.1,0.85,0.12,2},{{'˛—Ñ, '},1.7,1.2,0.6,0.03,1},
{{'˙—Ñ'},1.5,0.9,1.1,0.07,2},{{'–ú'},1.6,1.1,0.4,0.08,1},{{'–ì˘'},1.2,0.8,1.1,0.1,2},{{'¿'},0,1,1,0,1},}h.USE=bN
local b8=9
local function cq(R)return R==b8 and b('ı ')or D(bN[R][1])end
local ct={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aJ(R)return{R,R,R}end
local dy={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local eo=5
local function cN(g)return g and g.k=='home'and 1.4 or eo end
function h.large(bj)if bj.a=='build'then return bj.key=='rent'or tostring(bj.key):sub(1,2)=='g:'end
local g=bj.a=='floor'and S.own[bj.cid]and S.own[bj.cid][bj.i]return g and g.k~='home'or false
end
local function f3(d)return(aL.weeklyRoomRent(o.Cities()[d])or 6)/5 end
function h.fit(d,R)return(o.Cities()[d].class or 1)>=bN[R][6]end
function h.grid(d,n)
local g=S.own[d]and S.own[d][n]if not g or g.w then return nil end
if not g.g then
if g.k=='rent'then g.g={aJ(1),aJ(1),aJ(1)}elseif g.k=='home'then local w=a.Works.homeAt(d,n);local k=w and a.Home.shape and#a.Home.shape(w)or 1;g.g={};for F=1,t(1,I(5,k))do g.g[F]=aJ(b8)end
else return nil end
end
return g.g,g
end
local function dZ(W)if W=='rent'then return{aJ(1),aJ(1),aJ(1)}end
local R=ct[W:sub(3)]or 1
local aa={aJ(R),aJ(R==2 and 1 or R==4 and 1 or R==6 and 5 or R)}if R==5 or R==7 then aa[3]=aJ(R)end
return aa
end
function h.made(g)g.g=dZ(g.k);if g.k~='rent'then g.k='block'end;g.oc,g.q,g.z,g.pr=20,10,nil,nil end
local function cr(d)return aL.homePrice(o.Cities()[d])or 400 end
function h.cost(d,aa,g)local k=0
for F,J in ipairs(aa)do for L,R in ipairs(J)do k=k+(1+(F-1)*0.12)*(dy[math.abs(R)]or 1)/3 end end
return A(cr(d)*1.1*cN(g)*k)end
function h.name(g)
if g.k~='block'then return b('–ó: ')..a.lower(cq(ct[g.k:sub(3)]or 1))end
local k,aO={},8
for L,J in ipairs(g.g)do for L,R in ipairs(J)do R=math.abs(R);k[R]=(k[R]or 0)+1;if R~=8 and k[R]>(k[aO]or 0)then aO=R end end end
return b('ıCﬁO]')..a.lower(cq(aO))
end
local function bf(aa)local k={};for L,J in ipairs(aa)do for L,R in ipairs(J)do R=math.abs(R);k[R]=(k[R]or 0)+1 end end return k end
h.count=bf
function h.where(d,g)for n,l in pairs(S.own[d]or{})do if l==g then return n end end end
local cv={[-1]={{''},0.8,12},[0]={{''},1,0},[1]={{''},1.25,-19}}
function h.level(g,R)return cv[g.pr and g.pr[R]or g.rl or 0]or cv[0]end
function h.busy(g,R)return g.z and g.z[R]or g.oc or 70 end
local function gm(d,R)local k=0
for L,l in pairs(S.own[d]or{})do if l.g and not l.w then for L,J in ipairs(l.g)do for L,s in ipairs(J)do if math.abs(s)==R then k=k+1 end end end end end
return k
end
local ek={12,4,3,3,4,4,4}local eu={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bJ={{{'˜e^ VN√'},0.7,0,{'˝LMKFKËfWVG–òdB· … S^Eœ.'}},
{{'˙ ˆˇ'},1.2,5,{'˛ZQiKFsÈMqÎ… ’WK+OFB…^¡.'}},{{'˝  ˘'},2.2,10,{'–ì‡*jVÿ„G–ßOMﬁOCAj @ ˘@FSPXÙ'}},
}h.MGR=bJ
local function go(k)local f=0;for R=2,7 do f=f+(k[R]or 0)end return f end
function h.needsMan(g)return g.k~='home'and go(bf(g.g))>3 end
function h.manPay(d,C)return t(5,A(a.Works.wage(d)*bJ[C][2]))end
function h.fill(...)return(c.F[7072]or c.cold(7072,function()return ek,aj,b,h,bJ,S,a,o,K,bf,I,gm end))(...)end
function h.take1(d,g,R,bZ,k)if not h.fit(d,R)then return 0 end
local H,ah=bN[R],0
for F,J in ipairs(g.g)do for L,s in ipairs(J)do if s==R then ah=ah+H[2]*(F==1 and H[3]or H[4])end end end
if ah==0 then return 0 end
local n=h.where(d,g)return ah*eu[R]*(1+I(8,(k[R]or 1)-1)*H[5])*f3(d)*(aj.econState(o.Cities()[d]).mult or 1)*(n and S.address(d,n)or 1)*bZ*(g.k=='home'and 0.5 or 1)end
function h.keep(d,g,k)k=k or bf(g.g)local at=0;for R=1,7 do if k[R]then at=at+h.take1(d,g,R,1,k)end end
return A(at*0.2),g.mg and g.mg.y or 0
end
function h.income(d,g)local k,ah=bf(g.g),0
for R=1,7 do if k[R]then ah=ah+h.take1(d,g,R,h.level(g,R)[2]*h.busy(g,R)/100,k)end end
local m,M=h.keep(d,g,k)return A(ah-m-M)end
function h.fixCost(d,g)return t(4,A(h.cost(d,g.g,g)*0.011*(10-(g.q or 8))))end
function h.fix(d,n)local aa,g=h.grid(d,n);local k,i=h.fixCost(d,g),a.person
if(g.q or 8)>=10 then return false end
if i.cash<k then a.err=b('¯ ')..a.dollars(k)..'.';return false end
return c.tx(function()i.cash=i.cash-k;g.q=10;S.touch();return true end)
end
function h.value(d,n)local g=S.own[d]and S.own[d][n];if not g then return 0 end
local dX=A(S.land(d,n))if not g.g then return t(6,A(t(g.c or 0,dX+(g.b=='bld'and cr(d)*0.3 or 0))*0.9))end
local j=aj.econState(o.Cities()[d]).id
local bP=t(g.c or 0,dX+h.cost(d,g.g,g)*0.55)return A(bP*(0.55+0.04*(g.q or 8))*(0.85+0.002*(g.oc or 70))*(j=='boom'and 1.1 or j=='decline'and 0.8 or 1))end
function h.live(...)return(c.F[7073]or c.cold(7073,function()return b,cv,h,a,K,bf,Q,t,I,A end))(...)end
function h.hire(d,n,C)local L,g=h.grid(d,n);if not g then return false end
return c.tx(function()g.mg=C and{t=C,n=h.man(d,n,C),y=h.manPay(d,C)}or nil;S.touch()if C then a.log(b('˛'),h.name(g)..': '..a.lower(D(bJ[C][1]))..', '..g.mg.n..'.')end
return true
end)end
function h.man(d,n,C)return aj.mayor({originId=d*23+n*5+C})end
function h.week(i,ad)local at=0
for d,bF in pairs(S.own)do for L,g in pairs(bF)do if g.g and not g.w then
at=at+h.income(d,g)for L,J in ipairs(g.g)do for f,R in ipairs(J)do if R<0 then J[f]=-R end end end
h.live(d,g,i)local m=g.add
if m and a.Works.tick(d,m,ad)then
g.g[#g.g+1]={8,8,8};g.c=(g.c or 0)+(m.c or 0);g.add=nil;S.touch()local r=h.name(g)..b(']—ç· &UFZQiKËDÙ')a.log(b('˜'),r);if ad and not ad.stopReason then ad.stopReason=r end
end
end end end
at=A(at-t(0,at-250)*0.4)if at<0 and i.cash+at<0 then at=-t(0,i.cash)end
i.cash=i.cash+at
if ad and at>0 then ad.earned=(ad.earned or 0)+at end
end
function h.fitCost(d,R,g)return t(4,A(cr(d)*cN(g)*(0.02+0.3*t(0,dy[R]-0.5))))end
function h.set(...)return(c.F[7074]or c.cold(7074,function()return c,b,h,b8,S,a,A end))(...)end
function h.floorCost(d,aa,g)return A(cr(d)*0.75*cN(g)*(1+#aa*0.12))end
function h.maxFloors(d)return I(5,2+(o.Cities()[d].class or 1))end
function h.addFloor(d,n)local aa,g=h.grid(d,n)
if not aa then return false end
if g.add and g.add.ct then a.err=b('–≠· ÏCDH⁄.');return false end
if#aa>=h.maxFloors(d)then a.err=b('ıCyIDHﬂ≈Nˆ.');return false end
a.Works.tender(a.Works.plan(d,n,'floor',nil,'me'));return true
end
local function d7(d,M)local aa={};for F=1,I(h.maxFloors(d),M=='bld'and 3 or 2)do aa[F]={-8,-8,-8}end;return aa end
function h.takeCost(d,M)return A(h.cost(d,d7(d,M))*0.4)end
function h.take(d,n)local g,i=S.own[d][n],a.person
if g.k~='lot'or g.b~='house'and g.b~='bld'then return false end
local a0=h.takeCost(d,g.b)if i.cash<a0 then a.err=b('¯ ')..a.dollars(a0)..'.';return false end
return c.tx(function()
i.cash=i.cash-a0
S.own[d][n]={k='block',g=d7(d,g.b),c=(g.c or 0)+a0,oc=10,q=7};S.touch();h.open(d,n);return true
end)end
function h.has(d)for L,g in pairs(S.own[d]or{})do if g.g and g.k~='home'and not g.w then return true end end return false end
function h.open(d,n)h.at={d,n};h.f,h.k,h.all=1,1,true;a.screen='block'end
local function e9(...)return(c.F[7075]or c.cold(7075,function()return b8,a,cq end))(...)end
local function ay(...)return(c.F[7076]or c.cold(7076,function()return b,h,D,bN,a,o,e9,Q,I end))(...)end
local di={{4,{'˘ '}},{40,{'KÀQRPz@I'}},{30,{'w=UPz@I'}},{70,{'‡Pz@I'}},{3,{'—Ñ '}},{7,{'qÎUPW=Rˆ '}},{6,{'˘ '}}}
function h.figure(R,k,fQ)return D(di[R][2])..A(di[R][1]*k*fQ/100)end
local function fm(...)return(c.F[7077]or c.cold(7077,function()return c,aj,b,h,D,S,a,o,bf,t,I,A,cq end))(...)end
local function fn(...)return(c.F[7078]or c.cold(7078,function()return b,h,bJ,D,a end))(...)end
local dp={{'home',{'˝  '}},{'rent',{'˝XÕ*Z'}},{'g:shop',{'–úFÍ ~¡'}},{'g:rest',{'–†∆NPzB—ç·'}},{'g:cafe',{'˛—ÑC~AS'}},
{'g:office',{'˙—ÑrdCﬁO'}},{'g:work',{'–úDLS^ √e'}},{'g:hotel',{'–ì˘'}}}function h.label(W)for L,H in ipairs(dp)do if H[1]==W then return a.lower(D(H[2]))end end return W end
function h.price(d,W)return h.cost(d,dZ(W))end
function h.raise(d,n)h.at={d,n};a.screen='raise'end
local function fq(...)return(c.F[7079]or c.cold(7079,function()return ct,b,dp,h,D,S,a end))(...)end
c.reg('block',{reset=function()h.at,h.want=nil,nil end,week_end=function(i,ad)if i.alive then h.week(i,ad)end end,screens={block=ay,raise=fq,lets=fm,letsman=fn}})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,as=a.L,a.roll
local o,aj,S,x,aN,aZ,a4,a5=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local h={}a.Owner=h
local function aP()return{o={},j={},v={},gone={}}end
local p=aP()function h.get()return p end
local eW={{'Õ]ˆM˘—ÑÊ'},{']—çtZ ŒE='},{'wÊ:^ ˆ'},{'HÁ]T[s&'}}
local eD={{'–ó'},{'˜¡'},{'–ò'},{'–ú'},{'–ì'},{'–¢'},{'˜'},{'–ú'}}local es={{'ı'},{'–õ'},{'–¢'},{'–ê'},{'¿'},{'–†'},{'–ó'},{'–ì—Ñ'}}
local function c7(d,d6,aa)local w=as(d*97+d6,951+aa,960)local a1=w%5<2
local bq=aj.mayor({originId=w}):match('%S+$')or''local aB=D((a1 and es or eD)[w%8+1])..' '..a.Family.surname(bq,a1)return{cid=d,name=aB,trust=aZ.findTrust(d,aB),role='',fem=a1,age=30+w%41,slot=6+d6%50,tr=w%6+1,tm=Q(w/8)%4+1,craftId=9}
end
local function fE(g,n)return g.t=='obj'and g.k..':'..g.u or'h'..n end
local function fO(g)return g.t=='hall'or g.t=='obj'and(g.k>=5 and g.k<=8 or g.k==14)end
local function gt(d,n,g)if g.t=='own'then return(g.o.k=='m'or g.o.k=='clear')and not g.o.w and'm'or nil end
if g.t=='obj'then return aj.private(g.k)and'p'or'm'end
if g.t=='hall'or g.t=='park'then return'm'end
if g.t=='house'or g.t=='bank'or g.t=='club'or g.t=='church'then return'p'end
if g.t=='free'then return as(d*31+n,955,2)==1 and'm'or'p'end
if S.LAND[g.t]then return as(d*31+n,955,3)==1 and'm'or'p'end
end
function h.vacant(d)return t(0,(p.v[d]or 0)-v())end
function h.gone(aB)return t(0,(p.gone[aB]or 0)-v())end
function h.bury(aB)p.gone[aB]=v()+7 end
local dl={bank={' '},club={' '},church={'+D⁄R'},field={' eU'},wood={' ˇ'},ruin={'+=OÌNJ'},free={' '},house={' '}}
function h.mayor(d)local C=o.Cities()[d]if not C or C.ghost or a.Politics.mayorCid==d then return nil end
local j=a.Power.epoch(d);local W=d..':mayor';local r=p.o[W]or{}local l=c7(d,4000,j)local aB=aj.mayor(C,true)l.name,l.fem,l.trust,l.craftId,l.slot=aB,false,aZ.findTrust(d,aB),16,61
l.key,l.s,l.town,l.gone=W,r,true,h.vacant(d)l.role,l.place,l.trait=b('—ç '),b('–†'),a.Power.known(d)==nil and b('L¡M“F∆d')or a.Power.known(d)and b('¡')or b(' ¡')
return l
end
function h.of(d,n)local g=S.plan(d)[n];local B=g and gt(d,n,g)if not B or o.Cities()[d].ghost then return nil end
local l
if B=='m'then
l=h.mayor(d);if not l then return nil end
local W=d..':t'..n;l.deal=p.o[W]or{};l.dealKey=W
else
local W=d..':'..fE(g,n);local r=p.o[W]or{}
l=c7(d,g.t=='obj'and g.k*40+g.u or 2000+n,r.g or 0)l.key,l.s,l.deal,l.dealKey,l.gone=W,r,r,W,t(0,(r.v or 0)-v())l.role=dl[g.t]and D(dl[g.t])or b('˘: ')..a.lower(aj.placeName(g.k))l.place,l.trait=b('–£ '),D(eW[l.tm]);if g.t~='obj'then l.craftId=as(d+n,952,8)end
end
l.i,l.o,l.never=n,g,fO(g)return l
end
local function bW(l)p.o[l.key]=l.s;if l.dealKey then p.o[l.dealKey]=l.deal end;return l.s end
local e4=a.Market.homes
function h.notice(...)return(c.F[7080]or c.cold(7080,function()return aj,S,e4,Q,v,as end))(...)end
function a.Market.homes(d)local a2={}for L,w in pairs(h.notice(d))do if w~=true then a2[#a2+1]=w end end
table.sort(a2,function(m,M)return m.price<M.price or m.price==M.price and m.tp<M.tp end)return a2
end
function h.ad(l)return l.o and not l.never and(l.o.t=='free'or l.o.t=='own'and l.o.o.k=='clear'or h.notice(l.cid)[l.i]~=nil)or false end
function h.sells(l)return l.o~=nil and l.gone==0 and(l.deal.a~=nil or h.ad(l))end
function h.worth(...)return(c.F[7081]or c.cold(7081,function()return h,S,a,o,t,A end))(...)end
function h.price(l)return l.deal.a or h.worth(l)end
function h.least(l)local f=h.ad(l)and 1 or l.town and 1.5 or({1.35,1.8,1.1,1.15})[l.tm]f=f*(1-(a.Odds.s(5)-5)*0.03)*(1-K(a.Odds.fame(l.cid),-60,60)/600)*(1-aZ.findTrust(l.cid,l.name)/450)*(1-(l.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return t(3,A(h.worth(l)*f*(({0.55,0.3})[l.deal.f or 0]or 1)))end
local function e3(l,k)bW(l);l.deal.a=k;l.s.no=nil end
local function co(l,bR)if l.key then bW(l).no=v()+bR end end
local function b1(l)if(l.gone or 0)>0 then a.err=b('–óyIKËO√G¯U*RUuh= L’z]')..l.gone..'.';return true end
if(l.s.no or 0)>v()then a.err=b('˝ÍIqÊ·G¿”CL’z]')..l.s.no-v()..'.';return true end
if l.never then h.line=l.o.t=='hall'and b('˚–†Q? –ê [CVI? ¯BœJ? ıJ €C≈”ﬁ¡Ã¸.')or b('˚–≠t≈e‹≈G–≠tŸﬁDœFBÿOŒE≈”ﬁ¡F„ELV¸.');return true end
end
function h.bid(...)return(c.F[7082]or c.cold(7082,function()return c,b,h,a,aN,e3,bW,co,b1 end))(...)end
function h.coaxOdds(l)return a.Odds.talk(l.cid,({35,18,55,45})[l.tm]-(l.town and 5 or 0),aZ.findTrust(l.cid,l.name))end
function h.coax(...)return(c.F[7083]or c.cold(7083,function()return c,b,h,a,aN,q,bW,I,v,co,b1 end))(...)end
local function dJ(l,aB,cR,bR,e)a.Politics.addFame(l.cid,-3)if a.Odds.hit((a.Odds.caught(l.cid,e)))then a4.openCase(l.cid,aB,cR,bR,4);return true end
end
local function dP(l,k)local r=a.Street.get();local aq=o.Cities()[l.cid].country;r.heat[aq]=K((r.heat[aq]or 0)+k,0,100)end
function h.pressOdds(l,fB)return a.Odds.scare(l.cid,22+(fB==2 and 25 or 0)+({0,-18,5,30})[l.tm]-(l.town and 12 or 0))end
function h.press(...)return(c.F[7084]or c.cold(7084,function()return c,b,h,aZ,a,aN,dJ,dP,bW,I,co,b1 end))(...)end
function h.kill(...)return(c.F[7085]or c.cold(7085,function()return c,a5,b,h,p,a,aN,K,dJ,q,dP,t,I,v,co,b1 end))(...)end
function h.buy(...)return(c.F[7086]or c.cold(7086,function()return c,b,h,p,S,a end))(...)end
function h.go(d,n)h.at,h.line,h.sum={d,n},nil,nil;a.screen='owner'end
local ez={{'˚˙⁄IKÀQR? ˜TyG˜T»sP¸.'},{'˚–ïÚ÷Wf¡M”ﬁFtEﬁOG–ïÚ+¡MFtND¸.'},{'˚‰XTG˙DedF√S¸.'},{'˚ıiM√? ¯AM√? –≠tˇ¡ DN¸.'}}
local function dF(ar)for f,M in ipairs(ar)do if M then a.btn(8+(f-1)%2*236,420+Q((f-1)/2)*62,228,56,M[1],M[2])end end end
local function cV(l,gg,gj)a.header(l.name,gg)a.card(8,72,116,132);a.Face.who(11,79,1.1,l,l.s and l.s.f and 2 or nil)a.bold(136,80,l.age..b(' '),330,19);a.text(136,108,l.trait,330,17)
a.text(136,134,b('˝ ')..(l.r or aZ.findTrust(l.cid,l.name))..b('  100'),330,17)a.wrap(h.line or gj,220,444,26,5)end
local function dW(l,aK)return function()a.confirm(b('¿AoDœ?'),l.name..b('G¿Y˘[ rQFBdˆuhMÕ.'),function()h.kill(l,aK)end,b('–ò'))end end
local function dS(l)local m,M=a.Odds.guess(h.worth(l),l.cid*41+l.i)return m and b('¿-…sF∆EDM')..a.dollars(m)..b('‚Äì')..a.dollars(M)..'.'or b('¯Dˇ*˘@PWC+V]JETJ.')
end
local function dK()local l=h.at and h.of(h.at[1],h.at[2])if not l or o.S(a.hero)~=l.cid then a.screen=o.S(a.hero)and'town'or'map';return end
return l
end
local function ay(...)return(c.F[7087]or c.cold(7087,function()return ez,b,h,aZ,D,S,a,dF,dK,Q,cV,dS,dW,t,I,b1 end))(...)end
local function fj(...)return(c.F[7088]or c.cold(7088,function()return b,h,S,a,K,dK,Q,cV,dS,t end))(...)end
local function fi(...)return(c.F[7089]or c.cold(7089,function()return b,h,D,S,a,o end))(...)end
function h.reporter(d)local C=o.Cities()[d]if not C or C.ghost or C.class<2 then return nil end
local P=p.j[d]or{g=0,r=0}if(P.v or 0)>v()then return nil end
local l=c7(d,3000,P.g or 0);l.s,l.j,l.craftId,l.slot={},P,15,60
l.r=K(50+Q(P.r/2),0,100);l.honest=l.tm==2 or l.tm==3
l.role,l.place,l.trait=b(''),b('–†˘'),l.honest and b('VFtT')or b('VFtqS')return l
end
local eR={{'˚{n}]RUF&pPLƒ È¸'},{'˚–ìezLTÃWB·ÁFSÌ{n}¸'},{'˚{n} pMY*FSVÃF+P¸'},{'˚–òLˆ^ {n}]EFU∆AAKX¸'}}
local em={{'˚˙ÀB@F{n}?¸'},{'˚{n}‹@Ioqp¸'},{'˚˜sIœ”UFo&pC{n}WC&VT¸'},{'˚ıLB{n}WCKeJÃ^uj⁄OZ¸'}}
local function cF(...)return(c.F[7090]or c.cold(7090,function()return em,b,eR,p,D,a,o,K,q,I,v end))(...)end
local function fp(...)return(c.F[7091]or c.cold(7091,function()return c,b,h,p,aZ,a,o,aN,cF,dF,q,cV,dW,t,I,v end))(...)end
local function aE(i)for f,r in pairs(p.o)do if not r.g and not r.a and not r.f and not r.m and(r.no or 0)<v()then p.o[f]=nil end end
for f,H in pairs(p.gone)do if H<v()-1 then p.gone[f]=nil end end
for f,H in pairs(p.v)do if H<=v()then p.v[f]=nil;if f==o.S(a.hero)then a.log(b('–ú—ç'),b('ı NCU*—ç]')..aj.mayor(o.Cities()[f])..'.')end end end
local d=o.S(a.hero);local l=d and i.alive and h.reporter(d)
if not l then return end
local P=l.j
if aZ.findTrust(d,l.name)>=55 and P.r<25 then P.r=25;p.j[d]=P end
if a.Street.get().rep>=25 and q(3)==1 then P.r=t(-100,P.r-3);p.j[d]=P end
if P.r~=0 and(P.hush or 0)<v()and q(6)==1 then
if(P.paid or 0)>v()or P.r>=25 then cF(d,P,true)elseif P.r<=-25 then cF(d,P,false)end end
end
function h.news()if p.last and v()-p.last.d<7 then return b('–ì: ')..p.last.s end end
c.reg('owner',{reset=function()p=aP();h.at,h.sum,h.line=nil,nil,nil end,week_end=aE,extra=function()return p end,setExtra=function(s)p=aP();for f,G in pairs(s or{})do p[f]=G end end,
deal_cards=function(ax)local d=o.S(a.hero);local C=d and o.Cities()[d];if not C or C.ghost then return end
ax[#ax+1]={b('˙—äO]ZFRFs'),a.go('ads')}local l=h.reporter(d);if l then ax[#ax+1]={b('–ñ: ')..l.name,function()h.line=nil;a.screen='press_man'end}end
end,screens={owner=ay,bid=fj,ads=fi,press_man=fp},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,as=a.L,a.roll
local o,aj,aL,S,a3=a.World,a.Civic,a.Items,a.Town,a.Biz
local function D(G)return b(G[1],G[2])end
local b9=36
local X={pick=nil}a.Ward=X
local dn={{'˘'},{''},{' '},{''}}local eS={{'–†'},{'–õ'},{'–ì'},{'˜'},{'–ëˆ'},{'˝'}}
local eQ={{'˜'},{'–ó'},{'ı'},{'˛'},{'¿'},{'˙'}}local er={{'ı¡'},{'¿'},{'–ú˘'},{'˜'},{'–Æ'},{'–Ø'}}
function X.count(d)return S.districts(o.Cities()[d])end
local function b_(d,H)local k=X.count(d)if k<2 then return 0 end
local J=as(d*37,981,100)<=45 and 1 or 1+as(d*41,982,k-1)local r=as(d*43,983,k-1)local i=(J+r-1)%k+1
return H==J and 1 or H==i and-1 or 0
end
function X.name(d,H)local k=X.count(d)if k<2 then return b('˝')end
if H==1 then return b('–¶')end
local J=b_(d,H)local f_=J>0 and eS or J<0 and eQ or er
return D(f_[(as(d*47,984,6)+H)%6+1])end
function X.kind(H)return D(dn[H]or dn[4])end
function X.of(n)return Q((n-1)/b9)+1 end
function X.base(d,H)local C=o.Cities()[d]local f0=C.d and C.d.poor and C.d.poor/t(1,C.d.pop or 1)or 0.3
local G=4.2+(C.class or 1)*0.6-f0*3+b_(d,H)*3+as(d*53+H,985,3)-2
return K(A(G),1,10)end
function X.shift(d,H)return b_(d,H)*3 end
local d1={}function X.info(...)return(c.F[8001]or c.cold(8001,function()return X,b9,S,o,K,t,d1,I,A end))(...)end
function X.word(B)return B>=9 and b(' ')or B>=7 and b('')or B>=5 and b('=ŒE‡QS')or B>=3 and b('')or b('ˇ')end
function X.land(d,n)local H=X.of(n);return(0.7+0.06*X.base(d,H))*(H==1 and X.count(d)>1 and 1.1 or 1)end
local function ce(F)for n,g in pairs(S.own[F.cid]or{})do if g.f==F.id and g.k=='firm'then return n end end
end
function X.firm(F)if not F.id then return F.d or 1 end
local n=ce(F)if not n then S.settle(F.cid);n=ce(F)end
return K(n and X.of(n)or 1,1,X.count(F.cid))
end
function X.trade(F)local H=X.firm(F);local n=F.id and ce(F)return(0.8+0.04*X.info(F.cid,H).wealth)*(n and 1+(S.address(F.cid,n)-1)/3 or 1)end
function X.raid(...)return(c.F[8002]or c.cold(8002,function()return X,a,o end))(...)end
function X.open(d,bT,H)local ae,F
if bT==6 and a.Under then ae,F=a.Under.openBookie(d,false,a3.start(6))else ae,F=a3.openNew(d,bT,a3.start(bT))end
if not ae then return false,F end
a.Power.settle(a3.firms[#a3.firms],{d=H})return true
end
function X.moveCost(F)return t(20,A(a3.FORMATS[F.fmt][4]*0.25))end
function X.move(...)return(c.F[8003]or c.cold(8003,function()return c,X,b,S,a,ce end))(...)end
local function bh()for k,F in ipairs(a3.firms)do if X.pick and F.id==X.pick.id then return F,k end end end
local function fr(...)return(c.F[8004]or c.cold(8004,function()return a3,X,b,a,o,bh end))(...)end
function X.choose(bT)X.pick={fmt=bT};a.screen='shady'end
function X.risk(F)X.pick={id=F.id};a.screen='shady'end
local function fV(g)if g.t=='own'then return g.o.k=='m'and 3 or(g.o.k=='lot'or g.o.k=='clear')and 99 or 1 end
if g.t=='obj'then return aj.private(g.k)and 4 or 2 end
if g.t=='house'then return 5 end
if g.t=='free'or g.t=='wood'or g.t=='field'or g.t=='ruin'then return 99 end
return 2
end
function X.list(d,H)local aR,ar=S.plan(d),{}for n=(H-1)*b9+1,I(aR.n,H*b9)do
local r=fV(aR[n])if r<99 then ar[#ar+1]={i=n,s=r,c=aR[n].c or 0,k=aR[n].k or 0}end
end
table.sort(ar,function(m,M)if m.s~=M.s then return m.s<M.s end;if m.k~=M.k then return m.k<M.k end;if m.c~=M.c then return m.c>M.c end;return m.i<M.i end)return ar
end
local function bE(...)return(c.F[8005]or c.cold(8005,function()return b,S,a end))(...)end
local function fs(...)return(c.F[8006]or c.cold(8006,function()return X,b,S,a,o,bE end))(...)end
function X.show(d,H)S.cid=d;a.open('wards',H or 1)end
c.reg('ward',{reset=function()X.pick,d1=nil,{}end,screens={wards=fs,shady=fr}})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,as=a.L,a.roll
local o,af,x,aN=a.World,a.Hero,a.Scene,a.Week
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local ak={{{'˛—Ñ'},160,26,1,0,{{'¿  '},{'˙=i[N'},{'˛—ÑCAHÕ'},{'–† '}},9},{{'¿'},90,15,1,0,{{'˛eS[DhS'},{'–ó'},{'–ëT¡‹U‡'},{'¿ESC J'}},2},
{{'–ì˘'},700,92,2,0,{{'˝¡  '},{'˜sÕCZQ'},{'¯ZLBPZ'},{'˝[ZÒHœÕ'}},9},{{'˛'},900,120,2,1908,{{'˛'},{'˝NBE’j'},{'¿ '},{'˜ÎË[V'}},23},
{{'˜ '},520,70,2,0,{{'–ìeÁCU‡'},{'–†ZÒ^uHYOs'},{'–¶@iAw—äO'},{'–§'}},15},{{'¿'},600,80,1,0,{{'–úRIAL’'},{'–úYEEN'},{'–õy‹Á'},{'¿BAKÁ'}},19},
{{'–§'},350,48,1,0,{{'˛€—ÑRIA'},{'–ú  '},{'–Ø  ¡'},{'–¶'}},8},{{'–†'},1100,142,3,0,{{'–úp√C@ˆ'},{'˜·N[À'},{'–úËA·˘'},{'˙=i[RU ˆ'}},20},
{{'¿'},140,23,1,0,{{'–ß¡ '},{'–ë  ˆ'},{'–¢pWBqÎ'},{'¿  '}},20},{{'˛—Ñ'},240,37,2,0,{{'˛Á*AÓDH'},{'˜ YZ‹V'},{'˛—Ñ  '},{'–ì '}},20},
{{'–ú'},320,45,1,0,{{'–•F„FÁ'},{'˙  '},{'ı¡  '},{'¿XAA◊‡'}},9},{{'–ë-˘'},1900,225,3,1925,{{'–êœQiA&h'},{'˜NUCwˇ∆…'},{'–ò@LiAL¡OÁ'},{'–úRÁC—ÑFEZQ'}},11},
}local p={l={}}local h={}a.Serv=h
h.KIND=ak
function h.list()return p.l end
local function b4(w,g)return(as(w.c*13+w.k*7,861+a.year*12+a.current(),4)+g*(w.c%2==0 and 1 or 3))%4 end
local function d3(w)local k=0;for L,s in ipairs(p.l)do if s~=w and s.k==w.k and s.c~=w.c then k=k+1 end end;return k end
function h.cost(w)return A(ak[w.k][2]*0.6*w.v)end
function h.week(...)return(c.F[8007]or c.cold(8007,function()return af,ak,a,o,q,I,d3,A,b4 end))(...)end
function h.open(...)return(c.F[8008]or c.cold(8008,function()return c,ak,b,p,D,a,o end))(...)end
function h.stand(...)return(c.F[8009]or c.cold(8009,function()return c,ak,b,D,a,o,aN,I,v,b4 end))(...)end
local function cK()return p.l[p.who or 1]end
local function f4(k)local w=cK();if w then w.r=K(w.r+k,5,100)end end
x.ext.hrep=function(L,G)f4(G);return b('˝wHC[q=O[')..(G>0 and'+'or'')..G..'.'end
x.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return x end)local dm={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aE(i,ad)if not i.alive then return end
local ah=0
for f=#p.l,1,-1 do local w=p.l[f]local m,M=h.week(w);w.last=m-M;ah=ah+m-M
w.same=(w.was==w.o)and I(5,(w.same or 0)+0.5)or 0;w.was=w.o
local cS=b4(w,w.o)w.r=K(w.r+({-2,0,1,2})[cS+1],5,(o.S(a.hero)==w.c or w.m)and 100 or t(45,w.r-2))if w.m and w.r<80 and q(3)==1 then local aO=1;for g=2,4 do if b4(w,g)>b4(w,aO)then aO=g end end;if q(3)>1 then w.o=aO end end
end
if ah>250 then ah=ah-A((ah-250)*0.35)end
p.sum=ah
if ah>=0 then i.cash=i.cash+ah;if ad and ah>0 then ad.earned=(ad.earned or 0)+ah end
else
local aQ=-ah
if i.cash>=aQ then i.cash=i.cash-aQ
else i.cash=0;local B=1;for f,w in ipairs(p.l)do if(w.last or 0)<(p.l[B].last or 0)then B=f end end
local w=table.remove(p.l,B);local r=D(ak[w.k][1])..', '..o.title(o.Cities()[w.c])..b(':WsuQTFq=OCqÊŸ.');a.log(b('˜¡ '),r);if ad then ad.stopReason=r end end
end
if a.noEvents or x.q[1]or v()<(p.next or 0)then return end
for f,w in ipairs(p.l)do if w.c==o.S(a.hero)and q(4)==1 then p.who=f;p.next=v()+28;x.push(dm[q(#dm)],{c=w.c});return end end
end
local function fk(...)return(c.F[8010]or c.cold(8010,function()return ak,b,h,p,D,a,o end))(...)end
local function ay(...)return(c.F[8011]or c.cold(8011,function()return c,ak,b,h,p,D,a,o,fk,d3,A end))(...)end
c.reg('serv',{reset=function()p={l={}}end,week_end=aE,extra=function()return p end,setExtra=function(s)p=s or{};p.l=p.l or{}end,deal_cards=function(ax)ax[#ax+1]={#p.l>0 and b('‰=O]')..#p.l..b(' ¬∑W=R[')..a.dollars(p.sum or 0)or b('˙ÊI∆NFFSˆFÁd'),function()p.i,p.far=nil,nil;a.open('serv',#p.l>0 and 1 or 2)end}end,
screens={serv=ay},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,ab,x,aw,am,af,aj,a5=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local u={next=120};a.Foe=u
local eJ={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function p()return u.e or eJ end
local eO={law={{''},{'=UQR'},{'+JO‘“˘'},{''}},
trade={{''},{' '},{' ¡ '},{'˘ —Ñ'}},power={{'rIÂN'},{'+JOÌ&RBÂN'},{'j∆TRI—çN'},{'·MÂDY˘'}},
street={{''},{''},{' '},{'dd* eﬁ'}},}local eE={{'–ê'},{'ı'},{'–ì'},{'–ó'},{'–ú'},{'–†'},{'˜¡'},{'–≠'}}
local e_={{'–ê'},{'ı'},{'–ó'},{'–ò'},{'–ú'},{'–†'},{'˜'},{'–≠'}}local function cp(bq,a1)if a1==nil then a1=q(3)==1 end
bq=bq or aj.mayor({originId=400+q(900)}):match('%S+$')or'–û—Ä–ª–æ–≤'
return D((a1 and e_ or eE)[q(8)])..' '..(a1 and a.Family and a.Family.surname(bq,true)or bq),a1
end
u.somebody=cp
function u.title(j)j=j or p();return D(eO[j.p][j.r])end
function u.age(j)return a.year-(j or p()).by end
function u.alive()return u.e and not u.e.st end
local function e6(r)return(r:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function c4(r)local j=u.e;if not j then return end;j.hist[#j.hist+1]={a.year,r};if#j.hist>6 then table.remove(j.hist,1)end end
local function aV(k)local j=p();j.h=K(j.h+k,0,100);return k<0 and b('ıNB‡…V.')or b('ı .')end
x.ext.hate=function(L,G)return aV(G)end
local function aQ(i,k)if i.cash<k then a.err=b('¯CQ @Œ:WÏÿ')..a.dollars(k);return true end end
local function cH(i,bo,bY)return t(bY,I(A(i.cash*bo),50000))end
local function aX(n,bP)return q(100)<=K(bP+((a.person.stats or{})[n]or 5)*6,8,92)end
local function bh()for L,F in ipairs(a.Biz and a.Biz.firms or{})do if not F.illegal and not F.conserved then return F end end end
local function bS(k)local e=o.S(a.hero);if e then am.addFame(e,k)end end
local eZ={post={'ıjz‡JŸI∆F&eE{È|+} {J|J} Xj.'},till={'ıPRFSÌ{È|+} L¡M@A Ï*SFA≈”YJ.'},
share={'ıiKUÛYˆ MN@dG–≠t{È|+} {qKO|qKO◊}.'},cards={'ıiqÛBS€Õ DYZP¡Ft {Œ|¡} Ó.'},
truth={'ıAKSqO[&N~A{Œ|¡} B¡À.'},lie={'ı^YÛ^FABLINBOt≈&V~.'},shop={'ıCRENp~E{Œ|¡} ◊À.'},
love={'ıP∆C s RUZF&eE{È|+} {ˆ~|ˆ~}.'},blood={'ıNB‡JfIE+=D.'},}local function c0(m,i,w,aH,bq,b_)local e=o.S(a.hero)or a.person.home
u.e={n=m.n,f=m.f and true or false,by=a.year-K(af.age(a.person)-4+q(9),17,60),p=i,r=b_ or 1,h=w,why=aH,b=v(),d=0,c=e,hist={}}u.next=v()+150+q(120)a.Past.add(b('¯ : ')..m.n..'.',true)return b('–£Pf‘~ÃPNG˙ ND¡M∆CPj]˚˝R¸F˚ıN¸.')
end
u.make=c0
local function fx(m)local e=a5.addContact(m.n,b('DHC+ZDœ'),o.S(a.hero)or 1,35);u.next=v()+300+q(200);return e.name..b(' LIP +Z.')end
x.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return u,b,x,a,cH,q,bS,bh,fx,c0,t,I,v,cp,aX end)local function fI(i,k)k=I(t(0,i.cash),k);i.cash=i.cash-k;return b('¿&Lÿ')..a.dollars(k)..'.'end
x.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return u,af,b,ab,aw,am,p,x,a,o,cH,K,q,bS,bh,Q,aV,fI,t,I,aQ,v,A,aX end)function u.burn()local F=bh();if F then F.cond=t(1,F.cond-3);return end
local w=a.Items.ownedHome[o.S(a.hero)or 0];if w then w.cond=t(1,(w.cond or 8)-3)end
end
function u.gone(gd)local j=u.e;if not j then return end;j.st=gd;j.end_=v();u.next=v()+1500+q(1200)end
function u.peace(i,cW)local j=u.e;if not j then return b('–ú.')end
j.h=0;u.gone(cW and'kin'or'peace');u.ally=v()+200
a5.addContact(j.n,cW and b('')or u.title(j),o.S(a.hero)or j.c,50)i.stress=t(0,(i.stress or 0)-20)a.Past.add((cW and b('ıN DJ H¡]')or b('¿Z~rIKCYPN]'))..j.n..'.',true)
return b('ıNB√~fG–¢LIPf ∆IYO‹wy=O.')end
local function au(f,m)local j=p();m=m or{};m.n,m.f,m.c=m.n or j.n,m.f==nil and j.f or m.f,o.S(a.hero);return x.push(f,m)end
local function c3(bo,bY)local k=cH(a.person,bo,bY);return{m=a.dollars(k),v=k}end
function u.meet()local ac={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ac[#ac+1]='fo_post';ac[#ac+1]='fo_post'end
if bh()then ac[#ac+1]='fo_shop';ac[#ac+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ac[#ac+1]='fo_love'end
local k,F=cp()if x.push(ac[q(#ac)],{n=k,f=F,c=o.S(a.hero)})then u.next=v()+260+q(200)end
end
function u.options(...)return(c.F[8012]or c.cold(8012,function()return am,p,a,o,bh end))(...)end
function u.act()local j,i=u.e,a.person
u.next=v()+280+q(220)-j.h
local ch;for n,f in ipairs(a.Family and a.Family.kids or{})do if not j.kin and a.Family.kidAge(f)>=19 and not f.away then ch=n end end
if ch and q(3)==1 then j.kin=1;return au('fo_kin',{m=a.Family.kids[ch].n,k=ch})end
if j.h<=18 then return au('fo_peace')end
if j.r==4 and j.h>=60 and v()-j.b>=4000 and not j.fin then j.fin=1;j.used={};return au('fo_end')end
if j.weak then j.weak=nil;return au('fo_down',c3(0.08,12))end
local ac,br={},j.used or{};j.used=br
for L,f in ipairs(u.options())do if(br[f]or 0)<3 then ac[#ac+1]=f end end
if not ac[1]then j.used={};u.next=v()+700+q(400);return au(j.h>=50 and'fo_end'or'fo_peace')end
local f=ac[q(#ac)]br[f]=(br[f]or 0)+1;j.last=f;c4(D(x.defs[f].t))
local s=(f=='fo_fine'or f=='fo_permit')and c3(0.03,8)or f=='fo_master'and c3(0.05,20)or nil
return au(f,s)end
local function aE(i)local d=o.S(a.hero)if not i.alive or a.noEvents or not d or x.q[1]or(ab.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local j=u.e
if u.heir and v()>=u.heir[3]and not u.alive()then
local w=u.heir;u.heir=nil;local k,F=cp(w[1]:match('%S+$'),false)c0({n=k,f=F},w[2],45,'blood',nil,2);u.e.by=a.year-26
au('fo_news',{m=u.title()});return
end
if not j or j.st then
if j and(j.st=='peace'or j.st=='kin')and v()>=(u.ally or 0)and q(4)==1 then u.ally=v()+700+q(500);au('fo_ally');return end
if v()>=u.next and af.age(i)>=18 and af.age(i)<68 then u.meet()end
return
end
if(j.away or 0)>v()or(j.quiet or 0)>v()then return end
local e=a.Mayor and a.Mayor.camp
if e and e.cid==d and j.p=='power'and j.voted~=e.day then j.voted=e.day;au('fo_vote');return end
if j.news then j.news=nil;if au('fo_news',{m=u.title()})then return end end
if v()>=u.next and o.C(a.hero)==(o.Cities()[j.c]or{}).country then u.act()end
end
local function gy()local j=u.e
if not j or j.st=='dead'or j.st=='shot'then return end
local m=u.age(j)if m>58 and q(100)<=(m-57)*1.3 then local fu=not j.st;u.gone('dead');a.Past.add(b('–£L DÊPN]')..j.n..'.',true);if fu then au('fo_dead',{m=u.title(j)})end;return end
if j.st or(j.away or 0)>v()then return end
if j.r<4 and q(100)<=30 then j.r=j.r+1;if j.r>(j.top or 1)then j.top=j.r;j.news=1 end;a.log(b('ı'),j.n..b(':  ')..u.title(j)..'.');c4(b('¯U[YdD]')..u.title(j))
elseif q(100)<=12 then j.weak=1;j.r=t(1,j.r-1)end
j.h=t(0,j.h-1)end
local c1=ab.mercy
function ab.mercy(O)local k,aH=c1(O);local j=u.e
if j and j.p=='law'and j.r>=3 and j.st~='dead'and j.st~='shot'and(o.Cities()[j.c]or{}).country==O.country then k=j.st and k+12 or(j.away or 0)<=v()and A(k*0.6)or k end
return k,aH
end
local function a0()return t(12,A(a.person.cash*0.02))*p().r end
u.DO={{{'¿»oNUp'},function(j)return K(38+a.person.stats[5]*5-Q(j.h/2),5,90)end,nil,function(i,j,ae)return ae and b('–ìUp~AEqÊG¯ANWChƒ“.')..' '..aV(-16)or b('¿L÷Cy⁄IƒMEe.')..' '..aV(5)end},
{{'˜wNIZ”Q'},function()return K(40+a.person.stats[4]*5,20,92)end,a0,function(i,j,ae)local k=ae and 18+q(14)or 4;j.d=I(100,j.d+k);return(ae and b('¯¡[RU^uj⁄ˆ‹¡d*O.')or b('˙ .'))..b(' ˛ +')..k..'.'end},
{{'˙»Z”MÂV'},function()return 100 end,nil,function(i,j)j.d=j.d-40;j.r=t(1,j.r-1);bS(4);return b('ıyIe TJPÔN‘LzYdD.')..' '..aV(14)end,40},
{{'¿Î»Z”MAKU»Õ'},function(j)return K(50+j.d/3,20,90)end,nil,function(i,j,ae)if ae then j.quiet=v()+730;return b('˝BXBfWCHƒ.')end;j.d=j.d-20;return b('¿ÀPÛ «.')..' '..aV(10)end,40},
{{'¿L=»ÀuHÀH«'},function(j)return K(30+Q(j.d/2),20,85)end,nil,function(i,j,ae)j.d=0;if ae then j.away=v()+1095;j.r=t(1,j.r-2);a.Past.add(b('ıN ŸÏ¡WBAX]')..j.n..'.',true);return b('–¢AXBˆÔ Ù')..' '..aV(20)end;return b('¿ËKLfIz[DYj.')..' '..aV(15)end,80},
{{'¯Ò⁄I“ÒU'},function(j)return K((aw.sneak(52))-j.r*4,10,85)end,a0,function(i,j,ae)if ae then j.r=t(1,j.r-1);return b('ıThÕFiA·˘G–ßOIMY.')..' '..aV(20)end;ab.openCase(o.S(a.hero)or 1,b('–£HiA÷QRDœ'),80,60,7);return b('–•“ÕWÛ… —Ñj~ˆ NFs ^”~G–ë .')..' '..aV(12)end},
}function u.ready()return u.alive()and v()-(p().did or-99)>=28 end
function u.doit(...)return(c.F[8013]or c.cold(8013,function()return c,u,b,D,a,o,q,aQ,c4,v end))(...)end
local function a8(j)return j.st=='dead'and b(' ')or j.st=='shot'and b('‡JÃWB‡')or j.st=='kin'and b(' ')or j.st and b(' ')
or(j.away or 0)>v()and b(' ˆ')or(j.quiet or 0)>v()and b('')or j.h>=75 and b('')or j.h>=45 and b('≈”D~')or j.h>=20 and b('')or b('KA‡')end
local function ay(...)return(c.F[8014]or c.cold(8014,function()return u,b,x,D,a,eZ,e6,Q,t,a8,v,A end))(...)end
c.reg('foe',{reset=function()u.e,u.next,u.heir,u.ally,u.say=nil,90+q(160),nil,nil,nil end,week_end=aE,year_end=gy,extra=function()return{e=u.e,n=u.next,h=u.heir,a=u.ally}end,
setExtra=function(s)u.e,u.next,u.heir,u.ally,u.say=s.e,s.n or v()+120,s.h,s.a,nil;if u.e then u.e.hist=u.e.hist or{}end end,deal_cards=function(ax)local j=u.e;if j then ax[#ax+1]={b('ı: ')..j.n..' ¬∑ '..a8(j),function()u.say=nil;a.screen='foe'end}end end,
screens={foe=ay},})
end
do
local a=c.V
local Q,I,t,A,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,ab,x,am,af,a5=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local q=x.dice
local function v()return a.elapsed or 0 end
local V={due={},next=150,sown={},n=0};a.Echo=V
local function aX(n,bP)return q(100)<=K(bP+((a.person.stats or{})[n]or 5)*6,8,92)end
local function aQ(i,k)if i.cash<k then a.err=b('¯CQ @Œ:WÏÿ')..a.dollars(k);return true end end
local function bo(i,bZ,bY)return t(bY,I(A(i.cash*bZ),60000))end
local function fy(i,k)i.cash=i.cash+k;return a.dollars(k)end
local function bS(k)local e=o.S(a.hero);if e then am.addFame(e,k)end end
local function f1(f)local P=a.Jobs.current;if not P then return''end
P.basePay=t(4,A((P.basePay or P.weeklyPay)*f));P.weeklyPay=t(4,a.Jobs.effectivePay(a.person,P.basePay,P.craftId or 3))return b('–ñJUÒCLI')..a.dollars(P.weeklyPay)..b('PW=Rˆ.')end
local function fX(m,c9,cO,gq)a5.addContact(m.n,b(c9,cO),o.S(a.hero)or 1,gq or 40);return m.n..b(' LIP +Z.')end
local function e7(c9,cO,cR,bR,cd)ab.openCase(o.S(a.hero)or 1,b(c9,cO),cR,bR,cd or 14);return b('–ë .')end
local df={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}V.BACK=df
function V.remember(W,aB,F)local M=df[W]if not M or#V.due>=24 then return false end
for L,j in ipairs(V.due)do if j.k==M[1]then return false end end
if V.sown[M[1]]then return false end
if M[4]~=nil then F=M[4]end
if not aB or F==nil or M[4]~=nil then aB,F=a.Foe.somebody(nil,F)end
local z=M[2]+q(M[3]-M[2]+1)-1
V.due[#V.due+1]={k=M[1],d=v()+z*365+q(300),y=a.year,n=aB,f=F and true or false,j=M.job and 1 or nil}return true
end
local fa=x.choose
function x.choose(n)local j=x.q[1]local ae=fa(n)if ae and j then
j.i=n;V.remember(j.k..n,type(j.a.n)=='string'and j.a.n~=''and j.a.f~=nil and j.a.n or nil,j.a.f)
if a.Habit then a.Habit.scene(j,n)end
end
return ae
end
x.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',201,function()return V,af,b,ab,x,a,e7,q,bS,fy,t,I,aQ,fX,f1,A,bo,aX end)local eT={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function aE(i)local d=o.S(a.hero)if not i.alive or a.noEvents or not d or x.q[1]or(ab.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local e=a.Mayor and a.Mayor.camp
if e and V.voted~=e.day then
V.voted=e.day
local p=a.Street and a.Street.get and a.Street.get()local ac={}if(a.Mayor.took or 0)>0 then ac[#ac+1]='ec_ledger'end
if p and(p.rep or 0)>=6 or i.traits and i.traits.record then ac[#ac+1]='ec_theft'end
if ac[1]then local k,F=a.Foe.somebody();if x.push(ac[q(#ac)],{n=k,f=F,c=d})then return end end
end
for n,j in ipairs(V.due)do
if v()>=j.d then
if j.j and not a.Jobs.current then j.d=v()+180;j.w=(j.w or 0)+1;if j.w>12 then table.remove(V.due,n)end;return end
V.f=j.f
if x.push(j.k,{n=j.n,f=j.f,c=d,m=tostring(j.y)})then
table.remove(V.due,n);V.sown[j.k]=1;V.n=V.n+1
a.Past.add(x.say(x.defs[j.k].t,{})..b(':PLƒ[')..j.y..b(' .'),true)end
return
end
end
if V.doc and v()>=(V.docDay or 0)then
V.docDay=v()+365
if i.health<85 or(i.illness or 0)>0 then i.illness=0;af.heal(i,20);a.log(b('–ó'),V.doc..b('PJPf^jFŸ&R‹÷~G–ëyQd.'))end
end
if v()>=V.next then
V.next=v()+260+q(300)local dB,ac=af.age(i),{}for L,r in ipairs(eT)do if not V.sown[r[1]]and dB>=r[2]and dB<=r[3]then ac[#ac+1]=r[1]end end
local f=ac[1]and ac[q(#ac)]if f then local k,F=a.Foe.somebody();if x.push(f,{n=k,f=F,c=d})then V.sown[f]=1 end end
end
end
c.reg('echo',{reset=function()V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted={},80+q(200),{},0,nil,nil,nil end,week_end=aE,extra=function()return{d=V.due,n=V.next,s=V.sown,k=V.n,o=V.doc,p=V.docDay,v=V.voted}end,setExtra=function(s)V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted=s.d or{},s.n or v()+100,s.s or{},s.k or 0,s.o,s.p,s.v end,
})
end
do
local a=c.V
local I,t,A,K=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,x,af,bc=a.World,a.Scene,a.Hero,a.Jobs
local q=x.dice
local function D(G)return b(G[1],G[2])end
local function v()return a.elapsed or 0 end
local y={on={},seen={},no={},lines={}};a.Habit=y
local eY=3
local be={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for f=2,13 do be['fc_'..f]=2 end
for L,f in ipairs(x.names())do if f:match('^q_')or f:match('^d_')then be[f]=be[f]or 2 end end
y.ROUTINE=be
local e0={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function W(j)return j.k=='trip_offer'and'trip_offer:'..j.a.k or j.k=='trip_end'and'trip_end:'..(j.a.g or 1)or j.k end
local function aD(r)y.lines[#y.lines+1]={v(),r};if#y.lines>8 then table.remove(y.lines,1)end end
local function bB(r)return(r:gsub(' ¬∑ .*$',''))end
function y.did(f,n,aS,bk,gk)if y.off or y.no[f]or y.on[f]then return false end
local r=y.seen[f]if r and r[1]==n then r[2]=r[2]+1 else r={n,1};y.seen[f]=r end
if r[2]<(gk or eY)then return false end
y.on[f]={n,aS,bB(bk)};y.seen[f]=nil;a.dirty=true
return true
end
local du={'˝JC—çtVÃ^jFXd*DH√P TC=RG˙O]˚˝R¸F˚¿h÷Á¸.'}local function ed(j,n)return be[j.k]and not(j.k=='hand_call'and n==1)and not(j.k:match('^care_')and n==#x.options(j))end
function y.scene(j,n)if y.busy or not ed(j,n)then return end
local g=x.options(j)[n]if y.did(W(j),n,x.say(x.defs[j.k].t,j.a),g and x.say(g[1],j.a)or'',be[j.k])then j.r=j.r..'\n'..D(du)end
end
function y.button(j,z)if y.off or not j.i or not ed(j,j.i)or y.on[W(j)]then return end
local f,r=W(j),x.options(j)[j.i]if not r then return end
a.btn(8,I(z,640),464,54,b('ı=I»·ÌF’P”'),function()c.tx(function()y.no[f]=nil;y.on[f]={j.i,x.say(x.defs[j.k].t,j.a),bB(x.say(r[1],j.a))};y.seen[f]=nil;j.r=j.r..'\n'..D(du);return true end)
end)end
function y.trip(...)return(c.F[8015]or c.cold(8015,function()return af,bc,b,a,o,K,q,t,A end))(...)end
local au=x.push
local function f9(...)return(c.F[8016]or c.cold(8016,function()return y,x,a,aD end))(...)end
function x.push(f,m)local w=not y.off and be[f]and y.on[W({k=f,a=m or{}})]if not w or y.busy then return au(f,m)end
local k=#x.q
if not au(f,m)then return false end
local j=x.q[k+1]if not j then return true end
if f=='trip_offer'and w[1]<=2 then local r=y.trip(j.a,w[1]==2);if r then table.remove(x.q,k+1);aD(r);a.log(b('˛ZÒHS'),r)end
else table.remove(x.q,k+1);if not f9(j,w)then table.insert(x.q,k+1,j)end end
return true
end
local gb=bc.workShift
function bc.workShift(gi)local m,M=gb(gi)local _=bc.pendingEvent
if _ then
_.key='shift:'..(bc.lastEventIdx or 0)local w=not y.off and y.on[_.key];local g=w and _.opts[w[1]]if g then
local cP=a.err
if g[2]then g[2]()end
bc.pendingEvent=nil;a.err=cP;aD(_.title..': '..a.lower(w[3]))end
end
return m,M
end
local f5=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bU)local _=bc.pendingEvent
if _ and _.key then for n,g in ipairs(_.opts)do if g[2]==bU and bU then
if y.did(_.key,n,_.title,g[1]:gsub(' %(.*$',''))then aD(_.title..b(']JCVÃ^j'))end
end end end
return f5(bU)end
local gc=a.Events.spawn
function a.Events.spawn(az,d)local _=gc(az,d)local w=not y.off and y.on['world:'..az]
if w and a.Events.pending==_ and _ then
local f=a.Events.KINDS[az];local g=f.o[w[1]];local cP=a.err
if g and g[2]and g[2](a.person,{cid=_.cid or _.seen or o.S(a.hero)or 1,left=_.left})==false then g=f.o[#f.o];if g[2]then g=nil end;w={0,'',g and D(g[1])or''}elseif g then g={g[1]}end
if g and(not g[2]or g[2](a.person,{cid=_.cid or _.seen or o.S(a.hero)or 1,left=_.left})~=false)then a.Events.pending=nil;aD(D(f.t)..': '..a.lower(w[3]))end
a.err=cP
end
return _
end
function y.world(az,n)if not e0[az]then return end
local f=a.Events.KINDS[az]
if y.did('world:'..az,n,D(f.t),(D(f.o[n][1]):gsub(' %(.*$','')))then aD(D(f.t)..b(']JCVÃ^j'))end
end
function y.friend(ec,n,bk)local r=b('¿ ')..': '..D(a.Social.ASKS[ec])
if y.did('friend:'..ec,n,r,(bk:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then aD(r..b(']JCVÃ^j'))end
end
function y.settleFriend()local J=a.Social.pendingReq;local w=not y.off and J and y.on['friend:'..J.tpl]
if not w then return false end
local aB=J.name
if not a.Social.settle(w[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
aD(aB..', '..D(a.Social.ASKS[J.tpl])..': '..a.lower(w[3]));return true
end
function y.line()local r={}for L,s in ipairs(y.lines)do if v()-s[1]<=8 then r[#r+1]=s[2]end end
y.lines={}return r[1]and b('˛ÌwdG')..table.concat(r,'; ')..'.'or nil
end
local function ar()local a2={};for f,w in pairs(y.on)do a2[#a2+1]={f,w}end;table.sort(a2,function(m,M)return m[1]<M[1]end);return a2 end
local function ay(...)return(c.F[8017]or c.cold(8017,function()return c,y,b,a,ar end))(...)end
c.reg('habit',{reset=function()y.on,y.seen,y.no,y.lines,y.busy,y.off={},{},{},{},nil,nil end,extra=function()return{o=y.on,s=y.seen,n=y.no,x=y.off and 1 or nil}end,setExtra=function(s)y.on,y.seen,y.no,y.lines=s.o or{},s.s or{},s.n or{},{};y.off=s.x==1 or nil end,
deal_cards=function(ax)local k=#ar();if k>0 or y.off then ax[#ax+1]={y.off and b('¿h÷A÷ˆ@')or b('¿h÷Á]VÃ^jE›')..k,a.go('habits')}end end,screens={habits=ay},})
end

end