local o=L17
do
local a=o.V
local A,T,aQ,I,_,D=o.math.fl,o.math.abs,o.math.min,o.math.max,o.math.round,o.math.clamp
local b=a.L
local l,an,N,s,v=a.World,a.Civic,a.Know,a.Hero,a.Store
local h={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=h
local function O()return l.S(a.hero)end
local function bZ()a.screen=O()and'place'or'map'end
function h.topBar(c7)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for k=0,2 do a.ink(15,46+k*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('Ğœõ'))
local cg=a.weekday()a.bold(68,39,a.weekdays()[cg],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('ı'))if c7 and a.sel~=a.hero and l.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('ö '),138,19,true)
elseif a.Week then
local by=a.Jobs and a.Jobs.current
local m,z=b('÷'),b('')if a.Trip and a.Trip.away()then m,z=b('ö '),b('ÊÛ=Î')elseif a.Runs and a.Runs.away()then m,z=b('ö '),b('+GA+Ï')
elseif not by then m,z=b('Ğ‘ '),b('ÊÛ=Î')elseif cg>5 then m,z=b('ö'),b('ÊÛ=Î')elseif by.lastShiftDay==a.elapsed then z=b('')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,z,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('ÀÊÛ=Î'))end
h.skips(77)end
function h.live(w)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then h.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(w)
end
function h.resume()local M=h.from
h.from=nil
if M and o.screens[M[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=M[1],M[2],M[3],true
else a.screen=O()and'place'or'map'end
end
local co={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function a.pic(am,f,c,aO)local t=co[am]if not t then return end
f,c=_(f)-t[1],_(c+a.oy)-t[2]if aO and t.x==f and t.y==c then for e=1,#t.p do a.g:polyline(t.p[e])end;return end
if aO then t.x,t.y,t.p=f,c,{}end
for ah in t[3]:gmatch('%S+')do
local j={ah:byte(1,-1)}
for e=1,#j do j[e]=j[e]-(j[e]>92 and 41 or 40)+(e%2==1 and f or c)end
if aO then t.p[#t.p+1]=j end
if#j==4 and not aO then a.g:line(j[1],j[2],j[3],j[4])else a.g:polyline(j)end
end
end
function h.dock()local bt=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local bu={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for k=1,5 do
local f=(k-1)*96
local bC=(a.screen==bu[k])or(k==1 and a.screen=='world')a.hit(f,706,96,94,function()a.open(bu[k],1);a.layerKey=nil end,bt[k])
if bC then a.ink(f+8,706,80,6)end
a.pic(k==3 and a.person and a.person.sex==2 and'lady'or bu[k],f+48,743,a.g.polyline~=nil)if bC then a.bold(f,774,bt[k],96,16,true)else a.text(f,774,bt[k],96,16,true)end
end
end
function h.skips(r)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,r-35)for k,w in ipairs({1,7})do
local f=352+(k-1)*64
a.ink(f,35,2,r-35)a.hit(f,35,64,r-35,function()h.live(w)end,k==1 and b('ş')or b('ø'))local E=A((35+r)/2)-9
for e=1,k do
local K,j=f+33-k*7+(e-1)*13,{}for p=0,10 do local ah=1+aQ(p,10-p)*2;local bk,i=K,K+ah;if p%2==1 then bk,i=i,bk end;j[#j+1]=bk;j[#j+1]=E-6+p;j[#j+1]=i;j[#j+1]=E-6+p end
a.g:polyline(j)end
a.bold(f+2,E+8,k==1 and b('ş')or b('ø'),61,15,true)end
return true
end
local function bQ()local C=v and v.loadIndex()a.header('LIFE 17   /   '..o.ver)a.icon(240,160,2)a.bold(8,258,b('÷ '),464,29,true)
local aP=C and C.slots[C.lastSlot or 0]local c=308
if aP then
a.btn(8,c,464,76,b('ÀG+S*')..aP.heroName..' Â· '..aP.dateStr,function()v.loadSlot(aP.sid)end)c=c+86
end
a.btn(8,c,464,70,b('ø '),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,o.cfg.defaultStartYear or 1932,''a.candidate=nil;s.reroll()local a5=a.Story
a.originPick=a5 and(1+A(a.now()/7)%#a5.ORIGINS)or 1
a.screen=a5 and'origin'or'creator'
end)a.btn(8,c+148,228,62,b('÷'),a.go('slots'))a.btn(244,c+148,228,62,b('Ğœ  '),function()a.open('roster',2)end)if C and C.hasLegacy11 then
a.btn(8,c+218,464,56,b('ÀN=DB 1.1 (#')..tostring(C.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,b('ö'),a.quit)a.btn(165,722,150,64,b('ı '),function()a.Guide.topic=nil;a.screen='help'end)end
local function cD()a.header(b('Ğœ   1.1'))
a.wrap(b('øhEñJ=OC1.1HĞ˜XÉ^Ñ„ jOŞHıwÆ+S?'),84)a.btn(8,240,464,72,b('Ğ–ætÑZ]Ç'),function()v.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('úİITwQÊ'),function()v.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cR()local C=v.loadIndex()a.header(b('÷'))local a7=a.playing()for Q=0,5 do
local c=70+Q*100
local n=C.slots[Q]a.card(8,c,464,94)a.bold(18,c+8,Q==0 and b('Ğ')or(b('Ğ¯ ')..Q),130,18)if n then
a.bold(150,c+8,n.heroName..' Â· '..a.dollars(n.money),310,18)a.text(18,c+32,n.dateStr..' Â· '..n.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if n then
a.btn(14,c+54,148,36,b('ú'),function()if Q~=0 and C.slots[0]then
a.confirm(b('úİIóq')..Q..'?',b('Ğ¢åÿ~ItZñJ=OBÔp=&ÑZHĞ•B&ÌYFYMApSCÁé[XÌõ óå.'),function()v.loadSlot(Q)end,b('ú'))
else v.loadSlot(Q)end
end)end
if a7 and Q>0 then
a.btn(n and 166 or 14,c+54,148,36,b('Ğ—'),function()local function aY()if v.saveSlot(Q,true)then a.err=b('ØÄ×tóq')..Q..'.'end end
if n then a.confirm(b('ÀNpÄËóq')..Q..'?',n.heroName..', '..n.dateStr..b('HĞ­ApÄIÄÜU.'),aY,b('ÀNpÄQ'))else aY()end
end)end
if n and(Q>0 or not a7)then
a.btn(318,c+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£MæñJ=O?'),n.heroName..', '..n.dateStr..b('HöNÌIçÔP.'),function()v.deleteSlot(Q)end,b('Ğ£'))
end)end
end
a.bottom(a.go(a7 and'menu'or'start'))end
local function cO()local C=v.loadIndex()a.header(b('ı'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local u={}if a.filter==1 then for au=1,C.nextHid do u[#u+1]=C.heroes[au]end
elseif a.filter==2 then for du=1,C.nextWid do u[#u+1]=C.worlds[du]end
else for k=#C.bios,1,-1 do u[#u+1]=C.bios[k]end end
local m,z=a.pager(640,#u,5)if#u==0 then
a.wrap(a.filter==1 and b('Ğ—ÍILßëGFWZİRfñJOCtuZÇ.')
or a.filter==2 and b('Ğ—ÍILßëİFtWZİRfğC@.')or b('Ğ—ÍIäÌëÆSCO.'),240,444,28)end
for e=m,z do
local i=u[e]local c=212+(e-m)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,i.name..', '..i.age,250,20)a.text(18,c+42,table.concat(i.stats,' Â· '),250,18)a.btn(276,c+12,92,52,b('Ğ˜'),function()a.candidate=v.loadHeroTemplate(i.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),i.name..b(' ÄÜ=K TZêHøQCBäÌŞ.'),function()v.deleteHeroTemplate(i.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,c+10,i.label..'  Â·  '..i.baseYear,300,20)a.text(18,c+42,b('÷: ')..i.nations..' Â· '..b(' ')..i.sizeId,300,18)a.btn(326,c+12,138,52,b('ö'),function()a.draft=tostring(i.seed);a.pending=i.sizeId;a.mode=i.profile
a.nn=i.nations;a.nd=i.density;a.pendingChance=i.chance;a.start=i.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,i.name..' ('..i.years..')',440,20)a.text(18,c+42,i.epitaph,440,18)a.hit(8,c,464,76,function()h.bio=i.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cv()local dm=h.bio and v.readCompletedBio(h.bio)a.header(b('À '))a.wrap(dm or b('ÀXGVDBjñJOÄ.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local bA={2,3,5,7,9}local cj={{1925,{'Ğ›FG[FGHÀÄEÁK=Îõ.'}},{1945,{'ĞZÏ@FJFòÒCyÁ.'}},
{1970,{'Ğ¨ôFyX@OêFP qñu.'}},{1995,{'Ğ¢P RôFWõNéDS.'}},{9999,{'Ğ˜NUFLZ]BPÑ„éTà=.'}},
}local function dc(f,c,ah,r,ag,Y,dl)a.box(f,c,ah,r);a.box(f+3,c+3,ah-6,r-6)local ct,cu=f+ah/2,c+r/2
local b8,da=(ah/2-14)*(0.46+ag*0.135),(r/2-12)*(0.46+ag*0.135)local a1={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function aX(m,e)local w=A(m)%20
local p=(a1[w+1]+(a1[(w+1)%20+1]-a1[w+1])*(m-A(m)))/100*e
local j=m*math.pi/10
return ct+b8*p*math.cos(j),cu+da*p*math.sin(j)end
for i=1,3 do
local P={}for m=0,20 do local L,x=aX(m,1+(i-1)*4/b8);P[#P+1],P[#P+2]=_(L),_(x+a.oy)end
if i==1 then a.g:polyline(P)else for m=i,19,2 do a.line(P[m*2-1],P[m*2]-a.oy,P[m*2+1],P[m*2+2]-a.oy)end end
end
if Y>1 then
for w=0,Y-1 do
local m=20*w/Y+1
for e=1,9,2 do
local L,x=aX(m+(e%4-1)*0.22,e/10);local K,p=aX(m+(e%4-1)*0.1,(e+1.1)/10)
a.line(L,x,K,p)end
end
end
for w=0,Y-1 do
local m,c8=20*w/Y+1,20/Y
for j=1,dl do
local L,x=aX(m+c8*(0.14+0.72*((j*0.618+w*0.21)%1)),0.3+0.56*((j*0.414+0.1+w*0.17)%1))if j==1 then a.ink(L-3,x-3,7,7);a.cut(L-1,x-1,3,3)else a.ink(L-1,x-1,3,3)end
end
end
end
local function dg(f,c)for e=0,15 do
local m,p=e*math.pi/8,e%2==0 and 21 or 17
a.line(f+12*math.cos(m),c+12*math.sin(m),f+p*math.cos(m),c+p*math.sin(m))end
local P={}for e=0,16 do local m=e*math.pi/8;P[#P+1],P[#P+2]=_(f+9*math.cos(m)),_(c+a.oy+9*math.sin(m))end
a.g:polyline(P)for e=-2,6,2 do local K=math.sqrt(81-e*e);a.line(f+e*0.4,c+e,f+K,c+e)end
end
local function cK()a.draft=a.draft or''a.mode=a.mode or 1
local af,aM=o.cfg.minStartYear,o.cfg.maxStartYear
a.start=D(a.start or 1932,af,aM)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
local ag,Y,bb=a.pending or 1,a.nn or 2,a.nd or 5
local bR=bb+A(bb*0.7)+1
local dv=({{30,20},{40,30},{50,40},{60,50}})[ag]dc(8,68,184,124,ag,Y,bR)local bS;for W,i in ipairs(cj)do if a.start<i[1]then bS=b(i[2][1],i[2][2]);break end end
a.wrapAt(bS,204,74,264,24,3)a.text(204,150,b('ş ')..Y*bR..b(' dG+tBÁ'),264,17)a.text(204,172,ag>=3 and b('÷ÕÁë+CÖVd')or b('÷ÕÁëDG'),264,17)
local function S(c,am,dq)a.text(14,c,am,150,19);a.bold(168,c-1,dq,200,20)end
S(206,b('Ğ“ '),tostring(a.start))a.scale(92,236,296,a.start-af+1,aM-af+1,af,aM,function(e)a.start=af+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=I(af,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=aQ(aM,a.start+1)end)S(300,b('Ğ  '),({b(''),b(''),b(''),b('')})[ag])a.scale(26,330,428,ag,4,b(', 30 Ã— 20'),b(', 60 Ã— 50'),function(e)a.pending=e end)
S(390,b('÷'),tostring(Y))a.scale(26,420,182,Y,6,'1','6',function(e)a.nn=e end)local bc=3;for e,x in ipairs(bA)do if x==bb then bc=e end end
a.text(258,390,b('Ğ“'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bc],124,20)
a.scale(272,420,182,bc,5,b(''),b(''),function(e)a.nd=bA[e]end)a.text(14,482,b('ı'),150,19)for e,E in ipairs({2,3,4,1})do
local f=8+(e-1)*117
a.card(f,508,113,90,function()a.mode=E end)if E==2 then a.pic('pine',f+56,538)elseif E==3 then a.pic('hut',f+56,538)elseif E==4 then dg(f+56,538)else a.pic('peak',f+56,538)end
a.text(f+4,570,l.profiles()[E],105,17,true)if a.mode==E then a.box(f+3,511,107,84);a.box(f+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('ı '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('XÛWRôAÕÁKXÛBZKC'),420,16)a.bold(448,628,'â€º',20,26)a.btn(8,722,148,66,b('ø'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('ş: ')or b('ø '),function()
if not a.candidate then s.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else h.startLife()end
end)end
local function cx()a.header(b('ı '))a.wrap(b('ıX Ï×pÄËBËz*B CM q=çÔÙT~CTÙHÀä~DGìYKáÉ^.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local n=({[10]=b('÷'),[11]='0',[12]='â€¹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+A((e-1)/3)*88,150,80,n,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..n end
end)end
a.btn(8,722,464,66,b('Ğ“'),a.go('new'))end
local function cy()local d=a.candidate or s.reroll()local ac=s.freePoints(d)
a.header(b('Ğ“'))a.card(8,66,464,114)s.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(d.age),210,18)a.btn(130,132,165,44,b('Ğ˜'),function()h.edit=d.name;h.lat=not a.ru;h.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ö'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),s.reroll)a.btn(160,186,148,48,b('À'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then s.rollName(d)end end)
a.btn(312,186,78,48,b('-1 '),function()d.age=D(d.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()d.age=D(d.age+1,18,65)end)local dd=s.statNames()local bx=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for k=1,6 do
local c=246+(k-1)*66
a.bold(14,c+6,dd[k],172,20)a.bold(186,c+5,tostring(d.stats[k]),34,22)
a.text(14,c+32,bx[k],208,16)a.btn(224,c,60,56,'-',function()d.stats[k]=I(1,d.stats[k]-1)end)for e=1,9 do local f=278+e*13;if e<=d.stats[k]then a.ink(f,c+18,9,20)else a.box(f,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ac<=0 then a.err=b('÷[XÉ WtU*CZ-O.')
elseif d.stats[k]<9 then d.stats[k]=d.stats[k]+1 end
end)end
a.bold(12,650,b('÷[XÉ W*')..ac,456,21,true)a.text(12,680,b('K1 E9Fôç33 ì&ÅI[D'),456,16,true)
a.btn(8,722,148,66,b('ø'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('÷JOIG'),function()if ac>0 and not d.warned then d.warned=true;a.err=b('úDMÄI[XÉCêHøSCÿÁ JFÍBÙwBY+.');return end
local au=v.saveHeroTemplate(d,a.Face.of(d))if au then a.Guide.hid=au;a.candidate=nil;a.screen='pick'end
end)end
function h.createLife()local d=a.candidate or s.reroll()local R=A(a.now())o.resetState()a.seed=tonumber(a.draft)or(1+(R*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+R)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
h.arch,h.walkMsg={},nil
v.newGame()a.inGame=true
l.resize(a.pending or 1)l.gen()s.spawn(d)a.candidate=nil
l.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)v.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function bG()h.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function h.startLife()local C=v.loadIndex()local n=C.slots[0]if n then
a.confirm(b('øËVõ ?'),n.heroName..', '..n.dateStr..b('*ÑAIKtZñJ=OBBÔp=YHĞ§ZfäæÁFpSCtóåéû÷J=Oü.'),bG,b('øËVõ'))
else bG()end
end
local function cG()a.header(b('Ğ˜~òñY'))a.card(10,74,460,66)a.bold(18,94,h.edit..'_',444,24,true)local af=h.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local dp=h.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local bE=h.cap and dp or af
local bs=h.lat and 1 or 2
local function a6(ar)local W,bm=h.edit:gsub('[^\128-\191]','')if bm<24 then h.edit=h.edit..ar;h.cap=(ar==' 'or ar=='-')end
end
for g=1,#bE/bs do
local ar=bE:sub(1+(g-1)*bs,g*bs)a.btn(6+((g-1)%7)*67,156+A((g-1)/7)*68,66,66,ar,function()a6(ar)end)
end
a.btn(8,510,102,60,h.lat and'ĞĞ‘Ğ’'or'ABC',function()h.lat=not h.lat end)a.btn(114,510,96,60,h.cap and'abc'or'ABC',function()h.cap=not h.cap end)a.btn(214,510,168,60,b('À'),function()a6(' ')end)a.btn(386,510,86,60,'-',function()a6('-')end)
a.btn(8,576,224,60,b('ú'),function()h.edit='';h.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()h.edit=h.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local n=h.edit:match('^%s*(.-)%s*$')if n~=''and a.candidate then a.candidate.name=n;a.candidate.custom=true end
a.screen='creator'end)end
local function bP()local aA=(a.screen=='world')l.prepare()l.showmap(aA)h.topBar(true)local a3=a.ink
local db={
{function(f,c)a.pic('flag',f,c)end,a.go('spots'),b('Ğœ ')},{function(f,c)a.pic('layers',f,c)end,a.go('layers'),b('÷ ')},{function(f,c)a3(f-10,c-1,21,3);a3(f-1,c-10,3,21)end,function()if aA then a.screen='map';return end
local q=l.S(a.sel)if q and not l.Cities()[q].ghost and a.Town then a.Town.show(q);a.Town.back='map'else a.err=b('Ğ‘ÓC×ZEdèABNO*YMAYSC&XÛ O.')end
end,b('Ğ‘')},
{function(f,c)a3(f-10,c-1,21,3)end,a.go('world'),b('ş')},{function(f,c)a.pic('aim',f,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('ı ')}}for e,z in ipairs(db)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,z[2],z[3])
z[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if l.drawMiniIcon then l.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local j=l.city(a.sel)local q=l.S(a.sel)a.bold(78,588,j and l.title(j)or l.name(a.sel),222,22)local F=j and q and N.publicSummary(q)or nil
a.text(78,620,F and(F.popStr..' Â· '..F.econTag)or l.temp(a.sel),222,17)local aF=l.routeSteps(a.sel)local a9=(F and F.badge and F.badge~='')and(' Â· '..(F.badge:match('^[^Â·]+ Â·[^Â·]+')or F.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('ö ')..a9)
or(aF and aF>0)and(b(' ')..math.ceil((l.routeCost(a.sel)or 5)/5)..b(' ')..a9)or(b('W]j+')..a9),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,O()and b('ö ')or b('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,j and b('ú ')or b('ú'),a.go('inspect'))a.btn(306,640,160,50,b('Ğœ'),a.go('trip'))end
h.dock()end
local function ca(q,c,r)local G=N.cityScale(l.Cities()[q])for k,p in ipairs(G)do
a.bold(14,c+5,p[2],170,19)for e=1,10 do
local f=188+(e-1)*20
if e<=p[3]then a.ink(f,c+8,16,14)else a.box(f,c+8,16,14)end
end
a.bold(394,c+4,tostring(p[3]),40,21,true)a.bold(446,c+12,'â€º',22,26)a.text(14,c+31,p[4],424,17)a.line(14,c+r-1,466,c+r-1)a.hit(0,c,480,r,function()h.scaleCid,h.scaleIdx=q,k;a.screen='city_item'end,p[2])
c=c+r
end
return c
end
local function cw()local q=h.scaleCid or O()or 1
local j=l.Cities()[q]local G=N.cityScale(j)local p=G[D(h.scaleIdx or 1,1,I(1,#G))]if not p then bZ();return end
a.header(p[2],l.title(j))for e=1,10 do
local f=16+(e-1)*37
if e<=p[3]then a.ink(f,84,31,30)else a.box(f,84,31,30)end
end
a.bold(390,84,p[3]..'/10',80,26,true)local c=a.wrap(p[4],134,444,30)+10
a.bold(16,c,b('ÚóqÙ'),448,19)c=a.wrap(p[5],c+28,444,27)+14
a.bold(16,c,b('Ğ§ÃÑÃYKR'),448,19)
c=a.wrap(p[6],c+28,444,27)+14
local aR=O()and j.cells[1]and l.city(a.hero)if aR and O()~=q and aR.d then
local E=N.cityScale(aR)[h.scaleIdx]if E then
a.text(16,c,b('ş~J=OF')..l.title(aR)..': '..E[3]..'/10',448,19)
c=c+36
end
end
if O()==q then
for W,m in ipairs(p[7]or{})do
if o.screens[m[2]]then
a.btn(8,c,464,62,m[1],function()a.open(m[2],m[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(G[(h.scaleIdx-2)%#G+1][2]),function()h.scaleIdx=(h.scaleIdx-2)%#G+1 end)
a.btn(244,620,228,58,G[h.scaleIdx%#G+1][2]..' â€º',function()h.scaleIdx=h.scaleIdx%#G+1 end)a.bottom(function()if O()==q then a.open('place',2)else a.screen='inspect'end end)end
local function cE()local k=a.sel;local j=l.city(k);local q=l.S(k)
a.header(j and l.title(j)or l.name(k),l.title(l.country(k))..' Â· '..l.temp(k))if j and q then
local F=N.publicSummary(q)if j.ghost then
a.wrap(table.concat(F.lines,' '),84,444,27)elseif F.lvl>=1 then
ca(q,68,59)a.text(16,546,(F.lvl>=2 and''or b('ÀEU]BH'))..F.popStr..' Â· '..((j.now or 0)>0 and l.product(j,1)or b('ÊBBÑ„N')),448,17)
else
a.wrap(b('ú dèCLBOóçjÅV*MWFBUfEÁ]j.'),84,444,28)a.wrap(F.lines[2]..' '..F.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local aG=l.W(k)local c=a.wrap((aG==0 and b('úİZCÏÇ')or aG and b('ú')or(l.terrain(k)..', '..l.cover(k)))..'. '..l.climate(k)..'.',84,444,28)+14
local aA=a.Great and a.Great.note(k);if aA then c=a.wrap(aA,c,444,27)+10 end
if aG and l.routeSteps(k)then a.wrap(b('ÀIõAÅ*EFEÏDq@B&[^XHĞ›Á NKZEtÏGFAVóË&Á]P*SCENApUÈ.'),c,444,27)
elseif aG==0 then a.wrap(b('÷yÁYRXAEdoÙHÀW]jÆBBÊNIjJSHÀNJëÏ×&XFGX] LA@ByÁZFÍBdè +DQ×P.'),c,444,27)
elseif aG then a.wrap(b('ÀÇYRXHÀW]jÆ*ÖXSCNdFÿSCÏD @BXåHö @É^ÏG NEpNpUFBZA+GAWGó.'),c,444,27)
else a.wrap(b('Ğ—ÍIOÃjÁHĞœ×ÆBY[I@BJæÊN.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(k)and b('úJSëõÕ')or b('À õ'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cT()local d=a.person;local q=O();local j=l.city(a.hero)if not q or not j or j.ghost then bZ();return end
local ac=a.Week.minutesLeft()a.header(b('À'),l.title(j)..b(' s[X×')..A(ac/60)..b('  ')..ac%60 ..b(' '))
a.wrap(h.walkMsg or b('ıApÌ? öÁ ÍIîKÇO*WA×WSŞFäUëZEQ.'),76,444,26,4)local function U(c3,ba,bh,X)return function()
if bh>0 and d.energy<bh+5 then a.err=b('øCQÔXGDHöSÍ.');return end
if d.cash<ba then a.err=b('ø ')..a.dollars(ba)..'.';return end
if not a.Week.spend(c3)then return end
o.tx(function()d.cash=d.cash-ba;d.energy=I(0,d.energy-bh);X()end)
end
end
local function ak(cX,c5,de)d.satiety=D(d.satiety+cX,0,100);d.mood=D((d.mood or 60)+c5,0,100);d.stress=D((d.stress or 0)+de,0,100)end
local G={}local function S(dj,df,X)G[#G+1]={dj,df,X}end
S(b('úiUëBÆÅIÒÍê'),b('1  sYUCùhf&@Á BJi'),U(60,0,4,function()
ak(0,3,0)local aW=a.Items and a.Items.weeklyRoomRent(j)or 8
N.record(q,'rent','$'..aW..b('/'),b(''),true)local dr=_((an.meanWeeklyWage(j)or 20)*(an.econState(j).mult or 1))local b0=(j.now>0 and(l.product(j,1)..', ')or'')..b(' $')..dr..b('é=Îõ')
N.record(q,'jobs',b0,b('ÑŠ'),true)h.walkMsg=b('ıQfÕõKE$')..aW..b('é=ÎõHøA+CÖÑŠO*')..b0..b('HØÄ×t=O.')
end))S(b('ãÆæÆ'),b('30 ÛsYWDEBV[D'),U(30,0,2,function()local aV=a.Social and a.Social.townPeople(q)or{}local J=aV[(A((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%I(1,#aV)+1]
local am=J and J.name or an.mayor({originId=q*7+a.day%5})if J then a.Social.bond(J,5)else N.addContact(am,b(''),q,0)end
local as=a.Events and a.Events.here(q)[1]local bN=j.services and j.services[3]and j.services[3].open>0 and b('yOùAJiUFíÁ]K$6')or b('yOùfUFSëÜKwñu')
N.record(q,'clinic',bN,am,false)local b6=a.Events and a.Events.news
h.walkMsg=am..': Â«'..(as and(a.Events.title(as)..b('HĞ•ÿÁ =ÎI')..as.left..b('. '))or b6 and(b('÷? ')..b6..'. ')or'')..b('ĞœÑ   ')..an.mayor(j)..b(',  ')..bN..'Â».'
end))S(b('÷'),b('45 , $2 Â·  +42'),U(45,2,0,function()ak(42,5,0);h.walkMsg=b('Ğ“^ BH÷ME.')end))S(b('Àw@BYNY'),b('1  Â·  -10'),U(60,0,0,function()ak(-2,6,-10);h.walkMsg=b('Ğ§rÜ êHĞ“yAY.')end))
S(b('Ğ‘'),b('1  30 F$4 sNf-18Fõ'),U(90,4,0,function()ak(12,10,-18)local J=a.Social and a.Social.townPeople(q)[4]if J then a.Social.bond(J,4)end
h.walkMsg=J and(b('Ğ—AîW^Jd[@Ä*')..J.name..'.')or b('Ğ¨VFÈFOÃOåAjS.')
end))if j.class>=2 then
S(b('Ğ '),b('1  30 , $9 Â·  +65, '),U(90,9,0,function()ak(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(q,2);d.dineDay=a.elapsed end
h.walkMsg=b('Ğ‘P~QNF~THörpLOÓ.')end))end
if not(a.Jobs and a.Jobs.current)then
S(b('ÀXÁÿY*zSFVSFWQ'),b('4 FXGDI-24 s$3FJéh'),function()
if d.oddDay==a.elapsed then a.err=b('÷XRfğCLJiM.');return end
U(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;ak(-12,-2,3);s.gainCraft(d,4,1)h.walkMsg=b('Ğ§UCáA&VHØQ@BJ*$3.')
end)()end)elseif j.services and j.services[1]and j.services[1].open>0 then
S(b('Ğ§'),b('2  Â·  -6, Á +1'),U(120,0,4,function()ak(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;s.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
h.walkMsg=b('Ğ¢YFÊFZä~O.')end))end
if a.Scene then S(b('ÀXJiê'),b('+ì&ôXFàêFÜY~Ji'),a.go('gigs'))end
for e,p in ipairs(G)do
local c=184+(e-1)*63
a.card(8,c,464,58,p[3])a.bold(18,c+6,p[1],440,20)a.text(18,c+32,p[2],440,17)end
a.bottom(a.go('place'))end
local function cs(d)a.bold(16,88,l.name(a.hero),448,24)local bB=a.Week
a.text(16,122,b('öjdèAs')..l.temp(a.hero),448,18)
local j=l.city(a.hero)if j and j.ghost then a.text(16,148,b('Ğ“è pGhHøBÊ[FBõ.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(o.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b('öZG^íM AhI@ jíSHÚAVóQ.');return end
if not bB.spend(120)then return end
d.napDay=a.elapsed;d.energy=D(d.energy+(o.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b('øóËtMQ')or b('øóËL iİ]='),function()bB.advanceTurn(1)end)a.btn(8,336,464,68,b('Ğ›æLå'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠÅIÁFDMI')..d.rations,function()h.eatRation()end)end
local p,ch=s.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b('Ğ ÄwpyUIAV*')..A(p/10)..','..p%10 ..'%'..(#ch>0 and(' ('..table.concat(ch,', ')..')')or'')..'.',500,444,25)
end
function h.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b('À .');return end
if d.satiety>=95 then a.err=b('ö .');return end
o.tx(function()d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end)
end
function h.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b('Ğ›TDtU.');return end
if(d.illness or 0)==0 then a.err=b('öf+GÒHĞ›TDEíXSëL.');return end
o.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;s.heal(d,8)end)
a.err=d.illness==0 and b('öf+GÒ.')or b('÷ .')end
local function cN()h.topBar(false)local d=a.person
local q=O()local j=l.city(a.hero)if not j or j.ghost then cs(d);h.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
N.onArrive(q)local F=N.publicSummary(q)local as=a.Events and a.Events.here(q)[1]a.bold(16,84,l.title(j),448,24)a.text(16,118,F.popStr..' Â· '..F.econTag..' Â· '..l.temp(a.hero)..(as and(' Â· '..a.Events.title(as))or''),448,18)
a.tabs({b('ı'),b('ú '),b('Ğ›õ'),b('À')},{[4]=function()a.Town.show(q)end})if a.filter==1 then
local g,ab,ay=a.Jobs and a.Jobs.current,a.Items,a.Biz
local aW=ab and ab.weeklyRoomRent(j)or 8
local c_=d.housing=='hotel'and b('ù')or d.housing=='relatives'and b('fÁCqèÉ')or d.housing=='own'and b(' ')
or ab and ab.lease and('$'..ab.lease.weekly..b('é=Îõ'))or(b('İBU! K$')..I(3,_(aW*0.65)))local ao=a.EduLaw
local cY={{b('ı '),{b('À'),b('uFiFõ'),'go_walk'},
{b('Ğœ'),b('uFXÕFLÕê'),'shop'},{b('Ğ–Á'),c_,'housing'},{b('Ğ‘ù'),(d.illness or 0)>0 and b('fyÉ*pS')or b('íÁ]K$6'),'clinic'}},
{b('şPEBh'),a.Trip and a.Trip.cur and{b('ı'),b('Î×')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('Ğ '),g and('$'..g.weeklyPay..b('é=Îõ'))or b('eTBdGÕ'),'jobs'},
{b('ÀXJiê'),b('&=WEáñ'),'gigs'},{b('÷Á '),ay and#ay.firms>0 and(b(' ')..a.dollars(ay.firms[1].cash))or b('KiìEpX'),'business',ay and#ay.firms>0 and 1 or 2},
{b('Ğ‘'),ao and#ao.loans>0 and b('RruS')or b('ßI@BïÌI+'),'bank'}},{b('Ğ“'),{b('Ğ£Á'),ao and ao.course and b(' Á')or b('åfBÈ'),'edu_law'},
{b('÷  '),ao and ao.legalCase and b('&erÎ!')or b('ÃÍIÏV'),'law'},{b('Ğ '),a.Politics and a.Politics.mayorCid==q and b(' ')or b('Ñ  '),'politics'},
{b('ö'),b('@UFLêFZ'),'transit',1},{b('Ğ“'),a.Press.fresh()and b('^VNF$1')or b('VN åh'),function()a.Press.view=nil;a.open('press',1)end},
{b('ı'),b('äêFpFo'),'underworld',1}},}local c=204
for W,H in ipairs(cY)do
a.bold(12,c,H[1],300,16);a.line(12+(H[1]and#H[1]>0 and 150 or 0),c+11,470,c+11);c=c+22
local e=0
for K=2,#H do
local a_=H[K];local aa=a_[3]
if type(aa)=='function'or o.screens[aa]then
local f=8+e%2*234;local x=c+A(e/2)*60
e=e+1
a.card(f,x,230,56,type(aa)=='function'and aa or function()a.open(aa,a_[4]or 1)end)a.bold(f+12,x+5,a_[1],208,20)a.text(f+12,x+31,a_[2],210,16)
end
end
c=c+A((e+1)/2)*60+4
end
elseif a.filter==2 then
ca(q,207,61)else
local aV=a.Social and a.Social.townPeople(q)or{}for k,J in ipairs(aV)do
local c=208+(k-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(J)end)a.Face.who(13,c+4,0.62,J)
a.bold(84,c+8,J.name,238,20)a.text(84,c+34,J.role..' Â· '..a.lower(J.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,A(86*D(J.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(J.trust),290,16)a.bold(446,c+22,'â€º',22,28)end
a.btn(8,624,464,62,b('ĞœÑ: ')..an.mayor(j),function()N.record(q,'mayor',an.mayor(j),b('Á'),true)if o.screens.politics then a.screen='politics'end
end)end
h.dock()end
local function cC()h.topBar(false)
local d=a.person
s.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..s.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and s.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷')})
if a.filter==1 then
local g=a.Jobs and a.Jobs.current
local bn=a.Politics and a.Politics.mayorCid>0
local c6=bn and l.Cities()[a.Politics.mayorCid]local cZ=d.housing=='hotel'and b('dDOùFÊóY')or d.housing=='relatives'and b('qèÉFÍQV')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ÿ, $')or b(', $'))..a.Items.lease.weekly..b('é=Îõ'))or d.housing=='own'and b(' ')or d.tent and b('')or b(' ')
a.card(8,208,464,60,bn and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,bn and(b('ĞœÑ, ')..l.title(c6)..', $'..a.Politics.mayorSalary())or g and((g.posTitle or d.jobTitle or'')..', $'..g.weeklyPay..b('é=Îõ'))or b(' '),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if O()then a.screen='housing'else a.err=b('Ğ–@Á ÿKtdè.')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,cZ,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('Ğ—  â€º'),d.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b('Ğ‘XGDI â€º'),d.energy,100)a.bar(420,b('÷  â€º'),d.satiety,100)a.bar(454,b('ø  â€º'),d.stress or 0,100)
a.bar(488,b('ø'),d.mood or 60,100)local t=a.Week and a.Week.diagnose(d)if t and t.btn then
a.wrap(t.body,524,444,22,4)a.btn(8,622,464,62,t.btn,t.act)else
a.wrap(b('öÁéL*V BuALİeõKYzå.'),530,444,25)
a.btn(8,622,464,62,b('ÀÊÛ=Î* Bu'),a.go('week_plan'))end
elseif a.filter==2 then
local al={}for y=1,s.craftCount()do local x=s.craftLevel(d,y);if x>0 then al[#al+1]={y,x}end end
table.sort(al,function(f,c)if f[2]==c[2]then return f[1]<c[1]end;return f[2]>c[2]end)
local cU=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úJeO*')..cU[d.edu or 1]..b(' Â·  ')..(d.weeksExp or 0)..b(' .'),448,18)
local c=240
if#al==0 then c=a.wrap(b('Ğ ÁP LìUHúBJDK&JiFqàDGt(ĞœÅEâ†’ Ğ›õ) B&å.'),244,444,26)+6 end
local m,z=a.pager(398,#al,3)for e=m,z do
local y,x=al[e][1],al[e][2]a.bold(16,c,s.craftName(y),250,19)a.text(270,c,s.craftRankTitle(x),110,17)a.bold(384,c,'+'..s.craftWageBonusPct(d,y)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,A(444*D(x,0,100)/100),8)c=c+50
end
local aE=s.statNames()
a.line(14,456,466,456)for k=1,6 do
local a0=462+(k-1)*32
a.text(16,a0,aE[k],176,19)for e=1,10 do local f=198+(e-1)*20;if e<=d.stats[k]then a.ink(f,a0+4,16,14)else a.box(f,a0+4,16,14)end end
a.bold(404,a0,tostring(d.stats[k]),60,20,true)end
a.btn(8,656,464,44,b('ãS*GhI')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aE=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aE[d.bagType or 0],448,21)
a.bar(240,b('ö  ')..s.maxWeight(d)..b(' '),s.curWeight(d),I(1,s.maxWeight(d)))a.bar(270,b('úÑŠÁ  ')..s.maxVolume(d)..b(' '),s.curVolume(d),I(1,s.maxVolume(d)))local u={}if(d.rations or 0)>0 then u[#u+1]={b('ÀÁ Ã— ')..d.rations,b(' +40'),b('÷ÑŠ'),h.eatRation}end
if(d.meds or 0)>0 then u[#u+1]={b('Ğ› Ã— ')..d.meds,b('OàÔXqDhIyÜO'),b('À'),h.takeMeds}end
if d.tent then u[#u+1]={b('À'),b('   +48  +24')}end
local aN={}for V,K in pairs(a.Items and a.Items.bag or{})do if K>0 and a.Items.def(V)then aN[#aN+1]=V end end
table.sort(aN)for W,V in ipairs(aN)do
local t,K=a.Items.def(V),a.Items.bag[V]local H,ac=a.Goods and a.Goods.G[V],a.Goods and a.Goods.w[V]u[#u+1]={b(t[2],t[3])..(K>1 and(' Ã— '..K)or'')..(H and H.k~='now'and ac and b(' s=Î*')..ac or''),a.Items.note(V),H and H.k=='now'and b('À')or nil,function()a.Goods.use(V)end}
end
local m,z=a.pager(644,#u,5)if#u==0 then a.text(16,316,b('ÀîHøğVCÆÕÁŞéàY.'),448,19)end
for e=m,z do
local i=u[e];local c=306+(e-m)*66
a.card(8,c,464,60)a.bold(18,c+7,i[1],i[3]and 310 or 440,19)
a.text(18,c+33,i[2],i[3]and 310 or 440,16)if i[3]then a.btn(338,c+6,128,48,i[3],i[4])end
end
else
local a4=a.Past
local c=a.wrap(s.bioLines(d)[1]..'. '..s.bioLines(d)[3]..'.',208,444,22,2)+4
local ce=a4.vetText(d)if ce then a.bold(16,c,ce,448,18);c=c+26 end
for W,cc in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cc[1],448,18);c=a.wrap(cc[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for k=#a4.life,1,-1 do
local i=a4.life[k]if c>500 then break end
a.bold(16,c,tostring(i[2]),56,18)c=a.wrapAt(i[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('öëABXfEYM'),function()a.open('life',1)end)a.btn(8,612,228,54,b('Ğ˜îo~BùP'),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)
end
h.dock()end
local function cz()h.topBar(false)local d=a.person
a.bold(16,84,b('ş'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local aq={}o.emit('deal_cards',aq)local m,z=a.pager(644,#aq,7)for e=m,z do
local c=124+(e-m)*73
a.card(8,c,464,67,aq[e][2])local W,bm=aq[e][1]:gsub('[^\128-\191]','')if bm>40 then a.wrap(aq[e][1],c+10,416,22,2)else a.text(20,c+21,aq[e][1],416,20)end
a.bold(446,c+18,'â€º',22,28)end
h.dock()end
local a2={rent={'ı'},jobs={'Ğ '},clinic={'Ğ‘ù'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function cV(e)if a2[e]then return b(a2[e][1],a2[e][2])end
local V=tonumber(tostring(e):match('^item_(%d+)$'))local t=V and a.Items and a.Items.def(V)return t and b(t[2],t[3])or tostring(e)end
local function c2(w)local bI,bp=a.logbook or{},v.pageSize
local bo=(a.logPages or 0)*bp
local H=bo+#bI-w+1
if H>bo then return bI[H-bo]end
local aT=A((H-1)/bp)+1
if h.arch.n~=aT or h.arch.g~=a.gid then h.arch={n=aT,g=a.gid,e=v.readArchivePage('lg',aT)}end
return h.arch.e[H-(aT-1)*bp]or'â€”'end
local function cF()
h.topBar(false)a.bold(16,84,b('ş'),448,24)a.tabs({b('Ğ¥'),b('ú '),b('Ğ—'),b('Ğ“')})if a.filter==1 then
local cb=(a.logPages or 0)*v.pageSize+#(a.logbook or{})
local m,z=a.pager(646,cb,4)if cb==0 then a.text(16,230,b('ÚìOóçj@.'),448,20)end
for e=m,z do
local c=210+(e-m)*108
local i=c2(e)local dt,bx=i:match('^(.-) Â· (.*)$')a.text(16,c,dt or'',440,16)
a.wrap(bx or i,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local q=l.S(a.sel)or O()local bJ=q and N.ensureCity(q)or{}a.bold(16,210,q and l.title(l.Cities()[q])or l.shortPlace(a.sel),448,21)local ae={}for e in pairs(bJ)do ae[#ae+1]=tostring(e)end
table.sort(ae)local m,z=a.pager(646,#ae,5)for e=m,z do
local M=bJ[ae[e]]local c=242+(e-m)*80
local bD=(a.elapsed or 0)-(M.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cV(ae[e])..': '..M.val,440,19)a.text(18,c+42,M.src..' Â· '..(bD<=0 and b('')or bD..b(' . '))..(N.isStale(M,ae[e]=='jobs'and'vacancy'or'price')and b('FÏEOŞ')or''),440,17)
end
if#ae==0 then a.wrap(b('Ğ¢É uO^UHÀGÍIBÆSCÒÍêFJÆSCõ^@BåSCU.'),250,444,26)end
elseif a.filter==4 then
local av=a.Press.issues
if#av==0 then a.wrap(b('öfÿÁ jLåMBUH÷^VNRXKJéÍù*ûĞœÅEâ†’ Ğ“Uü.'),230,444,26)end
for k=#av,1,-1 do
local c=210+(#av-k)*72
a.card(8,c,464,66,function()a.Press.view=av[k].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(av[k].n),440,19)a.text(18,c+37,a.Press.headline(av[k]),440,17)end
else
local u={}for W,y in ipairs(N.contacts)do u[#u+1]=y end
table.sort(u,function(f,c)if f.trust==c.trust then return f.id<c.id end;return f.trust>c.trust end)
local m,z=a.pager(646,#u,5)if#u==0 then a.wrap(b('Ğ—YW LìUHØOCtûĞœÅEâ†’ Ğ›õü.'),230,444,26)end
for e=m,z do
local y=u[e];local c=210+(e-m)*86
local j=l.Cities()[y.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,y)a.bold(84,c+8,y.name,240,20)a.text(84,c+34,y.role..' Â· '..(j and l.title(j)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(y.trust)or'')..' Â· '..y.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,A(126*D(y.trust,0,100)/100),8)
end
end
h.dock()end
function h.walkTo(aa)local Z,E=a.Way.start('foot',aa);if not Z and E then a.err=E end;return Z end
local function cS()local d=a.person
a.header(l.shortPlace(a.hero)..' â†’ '..l.shortPlace(a.sel))local aF,bL=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('öfğCÍ.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aF then
local b_=math.ceil(bL/5)local bg=s.stepEnergy(d,bL)local bU=I(0,d.energy-o.cfg.energyStop)local aS=I(A(I(0,(a.hour or 8)+b_-22)/14+0.99),bg>bU and 1+A((bg-bU)/60)or 0)
a.bold(16,c,b('À ')..b_..b(' ')..(aS>0 and(b(' sVÁ[*')..aS)or''),448,24)a.text(16,c+36,b('Ğ£ÁKXGD*')..bg..b('  ')..d.energy..b(' Â· : ')..(d.rations or 0),448,18)
c=c+70
if aS>0 then
c=a.wrap(d.tent and b('øóËíÁŞéMQ.')or b('øóËíÁëL iİ]=*yXVFBEpyUHÀMQì@BLìYÁ=.'),c,444,25)+6
if(d.rations or 0)<aS then c=a.wrap(b('ÀWthFó]Vó.'),c,444,25)+6 end
end
else
c=a.wrap(b('ÀW]õAj+*ÔXHøğ&XTFÏDFLÜ @ByÁ.'),c,444,27)+10
end
local ab=a.Items
if ab and ab.lease and l.S(a.sel)~=ab.lease.cid then
c=a.wrap(b('÷ @RfÑŠuU*AÆSCBíÁëJSQŞ.'),c,444,25)+6
end
c=I(c+8,330)if aF then
a.btn(8,c,464,72,b('Ğ˜ '),function()local aa=a.sel
local bW=function()h.walkTo(aa)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aa,bW)else bW()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if o.screens.transit then
if O()and l.S(a.sel)then a.btn(8,c,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(O()and l.S(a.sel)and 244 or 8,c,O()and l.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cI()a.header(b('Ğ§ÃLTË&T'))local aE=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'â—  'or'â—‹  ')..aE[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀGä~TA(DÇCoUŞ)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;v.saveIndex()end)
a.bottom(a.go('map'))end
local function cP()a.header(a.debug and b('ıMhÕI(iÊT)')or b('ÚXAEÍù'),l.shortPlace(a.sel)..' Â· '..a.stamp(0))local bM=a.current()local ci=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for g,c4 in ipairs(a.calendar())do
local f=8+(g-1)%3*155;local c=80+A((g-1)/3)*118
local r=a.heat(a.sel)-a.temps[ci][bM]+a.temps[ci][g]a.btn(f,c,152,110,nil,a.debug and function()a.date(g);l.updateRoutes();a.screen='map'end or nil)a.text(f+4,c+18,c4,144,19,true)
a.bold(f+4,c+52,(r>0 and'+'or'')..r..'Â°',144,25,true)if g==bM then a.ink(f+16,c+94,120,7)end
end
a.wrap(b('ö ÏG Bq+GAiOàÔyC@FAVÁì&ÓùC=.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀGæÍù'),function()h.live(30)end);a.btn(244,630,228,54,b('ÀÊÛ=Î'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function cJ()a.header(b('Ğœõ'))
local G={{b('÷'),a.go('slots')},{b('ĞœfBÆSCO'),function()a.open('roster',2)end},{b('Ğ‘WÒCVê'),a.go('keys')},{b('ı '),function()a.Guide.topic=nil;a.screen='help'end},
{b('ø'),a.go('settings')},{b('ø '),function()a.Guide.newGame()end},{b('öBtYM'),function()if a.playing()then v.saveSlot(0,true)end;a.home()end},{b('ö  '),a.quit},
}for k,p in ipairs(G)do a.btn(8,72+(k-1)*66,464,59,p[1],p[2])end
a.text(16,606,'Life17 '..o.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cQ()a.header(b('ø'))local function aY()v.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)a.btn(8,160,464,70,b('Ğ‘WÒCVê*ÃÎõ'),a.go('keys'))a.btn(8,240,464,70,b('ı: ')..(a.mapLite and b('ÆäFDJ')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;aY()end)
a.btn(8,320,464,70,b('÷Ö~J*')..(a.noEvents and b('õ')or b('õ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷îOCÆJ'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('õ')or b('õ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cA()a.header(b('÷îOCÆJ'))local aD=a.mem()local G={{'Lua',tostring(_VERSION)},{b('ö'),o.ver},{b('À'),aD and(A(aD)..' KB')or'â€”'},
{b('À, '),a.highGC and(A(a.highGC)..' KB')or'â€”'},{b('Ğ§O^BpÄ'),v.ioReads..' / '..v.ioWrites},{b('ãN ñJ=O'),v.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},
}for k,p in ipairs(G)do
local c=80+(k-1)*52
a.text(16,c,p[1],260,20);a.bold(280,c,p[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b('ú[Xæß'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
o.reg('ui_shell',{drawFallback=bQ,dock=h.dock,startLife=h.startLife,createLife=h.createLife,screens={start=bQ,import11=cD,slots=cR,roster=cO,bio=cv,
new=cK,code=cx,creator=cy,letter=cG,map=bP,world=bP,place=cN,go_walk=cT,city_item=cw,hero=cC,deals=cz,journal=cF,
trip=cS,inspect=cE,layers=cI,season=cP,menu=cJ,settings=cQ,diagnostics=cA,}})
end
do
local a=o.V
local A,aQ,I,D=o.math.fl,o.math.min,o.math.max,o.math.clamp
local b=a.L
local l,s,v=a.World,a.Hero,a.Store
local function ad(x)return b(x[1],x[2])end
local B={topic=nil}a.Guide=B
local bz={{{'ø,  '},{'Ğ‘Ü İBVIÕÁK24 XGDFA&iOàÔ40HıQA@BÖÿS*ûĞœÅüFûĞ–@Áü.'},function(d)return d.housing~='none'end,'housing'},
{{'ø '},{'ûĞœÅüFûãiüHĞ‘NSCõõ LXÿõ*KBYÒwiGõKuõÿõ.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'şæELê'},{'øSCûøuPüRïHÀQKEL=ÎOTFuAB@Á ë.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{'úÈæ$50'},{'Ğ­Ãpr&yÜHöJ îKK$6FÆÿhY~=Î~+G.'},function(d)return d.cash>=50 end,nil},{{'öSë@BÒJDBtÇÍ'},{'öN~WÊ*ûĞœÅüFûĞ£ÁüHøÒwJDÁKBF&T+^=.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'ÚYWSërõ'},{'ûĞœÅüFûĞ›õüHşz~LTKJiFLÏKhFÆdÈõKAe.'},function()return#a.Know.contacts>=2 end,'place'},
{{'öJFJBóçS'},{'÷[^+FpXFôFÇEÑJF+GHĞ¦PBKtûşPü.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function B.nextStep()for e,n in ipairs(bz)do if not n[3](a.person)then return e,n end end end
local aI={{{'÷ óçYQ'},{'BBÃğCÎV'}},{{'Ğ§Ã&ÑJ='},{'DGìïFP'},{
{'öN~DGT:RÇFhF+GC(Ğ—)FXGDI(Ğ‘X)FZDI(÷)FNf(øN)HÀNÒCBó]yF]HøNfYÖG.'},
{'öOqßIÊ+HûıÙü*åAHûĞœÅü:RÁFÃÏ×ÎËtdèHûĞ“Gü*+GFOFTHûşPü:RÁ YQHûş=Oü*ÃğCÈ.'},
{'Ğ +]CVBÇO*ûşhü BûøuPüHúBÅILB&T+]ÑJ=.'},{'÷GìrÈ[^WW^JAiİeUŞH÷PìAïRJÿÔYp.'}}},
{{'ı Á '},{'hF=ÎFYFñ'},{{'ı+CÎEpOàÔá*ÆTFJFÁHıAáfW@ÄFYSCûşhü*G^iJiÔhFLÅFLKBÆÁëpARô.'},
{'ûøuPü ÆeÔôI=^JHĞ•BSëZ-ÃeVFÇ~EäVSëBÆKe.'},{'Ğ¢ JifBuq&=ÎõRJõKtûÀÊj=Îü*YSC&DGqJAKQ.'},
{'ĞœÍù ùPW]Ï×ÆæNÜ MhÕ*YSC&Q.'}}},{{'÷@FyÜOFN'},{'ÃeÔBÃU'},{
{'Ğ‘XGDI[JÿÔZEñ*L İ^75FtÖÿSB60F&ÓùC24H÷&iOàÔK32 E56.'},{'øSC&õ^LTQPIRN=^DG*iGUŞFÃrO]ÎQHøNfOàõKFFFiHĞ£ ÏçJ~AuÈKà.'},
{'Ğ£NUIÏV*KäGDFyÜOFJf&JiFeoFdXABLDHĞ¢É^ow&X LTpéûĞ“GüFûĞ—+Gü.'},
{'ãéX ÆXSCi*ÁCyÜBYMAyQHÚCNBÏ×Æ+æIA[çÇÁT.'}}},{{'ãiABÁ'},{'TwJDÁKMe'},{
{'Ğ•DIÆä~JiFCÌfzêFBÅArÈÏHÀX T+RT^YÄVFóçe]jQUHö dèFCÎAÈFáÿCñJÿõ.'},
{'Ğ–MeCJDÁKrYÒWHĞ§NÜ qÍùt&ÑJjûãiü LSëVìûÚÒOü.'},{'ãé=Îõ &JiCNKzVCÎEBÎõKçzT*JùFVFLGFUMFÆXTFTFiÁHĞ¢BÜfÕõKhFYÒwBÊHú JiCLZRLYõFBjôA+G.'},
{'öXSPFàODfBÁBXKtÇfET:RJCWGDFuSCADMDõ BZÓ[HöJFàDJFÇLÁfB+QPBÒÜõKtÁÊ.'},
{'Ğ¢ÁÊ~JiA=HĞ˜=JFYhùABYMOìLÊõKtWàGê*Ù]Ç~BYWDe.'},{'øAğCtJCÏ×IÅÉ]@BJHĞ­ÃÒJõKtûşPüFû÷ğü.'}}},
{{'ş  '},{'WQFáDêFV'},{{'ş]LåõKdZÒ]@BDGK&[Á]áDHöÌBfBÇUFCåFACFBÕÁCÓOCWQ.'},
{'ÀÊÛdGÕ*ûĞœÅüFûÀÊüHøSC&õCÕOC@BáîFBOqLSŞRÁFÃrO]Ï×ÎQ.'},{'Ğ§ğ^àÛ@BpX Ï×ÒåæBJiQFAÏ×åæL VrBLDGæ[Á.'},
{'÷GKLê*ÁÒCÌKBÆÕõF+GCíXK[Ç.'}}},{{'÷Á '},{'ÊÁFàFpX'},{
{'øOCrÊìA$200*ÛjÇÔJHãé=Îõ pe*ZeFTFùY.'},{'ĞœDNW^BÑ„oCÌ×JÇOCdGÕHö Q]ùhC]jõßFtuV]dèCJfJ]ÅHÚÏõKJ&BÑ„@İ.'},
{'Ğ—ÕOCÎSë&ùA@BiÎHı+RJõKYYóOCBÖz+eOF+]íDJeõKVÒ.'},{'ıAùtyCFÌh JõÿHúÛCJiUFLìÒéiÑŠÜH÷ íByC$250é=Îõ dè NÁKUïIBy.'}}},
{{'ş'},{'TÙF@UFMQT'},{{'øATCYSC&dè BûĞœzüHÀW]KEá]BXGDFVõKtMQHĞ‘@UfBLìDÇ.'},
{'ÀNu M=^+GdRSCe-BìBTD[.'},{'Ğ£MBY+d*WQqÕKzFJiqLNUHúwNKEÊCûãiü.'}}},
{{'ãSCBİ'},{'GhFOF'},{{'ûĞ“GüFûãSüHúKÕõKJiFİFÎBBHı^GhIiİeÔX×OCRôYùQ.'},
{'Ğ¥JNDqLOàõKÇOGW^JéhF×jyCó]&BKYMVH÷@ABÒVÓ[DIXKrXBByÜ.'},
{'Ğ¨fSõëR*]BÈWDIõKKLÓùFÖOCKiTtBYOFÊAtdèCeÔBV.'},
{'ûşPü*+ìLJZFFABBtLMHĞ§]CJUF]yCpQß.'}}},{{'÷ù&BDGÓ'},{'ÍOFzFÊe'},{
{'ûşPüFûĞœTüH÷FÇUzCBÒDH÷YMAJõKE[CAPFLÑZqòõ JiqjG.'},{'öZG^WùNKtZ]CdèCAÍù LBjÕÁKB=FBÊÒHÀßIdG+tA70 =^SõëDGFBAO Ç.'}}},
{{'ØuO~B'},{'TÑ„FUFùFMõÙ'},{{'ĞùBLåõKty dGÕFLCEPÑ„ÌHÀNu LåW^ÑŠÜSCwpX*eUFÃÅIZEÒÍTH÷[^pX ZCÏ×ÒÅB&.'},
{'ıÑ„FoàNTFdDOùFêVFUF[ BÑ„NàHãé=ÎõRJõFÃuÈSHĞ£MBårdGÕFBõB.'},
{'öårhUëT^ÍùHĞ•çLTÔhFÆuÁÉ^AîW.'}}},{{'Ğ¥ABÕO'},{'ÖÑŠOFÑÙFU'},{
{'úÑŠO~BÊÛdèALTeõKX×BÃHĞ§ÃjÆÕÁŞFÆÕÁK@BjÆÕÁK*YSC&ÕOFûı Ìü.'},{'Ğ¥ÌRfBYeUCHĞ£É^BYSÉ^GRKíNÌõ ùhFDMÉCZõŞRõHĞ£d[fBDJ ÎõKPìd[.'},
{'Àä~BdèT~~íYKdèFE=^d[KrÑGHöMfBJAjÆÕõŞHøAÅESçNÜ =Îõ íXKVÒ^P.'},
{'øA[Á]áDCDGCÃXVHĞ›õCeCÕOCÎSë&ÑÙBBWQ*ÅJROFÑ„ÄRF@Á L İ.'},
{'Ğ–MD ÔEerGC@BÈHĞ§ÅVçjåS*EßCYÔÍIdè.'}}},{{'Ğ£ÓùABpW'},{'JSPFÕFõà'},{
{'ö V]dèCÏKJSHúËWPÁwFó]æÁJHĞ‘ÜVDIdèA&tuO EÁ.'},
{'Ğœ×BÏ*TàÉFğC+àFMÁFJÉHĞ¢BdèALRBÎõKerWGÁ]ÓùHĞ éT+^DJj[.'},
{'Ğ¢õfîKjÜHúğÁVçÜKtÓõFBÒXKÛÙ].'}}},{{'Ğ‘ufBDGê'},{'zÉF+GFiÉ'},{
{'ú u ÔUHÀouUCJFSCzÉ*Ù]ÌfzêFAùhfBJiAzHĞ“è iDJeõKÍù.'},
{'öPêCDGBhõKT*PFôFiYFàFàÙFÑèGFÏÌhFpLuOFÖNQoHĞ˜ uÊÔPwr=FADGKhBBY.'}}},
{{'Ğ›õ  '},{'zFõFU'},{{'şïCJDÁKKDÇ BLÏÿBBÙUFÍBEPCp.'},{'÷ FÃe]ÓFÏ×ÑŠQëBOŞHşU]ÌÉRÇ~BhFQEXÛ O Æ+Keqîoõ.'}}},
{{'Ğ“  Ñ'},{'ÒİFTYFßê'},{{'Ğ§ZfDËÑGFÌfQÅQFÅVDIBLXAäHÚZ]RrõUFDGìBXÖÇO*OC22% Oàõ.'},
{'ĞœÑ ÏÔ=DFò=DBBLDGæLBÁHĞ›õBpLYõFóçÓ@Ä.'},{'ĞœÑ BYMOwLÓùBNKjôÕFAqYeUCÒ*XVqQKÖVçWïÙFzdqMEBêHĞ§ÅÉ^LÁKUPH÷YMAJY.'}}},
{{'ãfdGÕ'},{'QFuÉFÖÊÒ'},{{'Ğ£ JVt[BYF+DQwBL+HĞ¦h jôA*eUFÃídè óHûÀÊüFû÷ÄWü LTKCÕO~EJY.'},
{'ö Q]Jj~+GFAàfBLLÉCÎAÆÕõKy.'},{'ÀXLÉ^ù BíÁ]ä[éuV]JjÈKÇHĞ ÄRh BÒCÅHşPEÏ×òÜ.'},
{'øMOwLÓùBA=ÎÉ^WïKÎÔÖÊfÇFÑ LXAíİeUHĞ§NÜ UCXAíÁKVÒ^YMO.'}}},
{{'ıVBBñJ=O'},{'WÒCVêFóê'},{{'Ğ‘WÒ]VT]Ï×YYæ[Á*hF=ÎõFÍùFÖuFÊåHûĞœhõüFûĞ‘WÒCVêü.'},
{'Ğ˜AñJUëALCT+çHĞ¨ÅIówÌÉFZfNË=WE=.'},{'Ğ“GtñÕõKXÛJ BJKtûø[^OüHúO]G]Ï×ÆæJÉCO.'}}},
}local function cB()local j=B.topic and aI[B.topic]if not j then
a.header(b('ı '))local w=#aI
for e,t in ipairs(aI)do
local f,c=8+(e-1)%2*234,72+A((e-1)/2)*68
a.card(f,c,e==w and w%2==1 and 464 or 230,64,function()B.topic=e end)
a.bold(f+12,c+7,ad(t[1]),e==w and 440 or 210,19);a.text(f+12,c+35,ad(t[2]),e==w and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(ad(j[1]))local c=80
if j[3]then for W,n in ipairs(j[3])do c=a.wrap(ad(n),c,444,26)+16 end
else
local b2=a.playing()and a.person.alive
local R=b2 and B.nextStep()local bv=0
for e,n in ipairs(bz)do
local bO=b2 and n[3](a.person)a.box(14,c+2,20,20);if bO then a.ink(18,c+6,12,12)end
a.bold(46,c,ad(n[1]),420,20)if not bO and bv<4 then bv=bv+1;c=a.wrapAt(ad(n[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==R and n[4]and o.screens[n[4]]then a.btn(46,c,240,42,b('À'),function()B.topic=nil;if n[4]=='place'then a.open('place',3)else a.open(n[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ö '),function()B.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ş'),function()B.topic=B.topic%#aI+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function B.newGame()a.draft='';a.candidate=nil;a.originPick=1;B.hid=nil;a.screen='pick'end
local function cM()
local C=v.loadIndex()a.header(b('ı  ?'))local u={}for au=1,C.nextHid do u[#u+1]=C.heroes[au]end
if#u==0 then a.wrap(b('Ğ—ÍIKeBGH÷ÕCò[d*FÓùFLÖVDHúÛñJOŞFBYË]Ï×WEX×=.'),90,444,28)end
local aw
a.Face.coarse=#u>5
for e,r in ipairs(u)do
if e>8 then break end
local f,c=8+(e-1)%2*234,68+A((e-1)/2)*116
if B.hid==r.hid then aw=r end
a.card(f,c,230,110,function()B.hid=r.hid end)if B.hid==r.hid then a.box(f+3,c+3,224,104);a.box(f+4,c+4,222,102)end
a.Face.draw(f+8,c+18,0.76,r.note and r.note:find('%.')and r.note or a.Face.of(r),r.age)local cW,c1=r.name:match('^(%S+)%s*(.*)$')a.bold(f+92,c+14,cW or r.name,132,19);a.text(f+92,c+38,c1 or'',132,18)a.text(f+92,c+64,a.years(r.age),132,17)local bH,w=1,0;for K=1,6 do if r.stats[K]>w then bH,w=K,r.stats[K]end end
a.text(f+92,c+85,s.statNames()[bH]..' '..w,134,15)end
a.Face.coarse=nil
local function b3()a.candidate=v.loadHeroTemplate(aw.hid);return a.candidate end
if aw then
a.btn(8,540,464,66,b('Ğ˜: ')..aw.name,function()b3();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()b3();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),aw.name..b(' ÄÜ=K ÄTHøQCBäÌŞ.'),function()v.deleteHeroTemplate(aw.hid);B.hid=nil end,b('Ğ£'))
end)elseif#u>0 then a.text(16,560,b('øSC&G.'),448,20,true)end
a.btn(8,670,228,50,b('÷ËG'),function()if#u>=v.maxHeroes then a.err=b('ĞœÅ yCU*NSCWd-O.');return end
s.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀNÒRDÇÉ'),function()s.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ø'),a.go(a.playing()and'menu'or'start'))end
local function aZ(w)return function()a.UI.live(w)end end
local ax={{'page',{'Ğ›DËDJOù'}},{'day',{'ÀGæh'},aZ(1)},{'week',{'ÀGæ=Îõ'},aZ(7)},{'month',{'ÀGæÍù'},aZ(30)},{'rest',{'şhIiAÜ h'},function()if a.Week.pendingAny()then return aZ(1)()end;local dw;o.tx(function()a.Week.restDay()end);a.err=b('öXV:RRMÄ.')end},
{'eat',{'ÚÖuËs$2'},function()local d=a.person
if l.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b('ö .')elseif a.Week.spend(45)then o.tx(function()d.cash=d.cash-2;d.satiety=aQ(100,d.satiety+42)end);a.err=b('ÚÖuMH÷ZDI')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b('øÔBDy[FBT.')end
end},{'back',{'ø'},function()a.back()end},{'save',{'÷JOIz'},function()if v.saveSlot(0,true)then a.err=b('÷.')end end},
{'map',{'ı'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ş'},function()a.open('deals',1)end},{'body',{'Ğ—+GCBo'},function()a.screen='body'end},
{'plan',{'ÀÊÛdGÕ'},function()local y=l.S(a.hero);if y then a.Town.show(y)else a.err=b('öfjtdè.')end end},{'none',{'ø'},function()end},}a.keys={up=1,down=1,page=true}B.ACT=ax
function B.press(e)
local m=ax[a.keys[e]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function cH()a.header(b('Ğ‘WÒCVê'),b('ÒNSCVåFLZ]D'))
B.key=B.key or'up'for k,e in ipairs({'up','down'})do
local f=8+(k-1)*236
a.btn(f,74,228,70,'',function()B.key=e end)a.bold(f+8,82,e=='up'and b('ö')or b('ø'),212,19,true)a.text(f+8,110,ad(ax[a.keys[e]][2]),212,16,true)if B.key==e then a.ink(f+8,134,212,5)end
end
local bX=math.ceil(#ax/2)for k,m in ipairs(ax)do
local f,c=8+(k>bX and 236 or 0),154+(k-1)%bX*52
a.btn(f,c,228,46,'',function()a.keys[B.key]=k;a.sideOff=false;v.saveIndex()end)a.text(f+8,c+14,(a.keys[B.key]==k and'â— 'or'')..ad(m[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷YMAÓDQFÍBÅIDJOù'),function()a.keys.page=not a.keys.page;v.saveIndex()end)a.wrap(b('öRÆ O~YKûÕüFï~ûUü.'),642,444,21,1)
a.bottom(a.go('menu'))end
o.reg('guide',{screens={help=cB,pick=cM,keys=cH}})
end
local a=o.V
local A,T,I,_,D=o.math.fl,o.math.abs,o.math.max,o.math.round,o.math.clamp
local b=a.L
function a.stop()local g=a.task
a.task=nil
if g and g.building then
a.report={peak=g.peak,slow=g.slow,auto=g.auto,taps=g.taps,code=a.seed}
end
if g and g.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(aJ)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(aJ and 3 or 1)if a.paints>=12 or(aJ and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(aJ)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if aJ or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(g)if g.pending or g.ticking then return end
if ctx and ctx.after and not g.tryTick then
g.pending=true
local Z,br,i=pcall(function()return ctx:after(g.hush and 1 or 25,function()if a.task==g and g.pending then g.pending=false;g.auto=g.auto+1;a.step()end
end)end)if Z and br~=false and not i then return end
g.pending=false
end
if ctx and ctx.set_tick then
local Z,br,i=pcall(ctx.set_tick,ctx,50)g.ticking=Z and br~=false and not i
end
end
function a.tidy()local E=a.mem()if not E or E<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or E else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b('öÁ pÄVHĞ•BAjpİÊFYSCÊqL ÑJV.')a.leaving=true
end
local function bK()if not a.leaving or a.task then return end
a.leaving=nil
local function cd(j)return j and(pcall(function()j:quit()end)or pcall(function()j.quit()end))end
local W=cd(ctx)or cd(ctx and ctx.system)end
function a.step(b5)local g=a.task
if not g then return end
g.started=a.now();g.left=b5 and 220 or 110
local Z,b7=coroutine.resume(g.co)local R=a.now()g.slow=I(g.slow,R-g.started)local aD=a.mem()if aD then g.peak=I(aD,g.peak or 0);a.tidy()end
if not Z or coroutine.status(g.co)=='dead'then
a.stop()if not Z then
a.failure=tostring(b7);a.resetHits()elseif not g.loading then
a.autosave(g.from~=a.screen)end
a.repaint(g.from~=a.screen)bK()return b7
end
a.schedule(g)if b5 and not g.hush or(not g.pending and not g.ticking)or(R-g.paint>=(g.hush and 1500 or 350))then
g.paint=R
a.repaint()end
return true
end
function a.run(X,b4)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local bV=a.screen
local p=X()if not b4 then a.autosave(bV~=a.screen)end
a.repaint(bV~=a.screen)bK()return p
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(X),phase=1,loading=b4,auto=0,taps=0,slow=0}return a.step()end
function a.busy(at)a.g=at;at:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local g=a.task
if a.failure then
a.header(b('úìÒL=O'))
a.wrap(tostring(a.failure),110)a.text(16,620,b('ıOÍIÑJ&RXAthõ'),448,20,true)return
end
local cq={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local cp={}if not g.building and not g.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b('úäYÓeõâ€¦')or b('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b('ş'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b('Ğ—'),d.health or 0,100)a.bar(346,b('Ğ‘'),d.energy or 0,100)
a.bar(388,b('÷'),d.satiety or 0,100)a.bar(430,b('À'),100-(d.stress or 0),100)a.btn(40,560,400,76,b('úäVS'))a.text(16,650,b('@Bõ~We~VT'),448,17,true)return
end
a.header('Life17  '..o.ver)
if g.hush then a.text(10,340,b('Ğ õâ€¦'),460,30,true);return end
a.text(10,200,g.building and b('÷ÕOCJ')or b('Ğ Á '),460,30,true)a.text(12,285,(a.ru and cq or cp)[g.phase]or'...',456,23,true)
for e=1,10 do
local f=35+41*(e-1)if e<=(g.phase or 1)then a.ink(f,350,36,18)else a.box(f,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cn={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local aH={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local az={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local cr={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
o.screens.confirm=function()local t=a.dlg
if not t then a.screen=a.playing()and'place'or'start';return end
a.header(t.title)local c=a.wrap(t.text,120,444,28)c=I(c+30,320)a.btn(8,c,464,76,t.yes or b('ş'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b('ú'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b('Ğ‘WÒCVê*â–¼ ÕFâ–² iY'),448,17,true)end
local ck={prison=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function bT(n)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local M=a.Way.force(n);if M then return M end end
if ck[n]or not a.inGame or not a.person then return nil end
if not a.person.alive then return o.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return n~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(n=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(n)end
end
local function cL()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=bT(a.screen)or a.screen
local n=a.screen
a.frameOn=(not cn[n]and a.playing())or nil
a.frameModal=aH[n]~=nil or n=='run'and a.Runs.locked()a.frameTabs=cr[n]~=nil
local X=o.screens[n]if X then
X()elseif o.mods.ui_shell and o.mods.ui_shell.drawFallback then
o.mods.ui_shell.drawFallback()else
a.header('Life17  '..o.ver)a.info(2,b('Ğ­JÛjpzh*')..tostring(n))
a.bottom(a.go('start'))end
if a.screen~=n then return false end
a.oy=0
if a.frameOn and not a.frameModal and o.mods.ui_shell then o.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=az[n]and n~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bd()for W=1,4 do if cL()then return end end
end
a.redraw=bd
function a.back()local i=a.nav[#a.nav]if i then a.screen=i[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function dh(ai,ap,aB)local n=a.screen
local cf=a.navFilter
a.navFilter=nil
if n==ai or n=='confirm'then return end
for e=#a.nav,1,-1 do
local i=a.nav[e]if i[1]==n then
for g=#a.nav,e,-1 do a.nav[g]=nil end
if not cf and a.filter==ap then a.filter,a.page=i[2],i[3]end
if az[n]then a.nav={}end
return
end
end
if az[n]then a.nav={}elseif not aH[ai]then a.nav[#a.nav+1]={ai,ap,aB}end
if not cf and a.filter==ap then a.filter=1 end
if a.page==aB then a.page=1 end
end
local function U(X)local ai,ap,aB=a.screen,a.filter,a.page
if ai=='confirm'and a.dlg then ai,ap,aB=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local p=X()dh(ai,ap,aB)return p
end
a.act=U
local function bY(e)local aj=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aH[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if az[a.screen]then return false end
a.back()return true
end
if aj==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aj==1);return true end
if not aH[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aj==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=D((a.page or 1)+aj,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local w=(a.filter-1+aj)%a.tabCount+1
if a.tabActions and a.tabActions[w]then a.tabActions[w]()else a.filter=w;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aK=a.World.Cities()local aL=a.World.S(a.sel)or(aj==1 and 0 or#aK+1)for W=1,#aK do
aL=(aL-1+aj)%#aK+1
local k=aK[aL]and a.World.cityHex and a.World.cityHex(aL)if k then a.sel,a.center,a.layerKey=k,k,nil;return true end
end
return true
end
return false
end
local be,bf
local function bj(i)local f,c=i.x or 0,i.y or 0
if i.phase=='down'then be,bf=f,c;return true end
if i.phase~='up'then return true end
a.err=nil
local L,x=f-(be or i.down_x or f),c-(bf or i.down_y or c)be,bf=nil,nil
if T(L)+T(x)>30 and a.screen=='map'and a.World then
local m,z=a.World.xy(a.center)if T(L)>=T(x)and T(L)<40 then L=L<0 and-80 or 80 end
a.center=1+D(D(m,2,a.cols-3)-_(L/80),2,a.cols-3)+a.cols*D(D(z,3,a.rows-4)-_(x/69),3,a.rows-4)a.layerKey=nil
return true
end
if T(L)+T(x)>90 and(a.pageMax or 1)>1 then
local t=(T(L)>T(x)and L or x)<0 and 1 or-1
a.page=D((a.page or 1)+t,1,a.pageMax)return true
end
for k=1,a.hitCount do
local r=a.hits[k]if f>=r[1]and c>=r[2]and f<r[1]+r[3]and c<r[2]+r[4]then
r[5](f,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bq=a.tiles[e]local bw,dn,di=bq&0x1FF,(bq>>9)&0x3FF,(bq>>19)&0xFFF
local a8,bF=T(f-bw),T(c-dn)if(a.screen=='world'and a8<=230/a.cols and bF<=226/a.rows)or(a.screen=='map'and a8<=40 and bF<=46-a8*23/40)then
a.sel=di
if a.screen=='world'or bw<36 or bw>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local b9,b1,bl={},nil,-1000
local function c0(i)local aU=i.phase or i.state
if aU==nil or aU=='down'or aU=='press'then b9[i.key or'']=true
elseif aU~='up'or b9[i.key or'']then return false end
local R=a.now()if R>0 and i.key==b1 and R-bl<250 and R>=bl then return false end
b1,bl=i.key,R
return true
end
function on_load(y)ctx=y or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(y)ctx=y or ctx;local g=a.task;if g and g.ticking then g.auto=g.auto+1;a.step()end end
function on_resume(y)ctx=y or ctx;if a.task then a.step()end end
function on_draw(y,at)ctx=y or ctx
if a.task or a.failure then a.busy(at);return end
a.g=at
local Z,i=pcall(bd)a.oy,a.frameOn=0,nil
a.mem()if not Z then
a.resetHits();at:clear(0)a.text(14,12,b('úìÑJY*')..tostring(a.screen),450,22)
a.wrap(tostring(i),80,440,24)a.btn(8,500,464,70,b('ø '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cm=setmetatable({},{__index=function()return function()end end})local cl={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function ds()local g=a.task
if not g then return end
local M=bT(a.screen);if M then a.screen=M end
if not cl[a.screen]then return end
local n,H=a.screen,a.g
g.hush,a.dry,a.g=true,true,cm
pcall(bd)a.g,a.dry,g.hush=H,nil,nil
a.oy,a.frameOn=0,nil
a.screen=n
end
local function bi(p)if a.swapTo then local dk=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dk);return p end
if p and a.World and a.playing()then
local g=a.task;if g then g.hush=true end
a.World.prepare()if g then g.hush=nil end
if a.inGame then ds()end
end
return p
end
a.ready=bi
function on_input(y,i)ctx=y or ctx
local aC=i.type=='key'if aC and not c0(i)then return true end
if a.failure then
if aC or i.phase=='up'then a.home()end
return true
end
if a.task then
if aC or(i.type=='pointer'and i.phase=='up')then
local g=a.task
local c=i.y or 0
if g.hush then a.step(true);return true end
if aC or(g.building and c>=706)or(not g.building and c>=545 and c<700)then
if g.building then a.home()else a.cancel=true;a.step(true)end
else
g.taps=g.taps+1;a.step(true)end
end
return true
end
if aC then
local c9=az[a.screen]and a.screen~='world'
if i.key=='back'and c9 then a.err=nil;return false end
return a.run(function()return bi(U(function()return bY(i.key)end))end,false)end
if i.type~='pointer'then return false end
if i.phase~='up'then return bj(i)end
return a.run(function()return bi(U(function()return bj(i)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=o;o.handlePointer=bj;o.handleKey=bY end
