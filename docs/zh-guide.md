# Life17: 中文翻译指南 / guide for the Chinese translation

Life17 is a text life simulator for an e-ink reader. An invented country of the 20th century (1900–2000) with a Slavic flavour: small towns, mines, offices, neighbours, geese, queues, a newspaper. The voice is dry, warm, laconic humour: short sentences, a deadpan last line. Think 汪曾祺 for warmth, a good translation of Chekhov or Dovlatov for wit. It must read as if written in Chinese by a good writer.

## How to translate
- The Russian text is the original, the English helps. Where they differ, follow the Russian meaning. Translate the joke, not the words; if a pun dies, write one of equal weight and the same facts.
- Simplified Chinese, mainland usage. Colloquial, concrete, compact. No translationese: avoid 的 chains, 被 passives, 一个/一种 fillers, needless 你/他/它, “进行”, “对于”. Prefer verbs. Sentences may drop the subject.
- The hero is 你. In direct speech people may say 您 or 你 by the situation. Never let the hero's or a person's sex show unless the placeholders carry it.
- Buttons and labels: as short as a native UI (2–6 characters): “Go on” 继续, “Back” 返回.
- Punctuation is full-width: ，。：；？！（）“”《》……——. Quotes are “ ”, never « » or ". Papers, books, plays, stories: 《 》. No space around Chinese characters except where the source text begins or ends with a space and a number or word is glued there.
- Numbers stay as digits (12 天, write it without a space: 12天). Money keeps the dollar sign: $20 stays $20, never 美元. Percent: 5%.
- Style is quiet: no exclamation marks unless the source shouts, no internet slang, no 成语 pile-ups.

## Marks that must survive exactly
- `{1}` `{2}` `{n}` `{c}` `{s}` … are filled in by the game: keep every one that the ENGLISH text has, once each, in any order. (Russian may have case forms `{g}` `{v}` `{j}` `{u}`: these are the same name; use the ones of the English text.) A name goes in as 伊万 or 伊万·科瓦利, a town as 狐鼻.
- `$20`, `{$20}`: keep the number and the sign as they are.
- `{he|she}` picks by the person's sex, `<he|she>` by the hero's sex: man first. In Chinese usually only 他/她 needs it: `{他|她}`; otherwise drop the fork and write plain text. Never put anything else in such braces.
- `[1950:Tavern|Bar]` is the word before and from that year: keep the year and the form, translate both words: `[1950:小酒馆|酒吧]`.
- A bare `|` in a text separates a list: keep the same number of parts in the same order.
- `\n` stays. A leading or trailing space in the source means the text is glued to something: read the `#` code hint above it and write a piece that makes a good Chinese phrase there. Keep the edge space only if a digit or a Latin word or another label comes next to it; before or after Chinese characters drop it. Glued order cannot be changed, so choose words that work in that order.
- Arrows → and signs like · × − + stay.

## Glossary (use exactly)
Months 1月…12月; weekdays 周一…周日. year (calendar) 年, age 岁, day 天, week 周, month 个月, h 小时, min 分钟.

Towns: Arfeld 阿尔费德, Klenova 枫林, Mshary 苔沼, Crowford 鸦渡, Zalesye 林外, Quiet Haven 静港, Kamenka 石溪, Foxnose 狐鼻, Whitehill 白岭, Sosnovka 松岗, Olkhovets 桤溪, Copperwell 铜泉, Windmills 风车, Oldyards 老院, Rakitnoe 柳湾, Gremyachy 响泉, Farcorner 远角, Yasnopole 晴野, Reeds 芦荡, Burntbridge 焦桥, Clearwater 清水, Polyn 苦艾, Cranes 鹤乡, Redbank 红崖, Zarechye 河东.
Countries: North March 北境, Primorye 滨海, Upper Lands 高地, Old Ridge 老岭, South Shore 南岸. capital 首都, town 城, small town 小城, village 村子, district 街区.
Papers: Morning Herald 《晨报》, Voice of the Land 《乡土之声》, Free Word 《自由言论》, New Times 《新时代》, Road Gazette 《路报》, Honest Neighbour 《老实邻居》, The Evening Sheet 《晚报》.

