-- 12_ui_shell.lua: 480x800 monochrome shell: five root tabs, start menu, creator, map, city scales
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

local UI = { edit = '', lat = false, cap = true, walkMsg = nil, scaleCid = nil, scaleIdx = 1, arch = {} }
V.UI = UI

local function here() return W.S(V.hero) end
local function home() V.screen = here() and 'place' or 'map' end

-- Row 1: the same status line as everywhere. Row 2: menu, date, and the two ways to move time.
function UI.topBar(onMap)
  V.cut(0, 0, 480, 78)
  V.statusLine()
  V.line(0, 77, 479, 77); V.line(60, 36, 60, 77)
  for i = 0, 2 do V.ink(15, 46 + i * 9, 30, 4) end
  V.hit(0, 35, 60, 43, V.go('menu'), L('Меню','Menu'))
  local wd = V.weekday()
  V.bold(68, 39, V.weekdays()[wd], 130, 18); V.text(68, 58, V.stamp(0), 130, 16)
  V.hit(62, 36, 137, 41, V.go('season'), L('Календарь','Calendar'))
  if onMap and V.sel ~= V.hero and W.routeSteps(V.sel) then
    V.card(204, 39, 142, 35, V.go('trip'))
    V.bold(206, 46, L('В путь','Set off'), 138, 19, true)
  elseif V.Week then
    local J = V.Jobs and V.Jobs.current
    local a, b = L('Смена','Shift'), L('впереди','ahead')
    if V.Trip and V.Trip.away() then a, b = L('В командировке','Away'), L('план недели','week plan')
    elseif V.Runs and V.Runs.away() then a, b = L('В рейсе','On a run'), L('дорога домой','the way home')
    elseif not J then a, b = L('Без работы','No job'), L('план недели','week plan')
    elseif wd > 5 then a, b = L('Выходной','Day off'), L('план недели','week plan')
    elseif J.lastShiftDay == V.elapsed then b = L('позади','is over') end
    V.line(200, 36, 200, 77)
    V.bold(208, 39, a, 122, 18); V.text(208, 58, b, 122, 16); V.bold(333, 43, '›', 16, 24)
    V.hit(201, 36, 150, 41, V.go(V.Runs and V.Runs.away() and 'run' or 'week_plan'), L('План недели','Week plan'))
  end
  UI.skips(77)
end
-- The two ways to move time; after the report the same screen comes back
function UI.live(n)
  if V.Runs and V.Runs.locked() then return end
  if V.screen ~= 'week_report' then UI.from = { V.screen, V.filter, V.page } end
  V.Week.advanceTurn(n)
end
function UI.resume()
  local f = UI.from
  UI.from = nil
  if f and App.screens[f[1]] and V.person.alive then V.screen, V.filter, V.page, V.navFilter = f[1], f[2], f[3], true
  else V.screen = here() and 'place' or 'map' end
end

