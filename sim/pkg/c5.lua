return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,y,E,ag,aa,aj,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local au,X,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local o4={}a.Ties=o4
local G=zCc(3653);
local function ai(k)return a.rnd(k)end
local function S()return a.st.hero end
local function _()return a.st.day end
local ak=a.data(1470,48,48,nil)local function md()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=c end
return c
end
local function g1(g)for B,f in ipairs(S().pp)do if f.lt==g then return f end end end
local function fy(h)return h and not h.st and h end
local function qW(h)return a.year()-h.by end
local b3=zCc(3654);
local cT=zCc(4916);
local bw=zCc(4111);
local m8=zCc(4917);
local T=zCc(4918);
local eS=zCc(4919);
local k4=zCc(7485);
local e8=zCc(2569);
local AB=zCc(7486);
local eb=E.boss
local nM=zCc(3655);
local pe=a.People.cases
local aJ=zCc(3650);
local ba=zCc(3651);
local c6=zCc(4920);
local b6=zCc(4921);
local sI=zCc(3656);
local dT=zCc(7487);
local function bh(k)a.Self.fame(S().town,k)end
local zr=zCc(7488);
local bT=zCc(4922);
local q1,AL,rr,rs
local dM=zCc(4923);
local mt=zCc(3657);
q1=zCc(4924);
AL=zCc(7489);
rr=zCc(7490);
rs=zCc(7491);
o4.act=zCc(4925);
local function a8(i)return ak:get(i.key)end
local D,pw={},nil
for j=1,3 do
D[j]={function(i)local p=a8(i).o[j]local l=aJ(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end,function(i)pw=i.key<28;local n=dM(a8(i).o[j],i,pw);local h=n and md()[pw and'e'or'f'];if h and h.hist then h.last=i.key end;return n end,
can=function(i)local p=a8(i).o[j];local l=p.pay and sI(p,i);if l and S().cash<l then return dT(l)end end}end
local eO={t=function(i)return G(a8(i).t)end,x=function(i)return aJ(a8(i).x,i)end,o=D,who=zCc(4926)}
aj.def('tie3',eO)aj.def('tie2',setmetatable({o={D[1],D[2]}},{__index=eO}))local aS=zCc(2570);
o4.push=aS
local ad=zCc(7492);
local Hm=zCc(7493);
local Jl=zCc(2571);
local Jo=zCc(2572);
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or aj.waiting()>0 then return end
local c=md()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local x,f=fy(c.f),g1('f')if not b.jail then if not Jl(c,b)then Jo(c,b)end
elseif x and f and f.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;bw(x,ak:get(35).t);aS(35,mt(x,f))end
end)a.on('year',zCc(7494))a.on('begin',zCc(3879))local kF=y.yield
y.yield=zCc(7495);
local Hk=a.Law.open
a.Law.open=zCc(7496);
local dw=zCc(3658);
local k1=zCc(7497);
local AE=zCc(3652);
au.foe=function()return AE('e')end
au.friend=function()return AE('f')end
s.dealsMore[#s.dealsMore+1]={{'0g-','0g-'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'2MQ','2MQ'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7498)
o4.words=zCc(7499);

Sim.coldEnv[2605]=function()return E,Hm,J,M,R,X,_,a,aS,aa,ad,ag,ai,aj,ak,b3,bw,e8,eS,fy,g1,mt,nM,q1,qW,rs end
Sim.coldEnv[3629]=function()return E,G,M,N,R,S,X,_,a,aJ,aa,ak,b3,ba,d,dT,dw,eb,g1,k1,mt,nM,pe,qW,s,sI,y end
Sim.coldEnv[3885]=function()return a,aa,ai,fy,g1,nM,qW end
Sim.coldEnv[4141]=function()return a end
Sim.coldEnv[4909]=function()return AB,AL,E,G,M,N,R,S,T,X,_,a,aJ,aa,ai,ak,b3,b6,bT,ba,bh,bw,c6,cT,d,dT,e8,eS,eb,fy,g1,m8,md,o4,q1,rr,rs,sI,y,zr end
Sim.coldEnv[7469]=function()return AB,E,G,Hk,N,S,T,X,_,a,aJ,aS,ad,ag,ai,ak,b3,bw,cT,d,dM,dw,e8,fy,g1,k4,kF,md,mt,qW,rr,rs,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,J,aj,aa,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local au=s.screens
local X,M,N=a.clamp,math.min,math.max
local R=40
local function cG(l)return(l:gsub('%$(%d+)',function(k)return a.money(k*R)end))end
local nq={left={}}a.End=nq
local function S()return a.st.hero end
local function cW(ab,cJ)return function()s.go(ab,cJ)end end
local bw=zCc(7500);
local function dA()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1518,49,49,nil)local function ik(ab)return a.readFile(ab)end
local cA
local function ag()if not cA then
cA=ik('simkeep.txt')or{}for B,K in ipairs({'stars','slots','worlds'})do
if type(cA[K])~='table'then cA[K]={}end
end
end
return cA
end
local oa=zCc(5184);
local rH=zCc(3338);
local pV=zCc(5178);
local vg=zCc(7501);
local Fb=zCc(5179);
local r_=zCc(5180);
function nq.mark(g,w)dA().m[g]=w end
local bW=zCc(3618);
local function c3(l,d7,r)return s.wrap(l,d7,r)[1]or''end
local l5=zCc(7502);
local DX={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local gq=zCc(3619);
local function gw(b3,av,aY,a0,cJ)return function()s.ask(b3,av,aY,a0,cJ,true)end end
local hU=zCc(3920);
for g in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[g]=true end
local function uv(b)local e=0;for B,w in pairs(b.fame or{})do e=N(e,w)end return e end
local Q=zCc(7503);
local bI=zCc(7504);
local sQ=zCc(7505);
local uq=zCc(7506);
local kq=zCc(7507);
local EM=zCc(7508);
local Fe=E.die
function E.die()Fe();pcall(EM)end
local Aa=zCc(7509);
local yy=zCc(3620);
local E9=zCc(7510);
local Fa=zCc(7511);
au.dares=zCc(3621)
local function tE(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function zd(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local nI=zCc(7512);
local tD=zCc(7513);
local Ep=zCc(7514);
au.aims=zCc(3133)
au.obit=zCc(4400)
local ow=2 zZz.ow0=ow;
local rV=zCc(5397);
local pj=au.dead
au.dead=zCc(7515)
local a3=zCc(7516);
local aJ=zCc(7517);
local ar=zCc(7518);
local tZ=zCc(7519);
local j_='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local qO=setmetatable({t=function(i)return aJ(ak:get(i.i).t,i)end,x=function(i)return aJ(ak:get(i.i).x,i)end},{__index=zCc(7520)})for z in j_:gmatch('%S+')do aj.def(z,qO)end
local aS=zCc(7521);
local D2={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local EY=zCc(2573);
a.on('week',zCc(2574))local uO zZz.uO1=uO;
a.on('begin',zCc(3880))local GE=J.make
J.make=zCc(7522);
local Ea={14,16,8,-18,8,0,3}local f4=a.Family
local bn=f4 and f4.continueAs
if bn then f4.continueAs=zCc(7523); end
au.clan=zCc(3588)
local sD=zCc(5185);
local bD=zCc(5181);
au.slots=zCc(5182)
a.on('saved',function()
local q=a.st
local A=ag().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cA.slots[0]=r_()oa()end
end)a.on('forgot',function()ag().slots[0]=nil
oa()end)local z_=zCc(7524);
local Jb=zCc(7681);
au.roster=zCc(4668)
au.bio=zCc(3339)
local IF=zCc(7682);
local function fw(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
au.help=zCc(3921)
au.menu=zCc(4395)
local IB=au.start
au.start=zCc(5398)
local k=#s.dealsMore
s.dealsMore[k+1]={{'2S5','2S5'},'aims'}s.dealsMore[k+2]={{'2Rx','2Rx'},'dares'}s.dealsMore[k+3]={{'2TP','2TP'},'clan'}
Sim.coldEnv[2606]=function()return D2,E,E9,EY,G,M,N,R,a,a3,aS,ag,aj,ak,bw,d,dA,nI,oa,pV,tD,uv end
Sim.coldEnv[3118]=function()return Ep,G,S,ak,d,dA,gw,hU,nI,tD,tE,zd end
Sim.coldEnv[3374]=function()return G,a,ak,d,ik,rH,sQ,z_ end
Sim.coldEnv[3630]=function()return DX,E,Fa,G,S,a,ag,ak,bW,c3,cG,cW,d,dA,gw,hU,l5,s,yy end
Sim.coldEnv[3886]=function()return G,IF,M,a,ag,ak,c3,cG,d,dA,fw,gq,oa,pV,rH,s,y,zZz end
Sim.coldEnv[4398]=function()return E,G,a,aa,ak,c3,cW,d,dA,gq,kq,l5,nq,rV,s,sQ,uq,vg,y end
Sim.coldEnv[4654]=function()return G,Jb,ag,cW,d,gw,hU,rH,rV,s,z_,zZz end
Sim.coldEnv[5166]=function()return E,Fb,G,S,a,aa,ag,bD,d,gw,oa,pV,r_,s,sD,y end
Sim.coldEnv[5422]=function()return IB,a,cW,d,rV,s,zZz end
Sim.coldEnv[7470]=function()return Aa,E,Ea,G,GE,J,M,N,Q,R,S,X,a,a3,aJ,aj,ak,ar,bI,bW,bn,bw,cG,cW,d,dA,j_,kq,nI,nq,pV,pj,rH,rV,s,tD,tE,tZ,uq,uv,vg,y,yy,zZz end
Sim.coldEnv[7726]=function()return R,a,dA,nq,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aa,aj,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local X,M,N,G=a.clamp,math.min,math.max,a.T
local function S()return a.st.hero end
local function _()return a.st.day end
local ak=a.data(1567,76,76,nil)local function dA()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local bw=zCc(3125);
local aJ=zCc(4927);
local gJ=zCc(7683);
local a3=zCc(7684);
local bE=zCc(3126);
local cK=zCc(7685);
local h0=zCc(4404);
local ba=zCc(7686);
local aS,aI
local ar=zCc(4928);
local jh={}for j=1,3 do
jh[j]={function(i)return aJ(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],dA()local n,v=D[2],H.d
if n then
if not v or v.st then return''end
local W=n[1]==0 or gJ(n[1],n[2])v.q=X(v.q+(W and n[3]or n[4]),0,100)n=ar(W and n[5]or n[6],i)return aJ((W or not D[4])and D[3]or D[4],i)..(n~=''and' '..n or'')..' '..aI(12)
end
n=D.c
n=ar((not n or gJ(n[1],n[2])and(not n[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return n end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(n)return false
end}end
local Dw={[59]=1,[60]=1,[63]=1,[64]=1,[67]=1,[69]=1,[71]=1}
local qG={o=jh,who=zCc(4929),t=zCc(4930),x=zCc(4931)}aj.def('dr3',qG)aj.def('dr2',setmetatable({o={jh[1],jh[2]}},{__index=qG}))
aS=zCc(4112);
local yp=zCc(7687);
aI=zCc(7688);
a.on('week',zCc(2575))a.on('begin',zCc(3881))if a.End then table.insert(a.End.left,zCc(7689))end
local function cU(cE,h,m)return function()local n=aI(cE,h,m);if type(n)=='string'and n~=''then a.note(n)end end end
local x3=zCc(7690);
local h1=zCc(7691);
s.screens.dream=zCc(3623)
s.screens.opus=zCc(4405)
local gE=s.dealsMore
gE[#gE+1]={{'2d8','2d8'},'dream'}gE[#gE+1]={{'2d9','2d9'},'opus'}s.personMore[#s.personMore+1]=zCc(7692)

Sim.coldEnv[2607]=function()return E,M,N,a,a3,aI,aS,ai,aj,ak,bE,bw,dA,h0 end
Sim.coldEnv[3119]=function()return E,N,a,ai,ak end
Sim.coldEnv[3631]=function()return E,G,S,_,a,aJ,ak,ba,cU,d,dA,h1,s,x3,yp end
Sim.coldEnv[3887]=function()return a,ai end
Sim.coldEnv[4143]=function()return aj,ak end
Sim.coldEnv[4399]=function()return G,N,_,a,a3,ak,cU,d,dA,h0,h1,x3 end
Sim.coldEnv[4911]=function()return Dw,E,G,J,M,S,X,_,a,a3,aJ,aa,ai,ak,bw,cK,d,dA,h0 end
Sim.coldEnv[7727]=function()return E,G,J,M,N,S,X,_,a,a3,aI,aS,aa,ai,aj,ak,ar,bE,ba,bw,cK,d,dA,h0,s,y,yp end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,aa=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local au,X,M,N=s.screens,a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local G=zCc(3626);
local function S()return a.st.hero end
local function ai(k)return a.rnd(k)end
local lB=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 ag_1 ag_2 ag_3 ag_4 ag_5 ag_6 ag_7 ag_8 ag_9 ag_10 ag_11 ag_12 ag_13 ag_14 ag_15 ag_16 ag_17 ag_18 ag_19 ag_20 ag_21 ag_22 ag_23 ag_24 ag_25 ag_26 ag_27 ag_28 ag_29 ag_30 lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz '
local ak=a.data(1643,196,196,nil)local d2=zCc(3627);
local wU='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local ur=zCc(3118);
local bC,tY
local function hK()local m=a.st and a.year()or 1900
if m~=bC then bC,tY=m,ur(1);for j=2,9 do local u=ur(j);if m>=u[2]then tY=u end end end
return tY
end
local mf=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local Ef=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dA()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local aJ=zCc(4932);
local a3=zCc(7693);
local jE=zCc(4933);
local ap=zCc(4934);
local yc=zCc(4935);
local lI=zCc(2576);
local oC=zCc(4936);
local dM=zCc(4937);
local BJ=zCc(7694);
local eW=zCc(4938);
local dy=zCc(4939);
aj.def('echo',setmetatable({t=function(i)return aJ(d2(i.k).t,i)end,x=function(i)return aJ(d2(i.k).x,i)end},{__index=zCc(4940)}))local aS=zCc(2577);
local vU=au.scene
au.scene=zCc(4685)
a.on('week',zCc(2578))a.on('begin',zCc(3882))
a.End.left[#a.End.left+1]=zCc(7695)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aM=h and h.cost
if aM and(type(aM)=='function'or aM>0)then
h.cost=function(c,j)local w=type(aM)=='function'and aM(c,j)or aM
return a.st and w*hK()[z=='clothes'and 5 or 4]//100 or w
end
end
end
local oP,kF,HC=y.wage,y.yield,a.Body.points
function y.wage(c,aM)local w=oP(c,aM);return a.st and w*(100+hK()[3])//100 or w end
y.yield=zCc(7696);
a.Body.points=zCc(7697);
au.era=zCc(3628)
s.dealsMore[#s.dealsMore+1]={{'2yE','2yE'},'era'}
a.Echo={era=hK,push=aS,get=d2,state=dA}a.Echo.luxury=zCc(7698);
a.on('week',zCc(2579))a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or E.age()<20 or b.cash<400*R then return end
local H=dA()if H.he or q.day-(H.hd or-2000)<1680 or ai(b.traits and b.traits.record and 12 or 160)>1 then return end
if aS('he_call',lI())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or aj.waiting()>0 or q.day<90 then return end
local H=dA()if q.day-(H.rd or-999)<672 or ai(14)>1 then return end
local dg,cI=H.rdu or 0,(a.year()>=1965 and 8 or 0)|(a.year()>=1995 and 16 or 0)
if dg|cI==63 then if q.day-H.rd<20*336 then return end dg=0 end
dg=dg|cI
local g=ai(6)while dg>>(g-1)&1==1 do g=g%6+1 end
if aS('rd_'..({'bell','nose','pies','mill','letters','goat'})[g]..'1',lI())then H.rd,H.rdu=q.day,dg|1<<(g-1)end
end)

Sim.coldEnv[2608]=function()return BJ,E,N,R,a,a3,aS,aa,ai,aj,d2,dA,hK,lI,ur end
Sim.coldEnv[3120]=function()return wU end
Sim.coldEnv[3632]=function()return G,a,ak,d,d2,hK,lB,s,wU end
Sim.coldEnv[3888]=function()return a end
Sim.coldEnv[4656]=function()return Ef,S,a,ai,aj,dA,lI,mf,vU end
Sim.coldEnv[4912]=function()return BJ,E,G,M,N,R,S,a,a3,aJ,aa,ai,ap,d,d2,dA,dM,dy,eW,jE,lI,oC,y,yc end
Sim.coldEnv[7728]=function()return HC,R,S,X,a,aS,ai,d,hK,kF,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,y,aj,bN=a.L,a.U,a.Hero,a.Town,a.Scene,a.Story
local aN,ag=bN.STORIES,bN.kit
local Z,aB,aw,bh,d9,cy,cK,ue,bT,eI=ag.at,ag.pay,ag.calm,ag.fame,ag.train,ag.effect,ag.befriend,ag.depart,ag.near,ag.worked
local M,N,X=math.min,math.max,a.clamp
local function S()return a.st.hero end
local hp=zCc(7699);
local function bj(l,aP)l.cid=aP end
local bZ=zCc(7700);
local dO=zCc(7701);
local iQ=zCc(7702);
local fb=zCc(7703);
local ja=zCc(7704);
local c9=zCc(7705);
local k_=zCc(7706);
local zB=zCc(7707);
local zV=zCc(7708);
local yU=zCc(7709);
local CP=zCc(7710);
local yz=zCc(7711);
local GB=zCc(7712);
local Jy=zCc(7713);
local zY=zCc(7714);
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
local qT={35,43,50,58,65,73}local Hs=zCc(7730);
local function nJ()return true end
local DB={{{'other',nJ},{'loan',nJ},{'grown',fb,2},{'bench',function(b)return b.job end,2},{'roof',function(b)return not(b.home and b.home.own)end,1}},{{'pulse',nJ},{'pupil',function(b)return b.skill>=50 end,2},{'oppo',function()return Hs('biz')end,3},
{'chair',zCc(7731),1}},{{'voyage',nJ},{'memo',nJ},{'apple',nJ},{'summer',ja,4},{'share',zCc(7732),1}},
}bN.turn=zCc(7733);
local ls=zCc(7734);
local bK=zCc(7735);
bN.later=zCc(7736);
local kM=10
local a8=zCc(2580);
a.on('week',zCc(2581))a.on('begin',function()a.st.tale=nil end)

Sim.coldEnv[2609]=function()return E,S,a,a8,aj,bN,kM,qT end
Sim.coldEnv[7729]=function()return CP,DB,E,GB,Jy,M,S,X,Z,a,aB,aw,bK,bN,bT,bZ,bh,bj,c9,cK,cy,d,d9,dO,eI,fb,hp,iQ,ja,k_,ls,qT,ue,yU,yz,zB,zV,zY end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,s,E,aj=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local X,M,N,at,aB,bi,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local R,cm,p=40,{1,1},E.q
E.CAUSE.violence={'30A','30A'}local function q()
local l=a.st.sw
if not l then l={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=l end
return l
end
local hC=a.data(1839,16,16,nil)local w6=a.data(1855,3,3,nil)local iA=a.data(1858,10,10,nil)local lX=zCc(5414);
local rk=zCc(7737);
local pZ=zCc(7738);
local fn=zCc(7739);
local eu=zCc(7740);
local b6=zCc(2582);
local pl=zCc(7741);
local nT=zCc(7742);
local jv=zCc(7743);
local he=zCc(7744);
local ax=zCc(7745);
local D0={20,10,45,15,60}local dy=zCc(7746);
do
local f0=zCc(7747);
local mm={}for g=1,5 do mm[g]={function(i)return a.Story.sums(G(f0(i,g)[1]))end,function(i)return dy(f0(i,g)[2],i)end,can=function(i)
local D=f0(i,g)[2]local k=((type(D.lose)=='number'and D.lose or 0)+(D.buy or 0))*R
if k>0 and a.st.hero.cash<k then return ah(d(-4297),at(k))end
end}end
for B,k in ipairs({2,3,5})do aj.def('sw'..k,{t=function(i)return G(iA:get(i.k).t)end,x=zCc(7748),o=table.move(mm,1,k,1,{})})end
end
local function uK(A)return G(hC:get(3)[A.n])end
local eb=zCc(7749);
local iT=zCc(7750);
local aI
local function cU(g,i)return function()local n=aI(g,i)if a.st.hero.dead then a.forget();s.home('dead')elseif n then a.note(n)end
end end
aI=zCc(7751)
local function aC(aY,g,i,fv,dD)return{'b',aY,cU(g,i),fv,dD}end
local cR=zCc(5415);
a.on('night',function(b9)local b,l,v,c=a.st.hero,a.st.sw or{},a.st.day,E.town()if b.dead or b.jail or b.army or aj.waiting()>0 then return end
if l.gh and v>=l.gh then l.gh=nil;return aj.push('sw3',{k=8})end
if l.vd and v>=l.vd then l.vd=nil;return aj.push('sw3',{k=9})end
local f6=7-a.Civic.scales(c).safe
if v<(l.hd or 12)or a.Towns.gone(c)or f6<=0 then return end
if b.cash>=4*R and ai(1000)<=f6*(b9=='street'and 15 or 3)//2//((l.tf and l.tf[c.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;aj.push('sw5',{k=6,m=M(120*R,N(3*R,b.cash*(15+ai(20))//100))})
elseif b.home and b.home.town==c.id and b.cash>=10*R and v>(l.lk or 0)and ai(1000)<=f6 then
q().hd=v+25;aj.push('sw3',{k=7,m=M(90*R,N(3*R,b.cash//5))})end
end)a.on('week',zCc(2583))local jc=zCc(5633);
local aO=zCc(7752);
s.screens.street=zCc(5416)
s.screens.under=zCc(5634)
s.dealsMore[#s.dealsMore+1]={{'32x','32x'},'street'}s.dealsMore[#s.dealsMore+1]={{'33S','33S'},'under'}s.dealsMore[#s.dealsMore+1]={{'33m','33m'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}
a.on('begin',function()a.st.sw=nil end)
Sim.coldEnv[2610]=function()return E,M,N,R,a,aB,ai,aj,b6,eu,hC,iT,lX,pl end
Sim.coldEnv[5426]=function()return E,G,R,X,a,aC,aO,ah,at,bi,cR,cm,d,eb,hC,iT,jc,lX,pZ,q,rk end
Sim.coldEnv[5682]=function()return E,G,a,aC,ah,at,bi,cR,cU,cm,d,hC,jc,q,s end
Sim.coldEnv[7730]=function()return D0,E,G,M,N,R,X,a,aB,ah,ai,aj,at,ax,b6,bi,cU,cm,d,dy,eb,eu,fn,hC,he,iA,jv,lX,nT,p,pZ,pl,q,rk,s,uK,w6 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,y,s,J,ag=a.L,a.T,a.Town,a.U,a.W,a.K
local bk=a.Towns
local X,N,M,bi=a.clamp,math.max,math.min,a.hash
local nD={}a.State=nD
local nz={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local mp={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local tn,ty={},{}for g,u in ipairs(nz)do tn[u[1]]=g end
for g,u in ipairs(mp)do ty[u[1]]=g end
local c5=a.data(1868,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function kt(c)return c.nat or 1 end
local hK=zCc(2584);
local function ac(k)local q=a.st
q.nt=q.nt or{}local n=q.nt[k]if not n then
n={base=3+bi(q.seed,k,9701)%5,i=0,o=0,d={},e=hK()}n.r=n.base+n.e
q.nt[k]=n
end
return n
end
nD.rec=ac
function bk.ntax(c)return ac(kt(c)).r end
function bk.stateAcc(c)local b0=bk.capital(c)if not b0 then return end
if not b0.state then b0.state=0 end
return{b0.id,'state'},b0
end
function bk.canLend(c,O)local B,b0=bk.stateAcc(c)return b0 and b0.state-O>=-bk.people(b0)*400
end
bk.taxes=zCc(7753);
local vw=a.pay
function a.pay(aQ,as,O,aR)vw(aQ,as,O,aR)local nd=a.st and a.st.towns
if type(as)=='table'and as[2]=='state'then local n=ac(kt(nd[as[1]]));n.i=n.i+O//100 end
if type(aQ)=='table'and aQ[2]=='state'then local n=ac(kt(nd[aQ[1]]));n.o=n.o+O//100 end
end
local function ad(u,K)return u and u[K]or 0 end
local function O(c,K)
local k=0
local n=a.st.nt and a.st.nt[kt(c)]if n then for z in pairs(n.d)do local u=nz[tn[z]];if(n.q and n.q[z]or 10)>=4 then k=k+ad(u and u[5],K)end end end
if c.big then for z in pairs(c.big)do local u=mp[ty[z]];if(c.bq and c.bq[z]or 10)>=4 then k=k+ad(u and u[6],K)end end end
return k
end
function nD.has(c,K)return O(c,K)>0 end
local aN=a.Rules
local Hz,H7=aN.pct,aN.scales
function aN.pct(c,bV)return N(10,Hz(c,bV)+O(c,bV))end
function aN.scales(c,v)H7(c,v)v.care,v.clean,v.safe=v.care+O(c,'care'),v.clean+O(c,'clean'),v.safe+O(c,'safe')
end
local GO=bk.market
function bk.market(c)local df,eS,b7,i3=GO(c)if eS then
df=df+O(c,'reach')local hn=a.month()if not i3 and(hn==3 or hn==4)and O(c,'mud')>0 then df=df+15 end
df=M(99,df)end
return df,eS,b7,i3
end
local HH=y.pull
function y.pull(c)return HH(c)+O(c,'pull')end
local on=zCc(5678);
local HM=zCc(5679);
local GZ=zCc(5680);
local vf=zCc(5681);
function nD.next(k,n)return vf(k,n)end
local G_=zCc(7754);
local function qr(c,u)return(u[3]+y.scan(c).res*u[4])*100,u[5]end
local Cd=zCc(5682);
local Cc=zCc(7755);
local IZ=zCc(7756);
local cA=zCc(7757);
a.on('week',zCc(2585))
a.on('year',zCc(7758))local function at(o)return a.money(o)end
s.screens.works=zCc(5683)
local vn=s.screens.office
s.screens.office=zCc(4403)
local kY=s.screens.city
s.screens.city=zCc(3396)

Sim.coldEnv[2611]=function()return G_,IZ,a,ac,bk,cA,kt,mp,nz,on,qr end
Sim.coldEnv[3379]=function()return G,a,c5,d,kY,mp end
Sim.coldEnv[4403]=function()return a,vn end
Sim.coldEnv[5683]=function()return Cc,Cd,G,GZ,HM,J,N,a,ac,at,bk,c5,d,kt,mp,nz,on,qr,vf,y end
Sim.coldEnv[7731]=function()return Cc,Cd,G,J,M,X,a,ac,ag,bi,bk,c5,hK,kt,mp,nz,qr,tn,ty,vf,y end
end

end}
