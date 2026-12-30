# Life17: hướng dẫn dịch sang tiếng Việt / guide for the Vietnamese translation

Life17 is a text life simulator for an e-ink reader. An invented country of the 20th century (1900–2000) with a Slavic flavour: small towns, mines, offices, neighbours, geese, queues, a newspaper. The voice is dry, warm, laconic humour: short sentences, a deadpan last line. Think of a good Vietnamese edition of Chekhov or Azit Nexin, or of the quiet irony of Nam Cao. It must read as if a good writer had written it in Vietnamese.

Draft of 30.12.2026. The trial part may change it; decisions go into the last section.

## How to translate
- The RUSSIAN text is the original, the English helps and is the model for the marks. Where they differ, follow the Russian meaning. Translate the joke, not the words; if a pun dies, write one of equal weight with the same facts.
- The narrator calls the hero «bạn», at every age. Drop it where the sentence is clear without it: not every sentence begins with «Bạn».
- No translationese: no «một cách» + adjective, no strings of «của», «được / bị» only where something is really received or suffered, no «sự / việc / cuộc» before every verb, no «đã» in every sentence (once sets the past, the rest follows).
- Plain living words before Sino-Vietnamese ones in the story; official Sino-Vietnamese for papers, courts and offices: that contrast is part of the joke.
- Common standard Vietnamese, no words of one region only: bố mẹ, not ba má or thầy u; lợn, quả, bát, thìa, ô tô, tàu hỏa.
- «những / các» only where the plural matters.
- Capitals: the first word of a title or label and proper names; weekdays Thứ Hai … Chủ nhật; months small: tháng 3.
- Buttons and labels: as short as a native interface and NOT LONGER than the longer of the Russian and the English. A bare verb: Mua, Đi bộ, Xem. The reader draws Vietnamese with a wide font: every letter counts.
- Punctuation: speech and titles in « » (the frame of the game, not “ ”), the point after the closing mark. Three points as …. Dash — only as in the source; do not open speech with a dash.
- Numbers stay digits with a decimal POINT, as the game writes them: $1.50, 10.4%. The dollar sign stays in front: $20.
- Quiet style: no exclamation marks unless the source shouts, no slang of today, no «nhé / nha / ạ» from the narrator (in speech they are welcome).

## Spelling
- Whole letters (Unicode NFC), never a letter plus a separate mark.
- The mark stands as in hòa, hóa, thủy, khỏe, tòa; not hoà, thuỷ, khoẻ. After qu: quý, quỳ.
- i or y: kỹ, lý, mỹ, tỷ, kỳ, ký; but bác sĩ, thi sĩ.
- No hyphen inside Vietnamese words.

## WHO SPEAKS TO WHOM (the most important rule)
- Only two marks can be filled in: by the sex of the hero `<anh|chị>`, man first, and by the sex of another person `{anh ấy|cô ấy}`, man first. The game does NOT know ages here.
- Speech to the hero in « »:
  - strangers, officials, doctors, bosses, neighbours, letters: `<anh|chị>`; the speaker is «tôi»;
  - parents and grandparents: «con» / «cháu»; the speaker is «bố», «mẹ», «ông», «bà»;
  - children of the hero: `<bố|mẹ>`, the speaker is «con»; grandchildren: `<ông|bà>`, the speaker is «cháu»;
  - the spouse: `<anh|em>`, the speaker is `<em|anh>`;
  - friends of one age: «cậu» with «tớ», or the name; not «mày / tao», unless the source is rude;
  - where the text itself shows the age (an old hero, a child at the door), the word by that age: «cháu», «bác», «cụ».
