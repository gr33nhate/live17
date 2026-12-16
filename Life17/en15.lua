local n=L17
do
local a=n.V
local z,R,aU,E,Y,D=n.math.fl,n.math.abs,n.math.min,n.math.max,n.math.round,n.math.clamp
local b=a.L
local l,ar,L,s,t=a.World,a.Civic,a.Know,a.Hero,a.Store
local i={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=i
local function H()return l.S(a.hero)end
local function bp()a.screen=H()and'place'or'map'end
function i.topBar(da)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for k=0,2 do a.ink(15,46+k*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b(false,'Menu'))
local ck=a.weekday()a.bold(68,39,a.weekdays()[ck],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b(false,'Calendar'))if da and a.sel~=a.hero and l.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b(false,'Set off'),138,19,true)
elseif a.Week then
local bF=a.Jobs and a.Jobs.current
local m,y=b(false,'Shift'),b(false,'ahead')if a.Trip and a.Trip.away()then m,y=b(false,'Away'),b(false,'week plan')elseif a.Runs and a.Runs.away()then m,y=b(false,'On a run'),b(false,'the way home')
elseif not bF then m,y=b(false,'No job'),b(false,'week plan')elseif ck>5 then m,y=b(false,'Day off'),b(false,'week plan')elseif bF.lastShiftDay==a.elapsed then y=b(false,'is over')end
a.line(200,36,200,77)a.bold(208,39,m,122,18);a.text(208,58,y,122,16);a.bold(333,43,'›',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b(false,'Week plan'))end
i.skips(77)end
function i.live(x)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then i.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(x)
end
function i.resume()local _=i.from
i.from=nil
if _ and n.screens[_[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=_[1],_[2],_[3],true
else a.screen=H()and'place'or'map'end
end
local cs={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(ap,f,c,aS)local u=cs[ap]if not u then return end
f,c=Y(f)-u[1],Y(c+a.oy)-u[2]if aS and u.x==f and u.y==c then for e=1,#u.p do a.g:polyline(u.p[e])end;return end
if aS then u.x,u.y,u.p=f,c,{}end
for ak in u[3]:gmatch('%S+')do
local j={ak:byte(1,-1)}
for e=1,#j do j[e]=j[e]-(j[e]>92 and 41 or 40)+(e%2==1 and f or c)end
if aS then u.p[#u.p+1]=j end
if#j==4 and not aS then a.g:line(j[1],j[2],j[3],j[4])else a.g:polyline(j)end
end
end
function i.dock()local bA=a.ru and{'Карта','Место','Герой','Дела','Дневник'}or{'Map','Place','Hero','Affairs','Journal'}
local bB={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for k=1,5 do
local f=(k-1)*96
local bI=(a.screen==bB[k])or(k==1 and a.screen=='world')a.hit(f,706,96,94,function()a.open(bB[k],1);a.layerKey=nil end,bA[k])
if bI then a.ink(f+8,706,80,6)end
a.pic(k==3 and a.person and a.person.sex==2 and'lady'or bB[k],f+48,743,a.g.polyline~=nil)if bI then a.bold(f,774,bA[k],96,16,true)else a.text(f,774,bA[k],96,16,true)end
end
end
function i.skips(r)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,r-35)for k,x in ipairs({1,7})do
local f=352+(k-1)*64
a.ink(f,35,2,r-35)a.hit(f,35,64,r-35,function()i.live(x)end,k==1 and b(false,'Day')or b(false,'Week'))local I=z((35+r)/2)-9
for e=1,k do
local N,j=f+33-k*7+(e-1)*13,{}for p=0,10 do local ak=1+aU(p,10-p)*2;local bq,g=N,N+ak;if p%2==1 then bq,g=g,bq end;j[#j+1]=bq;j[#j+1]=I-6+p;j[#j+1]=g;j[#j+1]=I-6+p end
a.g:polyline(j)end
a.bold(f+2,I+8,k==1 and b(false,'Day')or b(false,'Week'),61,15,true)end
return true
end
local function bW()local C=t and t.loadIndex()a.header('LIFE 17   /   '..n.ver)a.icon(240,160,2)a.bold(8,258,b(false,'Life Simulator'),464,29,true)
local aT=C and C.slots[C.lastSlot or 0]local c=308
if aT then
a.btn(8,c,464,76,b(false,'Continue: ')..aT.heroName..' · '..aT.dateStr,function()t.loadSlot(aT.sid)end)c=c+86
end
a.btn(8,c,464,70,b(false,'New life'),function()a.Guide.newGame()end)
a.btn(8,c+78,464,62,b(false,'Random fate'),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,n.cfg.defaultStartYear or 1932,''a.candidate=nil;s.reroll()local ba=a.Story
a.originPick=ba and(1+z(a.now()/7)%#ba.ORIGINS)or 1
a.screen=ba and'origin'or'creator'
end)a.btn(8,c+148,228,62,b(false,'Saves'),a.go('slots'))a.btn(244,c+148,228,62,b(false,'Worlds and lives'),function()a.open('roster',2)end)if C and C.hasLegacy11 then
a.btn(8,c+218,464,56,b(false,'Import 1.1 save (#')..tostring(C.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Русский',a.otherLang)a.btn(322,722,150,64,b(false,'Exit'),a.quit)a.btn(165,722,150,64,b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end)end
local function cH()a.header(b(false,'A world from 1.1'))
a.wrap(b(false,'A 1.1 save was found. The original file stays untouched. How to continue?'),84)a.btn(8,240,464,72,b(false,'Live in this world'),function()t.importLegacy11(true,1)end)
a.btn(8,328,464,72,b(false,'Open as an atlas'),function()t.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function cV()local C=t.loadIndex()a.header(b(false,'Saves'))local bc=a.playing()for O=0,5 do
local c=70+O*100
local o=C.slots[O]a.card(8,c,464,94)a.bold(18,c+8,O==0 and b(false,'Auto')or(b(false,'Slot ')..O),130,18)if o then
a.bold(150,c+8,o.heroName..' · '..a.dollars(o.money),310,18)a.text(18,c+32,o.dateStr..' · '..o.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if o then
a.btn(14,c+54,148,36,b(false,'Open'),function()if O~=0 and C.slots[0]then
a.confirm(b(false,'Open slot ')..O..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()t.loadSlot(O)end,b(false,'Open'))
else t.loadSlot(O)end
end)end
if bc and O>0 then
a.btn(o and 166 or 14,c+54,148,36,b(false,'Save'),function()local function a2()if t.saveSlot(O,true)then a.err=b(false,'Saved to slot ')..O..'.'end end
if o then a.confirm(b(false,'Overwrite slot ')..O..'?',o.heroName..', '..o.dateStr..b(false,'. This save will be lost.'),a2,b(false,'Overwrite'))else a2()end
end)end
if o and(O>0 or not bc)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),o.heroName..', '..o.dateStr..b(false,'. It cannot be restored.'),function()t.deleteSlot(O)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(bc and'menu'or'start'))end
local function cS()local C=t.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local v={}if a.filter==1 then for az=1,C.nextHid do v[#v+1]=C.heroes[az]end
elseif a.filter==2 then for dy=1,C.nextWid do v[#v+1]=C.worlds[dy]end
else for k=#C.bios,1,-1 do v[#v+1]=C.bios[k]end end
local m,y=a.pager(640,#v,5)if#v==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for e=m,y do
local g=v[e]local c=212+(e-m)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,g.name..', '..g.age,250,20)a.text(18,c+42,table.concat(g.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=t.loadHeroTemplate(g.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),g.name..b(false,' will leave the library. Lives already started are kept.'),function()t.deleteHeroTemplate(g.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,g.label..'  ·  '..g.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..g.nations..' · '..b(false,'size ')..g.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(g.seed);a.pending=g.sizeId;a.mode=g.profile
a.nn=g.nations;a.nd=g.density;a.pendingChance=g.chance;a.start=g.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,g.name..' ('..g.years..')',440,20)a.text(18,c+42,g.epitaph,440,18)a.hit(8,c,464,76,function()i.bio=g.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function cz()local dr=i.bio and t.readCompletedBio(i.bio)a.header(b(false,'A finished life'))a.wrap(dr or b(false,'No details are left.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local bH={2,3,5,7,9}local cn={{1925,{false,'Horses, steam and kerosene. A letter takes a week.'}},{1945,{false,'Motor cars, radio, the first aeroplanes.'}},
{1970,{false,'Highways, fridges, a television next door.'}},{1995,{false,'A television for all, a computer at the institute.'}},{9999,{false,'The internet, then a phone in every pocket.'}},
}local function df(f,c,ak,r,aj,X,dq)a.box(f,c,ak,r);a.box(f+3,c+3,ak-6,r-6)local cx,cy=f+ak/2,c+r/2
local cc,dd=(ak/2-14)*(0.46+aj*0.135),(r/2-12)*(0.46+aj*0.135)local a6={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function a1(m,e)local x=z(m)%20
local p=(a6[x+1]+(a6[(x+1)%20+1]-a6[x+1])*(m-z(m)))/100*e
local j=m*math.pi/10
return cx+cc*p*math.cos(j),cy+dd*p*math.sin(j)end
for g=1,3 do
local M={}for m=0,20 do local K,A=a1(m,1+(g-1)*4/cc);M[#M+1],M[#M+2]=Y(K),Y(A+a.oy)end
if g==1 then a.g:polyline(M)else for m=g,19,2 do a.line(M[m*2-1],M[m*2]-a.oy,M[m*2+1],M[m*2+2]-a.oy)end end
end
if X>1 then
for x=0,X-1 do
local m=20*x/X+1
for e=1,9,2 do
local K,A=a1(m+(e%4-1)*0.22,e/10);local N,p=a1(m+(e%4-1)*0.1,(e+1.1)/10)
a.line(K,A,N,p)end
end
end
for x=0,X-1 do
local m,db=20*x/X+1,20/X
for j=1,dq do
local K,A=a1(m+db*(0.14+0.72*((j*0.618+x*0.21)%1)),0.3+0.56*((j*0.414+0.1+x*0.17)%1))if j==1 then a.ink(K-3,A-3,7,7);a.cut(K-1,A-1,3,3)else a.ink(K-1,A-1,3,3)end
end
end
end
local function dj(f,c)for e=0,15 do
local m,p=e*math.pi/8,e%2==0 and 21 or 17
a.line(f+12*math.cos(m),c+12*math.sin(m),f+p*math.cos(m),c+p*math.sin(m))end
local M={}for e=0,16 do local m=e*math.pi/8;M[#M+1],M[#M+2]=Y(f+9*math.cos(m)),Y(c+a.oy+9*math.sin(m))end
a.g:polyline(M)for e=-2,6,2 do local N=math.sqrt(81-e*e);a.line(f+e*0.4,c+e,f+N,c+e)end
end
local function cO()a.draft=a.draft or''a.mode=a.mode or 1
local ag,aQ=n.cfg.minStartYear,n.cfg.maxStartYear
a.start=D(a.start or 1932,ag,aQ)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local aj,X,bg=a.pending or 1,a.nn or 2,a.nd or 5
local bX=bg+z(bg*0.7)+1
local dz=({{30,20},{40,30},{50,40},{60,50}})[aj]df(8,68,184,124,aj,X,bX)local bY;for U,g in ipairs(cn)do if a.start<g[1]then bY=b(g[2][1],g[2][2]);break end end
a.wrapAt(bY,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..X*bX..b(false,' towns and villages'),264,17)a.text(204,172,aj>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function Q(c,ap,du)a.text(14,c,ap,150,19);a.bold(168,c-1,du,200,20)end
Q(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-ag+1,aQ-ag+1,ag,aQ,function(e)a.start=ag+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=E(ag,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=aU(aQ,a.start+1)end)Q(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[aj])a.scale(26,330,428,aj,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(e)a.pending=e end)
Q(390,b(false,'Countries'),tostring(X))a.scale(26,420,182,X,6,'1','6',function(e)a.nn=e end)local bh=3;for e,A in ipairs(bH)do if A==bg then bh=e end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[bh],124,20)
a.scale(272,420,182,bh,5,b(false,'few'),b(false,'crowded'),function(e)a.nd=bH[e]end)a.text(14,482,b(false,'Climate'),150,19)for e,I in ipairs({2,3,4,1})do
local f=8+(e-1)*117
a.card(f,508,113,90,function()a.mode=I end)if I==2 then a.pic('pine',f+56,538)elseif I==3 then a.pic('hut',f+56,538)elseif I==4 then dj(f+56,538)else a.pic('peak',f+56,538)end
a.text(f+4,570,l.profiles()[I],105,17,true)if a.mode==I then a.box(f+3,511,107,84);a.box(f+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then s.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else i.startLife()end
end)end
local function cB()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local o=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+z((e-1)/3)*88,150,80,o,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..o end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
local function cC()local d=a.candidate or s.reroll()local ac=s.freePoints(d)
a.header(b(false,'Hero'))a.card(8,66,464,114)s.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(d.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()i.edit=d.name;i.lat=not a.ru;i.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),s.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then s.rollName(d)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()d.age=D(d.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()d.age=D(d.age+1,18,65)end)local dg=s.statNames()local bE=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for k=1,6 do
local c=246+(k-1)*66
a.bold(14,c+6,dg[k],172,20)a.bold(186,c+5,tostring(d.stats[k]),34,22)
a.text(14,c+32,bE[k],208,16)a.btn(224,c,60,56,'-',function()d.stats[k]=E(1,d.stats[k]-1)end)for e=1,9 do local f=278+e*13;if e<=d.stats[k]then a.ink(f,c+18,9,20)else a.box(f,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ac<=0 then a.err=b(false,'No free points: lower something first.')
elseif d.stats[k]<9 then d.stats[k]=d.stats[k]+1 end
end)end
a.bold(12,650,b(false,'Free points: ')..ac,456,21,true)a.text(12,680,b(false,'from 1 to 9, 33 points for six abilities'),456,16,true)
a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()if ac>0 and not d.warned then d.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local az=t.saveHeroTemplate(d,a.Face.of(d))if az then a.Guide.hid=az;a.candidate=nil;a.screen='pick'end
end)end
function i.createLife()local d=a.candidate or s.reroll()local P=z(a.now())n.resetState()a.seed=tonumber(a.draft)or(1+(P*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+P)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
i.arch,i.walkMsg={},nil
t.newGame()a.inGame=true
l.resize(a.pending or 1)l.gen()s.spawn(d)a.candidate=nil
l.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)t.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function bM()i.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function i.startLife()local C=t.loadIndex()local o=C.slots[0]if o then
a.confirm(b(false,'Start a new life?'),o.heroName..', '..o.dateStr..b(false,': this life is in the autosave and will be replaced. To keep it, copy it to a slot in Saves.'),bM,b(false,'Start the new one'))
else bM()end
end
local function cK()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,i.edit..'_',444,24,true)local ag=i.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local dt=i.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local bK=i.cap and dt or ag
local bz=i.lat and 1 or 2
local function bb(av)local U,bs=i.edit:gsub('[^\128-\191]','')if bs<24 then i.edit=i.edit..av;i.cap=(av==' 'or av=='-')end
end
for h=1,#bK/bz do
local av=bK:sub(1+(h-1)*bz,h*bz)a.btn(6+((h-1)%7)*67,156+z((h-1)/7)*68,66,66,av,function()bb(av)end)
end
a.btn(8,510,102,60,i.lat and'АБВ'or'ABC',function()i.lat=not i.lat end)a.btn(114,510,96,60,i.cap and'abc'or'ABC',function()i.cap=not i.cap end)a.btn(214,510,168,60,b(false,'Space'),function()bb(' ')end)a.btn(386,510,86,60,'-',function()bb('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()i.edit='';i.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()i.edit=i.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local o=i.edit:match('^%s*(.-)%s*$')if o~=''and a.candidate then a.candidate.name=o;a.candidate.custom=true end
a.screen='creator'end)end
local function bV()local aF=(a.screen=='world')l.prepare()l.showmap(aF)i.topBar(true)local a8=a.ink
local de={
{function(f,c)a.pic('flag',f,c)end,a.go('spots'),b(false,'My places')},{function(f,c)a.pic('layers',f,c)end,a.go('layers'),b(false,'Map layers')},{function(f,c)a8(f-10,c-1,21,3);a8(f-1,c-10,3,21)end,function()if aF then a.screen='map';return end
local q=l.S(a.sel)if q and not l.Cities()[q].ghost and a.Town then a.Town.show(q);a.Town.back='map'else a.err=b(false,'Only towns can be seen closer: tap one of them first.')end
end,b(false,'Closer')},
{function(f,c)a8(f-10,c-1,21,3)end,a.go('world'),b(false,'Farther')},{function(f,c)a.pic('aim',f,c)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b(false,'To me')}}for e,y in ipairs(de)do
local c=327+49*(e-1)a.cut(422,c,52,45);a.card(422,c,51,44);a.hit(422,c,51,44,y[2],y[3])
y[1](448,c+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if l.drawMiniIcon then l.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local j=l.city(a.sel)local q=l.S(a.sel)a.bold(78,588,j and l.title(j)or l.name(a.sel),222,22)local F=j and q and L.publicSummary(q)or nil
a.text(78,620,F and(F.popStr..' · '..F.econTag)or l.temp(a.sel),222,17)local aK=l.routeSteps(a.sel)local be=(F and F.badge and F.badge~='')and(' · '..(F.badge:match('^[^·]+ ·[^·]+')or F.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b(false,'You are here')..be)
or(aK and aK>0)and(b(false,'on foot ')..math.ceil((l.routeCost(a.sel)or 5)/5)..b(false,' h')..be)or(b(false,'no way on foot')..be),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,H()and b(false,'Enter')or b(false,'Camp'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,j and b(false,'About')or b(false,'Inspect'),a.go('inspect'))a.btn(306,640,160,50,b(false,'Route'),a.go('trip'))end
i.dock()end
local function ce(q,c,r)local G=L.cityScale(l.Cities()[q])for k,p in ipairs(G)do
a.bold(14,c+5,p[2],170,19)for e=1,10 do
local f=188+(e-1)*20
if e<=p[3]then a.ink(f,c+8,16,14)else a.box(f,c+8,16,14)end
end
a.bold(394,c+4,tostring(p[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,p[4],424,17)a.line(14,c+r-1,466,c+r-1)a.hit(0,c,480,r,function()i.scaleCid,i.scaleIdx=q,k;a.screen='city_item'end,p[2])
c=c+r
end
return c
end
local function cA()local q=i.scaleCid or H()or 1
local j=l.Cities()[q]local G=L.cityScale(j)local p=G[D(i.scaleIdx or 1,1,E(1,#G))]if not p then bp();return end
a.header(p[2],l.title(j))for e=1,10 do
local f=16+(e-1)*37
if e<=p[3]then a.ink(f,84,31,30)else a.box(f,84,31,30)end
end
a.bold(390,84,p[3]..'/10',80,26,true)local c=a.wrap(p[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(p[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(p[6],c+28,444,27)+14
local aV=H()and j.cells[1]and l.city(a.hero)if aV and H()~=q and aV.d then
local I=L.cityScale(aV)[i.scaleIdx]if I then
a.text(16,c,b(false,'For comparison, ')..l.title(aV)..': '..I[3]..'/10',448,19)
c=c+36
end
end
if H()==q then
for U,m in ipairs(p[7]or{})do
if n.screens[m[2]]then
a.btn(8,c,464,62,m[1],function()a.open(m[2],m[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(G[(i.scaleIdx-2)%#G+1][2]),function()i.scaleIdx=(i.scaleIdx-2)%#G+1 end)
a.btn(244,620,228,58,G[i.scaleIdx%#G+1][2]..' ›',function()i.scaleIdx=i.scaleIdx%#G+1 end)a.bottom(function()if H()==q then a.open('place',2)else a.screen='inspect'end end)end
local function cI()local k=a.sel;local j=l.city(k);local q=l.S(k)
a.header(j and l.title(j)or l.name(k),l.title(l.country(k))..' · '..l.temp(k))if j and q then
local F=L.publicSummary(q)if j.ghost then
a.wrap(table.concat(F.lines,' '),84,444,27)elseif F.lvl>=1 then
ce(q,68,59)a.text(16,546,(F.lvl>=2 and''or b(false,'From papers and rumours. '))..F.popStr..' · '..((j.now or 0)>0 and l.product(j,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(F.lines[2]..' '..F.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local aL=l.W(k)local c=a.wrap((aL==0 and b(false,'Open sea')or aL and b(false,'A lake')or(l.terrain(k)..', '..l.cover(k)))..'. '..l.climate(k)..'.',84,444,28)+14
local aF=a.Great and a.Great.note(k);if aF then c=a.wrap(aF,c,444,27)+10 end
if aL and l.routeSteps(k)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif aL==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif aL then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(k)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function cX()local d=a.person;local q=H();local j=l.city(a.hero)if not q or not j or j.ghost then bp();return end
local ac=a.Week.minutesLeft()a.header(b(false,'Going out'),l.title(j)..b(false,' · free ')..z(ac/60)..b(false,' h ')..ac%60 ..b(false,' min'))
a.wrap(i.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function S(aW,bf,bm,V)return function()
if bm>0 and d.energy<bm+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if d.cash<bf then a.err=b(false,'You need ')..a.dollars(bf)..'.';return end
if not a.Week.spend(aW)then return end
n.tx(function()d.cash=d.cash-bf;d.energy=E(0,d.energy-bm);V()end)
end
end
local function an(c0,c8,dh)d.satiety=D(d.satiety+c0,0,100);d.mood=D((d.mood or 60)+c8,0,100);d.stress=D((d.stress or 0)+dh,0,100)end
local G={}local function Q(dn,di,V)G[#G+1]={dn,di,V}end
Q(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),S(60,0,4,function()
an(0,3,0)local a0=a.Items and a.Items.weeklyRoomRent(j)or 8
L.record(q,'rent','$'..a0..b(false,'/wk'),b(false,'street sign'),true)local dv=Y((ar.meanWeeklyWage(j)or 20)*(ar.econState(j).mult or 1))local b4=(j.now>0 and(l.product(j,1)..', ')or'')..b(false,'about $')..dv..b(false,' a week')
L.record(q,'jobs',b4,b(false,'notice board'),true)i.walkMsg=b(false,'Rooms rent for $')..a0..b(false,' a week. The notice board: ')..b4..b(false,'. Noted in your journal.')
end))Q(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),S(30,0,2,function()local a_=a.Social and a.Social.townPeople(q)or{}local J=a_[(z((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%E(1,#a_)+1]
local ap=J and J.name or ar.mayor({originId=q*7+a.day%5})if J then a.Social.bond(J,5)else L.addContact(ap,b(false,'resident'),q,0)end
local ax=a.Events and a.Events.here(q)[1]local bT=j.services and j.services[3]and j.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
L.record(q,'clinic',bT,ap,false)local ca=a.Events and a.Events.news
i.walkMsg=ap..': «'..(ax and(a.Events.title(ax)..b(false,' for about ')..ax.left..b(false,' weeks. '))or ca and(b(false,'Heard? ')..ca..'. ')or'')..b(false,'Our mayor is ')..ar.mayor(j)..b(false,'; ')..bT..'».'
end))Q(b(false,'Canteen'),b(false,'45 min, $2 · food +42'),S(45,2,0,function()an(42,5,0);i.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))Q(b(false,'Park or riverside'),b(false,'1 h · stress -10'),S(60,0,0,function()an(-2,6,-10);i.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
Q(b(false,'Bar'),b(false,'1 h 30 min, $4 · stress -18, people'),S(90,4,0,function()an(12,10,-18)local J=a.Social and a.Social.townPeople(q)[4]if J then a.Social.bond(J,4)end
i.walkMsg=J and(b(false,'You got talking at the bar: ')..J.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if j.class>=2 then
Q(b(false,'Restaurant'),b(false,'1 h 30 min, $9 · food +65, fame'),S(90,9,0,function()an(65,16,-14)if a.Politics and d.dineDay~=a.elapsed then a.Politics.addFame(q,2);d.dineDay=a.elapsed end
i.walkMsg=b(false,'White tablecloth, quiet music. People noticed you.')end))end
if not(a.Jobs and a.Jobs.current)then
Q(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()
if d.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
S(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;an(-12,-2,3);s.gainCraft(d,4,1)i.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')
end)()end)elseif j.services and j.services[1]and j.services[1].open>0 then
Q(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),S(120,0,4,function()an(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;s.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
i.walkMsg=b(false,'Silence, a lamp, a thick book.')end))end
if a.Scene then Q(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for e,p in ipairs(G)do
local c=184+(e-1)*63
a.card(8,c,464,58,p[3])a.bold(18,c+6,p[1],440,20)a.text(18,c+32,p[2],440,17)end
a.bottom(a.go('place'))end
local function cw(d)a.bold(16,88,l.name(a.hero),448,24)local as=a.Week
a.text(16,122,b(false,'Outside town · ')..l.temp(a.hero),448,18)
local j=l.city(a.hero)if j and j.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(n.cfg.napEnergy or 12),function()
if d.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not as.spend(120)then return end
d.napDay=a.elapsed;d.energy=D(d.energy+(n.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,d.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()as.advanceTurn(1)end)a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)
if(d.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..d.rations,function()i.eatRation()end)end
local p,cl=s.illnessRisk(d,d.tent and'tent'or'open')a.wrap(b(false,'Risk of illness tonight: ')..z(p/10)..','..p%10 ..'%'..(#cl>0 and(' ('..table.concat(cl,', ')..')')or'')..'.',500,444,25)
end
function i.eatRation()local d=a.person
if(d.rations or 0)<1 then a.err=b(false,'No rations left.');return end
if d.satiety>=95 then a.err=b(false,'You are full.');return end
n.tx(function()d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end)
end
function i.takeMeds()local d=a.person
if(d.meds or 0)<1 then a.err=b(false,'No medicine left.');return end
if(d.illness or 0)==0 then a.err=b(false,'You are healthy. Keep it for later.');return end
n.tx(function()d.meds=d.meds-1;d.illness=d.illness-1;s.heal(d,8)end)
a.err=d.illness==0 and b(false,'You are healthy.')or b(false,'You feel better.')end
local function cR()i.topBar(false)local d=a.person
local q=H()local j=l.city(a.hero)if not j or j.ghost then cw(d);i.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
L.onArrive(q)local F=L.publicSummary(q)local ax=a.Events and a.Events.here(q)[1]a.bold(16,84,l.title(j),448,24)a.text(16,118,F.popStr..' · '..F.econTag..' · '..l.temp(a.hero)..(ax and(' · '..a.Events.title(ax))or''),448,18)
a.tabs({b(false,'Places'),b(false,'The town'),b(false,'People'),b(false,'Plan')},{[4]=function()a.Town.show(q)end})if a.filter==1 then
local h,ab,aD=a.Jobs and a.Jobs.current,a.Items,a.Biz
local a0=ab and ab.weeklyRoomRent(j)or 8
local c3=d.housing=='hotel'and b(false,'a hotel')or d.housing=='relatives'and b(false,'you live with relatives')or d.housing=='own'and b(false,'your own house')
or ab and ab.lease and('$'..ab.lease.weekly..b(false,' a week'))or(b(false,'no roof! from $')..E(3,Y(a0*0.65)))local dm={{b(false,'Going out'),b(false,'food, rest, people'),a.go('go_walk')},a.Trip and a.Trip.cur and{b(false,'Business trip'),b(false,'done ')..a.Trip.cur.p..b(false,' of ')..a.Trip.cur.n,'mission'}or{b(false,'Work'),h and('$'..h.weeklyPay..b(false,' a week'))or b(false,'vacancies'),'jobs'},
{b(false,'Housing'),c3,'housing'},{b(false,'Shops'),b(false,'food, clothes, books, presents'),'shop'},{b(false,'Clinic'),(d.illness or 0)>0 and b(false,'you are ill: go')or b(false,'from $6'),'clinic'},
{b(false,'Study'),a.EduLaw and a.EduLaw.course and b(false,'course in progress')or b(false,'courses and diplomas'),'edu_law',1},{b(false,'Bank'),b(false,'loans and payments'),'edu_law',2},{b(false,'Town Hall'),a.Politics and a.Politics.mayorCid==q and b(false,'your office')or b(false,'mayor and elections'),'politics'},
{b(false,'Station'),b(false,'tickets, lifts, cars'),'transit',1},{b(false,'Business'),aD and#aD.firms>0 and(b(false,'cash ')..a.dollars(aD.firms[1].cash))or b(false,'from a stall to a plant'),'business',aD and#aD.firms>0 and 1 or 2},
{b(false,'Club'),b(false,'bets, loans, risk'),'underworld',1},{b(false,'Newspaper'),a.Press.fresh()and b(false,'new issue, $1')or b(false,'issue bought'),function()a.Press.view=nil;a.open('press',1)end},
}local e=0
for U,a4 in ipairs(dm)do
local aa=a4[3]if type(aa)=='function'or n.screens[aa]then
local f=8+e%2*234;local c=207+z(e/2)*82
e=e+1
a.card(f,c,230,76,type(aa)=='function'and aa or function()a.open(aa,a4[4]or 1)end)a.bold(f+12,c+12,a4[1],208,21)
a.text(f+12,c+44,a4[2],210,17)end
end
elseif a.filter==2 then
ce(q,207,61)else
local a_=a.Social and a.Social.townPeople(q)or{}for k,J in ipairs(a_)do
local c=208+(k-1)*82
a.card(8,c,464,76,function()a.Social.openTalk(J)end)a.Face.who(13,c+4,0.62,J)
a.bold(84,c+8,J.name,238,20)a.text(84,c+34,J.role..' · '..a.lower(J.place),356,17)a.box(330,c+14,90,12);a.ink(332,c+16,z(86*D(J.trust,0,100)/100),8)a.text(84,c+54,a.Social.friendTier(J.trust),290,16)a.bold(446,c+22,'›',22,28)end
a.btn(8,624,464,62,b(false,'Mayor: ')..ar.mayor(j),function()L.record(q,'mayor',ar.mayor(j),b(false,'town hall'),true)if n.screens.politics then a.screen='politics'end
end)end
i.dock()end
local function cG()i.topBar(false)
local d=a.person
s.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..s.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and s.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local h=a.Jobs and a.Jobs.current
local bt=a.Politics and a.Politics.mayorCid>0
local c9=bt and l.Cities()[a.Politics.mayorCid]local c2=d.housing=='hotel'and b(false,'a hotel, paid for')or d.housing=='relatives'and b(false,'with relatives, free')
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or d.housing=='own'and b(false,'own house')or d.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,bt and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,bt and(b(false,'Mayor, ')..l.title(c9)..', $'..a.Politics.mayorSalary())or h and((h.posTitle or d.jobTitle or'')..', $'..h.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if H()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,c2,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),d.health,100)a.hit(8,346,464,36,a.go('body'),b(false,'Health'))a.bar(386,b(false,'Energy'),d.energy,100)a.bar(420,b(false,'Food'),d.satiety,100)a.bar(454,b(false,'Stress  ›'),d.stress or 0,100)
a.hit(8,448,464,36,a.go('nerves'),b(false,'Nerves'))a.bar(488,b(false,'Mood'),d.mood or 60,100)local u=a.Week and a.Week.diagnose(d)if u and u.btn then
a.wrap(u.body,524,444,22,4)a.btn(8,622,464,62,u.btn,u.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local ao={}for w=1,s.craftCount()do local A=s.craftLevel(d,w);if A>0 then ao[#ao+1]={w,A}end end
table.sort(ao,function(f,c)if f[2]==c[2]then return f[1]<c[1]end;return f[2]>c[2]end)
local cY=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..cY[d.edu or 1]..b(false,' · worked ')..(d.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#ao==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local m,y=a.pager(398,#ao,3)for e=m,y do
local w,A=ao[e][1],ao[e][2]a.bold(16,c,s.craftName(w),250,19)a.text(270,c,s.craftRankTitle(A),110,17)a.bold(384,c,'+'..s.craftWageBonusPct(d,w)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,z(444*D(A,0,100)/100),8)c=c+50
end
local aJ=s.statNames()
a.line(14,456,466,456)for k=1,6 do
local a5=462+(k-1)*32
a.text(16,a5,aJ[k],176,19)for e=1,10 do local f=198+(e-1)*20;if e<=d.stats[k]then a.ink(f,a5+4,16,14)else a.box(f,a5+4,16,14)end end
a.bold(404,a5,tostring(d.stats[k]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local aJ=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,aJ[d.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..s.maxWeight(d)..b(false,' kg'),s.curWeight(d),E(1,s.maxWeight(d)))a.bar(270,b(false,'Volume of ')..s.maxVolume(d)..b(false,' l'),s.curVolume(d),E(1,s.maxVolume(d)))local v={}if(d.rations or 0)>0 then v[#v+1]={b(false,'Ration × ')..d.rations,b(false,'food +40'),b(false,'Eat'),i.eatRation}end
if(d.meds or 0)>0 then v[#v+1]={b(false,'Medicine × ')..d.meds,b(false,'removes one degree of illness'),b(false,'Take'),i.takeMeds}end
if d.tent then v[#v+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local aR={}for T,N in pairs(a.Items and a.Items.bag or{})do if N>0 and a.Items.def(T)then aR[#aR+1]=T end end
table.sort(aR)for U,T in ipairs(aR)do
local u,N=a.Items.def(T),a.Items.bag[T]local W,ac=a.Goods and a.Goods.G[T],a.Goods and a.Goods.w[T]v[#v+1]={b(u[2],u[3])..(N>1 and(' × '..N)or'')..(W and W.k~='now'and ac and b(false,' · weeks: ')..ac or''),a.Items.note(T),W and W.k=='now'and b(false,'Use')or nil,function()a.Goods.use(T)end}
end
local m,y=a.pager(644,#v,5)if#v==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for e=m,y do
local g=v[e];local c=306+(e-m)*66
a.card(8,c,464,60)a.bold(18,c+7,g[1],g[3]and 310 or 440,19)
a.text(18,c+33,g[2],g[3]and 310 or 440,16)if g[3]then a.btn(338,c+6,128,48,g[3],g[4])end
end
else
local a9=a.Past
local c=a.wrap(s.bioLines(d)[1]..'. '..s.bioLines(d)[3]..'.',208,444,22,2)+4
local ci=a9.vetText(d)if ci then a.bold(16,c,ci,448,18);c=c+26 end
for U,cg in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,cg[1],448,18);c=a.wrap(cg[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for k=#a9.life,1,-1 do
local g=a9.life[k]if c>500 then break end
a.bold(16,c,tostring(g[2]),56,18)c=a.wrapAt(g[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
i.dock()end
local function cD()i.topBar(false)local d=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(d.cash),224,24)local au={}n.emit('deal_cards',au)local m,y=a.pager(644,#au,7)for e=m,y do
local c=124+(e-m)*73
a.card(8,c,464,67,au[e][2])local U,bs=au[e][1]:gsub('[^\128-\191]','')if bs>40 then a.wrap(au[e][1],c+10,416,22,2)else a.text(20,c+21,au[e][1],416,20)end
a.bold(446,c+18,'›',22,28)end
i.dock()end
local a7={rent={false,'Room'},jobs={false,'Work'},clinic={false,'Clinic'},edu={false,'Study'},mayor={false,'Mayor'},price={false,'Prices'}}
local function cZ(e)if a7[e]then return b(a7[e][1],a7[e][2])end
local T=tonumber(tostring(e):match('^item_(%d+)$'))local u=T and a.Items and a.Items.def(T)return u and b(u[2],u[3])or tostring(e)end
local function c6(x)local bO,bw=a.logbook or{},t.pageSize
local bv=(a.logPages or 0)*bw
local W=bv+#bO-x+1
if W>bv then return bO[W-bv]end
local aY=z((W-1)/bw)+1
if i.arch.n~=aY or i.arch.g~=a.gid then i.arch={n=aY,g=a.gid,e=t.readArchivePage('lg',aY)}end
return i.arch.e[W-(aY-1)*bw]or'—'end
local function cJ()
i.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local cf=(a.logPages or 0)*t.pageSize+#(a.logbook or{})
local m,y=a.pager(646,cf,4)if cf==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for e=m,y do
local c=210+(e-m)*108
local g=c6(e)local dx,bE=g:match('^(.-) · (.*)$')a.text(16,c,dx or'',440,16)
a.wrap(bE or g,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local q=l.S(a.sel)or H()local bP=q and L.ensureCity(q)or{}a.bold(16,210,q and l.title(l.Cities()[q])or l.shortPlace(a.sel),448,21)local ae={}for e in pairs(bP)do ae[#ae+1]=tostring(e)end
table.sort(ae)local m,y=a.pager(646,#ae,5)for e=m,y do
local _=bP[ae[e]]local c=242+(e-m)*80
local bJ=(a.elapsed or 0)-(_.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,cZ(ae[e])..': '.._.val,440,19)a.text(18,c+42,_.src..' · '..(bJ<=0 and b(false,'today')or bJ..b(false,' d ago'))..(L.isStale(_,ae[e]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#ae==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local aA=a.Press.issues
if#aA==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for k=#aA,1,-1 do
local c=210+(#aA-k)*72
a.card(8,c,464,66,function()a.Press.view=aA[k].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(aA[k].n),440,19)a.text(18,c+37,a.Press.headline(aA[k]),440,17)end
else
local v={}for U,w in ipairs(L.contacts)do v[#v+1]=w end
table.sort(v,function(f,c)if f.trust==c.trust then return f.id<c.id end;return f.trust>c.trust end)
local m,y=a.pager(646,#v,5)if#v==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for e=m,y do
local w=v[e];local c=210+(e-m)*86
local j=l.Cities()[w.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,w)a.bold(84,c+8,w.name,240,20)a.text(84,c+34,w.role..' · '..(j and l.title(j)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(w.trust)or'')..' · '..w.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,z(126*D(w.trust,0,100)/100),8)
end
end
i.dock()end
function i.walkTo(aa)local d,as=a.person,a.Week
n.tx(function()local aX,Z={},aa
while Z and Z~=a.hero do aX[#aX+1]=Z;Z=l.routeParent(Z)end
local af=as.newLedger(d)local aw=(a.hour or 8)*60+(a.minute or 0)
local aq
for C=#aX,1,-1 do
a.pause(2)local bu=aX[C]local w=a.cost(a.hero,bu,a.boat)or 8
local g=s.stepEnergy(d,w)local aW=E(10,w*12)local ah=0
while d.alive and(d.energy-g<n.cfg.energyStop or aw+aW>22*60)do
if ah>=2 then aq=b(false,'Too weak to go on. You need food and proper sleep.');break end
ah=ah+1
if(d.rations or 0)>0 and d.satiety<60 then d.rations=d.rations-1;d.satiety=D(d.satiety+40,0,100)end
as.passNight(af,not H()and(d.tent and'tent'or'open')or nil)aw=8*60
if(d.illness or 0)>=2 then aq=b(false,'You fell ill on the road.');break end
if(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)then aq=af.stopReason or b(false,'News has come.');break end
end
if aq or not d.alive then break end
d.energy=E(0,d.energy-g)aw=aw+aW
a.hour,a.minute=z(aw/60),aw%60
a.hero=bu
if a.Items then a.Items.onHexEnter(bu)end
end
if not d.alive and(d.deathCause==nil or d.deathCause=='exhaustion')then d.deathCause='road'end
a.sel,a.center=a.hero,a.hero
l.updateRoutes()local w=H()if w then L.onArrive(w);t.swapActiveTown(w)end
if a.Story then a.Story.check()end
bp()if af.daysLived>0 or aq or not d.alive then
af.stopReason=aq or af.stopReason
as.afterTurn(af,af.daysLived>1 or aq~=nil)elseif a.Story and a.Story.pending then a.screen='story'end
end)end
local function cW()local d=a.person
a.header(l.shortPlace(a.hero)..' → '..l.shortPlace(a.sel))local aK,bR=l.routeSteps(a.sel),l.routeCost(a.sel)if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aK then
local b3=math.ceil(bR/5)local bl=s.stepEnergy(d,bR)local bZ=E(0,d.energy-n.cfg.energyStop)local ah=E(z(E(0,(a.hour or 8)+b3-22)/14+0.99),bl>bZ and 1+z((bl-bZ)/60)or 0)a.bold(16,c,b(false,'On foot ')..b3..b(false,' h')..(ah>0 and(b(false,' · nights: ')..ah)or''),448,24)
a.text(16,c+36,b(false,'Energy needed: ')..bl..b(false,' of ')..d.energy..b(false,' · rations: ')..(d.rations or 0),448,18)c=c+70
if ah>0 then
c=a.wrap(d.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(d.rations or 0)<ah then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local ab=a.Items
if ab and ab.lease and l.S(a.sel)~=ab.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=E(c+8,330)if aK then
a.btn(8,c,464,72,b(false,'Walk'),function()local aa=a.sel
local b0=function()i.walkTo(aa)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aa,b0)else b0()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if n.screens.transit then
if H()and l.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(H()and l.S(a.sel)and 244 or 8,c,H()and l.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function cM()a.header(b(false,'What the map shows'))local aJ=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'●  'or'○  ')..aJ[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;t.saveIndex()end)
a.bottom(a.go('map'))end
local function cT()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),l.shortPlace(a.sel)..' · '..a.stamp(0))local bS=a.current()local cm=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for h,c7 in ipairs(a.calendar())do
local f=8+(h-1)%3*155;local c=80+z((h-1)/3)*118
local r=a.heat(a.sel)-a.temps[cm][bS]+a.temps[cm][h]a.btn(f,c,152,110,nil,a.debug and function()a.date(h);l.updateRoutes();a.screen='map'end or nil)a.text(f+4,c+18,c7,144,19,true)
a.bold(f+4,c+52,(r>0 and'+'or'')..r..'°',144,25,true)if h==bS then a.ink(f+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()i.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function cN()a.header(b(false,'Menu'))
local G={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then t.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for k,p in ipairs(G)do a.btn(8,72+(k-1)*66,464,59,p[1],p[2])end
a.text(16,606,'Life17 '..n.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function cU()a.header(b(false,'Settings'))local function a2()t.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;a2()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function cE()a.header(b(false,'Program status'))local aI=a.mem()local G={{'Lua',tostring(_VERSION)},{b(false,'Version'),n.ver},{b(false,'Memory'),aI and(z(aI)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(z(a.highGC)..' KB')or'—'},{b(false,'Reads and writes'),t.ioReads..' / '..t.ioWrites},{b(false,'Save size'),t.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},
}for k,p in ipairs(G)do
local c=80+(k-1)*52
a.text(16,c,p[1],260,20);a.bold(280,c,p[2],184,20)a.line(14,c+40,466,c+40)end
a.btn(8,470,464,62,b(false,'Free memory'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
n.reg('ui_shell',{drawFallback=bW,dock=i.dock,startLife=i.startLife,createLife=i.createLife,screens={start=bW,import11=cH,slots=cV,roster=cS,bio=cz,
new=cO,code=cB,creator=cC,letter=cK,map=bV,world=bV,place=cR,go_walk=cX,city_item=cA,hero=cG,deals=cD,journal=cJ,
trip=cW,inspect=cI,layers=cM,season=cT,menu=cN,settings=cU,diagnostics=cE,}})
end
do
local a=n.V
local z,aU,E,D=n.math.fl,n.math.min,n.math.max,n.math.clamp
local b=a.L
local l,s,t=a.World,a.Hero,a.Store
local function ad(A)return b(A[1],A[2])end
local B={topic=nil}a.Guide=B
local bG={{{false,'Find a place to sleep'},{false,'Without a roof a night gives 24 energy and a shift takes 40. A room or a dormitory: Place, Housing.'},function(d)return d.housing~='none'end,'housing'},
{{false,'Find a job'},{false,'Place, Work. Take any that fits: experience and skill open the next one.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{false,'Live until payday'},{false,'Press Week at the bottom. You are paid on Mondays; food and rent are charged by themselves.'},function(d)return(d.weeksExp or 0)>=1 end,nil},
{{false,'Save $50'},{false,'A reserve for illness. A doctor costs from $6, a lost week costs more.'},function(d)return d.cash>=50 end,nil},{{false,'Study or grow in a trade'},{false,'Evening school: Place, Study. Skill also grows by itself with every shift.'},function(d)return(d.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{false,'Meet people'},{false,'Place, People. Friends find you work, help with money and vote for you.'},function()return#a.Know.contacts>=2 end,'place'},
{{false,'Choose what to live for'},{false,'A house, a factory, a family, the mayor\'s chair, the road. Goals are in Affairs.'},function(d)return d.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function B.nextStep()for e,o in ipairs(bG)do if not o[3](a.person)then return e,o end end end
local aN={{{false,'Where to begin'},{false,'the steps and what is done'}},{{false,'What is on the screen'},{false,'the top line and the bar below'},{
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
{false,'A mayor can pull down, move and build almost anything. People remember what they lost.'},{false,'The mayor and the police chief do not always take, and you name the sum: an envelope is enough for one, a pack is too little for another. An honest one calls witnesses. Ask around first.'}}},
{{false,'Districts'},{false,'rich, poor, raids'},{{false,'Districts have names, wealth and order of their own. The centre is not always the best: a suburb may be richer. Plan, A list shows all buildings by district.'},
{false,'In a rich district land costs more, and shops and illegal firms sell more.'},{false,'An illegal workshop or betting office is caught less often in a poor district. The risk is shown when you choose the place. A business can be moved.'},
{false,'For a weekly envelope the police chief makes raids rarer, the mayor covers you for half a year. After four years a new chief comes.'}}},
{{false,'Buttons and saves'},{false,'side buttons, slots'},{{false,'Side buttons can do what you like: day, week, month, a meal, a tab. Menu, Side buttons.'},
{false,'The game saves itself after every day. Six slots keep several lives.'},{false,'Heroes are made once and kept in New life. One hero can live many different lives.'}}},
}local function cF()local j=B.topic and aN[B.topic]if not j then
a.header(b(false,'How to play'))local x=#aN
for e,u in ipairs(aN)do
local f,c=8+(e-1)%2*234,72+z((e-1)/2)*68
a.card(f,c,e==x and x%2==1 and 464 or 230,64,function()B.topic=e end)
a.bold(f+12,c+7,ad(u[1]),e==x and 440 or 210,19);a.text(f+12,c+35,ad(u[2]),e==x and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(ad(j[1]))local c=80
if j[3]then for U,o in ipairs(j[3])do c=a.wrap(ad(o),c,444,26)+16 end
else
local b6=a.playing()and a.person.alive
local P=b6 and B.nextStep()local bC=0
for e,o in ipairs(bG)do
local bU=b6 and o[3](a.person)a.box(14,c+2,20,20);if bU then a.ink(18,c+6,12,12)end
a.bold(46,c,ad(o[1]),420,20)if not bU and bC<4 then bC=bC+1;c=a.wrapAt(ad(o[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==P and o[4]and n.screens[o[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()B.topic=nil;if o[4]=='place'then a.open('place',3)else a.open(o[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()B.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()B.topic=B.topic%#aN+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function B.newGame()a.draft='';a.candidate=nil;a.originPick=1;B.hid=nil;a.screen='pick'end
local function cQ()
local C=t.loadIndex()a.header(b(false,'Who will you be?'))local v={}for az=1,C.nextHid do v[#v+1]=C.heroes[az]end
if#v==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local aB
a.Face.coarse=#v>5
for e,r in ipairs(v)do
if e>8 then break end
local f,c=8+(e-1)%2*234,68+z((e-1)/2)*116
if B.hid==r.hid then aB=r end
a.card(f,c,230,110,function()B.hid=r.hid end)if B.hid==r.hid then a.box(f+3,c+3,224,104);a.box(f+4,c+4,222,102)end
a.Face.draw(f+8,c+18,0.76,r.note and r.note:find('%.')and r.note or a.Face.of(r),r.age)local c_,c5=r.name:match('^(%S+)%s*(.*)$')a.bold(f+92,c+14,c_ or r.name,132,19);a.text(f+92,c+38,c5 or'',132,18)a.text(f+92,c+64,a.years(r.age),132,17)local bN,x=1,0;for N=1,6 do if r.stats[N]>x then bN,x=N,r.stats[N]end end
a.text(f+92,c+85,s.statNames()[bN]..' '..x,134,15)end
a.Face.coarse=nil
local function b7()a.candidate=t.loadHeroTemplate(aB.hid);return a.candidate end
if aB then
a.btn(8,540,464,66,b(false,'Play: ')..aB.name,function()b7();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()b7();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),aB.name..b(false,' will leave the list. Lives already started are kept.'),function()t.deleteHeroTemplate(aB.hid);B.hid=nil end,b(false,'Remove'))
end)elseif#v>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#v>=t.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
s.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()s.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
local function a3(x)return function()a.UI.live(x)end end
local aC={{'page',{false,'Turn pages'}},{'day',{false,'Live a day'},a3(1)},{'week',{false,'Live a week'},a3(7)},{'month',{false,'Live a month'},a3(30)},{'rest',{false,'A day off without a shift'},function()if a.Week.pendingAny()then return a3(1)()end;local af;n.tx(function()a.Week.restDay()end);a.err=b(false,'A day off: you slept well.')end},
{'eat',{false,'Eat lunch · $2'},function()local d=a.person
if l.S(a.hero)and d.cash>=2 then if d.satiety>=92 then a.err=b(false,'You are full.')elseif a.Week.spend(45)then n.tx(function()d.cash=d.cash-2;d.satiety=aU(100,d.satiety+42)end);a.err=b(false,'You ate. Food ')..d.satiety..'.'end
elseif(d.rations or 0)>0 then a.UI.eatRation()else a.err=b(false,'No canteen and no ration here.')end
end},{'back',{false,'Back'},function()a.back()end},{'save',{false,'Save the game'},function()if t.saveSlot(0,true)then a.err=b(false,'Saved.')end end},
{'map',{false,'Map'},function()a.open('map',1)end},{'place',{false,'Place'},function()a.open('place',1)end},{'hero',{false,'Hero'},function()a.open('hero',1)end},{'deals',{false,'Affairs'},function()a.open('deals',1)end},{'body',{false,'Health and risk'},function()a.screen='body'end},
{'plan',{false,'The town plan'},function()local w=l.S(a.hero);if w then a.Town.show(w)else a.err=b(false,'You are not in a town.')end end},{'none',{false,'Nothing'},function()end},}a.keys={up=1,down=1,page=true}B.ACT=aC
function B.press(e)
local m=aC[a.keys[e]or 1]if not m or m[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
m[3]()return true
end
local function cL()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
B.key=B.key or'up'for k,e in ipairs({'up','down'})do
local f=8+(k-1)*236
a.btn(f,74,228,70,'',function()B.key=e end)a.bold(f+8,82,e=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(f+8,110,ad(aC[a.keys[e]][2]),212,16,true)if B.key==e then a.ink(f+8,134,212,5)end
end
local b1=math.ceil(#aC/2)for k,m in ipairs(aC)do
local f,c=8+(k>b1 and 236 or 0),154+(k-1)%b1*52
a.btn(f,c,228,46,'',function()a.keys[B.key]=k;a.sideOff=false;t.saveIndex()end)a.text(f+8,c+14,(a.keys[B.key]==k and'● 'or'')..ad(m[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;t.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
n.reg('guide',{screens={help=cF,pick=cQ,keys=cL}})
end
local a=n.V
local z,R,E,Y,D=n.math.fl,n.math.abs,n.math.max,n.math.round,n.math.clamp
local b=a.L
function a.stop()local h=a.task
a.task=nil
if h and h.building then
a.report={peak=h.peak,slow=h.slow,auto=h.auto,taps=h.taps,code=a.seed}
end
if h and h.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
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
function a.schedule(h)if h.pending or h.ticking then return end
if ctx and ctx.after and not h.tryTick then
h.pending=true
local ai,by,g=pcall(function()return ctx:after(h.hush and 1 or 25,function()if a.task==h and h.pending then h.pending=false;h.auto=h.auto+1;a.step()end
end)end)if ai and by~=false and not g then return end
h.pending=false
end
if ctx and ctx.set_tick then
local ai,by,g=pcall(ctx.set_tick,ctx,50)h.ticking=ai and by~=false and not g
end
end
function a.tidy()local I=a.mem()if not I or I<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or I else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b(false,'All saved. If the game is still open, press the pad under the screen.')a.leaving=true
end
local function bQ()if not a.leaving or a.task then return end
a.leaving=nil
local function ch(j)return j and(pcall(function()j:quit()end)or pcall(function()j.quit()end))end
local U=ch(ctx)or ch(ctx and ctx.system)end
function a.step(b9)local h=a.task
if not h then return end
h.started=a.now();h.left=b9 and 220 or 110
local ai,cb=coroutine.resume(h.co)local P=a.now()h.slow=E(h.slow,P-h.started)local aI=a.mem()if aI then h.peak=E(aI,h.peak or 0);a.tidy()end
if not ai or coroutine.status(h.co)=='dead'then
a.stop()if not ai then
a.failure=tostring(cb);a.resetHits()elseif not h.loading then
a.autosave(h.from~=a.screen)end
a.repaint(h.from~=a.screen)bQ()return cb
end
a.schedule(h)if b9 and not h.hush or(not h.pending and not h.ticking)or(P-h.paint>=(h.hush and 1500 or 350))then
h.paint=P
a.repaint()end
return true
end
function a.run(V,b8)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local b_=a.screen
local p=V()if not b8 then a.autosave(b_~=a.screen)end
a.repaint(b_~=a.screen)bQ()return p
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(V),phase=1,loading=b8,auto=0,taps=0,slow=0}return a.step()end
function a.busy(ay)a.g=ay;ay:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local h=a.task
if a.failure then
a.header(b(false,'Runtime error'))
a.wrap(tostring(a.failure),110)a.text(16,620,b(false,'Tap screen to return to start'),448,20,true)return
end
local cu={'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
local ct={'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}if not h.building and not h.hush and a.person then
local d=a.person
a.bold(16,150,a.cancel and b(false,'Stopping…')or b(false,'Time passes'),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  ·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b(false,'Money'),150,21);a.bold(198,262,a.dollars(d.cash or 0),240,22)a.bar(304,b(false,'Health'),d.health or 0,100)a.bar(346,b(false,'Energy'),d.energy or 0,100)
a.bar(388,b(false,'Food'),d.satiety or 0,100)a.bar(430,b(false,'Peace'),100-(d.stress or 0),100)a.btn(40,560,400,76,b(false,'Stop'))a.text(16,650,b(false,'or any side button'),448,17,true)return
end
a.header('Life17  '..n.ver)
if h.hush then a.text(10,340,b(false,'Drawing…'),460,30,true);return end
a.text(10,200,h.building and b(false,'Building world')or b(false,'Calculating'),460,30,true)a.text(12,285,(a.ru and cu or ct)[h.phase]or'...',456,23,true)
for e=1,10 do
local f=35+41*(e-1)if e<=(h.phase or 1)then a.ink(f,350,36,18)else a.box(f,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b(false,'Cancel'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cr={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local aM={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,story=1,world_event=1,scene=1,heir=1}local aE={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}local cv={press=1,jobs=1,transit=1,edu_law=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}
function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
n.screens.confirm=function()local u=a.dlg
if not u then a.screen=a.playing()and'place'or'start';return end
a.header(u.title)
local c=a.wrap(u.text,120,444,28)c=E(c+30,320)a.btn(8,c,464,76,u.yes or b(false,'Yes'),function()a.dialogAnswer(true)end)a.btn(8,c+92,464,76,b(false,'Cancel'),function()a.dialogAnswer(false)end)a.text(16,c+186,b(false,'Side buttons: ▼ yes, ▲ cancel'),448,17,true)
end
local co={prison=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}
local function c1(o)if co[o]or not a.inGame or not a.person then return nil end
if not a.person.alive then return n.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Runs and a.Runs.locked()then return'run'end
end
local function cP()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=c1(a.screen)or a.screen
local o=a.screen
a.frameOn=(not cr[o]and a.playing())or nil
a.frameModal=aM[o]~=nil or o=='run'and a.Runs.locked()
a.frameTabs=cv[o]~=nil
local V=n.screens[o]if V then
V()elseif n.mods.ui_shell and n.mods.ui_shell.drawFallback then
n.mods.ui_shell.drawFallback()else
a.header('Life17  '..n.ver)a.info(2,b(false,'Screen not loaded: ')..tostring(o))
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
local function bi()for U=1,4 do if cP()then return end end
end
a.redraw=bi
function a.back()local g=a.nav[#a.nav]if g then a.screen=g[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function dk(al,at,aG)local o=a.screen
local cj=a.navFilter
a.navFilter=nil
if o==al or o=='confirm'then return end
for e=#a.nav,1,-1 do
local g=a.nav[e]if g[1]==o then
for h=#a.nav,e,-1 do a.nav[h]=nil end
if not cj and a.filter==at then a.filter,a.page=g[2],g[3]end
if aE[o]then a.nav={}end
return
end
end
if aE[o]then a.nav={}elseif not aM[al]then a.nav[#a.nav+1]={al,at,aG}end
if not cj and a.filter==at then a.filter=1 end
if a.page==aG then a.page=1 end
end
local function S(V)local al,at,aG=a.screen,a.filter,a.page
if al=='confirm'and a.dlg then al,at,aG=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local p=V()dk(al,at,aG)return p
end
a.act=S
local function b2(e)local am=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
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
local x=(a.filter-1+am)%a.tabCount+1
if a.tabActions and a.tabActions[x]then a.tabActions[x]()else a.filter=x;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local aP=a.World.Cities()local Z=a.World.S(a.sel)or(am==1 and 0 or#aP+1)for U=1,#aP do
Z=(Z-1+am)%#aP+1
local k=aP[Z]and a.World.cityHex and a.World.cityHex(Z)if k then a.sel,a.center,a.layerKey=k,k,nil;return true end
end
return true
end
return false
end
local bj,bk
local function bo(g)local f,c=g.x or 0,g.y or 0
if g.phase=='down'then bj,bk=f,c;return true end
if g.phase~='up'then return true end
a.err=nil
local K,A=f-(bj or g.down_x or f),c-(bk or g.down_y or c)bj,bk=nil,nil
if R(K)+R(A)>30 and a.screen=='map'and a.World then
local m,y=a.World.xy(a.center)if R(K)>=R(A)and R(K)<40 then K=K<0 and-80 or 80 end
a.center=1+D(D(m,2,a.cols-3)-Y(K/80),2,a.cols-3)+a.cols*D(D(y,3,a.rows-4)-Y(A/69),3,a.rows-4)a.layerKey=nil
return true
end
if R(K)+R(A)>90 and(a.pageMax or 1)>1 then
local u=(R(K)>R(A)and K or A)<0 and 1 or-1
a.page=D((a.page or 1)+u,1,a.pageMax)return true
end
for k=1,a.hitCount do
local r=a.hits[k]if f>=r[1]and c>=r[2]and f<r[1]+r[3]and c<r[2]+r[4]then
r[5](f,c)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bx=a.tiles[e]local bD,ds,dl=bx&0x1FF,(bx>>9)&0x3FF,(bx>>19)&0xFFF
local bd,bL=R(f-bD),R(c-ds)if(a.screen=='world'and bd<=230/a.cols and bL<=226/a.rows)or(a.screen=='map'and bd<=40 and bL<=46-bd*23/40)then
a.sel=dl
if a.screen=='world'or bD<36 or bD>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cd,b5,br={},nil,-1000
local function c4(g)local aZ=g.phase or g.state
if aZ==nil or aZ=='down'or aZ=='press'then cd[g.key or'']=true
elseif aZ~='up'or cd[g.key or'']then return false end
local P=a.now()if P>0 and g.key==b5 and P-br<250 and P>=br then return false end
b5,br=g.key,P
return true
end
function on_load(w)ctx=w or ctx;a.home()end
function on_tick(w)ctx=w or ctx;local h=a.task;if h and h.ticking then h.auto=h.auto+1;a.step()end end
function on_resume(w)ctx=w or ctx;if a.task then a.step()end end
function on_draw(w,ay)ctx=w or ctx
if a.task or a.failure then a.busy(ay);return end
a.g=ay
local ai,g=pcall(bi)a.oy,a.frameOn=0,nil
a.mem()if not ai then
a.resetHits();ay:clear(0)a.text(14,12,b(false,'Screen error: ')..tostring(a.screen),450,22)
a.wrap(tostring(g),80,440,24)a.btn(8,500,464,70,b(false,'To the map'),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cq=setmetatable({},{__index=function()return function()end end})local cp={town=1,home_up=1,plant=1,run=1,fight=1}
local function dw()local h=a.task
if not cp[a.screen]or not h then return end
local o,W=a.screen,a.g
h.hush,a.dry,a.g=true,true,cq
pcall(bi)a.g,a.dry,h.hush=W,nil,nil
a.oy,a.frameOn=0,nil
a.screen=o
end
local function bn(p)if a.swapTo then local dp=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(dp);return p end
if p and a.World and a.playing()then
local h=a.task;if h then h.hush=true end
a.World.prepare()if h then h.hush=nil end
if a.inGame then dw()end
end
return p
end
a.ready=bn
function on_input(w,g)ctx=w or ctx
local aH=g.type=='key'if aH and not c4(g)then return true end
if a.failure then
if aH or g.phase=='up'then a.home()end
return true
end
if a.task then
if aH or(g.type=='pointer'and g.phase=='up')then
local h=a.task
local c=g.y or 0
if h.hush then a.step(true);return true end
if aH or(h.building and c>=706)or(not h.building and c>=545 and c<700)then
if h.building then a.home()else a.cancel=true;a.step(true)end
else
h.taps=h.taps+1;a.step(true)end
end
return true
end
if aH then
local dc=aE[a.screen]and a.screen~='world'if g.key=='back'and dc then a.err=nil;return false end
return a.run(function()return bn(S(function()return b2(g.key)end))end,false)
end
if g.type~='pointer'then return false end
if g.phase~='up'then return bo(g)end
return a.run(function()return bn(S(function()return bo(g)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=n;n.handlePointer=bo;n.handleKey=b2 end
