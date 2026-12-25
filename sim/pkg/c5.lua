return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,J,y,E,s,I,aM,bg=a.L,a.W,a.Town,a.Hero,a.U,a.Map,a.Road,a.hash
local U,at=a.Check,s.screens
local aT={}a.Wild=aT
local function G(f)return a.T(f)end
local function aJ(l)a.note(l);return false end
local bh=zCc(7448);
local nJ=zCc(7449);
aT.here=bh
local s4={p=75,a=75,f=90,h=105,H=115,m=150}local ns={p={'2BW','2BW'},a={'2BX','2BX'},f={'0DB','0DB'},h={'0DC','0DC'},H={'0DD','0DD'},m={'0DE','0DE'}}
local hx=zCc(7450);
local an=zCc(7451);
local i8=zCc(7452);
local ec=zCc(7453);
local mN={} zZz.mN0=mN;a.on('clear',function()zZz.mN0={}end)aT.path=zCc(7454);
local nx=a.data(1430,10,10,nil)aT.spot=zCc(7455);
aT.found=zCc(7456);
aT.spotName=zCc(7457);
local ld=zCc(7458);
local hu=zCc(7459);
local Dz={{'2Bs','2Bs'},{'2Bt','2Bt'},{'2Bu','2Bu'},{'2Bv','2Bv'},{'2Bw','2Bw'},{'2Bx','2Bx'}}
local kZ=zCc(7460);
local nh=a.data(1440,10,10,nil)local ax=zCc(7461);
aT.acts=zCc(7462);
aT.act=zCc(7463);
local ma=a.data(1450,20,20,nil)local gx=zCc(7464);
aT.pick=zCc(7465);
local zZ=zCc(7466);
aT.answer=zCc(7467);
local cb=zCc(7468);
function aT.far(j)local B,k=cb(j);return k end
aT.start=zCc(7469);
aT.aim=zCc(7470);
aT.back=zCc(7471);
local gM=zCc(7472);
local bL=zCc(7473);
aT.walk=zCc(7474);
aT.stay=zCc(7475);
aT.rest=zCc(7476);
local w5={{'2EY','2EY'},{'2EZ','2EZ'},{'2Ea','2Ea'},
{'2Eb','2Eb'}}aT.night=zCc(7477);
local ce=zCc(7478);
aT.name=zCc(7479);
local hQ=zCc(7480);
local jL=at.way
at.way=zCc(7481)
at.wild=zCc(7482)