- Who is older decides. A young speaker and a hero of 50 or more: «bác» with «cháu», both sexes, no fork (from about 75 «cụ»). The same age or an older speaker: `<anh|chị>` with «tôi». A speaker of about 24 and a hero of 35–45: `<anh|chị>` with «em».
- The code often knows the age where the text does not: in 95_later.lua the stories open at 35/43, 50/58 and 65/73, the pages of age come in tens from 35, 50 and 65; many events have a field of the least age. Look in the sources before you choose the words. If the hero may be of any age, `<anh|chị>` or no address.
- Brothers and sisters: check who is older (anh, chị, em) in the sources; if nobody knows, say «anh chị em» or the name.
- Better still, build the line without any address, if the voice does not suffer: «Mai quay lại», rather than «Mai <anh|chị> quay lại».
- Never «anh/chị» with a stroke, never plain «anh» for the hero.
- One pair of words in one mouth from the first line to the last. The parts of one story share one table of pairs.
- Another person, {n} {1} {p}: `{anh ấy|cô ấy}` is filled in ONLY where the Russian or the English of the same line has such a fork `{…|…}` with words of the two sexes. Everywhere else the text must not show the sex: repeat the name, say «người ấy», or leave the word out.
- A person of the story (the old man, the landlady, "he" of a known character): ông / bà, anh / cô by the age in the story; «hắn», «y», «lão» only for the bad or the comic.
- In texts of module 83_work whose Russian has `<Он|Она>` about somebody who is not the hero: that person's words with `{…|…}`, the hero's with `<…|…>`.
- A fork never stands inside a year mark `[1950:…|…]` and a year mark never inside a fork.

## Marks that must survive exactly
- `{1}` `{2}` `{n}` `{c}` `{s}` …: keep every one that the ENGLISH text has, once each, in any order. (Russian case forms `{g}` `{v}` `{j}` `{u}` are the same name: use those of the English.)
- A town, a country or a person goes in bare: «ở {c}», «đến {1}», «của {n}». Do not write «thành phố {c}» if a village may stand there.
- A building or a thing goes in as a bare noun in small letters, without a classifier: «{1}: đã bán», not «cái {1}».
- A number with a word: «{n} ngày», «{n} năm», «{n} tuổi». A plural fork `{n дня|дней}` becomes one form: `{n ngày|ngày}`; keep the fork itself if the check asks for it.
- `$20`, `{$20}`: the number and the sign stay.
- `[1950:Tavern|Bar]` is the word before and from that year: keep the year and the form, translate both words: `[1950:Quán rượu|Quán bar]`.
- A bare `|` in a text separates a list: the same number of parts in the same order.
- `\n` stays. A leading or trailing space stays exactly as in the ENGLISH text: the text is glued to something. Read the `# glued in code:` hint above it. In Vietnamese the adjective stands AFTER the noun, but the glued order cannot be changed: use a colon or brackets.
- If the English is empty, leave the line empty. Arrows → and signs · × − + stay.

## Names
People keep the English letters without marks: Ivan, Pyotr, Fyodor, Stepan, Nikolai, Anna, Olga, Zoya, Tatyana; surnames Koval, Melnik, Bondar, Zhuk, Chaika. First name, then surname, as in the source. Animals and nicknames are translated.

Towns with a meaning are translated, the rest keep the English letters: Arfeld, Klenova, Mshary, Zalesye, Kamenka, Sosnovka, Olkhovets, Rakitnoe, Gremyachy, Yasnopole, Polyn, Zarechye; Crowford Bến Quạ, Quiet Haven Bến Lặng, Foxnose Mũi Cáo, Whitehill Đồi Trắng, Copperwell Giếng Đồng, Windmills Cối Gió, Oldyards Sân Cũ, Farcorner Góc Xa, Reeds Lau Sậy, Burntbridge Cầu Cháy, Clearwater Nước Trong, Cranes Đàn Sếu, Redbank Bờ Đỏ.
Countries: North March Biên Bắc, Primorye Duyên Hải, Upper Lands Thượng Du, Old Ridge Núi Cũ, South Shore Bờ Nam. capital thủ đô, town thành phố, small town thị trấn, village làng, district khu.
Papers: Morning Herald Tin Sáng, Voice of the Land Tiếng Nói Đất Đai, Free Word Lời Tự Do, New Times Thời Mới, Road Gazette Báo Đường, Honest Neighbour Hàng Xóm Thật Thà, The Evening Sheet Tờ Chiều.