Men: Ivan 伊万, Pyotr 彼得, Fyodor/Theodore 费奥多尔, Stepan 斯捷潘, Grigory/Gregory 格里高利, Zakhar 扎哈尔, Nikolai 尼古拉, Matvei 马特维, Osip 奥西普, Savva 萨瓦, Timofei 季莫费, Yakov 雅科夫, Akim 阿基姆, Andrew 安德烈, Gennady 根纳季, Yevsey 叶夫谢伊, Lazar 拉扎尔, Grisha 格里沙.
Women: Anna 安娜, Maria 玛丽亚, Vera 薇拉, Olga 奥莉加, Darya 达里娅, Zoya 卓娅, Nina 尼娜, Tatyana 塔季扬娜, Glafira 格拉菲拉, Ksenia 克谢尼娅, Raisa 赖莎, Sofya 索菲娅, Faina 法伊娜, Martha 玛尔法, Lydia 莉季娅, Clara 克拉拉, Agatha 阿加塔.
Surnames: Koval 科瓦利, Melnik 梅利尼克, Bondar 邦达尔, Gonchar 贡恰尔, Lesnik 列斯尼克, Rybak 雷巴克, Shevchuk 舍甫丘克, Soroka 索罗卡, Zayats 扎亚茨, Drozd 德罗兹德, Kravets 克拉维茨, Stolyar 斯托利亚尔, Zhuk 茹克, Chaika 柴卡, Skripnik 斯克里普尼克, Pasechnik 帕谢奇尼克, Kryazh 克里亚日, Grach 格拉奇. Any other name: the Xinhua transcription of the RUSSIAN form, first name and surname joined with ·.

Buildings: Wooden house 木屋, House 住宅, Row house 联排房, Apartment house 公寓楼, Panel block 板楼, Farm 农场, Fishery 渔场, Sawmill 锯木厂, Mine 矿井, Workshop 作坊, Factory 工厂, Works 联合厂, Market 集市, Shop 店铺, Department store 百货商店, Tavern 小酒馆, Bar 酒吧, Cafe 咖啡馆, Restaurant 餐馆, Inn 客栈, Hotel 旅馆, Bank 银行, Bathhouse 澡堂, Church 教堂, Club 俱乐部, Cinema 电影院, Theatre 剧院, Library 图书馆, Stadium 体育场, Park 公园, School 学校, College 技校, University 大学, Medical post 卫生所, Hospital 医院, Pharmacy/chemist 药房, Town hall 市政厅, Post office 邮局, Police station 警察局, Fire station 消防队, Court 法院, Newspaper (office) 报社, Railway station 火车站, Bus station 汽车站, Landing stage 码头, Office building 办公楼, plot 地块, treasury 市库, prison 监狱, orphanage 孤儿院, town square 广场.