Sim.coldEnv[7467]=function()return Dz,E,G,I,J,U,a,aJ,aM,aT,an,ax,bL,bg,bh,cb,ce,d,ec,gM,gx,hQ,hu,hx,i8,jL,kZ,ld,ma,nJ,nh,ns,nx,s,s4,w5,y,zZ,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,ag,ab,aj,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local at,V,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local oX={}a.Ties=oX
local G=zCc(3653);
local function ai(k)return a.rnd(k)end
local function S()return a.st.hero end
local function _()return a.st.day end
local ak=a.data(1470,48,48,nil)local function l6()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=c end
return c
end
local function g_(g)for B,f in ipairs(S().pp)do if f.lt==g then return f end end end
local function fw(h)return h and not h.st and h end
local function qN(h)return a.year()-h.by end
local b0=zCc(3654);
local cS=zCc(4916);
local bs=zCc(4111);
local m3=zCc(4917);
local T=zCc(4918);
local eN=zCc(4919);
local kX=zCc(7483);
local e2=zCc(2569);
local Am=zCc(7484);
local d4=E.boss
local nH=zCc(3655);
local o6=a.People.cases
local aJ=zCc(3650);
local a9=zCc(3651);
local c5=zCc(4920);
local b3=zCc(4921);
local sD=zCc(3656);
local dP=zCc(7485);
local function bf(k)a.Self.fame(S().town,k)end
local zh=zCc(7486);
local cb=zCc(4922);
local qT,Aw,rl,rm
local dI=zCc(4923);
local mn=zCc(3657);
qT=zCc(4924);
Aw=zCc(7487);
rl=zCc(7488);
rm=zCc(7489);
oX.act=zCc(4925);
local function a7(i)return ak:get(i.key)end
local D,pm={},nil
for j=1,3 do
D[j]={function(i)local p=a7(i).o[j]local l=aJ(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end,function(i)pm=i.key<28;local n=dI(a7(i).o[j],i,pm);local h=n and l6()[pm and'e'or'f'];if h and h.hist then h.last=i.key end;return n end,
can=function(i)local p=a7(i).o[j];local l=p.pay and sD(p,i);if l and S().cash<l then return dP(l)end end}end
local eJ={t=function(i)return G(a7(i).t)end,x=function(i)return aJ(a7(i).x,i)end,o=D,who=zCc(4926)}
aj.def('tie3',eJ)aj.def('tie2',setmetatable({o={D[1],D[2]}},{__index=eJ}))local aQ=zCc(2570);
oX.push=aQ
local ad=zCc(7490);
local G1=zCc(7491);
local I0=zCc(2571);
local I3=zCc(2572);
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or aj.waiting()>0 then return end
local c=l6()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local x,f=fw(c.f),g_('f')if not b.jail then if not I0(c,b)then I3(c,b)end
elseif x and f and f.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;bs(x,ak:get(35).t);aQ(35,mn(x,f))end
end)a.on('year',zCc(7492))a.on('begin',zCc(3879))local kz=y.yield
y.yield=zCc(7493);
local G_=a.Law.open
a.Law.open=zCc(7494);
local ds=zCc(3658);
local kU=zCc(7495);
local Ap=zCc(3652);
at.foe=function()return Ap('e')end
at.friend=function()return Ap('f')end
s.dealsMore[#s.dealsMore+1]={{'0g-','0g-'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'2MQ','2MQ'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7496)
oX.words=zCc(7497);

Sim.coldEnv[2604]=function()return E,G1,J,M,R,V,_,a,aQ,ab,ad,ag,ai,aj,ak,b0,bs,e2,eN,fw,g_,mn,nH,qN,qT,rm end
Sim.coldEnv[3628]=function()return E,G,M,P,R,S,V,_,a,a9,aJ,ab,ak,b0,d,d4,dP,ds,g_,kU,mn,nH,o6,qN,s,sD,y end
Sim.coldEnv[3884]=function()return a,ab,ai,fw,g_,nH,qN end
Sim.coldEnv[4140]=function()return a end
Sim.coldEnv[4908]=function()return Am,Aw,E,G,M,P,R,S,T,V,_,a,a9,aJ,ab,ai,ak,b0,b3,bf,bs,c5,cS,cb,d,d4,dP,e2,eN,fw,g_,l6,m3,oX,qT,rl,rm,sD,y,zh end
Sim.coldEnv[7468]=function()return Am,E,G,G_,P,S,T,V,_,a,aJ,aQ,ad,ag,ai,ak,b0,bs,cS,d,dI,ds,e2,fw,g_,kX,kz,l6,mn,qN,rl,rm,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj,ab,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local at=s.screens
local V,M,P=a.clamp,math.min,math.max
local R=40
local function cE(l)return(l:gsub('%$(%d+)',function(k)return a.money(k*R)end))end
local nl={left={}}a.End=nl
local function S()return a.st.hero end
local function cW(aa,cJ)return function()s.go(aa,cJ)end end
local bs=zCc(7498);
local function dv()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1518,49,49,nil)local function ig(aa)return a.readFile(aa)end
local cy
local function ag()if not cy then
cy=ig('simkeep.txt')or{}for B,K in ipairs({'stars','slots','worlds'})do
if type(cy[K])~='table'then cy[K]={}end
end
end
return cy
end
local n4=zCc(5184);
local rC=zCc(3338);
local pL=zCc(5178);
local vc=zCc(7499);
local ER=zCc(5179);
local rV=zCc(5180);
function nl.mark(g,w)dv().m[g]=w end
local bU=zCc(3618);
local function c2(l,d0,r)return s.wrap(l,d0,r)[1]or''end
local l_=zCc(7500);
local DE={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local go=zCc(3619);
local function gu(b0,av,aX,a_,cJ)return function()s.ask(b0,av,aX,a_,cJ,true)end end
local hR=zCc(3920);
for g in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[g]=true end
local function uq(b)local e=0;for B,w in pairs(b.fame or{})do e=P(e,w)end return e end
local Q=zCc(7501);
local bG=zCc(7502);
local sL=zCc(7503);
local ul=zCc(7504);
local kj=zCc(7505);
local Et=zCc(7506);
local EU=E.die
function E.die()EU();pcall(Et)end
local zX=zCc(7507);
local ys=zCc(3620);
local EP=zCc(7508);
local EQ=zCc(7509);
at.dares=zCc(3621)
local function tA(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function y4(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local nD=zCc(7510);
local tz=zCc(7511);
local D6=zCc(7512);
at.aims=zCc(3133)
at.obit=zCc(4400)
local oo=2 zZz.oo0=oo;
local rQ=zCc(5397);
local pb=at.dead
at.dead=zCc(7513)
local a3=zCc(7514);
local aJ=zCc(7515);
local ar=zCc(7516);
local tV=zCc(7517);
local jS='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local qF=setmetatable({t=function(i)return aJ(ak:get(i.i).t,i)end,x=function(i)return aJ(ak:get(i.i).x,i)end},{__index=zCc(7518)})for z in jS:gmatch('%S+')do aj.def(z,qF)end
local aQ=zCc(7519);
local DK={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local EF=zCc(2573);
a.on('week',zCc(2574))local uJ zZz.uJ1=uJ;
a.on('begin',zCc(3880))local Gj=J.make
J.make=zCc(7520);
local DS={14,16,8,-18,8,0,3}local f1=a.Family
local by=f1 and f1.continueAs
if by then f1.continueAs=zCc(7521); end
at.clan=zCc(3588)
local sx=zCc(5185);
local bC=zCc(5181);
at.slots=zCc(5182)
a.on('saved',function()
local q=a.st
local A=ag().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cy.slots[0]=rV()n4()end
end)a.on('forgot',function()ag().slots[0]=nil
n4()end)local zM=zCc(7522);
local IR=zCc(7523);
at.roster=zCc(4668)
at.bio=zCc(3339)
local Ik=zCc(7681);
local function fu(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
at.help=zCc(3921)
at.menu=zCc(4395)
local Ig=at.start
at.start=zCc(5398)
local k=#s.dealsMore
s.dealsMore[k+1]={{'2S5','2S5'},'aims'}s.dealsMore[k+2]={{'2Rx','2Rx'},'dares'}s.dealsMore[k+3]={{'2TP','2TP'},'clan'}
Sim.coldEnv[2605]=function()return DK,E,EF,EP,G,M,P,R,a,a3,aQ,ag,aj,ak,bs,d,dv,n4,nD,pL,tz,uq end
Sim.coldEnv[3117]=function()return D6,G,S,ak,d,dv,gu,hR,nD,tA,tz,y4 end
Sim.coldEnv[3373]=function()return G,a,ak,d,ig,rC,sL,zM end
Sim.coldEnv[3629]=function()return DE,E,EQ,G,S,a,ag,ak,bU,c2,cE,cW,d,dv,gu,hR,l_,s,ys end
Sim.coldEnv[3885]=function()return G,Ik,M,a,ag,ak,c2,cE,d,dv,fu,go,n4,pL,rC,s,y,zZz end
Sim.coldEnv[4397]=function()return E,G,a,ab,ak,c2,cW,d,dv,go,kj,l_,nl,rQ,s,sL,ul,vc,y end
Sim.coldEnv[4653]=function()return G,IR,ag,cW,d,gu,hR,rC,rQ,s,zM,zZz end
Sim.coldEnv[5165]=function()return E,ER,G,S,a,ab,ag,bC,d,gu,n4,pL,rV,s,sx,y end
Sim.coldEnv[5421]=function()return Ig,a,cW,d,rQ,s,zZz end
Sim.coldEnv[7469]=function()return DS,E,G,Gj,J,M,P,Q,R,S,V,a,a3,aJ,aj,ak,ar,bG,bU,bs,by,cE,cW,d,dv,jS,kj,nD,nl,pL,pb,rC,rQ,s,tA,tV,tz,ul,uq,vc,y,ys,zX,zZz end
Sim.coldEnv[7725]=function()return R,dv end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,ab,aj,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local V,M,P,G=a.clamp,math.min,math.max,a.T
local function S()return a.st.hero end
local function _()return a.st.day end
local ak=a.data(1567,76,76,nil)local function dv()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local bs=zCc(3125);
local aJ=zCc(4927);
local gG=zCc(7682);
local a3=zCc(7683);
local bD=zCc(3126);
local cT=zCc(7684);
local hY=zCc(4404);
local a9=zCc(7685);
local aQ,aI
local ar=zCc(4928);
local jc={}for j=1,3 do
jc[j]={function(i)return aJ(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],dv()local n,v=D[2],H.d
if n then
if not v or v.st then return''end
local Y=n[1]==0 or gG(n[1],n[2])v.q=V(v.q+(Y and n[3]or n[4]),0,100)n=ar(Y and n[5]or n[6],i)return aJ((Y or not D[4])and D[3]or D[4],i)..(n~=''and' '..n or'')..' '..aI(12)
end
n=D.c
n=ar((not n or gG(n[1],n[2])and(not n[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return n end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(n)return false
end}end
local qw={o=jc,who=function(i)return i.n and i end,
t=zCc(4929),x=zCc(4930)}aj.def('dr3',qw)aj.def('dr2',setmetatable({o={jc[1],jc[2]}},{__index=qw}))aQ=zCc(4112);
local yj=zCc(7686);
aI=zCc(7687);
a.on('week',zCc(2575))a.on('begin',zCc(3881))if a.End then table.insert(a.End.left,zCc(7688))end
local function cU(cC,h,m)return function()local n=aI(cC,h,m);if type(n)=='string'and n~=''then a.note(n)end end end
local xZ=zCc(7689);
local hZ=zCc(7690);
s.screens.dream=zCc(3623)
s.screens.opus=zCc(4405)
local gB=s.dealsMore
gB[#gB+1]={{'2d8','2d8'},'dream'}gB[#gB+1]={{'2d9','2d9'},'opus'}s.personMore[#s.personMore+1]=zCc(7691)

Sim.coldEnv[2606]=function()return E,M,P,a,a3,aI,aQ,ai,aj,ak,bD,bs,dv,hY end
Sim.coldEnv[3118]=function()return E,P,a,ai,ak end
Sim.coldEnv[3630]=function()return E,G,S,_,a,a9,aJ,ak,cU,d,dv,hZ,s,xZ,yj end
Sim.coldEnv[3886]=function()return a,ai end
Sim.coldEnv[4142]=function()return aj,ak end
Sim.coldEnv[4398]=function()return G,P,_,a,a3,ak,cU,d,dv,hY,hZ,xZ end
Sim.coldEnv[4910]=function()return E,G,J,M,S,V,_,a,a3,aJ,ab,ai,ak,bs,cT,d,dv,hY end
Sim.coldEnv[7726]=function()return E,G,J,M,P,S,V,_,a,a3,a9,aI,aQ,ab,ai,aj,ak,ar,bD,bs,cT,d,dv,hY,s,y,yj end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,ab=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local at,V,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local G=zCc(3626);
local function S()return a.st.hero end
local function ai(k)return a.rnd(k)end
local lu=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 ag_1 ag_2 ag_3 ag_4 ag_5 ag_6 ag_7 ag_8 ag_9 ag_10 ag_11 ag_12 ag_13 ag_14 ag_15 ag_16 ag_17 ag_18 ag_19 ag_20 ag_21 ag_22 ag_23 ag_24 ag_25 ag_26 ag_27 ag_28 ag_29 ag_30 lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz '
local ak=a.data(1643,196,196,nil)local dW=zCc(3627);
local wP='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local um=zCc(3118);
local bA,tU
local function hH()local m=a.st and a.year()or 1900
if m~=bA then bA,tU=m,um(1);for j=2,9 do local u=um(j);if m>=u[2]then tU=u end end end
return tU
end
local l9=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local DX=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dv()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local aJ=zCc(4931);
local a3=zCc(7692);
local jx=zCc(4932);
local an=zCc(4933);
local x7=zCc(4934);
local lB=zCc(2576);
local ow=zCc(4935);
local dI=zCc(4936);
local Bt=zCc(7693);
local eT=zCc(4937);
local dt=zCc(4938);
aj.def('echo',setmetatable({t=function(i)return aJ(dW(i.k).t,i)end,x=function(i)return aJ(dW(i.k).x,i)end},{__index=zCc(4939)}))local aQ=zCc(2577);
local vQ=at.scene
at.scene=zCc(4685)
a.on('week',zCc(2578))a.on('begin',zCc(3882))
a.End.left[#a.End.left+1]=zCc(7694)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aL=h and h.cost
if aL and(type(aL)=='function'or aL>0)then
h.cost=function(c,j)local w=type(aL)=='function'and aL(c,j)or aL
return a.st and w*hH()[z=='clothes'and 5 or 4]//100 or w
end
end
end
local oJ,kz,Hh=y.wage,y.yield,a.Body.points
function y.wage(c,aL)local w=oJ(c,aL);return a.st and w*(100+hH()[3])//100 or w end
y.yield=zCc(7695);
a.Body.points=zCc(7696);
at.era=zCc(3628)
s.dealsMore[#s.dealsMore+1]={{'2yE','2yE'},'era'}
a.Echo={era=hH,push=aQ,get=dW,state=dv}a.Echo.luxury=zCc(7697);
a.on('week',zCc(2579))a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or E.age()<20 or b.cash<400*R then return end
local H=dv()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aQ('he_call',lB())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or q.day<90 then return end
local H=dv()if q.day-(H.rd or-999)<672 or ai(14)>1 then return end
local dd,cH=H.rdu or 0,(a.year()>=1965 and 8 or 0)|(a.year()>=1995 and 16 or 0)
if dd|cH==63 then if q.day-H.rd<20*336 then return end dd=0 end
dd=dd|cH
local g=ai(6)while dd>>(g-1)&1==1 do g=g%6+1 end
if aQ('rd_'..({'bell','nose','pies','mill','letters','goat'})[g]..'1',lB())then H.rd,H.rdu=q.day,dd|1<<(g-1)end
end)

Sim.coldEnv[2607]=function()return Bt,E,P,R,a,a3,aQ,ab,ai,aj,dW,dv,hH,lB,um end
Sim.coldEnv[3119]=function()return wP end
Sim.coldEnv[3631]=function()return G,a,ak,d,dW,hH,lu,s,wP end
Sim.coldEnv[3887]=function()return a end
Sim.coldEnv[4655]=function()return DX,S,a,ai,aj,dv,l9,lB,vQ end
Sim.coldEnv[4911]=function()return Bt,E,G,M,P,R,S,a,a3,aJ,ab,ai,an,d,dI,dW,dt,dv,eT,jx,lB,ow,x7,y end
Sim.coldEnv[7727]=function()return Hh,R,S,V,a,aQ,ai,d,hH,kz,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,bM=a.L,a.U,a.Hero,a.Town,a.Scene,a.Story
local aM,ag=bM.STORIES,bM.kit
local Z,aB,aw,bf,d2,cG,cT,cb,eD=ag.at,ag.pay,ag.calm,ag.fame,ag.train,ag.effect,ag.befriend,ag.near,ag.worked
local M,P,V=math.min,math.max,a.clamp
local function S()return a.st.hero end
local gb=zCc(7698);
local function bh(l,aR)l.cid=aR end
local b7=zCc(7699);
local dK=zCc(7700);
local iN=zCc(7701);
local e5=zCc(7702);
local jF=zCc(7703);
local c7=zCc(7704);
local kS=zCc(7705);
aM.other=zCc(7706)
aM.grown=zCc(7707)
aM.bench=zCc(7708)
aM.roof=zCc(7709)
aM.loan=zCc(7710)
aM.past=zCc(7711)
aM.pupil=zCc(7712)
aM.chair=zCc(7713)
aM.oppo=zCc(7714)
aM.pulse=zCc(7715)
aM.voyage=zCc(7716)
aM.memo=zCc(7717)
aM.apple=zCc(7718)
aM.share=zCc(7719)
aM.summer=zCc(7720)
local qK={35,43,50,58,65,73}local G7=zCc(7721);
local function nE()return true end
local Dj={{{'other',nE},{'loan',nE},{'grown',e5,2},{'bench',function(b)return b.job end,2},{'roof',function(b)return not(b.home and b.home.own)end,1}},{{'pulse',nE},{'pupil',function(b)return b.skill>=50 end,2},{'oppo',function()return G7('biz')end,3},
{'chair',zCc(7722),1}},{{'voyage',nE},{'memo',nE},{'apple',nE},{'summer',jF,4},{'share',zCc(7723),1}},}bM.turn=zCc(7724);
local l7=zCc(7725);
local bI=zCc(7726);
bM.later=zCc(7727);
local kF=10
local a7=zCc(2580);
a.on('week',zCc(2581))a.on('begin',function()a.st.tale=nil end)
Sim.coldEnv[2608]=function()return E,S,a,a7,aj,bM,kF,qK end
Sim.coldEnv[7728]=function()return Dj,E,M,S,V,Z,a,aB,aw,b7,bI,bM,bf,bh,c7,cG,cT,cb,d,d2,dK,e5,eD,gb,iN,jF,kS,l7,qK end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,s,E,aj=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,M,P,au,aB,bg,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local R,cj,p=40,{1,1},E.q
E.CAUSE.violence={'30A','30A'}local function q()
local l=a.st.sw
if not l then l={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=l end
return l
end
local hz=a.data(1839,16,16,nil)local w1=a.data(1855,3,3,nil)local iw=a.data(1858,10,10,nil)local lR=zCc(5414);
local rc=zCc(7728);
local pP=zCc(7729);
local fk=zCc(7730);
local eo=zCc(7731);
local b3=zCc(2582);
local pd=zCc(7732);
local nO=zCc(7733);
local jp=zCc(7734);
local hc=zCc(7735);
local ax=zCc(7736);
local DI={20,10,45,15,60}local dt=zCc(7737);
do
local f9=zCc(7738);
local mg={}for g=1,5 do mg[g]={function(i)return a.Story.sums(G(f9(i,g)[1]))end,function(i)return dt(f9(i,g)[2],i)end}end
for B,k in ipairs({2,3,5})do aj.def('sw'..k,{t=function(i)return G(iw:get(i.k).t)end,x=zCc(7739),o=table.move(mg,1,k,1,{})})end
end
local function uF(A)return G(hz:get(3)[A.n])end
local d4=zCc(7740);
local iP=zCc(7741);
local aI
local function cU(g,i)return function()local n=aI(g,i)if a.st.hero.dead then a.forget();s.home('dead')elseif n then a.note(n)end
end end
aI=zCc(7742)
local function aC(aX,g,i,ft,dy)return{'b',aX,cU(g,i),ft,dy}end
local cQ=zCc(5415);
a.on('night',function(ca)local b,l,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or aj.waiting()>0 then return end
if l.gh and v>=l.gh then l.gh=nil;return aj.push('sw3',{k=8})end
if l.vd and v>=l.vd then l.vd=nil;return aj.push('sw3',{k=9})end
local f4=7-a.Civic.scales(c).safe
if v<(l.hd or 12)or a.Towns.gone(c)or f4<=0 then return end
if b.cash>=4*R and ai(1000)<=f4*(ca=='street'and 15 or 3)//2//((l.tf and l.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;aj.push('sw5',{k=6,m=M(120*R,P(3*R,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*R and v>(l.lk or 0)and ai(1000)<=f4 then
q().hd=v+25;aj.push('sw3',{k=7,m=M(90*R,P(3*R,b.cash//5))})end
end)a.on('week',zCc(2583))local i7=zCc(5634);
local aN=zCc(7743);
s.screens.street=zCc(5416)
s.screens.under=zCc(5635)
s.dealsMore[#s.dealsMore+1]={{'32x','32x'},'street'}s.dealsMore[#s.dealsMore+1]={{'33S','33S'},'under'}s.dealsMore[#s.dealsMore+1]={{'33m','33m'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}

Sim.coldEnv[2609]=function()return E,M,P,R,a,aB,ai,aj,b3,eo,hz,iP,lR,pd end
Sim.coldEnv[5425]=function()return E,G,R,V,a,aC,aN,ah,au,bg,cQ,cj,d,d4,hz,i7,iP,lR,pP,q,rc end
Sim.coldEnv[5681]=function()return E,G,a,aC,ah,au,bg,cQ,cU,cj,d,hz,i7,q,s end
Sim.coldEnv[7729]=function()return DI,E,G,M,P,R,V,a,aB,ah,ai,aj,au,ax,b3,bg,cU,cj,d,d4,dt,eo,fk,hc,hz,iw,jp,lR,nO,p,pP,pd,q,rc,s,uF,w1 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,J,ag=a.L,a.T,a.Town,a.U,a.W,a.K
local bj=a.Towns
local V,P,M,bg=a.clamp,math.max,math.min,a.hash
local ny={}a.State=ny
local nu={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local mj={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local tk,tu={},{}for g,u in ipairs(nu)do tk[u[1]]=g end
for g,u in ipairs(mj)do tu[u[1]]=g end
local c4=a.data(1868,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function km(c)return c.nat or 1 end
local hH=zCc(2584);
local function ac(k)local q=a.st
q.nt=q.nt or{}local n=q.nt[k]if not n then
n={base=3+bg(q.seed,k,9701)%5,i=0,o=0,d={},e=hH()}n.r=n.base+n.e
q.nt[k]=n
end
return n
end
ny.rec=ac
function bj.ntax(c)return ac(km(c)).r end
function bj.stateAcc(c)local bY=bj.capital(c)if not bY then return end
if not bY.state then bY.state=0 end
return{bY.id,'state'},bY
end
function bj.canLend(c,N)local B,bY=bj.stateAcc(c)return bY and bY.state-N>=-bj.people(bY)*400
end
bj.taxes=zCc(7744);
local vr=a.pay
function a.pay(aO,as,N,aP)vr(aO,as,N,aP)local m8=a.st and a.st.towns
if type(as)=='table'and as[2]=='state'then local n=ac(km(m8[as[1]]));n.i=n.i+N//100 end
if type(aO)=='table'and aO[2]=='state'then local n=ac(km(m8[aO[1]]));n.o=n.o+N//100 end
end
local function ad(u,K)return u and u[K]or 0 end
local function N(c,K)
local k=0
local n=a.st.nt and a.st.nt[km(c)]if n then for z in pairs(n.d)do local u=nu[tk[z]];if(n.q and n.q[z]or 10)>=4 then k=k+ad(u and u[5],K)end end end
if c.big then for z in pairs(c.big)do local u=mj[tu[z]];if(c.bq and c.bq[z]or 10)>=4 then k=k+ad(u and u[6],K)end end end
return k
end
function ny.has(c,K)return N(c,K)>0 end
local aM=a.Rules
local He,HN=aM.pct,aM.scales
function aM.pct(c,bT)return P(10,He(c,bT)+N(c,bT))end
function aM.scales(c,v)HN(c,v)v.care,v.clean,v.safe=v.care+N(c,'care'),v.clean+N(c,'clean'),v.safe+N(c,'safe')
end
local Gt=bj.market
function bj.market(c)local dc,eN,b4,i_=Gt(c)if eN then
dc=dc+N(c,'reach')local hl=a.month()if not i_ and(hl==3 or hl==4)and N(c,'mud')>0 then dc=dc+15 end
dc=M(99,dc)end
return dc,eN,b4,i_
end
local Hm=y.pull
function y.pull(c)return Hm(c)+N(c,'pull')end
local oh=zCc(5679);
local Hr=zCc(5680);
local GE=zCc(5681);
local vb=zCc(5682);
function ny.next(k,n)return vb(k,n)end
local GF=zCc(7745);
local function qh(c,u)return(u[3]+y.scan(c).res*u[4])*100,u[5]end
local BY=zCc(5683);
local BX=zCc(7746);
local IE=zCc(7747);
local cy=zCc(7748);
a.on('week',zCc(2585))
a.on('year',zCc(7749))local function au(o)return a.money(o)end
s.screens.works=zCc(5684)
local vj=s.screens.office
s.screens.office=zCc(4403)
local kR=s.screens.city
s.screens.city=zCc(3396)

Sim.coldEnv[2610]=function()return GF,IE,a,ac,bj,cy,km,mj,nu,oh,qh end
Sim.coldEnv[3378]=function()return G,a,c4,d,kR,mj end
Sim.coldEnv[4402]=function()return a,vj end
Sim.coldEnv[5682]=function()return BX,BY,G,GE,Hr,J,P,a,ac,au,bj,c4,d,km,mj,nu,oh,qh,vb,y end
Sim.coldEnv[7730]=function()return BX,BY,G,J,M,V,a,ac,ag,bg,bj,c4,hH,km,mj,nu,qh,tk,tu,vb,y end
end

end}