## Glossary (use exactly)
Months thg 1 … thg 12; weekdays T2 T3 T4 T5 T6 T7 CN where short. year năm, age tuổi, day ngày, week tuần, month tháng, hour giờ, min phút.
Buildings: Wooden house Nhà gỗ, House Nhà, Row house Nhà liền kề, Apartment house Chung cư, Panel block Nhà lắp ghép, Farm Trang trại, Fishery Phường chài, Sawmill Xưởng cưa, Mine Mỏ, Workshop Xưởng, Factory Nhà máy, Works Khu liên hợp, Market Chợ, Shop Cửa hàng, Department store Bách hóa, Tavern Quán rượu, Bar Quán bar, Cafe Quán cà phê, Restaurant Nhà hàng, Inn Quán trọ, Hotel Khách sạn, Bank Ngân hàng, Bathhouse Nhà tắm, Church Nhà thờ, Club Câu lạc bộ, Cinema Rạp phim, Theatre Nhà hát, Library Thư viện, Stadium Sân vận động, Park Công viên, School Trường học, College Trường nghề, University Đại học, Medical post Trạm xá, Hospital Bệnh viện, Pharmacy Hiệu thuốc, Town hall Tòa thị chính, Post office Bưu điện, Police station Đồn cảnh sát, Fire station Trạm cứu hỏa, Court Tòa án, Newspaper Tòa báo, Railway station Ga tàu, Bus station Bến xe, Landing stage Bến tàu, Office building Tòa văn phòng, plot lô đất, treasury ngân khố, prison nhà tù, orphanage trại mồ côi, square quảng trường, flophouse nhà ngủ trọ.
Traits: Strength Sức mạnh, Stamina Bền bỉ, Dexterity Khéo léo, Wits Trí óc, Charm Duyên, Luck May mắn. State: health sức khỏe, energy sức lực, food/fed (satiety) độ no, food in store lương thực, larder tủ thức ăn, mood tâm trạng, stress căng thẳng, burnout kiệt sức, cleanliness sạch sẽ, fame tiếng tăm, skill tay nghề, closeness thân thiết, trust tin cậy, schooling học vấn, a record tiền án, condition tình trạng. The top line: Tâm, No, Sức, Khỏe.
Skills: Negotiation Đàm phán, Trade Buôn bán, Leadership Lãnh đạo, Medicine Y thuật, Survival Sinh tồn, Self-defence Tự vệ, Shooting Bắn súng, Stealth Lén lút, Investigation Điều tra, Eloquence Hùng biện, Finance Tài chính, Managing people Quản người, Building Xây dựng, Cooking Nấu ăn, Driving Lái xe, Teaching Dạy học, Psychology Tâm lý, Law Luật, Engineering Kỹ thuật. Levels: novice mới vào nghề, apprentice học việc, master thợ cả, expert chuyên gia, virtuoso bậc thầy.
Inner: Willpower Ý chí, Composure Điềm tĩnh, Observation Tinh mắt, Discipline Kỷ luật, Authority Uy tín, Experience Kinh nghiệm, Resilience Vững vàng, Specialty Sở trường.
Work: labourer lao công, skilled hand thợ lành nghề, specialist chuyên viên, chief (as a post) quản lý, foreman đốc công, boss sếp, shift ca, wage/pay tiền công, salary lương, post chức, promotion thăng chức, contractor nhà thầu, colleague đồng nghiệp, rival đối thủ, partner bạn làm ăn, strike đình công, union công đoàn, cooperative hợp tác xã, business việc làm ăn, firm hãng, share(s) cổ phần, loan khoản vay, debt nợ, deposit tiền gửi, tax thuế, rent tiền thuê, fee phí, fine tiền phạt, bribe hối lộ.
Groups: Workers Công nhân, Business people Giới buôn, Police Cảnh sát, The underworld Giới ngầm, Officials Quan chức, Intelligentsia Trí thức, The military Quân đội, Doctors Thầy thuốc, Clergy Giáo sĩ, The press Báo chí.
People: mayor thị trưởng, judge thẩm phán, lawyer luật sư, constable [1920:lính sen đầm|cảnh sát], detective thám tử, postman người đưa thư, watchman người gác, clerk thư ký, official viên chức, neighbour hàng xóm, shopkeeper chủ tiệm, baker thợ bánh, miller chủ cối xay, cashier thu ngân, doctor bác sĩ, nurse y tá, chemist dược sĩ, landlady bà chủ nhà, priest linh mục, teacher thầy giáo / cô giáo by the case, else giáo viên, watchmaker thợ đồng hồ, wife vợ, husband chồng, mate vợ chồng / bạn đời, son con trai, daughter con gái, heir người thừa kế.
UI: Back Lùi lại, Go on/Next Tiếp, Close Đóng, Cancel Hủy, Done Xong, Yes Có, No Không, Tabs: Map Bản đồ, Place Nơi này, Hero Nhân vật, Affairs Việc, Journal Nhật ký. Day Ngày, Week Tuần, Now Bây giờ, Skills Kỹ năng, Family Gia đình, Fate Số phận, Home Nhà ở, People Mọi người, Settings Cài đặt, Saves Bản lưu, Library (past lives) Kho đời cũ, How to play Cách chơi, Leave Thoát, New life Đời mới, Random fate Số phận ngẫu nhiên, Ordinary life Đời thường, chapter chương, story chuyện, outcome kết cục, notice board bảng tin, queue hàng người, business trip công tác, cart xe ngựa, tram tàu điện, accordion đàn xếp, samovar ấm samovar, kasha cháo kiều mạch, kvass nước kvas, cabbage soup canh bắp cải, pie bánh nướng, felt boots ủng dạ, padded jacket áo bông.
Language: the line «Язык: русский / Language: English» is «Ngôn ngữ: Tiếng Việt».

