# Life17: zasady przekładu na polski / guide for the Polish translation

Life17 is a text life simulator for an e-ink reader. An invented country of the 20th century (1900–2000) with a Slavic flavour: small towns, mines, offices, neighbours, geese, queues, a newspaper. The voice is dry, warm, laconic humour: short sentences, a deadpan last line. Think of Mrożek, Prus and a good Polish edition of Chekhov or Dovlatov. It must read as if a good writer had written it in Polish.

## How to translate
- The RUSSIAN text is the original and also the model of the SENTENCE: Polish has cases too, and the Russian line is already built so that a name put into it stands in the nominative («город {b}» → «miasto {b}»). The English helps with the meaning. Translate the joke, not the words; if a pun dies, write one of equal weight with the same facts.
- Beware of false friends: урод/uroda, запомнить/zapomnieć, диван/dywan, неделя/niedziela (= tydzień), склеп/sklep, магазин (= sklep), час (= godzina), конец, pokój, lustro.
- The narrator says ty to the hero, in small letters: «Przyszedłeś», «twój dom». People say ty or Pan/Pani as fits them: family, friends, children ty; officials, doctors, bosses and strangers <Pan|Pani> with the verb in the third person: «Niech <Pan|Pani> wejdzie». Keep one form in one mouth.
- No Russianisms or officialese: no «się» at the end by habit, no strings of -nie/-cie nouns, no «posiadać», «dokonać», «dany», «odnośnie». Drop ja/ty/on where the verb says it.
- Capitals: only the first word of a title or label; months, weekdays, languages and residents of towns in small letters (countries and nations with a capital).
- Buttons and labels: as short as a native interface and NOT LONGER than the longer of the Russian and the English. Infinitive for deeds («Kup» is too short to be polite, so «Kupić», «Iść pieszo»); interface buttons: Wróć, Dalej, Zamknij, Anuluj, Gotowe. The reader draws Polish with a wide font: every letter counts.
- Punctuation: speech and titles in « » (the game's frame, not „ ”), the point after the closing mark. Three points as …. Dash — with spaces, only as in the source.
- Numbers stay as digits. Money keeps the dollar sign in front: $20. Percent: 5%. Decimal point, as the game writes it.
- No exclamation marks unless the source shouts, no slang of today.

## THE SEX OF THE HERO AND OF OTHERS (the most important rule)
- The hero is a man or a woman, and the Polish past tense shows it. EVERY such word is written with a fork, man first, as short as it can be cut: `poszed<łeś|łaś>` is wrong (the stems differ), `posz<edłeś|łaś>`, `<szedłeś|szłaś>`, `wzi<ąłeś|ęłaś>`, `zacz<ąłeś|ęłaś>`, `mogł<eś|aś>`, `Kupił<eś|aś> chleb`, `był<eś|aś> <sam|sama>`, `zmęczon<y|a>`, `powin<ieneś|naś>`. A plain masculine for the hero is a mistake. The game fills this in everywhere, for the hero ONLY.
- Where another wording is just as alive, take it and save the fork: «Udało się», «Zabrakło ci pieniędzy», «Boli cię głowa», «Jesteś w drodze», «Trzeba było pytać wcześniej». Do not turn the story into the present tense or the passive for that, and no verbal nouns («brzmiała twoja odpowiedź», «skinienie z twojej strony»): a plain verb with a fork is better than a roundabout noun.
- Future: «będziesz pracować», never «będziesz pracował».
- The hero together with others: «poszliście» is masculine-personal; if all may be women, say it otherwise. In speech put pan/pani and its verb into one fork: `<spytał pan|spytała pani>`; a bare pan or pani said to the hero is a mistake. Avoid «samemu», «pierwszym», «obaj» of the hero.
- Another person: `{powiedział|powiedziała}`, `{on|ona}`, `zmęczon{y|a}`, man first. It is filled in ONLY where the Russian or the English of the same line has a fork `{…|…}` with words of the two sexes, or `<…|…>` in module 83_work. Everywhere else a named person ({n}, {1}, {p}) may be a man or a woman and the text must not show it. There the Russian has already gone round it: go round it the same way (present tense, a noun as the subject, «od {n}»). Never «on/ona», «-y/a».
- If the source itself says a man or a woman of the story, write it plainly.
- A fork never stands inside a year mark `[1950:…|…]` and a year mark never inside a fork.

## Marks that must survive exactly
- `{1}` `{2}` `{n}` `{c}` `{s}` … keep every one, once each. A name goes in in the NOMINATIVE. Build the sentence for it as the Russian does: «miasto {1}», «w mieście {c}», «z miasta {c}», «do miasta {c}», «kraj {l}», «{n} mówi, że…», after a colon, in brackets.
- Where the Russian has `{g}` `{v}` (families and stories) or `{j}` `{u}` (visits), the game gives the first name in the genitive (`{g}`, `{j}`) or the accusative (`{v}`, `{u}`): «List od {g}», «Objąć {v}». Use the marks of the RUSSIAN line there, or `{n}` of the English one with a nominative sentence. In module 95_echo `{v}` is the instrumental: «z {v}».
- `{n dnia|dni}`-like marks: the form after 2, 3, 4, then after 5 and more: `{n lata|lat}`, `{n miesiące|miesięcy}`, `{n dni|dni}`.
- A number elsewhere may be any: «Dni: {1}», «{1} dn.», rather than a wrong ending.
- `$20`, `{$20}` as they are. `[1950:Tavern|Bar]` is the word before and from that year: keep the year, translate both, mind the case and the gender: `[1950:w karczmie|w barze]`.
- A bare `|` separates a list: the same number of parts in the same order. `\n` stays. A leading or trailing space exactly as in the ENGLISH text: the piece is glued to something, see `# glued in code:` above it.
- A thing or a building that goes into {1} is a bare noun in the nominative: after a colon, in brackets or after a dash.
- If the English is empty, leave the Polish empty. → · × − + stay.

## Names
Men: Иван Iwan, Пётр Piotr, Фёдор Fiodor, Степан Stiepan, Григорий Grigorij, Захар Zachar, Николай Nikołaj, Матвей Matwiej, Осип Osip, Савва Sawwa, Тимофей Timofiej, Яков Jakow, Аким Akim, Андрей Andriej, Геннадий Giennadij, Евсей Jewsiej, Лазарь Łazarz, Гриша Grisza, Павел Paweł, Лев Lew.
Women: Анна Anna, Мария Maria, Вера Wiera, Ольга Olga, Дарья Daria, Зоя Zoja, Нина Nina, Татьяна Tatiana, Глафира Glafira, Ксения Ksenia, Раиса Raisa, Софья Sofia, Фаина Faina, Марфа Marfa, Марта Marta, Лидия Lidia, Клара Klara, Агафья Agafia.
Surnames, one form for a man and a woman: Kowal, Mielnik, Bondar, Gonczar, Leśnik, Rybak, Szewczuk, Soroka, Zając, Drozd, Krawiec, Stolar, Żuk, Czajka, Skrypnik, Pasiecznik, Kriaż, Gracz. Any other name: the usual Polish transcription of the RUSSIAN form.
Towns: Arfeld, Klenowa, Mszary, Wroni Bród (Crowford), Zalesie, Cicha Przystań (Quiet Haven), Kamionka (Kamenka), Lisi Nos (Foxnose), Białe Wzgórze (Whitehill), Sosnówka, Olchowiec, Miedziana Studnia (Copperwell), Wiatraki (Windmills), Stare Dwory (Oldyards), Rokitno (Rakitnoe), Gremiaczy, Daleki Kąt (Farcorner), Jasnopole, Trzciny (Reeds), Spalony Most (Burntbridge), Czysta Woda (Clearwater), Piołun (Polyn), Żurawie (Cranes), Czerwony Brzeg (Redbank), Zarzecze.
Countries: North March Marchia Północna, Primorye Primorze, Upper Lands Górne Ziemie, Old Ridge Stara Grań, South Shore Południowy Brzeg. capital stolica, town miasto, small town miasteczko, village wieś, district dzielnica.
Papers: Morning Herald Goniec Poranny, Voice of the Land Głos Ziemi, Free Word Wolne Słowo, New Times Nowe Czasy, Road Gazette Gazeta Drogowa, Honest Neighbour Uczciwy Sąsiad, The Evening Sheet Kartka Wieczorna.

## Glossary (use exactly)
Months after a day: sty lut mar kwi maj cze lip sie wrz paź lis gru; weekdays Pn Wt Śr Cz Pt So Nd. rok, lata/lat, wiek (age), dzień, tydzień (short: tydz.), miesiąc, godz. / h, min.
Buildings: Wooden house Drewniany dom, House Dom, Row house Szeregowiec, Apartment house Kamienica, Panel block Blok z płyty, Farm Gospodarstwo, Fishery Rybakówka, Sawmill Tartak, Mine Kopalnia, Workshop Warsztat, Factory Fabryka, Works Kombinat, Market Targ, Shop Sklep, Department store Dom towarowy, Tavern Karczma, Bar Bar, Cafe Kawiarnia, Restaurant Restauracja, Inn Zajazd, Hotel Hotel, Bank Bank, Bathhouse Łaźnia, Church Kościół, Club Klub, Cinema Kino, Theatre Teatr, Library Biblioteka, Stadium Stadion, Park Park, School Szkoła, College Technikum, University Uniwersytet, Medical post Ambulatorium, Hospital Szpital, Pharmacy Apteka, Town hall Ratusz, Post office Poczta, Police station Komisariat, Fire station Straż pożarna, Court Sąd, Newspaper Redakcja, Railway station Dworzec, Bus station Dworzec autobusowy, Landing stage Przystań, Office building Biurowiec, plot działka, treasury kasa miasta, prison więzienie, orphanage sierociniec, square rynek, flophouse noclegownia.
Traits: Siła, Wytrzymałość, Zręczność, Spryt, Urok, Szczęście. State: zdrowie, energia, sytość, zapasy (food in store), spiżarnia, nastrój, stres, wypalenie, czystość, sława, fach (skill of a trade), bliskość, zaufanie, wykształcenie, notowania (a record: kartoteka), stan. Bar labels: Zdrowie, Energia, Sytość, Nastrój.
Skills: Negocjacje, Handel, Przywództwo, Medycyna, Przetrwanie, Samoobrona, Strzelanie, Skradanie, Śledztwo, Wymowa, Finanse, Kierowanie, Budowa, Gotowanie, Jazda, Nauczanie, Psychologia, Prawo, Inżynieria. Levels: nowicjusz, uczeń, mistrz, ekspert, wirtuoz (of the hero with a fork or as «poziom: …»).
Inner: Wola, Opanowanie, Spostrzegawczość, Dyscyplina, Autorytet, Doświadczenie, Hart ducha, Specjalność.
Work: robotnik niewykwalifikowany → pomocnik, fachowiec, specjalista, szef, brygadzista, zmiana (shift), płaca, pensja, stanowisko, awans, wykonawca, kolega z pracy, rywal, wspólnik, strajk, związek, spółdzielnia, interes / firma, udziały, pożyczka, dług, lokata, podatek, czynsz, opłata, grzywna, łapówka.
Groups: Robotnicy, Przedsiębiorcy, Policja, Półświatek, Urzędnicy, Inteligencja, Wojsko, Lekarze, Duchowieństwo, Prasa.
People: burmistrz, sędzia, adwokat, [1920:żandarm|policjant], detektyw, listonosz, stróż, urzędnik, sąsiad, sklepikarz, piekarz, młynarz, kasjerka, lekarz, pielęgniarka, aptekarz, gospodyni (landlady), ksiądz, nauczyciel, zegarmistrz, żona, mąż, syn, córka, dziedzic. The hero's posts carry a fork where a natural feminine exists (`nauczyciel<|ka>`), else one form (burmistrz, sędzia).
UI: Wróć, Dalej, Zamknij, Anuluj, Gotowe, Tak, Nie. Tabs: Mapa, Miejsce, Postać, Sprawy, Dziennik. Dzień, Tydzień, Teraz, Umiejętności, Rodzina, Los, Dom, Ludzie, Ustawienia, Zapisy, Archiwum (past lives), Jak grać, Wyjście, Nowe życie, Случайная судьба Ślepy los, Zwykłe życie, rozdział, historia, wynik, tablica ogłoszeń, kolejka, delegacja, wóz, tramwaj, harmonia, samowar, kasza, kwas, kapuśniak, pieróg, walonki, waciak.
Language: the line «Язык: русский / Language: English» is «Język: polski».

## Decisions made while translating
(from the trial parts; binding)
- Tab Умения Atuty; Поручения Sprawunki; Дела (tab) Sprawy. Bar labels Zd, En, Syt, Nastr; short week Tydz, short day Dz.
- контузия is nerwica frontowa, never kontuzja (a sports injury). костюм <garnitur|kostium>.
- мастер (of a trade, of a shop) majster, the level of a skill mistrz<|yni>; сменщик zmiennik; артель of workers brygada, артель as a business spółdzielnia; скупщик (of stolen goods) paser, скупка of scrap skup złomu; пристав komisarz; управа ratusz; писарь pisarz; биржа труда pośredniak; староста of a commune starosta, of an artel kierownik; фельдшер felczer; повитуха akuszerka.
- умение fach, съёмное жильё wynajęty pokój (short: pokój), дача letnisko, расписка skrypt dłużny, репутация opinia, судимость kartoteka, медпункт ambulatorium, своё дело własny interes, Дом и ночлег Dom i nocleg, раздел dział, страница strona, уговоры namowy, угрозы groźby, антресоли pawlacz, межа miedza, именинник <jubilat|jubilatka>.
- Дед Мороз Dziadek Mróz. Тётя Лида ciocia Lida, соседка Марта Marta, Роза Róża, Лёва Lowa, Игнат Ignat, Лука Łukasz, Мастер Аким majster Akim; the ship «Чайка» «Czajka».
- Groups and what they feel are nouns: murem za tobą, szacunek, sympatia, obojętność, niechęć, nieufność, wrogość.
- Odds: prawie na pewno, raczej tak, pół na pół, raczej nie, prawie bez szans. Results of a check: Znakomicie, Sukces, Sukces, ale drogo, Nic z tego, Katastrofa (no Polish letters there: the code makes them capital).
- Before a life has begun a fork shows the man's form: in the creator take words without a sex (Uchodźstwo, Zesłanie, Talent bez grosza).
- An unknown person: «ta osoba», «ktoś ze znajomych», «ktoś nowy». Numbers: «Lat masz już {2}», «Wiek: {1}», «ludność {2}».
- Answers whose Russian speaks of a trial («суд») must hold the word «sąd» or «sądu», never only «proces»: the code looks for it (text 6720) and otherwise adds « (ryzyko sądu)».
- Work and money: подработка fucha, командировка delegacja, цех hala, коллектив załoga, участковый dzielnicowy, ипотека hipoteka, кредит pożyczka, биржа giełda, доля udział, управляющий zarządca, соперник in business konkurencja, казна kasa miasta or kasa kraju, снос rozbiórka, халтура fuszerka, бригада builders ekipa. Артель «Рассвет» Brygada «Świt».
- Hero and home: характеристики Cechy, особенности Cechy szczególne, черты характера Charakter, наставник mentor, распорядок Plan dnia, увлечение hobby, проездной bilet okresowy. Street: сбор haracz, ставки Zakłady, поручение zlecenie.
- Politics and law: одобрение poparcie, срок мэра kadencja, залог kaucja, срок (prison) wyrok, пожизненное dożywocie, помилование ułaskawienie, начальник тюрьмы naczelnik, присяжные przysięgli, прораб kierownik budowy. Districts: Риверсайд Nadrzecze, Посад Podgrodzie, Выселки Wysiółek, Слобода Słoboda.
- A loved one whose sex is not known: «twoja druga połowa» with feminine verbs, or «w domu».
