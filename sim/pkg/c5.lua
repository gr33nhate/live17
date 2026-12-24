return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,w,E,af,_,am,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local nM={}a.Ties=nM
local G=zCc(3849);
local function ai(k)return a.rnd(k)end
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1320,48,48,nil)local function lc()
local q=a.st
local b=q.ties
if not b then b={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=b end
return b
end
local function gq(f)for C,g in ipairs(W().pp)do if g.lt==f then return g end end end
local function fh(h)return h and not h.st and h end
local function po(h)return a.year()-h.by end
local bQ=zCc(3850);
local cE=zCc(5129);
local be=zCc(4130);
local q9=zCc(5130);
local S=zCc(5131);
local eo=zCc(5132);
local j5=zCc(7695);
local eE=zCc(2569);
local yA=zCc(7696);
local dH=E.boss
local mz=zCc(3851);
local nW=a.People.cases
local aO=zCc(3846);
local aY=zCc(3847);
local cS=zCc(5133);
local bR=zCc(5134);
local rb=zCc(3852);
local dy=zCc(7697);
local function bw(k)a.Self.fame(W().town,k)end
local xA=zCc(7698);
local cP=zCc(5135);
local pt,yK,pU,pV
local dP=zCc(5136);
local lq=zCc(3853);
pt=zCc(5137);
yK=zCc(7699);
pU=zCc(7700);
pV=zCc(7701);
nM.act=zCc(5138);
local function bc(i)return ak:get(i.key)end
local D,n9={},nil
for j=1,3 do
D[j]={function(i)local p=bc(i).o[j]local n=aO(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not n:find(d(-5996),1,true)then n=n..d(-5997)end
return n
end,function(i)n9=i.key<28;local l=dP(bc(i).o[j],i,n9);local h=l and lc()[n9 and'e'or'f'];if h and h.hist then h.last=i.key end;return l end,
can=function(i)local p=bc(i).o[j];local n=p.pay and rb(p,i);if n and W().cash<n then return dy(n)end end}end
local el={t=function(i)return G(bc(i).t)end,x=function(i)return aO(bc(i).x,i)end,o=D,who=zCc(5139)}
am.def('tie3',el)am.def('tie2',setmetatable({o={D[1],D[2]}},{__index=el}))local aM=zCc(2570);
nM.push=aM
local ab=zCc(7702);
local EZ=zCc(7703);
local GY=zCc(2571);
local G0=zCc(2572);
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.army or q.way or am.waiting()>0 then return end
local b=lc()b.pf,b.pn,b.pm=c.sex==2,c.n,c.name
local x,g=fh(b.f),gq('f')if not c.jail then if not GY(b,c)then G0(b,c)end
elseif x and g and g.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;be(x,ak:get(35).t);aM(35,lq(x,g))end
end)a.on('year',zCc(7704))a.on('begin',zCc(3889))local jJ=w.yield
w.yield=zCc(7705);
local EX=a.Law.open
a.Law.open=zCc(7706);
local da=zCc(3854);
local j2=zCc(7707);
local yD=zCc(3848);
as.foe=function()return yD('e')end
as.friend=function()return yD('f')end
s.dealsMore[#s.dealsMore+1]={{'0c+','0c+'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'26I','26I'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=zCc(7708)
nM.words=zCc(7709);

Sim.coldEnv[2602]=function()return E,EZ,J,L,Q,V,Y,_,a,aM,ab,af,ai,ak,am,bQ,be,eE,eo,fh,gq,lq,mz,pV,po,pt end
Sim.coldEnv[3882]=function()return E,G,L,N,Q,V,W,Y,_,a,aO,aY,ai,ak,bQ,d,dH,da,dy,fh,gq,j2,lq,mz,nW,po,rb,s,w end
Sim.coldEnv[4138]=function()return a end
Sim.coldEnv[5162]=function()return E,G,L,N,Q,S,V,W,Y,_,a,aO,aY,ai,ak,bQ,bR,be,bw,cE,cP,cS,d,dH,dy,eE,eo,fh,gq,lc,nM,pU,pV,pt,q9,rb,w,xA,yA,yK end
Sim.coldEnv[7722]=function()return E,EX,G,N,S,V,W,Y,a,aM,aO,ab,af,ai,ak,bQ,be,cE,d,dP,da,eE,fh,gq,j5,jJ,lc,lq,pU,pV,po,s,yA end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,J,am,_,G=a.L,a.U,a.Hero,a.Town,a.W,a.Scene,a.People,a.T
local as=s.screens
local V,L,N=a.clamp,math.min,math.max
local Q=40
local function cp(n)return(n:gsub('%$(%d+)',function(k)return a.money(k*Q)end))end
local mh={left={}}a.End=mh
local function W()return a.st.hero end
local function dk(ah,cw)return function()s.go(ah,cw)end end
local be=zCc(7710);
local function dc()local q=a.st
local H=q.fin
if not H then H={m={},heads={},hon=0,used={},al={},ad={}};q.fin=H end
return H
end
local ak=a.data(1368,49,49,nil)local function hC(ah)return a.readFile(ah)end
local cl
local function af()if not cl then
cl=hC('simkeep.txt')or{}for C,I in ipairs({'stars','slots','worlds'})do
if type(cl[I])~='table'then cl[I]={}end
end
end
return cl
end
local mU=zCc(5405);
local p9=zCc(3339);
local ow=zCc(5399);
local tT=zCc(7711);
local CP=zCc(5400);
local qq=zCc(5401);
function mh.mark(f,y)dc().m[f]=y end
local bV=zCc(3627);
local function cO(n,dV,r)return s.wrap(n,dV,r)[1]or''end
local k3=zCc(7712);
local BK={0,-100,25,-34,95,-31,40,13,59,81,0,42,-59,81,-40,13,-95,-31,-25,-34,0,-100}local fT=zCc(3628);
local function gz(bQ,au,aU,a3,cw)return function()s.ask(bQ,au,aU,a3,cw,true)end end
local function jz(bQ,az,a3,q)return{'img',62,function(t,h,m,r)s.round(h,m,r,56)if a3 then s.foot(h,m,r,56);s.hit(h,m,r,56,a3);s.chevron(h+r-14,m+28)end
if q~=nil then fT(t,h+22,m+28,13,q);h,r=h+36,r-36 end
s.bold(h+10,m+5,cO(bQ,18,r-36),18)
s.text(h+10,m+30,cO(az,15,r-36),15)end}end
for f in('end_ask slots roster bio help obit '):gmatch('%S+')do s.bare[f]=true end
local function s1(c)local e=0;for C,y in pairs(c.fame or{})do e=N(e,y)end return e end
local M=zCc(7713);
local bt=zCc(7714);
local rj=zCc(7715);
local sX=zCc(7716);
local kZ=zCc(7717);
local Cr=zCc(7718);
local CR=E.die
function E.die()CR();pcall(Cr)end
local yg=zCc(7719);
local wS=zCc(3629);
local CN=zCc(7720);
local CO=zCc(7721);
as.dares=zCc(3630)
local function r6(i)local h=i[1]=='cap'and a.money(i[6])..'.'or'';return{i[3][1]..h,i[3][2]..h}end
local function xo(i)return'+1 '..a.lower(G(E.STATS[i[4]][1]))end
local r5=zCc(7722);
local r4=zCc(7723);
local B7=zCc(7724);
as.aims=zCc(3124)
as.obit=zCc(4617)
local ng=2 zZz.ng0=ng;
local ql=zCc(5454);
local n_=as.dead
as.dead=zCc(7725)
local br=zCc(7726);
local aO=zCc(7727);
local an=zCc(7728);
local sv=zCc(7729);
local i2='wo_street wo_bust wo_book wo_chest wo_ghost wo_debt wo_old wo_thief wo_work wo_seer dy_will dy_relic dy_done dy_fail dy_cousin dy_tree dy_photo dy_sausage dy_rumble '
local pg=setmetatable({t=function(i)return aO(ak:get(i.i).t,i)end,x=function(i)return aO(ak:get(i.i).x,i)end},{__index=zCc(7730)})for z in i2:gmatch('%S+')do am.def(z,pg)end
local aM=zCc(7731);
local BQ={'wo_street wo_bust wo_book ','wo_street wo_work wo_book ','wo_bust wo_chest wo_book ','wo_thief wo_book ','wo_street wo_book ','wo_debt ','wo_debt '}
local CC=zCc(2573);
a.on('week',zCc(2574))local tj zZz.tj1=tj;
a.on('begin',zCc(3890))local Ef=J.make
J.make=zCc(7732);
local BX={14,16,8,-18,8,0,3}local fu=a.Family
local bv=fu and fu.continueAs
if bv then fu.continueAs=zCc(7733); end
as.clan=zCc(3597)
local q4=zCc(5406);
local by=zCc(5402);
as.slots=zCc(5403)
a.on('saved',function()
local q=a.st
local A=af().slots[0]if not A or A.day//28~=q.day//28 or A.y0~=q.y0 or A.seed~=q.seed then
cl.slots[0]=qq()mU()end
end)a.on('forgot',function()af().slots[0]=nil
mU()end)local x4=zCc(7734);
local GN=zCc(7735);
as.roster=zCc(4888)
as.bio=zCc(3340)
local Gg=zCc(7736);
local function eZ(k)return function()s.stack[#s.stack][2]=k;s.page=1 end end
as.help=zCc(4115)
as.menu=zCc(4612)
local Gc=as.start
as.start=zCc(5455)
local k=#s.dealsMore
s.dealsMore[k+1]={{'2Bz','2Bz'},'aims'}s.dealsMore[k+2]={{'2Bp','2Bp'},'dares'}s.dealsMore[k+3]={{'2DH','2DH'},'clan'}
Sim.coldEnv[2603]=function()return BQ,CC,CN,E,G,L,N,Q,a,aM,af,ak,am,be,br,d,dc,mU,ow,r4,r5,s1 end
Sim.coldEnv[3115]=function()return B7,G,W,ak,d,dc,gz,jz,r4,r5,r6,xo end
Sim.coldEnv[3371]=function()return G,a,ak,d,hC,p9,rj,x4 end
Sim.coldEnv[3627]=function()return BK,CO,E,G,W,a,af,ak,bV,cO,cp,d,dc,dk,gz,jz,k3,s,wS end
Sim.coldEnv[3883]=function()return G,L,a,af,dc,mU,ow,p9,w,zZz end
Sim.coldEnv[4139]=function()return G,Gg,a,ak,cO,cp,d,eZ,s end
Sim.coldEnv[4651]=function()return E,G,_,a,ak,cO,d,dc,dk,fT,k3,kZ,mh,ql,rj,s,sX,tT,w end
Sim.coldEnv[4907]=function()return G,GN,af,d,dk,gz,jz,p9,ql,s,x4,zZz end
Sim.coldEnv[5419]=function()return CP,E,G,Gc,W,_,a,af,by,d,dk,gz,mU,ow,q4,ql,qq,s,w,zZz end
Sim.coldEnv[7723]=function()return BX,E,Ef,G,J,L,M,N,Q,V,W,a,aO,ak,am,an,bV,be,br,bt,bv,cp,d,dc,dk,i2,kZ,mh,n_,ow,p9,ql,r4,r5,r6,s,s1,sX,sv,tT,w,wS,yg,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,_,am,J,ai=a.L,a.U,a.Hero,a.Town,a.People,a.Scene,a.W,a.rnd
local V,L,N,G=a.clamp,math.min,math.max,a.T
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1417,76,76,nil)local function dc()local q=a.st
local H=q.dr
if not H then H={d0=q.hero.day0,past={},o={},z={w=q.day+40+ai(120)}};q.dr=H end
return H
end
local be=zCc(3116);
local aO=zCc(5140);
local f7=zCc(7737);
local br=zCc(7738);
local bz=zCc(3117);
local eu=zCc(7739);
local hj=zCc(4621);
local aY=zCc(7740);
local aM,aD
local an=zCc(5141);
local iu={}for j=1,3 do
iu[j]={function(i)return aO(ak:get(i.key).o[j][1],i)end,function(i)
local D,H=ak:get(i.key).o[j],dc()local l,v=D[2],H.d
if l then
if not v or v.st then return''end
local aa=l[1]==0 or f7(l[1],l[2])v.q=V(v.q+(aa and l[3]or l[4]),0,100)l=an(aa and l[5]or l[6],i)return aO((aa or not D[4])and D[3]or D[4],i)..(l~=''and' '..l or'')..' '..aD(12)
end
l=D.c
l=an((not l or f7(l[1],l[2])and(not l[3]or H.z.q>=55))and D.y or D.n or D.y,i,i.key>=59 and 2 or i.key>=49 and 1)if not D.y.ask then return l end
table.remove(a.st.scenes,1)s.back();s.go('dream')a.note(l)return false
end}end
local o9={o=iu,who=function(i)return i.n and i end,
t=zCc(5142),x=zCc(5143)}am.def('dr3',o9)am.def('dr2',setmetatable({o={iu[1],iu[2]}},{__index=o9}))aM=zCc(4131);
local wJ=zCc(7741);
aD=zCc(7742);
a.on('week',zCc(2575))a.on('begin',zCc(3891))if a.End then table.insert(a.End.left,zCc(7743))end
local function cG(cr,h,m)return function()local l=aD(cr,h,m);if type(l)=='string'and l~=''then a.note(l)end end end
local wq=zCc(7744);
local hk=zCc(7745);
s.screens.dream=zCc(3632)
s.screens.opus=zCc(4622)
local f1=s.dealsMore
f1[#f1+1]={{'2N0','2N0'},'dream'}f1[#f1+1]={{'2N1','2N1'},'opus'}s.personMore[#s.personMore+1]=zCc(7746)

Sim.coldEnv[2604]=function()return E,L,N,a,aD,aM,ai,ak,am,be,br,bz,dc,hj end
Sim.coldEnv[3116]=function()return E,N,a,ai,ak end
Sim.coldEnv[3628]=function()return E,G,W,Y,a,aO,aY,ak,cG,d,dc,hk,s,wJ,wq end
Sim.coldEnv[3884]=function()return a,ai end
Sim.coldEnv[4140]=function()return ak,am end
Sim.coldEnv[4652]=function()return G,N,Y,a,ak,br,cG,d,dc,hj,hk,wq end
Sim.coldEnv[5164]=function()return E,G,J,L,V,W,Y,_,a,aO,ai,ak,be,br,d,dc,eu,hj end
Sim.coldEnv[7724]=function()return E,G,J,L,N,V,W,Y,_,a,aD,aM,aY,ai,ak,am,an,be,br,bz,d,dc,eu,hj,s,w,wJ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,w,am,_=a.L,a.U,a.Hero,a.Town,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local G=zCc(3635);
local function W()return a.st.hero end
local function ai(k)return a.rnd(k)end
local ky=' ask put sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger fk_fire fk_fire1 fk_fire2 fk_sign fk_sign1 fk_sign2 fk_med fk_med1 fk_med2 fk_card fk_card1 fk_card2 fk_door fk_door1 fk_door2 le_write le_yes le_no er_steam er_jazz er_bust er_ration er_build er_space er_queue er_boom er_net ea_steam ea_jazz ea_bust ea_ration ea_build ea_space ea_queue ea_boom ea_net er_pay er_lost tl_shut tl_warn tl_sick tl_empty tl_tax ax_rum ax_son ax_mach ax_weak ax_poach ax_old ax_cut rn_1 rn_2 rn_3 rn_4 rn_5 rn_6 rn_7 lx_soup lx_glove lx_twin lx_tip he_call he_pick he_train1 he_train2 he_train3 he_casino1 he_casino2 he_casino3 he_museum1 he_museum2 he_museum3 he_mint1 he_mint2 he_mint3 he_run he_split he_loud he_cop he_back he_rage rd_bell1 rd_bell2 rd_bell3 rd_nose1 rd_nose2 rd_nose3 rd_pies1 rd_pies2 rd_pies3 rd_mill1 rd_mill2 rd_mill3 rd_letters1 rd_letters2 rd_letters3 rd_goat1 rd_goat2 rd_goat3 bg_1 bg_2 bg_3 bg_4 '
local ak=a.data(1493,138,138,nil)local dA=zCc(3636);
local vl='steam 1900 0 90 100 100 45 25 0 caught -4|jazz 1920 4 100 100 108 55 20 1 caught 4 talk 2|bust 1930 -8 100 85 88 35 40 0 prey 15 scare 2|ration 1939 -4 130 115 100 60 18 -1 sneak 6 talk -3|build 1946 7 100 100 110 70 16 0 talk 4 prey -10|space 1958 5 100 100 106 45 25 1 caught 3|queue 1973 -4 100 120 94 60 18 -1 talk 5|boom 1983 6 100 110 115 40 30 -1 scare 4|net 1996 3 100 90 100 30 50 0 caught 7 sneak -5 prey -15'
local sY=zCc(3111);
local bp,st
local function g1()local m=a.st and a.year()or 1900
if m~=bp then bp,st=m,sY(1);for j=2,9 do local u=sY(j);if m>=u[2]then st=u end end end
return st
end
local u7=' b_river=doctor/doctor/bank wk:j2=pupil/drill m1=bridge m6=pot/pot/geranium wk:r3=driver/driver d_wallet=will/pigeon ring_fix=film st_kid=school/boss wk:r5=violin d_old=books d_strike=union d_invent=-/method g2=bench g4=grid d_dunce=dunce d_night=born d_case=honest sd_share=fair/judge sd_key=key/keybad sd_exam=prof/noexam '
local B_=' doctor13201 bank10181 pupil5112 drill5112 bridge4100 geranium8180 pot3090 driver14221 will6160 pigeon5140 film5121 school12201 boss8151 violin8181 books3100 union6140 method7150 bench5140 grid5101 dunce12221 born16240 honest6140 fair7160 judge7160 key5120 keybad5120 prof9170 noexam9170 '
local function dc()local q=a.st
local H=q.ech or{}q.ech=H
if not H.due then H.due,H.sown,H.did,H.done,H.nx,H.last={},{},{},H.done or{},q.day+80+ai(200),q.day-30 end
return H
end
local aO=zCc(5144);
local br=zCc(7747);
local iP=zCc(5145);
local al=zCc(5146);
local wz=zCc(5147);
local kG=zCc(2576);
local nm=zCc(5148);
local dP=zCc(5149);
local et=zCc(5150);
local dm=zCc(5151);
am.def('echo',setmetatable({t=function(i)return aO(dA(i.k).t,i)end,x=function(i)return aO(dA(i.k).x,i)end},{__index=zCc(5152)}))local aM=zCc(2577);
a.on('decode',zCc(7748))local ur=as.scene
as.scene=zCc(4902)
a.on('week',zCc(2578))a.on('begin',zCc(3892))
a.End.left[#a.End.left+1]=zCc(7749)
for z in('buy_food meal dine clothes'):gmatch('%S+')do
local h=a.A.by[z]local aI=h and h.cost
if aI and(type(aI)=='function'or aI>0)then
h.cost=function(b,j)local y=type(aI)=='function'and aI(b,j)or aI
return a.st and y*g1()[z=='clothes'and 5 or 4]//100 or y
end
end
end
local ny,jJ,Fe=w.wage,w.yield,a.Body.points
function w.wage(b,aI)local y=ny(b,aI);return a.st and y*(100+g1()[3])//100 or y end
w.yield=zCc(7750);
a.Body.points=zCc(7751);
as.era=zCc(3637)
s.dealsMore[#s.dealsMore+1]={{'2bw','2bw'},'era'}
a.Echo={era=g1,push=aM,get=dA,state=dc}a.on('week',zCc(2579))a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or E.age()<20 or c.cash<400*Q then return end
local H=dc()if H.he or q.day-(H.hd or-2000)<1680 or ai(c.traits and c.traits.record and 12 or 160)>1 then return end
if aM('he_call',kG())then H.hd=q.day end
end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or am.waiting()>0 or q.day<90 then return end
local H=dc()if q.day-(H.rd or-999)<336 or ai(14)>1 then return end
if aM('rd_'..({'bell','nose','pies','mill','letters','goat'})[ai(6)]..'1',kG())then H.rd=q.day end
end)
Sim.coldEnv[2605]=function()return E,N,Q,_,a,aM,ai,am,br,dA,dc,g1,kG,sY end
Sim.coldEnv[3117]=function()return vl end
Sim.coldEnv[3629]=function()return G,a,ak,d,dA,g1,ky,s,vl end
Sim.coldEnv[3885]=function()return a end
Sim.coldEnv[4909]=function()return B_,W,a,ai,am,dc,kG,u7,ur end
Sim.coldEnv[5165]=function()return E,G,L,N,Q,W,_,a,aO,ai,al,br,d,dA,dP,dc,dm,et,iP,kG,nm,w,wz end
Sim.coldEnv[7725]=function()return Fe,Q,V,W,a,d,g1,jJ,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ag,s,E,am=a.L,a.T,a.F,a.U,a.Hero,a.Scene
local V,L,N,aq,aA,a6,ai=a.clamp,math.min,math.max,a.money,a.pay,a.hash,a.rnd
local Q,b5,p=40,{1,1},E.q
E.CAUSE.violence={'2bx','2bx'}local function q()
local n=a.st.sw
if not n then n={r=0,ht={},g={},tf={},dd={},k=0,rk=0,en=0,nb=0};a.st.sw=n end
return n
end
local gU=a.data(1631,16,16,nil)local vw=a.data(1647,3,3,nil)local ix=a.data(1650,10,10,nil)local kV=zCc(5647);
local pM=zCc(7752);
local oy=zCc(7753);
local eS=zCc(7754);
local d3=zCc(7755);
local bR=zCc(2580);
local n1=zCc(7756);
local mE=zCc(7757);
local iJ=zCc(7758);
local gD=zCc(7759);
local aF=zCc(7760);
local BN={20,10,45,15,60}local dm=zCc(7761);
do
local fC=zCc(7762);
local lm={}for f=1,5 do lm[f]={function(i)return a.Story.sums(G(fC(i,f)[1]))end,function(i)return dm(fC(i,f)[2],i)end}end
for C,k in ipairs({2,3,5})do am.def('sw'..k,{t=function(i)return G(ix:get(i.k).t)end,x=function(i)return G(ix:get(i.k).x)end,o=table.move(lm,1,k,1,{})})end
end
local function tf(A)return G(gU:get(3)[A.n])end
local dH=zCc(7763);
local h1=zCc(7764);
local aD
local function cG(f,i)return function()local l=aD(f,i)if a.st.hero.dead then a.forget();s.home('dead')elseif l then a.note(l)end
end end
aD=zCc(7937)
local function aB(aU,f,i,eY,df)return{'b',aU,cG(f,i),eY,df}end
local cB=zCc(5648);
a.on('night',function(cM)local c,n,v,b=a.st.hero,a.st.sw or{},a.st.day,E.town()if c.dead or c.jail or c.army or am.waiting()>0 then return end
if n.gh and v>=n.gh then n.gh=nil;return am.push('sw3',{k=8})end
if n.vd and v>=n.vd then n.vd=nil;return am.push('sw3',{k=9})end
local fw=7-a.Civic.scales(b).safe
if v<(n.hd or 12)or a.Towns.gone(b)or fw<=0 then return end
if c.cash>=4*Q and ai(1000)<=fw*(cM=='street'and 15 or 3)//2//((n.tf and n.tf[b.id]or 0)>=60 and 5 or 1)then
q().hd=v+25;am.push('sw5',{k=6,m=L(120*Q,N(3*Q,c.cash*(15+ai(20))//100))})
elseif c.home and c.home.town==b.id and c.cash>=10*Q and v>(n.lk or 0)and ai(1000)<=fw then
q().hd=v+25;am.push('sw3',{k=7,m=L(90*Q,N(3*Q,c.cash//5))})end
end)a.on('week',zCc(2581))local iq=zCc(5679);
local aJ=zCc(7938);
s.screens.street=zCc(5649)
s.screens.under=zCc(5680)
s.dealsMore[#s.dealsMore+1]={{'2ei','2ei'},'street'}s.dealsMore[#s.dealsMore+1]={{'2fD','2fD'},'under'}s.dealsMore[#s.dealsMore+1]={{'2fX','2fX'},'under',function()return a.st.sw and a.st.sw.ms~=nil end}

Sim.coldEnv[2606]=function()return E,L,N,Q,a,aA,ai,am,bR,d3,gU,h1,kV,n1 end
Sim.coldEnv[5678]=function()return E,G,Q,V,a,a6,aB,aJ,ag,aq,b5,cB,cG,d,dH,gU,h1,iq,kV,oy,pM,q,s end
Sim.coldEnv[7726]=function()return BN,E,G,L,N,Q,V,a,a6,aA,ag,ai,aq,bR,d,d3,dm,eS,gD,gU,iJ,ix,kV,mE,n1,oy,p,pM,q,vw end
Sim.coldEnv[7982]=function()return E,G,L,N,Q,V,a,aA,aF,ag,ai,am,aq,b5,bR,cG,d,d3,dH,dm,eS,gU,iJ,kV,mE,n1,oy,p,pM,q,s,tf end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,w,s,J,af=a.L,a.T,a.Town,a.U,a.W,a.K
local a1=a.Towns
local V,N,L,a6=a.clamp,math.max,math.min,a.hash
local ms={}a.State=ms
local mp={{'rail',1860,0,0},{'water',1880,14,52,{sick=-30,clean=1}},{'univ',1890,10,60,{}},
{'med',1890,9,40,{care=1,sick=-10}},{'police',1900,7,30,{crime=-20,safe=1}},{'power',1910,22,80,{trade=8}},{'roads',1925,18,70,{reach=4,mud=1}},{'air',1935,16,60,{reach=2}},{'housing',1955,25,90,{pull=5,care=1}},}local lp={{'station',1880,20000,4,30,{reach=3,pull=5},1500,'rail'},
{'paving',1870,10000,3,20,{clean=1,mud=1},600},{'water',1880,15000,5,30,{sick=-30,clean=1},1000},{'square',1880,12000,3,20,{pull=5,clean=1},800},{'hospital',1890,30000,4,40,{care=1},2000,nil,'hospital'},{'tram',1895,30000,6,50,{trade=6,pull=5},3000},
{'power',1905,25000,5,40,{trade=5,safe=1},1500},{'stadium',1925,40000,4,40,{pull=5},4000,nil,'stadium'},}local rS,r_={},{}for f,u in ipairs(mp)do rS[u[1]]=f end
for f,u in ipairs(lp)do r_[u[1]]=f end
local cR=a.data(1660,0,21,"|n_rail:01|n_water:02|n_univ:03|n_med:04|n_police:05|n_power:06|n_roads:07|n_air:08|n_housing:09|t_station:0A|t_paving:0B|t_water:0C|t_square:0D|t_hospital:0E|t_tram:0F|t_power:0G|t_stadium:0H|up:0I|down:0J|times:0K|start:0L")local function jt(b)return b.nat or 1 end
local g1=zCc(2582);
local function Z(k)local q=a.st
q.nt=q.nt or{}local l=q.nt[k]if not l then
l={base=3+a6(q.seed,k,9701)%5,i=0,o=0,d={},e=g1()}l.r=l.base+l.e
q.nt[k]=l
end
return l
end
ms.rec=Z
function a1.ntax(b)return Z(jt(b)).r end
function a1.stateAcc(b)local bO=a1.capital(b)if not bO then return end
if not bO.state then bO.state=0 end
return{bO.id,'state'},bO
end
function a1.canLend(b,K)local C,bO=a1.stateAcc(b)return bO and bO.state-K>=-a1.people(bO)*400
end
a1.taxes=zCc(7939);
local t5=a.pay
function a.pay(aW,at,K,aL)t5(aW,at,K,aL)local l7=a.st and a.st.towns
if type(at)=='table'and at[2]=='state'then local l=Z(jt(l7[at[1]]));l.i=l.i+K//100 end
if type(aW)=='table'and aW[2]=='state'then local l=Z(jt(l7[aW[1]]));l.o=l.o+K//100 end
end
local function ab(u,I)return u and u[I]or 0 end
local function K(b,I)
local k=0
local l=a.st.nt and a.st.nt[jt(b)]if l then for z in pairs(l.d)do local u=mp[rS[z]];if(l.q and l.q[z]or 10)>=4 then k=k+ab(u and u[5],I)end end end
if b.big then for z in pairs(b.big)do local u=lp[r_[z]];if(b.bq and b.bq[z]or 10)>=4 then k=k+ab(u and u[6],I)end end end
return k
end
function ms.has(b,I)return K(b,I)>0 end
local a7=a.Rules
local Fa,FJ=a7.pct,a7.scales
function a7.pct(b,bK)return N(10,Fa(b,bK)+K(b,bK))end
function a7.scales(b,v)FJ(b,v)v.care,v.clean,v.safe=v.care+K(b,'care'),v.clean+K(b,'clean'),v.safe+K(b,'safe')
end
local Ep=a1.market
function a1.market(b)local c0,eo,bS,ie=Ep(b)if eo then
c0=c0+K(b,'reach')local gJ=a.month()if not ie and(gJ==3 or gJ==4)and K(b,'mud')>0 then c0=c0+15 end
c0=L(99,c0)end
return c0,eo,bS,ie
end
local Fi=w.pull
function w.pull(b)return Fi(b)+K(b,'pull')end
local m7=zCc(5913);
local Fo=zCc(5914);
local EA=zCc(5915);
local tS=zCc(5916);
function ms.next(k,l)return tS(k,l)end
local EB=zCc(7940);
local function oW(b,u)return(u[3]+w.scan(b).res*u[4])*100,u[5]end
local Ac=zCc(5917);
local z9=zCc(7941);
local Gz=zCc(7942);
local cl=zCc(7943);
a.on('week',zCc(2583))
a.on('year',zCc(7944))local function aq(o)return a.money(o)end
s.screens.works=zCc(5918)
local tZ=s.screens.office
s.screens.office=zCc(4620)
local lx=s.screens.city
s.screens.city=zCc(3593)

Sim.coldEnv[2607]=function()return EB,Gz,Z,a,a1,cl,jt,lp,m7,mp,oW end
Sim.coldEnv[3631]=function()return G,a,cR,d,lp,lx end
Sim.coldEnv[4655]=function()return a,tZ end
Sim.coldEnv[5935]=function()return Ac,EA,Fo,G,J,N,Z,a,a1,aq,cR,d,jt,lp,m7,mp,oW,tS,w,z9 end
Sim.coldEnv[7983]=function()return Ac,G,J,L,V,Z,a,a1,a6,af,cR,g1,jt,lp,mp,oW,rS,r_,tS,w,z9 end
end

end}
