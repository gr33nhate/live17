local o=L17
do
local a=o.V
local A,U,aE,I,_,D=o.math.fl,o.math.abs,o.math.min,o.math.max,o.math.round,o.math.clamp
local b=a.L
local l,an,O,s,v=a.World,a.Civic,a.Know,a.Hero,a.Store
local h={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=h
local function P()return l.S(a.hero)end
local function bZ()a.screen=P()and'place'or'map'end
function h.topBar(c9)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for k=0,2 do a.ink(15,46+k*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b(false,'Menu'))
local ch=a.weekday()a.bold(68,39,a.weekdays()[ch],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b(false,'Calendar'))if c9 and a.sel~=a.hero and l.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b(false,'Set off'),138,19,true)
elseif a.Week then
local by=a.Jobs and a.Jobs.current
local m,x=b(false,'Shift'),b(false,'ahead')if a.Trip and a.Trip.away()then m,x=b(false,'Away'),b(false,'week plan')elseif a.Runs and a.Runs.away()then m,x=b(false,'On a run'),b(false,'the way home')
elseif not by then m,x=b(false,'No job'),b(false,'week plan')elseif ch>5 then m,x=b(false,'Day off'),b(false,'week plan')elseif by.lastShiftDay==a.elapsed then x=b(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,x,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b(false,'Week plan'))end
h.skips(77)end
function h.live(w)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then h.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(w)
end
function h.resume()local M=h.from
h.from=nil
if M and o.screens[M[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=M[1],M[2],M[3],true
else a.screen=P()and'place'or'map'end
end
local cq={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(am,f,c,aP)local t=cq[am]if not t then return end
f,c=_(f)-t[1],_(c+a.oy)-t[2]if aP and t.x==f and t.y==c then for e=1,#t.p do a.g:polyline(t.p[e])end;return end
if aP then t.x,t.y,t.p=f,c,{}end
for ah in t[3]:gmatch('%S+')do
local j={ah:byte(1,-1)}
for e=1,#j do j[e]=j[e]-(j[e]>92 and 41 or 40)+(e%2==1 and f or c)end
if aP then t.p[#t.p+1]=j end
if#j==4 and not aP then a.g:line(j[1],j[2],j[3],j[4])else a.g:polyline(j)end
end
end
function h.dock()local bt=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local bu={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for k=1,5 do
local f=(k-1)*96
local bC=(a.screen==bu[k])or(k==1 and a.screen=='world')a.hit(f,706,96,94,function()a.open(bu[k],1);a.layerKey=nil end,bt[k])
if bC then a.ink(f+8,706,80,6)end
a.pic(k==3 and a.person and a.person.sex==2 and'lady'or bu[k],f+48,743,a.g.polyline~=nil)if bC then a.bold(f,774,bt[k],96,16,true)else a.text(f,774,bt[k],96,16,true)end
end
end
function h.skips(q)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,q-35)for k,w in ipairs({1,7})do
local f=352+(k-1)*64
a.ink(f,35,2,q-35)a.hit(f,35,64,q-35,function()h.live(w)end,k==1 and b(false,'Day')or b(false,'Week'))local E=A((35+q)/2)-9
for e=1,k do
local K,j=f+33-k*7+(e-1)*13,{}for p=0,10 do local ah=1+aE(p,10-p)*2;local bk,i=K,K+ah;if p%2==1 then bk,i=i,bk end;j[#j+1]=bk;j[#j+1]=E-6+p;j[#j+1]=i;j[#j+1]=E-6+p end
a.g:polyline(j)end
a.bold(f+2,E+8,k==1 and b(false,'Day')or b(false,'Week'),61,15,true)end
return true
end
local function bQ()local C=v and v.loadIndex()a.header('LIFE 17   /   '..o.ver)a.icon(240,160,2)a.bold(8,258,b(false,'Life Simulator'),464,29,true)
local aQ=C and C.slots[C.lastSlot or 0]local c=308
if aQ then
a.btn(8,c,464,76,b(false,'Continue: ')..aQ.heroName..' · '..aQ.dateStr,function()v.loadSlot(aQ.sid)end)c=c+86
end
a.btn(8,c,464,70,b(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,o.cfg.defaultStartYear or 1932,''a.candidate=nil;s.reroll()local a5=a.Story
a.originPick=a5 and(1+A(a.now()/7)%#a5.ORIGINS)or 1
a.screen=a5 and'origin'or'creator'
end)a.btn(8,c+148,228,62,b(false,'Saves'),a.go('slots'))a.btn(244,c+148,228,62,b(false,'Worlds and lives'),function()a.open('roster',2)end)if C and C.hasLegacy11 then
a.btn(8,c+218,464,56,b(false,'Import 1.1 save (#')..tostring(C.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,b(false,'Exit'),a.quit)a.btn(165,722,150,64,b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function cF()a.header(b(false,'A world from 1.1'))
a.wrap(b(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,b(false,'Live in this world'),function()v.importLegacy11(true,1)end)
a.btn(8,328,464,72,b(false,'Open as an atlas'),function()v.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cT()local C=v.loadIndex()a.header(b(false,'Saves'))local a7=a.playing()for R=0,5 do
local c=70+R*100
local n=C.slots[R]a.card(8,c,464,94)a.bold(18,c+8,R==0 and b(false,'Auto')or(b(false,'Slot ')..R),130,18)if n then
a.bold(150,c+8,n.heroName..' · '..a.dollars(n.money),310,18)a.text(18,c+32,n.dateStr..' · '..n.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if n then
a.btn(14,c+54,148,36,b(false,'Open'),function()if R~=0 and C.slots[0]then
a.confirm(b(false,'Open slot ')..R..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()v.loadSlot(R)end,b(false,'Open'))
else v.loadSlot(R)end
end)end
if a7 and R>0 then
a.btn(n and 166 or 14,c+54,148,36,b(false,'Save'),function()local function aY()if v.saveSlot(R,true)then a.err=b(false,'Saved to slot ')..R..'.'end end
if n then a.confirm(b(false,'Overwrite slot ')..R..'?',n.heroName..', '..n.dateStr..b(false,'. This save will be lost.'),aY,b(false,'Overwrite'))else aY()end
end)end
if n and(R>0 or not a7)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),n.heroName..', '..n.dateStr..b(false,'. It cannot be restored.'),function()v.deleteSlot(R)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(a7 and'menu'or'start'))end
local function cQ()local C=v.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local u={}if a.filter==1 then for au=1,C.nextHid do u[#u+1]=C.heroes[au]end
elseif a.filter==2 then for dw=1,C.nextWid do u[#u+1]=C.worlds[dw]end
else for k=#C.bios,1,-1 do u[#u+1]=C.bios[k]end end
local m,x=a.pager(640,#u,5)if#u==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for e=m,x do
local i=u[e]local c=212+(e-m)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,i.name..', '..i.age,250,20)a.text(18,c+42,table.concat(i.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=v.loadHeroTemplate(i.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),i.name..b(false,' will leave the library. Lives already started are kept.'),function()v.deleteHeroTemplate(i.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,i.label..'  ·  '..i.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..i.nations..' · '..b(false,'size ')..i.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(i.seed);a.pending=i.sizeId;a.mode=i.profile
a.nn=i.nations;a.nd=i.density;a.pendingChance=i.chance;a.start=i.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,i.name..' ('..i.years..')',440,20)a.text(18,c+42,i.epitaph,440,18)a.hit(8,c,464,76,function()h.bio=i.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cx()local dp=h.bio and v.readCompletedBio(h.bio)a.header(b(false,'A finished life'))a.wrap(dp or b(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local bA={2,3,5,7,9}local cl={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function de(f,c,ah,q,ag,Y,dn)a.box(f,c,ah,q);a.box(f+3,c+3,ah-6,q-6)local cv,cw=f+ah/2,c+q/2
local b8,dc=(ah/2-14)*(0.46+ag*0.135),(q/2-12)*(0.46+ag*0.135)local a1={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function aX(m,e)local w=A(m)%20
local p=(a1[w+1]+(a1[(w+1)%20+1]-a1[w+1])*(m-A(m)))/100*e
local j=m*math.pi/10
return cv+b8*p*math.cos(j),cw+dc*p*math.sin(j)end
for i=1,3 do
local Q={}for m=0,20 do local L,y=aX(m,1+(i-1)*4/b8);Q[#Q+1],Q[#Q+2]=_(L),_(y+a.oy)end
if i==1 then a.g:polyline(Q)else for m=i,19,2 do a.line(Q[m*2-1],Q[m*2]-a.oy,Q[m*2+1],Q[m*2+2]-a.oy)end end
end
if Y>1 then
for w=0,Y-1 do
local m=20*w/Y+1
for e=1,9,2 do
local L,y=aX(m+(e%4-1)*0.22,e/10);local K,p=aX(m+(e%4-1)*0.1,(e+1.1)/10)
a.line(L,y,K,p)end
end
end
for w=0,Y-1 do
local m,da=20*w/Y+1,20/Y
for j=1,dn do
local L,y=aX(m+da*(0.14+0.72*((j*0.618+w*0.21)%1)),0.3+0.56*((j*0.414+0.1+w*0.17)%1))if j==1 then a.ink(L-3,y-3,7,7);a.cut(L-1,y-1,3,3)else a.ink(L-1,y-1,3,3)end
end
end
end
local function di(f,c)for e=0,15 do
local m,p=e*math.pi/8,e%2==0 and 21 or 17
a.line(f+12*math.cos(m),c+12*math.sin(m),f+p*math.cos(m),c+p*math.sin(m))end
local Q={}for e=0,16 do local m=e*math.pi/8;Q[#Q+1],Q[#Q+2]=_(f+9*math.cos(m)),_(c+a.oy+9*math.sin(m))end
a.g:polyline(Q)for e=-2,6,2 do local K=math.sqrt(81-e*e);a.line(f+e*0.4,c+e,f+K,c+e)end
end
local function cM()a.draft=a.draft or''a.mode=a.mode or 1
local af,aN=o.cfg.minStartYear,o.cfg.maxStartYear
a.start=D(a.start or 1932,af,aN)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local ag,Y,bb=a.pending or 1,a.nn or 2,a.nd or 5
local bR=bb+A(bb*0.7)+1
local dx=({{30,20},{40,30},{50,40},{60,50}})[ag]de(8,68,184,124,ag,Y,bR)local bS;for W,i in ipairs(cl)do if a.start<i[1]then bS=b(i[2][1],i[2][2]);break end end
a.wrapAt(bS,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..Y*bR..b(false,' towns and villages'),264,17)a.text(204,172,ag>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function T(c,am,ds)a.text(14,c,am,150,19);a.bold(168,c-1,ds,200,20)end
T(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-af+1,aN-af+1,af,aN,function(e)a.start=af+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=I(af,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=aE(aN,a.start+1)end)T(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[ag])a.scale(26,330,428,ag,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(e)a.pending=e end)
T(390,b(false,'Countries'),tostring(Y))a.scale(26,420,182,Y,6,'1','6',function(e)a.nn=e end)local bc=3;for e,y in ipairs(bA)do if y==bb then bc=e end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[bc],124,20)
a.scale(272,420,182,bc,5,b(false,'few'),b(false,'crowded'),function(e)a.nd=bA[e]end)a.text(14,482,b(false,'Climate'),150,19)for e,E in ipairs({2,3,4,1})do
local f=8+(e-1)*117
a.card(f,508,113,90,function()a.mode=E end)if E==2 then a.pic('pine',f+56,538)elseif E==3 then a.pic('hut',f+56,538)elseif E==4 then di(f+56,538)else a.pic('peak',f+56,538)end
a.text(f+4,570,l.profiles()[E],105,17,true)if a.mode==E then a.box(f+3,511,107,84);a.box(f+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then s.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else h.startLife()end
end)end
local function cz()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local n=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+A((e-1)/3)*88,150,80,n,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..n end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
local function cA()local d=a.candidate or s.reroll()local ac=s.freePoints(d)
a.header(b(false,'Hero'))a.card(8,66,464,114)s.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(d.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()h.edit=d.name;h.lat=not a.ru;h.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),s.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then s.rollName(d)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()d.age=D(d.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()d.age=D(d.age+1,18,65)end)local df=s.statNames()local bx=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for k=1,6 do
local c=246+(k-1)*66
a.bold(14,c+6,df[k],172,20)a.bold(186,c+5,tostring(d.stats[k]),34,22)
a.text(14,c+32,bx[k],208,16)a.btn(224,c,60,56,'-',function()d.stats[k]=I(1,d.stats[k]-1)end)for e=1,9 do local f=278+e*13;if e<=d.stats[k]then a.ink(f,c+18,9,20)else a.box(f,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ac<=0 then a.err=b(false,'No free points: lower something first.')
elseif d.stats[k]<9 then d.stats[k]=d.stats[k]+1 end
end)end
a.bold(12,650,b(false,'Free points: ')..ac,456,21,true)a.text(12,680,b(false,'from 1 to 9, 33 points for six abilities'),456,16,true)
a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()if ac>0 and not d.warned then d.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local au=v.saveHeroTemplate(d,a.Face.of(d))if au then a.Guide.hid=au;a.candidate=nil;a.screen='pick'end
end)end
function h.createLife()local d=a.candidate or s.reroll()local S=A(a.now())o.resetState()a.seed=tonumber(a.draft)or(1+(S*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+S)%99991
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
a.confirm(b(false,'Start a new life?'),n.heroName..', '..n.dateStr..b(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),bG,b(false,'Start the new one'))
else bG()end
end
local function cI()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,h.edit..'_',444,24,true)local af=h.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local dr=h.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local bE=h.cap and dr or af
local bs=h.lat and 1 or 2
local function a6(ar)local W,bm=h.edit:gsub('[^\128-\191]','')if bm<24 then h.edit=h.edit..ar;h.cap=(ar==' 'or ar=='-')end
end
for g=1,#bE/bs do
local ar=bE:sub(1+(g-1)*bs,g*bs)a.btn(6+((g-1)%7)*67,156+A((g-1)/7)*68,66,66,ar,function()a6(ar)end)
end
a.btn(8,510,102,60,h.lat and'АБВ'or'ABC',function()h.lat=not h.lat end)a.btn(114,510,96,60,h.cap and'abc'or'ABC',function()h.cap=not h.cap end)a.btn(214,510,168,60,b(false,'Space'),function()a6(' ')end)a.btn(386,510,86,60,'-',function()a6('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()h.edit='';h.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()h.edit=h.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local n=h.edit:match('^%s*(.-)%s*$')if n~=''and a.candidate then a.candidate.name=n;a.candidate.custom=true end
a.screen='creator'end)end
local function bP()local aA=(a.screen=='world')l.prepare()l.showmap(aA)h.topBar(true)local a3=a.ink
local dd={
{function(f,c)a.pic('flag',f,c)end,a.go('spots'),b(false,'My places')},{function(f,c)a.pic('layers',f,c)end,a.go('layers'),b(false,'Map layers')},{function(f,c)a3(f-10,c-1,21,3);a3(f-1,c-10,3,21)end,function()if aA then a.screen='map';return end
local r=l.S(a.sel)if r and not l.Cities()[r].ghost and a.Town then a.Town.show(r);a.Town.back='map'else a.err=b(false,'Only towns can be seen closer: tap one of them first.')end
end,b(false,'Closer')},
{function(f,c)a3(f-10,c-1,21,3)end,a.go('world'),b(false,'Farther')},{function(f,c)a.pic('aim',f,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b(false,'To me')}}for e,x in ipairs(dd)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,x[2],x[3])
x[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if l.drawMiniIcon then l.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local j=l.city(a.sel)local r=l.S(a.sel)a.bold(78,588,j and l.title(j)or l.name(a.sel),222,22)local F=j and r and O.publicSummary(r)or nil
a.text(78,620,F and(F.popStr..' · '..F.econTag)or l.temp(a.sel),222,17)local aG=l.routeSteps(a.sel)local a9=(F and F.badge and F.badge~='')and(' · '..(F.badge:match('^[^·]+ ·[^·]+')or F.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b(false,'You are here')..a9)
or(aG and aG>0)and(b(false,'on foot ')..math.ceil((l.routeCost(a.sel)or 5)/5)..b(false,' h')..a9)or(b(false,'no way on foot')..a9),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,P()and b(false,'Enter')or b(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,j and b(false,'About')or b(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,b(false,'Route'),a.go('trip'))end
h.dock()end
local function ca(r,c,q)local G=O.cityScale(l.Cities()[r])for k,p in ipairs(G)do
a.bold(14,c+5,p[2],170,19)for e=1,10 do
local f=188+(e-1)*20
if e<=p[3]then a.ink(f,c+8,16,14)else a.box(f,c+8,16,14)end
end
a.bold(394,c+4,tostring(p[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,p[4],424,17)a.line(14,c+q-1,466,c+q-1)a.hit(0,c,480,q,function()h.scaleCid,h.scaleIdx=r,k;a.screen='city_item'end,p[2])
c=c+q
end
return c
end
local function cy()local r=h.scaleCid or P()or 1
local j=l.Cities()[r]local G=O.cityScale(j)local p=G[D(h.scaleIdx or 1,1,I(1,#G))]if not p then bZ();return end
a.header(p[2],l.title(j))for e=1,10 do
local f=16+(e-1)*37
if e<=p[3]then a.ink(f,84,31,30)else a.box(f,84,31,30)end
end
a.bold(390,84,p[3]..'/10',80,26,true)local c=a.wrap(p[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(p[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(p[6],c+28,444,27)+14
local aR=P()and j.cells[1]and l.city(a.hero)if aR and P()~=r and aR.d then
local E=O.cityScale(aR)[h.scaleIdx]if E then
a.text(16,c,b(false,'For comparison, ')..l.title(aR)..': '..E[3]..'/10',448,19)
c=c+36
end
end
if P()==r then
for W,m in ipairs(p[7]or{})do
if o.screens[m[2]]then
a.btn(8,c,464,62,m[1],function()a.open(m[2],m[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(G[(h.scaleIdx-2)%#G+1][2]),function()h.scaleIdx=(h.scaleIdx-2)%#G+1 end)
a.btn(244,620,228,58,G[h.scaleIdx%#G+1][2]..' ›',function()h.scaleIdx=h.scaleIdx%#G+1 end)a.bottom(function()if P()==r then a.open('place',2)else a.screen='inspect'end end)end
local function cG()local k=a.sel;local j=l.city(k);local r=l.S(k)
a.header(j and l.title(j)or l.name(k),l.title(l.country(k))..' · '..l.temp(k))if j and r then
local F=O.publicSummary(r)if j.ghost then
a.wrap(table.concat(F.lines,' '),84,444,27)elseif F.lvl>=1 then
ca(r,68,59)a.text(16,546,(F.lvl>=2 and''or b(false,'From papers and rumours. '))..F.popStr..' · '..((j.now or 0)>0 and l.product(j,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(F.lines[2]..' '..F.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local aH=l.W(k)local c=a.wrap((aH==0 and b(false,'Open sea')or aH and b(false,'A lake')or(l.terrain(k)..', '..l.cover(k)))..'. '..l.climate(k)..'.',84,444,28)+14
local aA=a.Great and a.Great.note(k);if aA then c=a.wrap(aA,c,444,27)+10 end
if aH and l.routeSteps(k)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif aH==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif aH then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(k)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cV()local d=a.person;local r=P();local j=l.city(a.hero)if not r or not j or j.ghost then bZ();return end
local ac=a.Week.minutesLeft()a.header(b(false,'Going out'),l.title(j)..b(false,' · free ')..A(ac/60)..b(false,' h ')..ac%60 ..b(false,' min'))
a.wrap(h.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function V(c5,ba,bh,X)return function()
if bh>0 and d.energy<bh+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if d.cash<ba then a.err=b(false,'You need ')..a.dollars(ba)..'.';return end
if not a.Week.spend(c5)then return end
o.tx(function()d.cash=d.cash-ba;d.energy=I(0,d.energy-bh);X()end)
end
end
local function ak(cZ,c7,dg)d.satiety=D(d.satiety+cZ,0,100);d.mood=D((d.mood or 60)+c7,0,100);d.stress=D((d.stress or 0)+dg,0,100)end
local G={}local function T(dl,dh,X)G[#G+1]={dl,dh,X}end
T(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),V(60,0,4,function()
ak(0,3,0)local aW=a.Items and a.Items.weeklyRoomRent(j)or 8
O.record(r,'rent','$'..aW..b(false,'/wk'),b(false,'street sign'),true)local dt=_((an.meanWeeklyWage(j)or 20)*(an.econState(j).mult or 1))local b0=(j.now>0 and(l.product(j,1)..', ')or'')..b(false,'about $')..dt..b(false,' a week')
O.record(r,'jobs',b0,b(false,'notice board'),true)h.walkMsg=b(false,'Rooms rent for $')..aW..b(false,' a week. The notice board: ')..b0..b(false,'. Noted in your journal.')
end))T(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),V(30,0,2,function()local aV=a.Social and a.Social.townPeople(r)or{}local J=aV[(A((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%I(1,#aV)+1]
local am=J and J.name or an.mayor({originId=r*7+a.day%5})if J then a.Social.bond(J,5)else O.addContact(am,b(false,'resident'),r,0)end
local as=a.Events and a.Events.here(r)[1]local bN=j.services and j.services[3]and j.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
O.record(r,'clinic',bN,am,false)local b6=a.Events and a.Events.news
h.walkMsg=am..': «'..(as and(a.Events.title(as)..b(false,' for about ')..as.left..b(false,' weeks. '))or b6 and(b(false,'Heard? ')..b6..'. ')or'')..b(false,'Our mayor is ')..an.mayor(j)..b(false,'; ')..bN..'».'
end))T(b(false,'Canteen'),b(false,'45 min, $2 · food +42'),V(45,2,0,function()ak(42,5,0);h.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))T(b(false,'Park or riverside'),b(false,'1 h · stress -10'),V(60,0,0,function()ak(-2,6,-10);h.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
T(b(false,'Bar'),b(false,'1 h 30 min, $4 · stress -18, people'),V(90,4,0,function()ak(12,10,-18)local J=a.Social and a.Social.townPeople(r)[4]if J then a.Social.bond(J,4)end
h.walkMsg=J and(b(false,'You got talking at the bar: ')..J.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if j.class>=2 then
T(b(false,'Restaurant'),b(false,'1 h 30 min, $9 · food +65, fame'),V(90,9,0,function()ak(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(r,2);d.dineDay=a.elapsed end
h.walkMsg=b(false,'White tablecloth, quiet music. People noticed you.')end))end
if not(a.Jobs and a.Jobs.current)then
T(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()
if d.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
V(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;ak(-12,-2,3);s.gainCraft(d,4,1)h.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')
end)()end)elseif j.services and j.services[1]and j.services[1].open>0 then
T(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),V(120,0,4,function()ak(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;s.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
h.walkMsg=b(false,'Silence, a lamp, a thick book.')end))end
if a.Scene then T(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for e,p in ipairs(G)do
local c=184+(e-1)*63
a.card(8,c,464,58,p[3])a.bold(18,c+6,p[1],440,20)a.text(18,c+32,p[2],440,17)end
a.bottom(a.go('place'))end
local function cu(d)a.bold(16,88,l.name(a.hero),448,24)local bB=a.Week
a.text(16,122,b(false,'Outside town · ')..l.temp(a.hero),448,18)
local j=l.city(a.hero)if j and j.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(o.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not bB.spend(120)then return end
d.napDay=a.elapsed;d.energy=D(d.energy+(o.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()bB.advanceTurn(1)end)a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..d.rations,function()h.eatRation()end)end
local p,ci=s.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b(false,'Risk of illness tonight: ')..A(p/10)..','..p%10 ..'%'..(#ci>0 and(' ('..table.concat(ci,', ')..')')or'')..'.',500,444,25)
end
function h.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b(false,'No rations left.');return end
if d.satiety>=95 then a.err=b(false,'You are full.');return end
o.tx(function()d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end)
end
function h.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b(false,'No medicine left.');return end
if(d.illness or 0)==0 then a.err=b(false,'You are healthy. Keep it for later.');return end
o.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;s.heal(d,8)end)
a.err=d.illness==0 and b(false,'You are healthy.')or b(false,'You feel better.')end
local function cP()h.topBar(false)local d=a.person
local r=P()local j=l.city(a.hero)if not j or j.ghost then cu(d);h.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
O.onArrive(r)local F=O.publicSummary(r)local as=a.Events and a.Events.here(r)[1]a.bold(16,84,l.title(j),448,24)a.text(16,118,F.popStr..' · '..F.econTag..' · '..l.temp(a.hero)..(as and(' · '..a.Events.title(as))or''),448,18)
a.tabs({b(false,'Places'),b(false,'The town'),b(false,'People'),b(false,'Plan')},{[4]=function()a.Town.show(r)end})if a.filter==1 then
local g,ab,ay=a.Jobs and a.Jobs.current,a.Items,a.Biz
local aW=ab and ab.weeklyRoomRent(j)or 8
local c1=d.housing=='hotel'and b(false,'a hotel')or d.housing=='relatives'and b(false,'you live with relatives')or d.housing=='own'and b(false,'your own house')
or ab and ab.lease and('$'..ab.lease.weekly..b(false,' a week'))or(b(false,'no roof! from $')..I(3,_(aW*0.65)))local ao=a.EduLaw
local c_={{b(false,'Every day'),{b(false,'Going out'),b(false,'food, rest, people'),'go_walk'},
{b(false,'Shops'),b(false,'food, clothes, presents'),'shop'},{b(false,'Housing'),c1,'housing'},{b(false,'Clinic'),(d.illness or 0)>0 and b(false,'you are ill: go')or b(false,'from $6'),'clinic'}},
{b(false,'Work and money'),a.Trip and a.Trip.cur and{b(false,'Business trip'),b(false,'done ')..a.Trip.cur.p..b(false,' of ')..a.Trip.cur.n,'mission'}or{b(false,'Work'),g and('$'..g.weeklyPay..b(false,' a week'))or b(false,'vacancies'),'jobs'},
{b(false,'Odd jobs'),b(false,'for a few hours'),'gigs'},{b(false,'Business'),ay and#ay.firms>0 and(b(false,'cash ')..a.dollars(ay.firms[1].cash))or b(false,'from a stall to a plant'),'business',ay and#ay.firms>0 and 1 or 2},
{b(false,'Bank'),ao and#ao.loans>0 and b(false,'you have a loan')or b(false,'borrow or pay back'),'bank'}},{b(false,'The town'),{b(false,'Study'),ao and ao.course and b(false,'course in progress')or b(false,'courses, diplomas'),'edu_law'},
{b(false,'Court and law'),ao and ao.legalCase and b(false,'a case against you!')or b(false,'what is allowed here'),'law'},{b(false,'Town Hall'),a.Politics and a.Politics.mayorCid==r and b(false,'your office')or b(false,'mayor, elections'),'politics'},
{b(false,'Station'),b(false,'tickets, lifts, cars'),'transit',1},{b(false,'Newspaper'),a.Press.fresh()and b(false,'new issue, $1')or b(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
{b(false,'Club'),b(false,'bets, loans, risk'),'underworld',1}},}local c=204
for W,H in ipairs(c_)do
a.bold(12,c,H[1],300,16);a.line(12+(H[1]and#H[1]>0 and 150 or 0),c+11,470,c+11);c=c+22
local e=0
for K=2,#H do
local a_=H[K];local aa=a_[3]
if type(aa)=='function'or o.screens[aa]then
local f=8+e%2*234;local y=c+A(e/2)*60
e=e+1
a.card(f,y,230,56,type(aa)=='function'and aa or function()a.open(aa,a_[4]or 1)end)a.bold(f+12,y+5,a_[1],208,20)a.text(f+12,y+31,a_[2],210,16)
end
end
c=c+A((e+1)/2)*60+4
end
elseif a.filter==2 then
ca(r,207,61)else
local aV=a.Social and a.Social.townPeople(r)or{}for k,J in ipairs(aV)do
local c=208+(k-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(J)end)a.Face.who(13,c+4,0.62,J)
a.bold(84,c+8,J.name,238,20)a.text(84,c+34,J.role..' · '..a.lower(J.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,A(86*D(J.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(J.trust),290,16)a.bold(446,c+22,'›',22,28)end
a.btn(8,624,464,62,b(false,'Mayor: ')..an.mayor(j),function()O.record(r,'mayor',an.mayor(j),b(false,'town hall'),true)if o.screens.politics then a.screen='politics'end
end)end
h.dock()end
local function cE()h.topBar(false)
local d=a.person
s.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..s.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and s.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local g=a.Jobs and a.Jobs.current
local bn=a.Politics and a.Politics.mayorCid>0
local c8=bn and l.Cities()[a.Politics.mayorCid]local c0=d.housing=='hotel'and b(false,'a hotel, paid for')or d.housing=='relatives'and b(false,'with relatives, free')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or d.housing=='own'and b(false,'own house')or d.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,bn and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,bn and(b(false,'Mayor, ')..l.title(c8)..', $'..a.Politics.mayorSalary())or g and((g.posTitle or d.jobTitle or'')..', $'..g.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if P()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,c0,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),d.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b(false,'Energy  ›'),d.energy,100)a.bar(420,b(false,'Food  ›'),d.satiety,100)a.bar(454,b(false,'Stress  ›'),d.stress or 0,100)
a.bar(488,b(false,'Mood'),d.mood or 60,100)local t=a.Week and a.Week.diagnose(d)if t and t.btn then
a.wrap(t.body,524,444,22,4)a.btn(8,622,464,62,t.btn,t.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local al={}for z=1,s.craftCount()do local y=s.craftLevel(d,z);if y>0 then al[#al+1]={z,y}end end
table.sort(al,function(f,c)if f[2]==c[2]then return f[1]<c[1]end;return f[2]>c[2]end)
local cW=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..cW[d.edu or 1]..b(false,' · worked ')..(d.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#al==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local m,x=a.pager(398,#al,3)for e=m,x do
local z,y=al[e][1],al[e][2]a.bold(16,c,s.craftName(z),250,19)a.text(270,c,s.craftRankTitle(y),110,17)a.bold(384,c,'+'..s.craftWageBonusPct(d,z)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,A(444*D(y,0,100)/100),8)c=c+50
end
local aF=s.statNames()
a.line(14,456,466,456)for k=1,6 do
local a0=462+(k-1)*32
a.text(16,a0,aF[k],176,19)for e=1,10 do local f=198+(e-1)*20;if e<=d.stats[k]then a.ink(f,a0+4,16,14)else a.box(f,a0+4,16,14)end end
a.bold(404,a0,tostring(d.stats[k]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aF=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aF[d.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..s.maxWeight(d)..b(false,' kg'),s.curWeight(d),I(1,s.maxWeight(d)))a.bar(270,b(false,'Volume of ')..s.maxVolume(d)..b(false,' l'),s.curVolume(d),I(1,s.maxVolume(d)))local u={}if(d.rations or 0)>0 then u[#u+1]={b(false,'Ration × ')..d.rations,b(false,'food +40'),b(false,'Eat'),h.eatRation}end
if(d.meds or 0)>0 then u[#u+1]={b(false,'Medicine × ')..d.meds,b(false,'removes one degree of illness'),b(false,'Take'),h.takeMeds}end
if d.tent then u[#u+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local aO={}for N,K in pairs(a.Items and a.Items.bag or{})do if K>0 and a.Items.def(N)then aO[#aO+1]=N end end
a.Items.tidy()table.sort(aO,function(m,x)local f,c=a.Items.worn(m),a.Items.worn(x);if f~=c then return f end;return m<x end)for W,N in ipairs(aO)do
local cj=a.Items.worn(N)
local t,K=a.Items.def(N),a.Items.bag[N]local H,ac=a.Goods and a.Goods.G[N],a.Goods and a.Goods.w[N]u[#u+1]={(cj and b(false,'Worn: ')or'')..b(t[2],t[3])..(K>1 and(' × '..K)or'')..(H and H.k~='now'and ac and b(false,' · weeks: ')..ac or''),a.Items.note(N),H and H.k=='now'and b(false,'Use')or a.Items.SLOT[N]and(cj and b(false,'Take off')or b(false,'Put on'))or nil,function()if a.Items.SLOT[N]then a.Items.dress(N)else a.Goods.use(N)end end}
end
local m,x=a.pager(644,#u,5)if#u==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for e=m,x do
local i=u[e];local c=306+(e-m)*66
a.card(8,c,464,60)a.bold(18,c+7,i[1],i[3]and 310 or 440,19)
a.text(18,c+33,i[2],i[3]and 310 or 440,16)if i[3]then a.btn(338,c+6,128,48,i[3],i[4])end
end
else
local a4=a.Past
local c=a.wrap(s.bioLines(d)[1]..'. '..s.bioLines(d)[3]..'.',208,444,22,2)+4
local cf=a4.vetText(d)if cf then a.bold(16,c,cf,448,18);c=c+26 end
for W,cd in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cd[1],448,18);c=a.wrap(cd[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for k=#a4.life,1,-1 do
local i=a4.life[k]if c>500 then break end
a.bold(16,c,tostring(i[2]),56,18)c=a.wrapAt(i[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
h.dock()end
local function cB()h.topBar(false)local d=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local aq={}o.emit('deal_cards',aq)local m,x=a.pager(644,#aq,7)for e=m,x do
local c=124+(e-m)*73
a.card(8,c,464,67,aq[e][2])local W,bm=aq[e][1]:gsub('[^\128-\191]','')if bm>40 then a.wrap(aq[e][1],c+10,416,22,2)else a.text(20,c+21,aq[e][1],416,20)end
a.bold(446,c+18,'›',22,28)end
h.dock()end
local a2={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function cX(e)if a2[e]then return b(a2[e][1],a2[e][2])end
local N=tonumber(tostring(e):match('^item_(%d+)$'))local t=N and a.Items and a.Items.def(N)return t and b(t[2],t[3])or tostring(e)end
local function c4(w)local bI,bp=a.logbook or{},v.pageSize
local bo=(a.logPages or 0)*bp
local H=bo+#bI-w+1
if H>bo then return bI[H-bo]end
local aT=A((H-1)/bp)+1
if h.arch.n~=aT or h.arch.g~=a.gid then h.arch={n=aT,g=a.gid,e=v.readArchivePage('lg',aT)}end
return h.arch.e[H-(aT-1)*bp]or'—'end
local function cH()
h.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local cc=(a.logPages or 0)*v.pageSize+#(a.logbook or{})
local m,x=a.pager(646,cc,4)if cc==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for e=m,x do
local c=210+(e-m)*108
local i=c4(e)local dv,bx=i:match('^(.-) · (.*)$')a.text(16,c,dv or'',440,16)
a.wrap(bx or i,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local r=l.S(a.sel)or P()local bJ=r and O.ensureCity(r)or{}a.bold(16,210,r and l.title(l.Cities()[r])or l.shortPlace(a.sel),448,21)local ae={}for e in pairs(bJ)do ae[#ae+1]=tostring(e)end
table.sort(ae)local m,x=a.pager(646,#ae,5)for e=m,x do
local M=bJ[ae[e]]local c=242+(e-m)*80
local bD=(a.elapsed or 0)-(M.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cX(ae[e])..': '..M.val,440,19)a.text(18,c+42,M.src..' · '..(bD<=0 and b(false,'today')or bD..b(false,' d ago'))..(O.isStale(M,ae[e]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#ae==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local av=a.Press.issues
if#av==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for k=#av,1,-1 do
local c=210+(#av-k)*72
a.card(8,c,464,66,function()a.Press.view=av[k].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(av[k].n),440,19)a.text(18,c+37,a.Press.headline(av[k]),440,17)end
else
local u={}for W,z in ipairs(O.contacts)do u[#u+1]=z end
table.sort(u,function(f,c)if f.trust==c.trust then return f.id<c.id end;return f.trust>c.trust end)
local m,x=a.pager(646,#u,5)if#u==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for e=m,x do
local z=u[e];local c=210+(e-m)*86
local j=l.Cities()[z.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,z)a.bold(84,c+8,z.name,240,20)a.text(84,c+34,z.role..' · '..(j and l.title(j)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(z.trust)or'')..' · '..z.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,A(126*D(z.trust,0,100)/100),8)
end
end
h.dock()end
function h.walkTo(aa)local Z,E=a.Way.start('foot',aa);if not Z and E then a.err=E end;return Z end
local function cU()local d=a.person
a.header(l.shortPlace(a.hero)..' → '..l.shortPlace(a.sel))local aG,bL=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aG then
local b_=math.ceil(bL/5)local bg=s.stepEnergy(d,bL)local bU=I(0,d.energy-o.cfg.energyStop)local aS=I(A(I(0,(a.hour or 8)+b_-22)/14+0.99),bg>bU and 1+A((bg-bU)/60)or 0)
a.bold(16,c,b(false,'On foot ')..b_..b(false,' h')..(aS>0 and(b(false,' · nights: ')..aS)or''),448,24)a.text(16,c+36,b(false,'Energy needed: ')..bg..b(false,' of ')..d.energy..b(false,' · rations: ')..(d.rations or 0),448,18)
c=c+70
if aS>0 then
c=a.wrap(d.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(d.rations or 0)<aS then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local ab=a.Items
if ab and ab.lease and l.S(a.sel)~=ab.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=I(c+8,330)if aG then
a.btn(8,c,464,72,b(false,'Walk'),function()local aa=a.sel
local bW=function()h.walkTo(aa)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aa,bW)else bW()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if o.screens.transit then
if P()and l.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(P()and l.S(a.sel)and 244 or 8,c,P()and l.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cK()a.header(b(false,'What the map shows'))local aF=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'●  'or'○  ')..aF[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;v.saveIndex()end)
a.bottom(a.go('map'))end
local function cR()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),l.shortPlace(a.sel)..' · '..a.stamp(0))local bM=a.current()local ck=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for g,c6 in ipairs(a.calendar())do
local f=8+(g-1)%3*155;local c=80+A((g-1)/3)*118
local q=a.heat(a.sel)-a.temps[ck][bM]+a.temps[ck][g]a.btn(f,c,152,110,nil,a.debug and function()a.date(g);l.updateRoutes();a.screen='map'end or nil)a.text(f+4,c+18,c6,144,19,true)
a.bold(f+4,c+52,(q>0 and'+'or'')..q..'°',144,25,true)if g==bM then a.ink(f+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()h.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function cL()a.header(b(false,'Menu'))
local G={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then v.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for k,p in ipairs(G)do a.btn(8,72+(k-1)*66,464,59,p[1],p[2])end
a.text(16,606,'Life17 '..o.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cS()a.header(b(false,'Settings'))local function aY()v.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;aY()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cC()a.header(b(false,'Program status'))local aD=a.mem()local G={{'Lua',tostring(_VERSION)},{b(false,'Version'),o.ver},{b(false,'Memory'),aD and(A(aD)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(A(a.highGC)..' KB')or'—'},{b(false,'Reads and writes'),v.ioReads..' / '..v.ioWrites},{b(false,'Save size'),v.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},
}for k,p in ipairs(G)do
local c=80+(k-1)*52
a.text(16,c,p[1],260,20);a.bold(280,c,p[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b(false,'Free memory'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
o.reg('ui_shell',{drawFallback=bQ,dock=h.dock,startLife=h.startLife,createLife=h.createLife,screens={start=bQ,import11=cF,slots=cT,roster=cQ,bio=cx,
new=cM,code=cz,creator=cA,letter=cI,map=bP,world=bP,place=cP,go_walk=cV,city_item=cy,hero=cE,deals=cB,journal=cH,
trip=cU,inspect=cG,layers=cK,season=cR,menu=cL,settings=cS,diagnostics=cC,}})
end
do
local a=o.V
local A,aE,I,D=o.math.fl,o.math.min,o.math.max,o.math.clamp
local b=a.L
local l,s,v=a.World,a.Hero,a.Store
local function ad(y)return b(y[1],y[2])end
local B={topic=nil}a.Guide=B
local bz={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(d)return d.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(d)return d.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function B.nextStep()for e,n in ipairs(bz)do if not n[3](a.person)then return e,n end end end
local aJ={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Tap any figure in the top line to see what to do about it. The bar, the bath house, the park and rest calm the nerves. At the very edge the game offers by itself.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack. A town in decline lays people off more often.'},
{false,'Pay grows with skill. After a couple of months a Promotion button appears on the Jobs screen.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Engineers, buyers and managers are sent on trips: a bonus and new people.'},{false,'At the Town Hall you may be honest or take money. Choose in Affairs, Service.'}}},
{{false,'House and land'},{false,'rooms, plots, demolition'},{{false,'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
{false,'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},{false,'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
{false,'Contractors build: cheap ones are late and vanish, dear ones are on time.'}}},{{false,'Your own business'},{false,'a stall, a shop, a factory'},{
{false,'Begin with a stall for $350: it needs no workers. Look in once a week: stock, cash, price.'},{false,'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
{false,'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},{false,'With more than two workshops you need a manager. He also works while you are away. Short of money for a big one? Two fifths of your own, the rest from the bank, but for missed payments it sells the business.'}}},
{{false,'The road'},{false,'the map, tickets, trips'},{{false,'Tap a town on the map, then Route. Walking takes hours and energy, nights are spent in a tent. Tickets and lifts are faster.'},
{false,'Before a long way take two or three rations and medicine.'},{false,'Away for long: the room goes to others and the job is lost. Leave is taken in Work.'}}},
{{false,'Growth and games'},{false,'level, skills, fights, odd jobs'},{{false,'Hero, Growth. Work, games, deals and fights give experience. Each level opens one skill of eighteen.'},
{false,'A trait is raised by training once a day, by three at most. Strength and endurance go with age and illness.'},
{false,'Chances are counted for you: wits and agility save you from the police, charm from refusals and attacks; fame in a town may be bad too.'},
{false,'Affairs: the board of odd jobs, boxing, wrestling and cellar fights. The better you play, the better the pay.'}}},{{false,'Stage and tours'},{false,'songs, a band, fame'},{
{false,'Affairs, Music. Write, rehearse and play. At first you play in a yard for coins, so keep your job.'},{false,'A second concert in the same town within a month gives little. Five towns in 70 days make a tour with a bonus.'}}},
{{false,'Trade and shares'},{false,'cafés, chains, shares, currency'},{{false,'Shares are bought in big towns, later by telephone. Go and see the plant first: sometimes there is only a sign. Your own plant can be listed too.'},
{false,'A café, a barber, a hotel, a cinema, a paper, haulage and a farm. Choose each week what to offer. Guess the taste of the town and people come.'},
{false,'The taste changes every month. A day behind the counter will tell you.'}}},{{false,'Owners and buildings'},{false,'notices, floors, the paper'},{
{false,'The notices and the plan show the same. The rest is up to the owner: tap a building, See the owner.'},{false,'You name the sum to the owner yourself. A clever, well-read hero sees a rough price, others bargain blindly. Words and fear make a person softer.'},
{false,'Empty and public land belongs to the town: talk to the mayor. Stations and the Town Hall are not for sale. A week after a killing a new person comes.'},
{false,'Build anything on your plot. Any building of yours has floors and rooms: a restaurant below, offices above, flats under the roof.'},
{false,'The journalist writes well or ill of you. An honest one cannot be bought: the whole town will read of the bribe.'}}},{{false,'The street and the law'},{false,'robbers, a gang, prison'},{
{false,'In a dangerous town you may be robbed. Giving up the wallet is cheaper than mending ribs. Town info shows how safe it is.'},
{false,'You may do it yourself: pockets, houses, raids, districts. Three towns make you king of the streets. Each country searches for itself.'},
{false,'Prisons are few. You are taken to the nearest one and released there.'}}},{{false,'Disasters and great works'},{false,'ruins, roads, dams'},{
{false,'The paper writes of disasters. Come at once and you will see ruins: hands are needed, prices and jobs differ. Rebuilding takes months.'},
{false,'Great works change the map: rails, a highway, a dam, a lighthouse, a mast, an airfield, a monument, a reserve, an observatory. A known person proposes them; money and shifts build them.'}}},
{{false,'People and family'},{false,'friends, love, children'},{{false,'Trust grows with meetings and help and fades if a person is forgotten.'},{false,'You may live with somebody close and marry. Children need time and money, but one of them will carry on your story.'}}},
{{false,'The town and the mayor'},{false,'elections, treasury, bribes'},{{false,'To become mayor you need a certificate, fame and half a year of work. Then you have the budget, building and approval: below 22% you are out.'},
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'}}},
{{false,'The court and the code'},{false,'terms, pardon, death'},{{false,'Every country has its own code: Affairs, Court and law, The code. The term depends on the crime, the sum and how often you were caught.'},
{false,'A lawyer, your own speech, a confession or giving the money back make it shorter. After a confession nobody is acquitted.'},
{false,'Murder may bring prison for life or, where it exists, the death penalty. There are about three months before it: an appeal, a petition or an escape.'},
{false,'In prison you can live a month or a year at once. Parole comes after half the term, later for a long one.'}}},{{false,'The town\'s money'},{false,'budget, flight, patrons'},{
{false,'The town lives on a share of wages, of what firms sell and of land. In Budget tap a line to see how many people it pays and how much each gets.'},
{false,'Any sum may be taken from the treasury. The bigger the part, the sooner the audit. You may flee abroad with the money: then there is no way home, and you will be looked for.'},
{false,'Anybody may give to the town, at the Town Hall. The town remembers all you gave: first a plaque, then honorary citizen, then a street.'}}},
{{false,'Districts'},{false,'rich, poor, raids'},{{false,'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
{false,'In a rich district land costs more, and shops and illegal firms sell more.'},{false,'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
{false,'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function cD()local j=B.topic and aJ[B.topic]if not j then
a.header(b(false,'How to play'))local w=#aJ
local q=aE(68,A(618/A((w+1)/2)))for e,t in ipairs(aJ)do
local f,c=8+(e-1)%2*234,72+A((e-1)/2)*q
a.card(f,c,e==w and w%2==1 and 464 or 230,q-4,function()B.topic=e end)
a.bold(f+12,c+7,ad(t[1]),e==w and 440 or 210,19);a.text(f+12,c+q-33,ad(t[2]),e==w and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(ad(j[1]))local c=80
if j[3]then for W,n in ipairs(j[3])do local cb=#j[3]>=5;c=a.wrap(ad(n),c,444,cb and 22 or 26)+(cb and 12 or 16)end
else
local b2=a.playing()and a.person.alive
local S=b2 and B.nextStep()local bv=0
for e,n in ipairs(bz)do
local bO=b2 and n[3](a.person)a.box(14,c+2,20,20);if bO then a.ink(18,c+6,12,12)end
a.bold(46,c,ad(n[1]),420,20)if not bO and bv<4 then bv=bv+1;c=a.wrapAt(ad(n[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==S and n[4]and o.screens[n[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()B.topic=nil;if n[4]=='place'then a.open('place',3)else a.open(n[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()B.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()B.topic=B.topic%#aJ+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function B.newGame()a.draft='';a.candidate=nil;a.originPick=1;B.hid=nil;a.screen='pick'end
local function cO()
local C=v.loadIndex()a.header(b(false,'Who will you be?'))local u={}for au=1,C.nextHid do u[#u+1]=C.heroes[au]end
if#u==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local aw
a.Face.coarse=#u>5
for e,q in ipairs(u)do
if e>8 then break end
local f,c=8+(e-1)%2*234,68+A((e-1)/2)*116
if B.hid==q.hid then aw=q end
a.card(f,c,230,110,function()B.hid=q.hid end)if B.hid==q.hid then a.box(f+3,c+3,224,104);a.box(f+4,c+4,222,102)end
a.Face.draw(f+8,c+18,0.76,q.note and q.note:find('%.')and q.note or a.Face.of(q),q.age)local cY,c3=q.name:match('^(%S+)%s*(.*)$')a.bold(f+92,c+14,cY or q.name,132,19);a.text(f+92,c+38,c3 or'',132,18)a.text(f+92,c+64,a.years(q.age),132,17)local bH,w=1,0;for K=1,6 do if q.stats[K]>w then bH,w=K,q.stats[K]end end
a.text(f+92,c+85,s.statNames()[bH]..' '..w,134,15)end
a.Face.coarse=nil
local function b3()a.candidate=v.loadHeroTemplate(aw.hid);return a.candidate end
if aw then
a.btn(8,540,464,66,b(false,'Play: ')..aw.name,function()b3();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()b3();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),aw.name..b(false,' will leave the list. Lives already started are kept.'),function()v.deleteHeroTemplate(aw.hid);B.hid=nil end,b(false,'Remove'))
end)elseif#u>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#u>=v.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
s.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()s.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
local function aZ(w)return function()a.UI.live(w)end end
local ax={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},aZ(1)},{'week',{false,'Live a week'},aZ(7)},{'month',{false,'Live a month'},aZ(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return aZ(1)()end;local dy;o.tx(function()a.Week.restDay()end);a.err=b(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch · $2'},function()local d=a.person
if l.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b(false,'You are full.')elseif a.Week.spend(45)then o.tx(function()d.cash=d.cash-2;d.satiety=aE(100,d.satiety+42)end);a.err=b(false,'You ate. Food ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if v.saveSlot(0,true)then a.err=b(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local z=l.S(a.hero);if z then a.Town.show(z)else a.err=b(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}B.ACT=ax
function B.press(e)
local m=ax[a.keys[e]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function cJ()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
B.key=B.key or'up'for k,e in ipairs({'up','down'})do
local f=8+(k-1)*236
a.btn(f,74,228,70,'',function()B.key=e end)a.bold(f+8,82,e=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(f+8,110,ad(ax[a.keys[e]][2]),212,16,true)if B.key==e then a.ink(f+8,134,212,5)end
end
local bX=math.ceil(#ax/2)for k,m in ipairs(ax)do
local f,c=8+(k>bX and 236 or 0),154+(k-1)%bX*52
a.btn(f,c,228,46,'',function()a.keys[B.key]=k;a.sideOff=false;v.saveIndex()end)a.text(f+8,c+14,(a.keys[B.key]==k and'● 'or'')..ad(m[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;v.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
o.reg('guide',{screens={help=cD,pick=cO,keys=cJ}})
end
local a=o.V
local A,U,I,_,D=o.math.fl,o.math.abs,o.math.max,o.math.round,o.math.clamp
local b=a.L
function a.stop()local g=a.task
a.task=nil
if g and g.building then
a.report={peak=g.peak,slow=g.slow,auto=g.auto,taps=g.taps,code=a.seed}
end
if g and g.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(aK)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(aK and 3 or 1)if a.paints>=12 or(aK and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(aK)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if aK or a.elapsed~=a.savedDay or a.saveTaps>=6 then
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
a.err=b(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function bK()if not a.leaving or a.task then return end
a.leaving=nil
local function ce(j)return j and(pcall(function()j:quit()end)or pcall(function()j.quit()end))end
local W=ce(ctx)or ce(ctx and ctx.system)end
function a.step(b5)local g=a.task
if not g then return end
g.started=a.now();g.left=b5 and 220 or 110
local Z,b7=coroutine.resume(g.co)local S=a.now()g.slow=I(g.slow,S-g.started)local aD=a.mem()if aD then g.peak=I(aD,g.peak or 0);a.tidy()end
if not Z or coroutine.status(g.co)=='dead'then
a.stop()if not Z then
a.failure=tostring(b7);a.resetHits()elseif not g.loading then
a.autosave(g.from~=a.screen)end
a.repaint(g.from~=a.screen)bK()return b7
end
a.schedule(g)if b5 and not g.hush or(not g.pending and not g.ticking)or(S-g.paint>=(g.hush and 1500 or 350))then
g.paint=S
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
a.header(b(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,b(false,'Tap screen to return to start'),448,20,true)return
end
local cs={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local cr={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not g.building and not g.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b(false,'Stopping…')or b(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b(false,'Money'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b(false,'Health'),d.health or 0,100)a.bar(346,b(false,'Energy'),d.energy or 0,100)
a.bar(388,b(false,'Food'),d.satiety or 0,100)a.bar(430,b(false,'Peace'),100-(d.stress or 0),100)a.btn(40,560,400,76,b(false,'Stop'))a.text(16,650,b(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..o.ver)
if g.hush then a.text(10,340,b(false,'Drawing…'),460,30,true);return end
a.text(10,200,g.building and b(false,'Building world')or b(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and cs or cr)[g.phase]or'...',456,23,true)
for e=1,10 do
local f=35+41*(e-1)if e<=(g.phase or 1)then a.ink(f,350,36,18)else a.box(f,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cp={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local aI={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local az={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local ct={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
o.screens.confirm=function()local t=a.dlg
if not t then a.screen=a.playing()and'place'or'start';return end
a.header(t.title)local c=a.wrap(t.text,120,444,28)c=I(c+30,320)a.btn(8,c,464,76,t.yes or b(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local cm={prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function bT(n)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local M=a.Way.force(n);if M then return M end end
if cm[n]or not a.inGame or not a.person then return nil end
if not a.person.alive then return o.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return n~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(n=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(n)end
end
local function cN()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=bT(a.screen)or a.screen
local n=a.screen
a.frameOn=(not cp[n]and a.playing())or nil
a.frameModal=aI[n]~=nil or n=='run'and a.Runs.locked()a.frameTabs=ct[n]~=nil
local X=o.screens[n]if X then
X()elseif o.mods.ui_shell and o.mods.ui_shell.drawFallback then
o.mods.ui_shell.drawFallback()else
a.header('Life17  '..o.ver)a.info(2,b(false,'Screen not loaded: ')..tostring(n))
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
local function bd()for W=1,4 do if cN()then return end end
end
a.redraw=bd
function a.back()local i=a.nav[#a.nav]if i then a.screen=i[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function dj(ai,ap,aB)local n=a.screen
local cg=a.navFilter
a.navFilter=nil
if n==ai or n=='confirm'then return end
for e=#a.nav,1,-1 do
local i=a.nav[e]if i[1]==n then
for g=#a.nav,e,-1 do a.nav[g]=nil end
if not cg and a.filter==ap then a.filter,a.page=i[2],i[3]end
if az[n]then a.nav={}end
return
end
end
if az[n]then a.nav={}elseif not aI[ai]then a.nav[#a.nav+1]={ai,ap,aB}end
if not cg and a.filter==ap then a.filter=1 end
if a.page==aB then a.page=1 end
end
local function V(X)local ai,ap,aB=a.screen,a.filter,a.page
if ai=='confirm'and a.dlg then ai,ap,aB=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local p=X()dj(ai,ap,aB)return p
end
a.act=V
local function bY(e)local aj=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aI[a.screen]then return true end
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
if not aI[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aj==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=D((a.page or 1)+aj,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local w=(a.filter-1+aj)%a.tabCount+1
if a.tabActions and a.tabActions[w]then a.tabActions[w]()else a.filter=w;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aL=a.World.Cities()local aM=a.World.S(a.sel)or(aj==1 and 0 or#aL+1)for W=1,#aL do
aM=(aM-1+aj)%#aL+1
local k=aL[aM]and a.World.cityHex and a.World.cityHex(aM)if k then a.sel,a.center,a.layerKey=k,k,nil;return true end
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
local L,y=f-(be or i.down_x or f),c-(bf or i.down_y or c)be,bf=nil,nil
if U(L)+U(y)>30 and a.screen=='map'and a.World then
local m,x=a.World.xy(a.center)if U(L)>=U(y)and U(L)<40 then L=L<0 and-80 or 80 end
a.center=1+D(D(m,2,a.cols-3)-_(L/80),2,a.cols-3)+a.cols*D(D(x,3,a.rows-4)-_(y/69),3,a.rows-4)a.layerKey=nil
return true
end
if U(L)+U(y)>90 and(a.pageMax or 1)>1 then
local t=(U(L)>U(y)and L or y)<0 and 1 or-1
a.page=D((a.page or 1)+t,1,a.pageMax)return true
end
for k=1,a.hitCount do
local q=a.hits[k]if f>=q[1]and c>=q[2]and f<q[1]+q[3]and c<q[2]+q[4]then
q[5](f,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bq=a.tiles[e]local bw,dq,dk=bq&0x1FF,(bq>>9)&0x3FF,(bq>>19)&0xFFF
local a8,bF=U(f-bw),U(c-dq)if(a.screen=='world'and a8<=230/a.cols and bF<=226/a.rows)or(a.screen=='map'and a8<=40 and bF<=46-a8*23/40)then
a.sel=dk
if a.screen=='world'or bw<36 or bw>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local b9,b1,bl={},nil,-1000
local function c2(i)local aU=i.phase or i.state
if aU==nil or aU=='down'or aU=='press'then b9[i.key or'']=true
elseif aU~='up'or b9[i.key or'']then return false end
local S=a.now()if S>0 and i.key==b1 and S-bl<250 and S>=bl then return false end
b1,bl=i.key,S
return true
end
function on_load(z)ctx=z or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(z)ctx=z or ctx;local g=a.task;if g and g.ticking then g.auto=g.auto+1;a.step()end end
function on_resume(z)ctx=z or ctx;if a.task then a.step()end end
function on_draw(z,at)ctx=z or ctx
if a.task or a.failure then a.busy(at);return end
a.g=at
local Z,i=pcall(bd)a.oy,a.frameOn=0,nil
a.mem()if not Z then
a.resetHits();at:clear(0)a.text(14,12,b(false,'Screen error: ')..tostring(a.screen),450,22)
a.wrap(tostring(i),80,440,24)a.btn(8,500,464,70,b(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local co=setmetatable({},{__index=function()return function()end end})local cn={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function du()local g=a.task
if not g then return end
local M=bT(a.screen);if M then a.screen=M end
if not cn[a.screen]then return end
local n,H=a.screen,a.g
g.hush,a.dry,a.g=true,true,co
pcall(bd)a.g,a.dry,g.hush=H,nil,nil
a.oy,a.frameOn=0,nil
a.screen=n
end
local function bi(p)if a.swapTo then local dm=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dm);return p end
if p and a.World and a.playing()then
local g=a.task;if g then g.hush=true end
a.World.prepare()if g then g.hush=nil end
if a.inGame then du()end
end
return p
end
a.ready=bi
function on_input(z,i)ctx=z or ctx
local aC=i.type=='key'if aC and not c2(i)then return true end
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
local db=az[a.screen]and a.screen~='world'
if i.key=='back'and db then a.err=nil;return false end
return a.run(function()return bi(V(function()return bY(i.key)end))end,false)end
if i.type~='pointer'then return false end
if i.phase~='up'then return bj(i)end
return a.run(function()return bi(V(function()return bj(i)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=o;o.handlePointer=bj;o.handleKey=bY end