## Decisions made while translating (binding for corrections)
- From the trial part 01: «Дом и ночлег» Nhà và chỗ ngủ; the page «Работа» Việc làm; город in general nơi này / ở đây, the property of the town của công, the town as an owner chính quyền; барак Lán thợ; доходный дом Nhà cho thuê cũ; дача nhà nghỉ hè; upkeep bảo trì; артель of craftsmen tổ hợp with its tổ trưởng; мастер Аким bác thợ Akim; рекомендация thư giới thiệu; расписка giấy nợ; контузия chấn động não; костюм bộ vét; особенность nét riêng, a bad one nết xấu.
- Perks: Свой человек Người mình, Счастливчик Số đỏ, Хозяин Người cầm trịch, Крепкий старик Già gân, Лекарь Lương y, Сыщик Thám tử, Любимец публики Con cưng công chúng, Уличная школа Trường đời, Семьянин Vì gia đình.
- First names by the Russian form: Андрей Andrei, Марта Marta, Марфа Marfa, Гриша Grisha; Yevsey, Lazar, Akim, Rosa, Vera as in the English.
- The narrator of the fates: ông Yevsey, ông ta (Lazar), cô Rosa, bà Marta, bác Akim; the orphan's sister Nina is older: chị Nina. Yevsey, Lazar and Rosa say tôi and `<anh|chị>` to the hero, the boy of 16 `<anh|chị>` … ạ, Andrei cậu.
- From the trial part 09: чудо (an investment) phép lạ; скупщик краденого tay tiêu thụ; карточки tem phiếu; Дед Мороз Ông già Tuyết; the ship «Чайка» «Hải Âu» (the surname stays Chaika); [1935:nến|đèn pin]; the boss of a group / a town / a country Trùm nhóm, Trùm thành phố, Trùm cả nước; nicknames of gangsters are translated (Thợ May, Mắt Lác, Đồ Tể). Лёва Lyova. Old friends (Rosa, Grisha) cậu with tớ.
- « в неделю.» after a sum is « một tuần.», « a week» « một tuần».
- A story may happen in a village: «весь город» cả phố or cả vùng, not cả thành phố; the tab «Город» Địa phương, «Город и власть» Chính quyền địa phương. The hero's aunt is dì. «Помогает …» in hints: Có … thì đỡ.
- отмычка chìa vạn năng, рулетка cò quay; дача always nhà nghỉ hè (nhà nghỉ alone is a cheap motel).
- The ranks of a friend are Bạn thân, Bạn tốt, Bạn quen, Người quen, Người lạ; the page and the button «Друг» are Bạn tốt too; городские правила quy định địa phương; Своя стройка Tự xây nhà; В поход Khám phá; Привал Nghỉ chân, Ночлег Ngủ lại, До события Đi một mạch, Вперёд Đi tiếp. одобрение lòng dân, голоса phiếu bầu, враг kẻ thù, bar Thù oán. Grain is lúa mì or ngũ cốc, never thóc (rice). A term of prison or loan is năm, an age tuổi. Партнёр of the hero bạn đời. Сдача tiền thừa.
- The top line: Tâm, No, Sức, Khỏe; where it is narrow Tm, No, Sc, SK. Day / Week narrow: Ng, Tu.
- A text that mentions a trial in an answer button must hold the word that stands for «суд / court» in the bank: the game looks for it (85_biz, 92_ties). Vietnamese: «tòa».
