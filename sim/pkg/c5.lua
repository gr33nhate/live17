return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,ag,_,ak,K=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local at,Z,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local pf={}a.Ties=pf
local G=zCc(3653);
local function aj(j)return a.rnd(j)end
local function S()return a.st.hero end
local function aa()return a.st.day end
local al=a.data(1477,48,48,nil)local function mk()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+aj(160),fn=q.day+20+aj(70)};q.ties=c end
return c
end
local function g6(g)for B,f in ipairs(S().pp)do if f.lt==g then return f end end end
local function fC(h)return h and not h.st and h end
local function q5(h)return a.year()-h.by end
local b4=zCc(3654);
local cV=zCc(4916);
local bw=zCc(4111);
local nh=zCc(4917);
local T=zCc(4918);
local eV=zCc(4919);
local la=zCc(7485);
local fe=zCc(2569);
local AU=zCc(7486);
local ed=E.boss
local nW=zCc(3655);
local po=a.People.cases
local aK=zCc(3650);
local bc=zCc(3651);
local c7=zCc(4920);
local b6=zCc(4921);
local sP=zCc(3656);
local dW=zCc(7487);
local function bi(j)a.Self.fame(S().town,j)end
local zH=zCc(7488);
local bW=zCc(4922);
local rb,A4,rB,rC
local dn=zCc(4923);
local mB=zCc(3657);
rb=zCc(4924);
A4=zCc(7489);
rB=zCc(7490);
rC=zCc(7491);
pf.act=zCc(4925);
local function a8(i)return al:get(i.key)end
local D,pG={},nil
for k=1,3 do
D[k]={function(i)local p=a8(i).o[k]local l=aK(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end,function(i)pG=i.key<28;local n=dn(a8(i).o[k],i,pG);local h=n and mk()[pG and'e'or'f'];if h and h.hist then h.last=i.key end;return n end,
can=function(i)local p=a8(i).o[k];local l=p.pay and sP(p,i);if l and S().cash<l then return dW(l)end end}end
local eR={t=function(i)return G(a8(i).t)end,x=function(i)return aK(a8(i).x,i)end,o=D,who=zCc(4926)}
ak.def('tie3',eR)ak.def('tie2',setmetatable({o={D[1],D[2]}},{__index=eR}))local aS=zCc(2570);
pf.push=aS
local ad=zCc(7492);
local HH=zCc(7493);
local JJ=zCc(2571);
local JM=zCc(2572);
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or ak.waiting()>0 then return end
local c=mk()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local x,f=fC(c.f),g6('f')if not b.jail then if not JJ(c,b)then JM(c,b)end
elseif x and f and f.rel>=25 and(x.jail or-999)<q.day-300 and aj(3)==1 then x.jail=q.day;bw(x,al:get(35).t);aS(35,mB(x,f))end
end)a.on('year',zCc(7494))a.on('begin',zCc(3879))local kL=y.yield
y.yield=zCc(7495);
local HF=a.Law.open
a.Law.open=zCc(7496);
local dy=zCc(3658);
local k7=zCc(7497);
local AX=zCc(3652);
at.foe=function()return AX('e')end
at.friend=function()return AX('f')end
s.dealsMore[#s.dealsMore+1]={{'0g-','0g-'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'2MQ','2MQ'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7498)
pf.words=zCc(7499);

Sim.coldEnv[2605]=function()return E,HH,K,M,R,Z,_,a,aS,aa,ad,ag,aj,ak,al,b4,bw,eV,fC,fe,g6,mB,nW,q5,rC,rb end
Sim.coldEnv[3629]=function()return E,G,M,N,R,S,Z,_,a,aK,aa,al,b4,bc,d,dW,dy,ed,g6,k7,mB,nW,po,q5,s,sP,y end
Sim.coldEnv[3885]=function()return _,a,aj,fC,g6,nW,q5 end
Sim.coldEnv[4141]=function()return a end
Sim.coldEnv[4909]=function()return A4,AU,E,G,M,N,R,S,T,Z,_,a,aK,aa,aj,al,b4,b6,bW,bc,bi,bw,c7,cV,d,dW,eV,ed,fC,fe,g6,mk,nh,pf,rB,rC,rb,sP,y,zH end
Sim.coldEnv[7469]=function()return AU,E,G,HF,N,S,T,Z,a,aK,aS,aa,ad,ag,aj,al,b4,bw,cV,d,dn,dy,fC,fe,g6,kL,la,mB,mk,q5,rB,rC,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,K,ak,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local at=s.screens
local Z,M,N=a.clamp,math.min,math.max
local R=40
local function cG(l)return(l:gsub('%$(%d+)',function(j)return a.money(j*R)end))end
local nA={left={}}a.End=nA
local function S()return a.st.hero end
local function cN(ab,cL)return function()s.go(ab,cL)end end
local bw=zCc(7500);
local function dC()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local al=a.data(1525,49,49,nil)local function iq(ab)return a.readFile(ab)end
local cA
local function ag()if not cA then
cA=iq('simkeep.txt')or{}for B,L in ipairs({'stars','slots','worlds'})do
if type(cA[L])~='table'then cA[L]={}end
end
end
return cA
end
local ol=zCc(5176);
local rQ=zCc(3338);
local p5=zCc(5171);
local vs=zCc(7501);
local function Fx(l)return a.dmy(l.day,l.y0)end
local r8=zCc(5172);
function nA.mark(g,w)dC().m[g]=w end
local bP=zCc(3618);
local function c4(l,d8,r)return s.wrap(l,d8,r)[1]or''end
local g0=zCc(7502);
local Ei={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}
local gu=zCc(3619);
local function gz(b4,av,aW,aZ,cL)return function()s.ask(b4,av,aW,aZ,cL,true)end end
local hY=zCc(3920);
for g in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[g]=true end
local function uE(b)local e=0;for B,w in pairs(b.fame or{})do e=N(e,w)end return e end
local Q=zCc(7503);
local bI=zCc(7504);
local sX=zCc(7505);
local uz=zCc(7506);
local kv=zCc(7507);
local E7=zCc(7508);
local FA=E.die
function E.die()FA();pcall(E7)end
local As=zCc(7509);
local yO=zCc(3620);
local Fv=zCc(7510);
local Fw=zCc(7511);
at.dares=zCc(3621)
local function tO(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function zt(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local nS=zCc(7512);
local tN=zCc(7513);
local EK=zCc(7514);
at.aims=zCc(3133)
at.obit=zCc(4400)
local oH=2 zZz.oH0=oH;
local r3=zCc(5382);
local pt=at.dead
at.dead=zCc(7515)
local a4=zCc(7516);
local aK=zCc(7517);
local as=zCc(7518);
local t7=zCc(7519);
local j4='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local qY=setmetatable({t=function(i)return aK(al:get(i.i).t,i)end,x=function(i)return aK(al:get(i.i).x,i)end},{__index=zCc(7520)})for z in j4:gmatch('%S+')do ak.def(z,qY)end
local aS=zCc(7521);
local Eo={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local Fj=zCc(2573);
a.on('week',zCc(2574))local uW zZz.uW1=uW;
a.on('begin',zCc(3880))local GY=K.make
K.make=zCc(7522);
local Ew={14,16,8,-18,8,0,3}local f8=a.Family
local bn=f8 and f8.continueAs
if bn then f8.continueAs=zCc(7523); end
at.clan=zCc(3588)
local sK=zCc(5177);
local bD=zCc(5173);
at.slots=zCc(5174)
a.on('saved',function()
local q=a.st
local A=ag().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cA.slots[0]=r8()ol()end
end)a.on('forgot',function()ag().slots[0]=nil
ol()end)local Ag=zCc(7681);
local Jz=zCc(7682);
at.roster=zCc(4668)
at.bio=zCc(3339)
local I1=zCc(7683);
local function fA(j)return function()s.stack[#s.stack][2]=j;s.page=1 end end
at.help=zCc(3921)
at.menu=zCc(4395)
at.lang=zCc(7684)
local IY=at.start
at.start=zCc(5383)
local j=#s.dealsMore
s.dealsMore[j+1]={{'2S5','2S5'},'aims'}s.dealsMore[j+2]={{'2Rx','2Rx'},'dares'}s.dealsMore[j+3]={{'2TP','2TP'},'clan'}
Sim.coldEnv[2606]=function()return E,Eo,Fj,Fv,G,M,N,R,a,a4,aS,ag,ak,al,bw,d,dC,nS,ol,p5,tN,uE end
Sim.coldEnv[3118]=function()return EK,G,S,al,d,dC,gz,hY,nS,tN,tO,zt end
Sim.coldEnv[3374]=function()return Ag,G,a,al,d,iq,rQ,sX end
Sim.coldEnv[3630]=function()return E,Ei,Fw,G,S,_,a,ag,al,bP,c4,cG,cN,d,dC,g0,gz,hY,s,yO end
Sim.coldEnv[3886]=function()return G,I1,M,a,ag,al,c4,cG,d,dC,fA,gu,ol,p5,rQ,s,y,zZz end
Sim.coldEnv[4398]=function()return E,G,_,a,al,c4,cN,d,dC,g0,gu,kv,nA,r3,s,sX,uz,vs,y end
Sim.coldEnv[4654]=function()return Ag,G,Jz,ag,cN,d,gz,hY,r3,rQ,s,zZz end
Sim.coldEnv[5166]=function()return E,Fx,G,S,_,a,ag,bD,d,gz,ol,p5,r8,s,sK,y end
Sim.coldEnv[5422]=function()return IY,a,cN,d,r3,s,zZz end
Sim.coldEnv[7470]=function()return As,E,Ew,G,GY,K,M,N,Q,R,S,Z,a,a4,aK,ak,al,as,bI,bP,bn,bw,cG,cN,d,dC,j4,kv,nA,nS,p5,pt,r3,rQ,s,t7,tN,tO,uE,uz,vs,y,yO,zZz end
Sim.coldEnv[7726]=function()return R,a,d,dC,nA,s,uz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,_,ak,K,aj=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local Z,M,N,G=a.clamp,math.min,math.max,a.T
local function S()return a.st.hero end
local function aa()return a.st.day end
local al=a.data(1574,76,76,nil)local function dC()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+aj(120)}};q.dr=H end
return H
end
local bw=zCc(3125);
local aK=zCc(4927);
local gK=zCc(7685);
local a4=zCc(7686);
local bE=zCc(3126);
local cM=zCc(7687);
local h4=zCc(4404);
local bc=zCc(7688);
local aS,aJ
local as=zCc(4928);
local jj={}for k=1,3 do
jj[k]={function(i)return aK(al:get(i.key).o[k][1],i)end,function(i)
local D,H=al:get(i.key).o[k],dC()local n,v=D[2],H.d
if n then
if not v or v.st then return''end
local W=n[1]==0 or gK(n[1],n[2])v.q=Z(v.q+(W and n[3]or n[4]),0,100)n=as(W and n[5]or n[6],i)return aK((W or not D[4])and D[3]or D[4],i)..(n~=''and' '..n or'')..' '..aJ(12)
end
n=D.c
n=as((not n or gK(n[1],n[2])and(not n[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return n end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(n)return false
end}end
local DS={[59]=1,[60]=1,[63]=1,[64]=1,[67]=1,[69]=1,[71]=1}
local qQ={o=jj,who=zCc(4929),t=zCc(4930),x=zCc(4931)}ak.def('dr3',qQ)ak.def('dr2',setmetatable({o={jj[1],jj[2]}},{__index=qQ}))
aS=zCc(4112);
local yF=zCc(7689);
aJ=zCc(7690);
a.on('week',zCc(2575))a.on('begin',zCc(3881))if a.End then table.insert(a.End.left,zCc(7691))end
local function cW(cE,h,m)return function()local n=aJ(cE,h,m);if type(n)=='string'and n~=''then a.note(n)end end end
local yj=zCc(7692);
local h5=zCc(7693);
s.screens.dream=zCc(3623)
s.screens.opus=zCc(4405)
local eE=s.dealsMore
eE[#eE+1]={{'2d8','2d8'},'dream'}eE[#eE+1]={{'2d9','2d9'},'opus'}s.personMore[#s.personMore+1]=zCc(7694)

Sim.coldEnv[2607]=function()return E,M,N,a,a4,aJ,aS,aj,ak,al,bE,bw,dC,h4 end
Sim.coldEnv[3119]=function()return E,N,a,aj,al end
Sim.coldEnv[3631]=function()return E,G,S,a,aK,aa,al,bc,cW,d,dC,h5,s,yF,yj end
Sim.coldEnv[3887]=function()return a,aj end
Sim.coldEnv[4143]=function()return ak,al end
Sim.coldEnv[4399]=function()return G,N,a,a4,aa,al,cW,d,dC,h4,h5,yj end
Sim.coldEnv[4911]=function()return DS,E,G,K,M,S,Z,_,a,a4,aK,aa,aj,al,bw,cM,d,dC,h4 end
Sim.coldEnv[7727]=function()return E,G,K,M,N,S,Z,_,a,a4,aJ,aS,aa,aj,ak,al,as,bE,bc,bw,cM,d,dC,h4,s,y,yF end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,ak,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local at,Z,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local G=zCc(3626);
local function S()return a.st.hero end
local function aj(j)return a.rnd(j)end
local lH=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 ag_1 ag_2 ag_3 ag_4 ag_5 ag_6 ag_7 ag_8 ag_9 ag_10 ag_11 ag_12 ag_13 ag_14 ag_15 ag_16 ag_17 ag_18 ag_19 ag_20 ag_21 ag_22 ag_23 ag_24 ag_25 ag_26 ag_27 ag_28 ag_29 ag_30 lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz '
local al=a.data(1650,196,196,nil)local d3=zCc(3627);
local w6='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local uA=zCc(3118);
local bC,t6
local function hO()local m=a.st and a.year()or 1900
if m~=bC then bC,t6=m,uA(1);for k=2,9 do local u=uA(k);if m>=u[2]then t6=u end end end
return t6
end
local mm=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local EA=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dC()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+aj(200),q.day-30 end
return H
end
local aK=zCc(4932);
local a4=zCc(7695);
local jG=zCc(4933);
local ap=zCc(4934);
local ys=zCc(4935);
local lP=zCc(2576);
local oN=zCc(4936);
local dn=zCc(4937);
local B4=zCc(7696);
local e_=zCc(4938);
local dA=zCc(4939);
ak.def('echo',setmetatable({t=function(i)return aK(d3(i.k).t,i)end,x=function(i)return aK(d3(i.k).x,i)end},{__index=zCc(4940)}))local aS=zCc(2577);
local v5=at.scene
at.scene=zCc(4685)
a.on('week',zCc(2578))a.on('begin',zCc(3882))
a.End.left[#a.End.left+1]=zCc(7697)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aN=h and h.cost
if aN and(type(aN)=='function'or aN>0)then
h.cost=function(c,k)local w=type(aN)=='function'and aN(c,k)or aN
return a.st and w*hO()[z=='clothes'and 5 or 4]//100 or w
end
end
end
local o0,kL,HX=y.wage,y.yield,a.Body.points
function y.wage(c,aN)local w=o0(c,aN);return a.st and w*(100+hO()[3])//100 or w end
y.yield=zCc(7698);
a.Body.points=zCc(7699);
at.era=zCc(3628)
s.dealsMore[#s.dealsMore+1]={{'2yE','2yE'},'era'}
a.Echo={era=hO,push=aS,get=d3,state=dC}a.Echo.luxury=zCc(7700);
a.on('week',zCc(2579))a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or ak.waiting()>0 or E.age()<20 or b.cash<400*R then return end
local H=dC()if H.he or q.day-(H.hd or-2000)<1680 or aj(b.traits and b.traits.record and 12 or 160)>1 then return end
if aS('he_call',lP())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or ak.waiting()>0 or q.day<90 then return end
local H=dC()if q.day-(H.rd or-999)<672 or aj(14)>1 then return end
local dh,cI=H.rdu or 0,(a.year()>=1965 and 8 or 0)|(a.year()>=1995 and 16 or 0)
if dh|cI==63 then if q.day-H.rd<20*336 then return end dh=0 end
dh=dh|cI
local g=aj(6)while dh>>(g-1)&1==1 do g=g%6+1 end
if aS('rd_'..({'bell','nose','pies','mill','letters','goat'})[g]..'1',lP())then H.rd,H.rdu=q.day,dh|1<<(g-1)end
end)

Sim.coldEnv[2608]=function()return B4,E,N,R,_,a,a4,aS,aj,ak,d3,dC,hO,lP,uA end
Sim.coldEnv[3120]=function()return w6 end
Sim.coldEnv[3632]=function()return G,a,al,d,d3,hO,lH,s,w6 end
Sim.coldEnv[3888]=function()return a end
Sim.coldEnv[4656]=function()return EA,S,a,aj,ak,dC,lP,mm,v5 end
Sim.coldEnv[4912]=function()return B4,E,G,M,N,R,S,_,a,a4,aK,aj,ap,d,d3,dA,dC,dn,e_,jG,lP,oN,y,ys end
Sim.coldEnv[7728]=function()return HX,R,S,Z,a,aS,aj,d,hO,kL,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,ak,bO=a.L,a.U,a.Hero,a.Town,a.Scene,a.Story
local aO,ag=bO.STORIES,bO.kit
local V,aB,aw,bi,ea,cx,cM,un,bW,eL=ag.at,ag.pay,ag.calm,ag.fame,ag.train,ag.effect,ag.befriend,ag.depart,ag.near,ag.worked
local M,N,Z=math.min,math.max,a.clamp
local function S()return a.st.hero end
local hs=zCc(7701);
local function ba(l,aQ)l.cid=aQ end
local bM=zCc(7702);
local dR=zCc(7703);
local iV=zCc(7704);
local fh=zCc(7705);
local gI=zCc(7706);
local da=zCc(7707);
local k5=zCc(7708);
local zS=zCc(7709);
local Ab=zCc(7710);
local y9=zCc(7711);
local Db=zCc(7712);
local yP=zCc(7713);
local GV=zCc(7714);
local JX=zCc(7715);
local Ae=zCc(7716);
aO.other=zCc(7717)
aO.grown=zCc(7718)
aO.bench=zCc(7719)
aO.roof=zCc(7720)
aO.loan=zCc(7721)
aO.past=zCc(7722)
aO.pupil=zCc(7723)
aO.chair=zCc(7724)
aO.oppo=zCc(7725)
aO.pulse=zCc(7726)
aO.voyage=zCc(7727)
aO.memo=zCc(7728)
aO.apple=zCc(7729)
aO.share=zCc(7730)
aO.summer=zCc(7731)
local q2={35,43,50,58,65,73}local HN=zCc(7732);
local function nT()return true end
local DX={{{'other',nT},{'loan',nT},{'grown',fh,2},{'bench',function(b)return b.job end,2},{'roof',function(b)return not(b.home and b.home.own)end,1}},{{'pulse',nT},{'pupil',function(b)return b.skill>=50 end,2},{'oppo',function()return HN('biz')end,3},
{'chair',zCc(7733),1}},{{'voyage',nT},{'memo',nT},{'apple',nT},{'summer',gI,4},{'share',zCc(7734),1}},
}bO.turn=zCc(7735);
local ly=zCc(7736);
local bK=zCc(7737);
bO.later=zCc(7738);
local kR=10
local a8=zCc(2580);
a.on('week',zCc(2581))a.on('begin',function()a.st.tale=nil end)

Sim.coldEnv[2609]=function()return E,S,a,a8,ak,bO,kR,q2 end
Sim.coldEnv[7729]=function()return Ab,Ae,DX,Db,E,GV,JX,M,S,V,Z,a,aB,aw,bK,bM,bO,bW,ba,bi,cM,cx,d,dR,da,eL,ea,fh,gI,hs,iV,k5,ly,q2,un,y9,yP,zS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,s,E,ak=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local Z,M,N,au,aB,bj,aj=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local R,cm,p=40,{1,1},E.q
E.CAUSE.violence={'30A','30A'}local function q()
local l=a.st.sw
if not l then l={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=l end
return l
end
local hF=a.data(1846,16,16,nil)local xj=a.data(1862,3,3,nil)local iF=a.data(1865,10,10,nil)local l4=zCc(5399);
local ru=zCc(7739);
local p9=zCc(7740);
local fr=zCc(7741);
local ex=zCc(7742);
local b6=zCc(2582);
local pv=zCc(7743);
local n2=zCc(7744);
local jx=zCc(7745);
local hj=zCc(7746);
local ax=zCc(7747);
local Em={20,10,45,15,60}local dA=zCc(7748);
do
local f4=zCc(7749);
local mu={}for g=1,5 do mu[g]={function(i)return a.Story.sums(G(f4(i,g)[1]))end,function(i)return dA(f4(i,g)[2],i)end,can=function(i)
local D=f4(i,g)[2]local j=((type(D.lose)=='number'and D.lose or 0)+(D.buy or 0))*R
if j>0 and a.st.hero.cash<j then return ah(d(-4297),au(j))end
end}end
for B,j in ipairs({2,3,5})do ak.def('sw'..j,{t=function(i)return G(iF:get(i.k).t)end,x=zCc(7750),o=table.move(mu,1,j,1,{})})end
end
local function uS(A)return G(hF:get(3)[A.n])end
local ed=zCc(7751);
local iY=zCc(7752);
local aJ
local function cW(g,i)return function()local n=aJ(g,i)if a.st.hero.dead then a.forget();s.home('dead')elseif n then a.note(n)end
end end
aJ=zCc(7753)
local function aC(aW,g,i,ev,dF)return{'b',aW,cW(g,i),ev,dF}end
local cT=zCc(5400);
a.on('night',function(b8)local b,l,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or ak.waiting()>0 then return end
if l.gh and v>=l.gh then l.gh=nil;return ak.push('sw3',{k=8})end
if l.vd and v>=l.vd then l.vd=nil;return ak.push('sw3',{k=9})end
local ga=7-a.Civic.scales(c).safe
if v<(l.hd or 12)or a.Towns.gone(c)or ga<=0 then return end
if b.cash>=4*R and aj(1000)<=ga*(b8=='street'and 15 or 3)//2//((l.tf and l.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;ak.push('sw5',{k=6,m=M(120*R,N(3*R,b.cash*(15+aj(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*R and v>(l.lk or 0)and aj(1000)<=ga then
q().hd=v+25;ak.push('sw3',{k=7,m=M(90*R,N(3*R,b.cash//5))})end
end)a.on('week',zCc(2583))local jf=zCc(5435);
local aL=zCc(7754);
s.screens.street=zCc(5401)
s.screens.under=zCc(5436)
s.dealsMore[#s.dealsMore+1]={{'32x','32x'},'street'}s.dealsMore[#s.dealsMore+1]={{'33S','33S'},'under'}s.dealsMore[#s.dealsMore+1]={{'33m','33m'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
a.on('begin',function()a.st.sw=nil end)
Sim.coldEnv[2610]=function()return E,M,N,R,a,aB,aj,ak,b6,ex,hF,iY,l4,pv end
Sim.coldEnv[5426]=function()return E,G,R,Z,a,aC,aL,ah,au,bj,cT,cW,cm,d,ed,hF,iY,jf,l4,p9,q,ru,s end
Sim.coldEnv[7730]=function()return E,Em,G,M,N,R,Z,a,aB,ah,aj,ak,au,ax,b6,bj,cW,cm,d,dA,ed,ex,fr,hF,hj,iF,jx,l4,n2,p,p9,pv,q,ru,s,uS,xj end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,K,ag=a.L,a.T,a.Town,a.U,a.W,a.K
local bk=a.Towns
local Z,N,M,bj=a.clamp,math.max,math.min,a.hash
local nN={}a.State=nN
local nJ={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local mx={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local tu,tG={},{}for g,u in ipairs(nJ)do tu[u[1]]=g end
for g,u in ipairs(mx)do tG[u[1]]=g end
local c6=a.data(1875,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function ky(c)return c.nat or 1 end
local hO=zCc(2584);
local function ac(j)local q=a.st
q.nt=q.nt or{}local n=q.nt[j]if not n then
n={base=3+bj(q.seed,j,9701)%5,i=0,o=0,d={},e=hO()}n.r=n.base+n.e
q.nt[j]=n
end
return n
end
nN.rec=ac
function bk.ntax(c)return ac(ky(c)).r end
function bk.stateAcc(c)local b1=bk.capital(c)if not b1 then return end
if not b1.state then b1.state=0 end
return{b1.id,'state'},b1
end
function bk.canLend(c,O)local B,b1=bk.stateAcc(c)return b1 and b1.state-O>=-bk.people(b1)*400
end
bk.taxes=zCc(7755);
local vI=a.pay
function a.pay(aR,aq,O,aP)vI(aR,aq,O,aP)local nm=a.st and a.st.towns
if type(aq)=='table'and aq[2]=='state'then local n=ac(ky(nm[aq[1]]));n.i=n.i+O//100 end
if type(aR)=='table'and aR[2]=='state'then local n=ac(ky(nm[aR[1]]));n.o=n.o+O//100 end
end
local function ad(u,L)return u and u[L]or 0 end
local function O(c,L)
local j=0
local n=a.st.nt and a.st.nt[ky(c)]if n then for z in pairs(n.d)do local u=nJ[tu[z]];if(n.q and n.q[z]or 10)>=4 then j=j+ad(u and u[5],L)end end end
if c.big then for z in pairs(c.big)do local u=mx[tG[z]];if(c.bq and c.bq[z]or 10)>=4 then j=j+ad(u and u[6],L)end end end
return j
end
function nN.has(c,L)return O(c,L)>0 end
local aO=a.Rules
local HU,Iu=aO.pct,aO.scales
function aO.pct(c,bX)return N(10,HU(c,bX)+O(c,bX))end
function aO.scales(c,v)Iu(c,v)v.care,v.clean,v.safe=v.care+O(c,'care'),v.clean+O(c,'clean'),v.safe+O(c,'safe')
end
local G7=bk.market
function bk.market(c)local dg,eV,bY,i8=G7(c)if eV then
dg=dg+O(c,'reach')local hq=a.month()if not i8 and(hq==3 or hq==4)and O(c,'mud')>0 then dg=dg+15 end
dg=M(99,dg)end
return dg,eV,bY,i8
end
local H2=y.pull
function y.pull(c)return H2(c)+O(c,'pull')end
local oz=zCc(5673);
local H7=zCc(5674);
local Hi=zCc(5675);
local vr=zCc(5676);
function nN.next(j,n)return vr(j,n)end
local Hj=zCc(7756);
local function qC(c,u)return(u[3]+y.scan(c).res*u[4])*100,u[5]end
local Cz=zCc(5677);
local Cy=zCc(7757);
local Jm=zCc(7758);
local cA=zCc(7759);
a.on('week',zCc(2585))
a.on('year',zCc(7760))local function au(o)return a.money(o)end
s.screens.works=zCc(5678)
local vz=s.screens.office
s.screens.office=zCc(4403)
local k3=s.screens.city
s.screens.city=zCc(3396)

Sim.coldEnv[2611]=function()return Hj,Jm,a,ac,bk,cA,ky,mx,nJ,oz,qC end
Sim.coldEnv[3379]=function()return G,a,c6,d,k3,mx end
Sim.coldEnv[4403]=function()return a,vz end
Sim.coldEnv[5683]=function()return Cy,Cz,G,H7,Hi,K,N,a,ac,au,bk,c6,d,ky,mx,nJ,oz,qC,vr,y end
Sim.coldEnv[7731]=function()return Cy,Cz,G,K,M,Z,a,ac,ag,bj,bk,c6,hO,ky,mx,nJ,qC,tG,tu,vr,y end
end

end}
