local n=L17
do
local a=n.V
local z,R,aT,E,W,D=n.math.fl,n.math.abs,n.math.min,n.math.max,n.math.round,n.math.clamp
local b=a.L
local l,ar,L,s,t=a.World,a.Civic,a.Know,a.Hero,a.Store
local h={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=h
local function H()return l.S(a.hero)end
local function bm()a.screen=H()and'place'or'map'end
function h.topBar(c5)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for j=0,2 do a.ink(15,46+j*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('Ğœõ'))
local ch=a.weekday()a.bold(68,39,a.weekdays()[ch],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('ı'))if c5 and a.sel~=a.hero and l.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('ö '),138,19,true)
elseif a.Week then
local bC=a.Jobs and a.Jobs.current
local m,y=b('÷'),b('')if a.Trip and a.Trip.away()then m,y=b('öëÜE'),b('~DeJ')elseif a.Runs and a.Runs.away()then m,y=b('ö '),b('ÕEíwi')
elseif not bC then m,y=b('Ğ‘åÔÃ'),b('~DeJ')elseif ch>5 then m,y=b('ö'),b('~DeJ')elseif bC.lastShiftDay==a.elapsed then y=b('')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,y,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('À~DeJ'))end
h.skips(77)end
function h.live(w)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then h.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(w)
end
function h.resume()local Z=h.from
h.from=nil
if Z and n.screens[Z[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=Z[1],Z[2],Z[3],true
else a.screen=H()and'place'or'map'end
end
local cn={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(ap,f,c)local x=cn[ap]if not x then return end
f,c=W(f)-x[1],W(c+a.oy)-x[2]for ak in x[3]:gmatch('%S+')do
local i={ak:byte(1,-1)}for e=1,#i do i[e]=i[e]-(i[e]>92 and 41 or 40)+(e%2==1 and f or c)end
if#i==4 then a.g:line(i[1],i[2],i[3],i[4])else a.g:polyline(i)end
end
end
function h.dock()local bx=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}local by={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for j=1,5 do
local f=(j-1)*96
local bF=(a.screen==by[j])or(j==1 and a.screen=='world')a.hit(f,706,96,94,function()a.open(by[j],1);a.layerKey=nil end,bx[j])if bF then a.ink(f+8,706,80,6)end
a.pic(j==3 and a.person and a.person.sex==2 and'lady'or by[j],f+48,743)
if bF then a.bold(f,774,bx[j],96,16,true)else a.text(f,774,bx[j],96,16,true)end
end
end
function h.skips(r)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,r-35)for j,w in ipairs({1,7})do
local f=352+(j-1)*64
a.ink(f,35,2,r-35)a.hit(f,35,64,r-35,function()h.live(w)end,j==1 and b('ş')or b('ù'))local I=z((35+r)/2)-9
for e=1,j do
local N,i=f+33-j*7+(e-1)*13,{}for p=0,10 do local ak=1+aT(p,10-p)*2;local bn,g=N,N+ak;if p%2==1 then bn,g=g,bn end;i[#i+1]=bn;i[#i+1]=I-6+p;i[#i+1]=g;i[#i+1]=I-6+p end
a.g:polyline(i)end
a.bold(f+2,I+8,j==1 and b('ş')or b('ù'),61,15,true)end
return true
end
local function bT()local C=t and t.loadIndex()a.header('LIFE 17   /   '..n.ver)a.icon(240,160,2)a.bold(8,258,b('÷ '),464,29,true)
local aS=C and C.slots[C.lastSlot or 0]local c=308
if aS then
a.btn(8,c,464,76,b('ÀEÕÓs')..aS.heroName..' Â· '..aS.dateStr,function()t.loadSlot(aS.sid)end)c=c+86
end
a.btn(8,c,464,70,b('ù '),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,n.cfg.defaultStartYear or 1932,''a.candidate=nil;s.reroll()local a9=a.Story
a.originPick=a9 and(1+z(a.now()/7)%#a9.ORIGINS)or 1
a.screen=a9 and'origin'or'creator'
end)a.btn(8,c+148,228,62,b('÷'),a.go('slots'))a.btn(244,c+148,228,62,b('Ğœ  '),function()a.open('roster',2)end)if C and C.hasLegacy11 then
a.btn(8,c+218,464,56,b('ÀPfNÉ 1.1 (#')..tostring(C.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,228,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(244,722,228,64,b('ı '),function()a.Guide.topic=nil;a.screen='help'end)end
local function cC()a.header(b('Ğœ   1.1'))
a.wrap(b('ãÎTBIÚUV1.1GĞ˜ÖÆ Ñ„ÈLUhGıŞÕÓ?'),84)a.btn(8,240,464,72,b('Ğ–ÓAàHÉr'),function()t.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('úÒF M ~'),function()t.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cQ()local C=t.loadIndex()a.header(b('÷'))local bb=a.playing()for O=0,5 do
local c=70+O*100
local o=C.slots[O]a.card(8,c,464,94)a.bold(18,c+8,O==0 and b('Ğ')or(b('Ğ¯ ')..O),130,18)if o then
a.bold(150,c+8,o.heroName..' Â· '..a.dollars(o.money),310,18)a.text(18,c+32,o.dateStr..' Â· '..o.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if o then
a.btn(14,c+54,148,36,b('ú'),function()if O~=0 and C.slots[0]then
a.confirm(b('úÒF ßÙ ')..O..'?',b('Ğ¢Ùÿ óA HIÚUdOpf=àHGĞ•JQ=D=,B=á~poVÁAB]ÃÛõ ßÙ.'),function()t.loadSlot(O)end,b('ú'))
else t.loadSlot(O)end
end)end
if bb and O>0 then
a.btn(o and 166 or 14,c+54,148,36,b('Ğ—'),function()local function a1()if t.saveSlot(O,true)then a.err=b('ÄTA ßÙ ')..O..'.'end end
if o then a.confirm(b('ÀPZF ßÙ ')..O..'?',o.heroName..', '..o.dateStr..b('GĞ­*puLßO.'),a1,b('À'))else a1()end
end)end
if o and(O>0 or not bb)then
a.btn(318,c+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£[JFBIÚU?'),o.heroName..', '..o.dateStr..b('GöPÛF SdOÈ&.'),function()t.deleteSlot(O)end,b('Ğ£'))
end)end
end
a.bottom(a.go(bb and'menu'or'start'))end
local function cN()local C=t.loadIndex()a.header(b('ı'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local u={}if a.filter==1 then for az=1,C.nextHid do u[#u+1]=C.heroes[az]end
elseif a.filter==2 then for ds=1,C.nextWid do u[#u+1]=C.worlds[ds]end
else for j=#C.bios,1,-1 do u[#u+1]=C.bios[j]end end
local m,y=a.pager(640,#u,5)if#u==0 then
a.wrap(a.filter==1 and b('Ğ—ÎuRh EWYHÒËBIUÌA r[Hr.')
or a.filter==2 and b('Ğ—ÎuRhÉÒ,AëHÒËjVóJ.')or b('Ğ—ÎuQØÛhŞoVóU.'),240,444,28)end
for e=m,y do
local g=u[e]local c=212+(e-m)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,g.name..', '..g.age,250,20)a.text(18,c+42,table.concat(g.stats,' Â· '),250,18)a.btn(276,c+12,92,52,b('Ğ˜'),function()a.candidate=t.loadHeroTemplate(g.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),g.name..b('LßOL MHÌÇGãáVóUQØÛh.'),function()t.deleteHeroTemplate(g.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,c+10,g.label..'  Â·  '..g.baseYear,300,20)a.text(18,c+42,b('÷: ')..g.nations..' Â· '..b(' ')..g.sizeId,300,18)a.btn(326,c+12,138,52,b('ö'),function()a.draft=tostring(g.seed);a.pending=g.sizeId;a.mode=g.profile
a.nn=g.nations;a.nd=g.density;a.pendingChance=g.chance;a.start=g.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,g.name..' ('..g.years..')',440,20)a.text(18,c+42,g.epitaph,440,18)a.hit(8,c,464,76,function()h.bio=g.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cu()local dl=h.bio and t.readCompletedBio(h.bio)a.header(b('ÀEó* ó'))a.wrap(dl or b('tETNÈBIUJu.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local bE={2,3,5,7,9}local ck={{1925,{'Ğ›,CE]WEGÀuiLÁDeõ.'}},{1945,{'ĞHiJWI,CPïBiÁ.'}},
{1970,{'Ğ¨WÖX&UÇWÌzjBe.'}},{1995,{'Ğ¢zjAWYõPALNoÌ.'}},{9999,{'Ğ˜PO,RHL ÌzÑ„A MÜÚ.'}},
}local function da(f,c,ak,r,aj,V,dk)a.box(f,c,ak,r);a.box(f+3,c+3,ak-6,r-6)local cs,ct=f+ak/2,c+r/2
local ca,c8=(ak/2-14)*(0.46+aj*0.135),(r/2-12)*(0.46+aj*0.135)local a5={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function a0(m,e)local w=z(m)%20
local p=(a5[w+1]+(a5[(w+1)%20+1]-a5[w+1])*(m-z(m)))/100*e
local i=m*math.pi/10
return cs+ca*p*math.cos(i),ct+c8*p*math.sin(i)end
for g=1,3 do
local M={}for m=0,20 do local K,A=a0(m,1+(g-1)*4/ca);M[#M+1],M[#M+2]=W(K),W(A+a.oy)end
if g==1 then a.g:polyline(M)else for m=g,19,2 do a.line(M[m*2-1],M[m*2]-a.oy,M[m*2+1],M[m*2+2]-a.oy)end end
end
if V>1 then
for w=0,V-1 do
local m=20*w/V+1
for e=1,9,2 do
local K,A=a0(m+(e%4-1)*0.22,e/10);local N,p=a0(m+(e%4-1)*0.1,(e+1.1)/10)
a.line(K,A,N,p)end
end
end
for w=0,V-1 do
local m,c6=20*w/V+1,20/V
for i=1,dk do
local K,A=a0(m+c6*(0.14+0.72*((i*0.618+w*0.21)%1)),0.3+0.56*((i*0.414+0.1+w*0.17)%1))if i==1 then a.ink(K-3,A-3,7,7);a.cut(K-1,A-1,3,3)else a.ink(K-1,A-1,3,3)end
end
end
end
local function de(f,c)for e=0,15 do
local m,p=e*math.pi/8,e%2==0 and 21 or 17
a.line(f+12*math.cos(m),c+12*math.sin(m),f+p*math.cos(m),c+p*math.sin(m))end
local M={}for e=0,16 do local m=e*math.pi/8;M[#M+1],M[#M+2]=W(f+9*math.cos(m)),W(c+a.oy+9*math.sin(m))end
a.g:polyline(M)for e=-2,6,2 do local N=math.sqrt(81-e*e);a.line(f+e*0.4,c+e,f+N,c+e)end
end
local function cJ()a.draft=a.draft or''a.mode=a.mode or 1
local ag,aQ=n.cfg.minStartYear,n.cfg.maxStartYear
a.start=D(a.start or 1932,ag,aQ)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
local aj,V,bf=a.pending or 1,a.nn or 2,a.nd or 5
local bU=bf+z(bf*0.7)+1
local dt=({{30,20},{40,30},{50,40},{60,50}})[aj]da(8,68,184,124,aj,V,bU)local bV;for X,g in ipairs(ck)do if a.start<g[1]then bV=b(g[2][1],g[2][2]);break end end
a.wrapAt(bV,204,74,264,24,3)a.text(204,150,b('ş ')..V*bU..b('ÍEÕLBÁ'),264,17)a.text(204,172,aj>=3 and b('÷[Áhw&ÏQTS')or b('÷[ÁhdNE'),264,17)
local function Q(c,ap,dp)a.text(14,c,ap,150,19);a.bold(168,c-1,dp,200,20)end
Q(206,b('ò^á~'),tostring(a.start))a.scale(92,236,296,a.start-ag+1,aQ-ag+1,ag,aQ,function(e)a.start=ag+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=E(ag,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=aT(aQ,a.start+1)end)Q(300,b('Ğ  '),({b(''),b(''),b(''),b('')})[aj])a.scale(26,330,428,aj,4,b(', 30 Ã— 20'),b(', 60 Ã— 50'),function(e)a.pending=e end)
Q(390,b('÷'),tostring(V))a.scale(26,420,182,V,6,'1','6',function(e)a.nn=e end)local bg=3;for e,A in ipairs(bE)do if A==bf then bg=e end end
a.text(258,390,b('Ğ“'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bg],124,20)
a.scale(272,420,182,bg,5,b(''),b(''),function(e)a.nd=bE[e]end)a.text(14,482,b('ı'),150,19)for e,I in ipairs({2,3,4,1})do
local f=8+(e-1)*117
a.card(f,508,113,90,function()a.mode=I end)if I==2 then a.pic('pine',f+56,538)elseif I==3 then a.pic('hut',f+56,538)elseif I==4 then de(f+56,538)else a.pic('peak',f+56,538)end
a.text(f+4,570,l.profiles()[I],105,17,true)if a.mode==I then a.box(f+3,511,107,84);a.box(f+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('ı '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('ëA[KÁQL H Vç'),420,16)a.bold(448,628,'â€º',20,26)a.btn(8,722,148,66,b('ù'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('ş: ')or b('ãáF ó'),function()
if not a.candidate then s.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else h.startLife()end
end)end
local function cw()a.header(b('ı '))a.wrap(b('ı iTpFLKFKÅ:é Ì VM~jÈSdO *M VM*GÀØBEM =oBáÆÉ.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local o=({[10]=b('÷'),[11]='0',[12]='â€¹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+z((e-1)/3)*88,150,80,o,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..o end
end)end
a.btn(8,722,464,66,b('Ğ“'),a.go('new'))end
local function cx()local d=a.candidate or s.reroll()local ac=s.freePoints(d)
a.header(b('Ğ“'))a.card(8,66,464,114)s.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(d.age),210,18)a.btn(130,132,165,44,b('Ğ˜'),function()h.edit=d.name;h.lat=not a.ru;h.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ö'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),s.reroll)a.btn(160,186,148,48,b('À'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then s.rollName(d)end end)
a.btn(312,186,78,48,b('-1 '),function()d.age=D(d.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()d.age=D(d.age+1,18,65)end)local db=s.statNames()local bB=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,db[j],172,20)a.bold(186,c+5,tostring(d.stats[j]),34,22)
a.text(14,c+32,bB[j],208,16)a.btn(224,c,60,56,'-',function()d.stats[j]=E(1,d.stats[j]-1)end)for e=1,9 do local f=278+e*13;if e<=d.stats[j]then a.ink(f,c+18,9,20)else a.box(f,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ac<=0 then a.err=b('÷]ÃÆQYDO:jVH-U.')
elseif d.stats[j]<9 then d.stats[j]=d.stats[j]+1 end
end)end
a.bold(12,650,b('÷]ÃÆQYs')..ac,456,21,true)a.text(12,680,b(' 1w 9,AS 33QM^ ÏFB]N'),456,16,true)
a.btn(8,722,148,66,b('ù'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('÷IUF E'),function()if ac>0 and not d.warned then d.warned=true;a.err=b('úØJuB]ÃÆQÇGãoVÿÁÔWæJ *L^Õ.');return end
local az=t.saveHeroTemplate(d,a.Face.of(d))if az then a.Guide.hid=az;a.candidate=nil;a.screen='pick'end
end)end
function h.createLife()local d=a.candidate or s.reroll()local P=z(a.now())n.resetState()a.seed=tonumber(a.draft)or(1+(P*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+P)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
h.arch,h.walkMsg={},nil
t.newGame()a.inGame=true
l.resize(a.pending or 1)l.gen()s.spawn(d)a.candidate=nil
l.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)t.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function bJ()h.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function h.startLife()local C=t.loadIndex()local o=C.slots[0]if o then
a.confirm(b('ãáFğõ ó?'),o.heroName..', '..o.dateStr..b('sÑ* ó zoA HIÚULdOpf=GĞ§HQØÓ ÁWZoA ßÙA û÷IÚUî'),bJ,b('ãáFğõ'))
else bJ()end
end
local function cF()a.header(b('Ğ˜ '))a.card(10,74,460,66)a.bold(18,94,h.edit..'_',444,24,true)local ag=h.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local dn=h.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local bH=h.cap and dn or ag
local bw=h.lat and 1 or 2
local function ba(av)local X,bp=h.edit:gsub('[^\128-\191]','')if bp<24 then h.edit=h.edit..av;h.cap=(av==' 'or av=='-')end
end
for k=1,#bH/bw do
local av=bH:sub(1+(k-1)*bw,k*bw)a.btn(6+((k-1)%7)*67,156+z((k-1)/7)*68,66,66,av,function()ba(av)end)
end
a.btn(8,510,102,60,h.lat and'ĞĞ‘Ğ’'or'ABC',function()h.lat=not h.lat end)a.btn(114,510,96,60,h.cap and'abc'or'ABC',function()h.cap=not h.cap end)a.btn(214,510,168,60,b('À'),function()ba(' ')end)a.btn(386,510,86,60,'-',function()ba('-')end)
a.btn(8,576,224,60,b('úäNÓ'),function()h.edit='';h.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()h.edit=h.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local o=h.edit:match('^%s*(.-)%s*$')if o~=''and a.candidate then a.candidate.name=o;a.candidate.custom=true end
a.screen='creator'end)end
local function bS()local aF=(a.screen=='world')l.prepare()l.showmap(aF)h.topBar(true)local a7=a.ink
local c9={
{function(f,c)a.pic('flag',f,c)end,a.go('spots'),b('Ğœ ')},{function(f,c)a.pic('layers',f,c)end,a.go('layers'),b('÷ ')},{function(f,c)a7(f-10,c-1,21,3);a7(f-1,c-10,3,21)end,function()if aF then a.screen='map';return end
local q=l.S(a.sel)if q and not l.Cities()[q].ghost and a.Town then a.Town.show(q);a.Town.back='map'else a.err=b('Ğ‘JêAT H&YÍE[LKPU:B=á~^o^QLD.')end
end,b('Ğ‘')},
{function(f,c)a7(f-10,c-1,21,3)end,a.go('world'),b('ş')},{function(f,c)a.pic('aim',f,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('ı ')}}for e,y in ipairs(c9)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,y[2],y[3])
y[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if l.drawMiniIcon then l.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local i=l.city(a.sel)local q=l.S(a.sel)a.bold(78,588,i and l.title(i)or l.name(a.sel),222,22)local F=i and q and L.publicSummary(q)or nil
a.text(78,620,F and(F.popStr..' Â· '..F.econTag)or l.temp(a.sel),222,17)local aK=l.routeSteps(a.sel)local bd=(F and F.badge and F.badge~='')and(' Â· '..(F.badge:match('^[^Â·]+ Â·[^Â·]+')or F.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('ö ')..bd)
or(aK and aK>0)and(b(' ')..math.ceil((l.routeCost(a.sel)or 5)/5)..b(' ')..bd)or(b('YÈw×')..bd),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,H()and b('ö ')or b('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,i and b('úÍEÎ')or b('ú'),a.go('inspect'))a.btn(306,640,160,50,b('Ğœ'),a.go('trip'))end
h.dock()end
local function cc(q,c,r)local G=L.cityScale(l.Cities()[q])for j,p in ipairs(G)do
a.bold(14,c+5,p[2],170,19)for e=1,10 do
local f=188+(e-1)*20
if e<=p[3]then a.ink(f,c+8,16,14)else a.box(f,c+8,16,14)end
end
a.bold(394,c+4,tostring(p[3]),40,21,true)a.bold(446,c+12,'â€º',22,26)a.text(14,c+31,p[4],424,17)a.line(14,c+r-1,466,c+r-1)a.hit(0,c,480,r,function()h.scaleCid,h.scaleIdx=q,j;a.screen='city_item'end,p[2])
c=c+r
end
return c
end
local function cv()local q=h.scaleCid or H()or 1
local i=l.Cities()[q]local G=L.cityScale(i)local p=G[D(h.scaleIdx or 1,1,E(1,#G))]if not p then bm();return end
a.header(p[2],l.title(i))for e=1,10 do
local f=16+(e-1)*37
if e<=p[3]then a.ink(f,84,31,30)else a.box(f,84,31,30)end
end
a.bold(390,84,p[3]..'/10',80,26,true)local c=a.wrap(p[4],134,444,30)+10
a.bold(16,c,b('À '),448,19)c=a.wrap(p[5],c+28,444,27)+14
a.bold(16,c,b('Ğ§HàH =oKAy'),448,19)
c=a.wrap(p[6],c+28,444,27)+14
local aU=H()and i.cells[1]and l.city(a.hero)if aU and H()~=q and aU.d then
local I=L.cityScale(aU)[h.scaleIdx]if I then
a.text(16,c,b('şBIÚUW')..l.title(aU)..': '..I[3]..'/10',448,19)
c=c+36
end
end
if H()==q then
for X,m in ipairs(p[7]or{})do
if n.screens[m[2]]then
a.btn(8,c,464,62,m[1],function()a.open(m[2],m[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(G[(h.scaleIdx-2)%#G+1][2]),function()h.scaleIdx=(h.scaleIdx-2)%#G+1 end)
a.btn(244,620,228,58,G[h.scaleIdx%#G+1][2]..' â€º',function()h.scaleIdx=h.scaleIdx%#G+1 end)a.bottom(function()if H()==q then a.open('place',2)else a.screen='inspect'end end)end
local function cD()local j=a.sel;local i=l.city(j);local q=l.S(j)
a.header(i and l.title(i)or l.name(j),l.title(l.country(j))..' Â· '..l.temp(j))if i and q then
local F=L.publicSummary(q)if i.ghost then
a.wrap(table.concat(F.lines,' '),84,444,27)elseif F.lvl>=1 then
cc(q,68,59)a.text(16,546,(F.lvl>=2 and''or b('t íOLBG'))..F.popStr..' Â· '..((i.now or 0)>0 and l.product(i,1)or b('~ÇL Ñ„P')),448,17)
else
a.wrap(b('úÍEÎR×DßSÈLNT:KzY,L íOQDÁÈC.'),84,444,28)a.wrap(F.lines[2]..' '..F.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local aL=l.W(j)local c=a.wrap((aL==0 and b('úÒHVir')or aL and b('ú')or(l.terrain(j)..', '..l.cover(j)))..'. '..l.climate(j)..'.',84,444,28)+14
local aF=a.Great and a.Great.note(j);if aF then c=a.wrap(aF,c,444,27)+10 end
if aL and l.routeSteps(j)then a.wrap(b('ÀFBõ[ æF:R &,R iNLJ^B] XGĞ›ÁKPo H&YA iEWğß@F^DÁÈ&:LowdPípOX.'),c,444,27)
elseif aL==0 then a.wrap(b('÷Á=A[wÍ+*GÀYÈŞ×L ~PDVIÓGÀPIFh iT^ X,CEÖÕLR*LJBiÁHWæJÍEwØHTAJ.'),c,444,27)
elseif aL then a.wrap(b('Àr=A[GÀYÈŞ×:QÖoVPS,LÿoViNLJ XÙGöB&Æ iEQEpPZO,L H[wEíëEß.'),c,444,27)
else a.wrap(b('Ğ—ÎuDHDVóÁGĞœTŞ×^]LJÔÓ ~P.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(j)and b('úIÓhBõ[')or b('t×Bõ['),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cS()local d=a.person;local q=H();local i=l.city(a.hero)if not q or not i or i.ghost then bm();return end
local ac=a.Week.minutesLeft()a.header(b('À'),l.title(i)..b('qB]ÃT ')..z(ac/60)..b('  ')..ac%60 ..b(' '))
a.wrap(h.walkMsg or b('ı[pÛF? öÁ ÎuBHoArUsY[QTëoh,QØOh H&YBF.'),76,444,26,4)local function S(aV,be,bk,U)return function()
if bk>0 and d.energy<bk+5 then a.err=b('ùV@*OdENGìou.');return end
if d.cash<be then a.err=b('ù ')..a.dollars(be)..'.';return end
if not a.Week.spend(aV)then return end
n.tx(function()d.cash=d.cash-be;d.energy=E(0,d.energy-bk);U()end)
end
end
local function an(cW,c3,dc)d.satiety=D(d.satiety+cW,0,100);d.mood=D((d.mood or 60)+c3,0,100);d.stress=D((d.stress or 0)+dc,0,100)end
local G={}local function Q(di,dd,U)G[#G+1]={di,dd,U}end
Q(b('úirFhLŞßFËæÇ'),b('1Êqj=OVøf^ ó&ÁLÔÃ'),S(60,0,4,function()
an(0,3,0)local a_=a.Items and a.Items.weeklyRoomRent(i)or 8
L.record(q,'rent','$'..a_..b('/'),b(''),true)local dq=W((ar.meanWeeklyWage(i)or 20)*(ar.econState(i).mult or 1))local b2=(i.now>0 and(l.product(i,1)..', ')or'')..b(' $')..dq..b('  õ')
L.record(q,'jobs',b2,b('ÑŠ'),true)h.walkMsg=b('ı=B[õR $')..a_..b('ADeõGãwQÑŠzUs')..b2..b('GÄTAKÚU.')
end))Q(b('Ğ yEÓŞÖó'),b('30Éq =YN]Lğ]N'),S(30,0,2,function()local aZ=a.Social and a.Social.townPeople(q)or{}local J=aZ[(z((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%E(1,#aZ)+1]
local ap=J and J.name or ar.mayor({originId=q*7+a.day%5})if J then a.Social.bond(J,5)else L.addContact(ap,b(''),q,0)end
local ax=a.Events and a.Events.here(q)[1]local bP=i.services and i.services[3]and i.services[3].open>0 and b('Ã&UøÔÃ*O,éÁİ $6')or b('Ã&UøDOWzÓh åèBe')
L.record(q,'clinic',bP,ap,false)local b8=a.Events and a.Events.news
h.walkMsg=ap..': Â«'..(ax and(a.Events.title(ax)..b('GĞ•ÿÁDe& ')..ax.left..b('. '))or b8 and(b('÷? ')..b8..'. ')or'')..b('ĞœÑ   ')..ar.mayor(i)..b(',  ')..bP..'Â».'
end))Q(b('÷'),b('45 , $2 Â·  +42'),S(45,2,0,function()an(42,5,0);h.walkMsg=b('òäBL zG÷*X Ìz.')end))Q(b('ÀLJ^P='),b('1ÊqDPï -10'),S(60,0,0,function()an(-2,6,-10);h.walkMsg=b('Ğ§ydåBÇGòX@ =.')end))
Q(b('Ğ‘'),b('1Ê 30ÉW$4qDPï -18Wõ'),S(90,4,0,function()an(12,10,-18)local J=a.Social and a.Social.townPeople(q)[4]if J then a.Social.bond(J,4)end
h.walkMsg=J and(b('ÄBHYÔS]+Jus')..J.name..'.')or b('Ğ¨TWÌX,DHDÙ[ÈBo.')
end))if i.class>=2 then
Q(b('Ğ '),b('1  30 , $9 Â·  +65, '),S(90,9,0,function()an(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(q,2);d.dineDay=a.elapsed end
h.walkMsg=b('Ğ‘~BMPFW×ÉMGöypUJ.')end))end
if not(a.Jobs and a.Jobs.current)then
Q(b('tÁÿ=sÅÓ,ğÓWYF'),b('4ÊWÃEF -24q $3WIAKf'),function()
if d.oddDay==a.elapsed then a.err=b('÷SñËjêRIÃ*J.');return end
S(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;an(-12,-2,3);s.gainCraft(d,4,1)h.walkMsg=b('Ğ§OVy^ğíGÄ~×JBIs$3.')
end)()end)elseif i.services and i.services[1]and i.services[1].open>0 then
Q(b('Ğ§'),b('2  Â·  -6, Á +1'),S(120,0,4,function()an(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;s.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
h.walkMsg=b('Ğ¢=W~WHØèUí.')end))end
if a.Scene then Q(b('tIÃÇ'),b('ÕM^BSñWÜÇ,Bå=ÔÃ*'),a.go('gigs'))end
for e,p in ipairs(G)do
local c=184+(e-1)*63
a.card(8,c,464,58,p[3])a.bold(18,c+6,p[1],440,20)a.text(18,c+32,p[2],440,17)end
a.bottom(a.go('place'))end
local function cr(d)a.bold(16,88,l.name(a.hero),448,24)local as=a.Week
a.text(16,122,b('öVSE[q ')..l.temp(a.hero),448,18)
local i=l.city(a.hero)if i and i.ghost then a.text(16,148,b('òEpEfGù ~],D õÎ.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(n.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b('öHEé@pKfBÈéoGtIğß@F.');return end
if not as.spend(120)then return end
d.napDay=a.elapsed;d.energy=D(d.energy+(n.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b('ùß@FAC~')or b('ùß@FRİÒÈÃ'),function()as.advanceTurn(1)end)a.btn(8,336,464,68,b('Ğ›ÓRÙ'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠæFCÁ,QØXu ')..d.rations,function()h.eatRation()end)end
local p,ci=s.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b('Ğ pÃzFpğs')..z(p/10)..','..p%10 ..'%'..(#ci>0 and(' ('..table.concat(ci,', ')..')')or'')..'.',500,444,25)
end
function h.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b('À .');return end
if d.satiety>=95 then a.err=b('ö .');return end
n.tx(function()d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end)
end
function h.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b('Ğ›MNDO.');return end
if(d.illness or 0)==0 then a.err=b('ì ÕEïGĞ›MN]éSohRê.');return end
n.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;s.heal(d,8)end)
a.err=d.illness==0 and b('ì ÕEï.')or b('÷*X zß.')end
local function cM()h.topBar(false)local d=a.person
local q=H()local i=l.city(a.hero)if not i or i.ghost then cr(d);h.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
L.onArrive(q)local F=L.publicSummary(q)local ax=a.Events and a.Events.here(q)[1]a.bold(16,84,l.title(i),448,24)a.text(16,118,F.popStr..' Â· '..F.econTag..' Â· '..l.temp(a.hero)..(ax and(' Â· '..a.Events.title(ax))or''),448,18)
a.tabs({b('ı'),b('úÍEÎ'),b('Ğ›õ'),b('À')},{[4]=function()a.Town.show(q)end})if a.filter==1 then
local k,aa,aD=a.Jobs and a.Jobs.current,a.Items,a.Biz
local a_=aa and aa.weeklyRoomRent(i)or 8
local cZ=d.housing=='hotel'and b('ø')or d.housing=='relatives'and b('ï óÁV EÆ')or d.housing=='own'and b(' ')
or aa and aa.lease and('$'..aa.lease.weekly..b('  õ'))or(b('ÒDO!İ $')..E(3,W(a_*0.65)))local dh={{b('À'),b('[,İWõ'),a.go('go_walk')},a.Trip and a.Trip.cur and{b('ı'),b(' ')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('Ğ '),k and('$'..k.weeklyPay..b('  õ'))or b('@MÍE['),'jobs'},
{b('Ğ–Á'),cZ,'housing'},{b('Ğœ'),b('[,QÎ[WU,R[Ç'),'shop'},{b('Ğ‘ø'),(d.illness or 0)>0 and b('ïd&Æ:po')or b('Á  $6'),'clinic'},
{b('Ğ£Á'),a.EduLaw and a.EduLaw.course and b(' Á')or b('ÙLKX'),'edu_law',1},{b('Ğ‘'),b('eoLC~Ìó'),'edu_law',2},{b('Ğ '),a.Politics and a.Politics.mayorCid==q and b(' ')or b('ÑLËÃÒ'),'politics'},
{b('ö'),b('O,RÇWH'),'transit',1},{b('÷Á '),aD and#aD.firms>0 and(b(' ')..a.dollars(aD.firms[1].cash))or b(' XMwp]['),'business',aD and#aD.firms>0 and 1 or 2},
{b('ı'),b('ØÇWZW+'),'underworld',1},{b('Ğ“'),a.Press.fresh()and b('óğPW$1')or b('TP Ùf'),function()a.Press.view=nil;a.open('press',1)end},
}local e=0
for X,a3 in ipairs(dh)do
local _=a3[3]if type(_)=='function'or n.screens[_]then
local f=8+e%2*234;local c=207+z(e/2)*82
e=e+1
a.card(f,c,230,76,type(_)=='function'and _ or function()a.open(_,a3[4]or 1)end)a.bold(f+12,c+12,a3[1],208,21)
a.text(f+12,c+44,a3[2],210,17)end
end
elseif a.filter==2 then
cc(q,207,61)else
local aZ=a.Social and a.Social.townPeople(q)or{}for j,J in ipairs(aZ)do
local c=208+(j-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(J)end)a.Face.who(13,c+4,0.62,J)
a.bold(84,c+8,J.name,238,20)a.text(84,c+34,J.role..' Â· '..a.lower(J.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,z(86*D(J.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(J.trust),290,16)a.bold(446,c+22,'â€º',22,28)end
a.btn(8,624,464,62,b('ĞœÑ: ')..ar.mayor(i),function()L.record(q,'mayor',ar.mayor(i),b('Á'),true)if n.screens.politics then a.screen='politics'end
end)end
h.dock()end
local function cB()h.topBar(false)
local d=a.person
s.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..s.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and s.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷')})
if a.filter==1 then
local k=a.Jobs and a.Jobs.current
local bq=a.Politics and a.Politics.mayorCid>0
local c4=bq and l.Cities()[a.Politics.mayorCid]local cY=d.housing=='hotel'and b('SNUø,Q~ß=')or d.housing=='relatives'and b(' EÆWæ~T')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ÿ, $')or b('Y=*W$'))..a.Items.lease.weekly..b('  õ'))or d.housing=='own'and b(' ')or d.tent and b('')or b(' ')
a.card(8,208,464,60,bq and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,bq and(b('ĞœÑ, ')..l.title(c4)..', $'..a.Politics.mayorSalary())or k and((k.posTitle or d.jobTitle or'')..', $'..k.weeklyPay..b('  õ'))or b('åÔÃ'),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if H()then a.screen='housing'else a.err=b('Ğ–&ÁLÿAÍEÎ.')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,cY,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('Ğ—  â€º'),d.health,100)a.hit(8,346,464,36,a.go('body'),b('Ğ—'))a.bar(386,b('Ğ‘'),d.energy,100)a.bar(420,b('÷'),d.satiety,100)a.bar(454,b('ù  â€º'),d.stress or 0,100)
a.hit(8,448,464,36,a.go('nerves'),b('ù'))a.bar(488,b('ãNEU'),d.mood or 60,100)local x=a.Week and a.Week.diagnose(d)if x and x.btn then
a.wrap(x.body,524,444,22,4)a.btn(8,622,464,62,x.btn,x.act)else
a.wrap(b('öÁAR:ğzL [RÒ@õ^ÅÙ.'),530,444,25)
a.btn(8,622,464,62,b('À~DeJsÌL ['),a.go('week_plan'))end
elseif a.filter==2 then
local ao={}for v=1,s.craftCount()do local A=s.craftLevel(d,v);if A>0 then ao[#ao+1]={v,A}end end
table.sort(ao,function(f,c)if f[2]==c[2]then return f[1]<c[1]end;return f[2]>c[2]end)
local cT=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úI@Us')..cT[d.edu or 1]..b(' Â·  ')..(d.weeksExp or 0)..b(' .'),448,18)
local c=240
if#ao==0 then c=a.wrap(b('Ğ ÁRMDOGúUÔN^ÔÃÌWÉNE (ĞœæH â†’ Ğ›õ)L^ Ù.'),244,444,26)+6 end
local m,y=a.pager(398,#ao,3)for e=m,y do
local v,A=ao[e][1],ao[e][2]a.bold(16,c,s.craftName(v),250,19)a.text(270,c,s.craftRankTitle(A),110,17)a.bold(384,c,'+'..s.craftWageBonusPct(d,v)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,z(444*D(A,0,100)/100),8)c=c+50
end
local aJ=s.statNames()
a.line(14,456,466,456)for j=1,6 do
local a4=462+(j-1)*32
a.text(16,a4,aJ[j],176,19)for e=1,10 do local f=198+(e-1)*20;if e<=d.stats[j]then a.ink(f,a4+4,16,14)else a.box(f,a4+4,16,14)end end
a.bold(404,a4,tostring(d.stats[j]),60,20,true)end
a.btn(8,656,464,44,b('ôo:jEf ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aJ=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aJ[d.bagType or 0],448,21)
a.bar(240,b('ö  ')..s.maxWeight(d)..b(' '),s.curWeight(d),E(1,s.maxWeight(d)))a.bar(270,b('úÑŠÁ  ')..s.maxVolume(d)..b(' '),s.curVolume(d),E(1,s.maxVolume(d)))local u={}if(d.rations or 0)>0 then u[#u+1]={b('ÀÁ Ã— ')..d.rations,b(' +40'),b('÷ÑŠ'),h.eatRation}end
if(d.meds or 0)>0 then u[#u+1]={b('Ğ› Ã— ')..d.meds,b('UÜOQÛBÌfdzU'),b('À'),h.takeMeds}end
if d.tent then u[#u+1]={b('À'),b('   +48  +24')}end
local aR={}for T,N in pairs(a.Items and a.Items.bag or{})do if N>0 and a.Items.def(T)then aR[#aR+1]=T end end
table.sort(aR)for X,T in ipairs(aR)do
local x,N=a.Items.def(T),a.Items.bag[T]local ab,ac=a.Goods and a.Goods.G[T],a.Goods and a.Goods.w[T]u[#u+1]={b(x[2],x[3])..(N>1 and(' Ã— '..N)or'')..(ab and ab.k~='now'and ac and b('qDe&s')..ac or''),a.Items.note(T),ab and ab.k=='now'and b('À')or nil,function()a.Goods.use(T)end}
end
local m,y=a.pager(644,#u,5)if#u==0 then a.text(16,316,b('ÀHGùTŞ[ÁhAÉí=.'),448,19)end
for e=m,y do
local g=u[e];local c=306+(e-m)*66
a.card(8,c,464,60)a.bold(18,c+7,g[1],g[3]and 310 or 440,19)
a.text(18,c+33,g[2],g[3]and 310 or 440,16)if g[3]then a.btn(338,c+6,128,48,g[3],g[4])end
end
else
local a8=a.Past
local c=a.wrap(s.bioLines(d)[1]..'. '..s.bioLines(d)[3]..'.',208,444,22,2)+4
local cf=a8.vetText(d)if cf then a.bold(16,c,cf,448,18);c=c+26 end
for X,ce in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,ce[1],448,18);c=a.wrap(ce[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#a8.life,1,-1 do
local g=a8.life[j]if c>500 then break end
a.bold(16,c,tostring(g[2]),56,18)c=a.wrapAt(g[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('öhBLÍw^á~'),function()a.open('life',1)end)a.btn(8,612,228,54,b('Ğ˜H+L ø&'),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)
end
h.dock()end
local function cy()h.topBar(false)local d=a.person
a.bold(16,84,b('ş'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local au={}n.emit('deal_cards',au)local m,y=a.pager(644,#au,7)for e=m,y do
local c=124+(e-m)*73
a.card(8,c,464,67,au[e][2])local X,bp=au[e][1]:gsub('[^\128-\191]','')if bp>40 then a.wrap(au[e][1],c+10,416,22,2)else a.text(20,c+21,au[e][1],416,20)end
a.bold(446,c+18,'â€º',22,28)end
h.dock()end
local a6={rent={'ı'},jobs={'Ğ '},clinic={'Ğ‘ø'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function cU(e)if a6[e]then return b(a6[e][1],a6[e][2])end
local T=tonumber(tostring(e):match('^item_(%d+)$'))local x=T and a.Items and a.Items.def(T)return x and b(x[2],x[3])or tostring(e)end
local function c1(w)local bL,bt=a.logbook or{},t.pageSize
local bs=(a.logPages or 0)*bt
local ab=bs+#bL-w+1
if ab>bs then return bL[ab-bs]end
local aX=z((ab-1)/bt)+1
if h.arch.n~=aX or h.arch.g~=a.gid then h.arch={n=aX,g=a.gid,e=t.readArchivePage('lg',aX)}end
return h.arch.e[ab-(aX-1)*bt]or'â€”'end
local function cE()
h.topBar(false)a.bold(16,84,b('ş'),448,24)a.tabs({b('Ğ¥'),b('úÍEÎ'),b('Ğ—'),b('Ğ“')})if a.filter==1 then
local cd=(a.logPages or 0)*t.pageSize+#(a.logbook or{})
local m,y=a.pager(646,cd,4)if cd==0 then a.text(16,230,b('tMDßSÈBäXu.'),448,20)end
for e=m,y do
local c=210+(e-m)*108
local g=c1(e)local dr,bB=g:match('^(.-) Â· (.*)$')a.text(16,c,dr or'',440,16)
a.wrap(bB or g,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local q=l.S(a.sel)or H()local bM=q and L.ensureCity(q)or{}a.bold(16,210,q and l.title(l.Cities()[q])or l.shortPlace(a.sel),448,21)local ae={}for e in pairs(bM)do ae[#ae+1]=tostring(e)end
table.sort(ae)local m,y=a.pager(646,#ae,5)for e=m,y do
local Z=bM[ae[e]]local c=242+(e-m)*80
local bG=(a.elapsed or 0)-(Z.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cU(ae[e])..': '..Z.val,440,19)a.text(18,c+42,Z.src..' Â· '..(bG<=0 and b('')or bG..b('K.^Z'))..(L.isStale(Z,ae[e]=='jobs'and'vacancy'or'price')and b('WiXLUFh')or''),440,17)
end
if#ae==0 then a.wrap(b('Ğ¢ÆBeUDOGÀEÌuLŞoËæÇWIEoVõÎLJ ÙoVíO.'),250,444,26)end
elseif a.filter==4 then
local aA=a.Press.issues
if#aA==0 then a.wrap(b('ì ÿÁÈRÙJ íOG÷óğPËÖoÔAÉhøsûĞœæH â†’ Ğ“Oî'),230,444,26)end
for j=#aA,1,-1 do
local c=210+(#aA-j)*72
a.card(8,c,464,66,function()a.Press.view=aA[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aA[j].n),440,19)a.text(18,c+37,a.Press.headline(aA[j]),440,17)end
else
local u={}for X,v in ipairs(L.contacts)do u[#u+1]=v end
table.sort(u,function(f,c)if f.trust==c.trust then return f.id<c.id end;return f.trust>c.trust end)
local m,y=a.pager(646,#u,5)if#u==0 then a.wrap(b('Ğ—=YRMDOGÄUÌA ûĞœæH â†’ Ğ›õî'),230,444,26)end
for e=m,y do
local v=u[e];local c=210+(e-m)*86
local i=l.Cities()[v.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,v)a.bold(84,c+8,v.name,240,20)a.text(84,c+34,v.role..' Â· '..(i and l.title(i)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(v.trust)or'')..' Â· '..v.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,z(126*D(v.trust,0,100)/100),8)
end
end
h.dock()end
function h.walkTo(_)local d,as=a.person,a.Week
n.tx(function()local aW,Y={},_
while Y and Y~=a.hero do aW[#aW+1]=Y;Y=l.routeParent(Y)end
local af=as.newLedger(d)local aw=(a.hour or 8)*60+(a.minute or 0)
local aq
for C=#aW,1,-1 do
a.pause(2)local br=aW[C]local v=a.cost(a.hero,br,a.boat)or 8
local g=s.stepEnergy(d,v)local aV=E(10,v*12)local ah=0
while d.alive and(d.energy-g<n.cfg.energyStop or aw+aV>22*60)do
if ah>=2 then aq=b('÷L×K&ÏDOGù= [LğÜ&ÆB.');break end
ah=ah+1
if(d.rations or 0)>0 and d.satiety<60 then d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end
as.passNight(af,not H()and(d.tent and'tent'or'open')or nil)aw=8*60
if(d.illness or 0)>=2 then aq=b('ìBzJAwE.');break end
if(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)then aq=af.stopReason or b('À+Jğ]N.');break end
end
if aq or not d.alive then break end
d.energy=E(0,d.energy-g)aw=aw+aV
a.hour,a.minute=z(aw/60),aw%60
a.hero=br
if a.Items then a.Items.onHexEnter(br)end
end
if not d.alive and(d.deathCause==nil or d.deathCause=='exhaustion')then d.deathCause='road'end
a.sel,a.center=a.hero,a.hero
l.updateRoutes()local v=H()if v then L.onArrive(v);t.swapActiveTown(v)end
if a.Story then a.Story.check()end
bm()if af.daysLived>0 or aq or not d.alive then
af.stopReason=aq or af.stopReason
as.afterTurn(af,af.daysLived>1 or aq~=nil)elseif a.Story and a.Story.pending then a.screen='story'end
end)end
local function cR()local d=a.person
a.header(l.shortPlace(a.hero)..' â†’ '..l.shortPlace(a.sel))local aK,bN=l.routeSteps(a.sel),l.routeCost(a.sel)if a.sel==a.hero then a.wrap(b('ìjVÎu.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aK then
local b1=math.ceil(bN/5)local bj=s.stepEnergy(d,bN)local bX=E(0,d.energy-n.cfg.energyStop)local ah=E(z(E(0,(a.hour or 8)+b1-22)/14+0.99),bj>bX and 1+z((bj-bX)/60)or 0)a.bold(16,c,b('À ')..b1..b(' ')..(ah>0 and(b('qğÁ]s')..ah)or''),448,24)
a.text(16,c+36,b('Ğ£ÁdENs')..bj..b('  ')..d.energy..b('qCYs')..(d.rations or 0),448,18)c=c+70
if ah>0 then
c=a.wrap(d.tent and b('ùß@FéÁhAC~.')or b('ùß@FéÁhRİÒÈÃsÖXT,L zYpÃzFGÀ~MLJRM^ÁÚ.'),c,444,25)+6
if(d.rations or 0)<ah then c=a.wrap(b('ÀYÉfÏWßğß.'),c,444,25)+6 end
end
else
c=a.wrap(b('ÀYBõ[Èw×sOA[Gù= XMWiN,RåLJBiÁ.'),c,444,27)+10
end
local aa=a.Items
if aa and aa.lease and l.S(a.sel)~=aa.lease.cid then
c=a.wrap(b('÷ ó&ËBÑŠeO:pŞoKUéÁhÔä*Fh.'),c,444,25)+6
end
c=E(c+8,330)if aK then
a.btn(8,c,464,72,b('Ğ˜ '),function()local _=a.sel
local bZ=function()h.walkTo(_)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(_,bZ)else bZ()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if n.screens.transit then
if H()and l.S(a.sel)then a.btn(8,c,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(H()and l.S(a.sel)and 244 or 8,c,H()and l.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cH()a.header(b('Ğ§HRM@F^ MÌ'))local aJ=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'â—  'or'â—‹  ')..aJ[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀEØ M* (NrV+Oh)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;t.saveIndex()end)
a.bottom(a.go('map'))end
local function cO()a.header(a.debug and b('ıf[ (~M)')or b('tS[RÉhø'),l.shortPlace(a.sel)..' Â· '..a.stamp(0))local bO=a.current()local cj=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for k,c2 in ipairs(a.calendar())do
local f=8+(k-1)%3*155;local c=80+z((k-1)/3)*118
local r=a.heat(a.sel)-a.temps[cj][bO]+a.temps[cj][k]a.btn(f,c,152,110,nil,a.debug and function()a.date(k);l.updateRoutes();a.screen='map'end or nil)a.text(f+4,c+18,c2,144,19,true)
a.bold(f+4,c+52,(r>0 and'+'or'')..r..'Â°',144,25,true)if k==bO then a.ink(f+16,c+94,120,7)end
end
a.wrap(b('ö iEL ÅwEíİUÜOd&ÏBWğÁM^jJøQyÚ.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀEÓÉhø'),function()h.live(30)end);a.btn(244,630,228,54,b('À~DeJ'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function cI()a.header(b('Ğœõ'))
local G={{b('÷'),a.go('slots')},{b('ĞœÒLŞoVóU'),function()a.open('roster',2)end},{b('Ğ‘YïVTÇ'),a.go('keys')},{b('ı '),function()a.Guide.topic=nil;a.screen='help'end},
{b('ãNEÇ'),a.go('settings')},{b('ù '),function()a.Guide.newGame()end},{b('ì×A^áX'),function()if a.playing()then t.saveSlot(0,true)end;a.home()end},}for j,p in ipairs(G)do a.btn(8,76+(j-1)*74,464,66,p[1],p[2])end
a.text(16,606,'Life17 '..n.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cP()a.header(b('ãNEÇ'))local function a1()t.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)
a.btn(8,160,464,70,b('Ğ‘YïVTÇsHK~õ'),a.go('keys'))a.btn(8,240,464,70,b('ı: ')..(a.mapLite and b('EØWNI')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;a1()end)
a.btn(8,320,464,70,b('÷×ÉIs')..(a.noEvents and b('õ')or b('õ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷HUŞI'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('õ')or b('õ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cz()a.header(b('÷HUŞI'))local aI=a.mem()local G={{'Lua',tostring(_VERSION)},{b('ö'),n.ver},{b('À'),aI and(z(aI)..' KB')or'â€”'},
{b('À, '),a.highGC and(z(a.highGC)..' KB')or'â€”'},{b('Ğ§ÌULp'),t.ioReads..' / '..t.ioWrites},{b('ôPBIÚU'),t.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},
}for j,p in ipairs(G)do
local c=80+(j-1)*52
a.text(16,c,p[1],260,20);a.bold(280,c,p[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b('ú]ÃÓCF'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
n.reg('ui_shell',{drawFallback=bT,dock=h.dock,startLife=h.startLife,createLife=h.createLife,screens={start=bT,import11=cC,slots=cQ,roster=cN,bio=cu,
new=cJ,code=cw,creator=cx,letter=cF,map=bS,world=bS,place=cM,go_walk=cS,city_item=cv,hero=cB,deals=cy,journal=cE,
trip=cR,inspect=cD,layers=cH,season=cO,menu=cI,settings=cP,diagnostics=cz,}})
end
do
local a=n.V
local z,aT,E,D=n.math.fl,n.math.min,n.math.max,n.math.clamp
local b=a.L
local l,s,t=a.World,a.Hero,a.Store
local function ad(A)return b(A[1],A[2])end
local B={topic=nil}a.Guide=B
local bD={{{'ã×WÎBF'},{'Ğ‘åèÒğKÁ 24dENWB=İUÜO 40Gı=*LJQÿosûĞœæHüWûĞ–&Áî'},function(d)return d.housing~='none'end,'housing'},
{{'ã×ÔÃ'},{'ûĞœæHüWûôÃ*üGĞ‘PoVõõRÖÿõ:QL^ïİEõBeõÿõ.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'şÓwRÇ'},{'ãoVûùeüAPGÀ~RRe&UMW[L ó&ÁBhBç.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{'ú $50'},{'Ğ­Hpy^dzGöIBHoİ $6,Şÿf=DewEê.'},function(d)return d.cash>=50 end,nil},{{'ìÓhLJËINA ræz'},{'öPñ Y~sûĞœæHüWûĞ£ÁüGãïÔNÁLB,^ MÕBf.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'t=YÓhB õç'},{'ûĞœæHüWûĞ›õüGşÅRMÔÃ,RiKfíç,ŞSXõpAy.'},function()return#a.Know.contacts>=2 end,'place'},
{{'ìIFWIÊS Ó'},{'÷]wWZ],BWrXÉÑI,wEíGĞ¦J zA ûş~î'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function B.nextStep()for e,o in ipairs(bD)do if not o[3](a.person)then return e,o end end end
local aN={{{'÷ÊS^áF'},{'LÊHjêBÎ~T'}},{{'Ğ§H^àIÚ'},{'NEMBP,CÚ&'},{
{'öPñBEM:Ar,KfWÕEV(Ğ—)WÃEF (Ğ‘),BHF (÷),DPï (ùP)GÀPïV+Êd&ÏWÌ ÏGùPï^ÃE.'},
{'öUCFA~ÕGûı*üsÙ[L×GûĞœæHü:AÁWH iTK~FAÍEÎGûĞ“EüsÕEWU,BMGûş~ü:AÁ^áHGûşÚUüsHjVX.'},
{'Ğ ÕKVTÇArUsûşfüL ûùeüGúU æFR×^ MÕàIÚ.'},{'÷EMBjX]BYYBI@İÒ@OhG÷rMBz@APAIÿO^Z.'}}},
{{'ı Á '},{'f,De,B=,B'},{{'ıÕKXpUÜOÊy:ŞM,AIWÁGı[ÊyëäJu,^oVûşfüsEİIÃ*OBf,RN,RoLŞÁhpIAA.'},
{'ûùeüŞó@OBKÚBIGĞ•JBohÊH-HAT,ArBiQØTohLBEoAy.'},{'Ğ¢ÔÃL e^DeõËIõA ûÀ~ÚDeJü:^o^BEÙBI@İK.'},
{'Ğœhø øJY iTŞÓÊPå Mf[:^o^K.'}}},{{'÷WÃzU,BPF'},{'Hj@OLÊHByO'},{
{'Ğ‘EFAIÿO H&YB:RèÒÏ 75,AQÿo 60,^jJøV24G÷=İUÜOİ 32w 56.'},{'ùPïBUÜõËÖÆ,C,KÅLİG÷d&ÆçDP@çÊÿVÃzOBPøL êÕ.'},
{'Ğ£PF iT:İB*ENWÃzUWI^ÔÃÌW@+WSX[L NGĞ¢Æ +^ÍRMZA ûĞ“EüWûĞ—ÕEî'},
{'ôAÍŞÖoQisÁVÃzUB=á~ iáGtzBP× iTŞÕÓ ópB]S rÁM.'}}},{{'ôÃ*LjÁ'},{'MÔNÁ X@'},{
{'Ğ•FŞØÔÃ*WÎDÆ ÅÇ,LÉØBKXiGt MÕAM^TWßSADV@*OGöÍEÎWÎK~CXWáÿBIÿõ.'},
{'Ğ–X@VINÁB^ïYGĞ§PåCÅÉhø^àIVûôÃ*üRohèTM ûtïÏUî'},{'ôADeõ^ÔÃVP ÅTKXLK~õ S ÅMç:QIø,KT,RE,KO&,Ş]MWM,İÁGĞ¢+ åKõKf,^ïLB~GúÔÃÌRHAç=õ,LÈA[wE.'},
{'öoJWÜUNL ÁäÇ ÖA rR MÌ:ËIÌBYEF,BeoVZjØXFõL HJ]GöIäWÜNIWrÁÒLBe@ÌJËåõABÁ~.'},
{'Ğ¢Á~ÔÃ*QyÚGĞ˜fI,B=føL^á&UMR~õAëÜEÇs*CrçL =YN@.'},{'ãBAÔViTdFÊNÆLJdIFGĞ­HËIõA ûş~üWû÷î'}}},
{{'ş  '},{'Y=WáNÇ,BT'},{{'şRÙõÍHïLJBE^B]ÁjáNGöÛ+ËBç rOWVÙñW Vñ,LB[ÁVJUVY=.'},
{'À~ÍE[sûĞœæHüWûÀ~üGão^ õÃV[ULJjyH,LAURohAÁWHBD iTBÎ~F.'},{'Ğ§ÉíLJp] iTËÙÓLÔÃ*FW iT ÙÓRBTLRNEÓB]Á.'},
{'÷ERäÇ:KÁïVÛLŞ[õ,wEéÖAr.'}}},{{'÷Á '},{'~ÁWÜíWZ]'},{
{'ãUÌB ~Mp $200:QDVrOÔÃäGôADeõp@ÌsH@WMWø=.'},{'ĞœNPYL Ñ„+DTÔrÏUVSE[GödíH øfrKDVõ,AdeTÍEVIÔÃäÉØGtiíõQI=L Ñ„&Ò.'},
{'Ğ—[UKJh^ øLJİÎGıÕËIõ^=ßULQÃÅÕ@UWÕéNI@õğï.'},{'ı[ øÖd&ÏK,DfjIõÿGú VIÃ*O,RMËAİÑŠåÎG÷éJd&V$250ADeõÍEdPÁÊOPFLd&Ï.'}}},
{{'ş'},{'M*WO,C~M'},{{'ã MÌ^o^ÍEL ûĞœÅüGÀYLRÊyLdEN,ğõAC~GĞ‘OLRMdNr.'},
{'ÀPeK&ÚwESAoK@-+CML zMN].'},{'Ğ£J^ÕSsY=B[KÅWIÃRPOGúdPAA~VûôÃ*î'}}},
{{'ôoLLÒ'},{'EfWUWÃ'},{{'ûĞ“EüWûôoüGúKõÔÃ*,LÒ,BÎÇLdGıjEfİÒ@OQTjULA=ø×.'},
{'Ğ¥IPNÙRUÜõ rUEYÔAKf,ğDVÃ&Vß^ +İ^á&TG÷~LËTJ]FjÖBÍ[çLdzñç.'},
{'Ğ¨Bä*õhKAy:jL XYFByõİRJø,QUİİML^ÎU,B~@AÍEV@OLKT.'},
{'ûş~ü:wMRIÃHWÃWÃLdAR@zGĞ§ ÏBIOWÌd&VZ~.'}}},{{'÷ø=L íNEJ'},{'æUWÅ,B~@'},{
{'ûş~üWûĞœMüG÷äñÌWrOÅÌLËNÌG÷=á~LIõAK]VZÉX,RÑHCPõÔÃDVEÌ.'},{'öHEëøPA H VSEVZÉhøR×ÈKÁDKf,DB~ïGÀFÍEÕp 70KÚBä*õh íNEç,LpDCrç.'}}},
{{'ÄeULd'},{'MÑ„,BOWø,Aõ*'},{{'ĞøRÙõAd&ÍE[,RêR ÌzÑ„ÛGÀPeRÙYBÑŠåoVp]:d@OWH æF H&YËæMG÷]p] HViTËN^d.'},
{'ıÑ„,C+ÜPMWSNUøWÇTWíO,L]L Ñ„PÜGôADeõËIõWHCeXÓGĞ£í[JAÙÍE[,L õL.'},
{'öÙÉfOh MÉhøGĞ•SRMOKf,ŞeÁÆpBHY.'}}},{{'Ğ¥@L [U'},{'ÑŠzUWÑ*óWíO'},{
{'úÑŠzULC~ÍE[RM@õQTL H êGĞ§HÈŞ[Áh,Ş[ÁLJÈŞ[Á Ö:^o^ [UWûı ÖÛî'},{'Ğ¥ÛËBç^@OBGĞ£ÆL^ä*Æ EAoéPÛõ øf,QØ&ÆVHõhAzõGĞ£S]ÒLBIK~õÊXMBS]ä.'},
{'ÀØLÍEM é=zoÍE,QÈÍ]BÉÑEGöZLÔÈŞ[õhGãÉæHjHSÊPåDeõéÖoğïÊX.'},
{'ãB]ÁjáNBEVHjSTGĞ›õÃAV[UKJh^à*óLë=srHIAU,QÑ„ËÏWó&ÁRèÒÏ.'},
{'Ğ–=JNCOQAy ÖEÏLJCXÖGĞ§NTSDVÙÓ:QAV=OAuÍE.'}}},{{'Ğ£JøLpY'},{'IoJW[WõÜ'},{
{'öQyTÍEViQIÓGú[FëÏÁKÏzWß zÓ ÁIGĞ‘åyTFÍE[A=ABeUQDÁ.'},
{'ĞœTLBisMÜÆWówÜ,^ÁWIÆGĞ¢+ÍE[RAçK~õAyëEÁjJøGĞ A MÕBIÚB].'},
{'Ğ¢õBHÈAåÎGúÁTSAåAdJõ,LËÖoQ * ê.'}}},{{'Ğ‘eLBEÇ'},{'ÅÆ,wE,CX×Æ'},{
{'úd[CO íOGÀ+eOBIWoVÅÆs*DÆ ÅÇW øfLÔÃ*KÅGòEİNI@õÉhøç.'},
{'öJÇBEÇÉfõ Msr&W,CX×=WÜWÜ*WÑEEWiÛfWZeU,QP@H+GĞ˜Ce~íOÊXBLfWBEKfíçLB=ç.'}}},
{{'Ğ›õ  '},{'ÅWõÃ,KO'},{{'şPVINÁİANrLRiÿL *OWæJQÊXVZF.'},{'÷ ÌWHAdJWiTBÑŠFhL êUFhGşODÆArLKfWZHQLDŞÕoALH+õ.'}}},
{{'òELÉÑ'},{'ïÃÒWM=,AÇ'},{{'Ğ§HB*FÉÑE,DÆ ÌØ,LNTFLRS[B*GtHjAydõO,BEMLQÕrU:DV22%BUÜõ.'},
{'ĞœÑ iOBÚN,CPfNLRNEÓR×AÁGĞ›õpç=õWßS JJu.'},{'ĞœÑL^á&URJødPÈA[WB^@OË:QT @oQTSëP*,KÅSÉXLCÇGĞ§NÆRÁBOzG÷=á~Ô=Ì.'}}},
{{'ôÆÍE['},{'ÃíWeÆ,Q~ï'},{{'Ğ£ÔTB]L=,wØHLRÕGĞ¦fÈA[ :d@OWHéSEdíßGûÀ~üWû÷YüRMAV[URÔ=.'},
{'ödíHÔVwEêWÉíÆLR&ÆK~Ş[õd&Ï.'},{'t&Æ øLéÁB*]AdeTÔVX rêGĞ AféËÃVØGşX iTCPå×.'},
{'ãá&URJøp fe&ÆëPK~OQ~ï rêWÑRS[éÒ@OGĞ§PåÊOVS[éÁğï^á&U.'}}},
{{'ıTÇLBIÚU'},{'ÃYïVTÇWßÇ'},{{'Ğ‘YïèTM iT^=ÓB]Á:Kf,DeõWhø,Qe,A~ÙGûĞœfõüWûĞ‘YïVTÇî'},
{'Ğ˜IBIñOhBÜRVMÕSKñGĞ¨æF ßDÆWHKPFÈY&Y óÚ.'},{'Ğ“EB[õQÔL IñA ûù] óUüGúU E iTŞÓÔÆVóU.'}}},
}local function cA()local i=B.topic and aN[B.topic]if not i then
a.header(b('ı '))local w=#aN
for e,x in ipairs(aN)do
local f,c=8+(e-1)%2*234,72+z((e-1)/2)*68
a.card(f,c,e==w and w%2==1 and 464 or 230,64,function()B.topic=e end)
a.bold(f+12,c+7,ad(x[1]),e==w and 440 or 210,19);a.text(f+12,c+35,ad(x[2]),e==w and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(ad(i[1]))local c=80
if i[3]then for X,o in ipairs(i[3])do c=a.wrap(ad(o),c,444,26)+16 end
else
local b4=a.playing()and a.person.alive
local P=b4 and B.nextStep()local bz=0
for e,o in ipairs(bD)do
local bQ=b4 and o[3](a.person)a.box(14,c+2,20,20);if bQ then a.ink(18,c+6,12,12)end
a.bold(46,c,ad(o[1]),420,20)if not bQ and bz<4 then bz=bz+1;c=a.wrapAt(ad(o[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==P and o[4]and n.screens[o[4]]then a.btn(46,c,240,42,b('À'),function()B.topic=nil;if o[4]=='place'then a.open('place',3)else a.open(o[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ö '),function()B.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ş'),function()B.topic=B.topic%#aN+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function B.newGame()a.draft='';a.candidate=nil;a.originPick=1;B.hid=nil;a.screen='pick'end
local function cL()
local C=t.loadIndex()a.header(b('ıdÎ Ó?'))local u={}for az=1,C.nextHid do u[#u+1]=C.heroes[az]end
if#u==0 then a.wrap(b('Ğ—Îu óA EG÷[ÌCP]S:LWJø,BTNGúBIUh,L^ä=FL iTBY&YjST óÚ.'),90,444,28)end
local aB
a.Face.coarse=#u>5
for e,r in ipairs(u)do
if e>8 then break end
local f,c=8+(e-1)%2*234,68+z((e-1)/2)*116
if B.hid==r.hid then aB=r end
a.card(f,c,230,110,function()B.hid=r.hid end)if B.hid==r.hid then a.box(f+3,c+3,224,104);a.box(f+4,c+4,222,102)end
a.Face.draw(f+8,c+18,0.76,r.note and r.note:find('%.')and r.note or a.Face.of(r),r.age)local cV,c0=r.name:match('^(%S+)%s*(.*)$')a.bold(f+92,c+14,cV or r.name,132,19);a.text(f+92,c+38,c0 or'',132,18)a.text(f+92,c+64,a.years(r.age),132,17)local bK,w=1,0;for N=1,6 do if r.stats[N]>w then bK,w=N,r.stats[N]end end
a.text(f+92,c+85,s.statNames()[bK]..' '..w,134,15)end
a.Face.coarse=nil
local function b5()a.candidate=t.loadHeroTemplate(aB.hid);return a.candidate end
if aB then
a.btn(8,540,464,66,b('Ğ˜: ')..aB.name,function()b5();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()b5();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),aB.name..b('LßOLBMGãáVóUQØÛh.'),function()t.deleteHeroTemplate(aB.hid);B.hid=nil end,b('Ğ£'))
end)elseif#u>0 then a.text(16,560,b('ão^ E.'),448,20,true)end
a.btn(8,670,228,50,b('÷ '),function()if#u>=t.maxHeroes then a.err=b('ĞœNd&ÏDO:jPoVYS-U.');return end
s.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀPïANrÆ'),function()s.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ù'),a.go(a.playing()and'menu'or'start'))end
local function a2(w)return function()a.UI.live(w)end end
local aC={{'page',{'Ğ›ØFBIUø'}},{'day',{'ÀEÓKf'},a2(1)},{'week',{'ÀEÓDeõ'},a2(7)},{'month',{'ÀEÓÉhø'},a2(30)},{'rest',{'şfİdåBf'},function()if a.Week.pendingAny()then return a2(1)()end;local af;n.tx(function()a.Week.restDay()end);a.err=b('ìÖT:ËËJu.')end},
{'eat',{'t[Fq $2'},function()local d=a.person
if l.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b('ö .')elseif a.Week.spend(45)then n.tx(function()d.cash=d.cash-2;d.satiety=aT(100,d.satiety+42)end);a.err=b('t[JG÷HF ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b('ùODBHX],DCM.')end
end},{'back',{'ù'},function()a.back()end},{'save',{'÷IUFLÅ'},function()if t.saveSlot(0,true)then a.err=b('÷.')end end},
{'map',{'ı'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ş'},function()a.open('deals',1)end},{'body',{'Ğ—ÕEL +'},function()a.screen='body'end},
{'plan',{'À~ÍE['},function()local v=l.S(a.hero);if v then a.Town.show(v)else a.err=b('ìÈAÍEÎ.')end end},{'none',{'ù'},function()end},}a.keys={up=1,down=1,page=true}B.ACT=aC
function B.press(e)
local m=aC[a.keys[e]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function cG()a.header(b('Ğ‘YïVTÇ'),b('ïPoVTÙ,RHKN'))
B.key=B.key or'up'for j,e in ipairs({'up','down'})do
local f=8+(j-1)*236
a.btn(f,74,228,70,'',function()B.key=e end)a.bold(f+8,82,e=='up'and b('ö')or b('ù'),212,19,true)a.text(f+8,110,ad(aC[a.keys[e]][2]),212,16,true)if B.key==e then a.ink(f+8,134,212,5)end
end
local b_=math.ceil(#aC/2)for j,m in ipairs(aC)do
local f,c=8+(j>b_ and 236 or 0),154+(j-1)%b_*52
a.btn(f,c,228,46,'',function()a.keys[B.key]=j;a.sideOff=false;t.saveIndex()end)a.text(f+8,c+14,(a.keys[B.key]==j and'â— 'or'')..ad(m[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷=á~ JØFWæJ æFBIUø'),function()a.keys.page=not a.keys.page;t.saveIndex()end)a.wrap(b('öAEDñ =o û[ü,APñ ûOî'),642,444,21,1)
a.bottom(a.go('menu'))end
n.reg('guide',{screens={help=cA,pick=cL,keys=cG}})
end
local a=n.V
local z,R,E,W,D=n.math.fl,n.math.abs,n.math.max,n.math.round,n.math.clamp
local b=a.L
function a.stop()local k=a.task
a.task=nil
if k and k.building then
a.report={peak=k.peak,slow=k.slow,auto=k.auto,taps=k.taps,code=a.seed}
end
if k and k.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(aO)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(aO and 3 or 1)if a.paints>=12 or(aO and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(aO)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if aO or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(k)if k.pending or k.ticking then return end
if ctx and ctx.after and not k.tryTick then
k.pending=true
local ai,bv,g=pcall(function()return ctx:after(25,function()if a.task==k and k.pending then k.pending=false;k.auto=k.auto+1;a.step()end
end)end)if ai and bv~=false and not g then return end
k.pending=false
end
if ctx and ctx.set_tick then
local ai,bv,g=pcall(ctx.set_tick,ctx,50)k.ticking=ai and bv~=false and not g
end
end
function a.tidy()local I=a.mem()if not I or I<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or I else a.gcBase=1e9 end
end
function a.step(b7)local k=a.task
if not k then return end
k.started=a.now();k.left=b7 and 220 or 110
local ai,b9=coroutine.resume(k.co)local P=a.now()k.slow=E(k.slow,P-k.started)local aI=a.mem()if aI then k.peak=E(aI,k.peak or 0);a.tidy()end
if not ai or coroutine.status(k.co)=='dead'then
a.stop()if not ai then
a.failure=tostring(b9);a.resetHits()elseif not k.loading then
a.autosave(k.from~=a.screen)end
a.repaint(k.from~=a.screen)return b9
end
a.schedule(k)if b7 or(not k.pending and not k.ticking)or(P-k.paint>=350)then
k.paint=P
a.repaint()end
return true
end
function a.run(U,b6)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local bY=a.screen
local p=U()if not b6 then a.autosave(bY~=a.screen)end
a.repaint(bY~=a.screen)return p
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(U),phase=1,loading=b6,auto=0,taps=0,slow=0}return a.step()end
function a.busy(ay)a.g=ay;ay:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local k=a.task
if a.failure then
a.header(b('úMËÚU'))
a.wrap(tostring(a.failure),110)a.text(16,620,b('ıUÌuàI=KËÖ[AÉfõ'),448,20,true)return
end
local cp={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local co={}if not k.building and a.person then
local d=a.person
a.bold(16,150,a.cancel and b('úØ=J@õâ€¦')or b('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b('ş'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b('Ğ—'),d.health or 0,100)a.bar(346,b('Ğ‘'),d.energy or 0,100)
a.bar(388,b('÷'),d.satiety or 0,100)a.bar(430,b('À'),100-(d.stress or 0),100)a.btn(40,560,400,76,b('úØTÓ'))a.text(16,650,b('J õdY@èTM'),448,17,true)return
end
a.header('Life17  '..n.ver)
a.text(10,200,k.building and b('÷[UVçI')or b('Ğ Á '),460,30,true)a.text(12,285,(a.ru and cp or co)[k.phase]or'...',456,23,true)for e=1,10 do
local f=35+41*(e-1)if e<=(k.phase or 1)then a.ink(f,350,36,18)else a.box(f,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cm={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}local aM={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,
confirm=1,bio_end=1,prison=1,story=1,world_event=1,scene=1,heir=1}local aE={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}local cq={press=1,jobs=1,transit=1,edu_law=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}
function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
n.screens.confirm=function()local x=a.dlg
if not x then a.screen=a.playing()and'place'or'start';return end
a.header(x.title)
local c=a.wrap(x.text,120,444,28)c=E(c+30,320)a.btn(8,c,464,76,x.yes or b('ş'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b('ú'),function()a.dialogAnswer(false)end)a.text(16,c+186,b('Ğ‘YïVTÇsâ–¼KWâ–²İ='),448,17,true)
end
local cl={prison=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}
local function cX(o)if cl[o]or not a.inGame or not a.person then return nil end
if not a.person.alive then return n.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Runs and a.Runs.locked()then return'run'end
end
local function cK()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cX(a.screen)or a.screen
local o=a.screen
a.frameOn=(not cm[o]and a.playing())or nil
a.frameModal=aM[o]~=nil or o=='run'and a.Runs.locked()
a.frameTabs=cq[o]~=nil
local U=n.screens[o]if U then
U()elseif n.mods.ui_shell and n.mods.ui_shell.drawFallback then
n.mods.ui_shell.drawFallback()else
a.header('Life17  '..n.ver)a.info(2,b('Ğ­IDVZÅfs')..tostring(o))
a.bottom(a.go('start'))end
if a.screen~=o then return false end
a.oy=0
if a.frameOn and not a.frameModal and n.mods.ui_shell then n.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=aE[o]and o~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bR()for X=1,4 do if cK()then return end end
end
a.redraw=bR
function a.back()local g=a.nav[#a.nav]if g then a.screen=g[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function df(al,at,aG)local o=a.screen
local cg=a.navFilter
a.navFilter=nil
if o==al or o=='confirm'then return end
for e=#a.nav,1,-1 do
local g=a.nav[e]if g[1]==o then
for k=#a.nav,e,-1 do a.nav[k]=nil end
if not cg and a.filter==at then a.filter,a.page=g[2],g[3]end
if aE[o]then a.nav={}end
return
end
end
if aE[o]then a.nav={}elseif not aM[al]then a.nav[#a.nav+1]={al,at,aG}end
if not cg and a.filter==at then a.filter=1 end
if a.page==aG then a.page=1 end
end
local function S(U)local al,at,aG=a.screen,a.filter,a.page
if al=='confirm'and a.dlg then al,at,aG=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local p=U()df(al,at,aG)return p
end
a.act=S
local function b0(e)local am=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aM[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aE[a.screen]then return false end
a.back()return true
end
if am==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(am==1);return true end
if not aM[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(am==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=D((a.page or 1)+am,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local w=(a.filter-1+am)%a.tabCount+1
if a.tabActions and a.tabActions[w]then a.tabActions[w]()else a.filter=w;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aP=a.World.Cities()local Y=a.World.S(a.sel)or(am==1 and 0 or#aP+1)for X=1,#aP do
Y=(Y-1+am)%#aP+1
local j=aP[Y]and a.World.cityHex and a.World.cityHex(Y)if j then a.sel,a.center,a.layerKey=j,j,nil;return true end
end
return true
end
return false
end
local bh,bi
local function bl(g)local f,c=g.x or 0,g.y or 0
if g.phase=='down'then bh,bi=f,c;return true end
if g.phase~='up'then return true end
a.err=nil
local K,A=f-(bh or g.down_x or f),c-(bi or g.down_y or c)bh,bi=nil,nil
if R(K)+R(A)>30 and a.screen=='map'and a.World then
local m,y=a.World.xy(a.center)if R(K)>=R(A)and R(K)<40 then K=K<0 and-80 or 80 end
a.center=1+D(D(m,2,a.cols-3)-W(K/80),2,a.cols-3)+a.cols*D(D(y,3,a.rows-4)-W(A/69),3,a.rows-4)a.layerKey=nil
return true
end
if R(K)+R(A)>90 and(a.pageMax or 1)>1 then
local x=(R(K)>R(A)and K or A)<0 and 1 or-1
a.page=D((a.page or 1)+x,1,a.pageMax)return true
end
for j=1,a.hitCount do
local r=a.hits[j]if f>=r[1]and c>=r[2]and f<r[1]+r[3]and c<r[2]+r[4]then
r[5](f,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bu=a.tiles[e]local bA,dm,dg=bu&0x1FF,(bu>>9)&0x3FF,(bu>>19)&0xFFF
local bc,bI=R(f-bA),R(c-dm)if(a.screen=='world'and bc<=230/a.cols and bI<=226/a.rows)or(a.screen=='map'and bc<=40 and bI<=46-bc*23/40)then
a.sel=dg
if a.screen=='world'or bA<36 or bA>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cb,b3,bo={},nil,-1000
local function c_(g)local aY=g.phase or g.state
if aY==nil or aY=='down'or aY=='press'then cb[g.key or'']=true
elseif aY~='up'or cb[g.key or'']then return false end
local P=a.now()if P>0 and g.key==b3 and P-bo<250 and P>=bo then return false end
b3,bo=g.key,P
return true
end
function on_load(v)ctx=v or ctx;a.home()end
function on_tick(v)ctx=v or ctx;local k=a.task;if k and k.ticking then k.auto=k.auto+1;a.step()end end
function on_resume(v)ctx=v or ctx;if a.task then a.step()end end
function on_draw(v,ay)ctx=v or ctx
if a.task or a.failure then a.busy(ay);return end
a.g=ay
local ai,g=pcall(bR)a.oy,a.frameOn=0,nil
a.mem()if not ai then
a.resetHits();ay:clear(0)a.text(14,12,b('úMàI=s')..tostring(a.screen),450,22)
a.wrap(tostring(g),80,440,24)a.btn(8,500,464,70,b('ù '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local function bW(p)if a.swapTo then local dj=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dj);return p end
if p and a.World and a.playing()then a.World.prepare()end
return p
end
function on_input(v,g)ctx=v or ctx
local aH=g.type=='key'if aH and not c_(g)then return true end
if a.failure then
if aH or g.phase=='up'then a.home()end
return true
end
if a.task then
if aH or(g.type=='pointer'and g.phase=='up')then
local k=a.task
local c=g.y or 0
if aH or(k.building and c>=706)or(not k.building and c>=545 and c<700)then
if k.building then a.home()else a.cancel=true;a.step(true)end
else
k.taps=k.taps+1;a.step(true)end
end
return true
end
if aH then
local c7=aE[a.screen]and a.screen~='world'
if g.key=='back'and c7 then a.err=nil;return false end
return a.run(function()return bW(S(function()return b0(g.key)end))end,false)end
if g.type~='pointer'then return false end
if g.phase~='up'then return bl(g)end
return a.run(function()return bW(S(function()return bl(g)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=n;n.handlePointer=bl;n.handleKey=b0 end
