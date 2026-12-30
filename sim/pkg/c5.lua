return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,ag,_,aj,K=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local at,Y,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local o9={}a.Ties=o9
local G=zCc(3653);
local function ai(j)return a.rnd(j)end
local function S()return a.st.hero end
local function aa()return a.st.day end
local ak=a.data(1471,48,48,nil)local function mh()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=c end
return c
end
local function g4(g)for B,f in ipairs(S().pp)do if f.lt==g then return f end end end
local function fy(h)return h and not h.st and h end
local function q0(h)return a.year()-h.by end
local b3=zCc(3654);
local cV=zCc(4916);
local bw=zCc(4111);
local nb=zCc(4917);
local T=zCc(4918);
local eS=zCc(4919);
local k9=zCc(7484);
local e8=zCc(2569);
local AL=zCc(7485);
local ed=E.boss
local nR=zCc(3655);
local pi=a.People.cases
local aK=zCc(3650);
local bc=zCc(3651);
local c6=zCc(4920);
local b5=zCc(4921);
local sN=zCc(3656);
local dT=zCc(7486);
local function bi(j)a.Self.fame(S().town,j)end
local zB=zCc(7487);
local bU=zCc(4922);
local q7,AV,rx,ry
local dM=zCc(4923);
local mx=zCc(3657);
q7=zCc(4924);
AV=zCc(7488);
rx=zCc(7489);
ry=zCc(7490);
o9.act=zCc(4925);
local function a8(i)return ak:get(i.key)end
local D,pA={},nil
for k=1,3 do
D[k]={function(i)local p=a8(i).o[k]local l=aK(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end,function(i)pA=i.key<28;local n=dM(a8(i).o[k],i,pA);local h=n and mh()[pA and'e'or'f'];if h and h.hist then h.last=i.key end;return n end,
can=function(i)local p=a8(i).o[k];local l=p.pay and sN(p,i);if l and S().cash<l then return dT(l)end end}end
local eO={t=function(i)return G(a8(i).t)end,x=function(i)return aK(a8(i).x,i)end,o=D,who=zCc(4926)}
aj.def('tie3',eO)aj.def('tie2',setmetatable({o={D[1],D[2]}},{__index=eO}))local aS=zCc(2570);
o9.push=aS
local ad=zCc(7491);
local HA=zCc(7492);
local JB=zCc(2571);
local JE=zCc(2572);
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or aj.waiting()>0 then return end
local c=mh()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local x,f=fy(c.f),g4('f')if not b.jail then if not JB(c,b)then JE(c,b)end
elseif x and f and f.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;bw(x,ak:get(35).t);aS(35,mx(x,f))end
end)a.on('year',zCc(7493))a.on('begin',zCc(3879))local kJ=y.yield
y.yield=zCc(7494);
local Hy=a.Law.open
a.Law.open=zCc(7495);
local dw=zCc(3658);
local k6=zCc(7496);
local AO=zCc(3652);
at.foe=function()return AO('e')end
at.friend=function()return AO('f')end
s.dealsMore[#s.dealsMore+1]={{'0g-','0g-'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'2MQ','2MQ'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7497)
o9.words=zCc(7498);

Sim.coldEnv[2605]=function()return E,HA,K,M,R,Y,_,a,aS,aa,ad,ag,ai,aj,ak,b3,bw,e8,eS,fy,g4,mx,nR,q0,q7,ry end
Sim.coldEnv[3629]=function()return E,G,M,N,R,S,Y,_,a,aK,aa,ak,b3,bc,d,dT,dw,ed,g4,k6,mx,nR,pi,q0,s,sN,y end
Sim.coldEnv[3885]=function()return _,a,ai,fy,g4,nR,q0 end
Sim.coldEnv[4141]=function()return a end
Sim.coldEnv[4909]=function()return AL,AV,E,G,M,N,R,S,T,Y,_,a,aK,aa,ai,ak,b3,b5,bU,bc,bi,bw,c6,cV,d,dT,e8,eS,ed,fy,g4,mh,nb,o9,q7,rx,ry,sN,y,zB end
Sim.coldEnv[7469]=function()return AL,E,G,Hy,N,S,T,Y,a,aK,aS,aa,ad,ag,ai,ak,b3,bw,cV,d,dM,dw,e8,fy,g4,k9,kJ,mh,mx,q0,rx,ry,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,aj,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local at=s.screens
local Y,M,N=a.clamp,math.min,math.max
local R=40
local function cG(l)return(l:gsub('%$(%d+)',function(j)return a.money(j*R)end))end
local nv={left={}}a.End=nv
local function S()return a.st.hero end
local function cM(ab,cK)return function()s.go(ab,cK)end end
local bw=zCc(7499);
local function dA()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1519,49,49,nil)local function im(ab)return a.readFile(ab)end
local cA
local function ag()if not cA then
cA=im('simkeep.txt')or{}for B,L in ipairs({'stars','slots','worlds'})do
if type(cA[L])~='table'then cA[L]={}end
end
end
return cA
end
local og=zCc(5176);
local rN=zCc(3338);
local p_=zCc(5171);
local vm=zCc(7500);
local function Fo(l)return a.dmy(l.day,l.y0)end
local r5=zCc(5172);
function nv.mark(g,w)dA().m[g]=w end
local bX=zCc(3618);
local function c3(l,d8,r)return s.wrap(l,d8,r)[1]or''end
local g_=zCc(7501);
local D8={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}
local gq=zCc(3619);
local function gv(b3,av,aY,aZ,cK)return function()s.ask(b3,av,aY,aZ,cK,true)end end
local hW=zCc(3920);
for g in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[g]=true end
local function uC(b)local e=0;for B,w in pairs(b.fame or{})do e=N(e,w)end return e end
local Q=zCc(7502);
local bI=zCc(7503);
local sV=zCc(7504);
local ux=zCc(7505);
local ku=zCc(7506);
local EZ=zCc(7507);
local Fr=E.die
function E.die()Fr();pcall(EZ)end
local Ak=zCc(7508);
local yI=zCc(3620);
local Fm=zCc(7509);
local Fn=zCc(7510);
at.dares=zCc(3621)
local function tM(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function zn(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local nN=zCc(7511);
local tL=zCc(7512);
local EB=zCc(7513);
at.aims=zCc(3133)
at.obit=zCc(4400)
local oC=2 zZz.oC0=oC;
local r0=zCc(5382);
local pn=at.dead
at.dead=zCc(7514)
local a4=zCc(7515);
local aK=zCc(7516);
local ar=zCc(7517);
local t5=zCc(7518);
local j2='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local qT=setmetatable({t=function(i)return aK(ak:get(i.i).t,i)end,x=function(i)return aK(ak:get(i.i).x,i)end},{__index=zCc(7519)})for z in j2:gmatch('%S+')do aj.def(z,qT)end
local aS=zCc(7520);
local Ee={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local Fa=zCc(2573);
a.on('week',zCc(2574))local uU zZz.uU1=uU;
a.on('begin',zCc(3880))local GR=K.make
K.make=zCc(7521);
local Em={14,16,8,-18,8,0,3}local f4=a.Family
local bn=f4 and f4.continueAs
if bn then f4.continueAs=zCc(7522); end
at.clan=zCc(3588)
local sI=zCc(5177);
local bD=zCc(5173);
at.slots=zCc(5174)
a.on('saved',function()
local q=a.st
local A=ag().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cA.slots[0]=r5()og()end
end)a.on('forgot',function()ag().slots[0]=nil
og()end)local z9=zCc(7523);
local Jr=zCc(7524);
at.roster=zCc(4668)
at.bio=zCc(3339)
local IU=zCc(7681);
local function fw(j)return function()s.stack[#s.stack][2]=j;s.page=1 end end
at.help=zCc(3921)
at.menu=zCc(4395)
at.lang=zCc(7682)
local IQ=at.start
at.start=zCc(5383)
local j=#s.dealsMore
s.dealsMore[j+1]={{'2S5','2S5'},'aims'}s.dealsMore[j+2]={{'2Rx','2Rx'},'dares'}s.dealsMore[j+3]={{'2TP','2TP'},'clan'}
Sim.coldEnv[2606]=function()return E,Ee,Fa,Fm,G,M,N,R,a,a4,aS,ag,aj,ak,bw,d,dA,nN,og,p_,tL,uC end
Sim.coldEnv[3118]=function()return EB,G,S,ak,d,dA,gv,hW,nN,tL,tM,zn end
Sim.coldEnv[3374]=function()return G,a,ak,d,im,rN,sV,z9 end
Sim.coldEnv[3630]=function()return D8,E,Fn,G,S,_,a,ag,ak,bX,c3,cG,cM,d,dA,g_,gv,hW,s,yI end
Sim.coldEnv[3886]=function()return G,IU,M,a,ag,ak,c3,cG,d,dA,fw,gq,og,p_,rN,s,y,zZz end
Sim.coldEnv[4398]=function()return E,G,_,a,ak,c3,cM,d,dA,g_,gq,ku,nv,r0,s,sV,ux,vm,y end
Sim.coldEnv[4654]=function()return G,Jr,ag,cM,d,gv,hW,r0,rN,s,z9,zZz end
Sim.coldEnv[5166]=function()return E,Fo,G,S,_,a,ag,bD,d,gv,og,p_,r5,s,sI,y end
Sim.coldEnv[5422]=function()return IQ,a,cM,d,r0,s,zZz end
Sim.coldEnv[7470]=function()return Ak,E,Em,G,GR,K,M,N,Q,R,S,Y,a,a4,aK,aj,ak,ar,bI,bX,bn,bw,cG,cM,d,dA,j2,ku,nN,nv,p_,pn,r0,rN,s,t5,tL,tM,uC,ux,vm,y,yI,zZz end
Sim.coldEnv[7726]=function()return R,a,d,dA,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,_,aj,K,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local Y,M,N,G=a.clamp,math.min,math.max,a.T
local function S()return a.st.hero end
local function aa()return a.st.day end
local ak=a.data(1568,76,76,nil)local function dA()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local bw=zCc(3125);
local aK=zCc(4927);
local gJ=zCc(7683);
local a4=zCc(7684);
local bE=zCc(3126);
local cL=zCc(7685);
local h2=zCc(4404);
local bc=zCc(7686);
local aS,aJ
local ar=zCc(4928);
local ji={}for k=1,3 do
ji[k]={function(i)return aK(ak:get(i.key).o[k][1],i)end,function(i)
local D,H=ak:get(i.key).o[k],dA()local n,v=D[2],H.d
if n then
if not v or v.st then return''end
local W=n[1]==0 or gJ(n[1],n[2])v.q=Y(v.q+(W and n[3]or n[4]),0,100)n=ar(W and n[5]or n[6],i)return aK((W or not D[4])and D[3]or D[4],i)..(n~=''and' '..n or'')..' '..aJ(12)
end
n=D.c
n=ar((not n or gJ(n[1],n[2])and(not n[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return n end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(n)return false
end}end
local DI={[59]=1,[60]=1,[63]=1,[64]=1,[67]=1,[69]=1,[71]=1}
local qL={o=ji,who=zCc(4929),t=zCc(4930),x=zCc(4931)}aj.def('dr3',qL)aj.def('dr2',setmetatable({o={ji[1],ji[2]}},{__index=qL}))
aS=zCc(4112);
local yz=zCc(7687);
aJ=zCc(7688);
a.on('week',zCc(2575))a.on('begin',zCc(3881))if a.End then table.insert(a.End.left,zCc(7689))end
local function cW(cE,h,m)return function()local n=aJ(cE,h,m);if type(n)=='string'and n~=''then a.note(n)end end end
local yd=zCc(7690);
local h3=zCc(7691);
s.screens.dream=zCc(3623)
s.screens.opus=zCc(4405)
local gD=s.dealsMore
gD[#gD+1]={{'2d8','2d8'},'dream'}gD[#gD+1]={{'2d9','2d9'},'opus'}s.personMore[#s.personMore+1]=zCc(7692)

Sim.coldEnv[2607]=function()return E,M,N,a,a4,aJ,aS,ai,aj,ak,bE,bw,dA,h2 end
Sim.coldEnv[3119]=function()return E,N,a,ai,ak end
Sim.coldEnv[3631]=function()return E,G,S,a,aK,aa,ak,bc,cW,d,dA,h3,s,yd,yz end
Sim.coldEnv[3887]=function()return a,ai end
Sim.coldEnv[4143]=function()return aj,ak end
Sim.coldEnv[4399]=function()return G,N,a,a4,aa,ak,cW,d,dA,h2,h3,yd end
Sim.coldEnv[4911]=function()return DI,E,G,K,M,S,Y,_,a,a4,aK,aa,ai,ak,bw,cL,d,dA,h2 end
Sim.coldEnv[7727]=function()return E,G,K,M,N,S,Y,_,a,a4,aJ,aS,aa,ai,aj,ak,ar,bE,bc,bw,cL,d,dA,h2,s,y,yz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local at,Y,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local G=zCc(3626);
local function S()return a.st.hero end
local function ai(j)return a.rnd(j)end
local lG=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 ag_1 ag_2 ag_3 ag_4 ag_5 ag_6 ag_7 ag_8 ag_9 ag_10 ag_11 ag_12 ag_13 ag_14 ag_15 ag_16 ag_17 ag_18 ag_19 ag_20 ag_21 ag_22 ag_23 ag_24 ag_25 ag_26 ag_27 ag_28 ag_29 ag_30 lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz '
local ak=a.data(1644,196,196,nil)local d3=zCc(3627);
local w1='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local uy=zCc(3118);
local bC,t4
local function hM()local m=a.st and a.year()or 1900
if m~=bC then bC,t4=m,uy(1);for k=2,9 do local u=uy(k);if m>=u[2]then t4=u end end end
return t4
end
local mj=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local Er=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dA()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local aK=zCc(4932);
local a4=zCc(7693);
local jF=zCc(4933);
local ap=zCc(4934);
local ym=zCc(4935);
local lN=zCc(2576);
local oI=zCc(4936);
local dM=zCc(4937);
local BV=zCc(7694);
local eW=zCc(4938);
local dy=zCc(4939);
aj.def('echo',setmetatable({t=function(i)return aK(d3(i.k).t,i)end,x=function(i)return aK(d3(i.k).x,i)end},{__index=zCc(4940)}))local aS=zCc(2577);
local v_=at.scene
at.scene=zCc(4685)
a.on('week',zCc(2578))a.on('begin',zCc(3882))
a.End.left[#a.End.left+1]=zCc(7695)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aM=h and h.cost
if aM and(type(aM)=='function'or aM>0)then
h.cost=function(c,k)local w=type(aM)=='function'and aM(c,k)or aM
return a.st and w*hM()[z=='clothes'and 5 or 4]//100 or w
end
end
end
local oV,kJ,HQ=y.wage,y.yield,a.Body.points
function y.wage(c,aM)local w=oV(c,aM);return a.st and w*(100+hM()[3])//100 or w end
y.yield=zCc(7696);
a.Body.points=zCc(7697);
at.era=zCc(3628)
s.dealsMore[#s.dealsMore+1]={{'2yE','2yE'},'era'}
a.Echo={era=hM,push=aS,get=d3,state=dA}a.Echo.luxury=zCc(7698);
a.on('week',zCc(2579))a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or E.age()<20 or b.cash<400*R then return end
local H=dA()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aS('he_call',lN())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or q.day<90 then return end
local H=dA()if q.day-(H.rd or-999)<672 or ai(14)>1 then return end
local dg,cI=H.rdu or 0,(a.year()>=1965 and 8 or 0)|(a.year()>=1995 and 16 or 0)
if dg|cI==63 then if q.day-H.rd<20*336 then return end dg=0 end
dg=dg|cI
local g=ai(6)while dg>>(g-1)&1==1 do g=g%6+1 end
if aS('rd_'..({'bell','nose','pies','mill','letters','goat'})[g]..'1',lN())then H.rd,H.rdu=q.day,dg|1<<(g-1)end
end)

Sim.coldEnv[2608]=function()return BV,E,N,R,_,a,a4,aS,ai,aj,d3,dA,hM,lN,uy end
Sim.coldEnv[3120]=function()return w1 end
Sim.coldEnv[3632]=function()return G,a,ak,d,d3,hM,lG,s,w1 end
Sim.coldEnv[3888]=function()return a end
Sim.coldEnv[4656]=function()return Er,S,a,ai,aj,dA,lN,mj,v_ end
Sim.coldEnv[4912]=function()return BV,E,G,M,N,R,S,_,a,a4,aK,ai,ap,d,d3,dA,dM,dy,eW,jF,lN,oI,y,ym end
Sim.coldEnv[7728]=function()return HQ,R,S,Y,a,aS,ai,d,hM,kJ,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,bN=a.L,a.U,a.Hero,a.Town,a.Scene,a.Story
local aN,ag=bN.STORIES,bN.kit
local V,aB,aw,bi,ea,cy,cL,ul,bU,eI=ag.at,ag.pay,ag.calm,ag.fame,ag.train,ag.effect,ag.befriend,ag.depart,ag.near,ag.worked
local M,N,Y=math.min,math.max,a.clamp
local function S()return a.st.hero end
local hr=zCc(7699);
local function ba(l,aQ)l.cid=aQ end
local bL=zCc(7700);
local dO=zCc(7701);
local iT=zCc(7702);
local fb=zCc(7703);
local gH=zCc(7704);
local c9=zCc(7705);
local k4=zCc(7706);
local zL=zCc(7707);
local z4=zCc(7708);
local y3=zCc(7709);
local C1=zCc(7710);
local yJ=zCc(7711);
local GO=zCc(7712);
local JP=zCc(7713);
local z7=zCc(7714);
aN.other=zCc(7715)
aN.grown=zCc(7716)
aN.bench=zCc(7717)
aN.roof=zCc(7718)
aN.loan=zCc(7719)
aN.past=zCc(7720)
aN.pupil=zCc(7721)
aN.chair=zCc(7722)
aN.oppo=zCc(7723)
aN.pulse=zCc(7724)
aN.voyage=zCc(7725)
aN.memo=zCc(7726)
aN.apple=zCc(7727)
aN.share=zCc(7728)
aN.summer=zCc(7729)
local qY={35,43,50,58,65,73}local HG=zCc(7730);
local function nO()return true end
local DN={{{'other',nO},{'loan',nO},{'grown',fb,2},{'bench',function(b)return b.job end,2},{'roof',function(b)return not(b.home and b.home.own)end,1}},{{'pulse',nO},{'pupil',function(b)return b.skill>=50 end,2},{'oppo',function()return HG('biz')end,3},
{'chair',zCc(7731),1}},{{'voyage',nO},{'memo',nO},{'apple',nO},{'summer',gH,4},{'share',zCc(7732),1}},
}bN.turn=zCc(7733);
local lx=zCc(7734);
local bK=zCc(7735);
bN.later=zCc(7736);
local kQ=10
local a8=zCc(2580);
a.on('week',zCc(2581))a.on('begin',function()a.st.tale=nil end)

Sim.coldEnv[2609]=function()return E,S,a,a8,aj,bN,kQ,qY end
Sim.coldEnv[7729]=function()return C1,DN,E,GO,JP,M,S,V,Y,a,aB,aw,bK,bL,bN,bU,ba,bi,c9,cL,cy,d,dO,eI,ea,fb,gH,hr,iT,k4,lx,qY,ul,y3,yJ,z4,z7,zL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,s,E,aj=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local Y,M,N,au,aB,bj,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local R,cm,p=40,{1,1},E.q
E.CAUSE.violence={'30A','30A'}local function q()
local l=a.st.sw
if not l then l={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=l end
return l
end
local hE=a.data(1840,16,16,nil)local xe=a.data(1856,3,3,nil)local iD=a.data(1859,10,10,nil)local l1=zCc(5399);
local rq=zCc(7737);
local p3=zCc(7738);
local fn=zCc(7739);
local ew=zCc(7740);
local b5=zCc(2582);
local pp=zCc(7741);
local nY=zCc(7742);
local jw=zCc(7743);
local hh=zCc(7744);
local ax=zCc(7745);
local Ec={20,10,45,15,60}local dy=zCc(7746);
do
local f0=zCc(7747);
local mq={}for g=1,5 do mq[g]={function(i)return a.Story.sums(G(f0(i,g)[1]))end,function(i)return dy(f0(i,g)[2],i)end,can=function(i)
local D=f0(i,g)[2]local j=((type(D.lose)=='number'and D.lose or 0)+(D.buy or 0))*R
if j>0 and a.st.hero.cash<j then return ah(d(-4297),au(j))end
end}end
for B,j in ipairs({2,3,5})do aj.def('sw'..j,{t=function(i)return G(iD:get(i.k).t)end,x=zCc(7748),o=table.move(mq,1,j,1,{})})end
end
local function uQ(A)return G(hE:get(3)[A.n])end
local ed=zCc(7749);
local iW=zCc(7750);
local aJ
local function cW(g,i)return function()local n=aJ(g,i)if a.st.hero.dead then a.forget();s.home('dead')elseif n then a.note(n)end
end end
aJ=zCc(7751)
local function aC(aY,g,i,fv,dD)return{'b',aY,cW(g,i),fv,dD}end
local cT=zCc(5400);
a.on('night',function(b8)local b,l,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or aj.waiting()>0 then return end
if l.gh and v>=l.gh then l.gh=nil;return aj.push('sw3',{k=8})end
if l.vd and v>=l.vd then l.vd=nil;return aj.push('sw3',{k=9})end
local f6=7-a.Civic.scales(c).safe
if v<(l.hd or 12)or a.Towns.gone(c)or f6<=0 then return end
if b.cash>=4*R and ai(1000)<=f6*(b8=='street'and 15 or 3)//2//((l.tf and l.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;aj.push('sw5',{k=6,m=M(120*R,N(3*R,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*R and v>(l.lk or 0)and ai(1000)<=f6 then
q().hd=v+25;aj.push('sw3',{k=7,m=M(90*R,N(3*R,b.cash//5))})end
end)a.on('week',zCc(2583))local je=zCc(5435);
local aO=zCc(7752);
s.screens.street=zCc(5401)
s.screens.under=zCc(5436)
s.dealsMore[#s.dealsMore+1]={{'32x','32x'},'street'}s.dealsMore[#s.dealsMore+1]={{'33S','33S'},'under'}s.dealsMore[#s.dealsMore+1]={{'33m','33m'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
a.on('begin',function()a.st.sw=nil end)
Sim.coldEnv[2610]=function()return E,M,N,R,a,aB,ai,aj,b5,ew,hE,iW,l1,pp end
Sim.coldEnv[5426]=function()return E,G,R,Y,a,aC,aO,ah,au,bj,cT,cW,cm,d,ed,hE,iW,je,l1,p3,q,rq,s end
Sim.coldEnv[7730]=function()return E,Ec,G,M,N,R,Y,a,aB,ah,ai,aj,au,ax,b5,bj,cW,cm,d,dy,ed,ew,fn,hE,hh,iD,jw,l1,nY,p,p3,pp,q,rq,s,uQ,xe end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,K,ag=a.L,a.T,a.Town,a.U,a.W,a.K
local bk=a.Towns
local Y,N,M,bj=a.clamp,math.max,math.min,a.hash
local nI={}a.State=nI
local nE={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local mt={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local ts,tE={},{}for g,u in ipairs(nE)do ts[u[1]]=g end
for g,u in ipairs(mt)do tE[u[1]]=g end
local c5=a.data(1869,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function kx(c)return c.nat or 1 end
local hM=zCc(2584);
local function ac(j)local q=a.st
q.nt=q.nt or{}local n=q.nt[j]if not n then
n={base=3+bj(q.seed,j,9701)%5,i=0,o=0,d={},e=hM()}n.r=n.base+n.e
q.nt[j]=n
end
return n
end
nI.rec=ac
function bk.ntax(c)return ac(kx(c)).r end
function bk.stateAcc(c)local b0=bk.capital(c)if not b0 then return end
if not b0.state then b0.state=0 end
return{b0.id,'state'},b0
end
function bk.canLend(c,O)local B,b0=bk.stateAcc(c)return b0 and b0.state-O>=-bk.people(b0)*400
end
bk.taxes=zCc(7753);
local vC=a.pay
function a.pay(aR,as,O,aP)vC(aR,as,O,aP)local ng=a.st and a.st.towns
if type(as)=='table'and as[2]=='state'then local n=ac(kx(ng[as[1]]));n.i=n.i+O//100 end
if type(aR)=='table'and aR[2]=='state'then local n=ac(kx(ng[aR[1]]));n.o=n.o+O//100 end
end
local function ad(u,L)return u and u[L]or 0 end
local function O(c,L)
local j=0
local n=a.st.nt and a.st.nt[kx(c)]if n then for z in pairs(n.d)do local u=nE[ts[z]];if(n.q and n.q[z]or 10)>=4 then j=j+ad(u and u[5],L)end end end
if c.big then for z in pairs(c.big)do local u=mt[tE[z]];if(c.bq and c.bq[z]or 10)>=4 then j=j+ad(u and u[6],L)end end end
return j
end
function nI.has(c,L)return O(c,L)>0 end
local aN=a.Rules
local HN,Im=aN.pct,aN.scales
function aN.pct(c,bW)return N(10,HN(c,bW)+O(c,bW))end
function aN.scales(c,v)Im(c,v)v.care,v.clean,v.safe=v.care+O(c,'care'),v.clean+O(c,'clean'),v.safe+O(c,'safe')
end
local G0=bk.market
function bk.market(c)local df,eS,b6,i6=G0(c)if eS then
df=df+O(c,'reach')local hp=a.month()if not i6 and(hp==3 or hp==4)and O(c,'mud')>0 then df=df+15 end
df=M(99,df)end
return df,eS,b6,i6
end
local HV=y.pull
function y.pull(c)return HV(c)+O(c,'pull')end
local ov=zCc(5673);
local H_=zCc(5674);
local Hb=zCc(5675);
local vl=zCc(5676);
function nI.next(j,n)return vl(j,n)end
local Hc=zCc(7754);
local function qx(c,u)return(u[3]+y.scan(c).res*u[4])*100,u[5]end
local Cp=zCc(5677);
local Co=zCc(7755);
local Je=zCc(7756);
local cA=zCc(7757);
a.on('week',zCc(2585))
a.on('year',zCc(7758))local function au(o)return a.money(o)end
s.screens.works=zCc(5678)
local vt=s.screens.office
s.screens.office=zCc(4403)
local k2=s.screens.city
s.screens.city=zCc(3396)

Sim.coldEnv[2611]=function()return Hc,Je,a,ac,bk,cA,kx,mt,nE,ov,qx end
Sim.coldEnv[3379]=function()return G,a,c5,d,k2,mt end
Sim.coldEnv[4403]=function()return a,vt end
Sim.coldEnv[5683]=function()return Co,Cp,G,H_,Hb,K,N,a,ac,au,bk,c5,d,kx,mt,nE,ov,qx,vl,y end
Sim.coldEnv[7731]=function()return Co,Cp,G,K,M,Y,a,ac,ag,bj,bk,c5,hM,kx,mt,nE,qx,tE,ts,vl,y end
end

end}