-- Woodcut pictures. Each is a few one-pixel lines that walk only over black, two letters a point
local PIC = {
  map = { 26, 24, 'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:' },
  place = { 26, 24, 'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW' },
  hero = { 22, 24, '=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV' },
  lady = { 22, 24, '=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV' },
  deals = { 26, 24, ';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE' },
  journal = { 27, 24, 'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ' },
  flag = { 13, 13, ',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*' },
  layers = { 14, 13, '4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9' },
  aim = { 13, 13, '5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868' },
  peak = { 24, 22, '8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@' },
  pine = { 22, 23, '=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ' },
  sea = { 24, 22, 'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR' },
  hut = { 24, 22, 'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR' },
  lorry = { 20, 12, ')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:' },
  bus = { 20, 12, '+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:' },
  train = { 23, 13, '1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5=' },
  plane = { 23, 12, 'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>' },
  call = { 20, 12, '3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:' },
}
function V.pic(name, x, y, keep)
  local d = PIC[name]
  if not d then return end
  x, y = round(x) - d[1], round(y + V.oy) - d[2]
  if keep and d.x == x and d.y == y then for k = 1, #d.p do V.g:polyline(d.p[k]) end; return end
  if keep then d.x, d.y, d.p = x, y, {} end
  for w in d[3]:gmatch('%S+') do
    local t = { w:byte(1, -1) }
    for k = 1, #t do t[k] = t[k] - (t[k] > 92 and 41 or 40) + (k % 2 == 1 and x or y) end
    if keep then d.p[#d.p + 1] = t end
    if #t == 4 and not keep then V.g:line(t[1], t[2], t[3], t[4]) else V.g:polyline(t) end
  end
end
function UI.dock()
  local tabs = V.ru and {'Карта','Место','Герой','Дела','Дневник'} or {'Map','Place','Hero','Affairs','Journal'}
  local targets = {'map', 'place', 'hero', 'deals', 'journal'}
  V.cut(0, 704, 480, 96); V.line(0, 705, 479, 705)
  for i = 1, 5 do
    local x = (i - 1) * 96
    local active = (V.screen == targets[i]) or (i == 1 and V.screen == 'world')
    V.hit(x, 706, 96, 94, function() V.open(targets[i], 1); V.layerKey = nil end, tabs[i])
    if active then V.ink(x + 8, 706, 80, 6) end
    V.pic(i == 3 and V.person and V.person.sex == 2 and 'lady' or targets[i], x + 48, 743, V.g.polyline ~= nil)
    if active then V.bold(x, 774, tabs[i], 96, 16, true) else V.text(x, 774, tabs[i], 96, 16, true) end
  end
end
-- Day and week stand at the top right of every screen of a life in progress
function UI.skips(h)
  if not (V.Week and V.person and V.person.alive and V.playing()) then return false end
  V.cut(351, 35, 129, h - 35)
  for i, n in ipairs({ 1, 7 }) do
    local x = 352 + (i - 1) * 64
    V.ink(x, 35, 2, h - 35)
    V.hit(x, 35, 64, h - 35, function() UI.live(n) end, i == 1 and L('День','Day') or L('Неделя','Week'))
    local m = fl((35 + h) / 2) - 9
    for k = 1, i do
      local q, t = x + 33 - i * 7 + (k - 1) * 13, {}
      for r = 0, 10 do local w = 1 + min(r, 10 - r) * 2; local l, e = q, q + w; if r % 2 == 1 then l, e = e, l end; t[#t + 1] = l; t[#t + 1] = m - 6 + r; t[#t + 1] = e; t[#t + 1] = m - 6 + r end
      V.g:polyline(t)
    end
    V.bold(x + 2, m + 8, i == 1 and L('День','Day') or L('Неделя','Week'), 61, 15, true)
  end
  return true
end

-- ============================================================================
-- START, SAVES, ROSTER
-- ============================================================================
local function drawStart()
  local idx = Store and Store.loadIndex()
  V.header('LIFE 17   /   ' .. App.ver)
  V.icon(240, 160, 2)
  V.bold(8, 258, L('Симулятор жизни','Life Simulator'), 464, 29, true)
  local lastS = idx and idx.slots[idx.lastSlot or 0]
  local y = 308
  if lastS then
    V.btn(8, y, 464, 76, L('Продолжить: ','Continue: ') .. lastS.heroName .. ' · ' .. lastS.dateStr, function() Store.loadSlot(lastS.sid) end)
    y = y + 86
  end
  V.btn(8, y, 464, 70, L('Новая жизнь','New life'), function() V.Guide.newGame() end)
  V.btn(8, y + 78, 464, 62, L('Случайная судьба','Random fate'), function()
    V.pending, V.nn, V.nd, V.start, V.draft = 1, 2, 5, App.cfg.defaultStartYear or 1932, ''
    V.candidate = nil; Hero.reroll()
    local S = V.Story
    V.originPick = S and (1 + fl(V.now() / 7) % #S.ORIGINS) or 1
    V.screen = S and 'origin' or 'creator'
  end)
  V.btn(8, y + 148, 228, 62, L('Сохранения','Saves'), V.go('slots'))
  V.btn(244, y + 148, 228, 62, L('Миры и судьбы','Worlds and lives'), function() V.open('roster', 2) end)
  if idx and idx.hasLegacy11 then
    V.btn(8, y + 218, 464, 56, L('Перенести мир 1.1 (#','Import 1.1 save (#') .. tostring(idx.legacySeed) .. ')', V.go('import11'))
  end
  V.btn(8, 722, 150, 64, V.ru and 'English' or 'Русский', V.otherLang)
  V.btn(322, 722, 150, 64, L('Выход','Exit'), V.quit)
  V.btn(165, 722, 150, 64, L('Как играть','How to play'), function() V.Guide.topic = nil; V.screen = 'help' end)
end

local function drawImport11()
  V.header(L('Мир из версии 1.1', 'A world from 1.1'))
  V.wrap(L('Найдено сохранение 1.1. Исходный файл не изменится. Как продолжить?',
           'A 1.1 save was found. The original file stays untouched. How to continue?'), 84)
  V.btn(8, 240, 464, 72, L('Жить в этом мире','Live in this world'), function() Store.importLegacy11(true, 1) end)
  V.btn(8, 328, 464, 72, L('Открыть как атлас','Open as an atlas'), function() Store.importLegacy11(false, 2) end)
  V.bottom(V.go('start'))
end

local function drawSlots()
  local idx = Store.loadIndex()
  V.header(L('Сохранения', 'Saves'))
  local alive = V.playing()
  for sid = 0, 5 do
    local y = 70 + sid * 100
    local s = idx.slots[sid]
    V.card(8, y, 464, 94)
    V.bold(18, y + 8, sid == 0 and L('Авто','Auto') or (L('Ячейка ','Slot ') .. sid), 130, 18)
    if s then
      V.bold(150, y + 8, s.heroName .. ' · ' .. V.dollars(s.money), 310, 18)
      V.text(18, y + 32, s.dateStr .. ' · ' .. s.placeName, 440, 17)
    else
      V.text(150, y + 8, L('пусто','empty'), 310, 18)
    end
    if s then
      V.btn(14, y + 54, 148, 36, L('Открыть','Open'), function()
        if sid ~= 0 and idx.slots[0] then
          V.confirm(L('Открыть ячейку ','Open slot ') .. sid .. '?', L('Текущая жизнь в автосохранении будет заменена этой. Если она нужна, сначала запишите её в свободную ячейку.', 'The current autosaved life will be replaced. If you need it, save it to a free slot first.'), function() Store.loadSlot(sid) end, L('Открыть','Open'))
        else Store.loadSlot(sid) end
      end)
    end
    if alive and sid > 0 then
      V.btn(s and 166 or 14, y + 54, 148, 36, L('Записать','Save'), function()
        local function save() if Store.saveSlot(sid, true) then V.err = L('Записано в ячейку ','Saved to slot ') .. sid .. '.' end end
        if s then V.confirm(L('Перезаписать ячейку ','Overwrite slot ') .. sid .. '?', s.heroName .. ', ' .. s.dateStr .. L('. Эта запись исчезнет.', '. This save will be lost.'), save, L('Перезаписать','Overwrite')) else save() end
      end)
    end
    if s and (sid > 0 or not alive) then
      V.btn(318, y + 54, 148, 36, L('Удалить','Delete'), function()
        V.confirm(L('Удалить сохранение?','Delete this save?'), s.heroName .. ', ' .. s.dateStr .. L('. Вернуть его будет нельзя.', '. It cannot be restored.'), function() Store.deleteSlot(sid) end, L('Удалить','Delete'))
      end)
    end
  end
  V.bottom(V.go(alive and 'menu' or 'start'))
end

local function drawRoster()
  local idx = Store.loadIndex()
  V.header(L('Картотека', 'Library'))
  V.tabs({L('Герои','Heroes'), L('Миры','Worlds'), L('Биографии','Lives')})
  local list = {}
  if V.filter == 1 then for hid = 1, idx.nextHid do list[#list + 1] = idx.heroes[hid] end
  elseif V.filter == 2 then for wid = 1, idx.nextWid do list[#list + 1] = idx.worlds[wid] end
  else for i = #idx.bios, 1, -1 do list[#list + 1] = idx.bios[i] end end
  local a, b = V.pager(640, #list, 5)
  if #list == 0 then
    V.wrap(V.filter == 1 and L('Здесь появятся герои, которых вы сохраните в редакторе.','Heroes you save in the creator appear here.')
      or V.filter == 2 and L('Здесь появятся миры, в которых вы уже жили.','Worlds you have lived in appear here.')
      or L('Здесь останутся прожитые жизни.','Finished lives stay here.'), 240, 444, 28)
  end
  for k = a, b do
    local e = list[k]
    local y = 212 + (k - a) * 84
    V.card(8, y, 464, 76)
    if V.filter == 1 then
      V.bold(18, y + 10, e.name .. ', ' .. e.age, 250, 20)
      V.text(18, y + 42, table.concat(e.stats, ' · '), 250, 18)
      V.btn(276, y + 12, 92, 52, L('Играть','Play'), function() V.candidate = Store.loadHeroTemplate(e.hid); V.draft = ''; V.originPick = 1; V.screen = 'new' end)
      V.btn(372, y + 12, 92, 52, L('Убрать','Remove'), function()
        V.confirm(L('Убрать героя?','Remove the hero?'), e.name .. L(' исчезнет из картотеки. Начатые жизни останутся.', ' will leave the library. Lives already started are kept.'), function() Store.deleteHeroTemplate(e.hid) end, L('Убрать','Remove'))
      end)
    elseif V.filter == 2 then
      V.bold(18, y + 10, e.label .. '  ·  ' .. e.baseYear, 300, 20)
      V.text(18, y + 42, L('Стран: ','Countries: ') .. e.nations .. ' · ' .. L('размер ','size ') .. e.sizeId, 300, 18)
      V.btn(326, y + 12, 138, 52, L('Выбрать','Use'), function()
        V.draft = tostring(e.seed); V.pending = e.sizeId; V.mode = e.profile
        V.nn = e.nations; V.nd = e.density; V.pendingChance = e.chance; V.start = e.baseYear
        V.candidate = nil; V.Guide.hid = nil; V.screen = 'pick'
      end)
    else
      V.bold(18, y + 10, e.name .. ' (' .. e.years .. ')', 440, 20)
      V.text(18, y + 42, e.epitaph, 440, 18)
      V.hit(8, y, 464, 76, function() UI.bio = e.sid; V.screen = 'bio' end)
    end
  end
  V.bottom(V.go(V.playing() and 'menu' or 'start'))
end

local function drawBio()
  local txt = UI.bio and Store.readCompletedBio(UI.bio)
  V.header(L('Прожитая жизнь','A finished life'))
  V.wrap(txt or L('Подробности не сохранились.','No details are left.'), 80, 444, 26)
  V.bottom(function() V.open('roster', 3) end)
end

-- ============================================================================
-- NEW LIFE: world → hero → origin
-- ============================================================================
local TOWNS = { 2, 3, 5, 7, 9 }
-- How people lived in that year: one line, so that the number means something
local ERA = {
  { 1925, {'Лошади, паровозы, керосин. Письмо идёт неделю.', 'Horses, steam and kerosene. A letter takes a week.'} },
  { 1945, {'Автомобили, радио, первые самолёты.', 'Motor cars, radio, the first aeroplanes.'} },
  { 1970, {'Шоссе, холодильники, телевизор у соседей.', 'Highways, fridges, a television next door.'} },
  { 1995, {'Телевизор у всех, компьютер в институте.', 'A television for all, a computer at the institute.'} },
  { 9999, {'Интернет, потом и телефон в кармане.', 'The internet, then a phone in every pocket.'} },
}
-- A sketch of the future world: the island grows with the size, borders and towns follow the scales
local function sketch(x, y, w, h, size, nations, towns)
  V.box(x, y, w, h); V.box(x + 3, y + 3, w - 6, h - 6)
  local cx, cy = x + w / 2, y + h / 2
  local rx, ry = (w / 2 - 14) * (0.46 + size * 0.135), (h / 2 - 12) * (0.46 + size * 0.135)
  local BUMP = { 94, 100, 88, 97, 82, 92, 100, 90, 96, 84, 93, 100, 87, 95, 90, 98, 83, 92, 99, 88 }
  local function rim(a, k) -- a = 0..20 round the island
    local n = fl(a) % 20
    local r = (BUMP[n + 1] + (BUMP[(n + 1) % 20 + 1] - BUMP[n + 1]) * (a - fl(a))) / 100 * k
    local t = a * math.pi / 10
    return cx + rx * r * math.cos(t), cy + ry * r * math.sin(t)
  end
  for e = 1, 3 do -- the shore and two lines of water along it, as on old maps
    local pts = {}
    for a = 0, 20 do local u, v = rim(a, 1 + (e - 1) * 4 / rx); pts[#pts + 1], pts[#pts + 2] = round(u), round(v + V.oy) end
    if e == 1 then V.g:polyline(pts) else for a = e, 19, 2 do V.line(pts[a * 2 - 1], pts[a * 2] - V.oy, pts[a * 2 + 1], pts[a * 2 + 2] - V.oy) end end
  end
  if nations > 1 then
    for n = 0, nations - 1 do
      local a = 20 * n / nations + 1
      for k = 1, 9, 2 do -- a dashed, slightly crooked border
        local u, v = rim(a + (k % 4 - 1) * 0.22, k / 10); local q, r = rim(a + (k % 4 - 1) * 0.1, (k + 1.1) / 10)
        V.line(u, v, q, r)
      end
    end
  end
  for n = 0, nations - 1 do
    local a, part = 20 * n / nations + 1, 20 / nations
    for t = 1, towns do
      local u, v = rim(a + part * (0.14 + 0.72 * ((t * 0.618 + n * 0.21) % 1)), 0.3 + 0.56 * ((t * 0.414 + 0.1 + n * 0.17) % 1))
      if t == 1 then V.ink(u - 3, v - 3, 7, 7); V.cut(u - 1, v - 1, 3, 3) else V.ink(u - 1, v - 1, 3, 3) end
    end
  end
end
-- Four climates, each with its own small engraving
local function sunPic(x, y)
  for k = 0, 15 do
    local a, r = k * math.pi / 8, k % 2 == 0 and 21 or 17
    V.line(x + 12 * math.cos(a), y + 12 * math.sin(a), x + r * math.cos(a), y + r * math.sin(a))
  end
  local pts = {}
  for k = 0, 16 do local a = k * math.pi / 8; pts[#pts + 1], pts[#pts + 2] = round(x + 9 * math.cos(a)), round(y + V.oy + 9 * math.sin(a)) end
  V.g:polyline(pts)
  for k = -2, 6, 2 do local q = math.sqrt(81 - k * k); V.line(x + k * 0.4, y + k, x + q, y + k) end
end

local function drawNewWorld()
  V.draft = V.draft or ''
  V.mode = V.mode or 1
  local lo, hi = App.cfg.minStartYear, App.cfg.maxStartYear
  V.start = clamp(V.start or 1932, lo, hi)
  V.header(L('Мир', 'The world') .. (V.candidate and ' · ' .. V.candidate.name or ''))
  local size, nations, density = V.pending or 1, V.nn or 2, V.nd or 5
  local each = density + fl(density * 0.7) + 1
  local dims = ({{30,20},{40,30},{50,40},{60,50}})[size]
  sketch(8, 68, 184, 124, size, nations, each)
  local era; for _, e in ipairs(ERA) do if V.start < e[1] then era = L(e[2][1], e[2][2]); break end end
  V.wrapAt(era, 204, 74, 264, 24, 3)
  V.text(204, 150, L('До ', 'Up to ') .. nations * each .. L(' городов и сёл', ' towns and villages'), 264, 17)
  V.text(204, 172, size >= 3 and L('Создаётся дольше обычного', 'Takes longer to create') or L('Создаётся быстро', 'Quick to create'), 264, 17)

  local function row(y, name, value) V.text(14, y, name, 150, 19); V.bold(168, y - 1, value, 200, 20) end
  row(206, L('Год начала', 'First year'), tostring(V.start))
  V.scale(92, 236, 296, V.start - lo + 1, hi - lo + 1, lo, hi, function(k) V.start = lo + k - 1 end, 20)
  V.btn(8, 226, 60, 50, '-1', function() V.start = max(lo, V.start - 1) end)
  V.btn(412, 226, 60, 50, '+1', function() V.start = min(hi, V.start + 1) end)
  row(300, L('Размер карты', 'Map size'), ({L('малая','small'), L('средняя','medium'), L('большая','large'), L('огромная','huge')})[size])
  V.scale(26, 330, 428, size, 4, L('малая, 30 × 20', 'small, 30 × 20'), L('огромная, 60 × 50', 'huge, 60 × 50'), function(k) V.pending = k end)
  row(390, L('Стран', 'Countries'), tostring(nations))
  V.scale(26, 420, 182, nations, 6, '1', '6', function(k) V.nn = k end)
  local di = 3; for k, v in ipairs(TOWNS) do if v == density then di = k end end
  V.text(258, 390, L('Городов', 'Towns'), 84, 19); V.bold(346, 389, ({L('мало','few'), L('немного','some'), L('обычно','normal'), L('много','many'), L('тесно','crowded')})[di], 124, 20)
  V.scale(272, 420, 182, di, 5, L('мало','few'), L('тесно','crowded'), function(k) V.nd = TOWNS[k] end)
  V.text(14, 482, L('Климат', 'Climate'), 150, 19)
  for k, m in ipairs({ 2, 3, 4, 1 }) do -- from cold to hot, the mixed one apart
    local x = 8 + (k - 1) * 117
    V.card(x, 508, 113, 90, function() V.mode = m end)
    if m == 2 then V.pic('pine', x + 56, 538) elseif m == 3 then V.pic('hut', x + 56, 538) elseif m == 4 then sunPic(x + 56, 538) else V.pic('peak', x + 56, 538) end
    V.text(x + 4, 570, W.profiles()[m], 105, 17, true)
    if V.mode == m then V.box(x + 3, 511, 107, 84); V.box(x + 4, 512, 105, 82) end
  end
  V.card(8, 612, 464, 62, V.go('code'))
  V.text(22, 621, L('Код мира', 'World code'), 130, 19); V.bold(168, 620, V.draft == '' and L('случайный', 'random') or V.draft, 270, 20)
  V.text(22, 646, L('один код всегда даёт один и тот же мир', 'the same code always gives the same world'), 420, 16)
  V.bold(448, 628, '›', 20, 26)
  V.btn(8, 722, 148, 66, L('Назад','Back'), V.go('pick'))
  V.btn(164, 722, 308, 66, V.Story and L('Дальше: судьба','Next: fate') or L('Начать жизнь','Start Life'), function()
    if not V.candidate then Hero.reroll() end
    if V.Story then V.originPick = V.originPick or 1; V.screen = 'origin' else UI.startLife() end
  end)
end

local function drawCode()
  V.header(L('Код мира', 'World code'))
  V.wrap(L('Код можно записать и дать другу: при тех же шкалах у него будет такая же карта. Пустая строка значит случайный мир.', 'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'), 78, 444, 26)
  V.card(8, 190, 464, 78)
  V.bold(18, 212, V.draft == '' and L('случайный', 'random') or V.draft .. (#V.draft < 7 and '_' or ''), 444, 30, true)
  for k = 1, 12 do
    local s = ({ [10] = L('Стереть', 'Clear'), [11] = '0', [12] = '‹' })[k] or tostring(k)
    V.btn(8 + (k - 1) % 3 * 157, 292 + fl((k - 1) / 3) * 88, 150, 80, s, function()
      if k == 10 then V.draft = '' elseif k == 12 then V.draft = V.draft:sub(1, -2) elseif #V.draft < 7 then V.draft = V.draft .. s end
    end)
  end
  V.btn(8, 722, 464, 66, L('Готово', 'Done'), V.go('new'))
end

local function drawCreator()
  local p = V.candidate or Hero.reroll()
  local left = Hero.freePoints(p)
  V.header(L('Герой', 'Hero'))
  V.card(8, 66, 464, 114)
  Hero.portrait(18, 70, p, 0.95)
  V.bold(130, 74, p.name, 336, 22)
  V.text(130, 104, (p.sex == 1 and L('Муж.','Male') or L('Жен.','Female')) .. ' · ' .. V.years(p.age), 210, 18)
  V.btn(130, 132, 165, 44, L('Имя','Name'), function() UI.edit = p.name; UI.lat = not V.ru; UI.cap = true; V.screen = 'letter' end)
  V.btn(300, 132, 164, 44, L('Внешность','Looks'), V.go('face'))
  V.hit(12, 68, 112, 108, V.go('face'), 'face')
  V.btn(8, 186, 148, 48, L('Случайно','Random'), Hero.reroll)
  V.btn(160, 186, 148, 48, L('Пол','Sex'), function() p.sex = 3 - p.sex; p.look = V.Face.random(p.sex); if not p.custom then Hero.rollName(p) end end)
  V.btn(312, 186, 78, 48, L('-1 г','-1 y'), function() p.age = clamp(p.age - 1, 18, 65) end)
  V.btn(394, 186, 78, 48, L('+1 г','+1 y'), function() p.age = clamp(p.age + 1, 18, 65) end)
  local snames = Hero.statNames()
  local what = V.ru and {'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
    or {'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}
  for i = 1, 6 do
    local y = 246 + (i - 1) * 66
    V.bold(14, y + 6, snames[i], 172, 20)
    V.bold(186, y + 5, tostring(p.stats[i]), 34, 22)
    V.text(14, y + 32, what[i], 208, 16)
    V.btn(224, y, 60, 56, '-', function() p.stats[i] = max(1, p.stats[i] - 1) end)
    for k = 1, 9 do local x = 278 + k * 13; if k <= p.stats[i] then V.ink(x, y + 18, 9, 20) else V.box(x, y + 18, 9, 20) end end
    V.btn(410, y, 60, 56, '+', function()
      if left <= 0 then V.err = L('Свободных очков нет: убавьте что-нибудь.','No free points: lower something first.')
      elseif p.stats[i] < 9 then p.stats[i] = p.stats[i] + 1 end
    end)
  end
  V.bold(12, 650, L('Свободных очков: ','Free points: ') .. left, 456, 21, true)
  V.text(12, 680, L('от 1 до 9, всего 33 очка на шесть свойств', 'from 1 to 9, 33 points for six abilities'), 456, 16, true)
  V.btn(8, 722, 148, 66, L('Назад','Back'), function() V.candidate = nil; V.screen = 'pick' end)
  V.btn(164, 722, 308, 66, L('Сохранить героя','Keep the hero'), function()
    if left > 0 and not p.warned then p.warned = true; V.err = L('Остались свободные очки. Нажмите ещё раз, если так и надо.', 'Free points are left. Press again if you mean it.'); return end
    local hid = Store.saveHeroTemplate(p, V.Face.of(p))
    if hid then V.Guide.hid = hid; V.candidate = nil; V.screen = 'pick' end
  end)
end

function UI.createLife()
  local p = V.candidate or Hero.reroll()
  local now = fl(V.now())
  App.resetState()
  V.seed = tonumber(V.draft) or (1 + (now * 7 + 74219) % 999983)
  if V.seed == 0 then V.seed = 1 end
  V.hr = 1 + (V.seed * 31 + now) % 99991
  V.profile = V.mode or 1; V.chance = V.pendingChance or 6
  V.nations = V.nn or 2; V.density = V.nd or 5
  V.base = V.start or 1932; V.year = V.base; V.date(7); V.day = 1; V.hour, V.minute = 8, 0; V.elapsed = 0
  V.atlasMode, V.debug, V.boat, V.car = false, false, false, false
  V.logbook, V.logPages, V.pressPages = {}, 0, 0
  V.gv = 2
  UI.arch, UI.walkMsg = {}, nil
  Store.newGame()
  V.inGame = true
  W.resize(V.pending or 1)
  W.gen()
  Hero.spawn(p)
  V.candidate = nil
  W.updateRoutes()
  V.nav, V.savedDay, V.saveTaps = {}, 0, 0
  V.dirty = true
  V.open('place', 1) -- the new life is written down before the first decision
  Store.saveSlot(0, true)
  if V.Story and V.Story.pending then V.screen = 'story' end
end

-- The player first reads what made this person, then the story begins
local function beginLife()
  UI.createLife()
  if V.Past and #V.Past.before > 1 then V.open('life', 2) end
end
function UI.startLife()
  local idx = Store.loadIndex()
  local s = idx.slots[0]
  if s then
    V.confirm(L('Начать новую жизнь?','Start a new life?'), s.heroName .. ', ' .. s.dateStr .. L(': эта жизнь лежит в автосохранении и будет заменена. Чтобы оставить её, запишите в ячейку в «Сохранениях».', ': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'), beginLife, L('Начать новую','Start the new one'))
  else beginLife() end
end

local function drawKeyboard()
  V.header(L('Имя персонажа', 'Character Name'))
  V.card(10, 74, 460, 66)
  V.bold(18, 94, UI.edit .. '_', 444, 24, true)
  local lo = UI.lat and 'abcdefghijklmnopqrstuvwxyz' or 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
  local up = UI.lat and 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' or 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
  local alpha = UI.cap and up or lo
  local step = UI.lat and 1 or 2
  local function addCh(ch)
    local _, len = UI.edit:gsub('[^\128-\191]', '')
    if len < 24 then UI.edit = UI.edit .. ch; UI.cap = (ch == ' ' or ch == '-') end
  end
  for j = 1, #alpha / step do
    local ch = alpha:sub(1 + (j - 1) * step, j * step)
    V.btn(6 + ((j - 1) % 7) * 67, 156 + fl((j - 1) / 7) * 68, 66, 66, ch, function() addCh(ch) end)
  end
  V.btn(8, 510, 102, 60, UI.lat and 'АБВ' or 'ABC', function() UI.lat = not UI.lat end)
  V.btn(114, 510, 96, 60, UI.cap and 'abc' or 'ABC', function() UI.cap = not UI.cap end)
  V.btn(214, 510, 168, 60, L('Пробел','Space'), function() addCh(' ') end)
  V.btn(386, 510, 86, 60, '-', function() addCh('-') end)
  V.btn(8, 576, 224, 60, L('Очистить','Clear'), function() UI.edit = ''; UI.cap = true end)
  V.btn(238, 576, 234, 60, L('Удалить','Del'), function()
    UI.edit = UI.edit:gsub('[^\128-\191][\128-\191]*$', '')
  end)
  V.btn(8, 646, 168, 68, L('Отмена','Cancel'), V.go('creator'))
  V.btn(182, 646, 290, 68, L('Готово','Done'), function()
    local s = UI.edit:match('^%s*(.-)%s*$')
    if s ~= '' and V.candidate then V.candidate.name = s; V.candidate.custom = true end
    V.screen = 'creator'
  end)
end

-- ============================================================================
-- TAB 1: MAP
-- ============================================================================
local function drawMapScreen()
  local big = (V.screen == 'world')
  W.prepare()
  W.showmap(big)
  UI.topBar(true)
  -- Signs are drawn, not typed: the reader's font has no minus and the rest must be clear without words
  local I = V.ink
  local side = {
    { function(x, y) V.pic('flag', x, y) end, V.go('spots'), L('Мои места','My places') },
    { function(x, y) V.pic('layers', x, y) end, V.go('layers'), L('Слои карты','Map layers') },
    { function(x, y) I(x - 10, y - 1, 21, 3); I(x - 1, y - 10, 3, 21) end, function()
        -- one step closer each time: the whole world, the map, the town itself
        if big then V.screen = 'map'; return end
        local cid = W.S(V.sel)
        if cid and not W.Cities()[cid].ghost and V.Town then V.Town.show(cid); V.Town.back = 'map'
        else V.err = L('Ближе видно только города и деревни: сначала нажмите на один из них.', 'Only towns can be seen closer: tap one of them first.') end
      end, L('Ближе','Closer') },
    { function(x, y) I(x - 10, y - 1, 21, 3) end, V.go('world'), L('Дальше','Farther') },
    { function(x, y) V.pic('aim', x, y) end,
      function() V.sel = V.hero; V.center = V.hero; V.layerKey = nil; V.screen = 'map' end, L('Ко мне','To me') } }
  for k, b in ipairs(side) do
    local y = 327 + 49 * (k - 1)
    V.cut(422, y, 52, 45); V.card(422, y, 51, 44); V.hit(422, y, 51, 44, b[2], b[3])
    b[1](448, y + 22)
  end
  V.cut(0, 576, 480, 128); V.card(7, 580, 466, 118)
  if W.drawMiniIcon then W.drawMiniIcon(V.sel, 38, 636) end
  V.line(68, 590, 68, 688)
  local t = W.city(V.sel)
  local cid = W.S(V.sel)
  V.bold(78, 588, t and W.title(t) or W.name(V.sel), 222, 22)
  local pub = t and cid and Know.publicSummary(cid) or nil
  V.text(78, 620, pub and (pub.popStr .. ' · ' .. pub.econTag) or W.temp(V.sel), 222, 17)
  local stp = W.routeSteps(V.sel)
  local badge = (pub and pub.badge and pub.badge ~= '') and (' · ' .. (pub.badge:match('^[^·]+ ·[^·]+') or pub.badge):gsub(' $', '')) or ''
  V.text(78, 652, V.sel == V.hero and (L('Вы здесь','You are here') .. badge)
    or (stp and stp > 0) and (L('пешком ','on foot ') .. math.ceil((W.routeCost(V.sel) or 5) / 5) .. L(' ч',' h') .. badge) or (L('пешком не дойти','no way on foot') .. badge), 222, 16)
  if V.sel == V.hero then
    V.btn(306, 586, 160, 104, here() and L('В город','Enter') or L('Привал','Camp'), function() V.open('place', 1) end)
  else
    V.btn(306, 586, 160, 50, t and L('О городе','About') or L('Осмотр','Inspect'), V.go('inspect'))
    V.btn(306, 640, 160, 50, L('Маршрут','Route'), V.go('trip'))
  end
  UI.dock()
end

-- ============================================================================
-- CITY SCALES: eight rows, 1..10, every row opens an explanation
-- ============================================================================
local function scaleRows(cid, y, h)
  local rows = Know.cityScale(W.Cities()[cid])
  for i, r in ipairs(rows) do
    V.bold(14, y + 5, r[2], 170, 19)
    for k = 1, 10 do
      local x = 188 + (k - 1) * 20
      if k <= r[3] then V.ink(x, y + 8, 16, 14) else V.box(x, y + 8, 16, 14) end
    end
    V.bold(394, y + 4, tostring(r[3]), 40, 21, true)
    V.bold(446, y + 12, '›', 22, 26)
    V.text(14, y + 31, r[4], 424, 17)
    V.line(14, y + h - 1, 466, y + h - 1)
    V.hit(0, y, 480, h, function() UI.scaleCid, UI.scaleIdx = cid, i; V.screen = 'city_item' end, r[2])
    y = y + h
  end
  return y
end

local function drawCityItem()
  local cid = UI.scaleCid or here() or 1
  local t = W.Cities()[cid]
  local rows = Know.cityScale(t)
  local r = rows[clamp(UI.scaleIdx or 1, 1, max(1, #rows))]
  if not r then home(); return end
  V.header(r[2], W.title(t))
  for k = 1, 10 do
    local x = 16 + (k - 1) * 37
    if k <= r[3] then V.ink(x, 84, 31, 30) else V.box(x, 84, 31, 30) end
  end
  V.bold(390, 84, r[3] .. '/10', 80, 26, true)
  local y = V.wrap(r[4], 134, 444, 30) + 10
  V.bold(16, y, L('Почему так','Why'), 448, 19)
  y = V.wrap(r[5], y + 28, 444, 27) + 14
  V.bold(16, y, L('Что это значит для вас','What it means for you'), 448, 19)
  y = V.wrap(r[6], y + 28, 444, 27) + 14
  local mine = here() and t.cells[1] and W.city(V.hero)
  if mine and here() ~= cid and mine.d then
    local m = Know.cityScale(mine)[UI.scaleIdx]
    if m then
      V.text(16, y, L('Для сравнения, ','For comparison, ') .. W.title(mine) .. ': ' .. m[3] .. '/10', 448, 19)
      y = y + 36
    end
  end
  if here() == cid then
    for _, a in ipairs(r[7] or {}) do
      if App.screens[a[2]] then
        V.btn(8, y, 464, 62, a[1], function() V.open(a[2], a[3] or 1) end)
        y = y + 70
      end
    end
  end
  V.btn(8, 620, 228, 58, '‹ ' .. (rows[(UI.scaleIdx - 2) % #rows + 1][2]), function() UI.scaleIdx = (UI.scaleIdx - 2) % #rows + 1 end)
  V.btn(244, 620, 228, 58, rows[UI.scaleIdx % #rows + 1][2] .. ' ›', function() UI.scaleIdx = UI.scaleIdx % #rows + 1 end)
  V.bottom(function() if here() == cid then V.open('place', 2) else V.screen = 'inspect' end end)
end

local function drawInspect()
  local i = V.sel; local t = W.city(i); local cid = W.S(i)
  V.header(t and W.title(t) or W.name(i), W.title(W.country(i)) .. ' · ' .. W.temp(i))
  if t and cid then
    local pub = Know.publicSummary(cid)
    if t.ghost then
      V.wrap(table.concat(pub.lines, ' '), 84, 444, 27)
    elseif pub.lvl >= 1 then
      scaleRows(cid, 68, 59)
      V.text(16, 546, (pub.lvl >= 2 and '' or L('По газетам и слухам. ','From papers and rumours. ')) .. pub.popStr .. ' · ' .. ((t.now or 0) > 0 and W.product(t, 1) or L('лавки и фермы','shops and farms')), 448, 17)
    else
      V.wrap(L('О городе почти ничего не известно: далеко, и газеты о нём не пишут.', 'Hardly anything is known: it is far away and the papers do not write about it.'), 84, 444, 28)
      V.wrap(pub.lines[2] .. ' ' .. pub.lines[4], 200, 444, 27)
    end
    if V.sel ~= V.hero then
      V.btn(8, 590, 228, 62, L('Пешком','On foot'), V.go('trip'))
      V.btn(244, 590, 228, 62, L('Билеты','Tickets'), function() V.open('transit', 1) end)
    end
  else
    local wet = W.W(i)
    local y = V.wrap((wet == 0 and L('Открытое море','Open sea') or wet and L('Озеро','A lake') or (W.terrain(i) .. ', ' .. W.cover(i))) .. '. ' .. W.climate(i) .. '.', 84, 444, 28) + 14
    local big = V.Great and V.Great.note(i); if big then y = V.wrap(big, y, 444, 27) + 10 end
    if wet and W.routeSteps(i) then V.wrap(L('Путь сюда есть: по льду, по мосту или на своей лодке. Лёд держит только в мороз, а ночевать на нём нельзя: идите до берега засветло.','There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'), y, 444, 27)
    elseif wet == 0 then V.wrap(L('Солёная вода до горизонта. Пешком не пройти и лагерь не разбить. Перебраться можно на лодке, пароходом из порта или самолётом, если город достаточно велик.','Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'), y, 444, 27)
    elseif wet then V.wrap(L('Пресная вода. Пешком не пройти: обходите берегом, ищите мост или лодку. В сильный мороз озеро замерзает, и тогда дорога короче.','Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'), y, 444, 27)
    else V.wrap(L('Здесь никто не живёт. Можно пройти насквозь или разбить лагерь.','Nobody lives here. You can pass through or camp.'), y, 444, 27) end
    if V.sel ~= V.hero and W.routeSteps(V.sel) then V.btn(8, 590, 464, 62, W.W(i) and L('Отправиться сюда','Set off here') or L('Пойти сюда','Walk here'), V.go('trip')) end
  end
  V.bottom(V.go('map'))
end

-- ============================================================================
-- TAB 2: PLACE
-- ============================================================================
local function drawWalkMenuScreen()
  local p = V.person; local cid = here(); local t = W.city(V.hero)
  if not cid or not t or t.ghost then home(); return end
  local left = V.Week.minutesLeft()
  V.header(L('Прогулка','Going out'), W.title(t) .. L(' · свободно ',' · free ') .. fl(left / 60) .. L(' ч ',' h ') .. left % 60 .. L(' мин',' min'))
  V.wrap(UI.walkMsg or L('Куда заглянуть? Всё здесь стоит времени: когда оно кончится, останется только спать.', 'Where to go? Everything takes time: when it runs out, all you can do is sleep.'), 76, 444, 26, 4)

  local function act(mins, cost, energy, fn)
    return function()
      if energy > 0 and p.energy < energy + 5 then V.err = L('Не хватает бодрости. Выспитесь.','Not enough energy. Get some sleep.'); return end
      if p.cash < cost then V.err = L('Нужно ','You need ') .. V.dollars(cost) .. '.'; return end
      if not V.Week.spend(mins) then return end
      App.tx(function() p.cash = p.cash - cost; p.energy = max(0, p.energy - energy); fn() end)
    end
  end
  local function feel(food, mood, stress)
    p.satiety = clamp(p.satiety + food, 0, 100); p.mood = clamp((p.mood or 60) + mood, 0, 100); p.stress = clamp((p.stress or 0) + stress, 0, 100)
  end
  local rows = {}
  local function row(title, sub, fn) rows[#rows + 1] = { title, sub, fn } end

  row(L('Осмотреться и прочесть вывески','Look around and read signs'), L('1 ч · узнаете цены на жильё и работу','1 h · learn rent and job prices'), act(60, 0, 4, function()
    feel(0, 3, 0)
    local rent = V.Items and V.Items.weeklyRoomRent(t) or 8
    Know.record(cid, 'rent', '$' .. rent .. L('/нед','/wk'), L('вывеска','street sign'), true)
    local wage = round((Civic.meanWeeklyWage(t) or 20) * (Civic.econState(t).mult or 1))
    local job = (t.now > 0 and (W.product(t, 1) .. ', ') or '') .. L('около $','about $') .. wage .. L(' в неделю',' a week')
    Know.record(cid, 'jobs', job, L('объявление','notice board'), true)
    UI.walkMsg = L('Комнаты сдают по $','Rooms rent for $') .. rent .. L(' в неделю. На доске объявлений: ',' a week. The notice board: ') .. job .. L('. Записано в дневник.','. Noted in your journal.')
  end))
  row(L('Расспросить прохожих','Ask passers-by'), L('30 мин · знакомство и новости','30 min · an acquaintance and news'), act(30, 0, 2, function()
    local ppl = V.Social and V.Social.townPeople(cid) or {}
    local npc = ppl[(fl((V.hour or 8) * 2 + (V.minute or 0) / 30) + (V.elapsed or 0)) % max(1, #ppl) + 1]
    local name = npc and npc.name or Civic.mayor({ originId = cid * 7 + V.day % 5 })
    if npc then V.Social.bond(npc, 5) else Know.addContact(name, L('житель','resident'), cid, 0) end
    local ev = V.Events and V.Events.here(cid)[1]
    local doc = t.services and t.services[3] and t.services[3].open > 0 and L('больница работает, приём от $6','the clinic is open, from $6') or L('больницы нет, лечиться ездят к соседям','no clinic here, people go to other towns')
    Know.record(cid, 'clinic', doc, name, false)
    local news = V.Events and V.Events.news
    UI.walkMsg = name .. ': «' .. (ev and (V.Events.title(ev) .. L('. Ещё недель ',' for about ') .. ev.left .. L('. ',' weeks. ')) or news and (L('Слыхали? ','Heard? ') .. news .. '. ') or '') .. L('Мэр у нас ','Our mayor is ') .. Civic.mayor(t) .. L(', а ','; ') .. doc .. '».'
  end))
  row(L('Столовая','Canteen'), L('45 мин, $2 · сытость +42','45 min, $2 · food +42'), act(45, 2, 0, function() feel(42, 5, 0); UI.walkMsg = L('Горячий суп и хлеб. Стало теплее.','Hot soup and bread. Warmer now.') end))
  row(L('Парк или набережная','Park or riverside'), L('1 ч · нервы -10','1 h · stress -10'), act(60, 0, 0, function() feel(-2, 6, -10); UI.walkMsg = L('Час без спешки. Голова ясная.','An hour without hurry. Your head is clear.') end))
  row(L('Бар','Bar'), L('1 ч 30 мин, $4 · нервы -18, люди','1 h 30 min, $4 · stress -18, people'), act(90, 4, 0, function()
    feel(12, 10, -18)
    local npc = V.Social and V.Social.townPeople(cid)[4]
    if npc then V.Social.bond(npc, 4) end
    UI.walkMsg = npc and (L('За стойкой разговорились: ','You got talking at the bar: ') .. npc.name .. '.') or L('Шумно, тепло, никто никуда не спешит.','Noisy and warm, and nobody is in a hurry.')
  end))
  if t.class >= 2 then
    row(L('Ресторан','Restaurant'), L('1 ч 30 мин, $9 · сытость +65, известность','1 h 30 min, $9 · food +65, fame'), act(90, 9, 0, function()
      feel(65, 16, -14)
      if V.Politics and p.dineDay ~= V.elapsed then V.Politics.addFame(cid, 2); p.dineDay = V.elapsed end
      UI.walkMsg = L('Белая скатерть, тихая музыка. Вас запомнили.','White tablecloth, quiet music. People noticed you.')
    end))
  end
  if not (V.Jobs and V.Jobs.current) then
    row(L('Подёнщина: грузить, носить, копать','Day labour: load, carry, dig'), L('4 ч, бодрость -24 · $3, раз в день','4 h, energy -24 · $3, once a day'), function()
      if p.oddDay == V.elapsed then V.err = L('Сегодня вы уже подработали.','You have already done odd jobs today.'); return end
      act(240, 0, 24, function()
        p.oddDay = V.elapsed; p.cash = p.cash + 3; feel(-12, -2, 3); Hero.gainCraft(p, 4, 1)
        UI.walkMsg = L('Четыре часа на ногах. Заплатили сразу: $3.','Four hours on your feet. Paid at once: $3.')
      end)()
    end)
  elseif t.services and t.services[1] and t.services[1].open > 0 then
    row(L('Читальня','Reading room'), L('2 ч · нервы -6, учёт +1','2 h · stress -6, accounting +1'), act(120, 0, 4, function()
      feel(-4, 3, -6)
      if p.readDay ~= V.elapsed then p.readDay = V.elapsed; Hero.gainCraft(p, 11, 1); V.Odds.read(1); V.Odds.grow(4, 2) end
      UI.walkMsg = L('Тишина, лампа, толстая книга.','Silence, a lamp, a thick book.')
    end))
  end
  if V.Scene then row(L('Подработки','Odd jobs'), L('доска на сегодня, ярмарки, сезонная работа','today\'s board, fairs, seasonal work'), V.go('gigs')) end
  for k, r in ipairs(rows) do
    local y = 184 + (k - 1) * 63
    V.card(8, y, 464, 58, r[3])
    V.bold(18, y + 6, r[1], 440, 20)
    V.text(18, y + 32, r[2], 440, 17)
  end
  V.bottom(V.go('place'))
end

local function campScreen(p)
  V.bold(16, 88, W.name(V.hero), 448, 24)
  local Week = V.Week
  V.text(16, 122, L('Вне города · ','Outside town · ') .. W.temp(V.hero), 448, 18)
  local t = W.city(V.hero)
  if t and t.ghost then V.text(16, 148, L('Город заброшен. Ни лавок, ни людей.','The town is abandoned. No shops, no people.'), 448, 17) end
  V.btn(8, 184, 464, 68, L('Привал: 2 часа, бодрость +','Rest: 2 hours, energy +') .. (App.cfg.napEnergy or 12), function()
    if p.napDay == V.elapsed then V.err = L('Второй привал за день сил не прибавит. Пора ночевать.','A second rest today will not help. Time to sleep.'); return end
    if not Week.spend(120) then return end
    p.napDay = V.elapsed; p.energy = clamp(p.energy + (App.cfg.napEnergy or 12), 0, 100)
  end)
  V.btn(8, 260, 464, 68, p.tent and L('Ночевать в палатке','Sleep in the tent') or L('Ночевать под открытым небом','Sleep in the open'), function() Week.advanceTurn(1) end)
  V.btn(8, 336, 464, 68, L('Ловить попутку','Hitch a lift'), function() V.open('transit', 3) end)
  if (p.rations or 0) > 0 then
    V.btn(8, 412, 464, 68, L('Съесть паёк, осталось ','Eat a ration, left: ') .. p.rations, function() UI.eatRation() end)
  end
  local r, why = Hero.illnessRisk(p, p.tent and 'tent' or 'open')
  V.wrap(L('Риск заболеть за ночь: ','Risk of illness tonight: ') .. fl(r / 10) .. ',' .. r % 10 .. '%' .. (#why > 0 and (' (' .. table.concat(why, ', ') .. ')') or '') .. '.', 500, 444, 25)
end

function UI.eatRation()
  local p = V.person
  if (p.rations or 0) < 1 then V.err = L('Пайков нет.','No rations left.'); return end
  if p.satiety >= 95 then V.err = L('Вы сыты.','You are full.'); return end
  App.tx(function() p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 40, 0, 100) end)
end
function UI.takeMeds()
  local p = V.person
  if (p.meds or 0) < 1 then V.err = L('Лекарств нет.','No medicine left.'); return end
  if (p.illness or 0) == 0 then V.err = L('Вы здоровы. Лекарство пригодится позже.','You are healthy. Keep it for later.'); return end
  App.tx(function() p.meds = p.meds - 1; p.illness = p.illness - 1; Hero.heal(p, 8) end)
  V.err = p.illness == 0 and L('Вы здоровы.','You are healthy.') or L('Стало легче.','You feel better.')
end

local function drawPlaceScreen()
  UI.topBar(false)
  local p = V.person
  local cid = here()
  local t = W.city(V.hero)
  if not t or t.ghost then campScreen(p); UI.dock(); return end
  if V.Doom and V.Doom.door() then V.screen = 'scene'; return end
  Know.onArrive(cid)
  local pub = Know.publicSummary(cid)
  local ev = V.Events and V.Events.here(cid)[1]
  V.bold(16, 84, W.title(t), 448, 24)
  V.text(16, 118, pub.popStr .. ' · ' .. pub.econTag .. ' · ' .. W.temp(V.hero) .. (ev and (' · ' .. V.Events.title(ev)) or ''), 448, 18)
  V.tabs({L('Куда','Places'), L('О городе','The town'), L('Люди','People'), L('План','Plan')}, { [4] = function() V.Town.show(cid) end })

  if V.filter == 1 then
    local j, It, Bz = V.Jobs and V.Jobs.current, V.Items, V.Biz
    local rent = It and It.weeklyRoomRent(t) or 8
    local houseTxt = p.housing == 'hotel' and L('гостиница','a hotel') or p.housing == 'relatives' and L('вы живёте у родных','you live with relatives') or p.housing == 'own' and L('свой дом','your own house')
      or It and It.lease and ('$' .. It.lease.weekly .. L(' в неделю',' a week')) or (L('крыши нет! от $','no roof! from $') .. max(3, round(rent * 0.65)))
    local tiles = {
      { L('Прогулка','Going out'), L('еда, отдых, люди','food, rest, people'), V.go('go_walk') },
      V.Trip and V.Trip.cur and { L('Командировка','Business trip'), L('сделано ','done ') .. V.Trip.cur.p .. L(' из ',' of ') .. V.Trip.cur.n, 'mission' } or { L('Работа','Work'), j and ('$' .. j.weeklyPay .. L(' в неделю',' a week')) or L('вакансии города','vacancies'), 'jobs' },
      { L('Жильё','Housing'), houseTxt, 'housing' },
      { L('Магазины','Shops'), L('еда, одежда, книги, подарки','food, clothes, books, presents'), 'shop' },
      { L('Больница','Clinic'), (p.illness or 0) > 0 and L('вы больны: зайдите','you are ill: go') or L('приём от $6','from $6'), 'clinic' },
      { L('Учёба','Study'), V.EduLaw and V.EduLaw.course and L('курс идёт','course in progress') or L('курсы и дипломы','courses and diplomas'), 'edu_law', 1 },
      { L('Банк','Bank'), L('кредиты и платежи','loans and payments'), 'edu_law', 2 },
      { L('Ратуша','Town Hall'), V.Politics and V.Politics.mayorCid == cid and L('ваш кабинет','your office') or L('мэр и выборы','mayor and elections'), 'politics' },
      { L('Вокзал','Station'), L('билеты, попутки, авто','tickets, lifts, cars'), 'transit', 1 },
      { L('Своё дело','Business'), Bz and #Bz.firms > 0 and (L('касса ','cash ') .. V.dollars(Bz.firms[1].cash)) or L('от лотка до завода','from a stall to a plant'), 'business', Bz and #Bz.firms > 0 and 1 or 2 },
      { L('Клуб','Club'), L('ставки, займы, риск','bets, loans, risk'), 'underworld', 1 },
      { L('Газета','Newspaper'), V.Press.fresh() and L('свежий номер, $1','new issue, $1') or L('номер куплен','issue bought'), function() V.Press.view = nil; V.open('press', 1) end },
    }
    local k = 0
    for _, tl in ipairs(tiles) do
      local target = tl[3]
      if type(target) == 'function' or App.screens[target] then
        local x = 8 + k % 2 * 234; local y = 207 + fl(k / 2) * 82
        k = k + 1
        V.card(x, y, 230, 76, type(target) == 'function' and target or function() V.open(target, tl[4] or 1) end)
        V.bold(x + 12, y + 12, tl[1], 208, 21)
        V.text(x + 12, y + 44, tl[2], 210, 17)
      end
    end
  elseif V.filter == 2 then
    scaleRows(cid, 207, 61)
  else
    local ppl = V.Social and V.Social.townPeople(cid) or {}
    for i, npc in ipairs(ppl) do
      local y = 208 + (i - 1) * 82
      V.card(8, y, 464, 76, function() V.Social.openTalk(npc) end)
      V.Face.who(13, y + 4, 0.62, npc)
      V.bold(84, y + 8, npc.name, 238, 20)
      V.text(84, y + 34, npc.role .. ' · ' .. V.lower(npc.place), 356, 17)
      V.box(330, y + 14, 90, 12); V.ink(332, y + 16, fl(86 * clamp(npc.trust, 0, 100) / 100), 8)
      V.text(84, y + 54, V.Social.friendTier(npc.trust), 290, 16)
      V.bold(446, y + 22, '›', 22, 28)
    end
    V.btn(8, 624, 464, 62, L('Мэр: ','Mayor: ') .. Civic.mayor(t), function()
      Know.record(cid, 'mayor', Civic.mayor(t), L('приёмная','town hall'), true)
      if App.screens.politics then V.screen = 'politics' end
    end)
  end
  UI.dock()
end

-- ============================================================================
-- TAB 3: HERO
-- ============================================================================
local function drawHeroScreen()
  UI.topBar(false)
  local p = V.person
  Hero.portrait(404, 80, p, 0.62); V.hit(398, 79, 80, 72, V.go('face'), 'face')
  V.bold(16, 84, p.name .. ', ' .. Hero.age(p), 380, 24)
  V.text(16, 118, (p.illness or 0) > 0 and Hero.illName(p.illness) or V.Past and V.Past.standing() or '', 380, 18)
  V.tabs({L('Сейчас','Now'), L('Умения','Skills'), L('Сумка','Bag'), L('Судьба','Fate')})

  if V.filter == 1 then
    local j = V.Jobs and V.Jobs.current
    local mayor = V.Politics and V.Politics.mayorCid > 0
    local mt = mayor and W.Cities()[V.Politics.mayorCid]
    local homeStr = p.housing == 'hotel' and L('гостиница, оплачена','a hotel, paid for') or p.housing == 'relatives' and L('у родных, бесплатно','with relatives, free')
      or p.housing == 'rent' and V.Items and V.Items.lease and ((V.Items.lease.kind == 'dorm' and L('общежитие, $','dormitory, $') or L('комната, $','room, $')) .. V.Items.lease.weekly .. L(' в неделю',' a week'))
      or p.housing == 'own' and L('свой дом','own house') or p.tent and L('палатка','a tent') or L('нет крыши','no roof')
    V.card(8, 208, 464, 60, mayor and V.go('politics') or function() V.open('jobs', 1) end)
    V.text(18, 216, L('Работа','Work'), 100, 17)
    V.bold(18, 238, mayor and (L('Мэр, ','Mayor, ') .. W.title(mt) .. ', $' .. V.Politics.mayorSalary()) or j and ((j.posTitle or p.jobTitle or '') .. ', $' .. j.weeklyPay .. L(' в неделю',' a week')) or L('без работы','unemployed'), 420, 19)
    V.bold(446, 222, '›', 22, 28)
    V.card(8, 276, 464, 60, function() if here() then V.screen = 'housing' else V.err = L('Жильё ищут в городе.','Housing is found in towns.') end end)
    V.text(18, 284, L('Жильё','Home'), 100, 17)
    V.bold(18, 306, homeStr, 420, 19)
    V.bold(446, 290, '›', 22, 28)

    V.bar(352, L('Здоровье  ›','Health  ›'), p.health, 100)
    V.hit(8, 346, 464, 36, V.go('body'), L('Здоровье','Health'))
    V.bar(386, L('Бодрость','Energy'), p.energy, 100)
    V.bar(420, L('Сытость','Food'), p.satiety, 100)
    V.bar(454, L('Нервы  ›','Stress  ›'), p.stress or 0, 100)
    V.hit(8, 448, 464, 36, V.go('nerves'), L('Нервы','Nerves'))
    V.bar(488, L('Настроение','Mood'), p.mood or 60, 100)

    local d = V.Week and V.Week.diagnose(p)
    if d and d.btn then
      V.wrap(d.body, 524, 444, 22, 4)
      V.btn(8, 622, 464, 62, d.btn, d.act)
    else
      V.wrap(L('Всё в порядке: ночлег и еда покрывают нагрузку.','All is well: your bed and food cover the load.'), 530, 444, 25)
      V.btn(8, 622, 464, 62, L('План недели: темп и еда','Week plan: pace and food'), V.go('week_plan'))
    end

  elseif V.filter == 2 then
    local ls = {}
    for c = 1, Hero.craftCount() do local v = Hero.craftLevel(p, c); if v > 0 then ls[#ls + 1] = { c, v } end end
    table.sort(ls, function(x, y) if x[2] == y[2] then return x[1] < y[1] end; return x[2] > y[2] end)
    local edu = V.ru and {'грамотность','школа','училище','университет'} or {'literacy','school','college','university'}
    V.text(16, 210, L('Образование: ','Education: ') .. edu[p.edu or 1] .. L(' · стаж ',' · worked ') .. (p.weeksExp or 0) .. L(' нед.',' wk'), 448, 18)
    local y = 240
    if #ls == 0 then y = V.wrap(L('Ремёсел пока нет. Они растут на работе, у мастеров (Место → Люди) и на курсах.','No crafts yet. They grow at work, with masters (Place → People) and on courses.'), 244, 444, 26) + 6 end
    local a, b = V.pager(398, #ls, 3)
    for k = a, b do
      local c, v = ls[k][1], ls[k][2]
      V.bold(16, y, Hero.craftName(c), 250, 19)
      V.text(270, y, Hero.craftRankTitle(v), 110, 17)
      V.bold(384, y, '+' .. Hero.craftWageBonusPct(p, c) .. '% $', 88, 18)
      V.box(16, y + 27, 448, 12); V.ink(18, y + 29, fl(444 * clamp(v, 0, 100) / 100), 8)
      y = y + 50
    end
    local names = Hero.statNames()
    V.line(14, 456, 466, 456)
    for i = 1, 6 do
      local yy = 462 + (i - 1) * 32
      V.text(16, yy, names[i], 176, 19)
      for k = 1, 10 do local x = 198 + (k - 1) * 20; if k <= p.stats[i] then V.ink(x, yy + 4, 16, 14) else V.box(x, yy + 4, 16, 14) end end
      V.bold(404, yy, tostring(p.stats[i]), 60, 20, true)
    end
    V.btn(8, 656, 464, 44, L('Развитие: уровень ', 'Development: level ') .. V.Odds.level(), function() V.Odds.said = nil; V.open('train', 1) end)

  elseif V.filter == 3 then
    local names = V.ru and {[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'} or {[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}
    V.bold(16, 208, names[p.bagType or 0], 448, 21)
    V.bar(240, L('Вес из ','Weight of ') .. Hero.maxWeight(p) .. L(' кг',' kg'), Hero.curWeight(p), max(1, Hero.maxWeight(p)))
    V.bar(270, L('Объём из ','Volume of ') .. Hero.maxVolume(p) .. L(' л',' l'), Hero.curVolume(p), max(1, Hero.maxVolume(p)))
    local list = {}
    if (p.rations or 0) > 0 then list[#list + 1] = { L('Паёк × ','Ration × ') .. p.rations, L('сытость +40','food +40'), L('Съесть','Eat'), UI.eatRation } end
    if (p.meds or 0) > 0 then list[#list + 1] = { L('Лекарство × ','Medicine × ') .. p.meds, L('снимает одну степень болезни','removes one degree of illness'), L('Принять','Take'), UI.takeMeds } end
    if p.tent then list[#list + 1] = { L('Палатка','Tent'), L('сон в дороге +48 вместо +24','sleep on the road +48, not +24') } end
    local ids = {}
    for id, q in pairs(V.Items and V.Items.bag or {}) do if q > 0 and V.Items.def(id) then ids[#ids + 1] = id end end
    table.sort(ids)
    for _, id in ipairs(ids) do
      local d, q = V.Items.def(id), V.Items.bag[id]
      local g, left = V.Goods and V.Goods.G[id], V.Goods and V.Goods.w[id]
      list[#list + 1] = { L(d[2], d[3]) .. (q > 1 and (' × ' .. q) or '') .. (g and g.k ~= 'now' and left and L(' · недель: ', ' · weeks: ') .. left or ''), V.Items.note(id), g and g.k == 'now' and L('Применить','Use') or nil, function() V.Goods.use(id) end }
    end
    local a, b = V.pager(644, #list, 5)
    if #list == 0 then V.text(16, 316, L('Пусто. Нужное продаётся в магазинах.','Empty. Useful things are sold in shops.'), 448, 19) end
    for k = a, b do
      local e = list[k]; local y = 306 + (k - a) * 66
      V.card(8, y, 464, 60)
      V.bold(18, y + 7, e[1], e[3] and 310 or 440, 19)
      V.text(18, y + 33, e[2], e[3] and 310 or 440, 16)
      if e[3] then V.btn(338, y + 6, 128, 48, e[3], e[4]) end
    end

  else
    local Past = V.Past
    local y = V.wrap(Hero.bioLines(p)[1] .. '. ' .. Hero.bioLines(p)[3] .. '.', 208, 444, 22, 2) + 4
    local vt = Past.vetText(p)
    if vt then V.bold(16, y, vt, 448, 18); y = y + 26 end
    for _, tr in ipairs(V.Story.traitLines(p)) do
      if y < 400 then V.bold(16, y, tr[1], 448, 18); y = V.wrap(tr[2], y + 23, 444, 20, 2) + 4 end
    end
    V.line(14, y, 466, y); y = y + 8
    for i = #Past.life, 1, -1 do
      local e = Past.life[i]
      if y > 500 then break end
      V.bold(16, y, tostring(e[2]), 56, 18)
      y = V.wrapAt(e[3], 78, y, 386, 21, 2) + 6
    end
    V.btn(8, 552, 464, 54, L('Вся судьба и годы до начала','The whole fate and the years before'), function() V.open('life', 1) end)
    V.btn(8, 612, 228, 54, L('История и цель','Story and goal'), V.go('fate'))
    V.btn(244, 612, 228, 54, L('Хроника','Chronicle'), function() V.open('journal', 1) end)
  end
  UI.dock()
end

-- ============================================================================
-- TAB 4: AFFAIRS
-- ============================================================================
local function drawDealsScreen()
  UI.topBar(false)
  local p = V.person
  V.bold(16, 84, L('Дела', 'Affairs'), 220, 24)
  V.bold(240, 84, V.dollars(p.cash), 224, 24)
  local cards = {}
  App.emit('deal_cards', cards)
  local a, b = V.pager(644, #cards, 7)
  for k = a, b do
    local y = 124 + (k - a) * 73
    V.card(8, y, 464, 67, cards[k][2])
    local _, len = cards[k][1]:gsub('[^\128-\191]', '')
    if len > 40 then V.wrap(cards[k][1], y + 10, 416, 22, 2) else V.text(20, y + 21, cards[k][1], 416, 20) end
    V.bold(446, y + 18, '›', 22, 28)
  end
  UI.dock()
end

-- ============================================================================
-- TAB 5: JOURNAL
-- ============================================================================
local FACTS = { rent = {'Комната','Room'}, jobs = {'Работа','Work'}, clinic = {'Больница','Clinic'}, edu = {'Учёба','Study'}, mayor = {'Мэр','Mayor'}, price = {'Цены','Prices'} }
local function factName(k)
  if FACTS[k] then return L(FACTS[k][1], FACTS[k][2]) end
  local id = tonumber(tostring(k):match('^item_(%d+)$'))
  local d = id and V.Items and V.Items.def(id)
  return d and L(d[2], d[3]) or tostring(k)
end

-- n = 1 is the newest entry; older ones are read from the card page by page
local function logEntry(n)
  local book, ps = V.logbook or {}, Store.pageSize
  local old = (V.logPages or 0) * ps
  local g = old + #book - n + 1
  if g > old then return book[g - old] end
  local pg = fl((g - 1) / ps) + 1
  if UI.arch.n ~= pg or UI.arch.g ~= V.gid then UI.arch = { n = pg, g = V.gid, e = Store.readArchivePage('lg', pg) } end
  return UI.arch.e[g - (pg - 1) * ps] or '—'
end

local function drawJournalScreen()
  UI.topBar(false)
  V.bold(16, 84, L('Дневник', 'Journal'), 448, 24)
  V.tabs({L('Хроника','Chronicle'), L('О городе','Town notes'), L('Знакомые','Contacts'), L('Газеты','Papers')})
  if V.filter == 1 then
    local total = (V.logPages or 0) * Store.pageSize + #(V.logbook or {})
    local a, b = V.pager(646, total, 4)
    if total == 0 then V.text(16, 230, L('Пока ничего не случилось.','Nothing has happened yet.'), 448, 20) end
    for k = a, b do
      local y = 210 + (k - a) * 108
      local e = logEntry(k)
      local when, what = e:match('^(.-) · (.*)$')
      V.text(16, y, when or '', 440, 16)
      V.wrap(what or e, y + 22, 444, 23, 3)
      V.line(14, y + 99, 466, y + 99)
    end
  elseif V.filter == 2 then
    local cid = W.S(V.sel) or here()
    local box = cid and Know.ensureCity(cid) or {}
    V.bold(16, 210, cid and W.title(W.Cities()[cid]) or W.shortPlace(V.sel), 448, 21)
    local keys = {}
    for k in pairs(box) do keys[#keys + 1] = tostring(k) end
    table.sort(keys)
    local a, b = V.pager(646, #keys, 5)
    for k = a, b do
      local f = box[keys[k]]
      local y = 242 + (k - a) * 80
      local age = (V.elapsed or 0) - (f.obsDay or 0)
      V.card(8, y, 464, 74)
      V.bold(18, y + 8, factName(keys[k]) .. ': ' .. f.val, 440, 19)
      V.text(18, y + 42, f.src .. ' · ' .. (age <= 0 and L('сегодня','today') or age .. L(' дн. назад',' d ago')) .. (Know.isStale(f, keys[k] == 'jobs' and 'vacancy' or 'price') and L(', могло измениться',', may have changed') or ''), 440, 17)
    end
    if #keys == 0 then V.wrap(L('Точных сведений нет. Прогуляйтесь и прочтите вывески, расспросите людей или купите газету.','No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'), 250, 444, 26) end
  elseif V.filter == 4 then
    local iss = V.Press.issues
    if #iss == 0 then V.wrap(L('Вы ещё не покупали газет. Свежий номер выходит раз в месяц: «Место → Газета».','No papers yet. A new issue comes out every month: Place → Newspaper.'), 230, 444, 26) end
    for i = #iss, 1, -1 do
      local y = 210 + (#iss - i) * 72
      V.card(8, y, 464, 66, function() V.Press.view = iss[i].n; V.open('press', 1) end)
      V.bold(18, y + 8, V.Press.monthName(iss[i].n), 440, 19)
      V.text(18, y + 37, V.Press.headline(iss[i]), 440, 17)
    end
  else
    local list = {}
    for _, c in ipairs(Know.contacts) do list[#list + 1] = c end
    table.sort(list, function(x, y) if x.trust == y.trust then return x.id < y.id end; return x.trust > y.trust end)
    local a, b = V.pager(646, #list, 5)
    if #list == 0 then V.wrap(L('Знакомых пока нет. Загляните в «Место → Люди».','No contacts yet. See Place → People.'), 230, 444, 26) end
    for k = a, b do
      local c = list[k]; local y = 210 + (k - a) * 86
      local t = W.Cities()[c.cid]
      V.card(8, y, 464, 80)
      V.Face.who(13, y + 5, 0.62, c)
      V.bold(84, y + 8, c.name, 240, 20)
      V.text(84, y + 34, c.role .. ' · ' .. (t and W.title(t) or '?'), 376, 17)
      V.text(84, y + 56, (V.Social and V.Social.friendTier(c.trust) or '') .. ' · ' .. c.trust .. '/100', 440, 16)
      V.box(330, y + 14, 130, 12); V.ink(332, y + 16, fl(126 * clamp(c.trust, 0, 100) / 100), 8)
    end
  end
  UI.dock()
end

-- ============================================================================
-- ROUTE ON FOOT, LAYERS, CALENDAR, MENU
-- ============================================================================
function UI.walkTo(target)
  local p, Week = V.person, V.Week
  App.tx(function()
    local path, cur = {}, target
    while cur and cur ~= V.hero do path[#path + 1] = cur; cur = W.routeParent(cur) end
    local led = Week.newLedger(p)
    local clock = (V.hour or 8) * 60 + (V.minute or 0)
    local stop
    for idx = #path, 1, -1 do
      V.pause(2)
      local nxt = path[idx]
      local c = V.cost(V.hero, nxt, V.boat) or 8
      local e = Hero.stepEnergy(p, c)
      local mins = max(10, c * 12)
      local nights = 0
      while p.alive and (p.energy - e < App.cfg.energyStop or clock + mins > 22 * 60) do
        if nights >= 2 then stop = L('Сил идти дальше нет. Нужна еда и нормальный сон.','Too weak to go on. You need food and proper sleep.'); break end
        nights = nights + 1
        if (p.rations or 0) > 0 and p.satiety < 60 then p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 40, 0, 100) end
        Week.passNight(led, not here() and (p.tent and 'tent' or 'open') or nil)
        clock = 8 * 60
        if (p.illness or 0) >= 2 then stop = L('Вы слегли в дороге.','You fell ill on the road.'); break end
        if (V.Biz and V.Biz.pendingEvent) or (V.Social and V.Social.pendingReq) or (V.Scene and V.Scene.q[1]) or (V.Events and V.Events.pending) or (V.Story and V.Story.pending) then stop = led.stopReason or L('Пришли новости.','News has come.'); break end
      end
      if stop or not p.alive then break end
      p.energy = max(0, p.energy - e)
      clock = clock + mins
      V.hour, V.minute = fl(clock / 60), clock % 60
      V.hero = nxt
      if V.Items then V.Items.onHexEnter(nxt) end
    end
    if not p.alive and (p.deathCause == nil or p.deathCause == 'exhaustion') then p.deathCause = 'road' end
    V.sel, V.center = V.hero, V.hero
    W.updateRoutes()
    local c = here()
    if c then Know.onArrive(c); Store.swapActiveTown(c) end
    if V.Story then V.Story.check() end
    home()
    if led.daysLived > 0 or stop or not p.alive then
      led.stopReason = stop or led.stopReason
      Week.afterTurn(led, led.daysLived > 1 or stop ~= nil)
    elseif V.Story and V.Story.pending then V.screen = 'story' end
  end)
end

local function drawTrip()
  local p = V.person
  V.header(W.shortPlace(V.hero) .. ' → ' .. W.shortPlace(V.sel))
  local stp, cst = W.routeSteps(V.sel), W.routeCost(V.sel)
  if V.sel == V.hero then V.wrap(L('Вы уже здесь.','You are already here.'), 90, 444, 28); V.bottom(V.go('map')); return end
  local y = 80
  if stp then
    local hours = math.ceil(cst / 5)
    local en = Hero.stepEnergy(p, cst)
    local free = max(0, p.energy - App.cfg.energyStop)
    local nights = max(fl(max(0, (V.hour or 8) + hours - 22) / 14 + 0.99), en > free and 1 + fl((en - free) / 60) or 0)
    V.bold(16, y, L('Пешком ','On foot ') .. hours .. L(' ч',' h') .. (nights > 0 and (L(' · ночёвок: ',' · nights: ') .. nights) or ''), 448, 24)
    V.text(16, y + 36, L('Уйдёт бодрости: ','Energy needed: ') .. en .. L(' из ',' of ') .. p.energy .. L(' · пайков: ',' · rations: ') .. (p.rations or 0), 448, 18)
    y = y + 70
    if nights > 0 then
      y = V.wrap(p.tent and L('Ночевать придётся в палатке.','You will sleep in your tent.') or L('Ночевать придётся под открытым небом: холодно, и легко заболеть. Палатка или попутка надёжнее.','You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'), y, 444, 25) + 6
      if (p.rations or 0) < nights then y = V.wrap(L('Пайков меньше, чем ночей.','Fewer rations than nights.'), y, 444, 25) + 6 end
    end
  else
    y = V.wrap(L('Пешком сюда не дойти: мешает вода. Нужна лодка, мост, поезд или самолёт.','You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'), y, 444, 27) + 10
  end
  local It = V.Items
  if It and It.lease and W.S(V.sel) ~= It.lease.cid then
    y = V.wrap(L('С жилья вы съедете: за прожитые дни придётся рассчитаться.','You will move out: rent for the days lived is settled when you leave.'), y, 444, 25) + 6
  end
  y = max(y + 8, 330)
  if stp then
    V.btn(8, y, 464, 72, L('Идти пешком','Walk'), function()
      local target = V.sel
      local go = function() UI.walkTo(target) end
      if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(target, go) else go() end
    end)
    y = y + 80
  end
  if V.Transit and V.Transit.tripOptions and V.Transit.tripOptions(y - 8) then y = y + 70 end
  if App.screens.transit then
    if here() and W.S(V.sel) then V.btn(8, y, 228, 62, L('Билеты','Tickets'), function() V.open('transit', 1) end) end
    V.btn(here() and W.S(V.sel) and 244 or 8, y, here() and W.S(V.sel) and 228 or 464, 62, L('Попутка','Hitch a lift'), function() V.open('transit', 3) end)
  end
  V.bottom(V.go('map'))
end

local function drawLayers()
  V.header(L('Что показывать на карте', 'What the map shows'))
  local names = V.ru and {'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}
    or {'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
  for k = 1, 7 do
    V.btn(8, 74 + (k - 1) * 68, 464, 62, (V.on[k] and '●  ' or '○  ') .. names[k], function() V.on[k] = not V.on[k]; V.layerKey = nil end)
  end
  V.btn(8, 556, 464, 62, (V.mapLite and '●  ' or '○  ') .. L('Простая карта (быстрее рисуется)','Plain map (draws faster)'), function() V.mapLite = not V.mapLite; V.layerKey = nil; Store.saveIndex() end)
  V.bottom(V.go('map'))
end

local function drawSeason()
  V.header(V.debug and L('Календарь (отладка)','Calendar (debug)') or L('Погода по месяцам','Weather by month'), W.shortPlace(V.sel) .. ' · ' .. V.stamp(0))
  local curM = V.current()
  local z = (W.Z(V.sel) == 3 and W.O(V.sel) >= 55) and 4 or W.Z(V.sel)
  for j, mname in ipairs(V.calendar()) do
    local x = 8 + (j - 1) % 3 * 155; local y = 80 + fl((j - 1) / 3) * 118
    local h = V.heat(V.sel) - V.temps[z][curM] + V.temps[z][j]
    V.btn(x, y, 152, 110, nil, V.debug and function() V.date(j); W.updateRoutes(); V.screen = 'map' end or nil)
    V.text(x + 4, y + 18, mname, 144, 19, true)
    V.bold(x + 4, y + 52, (h > 0 and '+' or '') .. h .. '°', 144, 25, true)
    if j == curM then V.ink(x + 16, y + 94, 120, 7) end
  end
  V.wrap(L('В мороз и жару дорога отнимает больше сил, а ночёвка на улице опаснее.','Frost and heat make the road harder and a night outside more dangerous.'), 570, 444, 25)
  if V.playing() and not V.debug then V.btn(8, 630, 228, 54, L('Прожить месяц','Live a month'), function() UI.live(30) end); V.btn(244, 630, 228, 54, L('План недели','Week plan'), V.go('week_plan')) end
  V.bottom(V.go('map'))
end

local function drawMenu()
  V.header(L('Меню', 'Menu'))
  local rows = {
    { L('Сохранения','Saves'), V.go('slots') },
    { L('Миры и прожитые жизни','Worlds and finished lives'), function() V.open('roster', 2) end },
    { L('Боковые кнопки','Side buttons'), V.go('keys') },
    { L('Как играть','How to play'), function() V.Guide.topic = nil; V.screen = 'help' end },
    { L('Настройки','Settings'), V.go('settings') },
    { L('Новая жизнь','New life'), function() V.Guide.newGame() end },
    { L('Выйти в начало','Exit to the start screen'), function() if V.playing() then Store.saveSlot(0, true) end; V.home() end },
    { L('Выйти из игры','Leave the game'), V.quit },
  }
  for i, r in ipairs(rows) do V.btn(8, 72 + (i - 1) * 66, 464, 59, r[1], r[2]) end
  V.text(16, 606, 'Life17 ' .. App.ver .. L(' · мир #',' · world #') .. V.seed, 448, 18, true)
  V.bottom(V.go('map'))
end

local function drawSettings()
  V.header(L('Настройки', 'Settings'))
  local function save() Store.saveIndex() end
  V.btn(8, 80, 464, 70, L('Язык: русский','Language: English'), V.otherLang)
  V.btn(8, 160, 464, 70, L('Боковые кнопки: что делают','Side buttons: what they do'), V.go('keys'))
  V.btn(8, 240, 464, 70, L('Карта: ','Map: ') .. (V.mapLite and L('простая, быстрая','plain, fast') or L('подробная','detailed')), function() V.mapLite = not V.mapLite; V.layerKey = nil; save() end)
  V.btn(8, 320, 464, 70, L('События мира: ','World events: ') .. (V.noEvents and L('выключены','off') or L('включены','on')), function() V.noEvents = not V.noEvents end)
  V.btn(8, 420, 464, 60, L('Состояние программы','Program status'), V.go('diagnostics'))
  V.btn(8, 490, 464, 60, L('Отладка: ','Debug: ') .. (V.debug and L('включена','on') or L('выключена','off')), function() V.debug = not V.debug; V.layerKey = nil end)
  V.bottom(V.go('menu'))
end

local function drawDiagnostics()
  V.header(L('Состояние программы', 'Program status'))
  local mem = V.mem()
  local rows = {
    { 'Lua', tostring(_VERSION) },
    { L('Версия','Version'), App.ver },
    { L('Память','Memory'), mem and (fl(mem) .. ' KB') or '—' },
    { L('Память, пик','Memory peak'), V.highGC and (fl(V.highGC) .. ' KB') or '—' },
    { L('Чтений и записей','Reads and writes'), Store.ioReads .. ' / ' .. Store.ioWrites },
    { L('Размер сохранения','Save size'), Store.lastSaveBytes .. ' B' },
    { L('Мир','World'), '#' .. V.seed .. ', ' .. (V.totalHex or 0) },
  }
  for i, r in ipairs(rows) do
    local y = 80 + (i - 1) * 52
    V.text(16, y, r[1], 260, 20); V.bold(280, y, r[2], 184, 20)
    V.line(14, y + 40, 466, y + 40)
  end
  V.btn(8, 470, 464, 62, L('Освободить память','Free memory'), function()
    if ctx and ctx.gc then pcall(function() ctx.gc:collect() end) end
  end)
  V.bottom(V.go(V.playing() and 'settings' or 'start'))
end

App.reg('ui_shell', {
  drawFallback = drawStart,
  dock = UI.dock,
  startLife = UI.startLife,
  createLife = UI.createLife,
  screens = {
    start = drawStart, import11 = drawImport11, slots = drawSlots, roster = drawRoster, bio = drawBio,
    new = drawNewWorld, code = drawCode, creator = drawCreator, letter = drawKeyboard,
    map = drawMapScreen, world = drawMapScreen, place = drawPlaceScreen, go_walk = drawWalkMenuScreen, city_item = drawCityItem,
    hero = drawHeroScreen, deals = drawDealsScreen, journal = drawJournalScreen,
    trip = drawTrip, inspect = drawInspect, layers = drawLayers, season = drawSeason,
    menu = drawMenu, settings = drawSettings, diagnostics = drawDiagnostics,
  }
})
