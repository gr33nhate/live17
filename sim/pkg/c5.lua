return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,ag,ab,aj,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local at,W,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local oW={}a.Ties=oW
local G=zCc(3653);
local function ai(k)return a.rnd(k)end
local function S()return a.st.hero end
local function Z()return a.st.day end
local ak=a.data(1470,48,48,nil)local function l6()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=c end
return c
end
local function g_(g)for B,f in ipairs(S().pp)do if f.lt==g then return f end end end
local function fu(h)return h and not h.st and h end
local function qL(h)return a.year()-h.by end
local b0=zCc(3654);
local cS=zCc(4916);
local bs=zCc(4111);
local m2=zCc(4917);
local T=zCc(4918);
local eO=zCc(4919);
local kY=zCc(7482);
local e3=zCc(2569);
local Am=zCc(7483);
local d4=E.boss
local nG=zCc(3655);
local o5=a.People.cases
local aJ=zCc(3650);
local a8=zCc(3651);
local c4=zCc(4920);
local b2=zCc(4921);
local sA=zCc(3656);
local dO=zCc(7484);
local function bg(k)a.Self.fame(S().town,k)end
local zh=zCc(7485);
local cc=zCc(4922);
local qR,Aw,rj,rk
local dI=zCc(4923);
local mn=zCc(3657);
qR=zCc(4924);
Aw=zCc(7486);
rj=zCc(7487);
rk=zCc(7488);
oW.act=zCc(4925);
local function bb(i)return ak:get(i.key)end
local D,pl={},nil
for j=1,3 do
D[j]={function(i)local p=bb(i).o[j]local l=aJ(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end,function(i)pl=i.key<28;local n=dI(bb(i).o[j],i,pl);local h=n and l6()[pl and'e'or'f'];if h and h.hist then h.last=i.key end;return n end,
can=function(i)local p=bb(i).o[j];local l=p.pay and sA(p,i);if l and S().cash<l then return dO(l)end end}end
local eK={t=function(i)return G(bb(i).t)end,x=function(i)return aJ(bb(i).x,i)end,o=D,who=zCc(4926)}
aj.def('tie3',eK)aj.def('tie2',setmetatable({o={D[1],D[2]}},{__index=eK}))local aQ=zCc(2570);
oW.push=aQ
local ad=zCc(7489);
local G_=zCc(7490);
local I_=zCc(2571);
local I2=zCc(2572);
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or aj.waiting()>0 then return end
local c=l6()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local x,f=fu(c.f),g_('f')if not b.jail then if not I_(c,b)then I2(c,b)end
elseif x and f and f.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;bs(x,ak:get(35).t);aQ(35,mn(x,f))end
end)a.on('year',zCc(7491))a.on('begin',zCc(3879))local kA=y.yield
y.yield=zCc(7492);
local GY=a.Law.open
a.Law.open=zCc(7493);
local ds=zCc(3658);
local kV=zCc(7494);
local Ap=zCc(3652);
at.foe=function()return Ap('e')end
at.friend=function()return Ap('f')end
s.dealsMore[#s.dealsMore+1]={{'0g-','0g-'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'2MQ','2MQ'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7495)
oW.words=zCc(7496);

Sim.coldEnv[2604]=function()return E,G_,J,M,R,W,Z,a,aQ,ab,ad,ag,ai,aj,ak,b0,bs,e3,eO,fu,g_,mn,nG,qL,qR,rk end
Sim.coldEnv[3628]=function()return E,G,M,P,R,S,W,Z,a,a8,aJ,ab,ak,b0,d,d4,dO,ds,g_,kV,mn,nG,o5,qL,s,sA,y end
Sim.coldEnv[3884]=function()return a,ab,ai,fu,g_,nG,qL end
Sim.coldEnv[4140]=function()return a end
Sim.coldEnv[4908]=function()return Am,Aw,E,G,M,P,R,S,T,W,Z,a,a8,aJ,ab,ai,ak,b0,b2,bg,bs,c4,cS,cc,d,d4,dO,e3,eO,fu,g_,l6,m2,oW,qR,rj,rk,sA,y,zh end
Sim.coldEnv[7468]=function()return Am,E,G,GY,P,S,T,W,Z,a,aJ,aQ,ad,ag,ai,ak,b0,bs,cS,d,dI,ds,e3,fu,g_,kA,kY,l6,mn,qL,rj,rk,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj,ab,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local at=s.screens
local W,M,P=a.clamp,math.min,math.max
local R=40
local function cF(l)return(l:gsub('%$(%d+)',function(k)return a.money(k*R)end))end
local nk={left={}}a.End=nk
local function S()return a.st.hero end
local function cX(aa,cK)return function()s.go(aa,cK)end end
local bs=zCc(7497);
local function dv()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1518,49,49,nil)local function ig(aa)return a.readFile(aa)end
local cz
local function ag()if not cz then
cz=ig('simkeep.txt')or{}for B,K in ipairs({'stars','slots','worlds'})do
if type(cz[K])~='table'then cz[K]={}end
end
end
return cz
end
local n3=zCc(5184);
local rA=zCc(3338);
local pK=zCc(5178);
local vd=zCc(7498);
local EP=zCc(5179);
local rS=zCc(5180);
function nk.mark(g,w)dv().m[g]=w end
local b6=zCc(3618);
local function c1(l,d0,r)return s.wrap(l,d0,r)[1]or''end
local l_=zCc(7499);
local DD={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local gl=zCc(3619);
local function gs(b0,av,aX,a_,cK)return function()s.ask(b0,av,aX,a_,cK,true)end end
local hR=zCc(3920);
for g in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[g]=true end
local function ur(b)local e=0;for B,w in pairs(b.fame or{})do e=P(e,w)end return e end
local Q=zCc(7500);
local bG=zCc(7501);
local sI=zCc(7502);
local um=zCc(7503);
local kk=zCc(7504);
local Es=zCc(7505);
local ES=E.die
function E.die()ES();pcall(Es)end
local zX=zCc(7506);
local ys=zCc(3620);
local EN=zCc(7507);
local EO=zCc(7508);
at.dares=zCc(3621)
local function tx(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function y4(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local nC=zCc(7509);
local tw=zCc(7510);
local D5=zCc(7511);
at.aims=zCc(3133)
at.obit=zCc(4400)
local oo=2 zZz.oo0=oo;
local rN=zCc(5397);
local pa=at.dead
at.dead=zCc(7512)
local a3=zCc(7513);
local aJ=zCc(7514);
local aq=zCc(7515);
local tU=zCc(7516);
local jT='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local qD=setmetatable({t=function(i)return aJ(ak:get(i.i).t,i)end,x=function(i)return aJ(ak:get(i.i).x,i)end},{__index=zCc(7517)})for z in jT:gmatch('%S+')do aj.def(z,qD)end
local aQ=zCc(7518);
local DJ={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local ED=zCc(2573);
a.on('week',zCc(2574))local uK zZz.uK1=uK;
a.on('begin',zCc(3880))local Gh=J.make
J.make=zCc(7519);
local DR={14,16,8,-18,8,0,3}local f0=a.Family
local bz=f0 and f0.continueAs
if bz then f0.continueAs=zCc(7520); end
at.clan=zCc(3588)
local su=zCc(5185);
local bC=zCc(5181);
at.slots=zCc(5182)
a.on('saved',function()
local q=a.st
local A=ag().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cz.slots[0]=rS()n3()end
end)a.on('forgot',function()ag().slots[0]=nil
n3()end)local zM=zCc(7521);
local IQ=zCc(7522);
at.roster=zCc(4668)
at.bio=zCc(3339)
local Ij=zCc(7523);
local function fs(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
at.help=zCc(3921)
at.menu=zCc(4395)
local If=at.start
at.start=zCc(5398)
local k=#s.dealsMore
s.dealsMore[k+1]={{'2S5','2S5'},'aims'}s.dealsMore[k+2]={{'2Rx','2Rx'},'dares'}s.dealsMore[k+3]={{'2TP','2TP'},'clan'}
Sim.coldEnv[2605]=function()return DJ,E,ED,EN,G,M,P,R,a,a3,aQ,ag,aj,ak,bs,d,dv,n3,nC,pK,tw,ur end
Sim.coldEnv[3117]=function()return D5,G,S,ak,d,dv,gs,hR,nC,tw,tx,y4 end
Sim.coldEnv[3373]=function()return G,a,ak,d,ig,rA,sI,zM end
Sim.coldEnv[3629]=function()return DD,E,EO,G,S,a,ag,ak,b6,c1,cF,cX,d,dv,gs,hR,l_,s,ys end
Sim.coldEnv[3885]=function()return G,Ij,M,a,ag,ak,c1,cF,d,dv,fs,gl,n3,pK,rA,s,y,zZz end
Sim.coldEnv[4397]=function()return E,G,a,ab,ak,c1,cX,d,dv,gl,kk,l_,nk,rN,s,sI,um,vd,y end
Sim.coldEnv[4653]=function()return G,IQ,ag,cX,d,gs,hR,rA,rN,s,zM,zZz end
Sim.coldEnv[5165]=function()return E,EP,G,S,a,ab,ag,bC,d,gs,n3,pK,rS,s,su,y end
Sim.coldEnv[5421]=function()return If,a,cX,d,rN,s,zZz end
Sim.coldEnv[7469]=function()return DR,E,G,Gh,J,M,P,Q,R,S,W,a,a3,aJ,aj,ak,aq,b6,bG,bs,bz,cF,cX,d,dv,jT,kk,nC,nk,pK,pa,rA,rN,s,tU,tw,tx,um,ur,vd,y,ys,zX,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,ab,aj,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local W,M,P,G=a.clamp,math.min,math.max,a.T
local function S()return a.st.hero end
local function Z()return a.st.day end
local ak=a.data(1567,76,76,nil)local function dv()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local bs=zCc(3125);
local aJ=zCc(4927);
local gF=zCc(7524);
local a3=zCc(7525);
local bD=zCc(3126);
local cU=zCc(7681);
local hY=zCc(4404);
local a8=zCc(7682);
local aQ,aI
local aq=zCc(4928);
local je={}for j=1,3 do
je[j]={function(i)return aJ(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],dv()local n,v=D[2],H.d
if n then
if not v or v.st then return''end
local U=n[1]==0 or gF(n[1],n[2])v.q=W(v.q+(U and n[3]or n[4]),0,100)n=aq(U and n[5]or n[6],i)return aJ((U or not D[4])and D[3]or D[4],i)..(n~=''and' '..n or'')..' '..aI(12)
end
n=D.c
n=aq((not n or gF(n[1],n[2])and(not n[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return n end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(n)return false
end}end
local qu={o=je,who=function(i)return i.n and i end,
t=zCc(4929),x=zCc(4930)}aj.def('dr3',qu)aj.def('dr2',setmetatable({o={je[1],je[2]}},{__index=qu}))aQ=zCc(4112);
local yj=zCc(7683);
aI=zCc(7684);
a.on('week',zCc(2575))a.on('begin',zCc(3881))if a.End then table.insert(a.End.left,zCc(7685))end
local function cV(cD,h,m)return function()local n=aI(cD,h,m);if type(n)=='string'and n~=''then a.note(n)end end end
local x0=zCc(7686);
local hZ=zCc(7687);
s.screens.dream=zCc(3623)
s.screens.opus=zCc(4405)
local gA=s.dealsMore
gA[#gA+1]={{'2d8','2d8'},'dream'}gA[#gA+1]={{'2d9','2d9'},'opus'}s.personMore[#s.personMore+1]=zCc(7688)

Sim.coldEnv[2606]=function()return E,M,P,a,a3,aI,aQ,ai,aj,ak,bD,bs,dv,hY end
Sim.coldEnv[3118]=function()return E,P,a,ai,ak end
Sim.coldEnv[3630]=function()return E,G,S,Z,a,a8,aJ,ak,cV,d,dv,hZ,s,x0,yj end
Sim.coldEnv[3886]=function()return a,ai end
Sim.coldEnv[4142]=function()return aj,ak end
Sim.coldEnv[4398]=function()return G,P,Z,a,a3,ak,cV,d,dv,hY,hZ,x0 end
Sim.coldEnv[4910]=function()return E,G,J,M,S,W,Z,a,a3,aJ,ab,ai,ak,bs,cU,d,dv,hY end
Sim.coldEnv[7470]=function()return E,M,P,S,W,ai end
Sim.coldEnv[7726]=function()return E,G,J,M,P,S,W,Z,a,a3,a8,aI,aQ,ab,ai,aj,ak,aq,bD,bs,cU,d,dv,hY,s,y,yj end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,ab=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local at,W,M,P=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local G=zCc(3626);
local function S()return a.st.hero end
local function ai(k)return a.rnd(k)end
local lu=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 ag_1 ag_2 ag_3 ag_4 ag_5 ag_6 ag_7 ag_8 ag_9 ag_10 ag_11 ag_12 ag_13 ag_14 ag_15 ag_16 ag_17 ag_18 ag_19 ag_20 ag_21 ag_22 ag_23 ag_24 ag_25 ag_26 ag_27 ag_28 ag_29 ag_30 lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz '
local ak=a.data(1643,196,196,nil)local dV=zCc(3627);
local wQ='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local un=zCc(3118);
local bA,tS
local function hH()local m=a.st and a.year()or 1900
if m~=bA then bA,tS=m,un(1);for j=2,9 do local t=un(j);if m>=t[2]then tS=t end end end
return tS
end
local l9=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local DW=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dv()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local aJ=zCc(4931);
local a3=zCc(7689);
local jy=zCc(4932);
local an=zCc(4933);
local x9=zCc(4934);
local lB=zCc(2576);
local ow=zCc(4935);
local dI=zCc(4936);
local Bt=zCc(7690);
local eU=zCc(4937);
local dt=zCc(4938);
aj.def('echo',setmetatable({t=function(i)return aJ(dV(i.k).t,i)end,x=function(i)return aJ(dV(i.k).x,i)end},{__index=zCc(4939)}))local aQ=zCc(2577);
a.on('decode',zCc(7691))local vQ=at.scene
at.scene=zCc(4685)
a.on('week',zCc(2578))a.on('begin',zCc(3882))
a.End.left[#a.End.left+1]=zCc(7692)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aL=h and h.cost
if aL and(type(aL)=='function'or aL>0)then
h.cost=function(c,j)local w=type(aL)=='function'and aL(c,j)or aL
return a.st and w*hH()[z=='clothes'and 5 or 4]//100 or w
end
end
end
local oJ,kA,Hg=y.wage,y.yield,a.Body.points
function y.wage(c,aL)local w=oJ(c,aL);return a.st and w*(100+hH()[3])//100 or w end
y.yield=zCc(7693);
a.Body.points=zCc(7694);
at.era=zCc(3628)
s.dealsMore[#s.dealsMore+1]={{'2yE','2yE'},'era'}
a.Echo={era=hH,push=aQ,get=dV,state=dv}a.Echo.luxury=zCc(7695);
a.on('week',zCc(2579))a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or E.age()<20 or b.cash<400*R then return end
local H=dv()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aQ('he_call',lB())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or q.day<90 then return end
local H=dv()if q.day-(H.rd or-999)<672 or ai(14)>1 then return end
local dc,cI=H.rdu or 0,(a.year()>=1965 and 8 or 0)|(a.year()>=1995 and 16 or 0)
if dc|cI==63 then if q.day-H.rd<20*336 then return end dc=0 end
dc=dc|cI
local g=ai(6)while dc>>(g-1)&1==1 do g=g%6+1 end
if aQ('rd_'..({'bell','nose','pies','mill','letters','goat'})[g]..'1',lB())then H.rd,H.rdu=q.day,dc|1<<(g-1)end
end)

Sim.coldEnv[2607]=function()return Bt,E,P,R,a,a3,aQ,ab,ai,aj,dV,dv,hH,lB,un end
Sim.coldEnv[3119]=function()return wQ end
Sim.coldEnv[3631]=function()return G,a,ak,d,dV,hH,lu,s,wQ end
Sim.coldEnv[3887]=function()return a end
Sim.coldEnv[4655]=function()return DW,S,a,ai,aj,dv,l9,lB,vQ end
Sim.coldEnv[4911]=function()return Bt,E,G,M,P,R,S,a,a3,aJ,ab,ai,an,d,dI,dV,dt,dv,eU,jy,lB,ow,x9,y end
Sim.coldEnv[7727]=function()return Hg,R,S,W,a,aQ,ai,d,hH,kA,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,bL=a.L,a.U,a.Hero,a.Town,a.Scene,a.Story
local aM,ag=bL.STORIES,bL.kit
local _,aC,aw,bg,d2,cH,cU,cc,eE=ag.at,ag.pay,ag.calm,ag.fame,ag.train,ag.effect,ag.befriend,ag.near,ag.worked
local M,P,W=math.min,math.max,a.clamp
local function S()return a.st.hero end
local f9=zCc(7696);
local function bc(l,aR)l.cid=aR end
local b8=zCc(7697);
local dK=zCc(7698);
local iP=zCc(7699);
local e6=zCc(7700);
local jG=zCc(7701);
local c6=zCc(7702);
local kT=zCc(7703);
aM.other=zCc(7704)
aM.grown=zCc(7705)
aM.bench=zCc(7706)
aM.roof=zCc(7707)
aM.loan=zCc(7708)
aM.past=zCc(7709)
aM.pupil=zCc(7710)
aM.chair=zCc(7711)
aM.oppo=zCc(7712)
aM.pulse=zCc(7713)
aM.voyage=zCc(7714)
aM.memo=zCc(7715)
aM.apple=zCc(7716)
aM.share=zCc(7717)
aM.summer=zCc(7718)
local qI={35,43,50,58,65,73}local G5=zCc(7719);
local function nD()return true end
local Di={{{'other',nD},{'loan',nD},{'grown',e6,2},{'bench',function(b)return b.job end,2},{'roof',function(b)return not(b.home and b.home.own)end,1}},{{'pulse',nD},{'pupil',function(b)return b.skill>=50 end,2},{'oppo',function()return G5('biz')end,3},
{'chair',zCc(7720),1}},{{'voyage',nD},{'memo',nD},{'apple',nD},{'summer',jG,4},{'share',zCc(7721),1}},}bL.turn=zCc(7722);
local l7=zCc(7723);
local bI=zCc(7724);
bL.later=zCc(7725);
local kG=10
local bb=zCc(2580);
a.on('week',zCc(2581))a.on('begin',function()a.st.tale=nil end)
Sim.coldEnv[2608]=function()return E,S,a,aj,bL,bb,kG,qI end
Sim.coldEnv[7728]=function()return Di,E,M,S,W,_,a,aC,aw,b8,bI,bL,bc,bg,c6,cH,cU,cc,d,d2,dK,e6,eE,f9,iP,jG,kT,l7,qI end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,s,E,aj=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local W,M,P,au,aC,bh,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local R,cj,p=40,{1,1},E.q
E.CAUSE.violence={'30A','30A'}local function q()
local l=a.st.sw
if not l then l={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=l end
return l
end
local hz=a.data(1839,16,16,nil)local w2=a.data(1855,3,3,nil)local iw=a.data(1858,10,10,nil)local lR=zCc(5414);
local ra=zCc(7726);
local pO=zCc(7727);
local fi=zCc(7728);
local eq=zCc(7729);
local b2=zCc(2582);
local pc=zCc(7730);
local nM=zCc(7731);
local jq=zCc(7732);
local hc=zCc(7733);
local ax=zCc(7734);
local DH={20,10,45,15,60}local dt=zCc(7735);
do
local f7=zCc(7736);
local mg={}for g=1,5 do mg[g]={function(i)return a.Story.sums(G(f7(i,g)[1]))end,function(i)return dt(f7(i,g)[2],i)end}end
for B,k in ipairs({2,3,5})do aj.def('sw'..k,{t=function(i)return G(iw:get(i.k).t)end,x=zCc(7737),o=table.move(mg,1,k,1,{})})end
end
local function uG(A)return G(hz:get(3)[A.n])end
local d4=zCc(7738);
local iQ=zCc(7739);
local aI
local function cV(g,i)return function()local n=aI(g,i)if a.st.hero.dead then a.forget();s.home('dead')elseif n then a.note(n)end
end end
aI=zCc(7740)
local function aD(aX,g,i,fr,dy)return{'b',aX,cV(g,i),fr,dy}end
local cQ=zCc(5415);
a.on('night',function(cb)local b,l,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or aj.waiting()>0 then return end
if l.gh and v>=l.gh then l.gh=nil;return aj.push('sw3',{k=8})end
if l.vd and v>=l.vd then l.vd=nil;return aj.push('sw3',{k=9})end
local f3=7-a.Civic.scales(c).safe
if v<(l.hd or 12)or a.Towns.gone(c)or f3<=0 then return end
if b.cash>=4*R and ai(1000)<=f3*(cb=='street'and 15 or 3)//2//((l.tf and l.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;aj.push('sw5',{k=6,m=M(120*R,P(3*R,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*R and v>(l.lk or 0)and ai(1000)<=f3 then
q().hd=v+25;aj.push('sw3',{k=7,m=M(90*R,P(3*R,b.cash//5))})end
end)a.on('week',zCc(2583))local i9=zCc(5634);
local aN=zCc(7741);
s.screens.street=zCc(5416)
s.screens.under=zCc(5635)
s.dealsMore[#s.dealsMore+1]={{'32x','32x'},'street'}s.dealsMore[#s.dealsMore+1]={{'33S','33S'},'under'}s.dealsMore[#s.dealsMore+1]={{'33m','33m'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}

Sim.coldEnv[2609]=function()return E,M,P,R,a,aC,ai,aj,b2,eq,hz,iQ,lR,pc end
Sim.coldEnv[5425]=function()return E,G,R,W,a,aD,aN,ah,au,bh,cQ,cj,d,d4,hz,i9,iQ,lR,pO,q,ra end
Sim.coldEnv[5681]=function()return E,G,a,aD,ah,au,bh,cQ,cV,cj,d,hz,i9,q,s end
Sim.coldEnv[7729]=function()return DH,E,G,M,P,R,W,a,aC,ah,ai,aj,au,ax,b2,bh,cV,cj,d,d4,dt,eq,fi,hc,hz,iw,jq,lR,nM,p,pO,pc,q,ra,s,uG,w2 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,J,ag=a.L,a.T,a.Town,a.U,a.W,a.K
local bj=a.Towns
local W,P,M,bh=a.clamp,math.max,math.min,a.hash
local nx={}a.State=nx
local nt={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local mj={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local th,tr={},{}for g,t in ipairs(nt)do th[t[1]]=g end
for g,t in ipairs(mj)do tr[t[1]]=g end
local c3=a.data(1868,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function kn(c)return c.nat or 1 end
local hH=zCc(2584);
local function ac(k)local q=a.st
q.nt=q.nt or{}local n=q.nt[k]if not n then
n={base=3+bh(q.seed,k,9701)%5,i=0,o=0,d={},e=hH()}n.r=n.base+n.e
q.nt[k]=n
end
return n
end
nx.rec=ac
function bj.ntax(c)return ac(kn(c)).r end
function bj.stateAcc(c)local bY=bj.capital(c)if not bY then return end
if not bY.state then bY.state=0 end
return{bY.id,'state'},bY
end
function bj.canLend(c,N)local B,bY=bj.stateAcc(c)return bY and bY.state-N>=-bj.people(bY)*400
end
bj.taxes=zCc(7742);
local vr=a.pay
function a.pay(aO,ar,N,aP)vr(aO,ar,N,aP)local m7=a.st and a.st.towns
if type(ar)=='table'and ar[2]=='state'then local n=ac(kn(m7[ar[1]]));n.i=n.i+N//100 end
if type(aO)=='table'and aO[2]=='state'then local n=ac(kn(m7[aO[1]]));n.o=n.o+N//100 end
end
local function ad(t,K)return t and t[K]or 0 end
local function N(c,K)
local k=0
local n=a.st.nt and a.st.nt[kn(c)]if n then for z in pairs(n.d)do local t=nt[th[z]];if(n.q and n.q[z]or 10)>=4 then k=k+ad(t and t[5],K)end end end
if c.big then for z in pairs(c.big)do local t=mj[tr[z]];if(c.bq and c.bq[z]or 10)>=4 then k=k+ad(t and t[6],K)end end end
return k
end
function nx.has(c,K)return N(c,K)>0 end
local aM=a.Rules
local Hd,HM=aM.pct,aM.scales
function aM.pct(c,bT)return P(10,Hd(c,bT)+N(c,bT))end
function aM.scales(c,v)HM(c,v)v.care,v.clean,v.safe=v.care+N(c,'care'),v.clean+N(c,'clean'),v.safe+N(c,'safe')
end
local Gr=bj.market
function bj.market(c)local db,eO,b3,i1=Gr(c)if eO then
db=db+N(c,'reach')local hl=a.month()if not i1 and(hl==3 or hl==4)and N(c,'mud')>0 then db=db+15 end
db=M(99,db)end
return db,eO,b3,i1
end
local Hl=y.pull
function y.pull(c)return Hl(c)+N(c,'pull')end
local oh=zCc(5679);
local Hq=zCc(5680);
local GC=zCc(5681);
local vc=zCc(5682);
function nx.next(k,n)return vc(k,n)end
local GD=zCc(7743);
local function qf(c,t)return(t[3]+y.scan(c).res*t[4])*100,t[5]end
local BY=zCc(5683);
local BX=zCc(7744);
local ID=zCc(7745);
local cz=zCc(7746);
a.on('week',zCc(2585))
a.on('year',zCc(7747))local function au(o)return a.money(o)end
s.screens.works=zCc(5684)
local vk=s.screens.office
s.screens.office=zCc(4403)
local kS=s.screens.city
s.screens.city=zCc(3396)

Sim.coldEnv[2610]=function()return GD,ID,a,ac,bj,cz,kn,mj,nt,oh,qf end
Sim.coldEnv[3378]=function()return G,a,c3,d,kS,mj end
Sim.coldEnv[4402]=function()return a,vk end
Sim.coldEnv[5682]=function()return BX,BY,G,GC,Hq,J,P,a,ac,au,bj,c3,d,kn,mj,nt,oh,qf,vc,y end
Sim.coldEnv[7730]=function()return BX,BY,G,J,M,W,a,ac,ag,bh,bj,c3,hH,kn,mj,nt,qf,th,tr,vc,y end
end

end}
