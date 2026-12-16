local m=L17
do
local a=m.V
local A,M,bh,D,aj,C=m.math.fl,m.math.abs,m.math.min,m.math.max,m.math.round,m.math.clamp
local b=a.L
local k,al,J,r,s=a.World,a.Civic,a.Know,a.Hero,a.Store
local f={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=f
local function H()return k.S(a.hero)end
local function bc()a.screen=H()and'place'or'map'end
function f.topBar(cS)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for i=0,2 do a.ink(15,46+i*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b(false,'Menu'))
local b6=a.weekday()a.bold(68,39,a.weekdays()[b6],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b(false,'Calendar'))if cS and a.sel~=a.hero and k.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b(false,'Set off'),138,19,true)
elseif a.Week then
local bu=a.Jobs and a.Jobs.current
local q,x=b(false,'Shift'),b(false,'ahead')if a.Trip and a.Trip.away()then q,x=b(false,'Away'),b(false,'week plan')elseif a.Runs and a.Runs.away()then q,x=b(false,'On a run'),b(false,'the way home')
elseif not bu then q,x=b(false,'No job'),b(false,'week plan')elseif b6>5 then q,x=b(false,'Day off'),b(false,'week plan')elseif bu.lastShiftDay==a.elapsed then x=b(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,q,122,18);a.text(208,58,x,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b(false,'Week plan'))end
f.skips(77)end
function f.live(z)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then f.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(z)
end
function f.resume()local S=f.from
f.from=nil
if S and m.screens[S[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=S[1],S[2],S[3],true
else a.screen=H()and'place'or'map'end
end
local cb={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aD,g,c)local w=cb[aD]if not w then return end
g,c=aj(g)-w[1],aj(c+a.oy)-w[2]for bs in w[3]:gmatch('%S+')do
local l={bs:byte(1,-1)}for e=1,#l do l[e]=l[e]-(l[e]>92 and 41 or 40)+(e%2==1 and g or c)end
if#l==4 then a.g:line(l[1],l[2],l[3],l[4])else a.g:polyline(l)end
end
end
function f.dock()local bo=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}local bp={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for i=1,5 do
local g=(i-1)*96
local bw=(a.screen==bp[i])or(i==1 and a.screen=='world')a.hit(g,706,96,94,function()a.open(bp[i],1);a.layerKey=nil end,bo[i])if bw then a.ink(g+8,706,80,6)end
a.pic(i==3 and a.person and a.person.sex==2 and'lady'or bp[i],g+48,743)
if bw then a.bold(g,774,bo[i],96,16,true)else a.text(g,774,bo[i],96,16,true)end
end
end
function f.skips(v)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,v-35)for i,z in ipairs({1,7})do
local g=352+(i-1)*64
a.ink(g,35,2,v-35)a.hit(g,35,64,v-35,function()f.live(z)end,i==1 and b(false,'Day')or b(false,'Week'))local T=A((35+v)/2)-9
for e=1,i do
local Q,l=g+33-i*7+(e-1)*13,{}for p=0,10 do local bs=1+bh(p,10-p)*2;local bd,h=Q,Q+bs;if p%2==1 then bd,h=h,bd end;l[#l+1]=bd;l[#l+1]=T-6+p;l[#l+1]=h;l[#l+1]=T-6+p end
a.g:polyline(l)end
a.bold(g+2,T+8,i==1 and b(false,'Day')or b(false,'Week'),61,15,true)end
return true
end
local function bL()local B=s and s.loadIndex()a.header('LIFE 17   /   '..m.ver)a.icon(240,160,2)a.bold(8,258,b(false,'Life Simulator'),464,29,true)
local aM=B and B.slots[B.lastSlot or 0]local c=308
if aM then
a.btn(8,c,464,76,b(false,'Continue: ')..aM.heroName..' · '..aM.dateStr,function()s.loadSlot(aM.sid)end)c=c+86
end
a.btn(8,c,464,70,b(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,m.cfg.defaultStartYear or 1932,''a.candidate=nil;r.reroll()local a0=a.Story
a.originPick=a0 and(1+A(a.now()/7)%#a0.ORIGINS)or 1
a.screen=a0 and'origin'or'creator'
end)a.btn(8,c+148,228,62,b(false,'Saves'),a.go('slots'))a.btn(244,c+148,228,62,b(false,'Worlds and lives'),function()a.open('roster',2)end)if B and B.hasLegacy11 then
a.btn(8,c+218,464,56,b(false,'Import 1.1 save (#')..tostring(B.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,228,64,a.ru and'English'or'Русский',a.otherLang)a.btn(244,722,228,64,b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function cn()a.header(b(false,'A world from 1.1'))
a.wrap(b(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,b(false,'Live in this world'),function()s.importLegacy11(true,1)end)
a.btn(8,328,464,72,b(false,'Open as an atlas'),function()s.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cB()local B=s.loadIndex()a.header(b(false,'Saves'))local a2=a.playing()for K=0,5 do
local c=70+K*100
local n=B.slots[K]a.card(8,c,464,94)a.bold(18,c+8,K==0 and b(false,'Auto')or(b(false,'Slot ')..K),130,18)if n then
a.bold(150,c+8,n.heroName..' · '..a.dollars(n.money),310,18)a.text(18,c+32,n.dateStr..' · '..n.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if n then
a.btn(14,c+54,148,36,b(false,'Open'),function()if K~=0 and B.slots[0]then
a.confirm(b(false,'Open slot ')..K..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()s.loadSlot(K)end,b(false,'Open'))
else s.loadSlot(K)end
end)end
if a2 and K>0 then
a.btn(n and 166 or 14,c+54,148,36,b(false,'Save'),function()local function aU()if s.saveSlot(K,true)then a.err=b(false,'Saved to slot ')..K..'.'end end
if n then a.confirm(b(false,'Overwrite slot ')..K..'?',n.heroName..', '..n.dateStr..b(false,'. This save will be lost.'),aU,b(false,'Overwrite'))else aU()end
end)end
if n and(K>0 or not a2)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),n.heroName..', '..n.dateStr..b(false,'. It cannot be restored.'),function()s.deleteSlot(K)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(a2 and'menu'or'start'))end
local function cy()local B=s.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local t={}if a.filter==1 then for at=1,B.nextHid do t[#t+1]=B.heroes[at]end
elseif a.filter==2 then for c7=1,B.nextWid do t[#t+1]=B.worlds[c7]end
else for i=#B.bios,1,-1 do t[#t+1]=B.bios[i]end end
local q,x=a.pager(640,#t,5)if#t==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for e=q,x do
local h=t[e]local c=212+(e-q)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,h.name..', '..h.age,250,20)a.text(18,c+42,table.concat(h.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=s.loadHeroTemplate(h.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),h.name..b(false,' will leave the library. Lives already started are kept.'),function()s.deleteHeroTemplate(h.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,h.label..'  ·  '..h.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..h.nations..' · '..b(false,'size ')..h.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(h.seed);a.pending=h.sizeId;a.mode=h.profile
a.nn=h.nations;a.nd=h.density;a.pendingChance=h.chance;a.start=h.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,h.name..' ('..h.years..')',440,20)a.text(18,c+42,h.epitaph,440,18)a.hit(8,c,464,76,function()f.bio=h.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cg()local c2=f.bio and s.readCompletedBio(f.bio)a.header(b(false,'A finished life'))a.wrap(c2 or b(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local function cu()a.draft=a.draft or''a.mode=a.mode or 1
a.start=C(a.start or 1932,m.cfg.minStartYear,m.cfg.maxStartYear)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
a.text(16,70,b(false,'Starting year'),200,20)for i,a6 in ipairs({-10,-1,1,10})do
local g=({8,92,304,388})[i]a.btn(g,96,84,58,(a6>0 and'+'or'')..a6,function()a.start=C(a.start+a6,m.cfg.minStartYear,m.cfg.maxStartYear)end)
end
a.bold(180,110,tostring(a.start),120,27,true)local bG=({{30,20},{40,30},{50,40},{60,50}})[a.pending or 1]a.btn(8,166,464,56,b(false,'Map: ')..({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[a.pending or 1]..' ('..bG[1]..' × '..bG[2]..')',function()
a.pending=(a.pending or 1)%4+1
end)a.btn(8,228,464,56,b(false,'Climate: ')..k.profiles()[a.mode],function()a.mode=a.mode%4+1 end)a.btn(8,290,228,56,b(false,'Countries: ')..(a.nn or 2),function()a.nn=(a.nn or 2)%6+1 end)a.btn(244,290,228,56,b(false,'Towns: ')..({[2]=b(false,'few'),[3]=b(false,'some'),[5]=b(false,'normal'),[7]=b(false,'many'),[9]=b(false,'dense')})[a.nd or 5],function()local z=a.nd or 5;a.nd=z==2 and 3 or z==9 and 2 or z+2 end)
a.text(16,362,b(false,'World code: ')..(a.draft==''and b(false,'random')or a.draft),300,20)a.btn(326,352,146,44,b(false,'Clear'),function()a.draft=''end)for e=1,10 do
local G=e%10
a.btn(8+(e-1)%5*93,402+A((e-1)/5)*58,92,56,G,function()
if#a.draft<7 then a.draft=a.draft..G end
end)end
a.wrap(b(false,'The same code always gives the same world. You may leave it.'),528,444,24)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))
a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()if not a.candidate then r.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else f.startLife()end
end)end
local function ci()
local d=a.candidate or r.reroll()local Y=r.freePoints(d)a.header(b(false,'Hero'))a.card(8,66,464,114)r.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(d.age),210,18)
a.btn(130,132,165,44,b(false,'Name'),function()f.edit=d.name;f.lat=not a.ru;f.cap=true;a.screen='letter'end)a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),r.reroll)
a.btn(160,186,148,48,b(false,'Sex'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then r.rollName(d)end end)a.btn(312,186,78,48,b(false,'-1 y'),function()d.age=C(d.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()d.age=C(d.age+1,18,65)end)
local cV=r.statNames()local bt=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}or{'how much you can carry','energy on the road and at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}
for i=1,6 do
local c=246+(i-1)*66
a.bold(14,c+6,cV[i],220,20)a.text(14,c+32,bt[i],222,16)a.btn(240,c,64,56,'-',function()d.stats[i]=D(1,d.stats[i]-1)end)a.bold(306,c+15,tostring(d.stats[i]),94,24,true)a.btn(404,c,66,56,'+',function()if Y<=0 then a.err=b(false,'No free points: lower something first.')
elseif d.stats[i]<9 then d.stats[i]=d.stats[i]+1 end
end)end
a.bold(12,656,b(false,'Free points: ')..Y,456,21,true)a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()
if Y>0 and not d.warned then d.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local at=s.saveHeroTemplate(d,a.Face.of(d))if at then a.Guide.hid=at;a.candidate=nil;a.screen='pick'end
end)end
function f.createLife()local d=a.candidate or r.reroll()local L=A(a.now())m.resetState()a.seed=tonumber(a.draft)or(1+(L*7+74219)%999983)if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+L)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
f.arch,f.walkMsg={},nil
s.newGame()a.inGame=true
k.resize(a.pending or 1)k.gen()r.spawn(d)a.candidate=nil
k.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)s.saveSlot(0,true)if a.Story and a.Story.pending then a.screen='story'end
end
local function bA()
f.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function f.startLife()local B=s.loadIndex()local n=B.slots[0]if n then
a.confirm(b(false,'Start a new life?'),n.heroName..', '..n.dateStr..b(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),bA,b(false,'Start the new one'))
else bA()end
end
local function cq()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,f.edit..'_',444,24,true)local cN=f.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local c4=f.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local by=f.cap and c4 or cN
local bn=f.lat and 1 or 2
local function a1(ap)local W,bf=f.edit:gsub('[^\128-\191]','')if bf<24 then f.edit=f.edit..ap;f.cap=(ap==' 'or ap=='-')end
end
for j=1,#by/bn do
local ap=by:sub(1+(j-1)*bn,j*bn)a.btn(6+((j-1)%7)*67,156+A((j-1)/7)*68,66,66,ap,function()a1(ap)end)
end
a.btn(8,510,102,60,f.lat and'АБВ'or'ABC',function()f.lat=not f.lat end)a.btn(114,510,96,60,f.cap and'abc'or'ABC',function()f.cap=not f.cap end)a.btn(214,510,168,60,b(false,'Space'),function()a1(' ')end)a.btn(386,510,86,60,'-',function()a1('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()f.edit='';f.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()f.edit=f.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local n=f.edit:match('^%s*(.-)%s*$')if n~=''and a.candidate then a.candidate.name=n;a.candidate.custom=true end
a.screen='creator'end)end
local function bK()local az=(a.screen=='world')k.prepare()k.showmap(az)f.topBar(true)local aZ=a.ink
local cU={
{function(g,c)a.pic('flag',g,c)end,a.go('spots'),b(false,'My places')},{function(g,c)a.pic('layers',g,c)end,a.go('layers'),b(false,'Map layers')},{function(g,c)aZ(g-10,c-1,21,3);aZ(g-1,c-10,3,21)end,function()if az then a.screen='map';return end
local o=k.S(a.sel)if o and not k.Cities()[o].ghost and a.Town then a.Town.show(o);a.Town.back='map'else a.err=b(false,'Only towns can be seen closer: tap one of them first.')end
end,b(false,'Closer')},
{function(g,c)aZ(g-10,c-1,21,3)end,a.go('world'),b(false,'Farther')},{function(g,c)a.pic('aim',g,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b(false,'To me')}}for e,x in ipairs(cU)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,x[2],x[3])
x[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if k.drawMiniIcon then k.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local l=k.city(a.sel)local o=k.S(a.sel)a.bold(78,588,l and k.title(l)or k.name(a.sel),222,22)local E=l and o and J.publicSummary(o)or nil
a.text(78,620,E and(E.popStr..' · '..E.econTag)or k.temp(a.sel),222,17)local aF=k.routeSteps(a.sel)local a4=(E and E.badge and E.badge~='')and(' · '..(E.badge:match('^[^·]+ ·[^·]+')or E.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b(false,'You are here')..a4)
or(aF and aF>0)and(b(false,'on foot ')..math.ceil((k.routeCost(a.sel)or 5)/5)..b(false,' h')..a4)or(b(false,'no way on foot')..a4),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,H()and b(false,'Enter')or b(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,l and b(false,'About')or b(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,b(false,'Route'),a.go('trip'))end
f.dock()end
local function b1(o,c,v)local F=J.cityScale(k.Cities()[o])for i,p in ipairs(F)do
a.bold(14,c+5,p[2],170,19)for e=1,10 do
local g=188+(e-1)*20
if e<=p[3]then a.ink(g,c+8,16,14)else a.box(g,c+8,16,14)end
end
a.bold(394,c+4,tostring(p[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,p[4],424,17)a.line(14,c+v-1,466,c+v-1)a.hit(0,c,480,v,function()f.scaleCid,f.scaleIdx=o,i;a.screen='city_item'end,p[2])
c=c+v
end
return c
end
local function ch()local o=f.scaleCid or H()or 1
local l=k.Cities()[o]local F=J.cityScale(l)local p=F[C(f.scaleIdx or 1,1,D(1,#F))]if not p then bc();return end
a.header(p[2],k.title(l))for e=1,10 do
local g=16+(e-1)*37
if e<=p[3]then a.ink(g,84,31,30)else a.box(g,84,31,30)end
end
a.bold(390,84,p[3]..'/10',80,26,true)local c=a.wrap(p[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(p[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(p[6],c+28,444,27)+14
local aN=H()and l.cells[1]and k.city(a.hero)if aN and H()~=o and aN.d then
local T=J.cityScale(aN)[f.scaleIdx]if T then
a.text(16,c,b(false,'For comparison, ')..k.title(aN)..': '..T[3]..'/10',448,19)
c=c+36
end
end
if H()==o then
for W,q in ipairs(p[7]or{})do
if m.screens[q[2]]then
a.btn(8,c,464,62,q[1],function()a.open(q[2],q[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(F[(f.scaleIdx-2)%#F+1][2]),function()f.scaleIdx=(f.scaleIdx-2)%#F+1 end)
a.btn(244,620,228,58,F[f.scaleIdx%#F+1][2]..' ›',function()f.scaleIdx=f.scaleIdx%#F+1 end)a.bottom(function()if H()==o then a.open('place',2)else a.screen='inspect'end end)end
local function co()local i=a.sel;local l=k.city(i);local o=k.S(i)
a.header(l and k.title(l)or k.name(i),k.title(k.country(i))..' · '..k.temp(i))if l and o then
local E=J.publicSummary(o)if l.ghost then
a.wrap(table.concat(E.lines,' '),84,444,27)elseif E.lvl>=1 then
b1(o,68,59)a.text(16,546,(E.lvl>=2 and''or b(false,'From papers and rumours. '))..E.popStr..' · '..((l.now or 0)>0 and k.product(l,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(E.lines[2]..' '..E.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local aG=k.W(i)local c=a.wrap((aG==0 and b(false,'Open sea')or aG and b(false,'A lake')or(k.terrain(i)..', '..k.cover(i)))..'. '..k.climate(i)..'.',84,444,28)+14
local az=a.Great and a.Great.note(i);if az then c=a.wrap(az,c,444,27)+10 end
if aG and k.routeSteps(i)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif aG==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif aG then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and k.routeSteps(a.sel)then a.btn(8,590,464,62,k.W(i)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cD()local d=a.person;local o=H();local l=k.city(a.hero)if not o or not l or l.ghost then bc();return end
local Y=a.Week.minutesLeft()a.header(b(false,'Going out'),k.title(l)..b(false,' · free ')..A(Y/60)..b(false,' h ')..Y%60 ..b(false,' min'))
a.wrap(f.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function N(aO,a5,ba,P)return function()
if ba>0 and d.energy<ba+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if d.cash<a5 then a.err=b(false,'You need ')..a.dollars(a5)..'.';return end
if not a.Week.spend(aO)then return end
m.tx(function()d.cash=d.cash-a5;d.energy=D(0,d.energy-ba);P()end)
end
end
local function ah(cH,cQ,cW)d.satiety=C(d.satiety+cH,0,100);d.mood=C((d.mood or 60)+cQ,0,100);d.stress=C((d.stress or 0)+cW,0,100)end
local F={}local function Z(c0,cX,P)F[#F+1]={c0,cX,P}end
Z(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),N(60,0,4,function()
ah(0,3,0)local aT=a.Items and a.Items.weeklyRoomRent(l)or 8
J.record(o,'rent','$'..aT..b(false,'/wk'),b(false,'street sign'),true)local c5=aj((al.meanWeeklyWage(l)or 20)*(al.econState(l).mult or 1))local bT=(l.now>0 and(k.product(l,1)..', ')or'')..b(false,'about $')..c5..b(false,' a week')
J.record(o,'jobs',bT,b(false,'notice board'),true)f.walkMsg=b(false,'Rooms rent for $')..aT..b(false,' a week. The notice board: ')..bT..b(false,'. Noted in your journal.')
end))Z(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),N(30,0,2,function()local aS=a.Social and a.Social.townPeople(o)or{}local I=aS[(A((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%D(1,#aS)+1]
local aD=I and I.name or al.mayor({originId=o*7+a.day%5})if I then a.Social.bond(I,5)else J.addContact(aD,b(false,'resident'),o,0)end
local ar=a.Events and a.Events.here(o)[1]local bH=l.services and l.services[3]and l.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
J.record(o,'clinic',bH,aD,false)local bZ=a.Events and a.Events.news
f.walkMsg=aD..': «'..(ar and(a.Events.title(ar)..b(false,' for about ')..ar.left..b(false,' weeks. '))or bZ and(b(false,'Heard? ')..bZ..'. ')or'')..b(false,'Our mayor is ')..al.mayor(l)..b(false,'; ')..bH..'».'
end))Z(b(false,'Canteen'),b(false,'45 min, $2 · food +42'),N(45,2,0,function()ah(42,5,0);f.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))Z(b(false,'Park or riverside'),b(false,'1 h · stress -10'),N(60,0,0,function()ah(-2,6,-10);f.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
Z(b(false,'Bar'),b(false,'1 h 30 min, $4 · stress -18, people'),N(90,4,0,function()ah(12,10,-18)local I=a.Social and a.Social.townPeople(o)[4]if I then a.Social.bond(I,4)end
f.walkMsg=I and(b(false,'You got talking at the bar: ')..I.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if l.class>=2 then
Z(b(false,'Restaurant'),b(false,'1 h 30 min, $9 · food +65, fame'),N(90,9,0,function()ah(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(o,2);d.dineDay=a.elapsed end
f.walkMsg=b(false,'White tablecloth, quiet music. People noticed you.')end))end
if not(a.Jobs and a.Jobs.current)then
Z(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()
if d.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
N(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;ah(-12,-2,3);r.gainCraft(d,4,1)f.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')
end)()end)elseif l.services and l.services[1]and l.services[1].open>0 then
Z(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),N(120,0,4,function()ah(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;r.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
f.walkMsg=b(false,'Silence, a lamp, a thick book.')end))end
if a.Scene then Z(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for e,p in ipairs(F)do
local c=184+(e-1)*63
a.card(8,c,464,58,p[3])a.bold(18,c+6,p[1],440,20)a.text(18,c+32,p[2],440,17)end
a.bottom(a.go('place'))end
local function cf(d)a.bold(16,88,k.name(a.hero),448,24)local am=a.Week
a.text(16,122,b(false,'Outside town · ')..k.temp(a.hero),448,18)
local l=k.city(a.hero)if l and l.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(m.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not am.spend(120)then return end
d.napDay=a.elapsed;d.energy=C(d.energy+(m.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()am.advanceTurn(1)end)a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..d.rations,function()f.eatRation()end)end
local p,b7=r.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b(false,'Risk of illness tonight: ')..A(p/10)..','..p%10 ..'%'..(#b7>0 and(' ('..table.concat(b7,', ')..')')or'')..'.',500,444,25)
end
function f.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b(false,'No rations left.');return end
if d.satiety>=95 then a.err=b(false,'You are full.');return end
m.tx(function()d.rations=d.rations-1;d.satiety=C(d.satiety+40,0,100)end)
end
function f.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b(false,'No medicine left.');return end
if(d.illness or 0)==0 then a.err=b(false,'You are healthy. Keep it for later.');return end
m.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;r.heal(d,8)end)
a.err=d.illness==0 and b(false,'You are healthy.')or b(false,'You feel better.')end
local function cx()f.topBar(false)local d=a.person
local o=H()local l=k.city(a.hero)if not l or l.ghost then cf(d);f.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
J.onArrive(o)local E=J.publicSummary(o)local ar=a.Events and a.Events.here(o)[1]a.bold(16,84,k.title(l),448,24)a.text(16,118,E.popStr..' · '..E.econTag..' · '..k.temp(a.hero)..(ar and(' · '..a.Events.title(ar))or''),448,18)
a.tabs({b(false,'Places'),b(false,'The town'),b(false,'People'),b(false,'Plan')},{[4]=function()a.Town.show(o)end})if a.filter==1 then
local j,V,ax=a.Jobs and a.Jobs.current,a.Items,a.Biz
local aT=V and V.weeklyRoomRent(l)or 8
local cK=d.housing=='hotel'and b(false,'a hotel')or d.housing=='relatives'and b(false,'you live with relatives')or d.housing=='own'and b(false,'your own house')
or V and V.lease and('$'..V.lease.weekly..b(false,' a week'))or(b(false,'no roof! from $')..D(3,aj(aT*0.65)))local c_={{b(false,'Going out'),b(false,'food, rest, people'),a.go('go_walk')},a.Trip and a.Trip.cur and{b(false,'Business trip'),b(false,'done ')..a.Trip.cur.p..b(false,' of ')..a.Trip.cur.n,'mission'}or{b(false,'Work'),j and('$'..j.weeklyPay..b(false,' a week'))or b(false,'vacancies'),'jobs'},
{b(false,'Housing'),cK,'housing'},{b(false,'Shops'),b(false,'food, clothes, books, presents'),'shop'},{b(false,'Clinic'),(d.illness or 0)>0 and b(false,'you are ill: go')or b(false,'from $6'),'clinic'},
{b(false,'Study'),a.EduLaw and a.EduLaw.course and b(false,'course in progress')or b(false,'courses and diplomas'),'edu_law',1},{b(false,'Bank'),b(false,'loans and payments'),'edu_law',2},{b(false,'Town Hall'),a.Politics and a.Politics.mayorCid==o and b(false,'your office')or b(false,'mayor and elections'),'politics'},
{b(false,'Station'),b(false,'tickets, lifts, cars'),'transit',1},{b(false,'Business'),ax and#ax.firms>0 and(b(false,'cash ')..a.dollars(ax.firms[1].cash))or b(false,'from a stall to a plant'),'business',ax and#ax.firms>0 and 1 or 2},
{b(false,'Club'),b(false,'bets, loans, risk'),'underworld',1},{b(false,'Newspaper'),a.Press.fresh()and b(false,'new issue, $1')or b(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
}local e=0
for W,aW in ipairs(c_)do
local U=aW[3]if type(U)=='function'or m.screens[U]then
local g=8+e%2*234;local c=207+A(e/2)*82
e=e+1
a.card(g,c,230,76,type(U)=='function'and U or function()a.open(U,aW[4]or 1)end)a.bold(g+12,c+12,aW[1],208,21)
a.text(g+12,c+44,aW[2],210,17)end
end
elseif a.filter==2 then
b1(o,207,61)else
local aS=a.Social and a.Social.townPeople(o)or{}for i,I in ipairs(aS)do
local c=208+(i-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(I)end)a.Face.who(13,c+4,0.62,I)
a.bold(84,c+8,I.name,238,20)a.text(84,c+34,I.role..' · '..a.lower(I.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,A(86*C(I.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(I.trust),290,16)a.bold(446,c+22,'›',22,28)end
a.btn(8,624,464,62,b(false,'Mayor: ')..al.mayor(l),function()J.record(o,'mayor',al.mayor(l),b(false,'town hall'),true)if m.screens.politics then a.screen='politics'end
end)end
f.dock()end
local function cm()f.topBar(false)
local d=a.person
r.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..r.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and r.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local j=a.Jobs and a.Jobs.current
local bg=a.Politics and a.Politics.mayorCid>0
local cR=bg and k.Cities()[a.Politics.mayorCid]local cJ=d.housing=='hotel'and b(false,'a hotel, paid for')or d.housing=='relatives'and b(false,'with relatives, free')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or d.housing=='own'and b(false,'own house')or d.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,bg and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,bg and(b(false,'Mayor, ')..k.title(cR)..', $'..a.Politics.mayorSalary())or j and((j.posTitle or d.jobTitle or'')..', $'..j.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if H()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,cJ,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),d.health,100)a.hit(8,346,464,36,a.go('body'),b(false,'Health'))a.bar(386,b(false,'Energy'),d.energy,100)a.bar(420,b(false,'Food'),d.satiety,100)a.bar(454,b(false,'Stress  ›'),d.stress or 0,100)
a.hit(8,448,464,36,a.go('nerves'),b(false,'Nerves'))a.bar(488,b(false,'Mood'),d.mood or 60,100)local w=a.Week and a.Week.diagnose(d)if w and w.btn then
a.wrap(w.body,524,444,22,4)a.btn(8,622,464,62,w.btn,w.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local ai={}for u=1,r.craftCount()do local G=r.craftLevel(d,u);if G>0 then ai[#ai+1]={u,G}end end
table.sort(ai,function(g,c)if g[2]==c[2]then return g[1]<c[1]end;return g[2]>c[2]end)
local cE=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..cE[d.edu or 1]..b(false,' · worked ')..(d.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#ai==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local q,x=a.pager(398,#ai,3)for e=q,x do
local u,G=ai[e][1],ai[e][2]a.bold(16,c,r.craftName(u),250,19)a.text(270,c,r.craftRankTitle(G),110,17)a.bold(384,c,'+'..r.craftWageBonusPct(d,u)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,A(444*C(G,0,100)/100),8)c=c+50
end
local aE=r.statNames()
a.line(14,456,466,456)for i=1,6 do
local aX=462+(i-1)*32
a.text(16,aX,aE[i],176,19)for e=1,10 do local g=198+(e-1)*20;if e<=d.stats[i]then a.ink(g,aX+4,16,14)else a.box(g,aX+4,16,14)end end
a.bold(404,aX,tostring(d.stats[i]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aE=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aE[d.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..r.maxWeight(d)..b(false,' kg'),r.curWeight(d),D(1,r.maxWeight(d)))a.bar(270,b(false,'Volume of ')..r.maxVolume(d)..b(false,' l'),r.curVolume(d),D(1,r.maxVolume(d)))local t={}if(d.rations or 0)>0 then t[#t+1]={b(false,'Ration × ')..d.rations,b(false,'food +40'),b(false,'Eat'),f.eatRation}end
if(d.meds or 0)>0 then t[#t+1]={b(false,'Medicine × ')..d.meds,b(false,'removes one degree of illness'),b(false,'Take'),f.takeMeds}end
if d.tent then t[#t+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local aL={}for O,Q in pairs(a.Items and a.Items.bag or{})do if Q>0 and a.Items.def(O)then aL[#aL+1]=O end end
table.sort(aL)for W,O in ipairs(aL)do
local w,Q=a.Items.def(O),a.Items.bag[O]local X,Y=a.Goods and a.Goods.G[O],a.Goods and a.Goods.w[O]t[#t+1]={b(w[2],w[3])..(Q>1 and(' × '..Q)or'')..(X and X.k~='now'and Y and b(false,' · weeks: ')..Y or''),a.Items.note(O),X and X.k=='now'and b(false,'Use')or nil,function()a.Goods.use(O)end}
end
local q,x=a.pager(644,#t,5)if#t==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for e=q,x do
local h=t[e];local c=306+(e-q)*66
a.card(8,c,464,60)a.bold(18,c+7,h[1],h[3]and 310 or 440,19)
a.text(18,c+33,h[2],h[3]and 310 or 440,16)if h[3]then a.btn(338,c+6,128,48,h[3],h[4])end
end
else
local a_=a.Past
local c=a.wrap(r.bioLines(d)[1]..'. '..r.bioLines(d)[3]..'.',208,444,22,2)+4
local b4=a_.vetText(d)if b4 then a.bold(16,c,b4,448,18);c=c+26 end
for W,b3 in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,b3[1],448,18);c=a.wrap(b3[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for i=#a_.life,1,-1 do
local h=a_.life[i]if c>500 then break end
a.bold(16,c,tostring(h[2]),56,18)c=a.wrapAt(h[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
f.dock()end
local function cj()f.topBar(false)local d=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local ao={}m.emit('deal_cards',ao)local q,x=a.pager(644,#ao,7)for e=q,x do
local c=124+(e-q)*73
a.card(8,c,464,67,ao[e][2])local W,bf=ao[e][1]:gsub('[^\128-\191]','')if bf>40 then a.wrap(ao[e][1],c+10,416,22,2)else a.text(20,c+21,ao[e][1],416,20)end
a.bold(446,c+18,'›',22,28)end
f.dock()end
local aY={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function cF(e)if aY[e]then return b(aY[e][1],aY[e][2])end
local O=tonumber(tostring(e):match('^item_(%d+)$'))local w=O and a.Items and a.Items.def(O)return w and b(w[2],w[3])or tostring(e)end
local function cO(z)local bC,bk=a.logbook or{},s.pageSize
local bj=(a.logPages or 0)*bk
local X=bj+#bC-z+1
if X>bj then return bC[X-bj]end
local aQ=A((X-1)/bk)+1
if f.arch.n~=aQ or f.arch.g~=a.gid then f.arch={n=aQ,g=a.gid,e=s.readArchivePage('lg',aQ)}end
return f.arch.e[X-(aQ-1)*bk]or'—'end
local function cp()
f.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local b2=(a.logPages or 0)*s.pageSize+#(a.logbook or{})
local q,x=a.pager(646,b2,4)if b2==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for e=q,x do
local c=210+(e-q)*108
local h=cO(e)local c6,bt=h:match('^(.-) · (.*)$')a.text(16,c,c6 or'',440,16)
a.wrap(bt or h,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local o=k.S(a.sel)or H()local bD=o and J.ensureCity(o)or{}a.bold(16,210,o and k.title(k.Cities()[o])or k.shortPlace(a.sel),448,21)local ab={}for e in pairs(bD)do ab[#ab+1]=tostring(e)end
table.sort(ab)local q,x=a.pager(646,#ab,5)for e=q,x do
local S=bD[ab[e]]local c=242+(e-q)*80
local bx=(a.elapsed or 0)-(S.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cF(ab[e])..': '..S.val,440,19)a.text(18,c+42,S.src..' · '..(bx<=0 and b(false,'today')or bx..b(false,' d ago'))..(J.isStale(S,ab[e]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#ab==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local au=a.Press.issues
if#au==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for i=#au,1,-1 do
local c=210+(#au-i)*72
a.card(8,c,464,66,function()a.Press.view=au[i].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(au[i].n),440,19)a.text(18,c+37,a.Press.headline(au[i]),440,17)end
else
local t={}for W,u in ipairs(J.contacts)do t[#t+1]=u end
table.sort(t,function(g,c)if g.trust==c.trust then return g.id<c.id end;return g.trust>c.trust end)
local q,x=a.pager(646,#t,5)if#t==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for e=q,x do
local u=t[e];local c=210+(e-q)*86
local l=k.Cities()[u.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,u)a.bold(84,c+8,u.name,240,20)a.text(84,c+34,u.role..' · '..(l and k.title(l)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(u.trust)or'')..' · '..u.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,A(126*C(u.trust,0,100)/100),8)
end
end
f.dock()end
function f.walkTo(U)local d,am=a.person,a.Week
m.tx(function()local aP,R={},U
while R and R~=a.hero do aP[#aP+1]=R;R=k.routeParent(R)end
local ac=am.newLedger(d)local aq=(a.hour or 8)*60+(a.minute or 0)
local ak
for B=#aP,1,-1 do
a.pause(2)local bi=aP[B]local u=a.cost(a.hero,bi,a.boat)or 8
local h=r.stepEnergy(d,u)local aO=D(10,u*12)local ad=0
while d.alive and(d.energy-h<m.cfg.energyStop or aq+aO>22*60)do
if ad>=2 then ak=b(false,'Too weak to go on. You need food and proper sleep.');break end
ad=ad+1
if(d.rations or 0)>0 and d.satiety<60 then d.rations=d.rations-1;d.satiety=C(d.satiety+40,0,100)end
am.passNight(ac,not H()and(d.tent and'tent'or'open')or nil)aq=8*60
if(d.illness or 0)>=2 then ak=b(false,'You fell ill on the road.');break end
if(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)then ak=ac.stopReason or b(false,'News has come.');break end
end
if ak or not d.alive then break end
d.energy=D(0,d.energy-h)aq=aq+aO
a.hour,a.minute=A(aq/60),aq%60
a.hero=bi
if a.Items then a.Items.onHexEnter(bi)end
end
if not d.alive and(d.deathCause==nil or d.deathCause=='exhaustion')then d.deathCause='road'end
a.sel,a.center=a.hero,a.hero
k.updateRoutes()local u=H()if u then J.onArrive(u);s.swapActiveTown(u)end
if a.Story then a.Story.check()end
bc()if ac.daysLived>0 or ak or not d.alive then
ac.stopReason=ak or ac.stopReason
am.afterTurn(ac,ac.daysLived>1 or ak~=nil)elseif a.Story and a.Story.pending then a.screen='story'end
end)end
local function cC()local d=a.person
a.header(k.shortPlace(a.hero)..' → '..k.shortPlace(a.sel))local aF,bE=k.routeSteps(a.sel),k.routeCost(a.sel)if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aF then
local bS=math.ceil(bE/5)local a9=r.stepEnergy(d,bE)local bN=D(0,d.energy-m.cfg.energyStop)local ad=D(A(D(0,(a.hour or 8)+bS-22)/14+0.99),a9>bN and 1+A((a9-bN)/60)or 0)a.bold(16,c,b(false,'On foot ')..bS..b(false,' h')..(ad>0 and(b(false,' · nights: ')..ad)or''),448,24)
a.text(16,c+36,b(false,'Energy needed: ')..a9..b(false,' of ')..d.energy..b(false,' · rations: ')..(d.rations or 0),448,18)c=c+70
if ad>0 then
c=a.wrap(d.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(d.rations or 0)<ad then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local V=a.Items
if V and V.lease and k.S(a.sel)~=V.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=D(c+8,330)if aF then
a.btn(8,c,464,72,b(false,'Walk'),function()local U=a.sel
local bP=function()f.walkTo(U)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(U,bP)else bP()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if m.screens.transit then
if H()and k.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(H()and k.S(a.sel)and 244 or 8,c,H()and k.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cs()a.header(b(false,'What the map shows'))local aE=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'●  'or'○  ')..aE[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;s.saveIndex()end)
a.bottom(a.go('map'))end
local function cz()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),k.shortPlace(a.sel)..' · '..a.stamp(0))local bF=a.current()local b8=(k.Z(a.sel)==3 and k.O(a.sel)>=55)and 4 or k.Z(a.sel)
for j,cP in ipairs(a.calendar())do
local g=8+(j-1)%3*155;local c=80+A((j-1)/3)*118
local v=a.heat(a.sel)-a.temps[b8][bF]+a.temps[b8][j]a.btn(g,c,152,110,nil,a.debug and function()a.date(j);k.updateRoutes();a.screen='map'end or nil)a.text(g+4,c+18,cP,144,19,true)
a.bold(g+4,c+52,(v>0 and'+'or'')..v..'°',144,25,true)if j==bF then a.ink(g+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()f.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function ct()a.header(b(false,'Menu'))
local F={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then s.saveSlot(0,true)end;a.home()end},}for i,p in ipairs(F)do a.btn(8,76+(i-1)*74,464,66,p[1],p[2])end
a.text(16,606,'Life17 '..m.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cA()a.header(b(false,'Settings'))local function aU()s.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)
a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;aU()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function ck()a.header(b(false,'Program status'))local aC=a.mem()local F={{'Lua',tostring(_VERSION)},{b(false,'Version'),m.ver},{b(false,'Memory'),aC and(A(aC)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(A(a.highGC)..' KB')or'—'},{b(false,'Reads and writes'),s.ioReads..' / '..s.ioWrites},{b(false,'Save size'),s.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},
}for i,p in ipairs(F)do
local c=80+(i-1)*52
a.text(16,c,p[1],260,20);a.bold(280,c,p[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b(false,'Free memory'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
m.reg('ui_shell',{drawFallback=bL,dock=f.dock,startLife=f.startLife,createLife=f.createLife,screens={start=bL,import11=cn,slots=cB,roster=cy,bio=cg,
new=cu,creator=ci,letter=cq,map=bK,world=bK,place=cx,go_walk=cD,city_item=ch,hero=cm,deals=cj,journal=cp,trip=cC,inspect=co,layers=cs,season=cz,
menu=ct,settings=cA,diagnostics=ck,}})
end
do
local a=m.V
local A,bh,D,C=m.math.fl,m.math.min,m.math.max,m.math.clamp
local b=a.L
local k,r,s=a.World,a.Hero,a.Store
local function aa(G)return b(G[1],G[2])end
local y={topic=nil}a.Guide=y
local bv={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(d)return d.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(d)return d.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function y.nextStep()for e,n in ipairs(bv)do if not n[3](a.person)then return e,n end end end
local aI={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
{false,'Top line: time, money, health (HP), energy (En), food (Fd), stress (St). The more the better, except stress.'},
{false,'Five tabs below. Map: where to go. Place: all you can do in town. Hero: health, skills, bag. Affairs: everything begun. Journal: what has happened.'},
{false,'Next to them are two buttons of time: Day and Week. They are on almost every screen.'},{false,'A row with a bracket on the right opens. The arrow at the top left goes back.'}}},
{{false,'How time passes'},{false,'day, week, shift, sleep'},{{false,'Everything takes hours: a walk, a doctor, study. When they run out, press Day: the hero works the shift, eats, sleeps and wakes at eight tomorrow.'},
{false,'Week lives seven days at once. If something important happens, time stops by itself and asks you.'},{false,'The pace of work and the food are set in the Week plan: tap the line to the right of the date.'},
{false,'A whole month can be lived from the calendar: tap the date.'}}},{{false,'Strength, illness, death'},{false,'what kills and what saves'},{
{false,'Only sleep restores energy: 75 under a roof, 60 in a dormitory, 24 outside. A shift takes 32 to 56.'},{false,'Days off, the park, friends and holidays calm the nerves. Bad nerves hurt the heart and the stomach.'},
{false,'You can die: of age, illness, an injury at work, a crash, hunger or foolishness. The risk for a year is shown in Hero, Health.'},
{false,'Have a check-up once a year: serious illnesses are silent at first. After death you may go on as your child.'}}},{{false,'Work and study'},{false,'how pay grows'},{
{false,'There is simple work for hands and there are posts for a diploma. Each vacancy says what you lack. A town in decline lays people off more often.'},
{false,'Pay grows with skill. After a couple of months a Promotion button appears on the Jobs screen.'},{false,'Once a week you may take a hard task and do it by hand: an operation, a diagnosis, a powder, a part, wiring, the till, a report. Three stars give money, skill and fame. People remember the work later, not always kindly.'},
{false,'Drivers, engine drivers and pilots make runs over the map: choose the speed, watch tiredness and fuel. Doctors, craftsmen, reporters and detectives drive out to villages.'},
{false,'Heavy work is more dangerous. Engineers, buyers and managers are sent on trips: a bonus and new people.'},{false,'At the Town Hall you may be honest or take money. Choose in Affairs, Service.'}}},
{{false,'House and land'},{false,'rooms, plots, demolition'},{{false,'Buy a ready house or build on your own plot. Inside you decide where the kitchen and the bath are, and let spare rooms.'},
{false,'The town plan: Place, Plan. Tap any building or plot and everything you can do with it appears below.'},{false,'Another man\'s shop or plant can be bought and run, or bought to be pulled down for something of your own.'},
{false,'Contractors build: cheap ones are late and vanish, dear ones are on time.'}}},{{false,'Your own business'},{false,'a stall, a shop, a factory'},{
{false,'Begin with a stall for $200: it needs no workers. Look in once a week: stock, cash, price.'},{false,'A workshop and a factory need a town permit. A rich centre hates smoke, a poor town is glad of jobs. The outskirts and filters help.'},
{false,'The building consists of workshops or departments. Choose the purpose and equipment of each and add new ones.'},{false,'With more than two workshops you need a manager. He also works while you are away. Of a profit above $250 a week the town takes a quarter or more.'}}},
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
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'If the mayor is another man and takes money, an envelope buys even a monument. An honest one calls the police. Ask around first.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function cl()local l=y.topic and aI[y.topic]if not l then
a.header(b(false,'How to play'))local z=#aI
for e,w in ipairs(aI)do
local g,c=8+(e-1)%2*234,72+A((e-1)/2)*68
a.card(g,c,e==z and z%2==1 and 464 or 230,64,function()y.topic=e end)
a.bold(g+12,c+7,aa(w[1]),e==z and 440 or 210,19);a.text(g+12,c+35,aa(w[2]),e==z and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(aa(l[1]))local c=80
if l[3]then for W,n in ipairs(l[3])do c=a.wrap(aa(n),c,444,26)+16 end
else
local bV=a.playing()and a.person.alive
local L=bV and y.nextStep()local bq=0
for e,n in ipairs(bv)do
local bI=bV and n[3](a.person)a.box(14,c+2,20,20);if bI then a.ink(18,c+6,12,12)end
a.bold(46,c,aa(n[1]),420,20)if not bI and bq<4 then bq=bq+1;c=a.wrapAt(aa(n[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==L and n[4]and m.screens[n[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()y.topic=nil;if n[4]=='place'then a.open('place',3)else a.open(n[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()y.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()y.topic=y.topic%#aI+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function y.newGame()a.draft='';a.candidate=nil;a.originPick=1;y.hid=nil;a.screen='pick'end
local function cw()
local B=s.loadIndex()a.header(b(false,'Who will you be?'))local t={}for at=1,B.nextHid do t[#t+1]=B.heroes[at]end
if#t==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local av
a.Face.coarse=#t>5
for e,v in ipairs(t)do
if e>8 then break end
local g,c=8+(e-1)%2*234,68+A((e-1)/2)*116
if y.hid==v.hid then av=v end
a.card(g,c,230,110,function()y.hid=v.hid end)if y.hid==v.hid then a.box(g+3,c+3,224,104);a.box(g+4,c+4,222,102)end
a.Face.draw(g+8,c+18,0.76,v.note and v.note:find('%.')and v.note or a.Face.of(v),v.age)local cG,cM=v.name:match('^(%S+)%s*(.*)$')a.bold(g+92,c+14,cG or v.name,132,19);a.text(g+92,c+38,cM or'',132,18)a.text(g+92,c+64,a.years(v.age),132,17)local bB,z=1,0;for Q=1,6 do if v.stats[Q]>z then bB,z=Q,v.stats[Q]end end
a.text(g+92,c+85,r.statNames()[bB]..' '..z,134,15)end
a.Face.coarse=nil
local function bW()a.candidate=s.loadHeroTemplate(av.hid);return a.candidate end
if av then
a.btn(8,540,464,66,b(false,'Play: ')..av.name,function()bW();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()bW();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),av.name..b(false,' will leave the list. Lives already started are kept.'),function()s.deleteHeroTemplate(av.hid);y.hid=nil end,b(false,'Remove'))
end)elseif#t>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#t>=s.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
r.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()r.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
local function aV(z)return function()a.UI.live(z)end end
local aw={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},aV(1)},{'week',{false,'Live a week'},aV(7)},{'month',{false,'Live a month'},aV(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return aV(1)()end;local ac;m.tx(function()a.Week.restDay()end);a.err=b(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch · $2'},function()local d=a.person
if k.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b(false,'You are full.')elseif a.Week.spend(45)then m.tx(function()d.cash=d.cash-2;d.satiety=bh(100,d.satiety+42)end);a.err=b(false,'You ate. Food ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if s.saveSlot(0,true)then a.err=b(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local u=k.S(a.hero);if u then a.Town.show(u)else a.err=b(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}y.ACT=aw
function y.press(e)
local q=aw[a.keys[e]or 1]if not q or q[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
q[3]()return true
end
local function cr()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
y.key=y.key or'up'for i,e in ipairs({'up','down'})do
local g=8+(i-1)*236
a.btn(g,74,228,70,'',function()y.key=e end)a.bold(g+8,82,e=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(g+8,110,aa(aw[a.keys[e]][2]),212,16,true)if y.key==e then a.ink(g+8,134,212,5)end
end
local bQ=math.ceil(#aw/2)for i,q in ipairs(aw)do
local g,c=8+(i>bQ and 236 or 0),154+(i-1)%bQ*52
a.btn(g,c,228,46,'',function()a.keys[y.key]=i;a.sideOff=false;s.saveIndex()end)a.text(g+8,c+14,(a.keys[y.key]==i and'● 'or'')..aa(q[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;s.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
m.reg('guide',{screens={help=cl,pick=cw,keys=cr}})
end
local a=m.V
local A,M,D,aj,C=m.math.fl,m.math.abs,m.math.max,m.math.round,m.math.clamp
local b=a.L
function a.stop()local j=a.task
a.task=nil
if j and j.building then
a.report={peak=j.peak,slow=j.slow,auto=j.auto,taps=j.taps,code=a.seed}
end
if j and j.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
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
function a.schedule(j)if j.pending or j.ticking then return end
if ctx and ctx.after and not j.tryTick then
j.pending=true
local ae,bm,h=pcall(function()return ctx:after(25,function()if a.task==j and j.pending then j.pending=false;j.auto=j.auto+1;a.step()end
end)end)if ae and bm~=false and not h then return end
j.pending=false
end
if ctx and ctx.set_tick then
local ae,bm,h=pcall(ctx.set_tick,ctx,50)j.ticking=ae and bm~=false and not h
end
end
function a.tidy()local T=a.mem()if not T or T<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or T else a.gcBase=1e9 end
end
function a.step(bY)local j=a.task
if not j then return end
j.started=a.now();j.left=bY and 220 or 110
local ae,b_=coroutine.resume(j.co)local L=a.now()j.slow=D(j.slow,L-j.started)local aC=a.mem()if aC then j.peak=D(aC,j.peak or 0);a.tidy()end
if not ae or coroutine.status(j.co)=='dead'then
a.stop()if not ae then
a.failure=tostring(b_);a.resetHits()elseif not j.loading then
a.autosave(j.from~=a.screen)end
a.repaint(j.from~=a.screen)return b_
end
a.schedule(j)if bY or(not j.pending and not j.ticking)or(L-j.paint>=350)then
j.paint=L
a.repaint()end
return true
end
function a.run(P,bX)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local bO=a.screen
local p=P()if not bX then a.autosave(bO~=a.screen)end
a.repaint(bO~=a.screen)return p
end
a.task={from=a.screen,paint=a.now(),co=coroutine.create(P),phase=1,loading=bX,auto=0,taps=0,slow=0}
return a.step()end
function a.busy(as)a.g=as;as:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local j=a.task
if a.failure then
a.header(b(false,'Runtime error'))a.wrap(tostring(a.failure),110)a.text(16,620,b(false,'Tap screen to return to start'),448,20,true)
return
end
local cd={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}local cc={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}
if not j.building and a.person then
local d=a.person
a.bold(16,150,a.cancel and b(false,'Stopping…')or b(false,'Time passes'),448,30,true)a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)
a.text(40,262,b(false,'Money'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b(false,'Health'),d.health or 0,100)a.bar(346,b(false,'Energy'),d.energy or 0,100)a.bar(388,b(false,'Food'),d.satiety or 0,100)a.bar(430,b(false,'Peace'),100-(d.stress or 0),100)
a.btn(40,560,400,76,b(false,'Stop'))a.text(16,650,b(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..m.ver)a.text(10,200,j.building and b(false,'Building world')or b(false,'Calculating'),460,30,true)
a.text(12,285,(a.ru and cd or cc)[j.phase]or'...',456,23,true)for e=1,10 do
local g=35+41*(e-1)if e<=(j.phase or 1)then a.ink(g,350,36,18)else a.box(g,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b(false,'Cancel'),456,23,true)end
function a.home()
a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local ca={start=1,import11=1,new=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local aH={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,story=1,world_event=1,scene=1,heir=1}local ay={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local ce={press=1,jobs=1,transit=1,edu_law=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
m.screens.confirm=function()local w=a.dlg
if not w then a.screen=a.playing()and'place'or'start';return end
a.header(w.title)local c=a.wrap(w.text,120,444,28)c=D(c+30,320)a.btn(8,c,464,76,w.yes or b(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b(false,'Cancel'),function()a.dialogAnswer(false)end)
a.text(16,c+186,b(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)end
local b9={prison=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}
local function cI(n)if b9[n]or not a.inGame or not a.person then return nil end
if not a.person.alive then return m.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Runs and a.Runs.locked()then return'run'end
end
local function cv()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cI(a.screen)or a.screen
local n=a.screen
a.frameOn=(not ca[n]and a.playing())or nil
a.frameModal=aH[n]~=nil or n=='run'and a.Runs.locked()
a.frameTabs=ce[n]~=nil
local P=m.screens[n]if P then
P()elseif m.mods.ui_shell and m.mods.ui_shell.drawFallback then
m.mods.ui_shell.drawFallback()else
a.header('Life17  '..m.ver)a.info(2,b(false,'Screen not loaded: ')..tostring(n))
a.bottom(a.go('start'))end
if a.screen~=n then return false end
a.oy=0
if a.frameOn and not a.frameModal and m.mods.ui_shell then m.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local c=ay[n]and n~='start'and 79 or 4
a.cut(6,c,468,46);a.toast(c,46)end
a.frameOn=nil
return true
end
local function bJ()for W=1,4 do if cv()then return end end
end
a.redraw=bJ
function a.back()local h=a.nav[#a.nav]if h then a.screen=h[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function cY(af,an,aA)local n=a.screen
local b5=a.navFilter
a.navFilter=nil
if n==af or n=='confirm'then return end
for e=#a.nav,1,-1 do
local h=a.nav[e]if h[1]==n then
for j=#a.nav,e,-1 do a.nav[j]=nil end
if not b5 and a.filter==an then a.filter,a.page=h[2],h[3]end
if ay[n]then a.nav={}end
return
end
end
if ay[n]then a.nav={}elseif not aH[af]then a.nav[#a.nav+1]={af,an,aA}end
if not b5 and a.filter==an then a.filter=1 end
if a.page==aA then a.page=1 end
end
local function N(P)local af,an,aA=a.screen,a.filter,a.page
if af=='confirm'and a.dlg then af,an,aA=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local p=P()cY(af,an,aA)return p
end
a.act=N
local function bR(e)local ag=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if aH[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if ay[a.screen]then return false end
a.back()return true
end
if ag==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(ag==1);return true end
if not aH[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(ag==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=C((a.page or 1)+ag,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local z=(a.filter-1+ag)%a.tabCount+1
if a.tabActions and a.tabActions[z]then a.tabActions[z]()else a.filter=z;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aK=a.World.Cities()local R=a.World.S(a.sel)or(ag==1 and 0 or#aK+1)for W=1,#aK do
R=(R-1+ag)%#aK+1
local i=aK[R]and a.World.cityHex and a.World.cityHex(R)if i then a.sel,a.center,a.layerKey=i,i,nil;return true end
end
return true
end
return false
end
local a7,a8
local function bb(h)local g,c=h.x or 0,h.y or 0
if h.phase=='down'then a7,a8=g,c;return true end
if h.phase~='up'then return true end
a.err=nil
local _,G=g-(a7 or h.down_x or g),c-(a8 or h.down_y or c)a7,a8=nil,nil
if M(_)+M(G)>30 and a.screen=='map'and a.World then
local q,x=a.World.xy(a.center)if M(_)>=M(G)and M(_)<40 then _=_<0 and-80 or 80 end
a.center=1+C(C(q,2,a.cols-3)-aj(_/80),2,a.cols-3)+a.cols*C(C(x,3,a.rows-4)-aj(G/69),3,a.rows-4)a.layerKey=nil
return true
end
if M(_)+M(G)>90 and(a.pageMax or 1)>1 then
local w=(M(_)>M(G)and _ or G)<0 and 1 or-1
a.page=C((a.page or 1)+w,1,a.pageMax)return true
end
for i=1,a.hitCount do
local v=a.hits[i]if g>=v[1]and c>=v[2]and g<v[1]+v[3]and c<v[2]+v[4]then
v[5](g,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bl=a.tiles[e]local br,c3,cZ=bl&0x1FF,(bl>>9)&0x3FF,(bl>>19)&0xFFF
local a3,bz=M(g-br),M(c-c3)if(a.screen=='world'and a3<=230/a.cols and bz<=226/a.rows)or(a.screen=='map'and a3<=40 and bz<=46-a3*23/40)then
a.sel=cZ
if a.screen=='world'or br<36 or br>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local b0,bU,be={},nil,-1000
local function cL(h)local aR=h.phase or h.state
if aR==nil or aR=='down'or aR=='press'then b0[h.key or'']=true
elseif aR~='up'or b0[h.key or'']then return false end
local L=a.now()if L>0 and h.key==bU and L-be<250 and L>=be then return false end
bU,be=h.key,L
return true
end
function on_load(u)ctx=u or ctx;a.home()end
function on_tick(u)ctx=u or ctx;local j=a.task;if j and j.ticking then j.auto=j.auto+1;a.step()end end
function on_resume(u)ctx=u or ctx;if a.task then a.step()end end
function on_draw(u,as)ctx=u or ctx
if a.task or a.failure then a.busy(as);return end
a.g=as
local ae,h=pcall(bJ)a.oy,a.frameOn=0,nil
a.mem()if not ae then
a.resetHits();as:clear(0)a.text(14,12,b(false,'Screen error: ')..tostring(a.screen),450,22)
a.wrap(tostring(h),80,440,24)a.btn(8,500,464,70,b(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local function bM(p)if a.swapTo then local c1=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(c1);return p end
if p and a.World and a.playing()then a.World.prepare()end
return p
end
function on_input(u,h)ctx=u or ctx
local aB=h.type=='key'if aB and not cL(h)then return true end
if a.failure then
if aB or h.phase=='up'then a.home()end
return true
end
if a.task then
if aB or(h.type=='pointer'and h.phase=='up')then
local j=a.task
local c=h.y or 0
if aB or(j.building and c>=706)or(not j.building and c>=545 and c<700)then
if j.building then a.home()else a.cancel=true;a.step(true)end
else
j.taps=j.taps+1;a.step(true)end
end
return true
end
if aB then
local cT=ay[a.screen]and a.screen~='world'
if h.key=='back'and cT then a.err=nil;return false end
return a.run(function()return bM(N(function()return bR(h.key)end))end,false)end
if h.type~='pointer'then return false end
if h.phase~='up'then return bb(h)end
return a.run(function()return bM(N(function()return bb(h)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=m;m.handlePointer=bb;m.handleKey=bR end