Traits: Strength 力量, Stamina 耐力, Dexterity 灵巧, Wits 头脑, Charm 魅力, Luck 运气. State: health 健康, energy 精力 (short: 精力), food/fed (satiety) 饱腹, food in store 存粮, larder 食品柜, mood 心情, stress 压力, burnout 倦怠, cleanliness 整洁, fame 名望, skill 手艺, closeness 亲近, trust 信任, schooling/education 学历, a record 案底, condition (of a house, a car) 状况. Bar labels: Health 健康, Energy 精力, Mood 心情.
Skills: Negotiation 谈判, Trade 买卖, Leadership 领导, Medicine 医术, Survival 野外生存, Self-defence 防身, Shooting 射击, Stealth 潜行, Investigation 侦查, Eloquence 口才, Finance 理财, Managing people 管人, Building 建造, Cooking 烹饪, Driving 驾驶, Teaching 教学, Psychology 识人, Law 法律, Engineering 工程. Levels: novice 新手, apprentice 学徒, master 师傅, expert 行家, virtuoso 高手.
Inner: Willpower 意志, Composure 镇定, Observation 观察, Discipline 自律, Authority 威信, Experience 阅历, Resilience 韧劲, Specialty 专长.
Work: labourer 小工, skilled hand 熟练工, specialist 专业人员, chief 主管, foreman 工头, boss 老板/上司, shift 班, wage/pay 工钱, salary 薪水, post 职位, promotion 升职, contractor 承包商, colleague 同事, rival 对头, partner 合伙人, strike 罢工, union 工会, cooperative 合作社, business 生意, firm 商号, share(s) 股份 / 股票, loan 贷款, debt 债, deposit 存款, tax 税, rent 房租, fee 费用, fine 罚款, bribe 贿赂.
Groups: Workers 工人, Business people 商人, Police 警察, The underworld 黑道, Officials 官员, Intelligentsia 知识分子, The military 军人, Doctors 医生, Clergy 教士, The press 报界.
People: mayor 市长, judge 法官, lawyer 律师, constable/policeman 警察, detective 侦探, postman 邮递员, watchman 看门人, clerk 办事员, official 官员, neighbour 邻居, shopkeeper 店主, baker 面包师, miller 磨坊主, cashier 收银员/出纳, doctor 医生, nurse 护士, chemist 药剂师, landlady 房东太太, priest 神父, teacher 老师, contractor 承包商, watchmaker 钟表匠, mate (spouse) 伴侣, wife 妻子, husband 丈夫, son 儿子, daughter 女儿, heir 继承人.
UI: Back 返回, Go on/Next 继续, Close 关闭, Cancel 取消, Done 完成, Yes 是, No 否, Map 地图, Place 地点, Hero 主角, Work/Affairs (tab) 事务, Journal/Diary 日记, Day 一天, Week 一周, Now 眼下, Skills 本领, Family 家庭, Fate 命运, Home/Housing 住处, People 熟人, Settings 设置, Saves 存档, Library (of past lives) 档案, How to play 玩法, Leave (the game) 退出, New life 新的人生, Random fate 随机命运, Ordinary life 平常人生, chapter 章, story 故事, outcome 结果, notice board 告示栏, queue 队, business trip 出差, cart 马车, tram 电车, accordion 手风琴, samovar 茶炊, kasha 粥, kvass 格瓦斯, cabbage soup 白菜汤, pie 馅饼, felt boots 毡靴, padded jacket 棉袄.

## Decisions made while translating (binding for corrections)
- How the game joins pieces: in a finished Chinese line it removes the spaces between characters and turns `, . : ; ? ! ( )` and « » that stand next to characters into ，。：；？！（）“”. So a half-width `.` or `, ` added by the code is no problem. A number is glued as is: 还剩 + 3 → 还剩3. A piece before a number needs no space.
- First name and surname in a news line: `{1}·{2}`. Sums stay `$20`.
- The orphan's sister is older: 姐姐. Марта is 玛尔塔, Марфа is 玛尔法, Агата is 阿加塔.
- Tabs and pages: 地图, 地点, 主角, 事务, 日记; 工作 (the page Work), 住处, 住处与过夜, 城区图, 成长, 人生目标, 一周计划, 存档位, 挑战, 毕生之作, 遗愿.
- Нервы, стресс 压力. Силы, бодрость 精力. Сытость 饱腹. Доверие 信任, дружба (as a number) 亲近, репутация 口碑, доброе имя 名望 or 好名声, особенности 特点, рекомендация 推荐信 (as a thing).
- Levels of a trade: 新手 / 学徒, 熟手, 师傅, 行家, 高手. Учёт 会计, механика 机械. Наставник 师傅 / 导师 by the case, ученик 徒弟.
- враг 仇人, соперник 对头 or 对手, компромат 把柄, повестка 征召令, привал 歇脚, банда 帮伙, синдикат 组织, госказна 国库, казна города 市库, приют / ночлежка 收容所 (the doss-house of the orphan's story 夜宿所), фельдшер 医士, амбулатория 诊所, артель 合作社, партнёр в деле 合伙人, в жизни 伴侣.
- «из 10» becomes /10 or （满分10） where the order of the pieces allows nothing else.
