-- The row number is the stable save ID. Fields: skill, reward, situation, action, optional delay in weeks, consequence and effect.
local S=Sim
S.Incidents={deck=S.data({
  -- Daily life
  {"build","repair",{"С потолка капает прямо в кровать.","Rain drips onto your bed."},{"Переложить черепицу","Retile the roof"},8,{"После нескольких ливней потолок остался сухим.","The ceiling stayed dry through several downpours."},"rest"}, -- 1
  {"eng","clean",{"Насос во дворе гонит песок.","Sand in the yard pump."},{"Сменить фильтр","Replace the filter"},3,{"Соседи благодарят за чистую воду.","Neighbours thank you for clean water."},"med"}, -- 2
  {"cook","meal",{"В погребе прорастает картошка.","The cellar potatoes are sprouting."},{"Испечь лепёшки на продажу","Bake potato cakes to sell"},2,{"Хозяин [1950:трактир|бар]а выкупил остаток.","The [1950:inn|bar] bought the last batch."},"earn"}, -- 3
  {"talk","rest",{"За стеной репетирует хор.","A choir rehearses next door."},{"Согласовать тихие часы","Agree on quiet hours"},6,{"Хористы оставили вам два билета.","The choir left you two tickets."},"joy"}, -- 4
  {"probe","repair",{"На стене под обоями чёрные пятна.","Dark spots under the wallpaper."},{"Найти источник сырости","Trace the damp"},5,{"Стена высохла, затхлый запах исчез.","The wall dried and the smell vanished."},"clean"}, -- 5
  {"surv","meal",{"Крысы добрались до амбара.","Rats got into the granary."},{"Подвесить мешки","Hang the sacks high"},12,{"Спасённое зерно смололи в муку.","The saved grain was milled into flour."},"meal"}, -- 6
  {"lead","workers",{"На лестнице прогнила ступенька.","A rotten stair gives way."},{"Собрать жильцов на ремонт","Organise a repair crew"},4,{"Соседи заодно починили вашу дверь.","The crew fixed your door too."},"repair"}, -- 7
  {"build","joy",{"Чердак завален сломанной мебелью.","Broken furniture fills the attic."},{"Сколотить из неё качели","Build a swing from the scraps"},7,{"За качелями теперь ходят со всей улицы.","The whole street comes to use your swing."},"fame"}, -- 8
  {"money","earn",{"За отопление выставили два счёта.","Two heating bills for one month."},{"Сверить квитанции","Compare the receipts"},3,{"Управа приняла ваш способ учёта.","The council adopted your bookkeeping method."},"gov"}, -- 9
  {"teach","intel",{"Соседка не умеет читать письма сына.","A neighbour cannot read her son's letters."},{"Дать уроки за кухонным столом","Teach her in the kitchen"},16,{"Первое письмо она прочитала вам вслух.","She read the next letter aloud to you."},"joy"}, -- 10
  {"eng","repair",{"Печь дымит при восточном ветре.","The stove smokes in an east wind."},{"Поставить колпак","Fit a chimney cap"}}, -- 11
  {"cook","meal",{"Молоко скисло до завтрака.","Milk soured before breakfast."},{"Сделать творог","Make curds"}}, -- 12
  {"build","clean",{"В прихожей вечно грязные следы.","Muddy footprints cover the hall."},{"Положить решётку у входа","Lay a grate outside"}}, -- 13
  {"surv","rest",{"Из щели дует на подушку.","A draught blows across your pillow."},{"Утеплить раму мхом","Pack the frame with moss"}}, -- 14
  {"trade","earn",{"Старый самовар занимает полку.","An old samovar takes up a shelf."},{"Найти коллекционера","Find a collector"}}, -- 15
  {"mind","joy",{"Воробьи свили гнездо над дверью.","Sparrows nest above your door."},{"Приучить их к кормушке","Lure them to a feeder"}}, -- 16
  {"law","gov",{"Сосед подвинул общий забор.","A neighbour moved the fence."},{"Поднять межевой план","Check the boundary map"}}, -- 17
  {"eng","skill",{"Швейная машина рвёт нитку.","The sewing machine snaps its thread."},{"Настроить натяжение","Adjust the tension"}}, -- 18
  {"build","repair",{"Ставни сорвало шквалом.","A squall tore off the shutters."},{"Приладить новые петли","Fit new hinges"}}, -- 19
  {"cook","joy",{"Гости нагрянули без предупреждения.","Guests arrive unannounced."},{"Накрыть стол из остатков","Serve a feast of leftovers"}}, -- 20
  {"manage","rest",{"Никто не хочет убирать двор.","Nobody wants to sweep the yard."},{"Составить график дежурств","Draw up a rota"}}, -- 21
  {"probe","clean",{"В кухне завелась моль.","Moths in the kitchen."},{"Перебрать крупу","Sort the grain"}}, -- 22
  {"money","rest",{"Хозяин прачечной поднял цены.","Laundry prices just rose."},{"Рассчитать расходы на стирку дома","Price out washing at home"}}, -- 23
  {"surv","meal",{"До первых заморозков одна ночь.","One night is left before the first frost."},{"Укрыть грядки во дворе","Cover the yard vegetable beds"}}, -- 24
  {"build","skill",{"На полу гуляют доски.","Loose floorboards shift underfoot."},{"Стянуть пол клиньями","Wedge them tight"}}, -- 25
  {"talk","joy",{"Два жильца спорят о месте для белья.","Two tenants fight over a clothesline."},{"Разделить верёвку по дням","Allocate washing days"}}, -- 26
  {"eng","rest",{"Настенные часы бьют дважды в полночь.","The clock strikes midnight twice."},{"Отладить бой","Reset the chime"}}, -- 27
  {"cook","meal",{"После ярмарки осталась гора яблок.","A heap of apples after the fair."},{"Насушить на зиму","Dry slices for winter"}}, -- 28
  {"probe","earn",{"Под половицей звенит мелочь.","Coins rattle below the floor."},{"Достать монеты крючком","Fish them out with a hook"}}, -- 29
  {"lead","clean",{"Двор забит снегом по калитку.","The yard gate is buried in snow."},{"Расчистить выход вместе","Lead a shovelling party"}}, -- 30
  {"drive","workers",{"Колесо телеги застряло в колее.","A cart wheel is stuck in a rut."},{"Вывести лошадь задним ходом","Back the horse out"}}, -- 31
  {"surv","rest",{"Туман скрыл дорогу с ярмарки.","Fog hides the road home."},{"Идти на колокольный звон","Follow the bells"}}, -- 32
  {"talk","earn",{"Извозчик требует плату за объезд.","The cabman charges for a detour."},{"Уговорить взять обычную цену","Negotiate the usual fare"}}, -- 33
  {"probe","police",{"У колодца лежит связка ключей.","Keys lie beside the well."},{"Найти хозяина по метке","Trace the mark on the ring"}}, -- 34
  {"med","med",{"На площади прохожему стало дурно.","A pedestrian collapses in the square."},{"Позвать фельдшера и помочь","Assist until help arrives"}}, -- 35
  {"trade","meal",{"На рынке отдают помятые груши.","Bruised pears are going free."},{"Выбрать годные для варенья","Select fruit for jam"}}, -- 36
  {"speech","fame",{"На празднике потерялась девочка.","A little girl is lost at the fair."},{"Объявить приметы со сцены","Describe her from the stage"}}, -- 37
  {"build","workers",{"Лужа отрезала вход в лавку.","A puddle blocks the shop door."},{"Перекинуть мостки","Lay a plank crossing"}}, -- 38
  {"money","earn",{"На весах у мясника лишняя гирька.","An extra weight on the butcher's scales."},{"Пересчитать сдачу","Recalculate the change"}}, -- 39
  {"mind","rest",{"Очередь в баню доходит до драки.","The bathhouse queue turns ugly."},{"Предложить номерки","Suggest numbered tickets"}}, -- 40
  {"eng","skill",{"У шарманщика заедает ручка.","The organ grinder's handle sticks."},{"Разобрать привод","Inspect the gears"}}, -- 41
  {"cook","earn",{"Пекарю нужен дегустатор нового хлеба.","The baker needs a taster."},{"Сравнить закваски","Compare sourdough starters"}}, -- 42
  {"surv","meal",{"В низине созрела ежевика.","Blackberries ripen in the hollow."},{"Проложить тропу сквозь колючки","Clear a path through thorns"}}, -- 43
  {"drive","joy",{"В парке сдают лодки без гребцов.","Rowboats for hire in the park."},{"Пройти круг против течения","Row a lap upstream"}}, -- 44
  {"probe","intel",{"На букинистическом развале нет ценников.","Unpriced books on a stall."},{"Отыскать первое издание","Spot a first edition"}}, -- 45
  {"lead","fame",{"Площадку заняли две команды сразу.","Two teams booked the same pitch."},{"Устроить турнир","Organise a tournament"}}, -- 46
  {"fight","joy",{"Силач на ярмарке зовёт желающих.","A strongman invites challengers."},{"Побороться на руках","Try arm wrestling"}}, -- 47
  {"talk","rest",{"Вагон набит, а скамья завалена багажом.","Luggage covers the last train seat."},{"Попросить освободить место","Ask for a seat"}}, -- 48
  {"manage","clean",{"На берегу остался мусор после гулянья.","Litter along the riverbank."},{"Раздать мешки отдыхающим","Hand out cleanup bags"}}, -- 49
  {"speech","joy",{"В клубе не хватает чтеца на вечер.","The club needs a reader tonight."},{"Прочитать басню","Recite a fable"}}, -- 50
  {"eng","earn",{"Фотограф сломал штатив.","A photographer broke a tripod."},{"Сделать складную опору","Make a folding support"}}, -- 51
  {"surv","workers",{"Ветер сорвал рыночный тент с креплений.","The market awning blew loose."},{"Закрепить растяжки","Tighten the guy ropes"}}, -- 52
  {"trade","skill",{"Старьёвщик меняет лоскуты на посуду.","A dealer swaps crockery for scraps."},{"Собрать выгодный набор","Put together a good bundle"}}, -- 53
  {"teach","intel",{"В читальне перепутали карточки.","Library cards are mixed up."},{"Разобрать каталог по темам","Sort the catalogue by subject"}}, -- 54
  {"law","police",{"Почтальон принёс чужую посылку.","A parcel has the wrong address."},{"Оформить возврат","File a return"}}, -- 55
  {"med","health",{"Сапоги натёрли пятки перед дорогой.","Your boots rubbed your heels raw."},{"Зайти в перевязочную","Visit the dressing station"}}, -- 56
  {"probe","joy",{"На афише оторвали название пьесы.","A torn poster lacks its title."},{"Угадать пьесу по актёрам","Guess the play from its cast"}}, -- 57
  {"mind","rest",{"Бродячий пёс боится пройти мимо толпы.","A stray fears the crowd."},{"Отвлечь его игрой","Coax it through with a game"}}, -- 58
  {"cook","meal",{"У мельника есть мешок отрубей.","The miller offers a sack of bran."},{"Испечь дорожные хлебцы","Bake travelling biscuits"}}, -- 59
  {"manage","earn",{"Грузчики перепутали тюки с бельём.","Porters mixed up laundry bundles."},{"Сверить бирки за плату","Sort the tags for a fee"}}, -- 60
  -- Work, in career field order
  {"med","med",{"В приёмной одновременно три тяжёлых больных.","Three critical patients arrive together."},{"Определить очерёдность","Triage the patients"},4,{"Один из спасённых написал в газету.","A survivor wrote to the paper."},"fame"}, -- 61
  {"probe","skill",{"На двух историях болезни одна фамилия.","Two charts bear one surname."},{"Сверить даты осмотра","Check examination dates"}}, -- 62
  {"mind","med",{"Больной боится наркоза.","A patient fears anaesthesia."},{"Объяснить ход операции","Explain the operation"}}, -- 63
  {"manage","workers",{"Ночная смена осталась без белья.","The night ward lacks linen."},{"Открыть резервный склад","Release emergency stock"}}, -- 64
  {"med","skill",{"Показания двух термометров расходятся.","Two thermometers disagree."},{"Проверить приборы","Test the instruments"}}, -- 65
  {"teach","intel",{"Стажёры путают записи в листе обхода.","Trainees mix up ward notes."},{"Провести учебный обход","Lead a practice round"}}, -- 66
  {"law","med",{"Родственник требует чужую карту.","A relative demands a patient's file."},{"Защитить врачебную тайну","Defend confidentiality"}}, -- 67
  {"lead","rest",{"Коллеги третью неделю без выходных.","Staff have missed three days off."},{"Перестроить график","Replan cover"}}, -- 68
  {"probe","police",{"Свидетель описал вывеску, которой уже нет.","A witness recalls a vanished sign."},{"Проверить старые снимки","Check old photos"},6,{"Снимок подтвердил алиби подсудимого.","The photo confirmed the defendant's alibi."},"gov"}, -- 69
  {"law","skill",{"В деле отсутствует подпись переводчика.","The interpreter never signed."},{"Запросить повторное слушание","Request a fresh hearing"}}, -- 70
  {"mind","police",{"Мальчик боится опознать грабителя.","A boy fears identifying a robber."},{"Беседовать при матери","Interview him with his mother"}}, -- 71
  {"probe","fame",{"Две кражи связывает редкий узел.","An unusual knot links two thefts."},{"Сопоставить вещдоки","Compare the exhibits"}}, -- 72
  {"speech","gov",{"Толпа требует немедленной расправы.","A mob demands instant punishment."},{"Объяснить порядок суда","Explain due process"}}, -- 73
  {"law","workers",{"Фабрикант утаил табель смен.","A factory owner hid the timesheets."},{"Истребовать документы","Demand the records"}}, -- 74
  {"manage","police",{"Пропал журнал изъятых вещей.","The evidence log is missing."},{"Восстановить по распискам","Reconstruct it from receipts"}}, -- 75
  {"talk","rest",{"Соседи судятся из-за общего сарая.","Neighbours dispute a shared shed."},{"Предложить мировую","Negotiate a settlement"}}, -- 76
  {"teach","intel",{"Вечерняя группа засыпает после смены.","Night students doze after work."},{"Вести урок на заводских примерах","Use factory examples in class"},14,{"Группа впервые сдала экзамен целиком.","The entire class passed for the first time."},"joy"}, -- 77
  {"mind","skill",{"Ученик прячет тетрадь под столом.","A student hides a notebook."},{"Разобраться после урока","Speak privately after class"}}, -- 78
  {"speech","fame",{"Родители против нового учебника.","Parents oppose a new textbook."},{"Провести открытый урок","Give an open lesson"}}, -- 79
  {"probe","intel",{"Два сочинения совпадают до запятой.","Two essays match word for word."},{"Устроить устный зачёт","Hold an oral test"}}, -- 80
  {"manage","earn",{"Курсы хотят арендовать пустой класс.","Tutors want an empty room."},{"Составить вечернее расписание","Plan evening rentals"}}, -- 81
  {"build","workers",{"У последнего ряда нет парт.","The back row has no desks."},{"Собрать столы со старых складов","Salvage tables from storage"}}, -- 82
  {"teach","skill",{"Старшие смеются над новичками.","Older pupils mock newcomers."},{"Ввести парные задания","Pair up the pupils"}}, -- 83
  {"lead","rest",{"Педсовет спорит уже четвёртый час.","The staff meeting enters hour four."},{"Вынести решение на голосование","Call a vote"}}, -- 84
  {"eng","workers",{"Станок дёргается при остановке.","A machine jolts when stopping."},{"Настоять на проверке тормоза","Insist on a brake inspection"},5,{"За предотвращённую аварию дали премию.","You earned a bonus for preventing a crash."},"earn"}, -- 85
  {"build","skill",{"Под верстаком прогнулся пол.","The floor sags under a workbench."},{"Усилить балки","Reinforce the joists"}}, -- 86
  {"manage","biz",{"Цех простаивает без заготовок.","The workshop lacks blanks."},{"Обменяться запасами с соседним цехом","Swap materials with another shop"}}, -- 87
  {"lead","workers",{"Новичку дали двойную норму.","A newcomer got a double quota."},{"Перераспределить задания","Reassign the work"}}, -- 88
  {"eng","earn",{"Обрезки металла уходят в отходы.","Metal scraps go to waste."},{"Выточить крепёж из обрезков","Turn scraps into fasteners"}}, -- 89
  {"probe","skill",{"Брак появляется только к вечеру.","Defects appear only late in the day."},{"Сравнить сменные журналы","Compare shift logs"}}, -- 90
  {"teach","workers",{"Мастер уходит, чертежей нет.","A foreman retires without drawings."},{"Записать его приёмы","Document the techniques"}}, -- 91
  {"surv","health",{"Из цеха не уходит пыль.","Dust hangs in the workshop."},{"Проверить вытяжку","Check the extractor"}}, -- 92
  {"probe","press",{"Редакции прислали неподписанную ведомость.","An unsigned payroll reaches the paper."},{"Проверить суммы у казначея","Verify it with the treasurer"},8,{"По вашей заметке назначили ревизию.","Your article prompted an audit."},"gov"}, -- 93
  {"speech","fame",{"Заголовок обвиняет невиновного.","A headline blames an innocent man."},{"Переписать первую полосу","Rewrite the front page"}}, -- 94
  {"law","press",{"Цензор вычеркнул половину интервью.","A censor cut half an interview."},{"Оспорить запрет","Appeal the ban"}}, -- 95
  {"eng","skill",{"В тираже пропадает последняя буква.","The last letter vanishes in print."},{"Выставить наборную рамку","Adjust the type frame"}}, -- 96
  {"talk","intel",{"Поэт не разрешает печатать стихи.","A poet withholds permission."},{"Согласовать авторские правки","Negotiate edits"}}, -- 97
  {"manage","earn",{"Рекламодатель опоздал к сдаче номера.","An advertiser missed the deadline."},{"Сверстать вкладыш","Lay out a supplement"}}, -- 98
  {"mind","press",{"После пожара люди избегают репортёров.","Fire victims avoid reporters."},{"Выслушать погорельцев без блокнота","Listen without taking notes"}}, -- 99
  {"probe","skill",{"В некрологе живой человек.","An obituary names a living person."},{"Связаться с семьёй","Contact the family"}}, -- 100
  {"drive","workers",{"На пути повозка с лопнувшей осью.","A broken axle blocks the route."},{"Организовать объезд","Route traffic around it"},3,{"Купцы выбрали ваш обход для перевозок.","Merchants adopted your detour."},"biz"}, -- 101
  {"manage","skill",{"Грузы на два рейса смешались.","Two shipments got mixed up."},{"Разделить партии по накладным","Sort them by waybill"}}, -- 102
  {"talk","earn",{"Пассажиры требуют вернуть плату за задержку.","Passengers demand refunds for a delay."},{"Предложить пересадку","Arrange a connection"}}, -- 103
  {"eng","workers",{"Возле склада оборвался трос.","A cable snapped by the depot."},{"Проверить подъёмник","Inspect the hoist"}}, -- 104
  {"probe","police",{"Вес груза не совпадает с описью.","A load differs from the manifest."},{"Проверить пломбы","Inspect the seals"}}, -- 105
  {"lead","fame",{"В пургу застряла сменная бригада.","A relief crew is stranded in snow."},{"Вывести людей к укрытию","Lead them to shelter"}}, -- 106
  {"drive","skill",{"Поворот у ворот слишком тесный.","A gate turn is too tight."},{"Разметить безопасный заезд","Mark a safe approach"}}, -- 107
  {"surv","rest",{"Ночью на маршруте нет освещения.","The night route is unlit."},{"Поставить сигнальные фонари","Set out signal lamps"}}, -- 108
  {"money","biz",{"Вдове грозит продажа дома за долги.","A widow faces foreclosure."},{"Пересчитать график выплат","Reschedule the debt"},18,{"Семья погасила долг и сохранила дом.","The family paid off the debt and kept the house."},"workers"}, -- 109
  {"probe","skill",{"В балансе лишний ноль.","An extra zero in the accounts."},{"Поднять первичные записи","Trace the original entries"}}, -- 110
  {"talk","biz",{"Вкладчик требует весь вклад наличными.","A depositor wants everything in cash."},{"Согласовать выдачу частями","Negotiate instalments"}}, -- 111
  {"law","police",{"Доверенность выписана после смерти владельца.","A power of attorney postdates a death."},{"Приостановить сделку","Halt the transaction"}}, -- 112
  {"money","earn",{"Две конторы платят за один склад.","Two firms pay for one storeroom."},{"Объединить договоры","Consolidate leases"}}, -- 113
  {"manage","workers",{"Касса закрывается до конца смены.","The till closes before shift end."},{"Ввести выездную выдачу","Arrange on-site payments"}}, -- 114
  {"teach","intel",{"Молодой счетовод ошибается в процентах.","A clerk struggles with interest."},{"Разобрать примеры на счётах","Teach with an abacus"}}, -- 115
  {"probe","gov",{"Одно предприятие числится по трём адресам.","One company lists three addresses."},{"Проверить реестр","Check the register"}}, -- 116
  {"law","gov",{"Посёлок пропал из списка получателей помощи.","A village vanished from the aid list."},{"Восстановить заявку","Reinstate its application"},9,{"В посёлок пришёл первый обоз с мукой.","The village received its first flour shipment."},"workers"}, -- 117
  {"manage","skill",{"Письма копятся из-за новой нумерации домов.","New house numbers delay letters."},{"Составить таблицу адресов","Cross-reference addresses"}}, -- 118
  {"speech","fame",{"Зал не понимает новую пошлину.","A new fee confuses the public."},{"Объяснить на одном примере","Explain with a worked example"}}, -- 119
  {"mind","gov",{"Старик десятый раз приходит с одной жалобой.","An old man files his tenth complaint."},{"Выяснить причину отказов","Investigate earlier refusals"}}, -- 120
  {"probe","police",{"У пропуска два разных оттиска.","A pass carries two different seals."},{"Сверить печати","Verify the stamps"}}, -- 121
  {"lead","workers",{"Два отдела перекладывают жалобу друг на друга.","Two departments pass a complaint back and forth."},{"Назначить ответственного","Assign a case officer"}}, -- 122
  {"money","biz",{"Смету считают по прошлогодним ценам.","The budget uses last year's prices."},{"Пересчитать закупки","Update procurement costs"}}, -- 123
  {"talk","rest",{"За справками собрались с рассвета.","A queue formed at dawn."},{"Открыть запасное окно","Arrange a second counter"}}, -- 124
  {"trade","biz",{"Витрина не привлекает покупателей.","Shoppers pass the window by."},{"Выставить товар по назначению","Group goods by purpose"},4,{"За рост продаж выплатили процент.","You earned commission on higher sales."},"earn"}, -- 125
  {"money","skill",{"Скидка съедает всю прибыль.","A discount wipes out the margin."},{"Посчитать порог заказа","Calculate a minimum order"}}, -- 126
  {"talk","workers",{"Покупатель обвиняет ученика в обсчёте.","A shopper blames the apprentice."},{"Сверить сдачу при свидетелях","Count the change in public"}}, -- 127
  {"probe","police",{"У дорогих часов нет номера.","A costly watch lacks a serial number."},{"Проверить происхождение","Verify its origin"}}, -- 128
  {"manage","earn",{"Очередь за хлебом закрывает соседний прилавок.","A bread queue blocks another stall."},{"Развести потоки покупателей","Redirect shoppers"}}, -- 129
  {"trade","fame",{"Залежалась партия ткани.","Cloth sits unsold."},{"Устроить показ образцов","Hold a sample show"}}, -- 130
  {"mind","biz",{"Постоянный клиент больше не приходит.","A regular stopped coming."},{"Узнать, что его обидело","Find out what went wrong"}}, -- 131
  {"law","gov",{"Поставщик привёз товар без бумаг.","A delivery lacks papers."},{"Потребовать накладную","Demand an invoice"}}, -- 132
  {"cook","biz",{"Банкет перенесли на час раньше.","A banquet moved up an hour."},{"Поменять порядок блюд","Resequence the courses"},6,{"Организатор заказал вам второй банкет.","The organiser booked a second banquet."},"earn"}, -- 133
  {"manage","workers",{"На кухне один повар на весь зал.","One cook faces a full dining room."},{"Распределить простые блюда","Delegate simple dishes"}}, -- 134
  {"cook","skill",{"Вместо сливок привезли молоко.","Milk arrives instead of cream."},{"Переделать рецепт соуса","Adapt the sauce recipe"}}, -- 135
  {"talk","fame",{"Две семьи заказали один стол.","Two families booked one table."},{"Договориться о соседних столиках","Offer adjoining tables"}}, -- 136
  {"surv","meal",{"Запас корма портится от влаги.","Feed is spoiling in damp sacks."},{"Просушить мешки на настиле","Dry it on a platform"}}, -- 137
  {"eng","skill",{"Заклинило ворот у сарая.","A shed winch seized."},{"Заменить втулку","Replace its bushing"}}, -- 138
  {"trade","earn",{"Улов и урожай дешевеют к вечеру.","Fish and produce lose value by dusk."},{"Договориться с засолочной артелью","Find a preserving cooperative"}}, -- 139
  {"lead","workers",{"Сезонных рабочих оставили без обеда.","Seasonal hands have no lunch."},{"Наладить полевую кухню","Set up a field kitchen"}}, -- 140
  -- Family
  {"teach","skill",{"Ребёнок просит научить его считать сдачу.","Your child wants to count change."},{"Сыграть в лавку","Play shop"},5,{"На рынке ребёнок сам заметил ошибку.","Your child caught a mistake at the market."},"bond"}, -- 141
  {"mind","bond",{"Ребёнок боится отвечать у доски.","Your child dreads the blackboard."},{"Порепетировать дома","Rehearse at home"},4,{"Сегодня ребёнок первым поднял руку.","Your child volunteered first today."},"joy"}, -- 142
  {"build","joy",{"На школьную выставку нужна модель моста.","School needs a model bridge."},{"Вместе собрать пролёт","Build a span together"},8,{"Ваш мост выдержал больше всех гирь.","Your bridge held the most weights."},"intel"}, -- 143
  {"talk","bond",{"Ребёнок потерял чужую книгу.","Your child lost a borrowed book."},{"Вместе объясниться с владельцем","Face the owner together"},3,{"Книгу нашли под школьной скамьёй.","The book turned up under a school bench."},"rest"}, -- 144
  {"teach","bond",{"Уроки музыки превращаются в слёзы.","Music lessons end in tears."},{"Подобрать знакомую мелодию","Try a familiar tune"}}, -- 145
  {"med","health",{"В классе ходит простуда.","Colds spread at school."},{"Организовать осмотр","Arrange a check-up"}}, -- 146
  {"manage","rest",{"Занятия совпали с вашей сменой.","Class overlaps your shift."},{"Договориться о другом времени","Arrange another time"}}, -- 147
  {"speech","joy",{"В пьесе ребёнку досталась роль дерева.","Your child plays a tree."},{"Придумать дереву монолог","Write the tree a monologue"}}, -- 148
  {"probe","bond",{"Из копилки исчезла мелочь.","Coins vanished from a piggy bank."},{"Восстановить вместе траты","Trace purchases together"}}, -- 149
  {"trade","meal",{"Школьные завтраки подорожали.","School breakfasts cost more."},{"Собрать общий заказ родителей","Pool orders with parents"}}, -- 150
  {"surv","joy",{"Ребёнок мечтает о походе.","Your child dreams of camping."},{"Разбить лагерь во дворе","Pitch a backyard tent"}}, -- 151
  {"mind","bond",{"После ссоры ребёнок избегает друзей.","After a quarrel your child avoids friends."},{"Придумать, как помириться","Plan a reconciliation"}}, -- 152
  {"eng","skill",{"У игрушечного поезда слетели колёса.","Toy train wheels fell off."},{"Показать, как устроена ось","Explain how an axle works"}}, -- 153
  {"law","gov",{"В школьном списке неверный год рождения.","School records show the wrong birth year."},{"Исправить запись","Correct the entry"}}, -- 154
  {"lead","workers",{"Ребятам негде играть в мяч.","Children have nowhere to play ball."},{"Добиться места во дворе","Secure a yard space"}}, -- 155
  {"cook","meal",{"Ребёнок отказывается от каши.","Your child refuses porridge."},{"Приготовить завтрак вместе","Make breakfast together"}}, -- 156
  {"teach","intel",{"Ребёнку скучно с обычным букварём.","The primer bores your child."},{"Составить азбуку из вывесок","Make a street-sign alphabet"}}, -- 157
  {"money","skill",{"Ребёнок копит на коньки.","Your child saves for skates."},{"Завести тетрадь сбережений","Start a savings book"}}, -- 158
  {"drive","bond",{"Велосипед пока велик ребёнку.","The bicycle is too big."},{"Научить держать равновесие","Teach balance"}}, -- 159
  {"talk","rest",{"Ребёнок хочет сменить кружок посреди года.","Your child wants a different club."},{"Найти пробное занятие","Find a trial lesson"}}, -- 160
  {"mind","bond",{"Любимый человек скучает по родным.","Your partner misses home."},{"Тайком позвать родных в гости","Plan a surprise reunion"},6,{"Родные предложили помощь по хозяйству.","Relatives offered help at home."},"rest"}, -- 161
  {"money","earn",{"Вы по-разному видите семейный бюджет.","Your budgets clash."},{"Завести общий конверт","Try a shared envelope"},10,{"Первую общую покупку выбрали без спора.","You agreed on your first joint purchase."},"bond"}, -- 162
  {"speech","joy",{"Приближается годовщина знакомства.","Your anniversary approaches."},{"Сочинить песню для двоих","Write a duet"},12,{"Теперь это ваша семейная песня.","The duet became your family song."},"bond"}, -- 163
  {"manage","rest",{"Вы с партнёром работаете в разные часы.","Your schedules barely overlap."},{"Согласовать общий выходной","Arrange a shared day off"}}, -- 164
  {"talk","bond",{"Вас зовут в гости, дома хотят тишины.","Friends invite you out, your partner wants quiet."},{"Договориться о коротком визите","Agree on a short visit"}}, -- 165
  {"cook","joy",{"Партнёр вспоминает блюдо из детства.","Your partner misses a childhood dish."},{"Восстановить рецепт по памяти","Recreate it from memories"}}, -- 166
  {"build","repair",{"Дома нужен второй рабочий уголок.","You both need work space."},{"Отгородить часть комнаты","Partition the room"}}, -- 167
  {"probe","bond",{"Пропала записка с первого свидания.","A note from your first date is missing."},{"Перебрать старые карманы","Search old coat pockets"}}, -- 168
  {"teach","joy",{"Партнёр хочет освоить новый танец.","Your partner wants to dance."},{"Разучить шаги вдвоём","Learn the steps together"}}, -- 169
  {"trade","earn",{"Партнёру предложили невыгодный обмен.","A bad swap tempts your partner."},{"Найти встречное предложение","Find a counteroffer"}}, -- 170
  {"law","rest",{"Родственники спорят о фамилии после свадьбы.","Relatives dispute married names."},{"Разъяснить права пары","Explain the couple's rights"}}, -- 171
  {"surv","meal",{"Вместе набрали грибов на целую зиму.","You gathered a winter's worth of mushrooms."},{"Рассортировать урожай","Sort the haul"}}, -- 172
  {"mind","rest",{"В семье ревнуют к вашей работе.","Work makes your partner jealous."},{"Обсудить границы рабочего дня","Agree on work boundaries"}}, -- 173
  {"lead","bond",{"Все домашние дела легли на одного.","One of you does all the chores."},{"Поделить обязанности","Divide responsibilities"}}, -- 174
  {"eng","skill",{"Партнёр хочет свой ткацкий станок.","Your partner wants a loom."},{"Сделать пробную раму","Make a trial frame"}}, -- 175
  {"probe","intel",{"В семейном альбоме лица без имён.","Family portraits have no names."},{"Расспросить родню и подписать","Ask relatives to identify faces"},20,{"Нашёлся дальний родственник с другой половиной альбома.","A cousin found the other half of the album."},"bond"}, -- 176
  {"med","health",{"Родной человек жалуется на усталость.","A relative complains of fatigue."},{"Пойти вместе к врачу","Visit the doctor together"},7,{"Повторный осмотр снял тревогу семьи.","A follow-up put the family at ease."},"rest"}, -- 177
  {"law","gov",{"У родных пропала выписка на землю.","Family land papers are missing."},{"Запросить архивную копию","Request an archive copy"},24,{"Возвращена излишняя земельная пошлина.","The excess land fee was refunded."},"earn"}, -- 178
  {"speech","bond",{"На семейном ужине всплыла старая ссора.","An old feud resurfaces at supper."},{"Рассказать смешную историю","Break the tension with a story"}}, -- 179
  {"cook","meal",{"Родным привезли мешок муки.","Relatives received a sack of flour."},{"Устроить общую выпечку","Bake together"}}, -- 180
  {"build","repair",{"Крыльцо у родни покосилось.","The family porch leans."},{"Поднять просевший угол","Raise the sinking corner"}}, -- 181
  {"trade","earn",{"Родственники продают старое пианино.","Relatives are selling a piano."},{"Найти покупателя среди музыкантов","Find a musician buyer"}}, -- 182
  {"manage","rest",{"Ухаживать за старшими некому.","Elders need regular care."},{"Распределить визиты","Schedule family visits"}}, -- 183
  {"talk","bond",{"Родня уговаривает вас вернуться домой.","Relatives press you to return home."},{"Объяснить свои планы","Explain your plans"}}, -- 184
  {"teach","intel",{"Родные хотят читать новую газету сами.","Relatives struggle with a newspaper."},{"Научить разбирать мелкий шрифт","Practise reading small print"}}, -- 185
  {"money","skill",{"Родственник не понимает договор займа.","A relative is confused by a loan."},{"Разобрать условия по строкам","Go through the terms together"}}, -- 186
  {"mind","joy",{"Родные стесняются праздновать юбилей.","Relatives shy away from a jubilee."},{"Устроить скромное чаепитие","Arrange a quiet tea"}}, -- 187
  {"drive","workers",{"Для родни нужно перевезти мебель.","Family furniture needs moving."},{"Договориться о попутной телеге","Arrange a return-load cart"}}, -- 188
  {"eng","clean",{"У родных течёт рукомойник.","The family washstand leaks."},{"Заменить клапан","Change the valve"}}, -- 189
  {"surv","meal",{"Родные прислали семена без подписей.","Relatives sent unlabelled seeds."},{"Разобрать их по видам","Identify the varieties"}}, -- 190
  -- Community
  {"speech","bond",{"Друг просит произнести речь на свадьбе.","A friend needs a wedding speech."},{"Сочинить тост без банальностей","Write a personal toast"},5,{"Гости пересказывают ваш тост в клубе.","Guests repeat your toast at the club."},"fame"}, -- 191
  {"money","bond",{"Знакомому отказали в рассрочке.","A friend was denied credit."},{"Составить план погашения","Draw up a payment plan"},9,{"За помощь со счётами пришёл гонорар.","A fee arrived for your bookkeeping."},"earn"}, -- 192
  {"teach","intel",{"Знакомый готовится к экзамену на почте.","A friend has a postal exam."},{"Устроить пробный диктант","Practise dictation"},6,{"Из почтового отделения прислали рекомендацию.","The post office sent a reference."},"rec"}, -- 193
  {"mind","bond",{"Знакомого избегают после скандала.","A scandal isolated an acquaintance."},{"Пригласить за общий стол","Invite them to dinner"},12,{"Компания снова собирается без ссор.","Your circle meets peacefully again."},"rest"}, -- 194
  {"build","workers",{"Друг открывает лавку без прилавка.","A friend's shop lacks a counter."},{"Собрать стойку из ящиков","Stack crates into a stand"},8,{"Из лавки прислали корзину гостинцев.","The shop sent a basket of treats."},"meal"}, -- 195
  {"probe","bond",{"Чужую карикатуру приписали знакомому.","A friend is blamed for a cartoon."},{"Сравнить подписи","Compare signatures"}}, -- 196
  {"talk","joy",{"Два друга выбрали один день для праздника.","Friends booked clashing parties."},{"Объединить застолья","Combine the celebrations"}}, -- 197
  {"eng","skill",{"Знакомый хочет печатать визитки.","A contact wants calling cards."},{"Наладить ручной пресс","Set up a hand press"}}, -- 198
  {"trade","biz",{"Друг не может продать велосипед.","A friend's bicycle will not sell."},{"Показать товар у проходной","Show it at the factory gate"}}, -- 199
  {"surv","bond",{"Знакомый впервые идёт в лес.","A friend is new to the woods."},{"Научить читать зарубки","Explain trail marks"}}, -- 200
  {"law","gov",{"Знакомого вызывают как свидетеля.","A friend must testify."},{"Подготовить его к слушанию","Prepare them for the hearing"}}, -- 201
  {"cook","joy",{"Друг устраивает ужин с крохотным бюджетом.","A friend has little dinner money."},{"Составить меню из трёх блюд","Plan three cheap courses"}}, -- 202
  {"manage","workers",{"У знакомого пропали помощники перед переездом.","A friend's moving crew vanished."},{"Собрать добровольцев","Recruit volunteers"}}, -- 203
  {"mind","rest",{"Друг снова жалуется на бессонницу.","A friend cannot sleep."},{"Предложить вечерние прогулки","Plan evening walks"}}, -- 204
  {"speech","press",{"Знакомый хочет опубликовать воспоминания.","A friend has a memoir draft."},{"Отредактировать первую главу","Edit the first chapter"}}, -- 205
  {"drive","bond",{"Знакомый боится первой поездки на поезде.","A friend fears a first train trip."},{"Проводить до места в вагоне","Escort them to their seat"}}, -- 206
  {"lead","fame",{"Вашего друга не принимают в клуб.","A club rejected your friend."},{"Выступить поручителем","Stand as sponsor"}}, -- 207
  {"med","med",{"Знакомому трудно добраться до амбулатории.","A friend cannot reach the clinic."},{"Организовать визит врача","Arrange a house call"}}, -- 208
  {"teach","skill",{"Друг предлагает учиться вместе по вечерам.","A friend proposes joint study."},{"Составить программу обмена знаниями","Plan a skills exchange"}}, -- 209
  {"talk","bond",{"Знакомый вернул разбитую вазу.","A friend returned a broken vase."},{"Найти способ возместить ущерб","Agree on fair compensation"}}, -- 210
  {"probe","police",{"Другу пришло письмо с чужой печатью.","A friend received a suspicious letter."},{"Установить отправителя","Identify the sender"}}, -- 211
  {"money","earn",{"Вам с приятелем предлагают общий подряд.","You and a friend get a joint offer."},{"Разделить смету по работам","Split the quote by task"}}, -- 212
  {"build","bond",{"У знакомого нет места для книг.","A friend ran out of book space."},{"Повесить угловые полки","Fit corner shelves"}}, -- 213
  {"mind","joy",{"Друг не решается выйти на сцену.","A friend has stage fright."},{"Поддержать из первого ряда","Cheer from the front row"}}, -- 214
  {"trade","meal",{"Приятель раздобыл лишнюю рыбу.","A friend has surplus fish."},{"Выменять часть на овощи","Swap some for vegetables"}}, -- 215
  {"speech","intel",{"Знакомый путает слова в публичном отчёте.","A friend stumbles over a report."},{"Отрепетировать вопросы зала","Rehearse audience questions"}}, -- 216
  {"manage","rest",{"Еженедельные встречи стали утомлять всех.","Weekly meetings exhaust everyone."},{"Устроить встречу без программы","Host an unstructured gathering"}}, -- 217
  {"law","workers",{"Знакомому задерживают расчёт.","A friend is owed final wages."},{"Помочь написать претензию","Draft a claim"}}, -- 218
  {"eng","earn",{"Другу нужно отвезти товар на ярмарку.","A friend needs fair transport."},{"Приспособить тележку для груза","Adapt a cart for freight"}}, -- 219
  {"talk","bond",{"Старый знакомый обиделся на вашу шутку.","A joke offended an old friend."},{"Извиниться при всей компании","Apologise in front of everyone"}}, -- 220
  {"lead","workers",{"Соседи собирают добровольную пожарную дружину.","The street forms a fire brigade."},{"Взяться за обучение команды","Train the volunteers"},15,{"Дружина спасла от огня три дома.","The brigade saved three homes."},"fame"}, -- 221
  {"speech","press",{"Местный листок ищет хроникёра двора.","A paper seeks neighbourhood news."},{"Написать первый очерк","Write a column"},4,{"Редактор оплатил ещё три заметки.","The editor paid for three more columns."},"earn"}, -- 222
  {"teach","intel",{"На окраине нет вечерних занятий.","The outskirts lack evening classes."},{"Открыть кружок грамоты","Start a literacy group"},19,{"Учителя рекомендовали вас директору.","Teachers sent a reference to the headmaster."},"rec"}, -- 223
  {"trade","meal",{"На площади раздают непроданные овощи.","Unsold vegetables are going free."},{"Собрать корзины для вдов","Pack baskets for widows"},5,{"Приход отметил вашу помощь семьям.","The parish recognised your aid."},"church"}, -- 224
  {"build","fame",{"На пустыре хотят устроить летний театр.","Neighbours dream of an outdoor theatre."},{"Помочь поставить сцену","Help build a stage"},11,{"На премьере вам оставили первый ряд.","A front-row seat awaits you at the premiere."},"joy"}, -- 225
  {"talk","rest",{"В очереди новичков гонят в конец.","Newcomers get pushed to the back."},{"Предложить общий список","Propose a sign-up sheet"}}, -- 226
  {"money","gov",{"Касса взаимопомощи не сходится.","The mutual fund ledger is off."},{"Проверить взносы","Audit the contributions"}}, -- 227
  {"cook","workers",{"Добровольцы возвращаются с расчистки дороги.","Volunteers return from clearing a road."},{"Сварить на всех похлёбку","Cook a pot of stew"}}, -- 228
  {"mind","joy",{"В доме престарелых отменили концерт.","A retirement home lost its concert."},{"Собрать вечер рассказов","Host a storytelling night"}}, -- 229
  {"probe","fame",{"Историки ищут место старой мельницы.","Historians seek the old mill."},{"Сопоставить карту и берег","Compare the map and riverbank"}}, -- 230
  {"drive","earn",{"Гостей выставки некому встретить.","Exhibition visitors need a guide."},{"Предложить услуги проводника","Offer a guided route"}}, -- 231
  {"lead","intel",{"Читальню собираются закрыть по воскресеньям.","The library may close Sundays."},{"Организовать дежурства читателей","Recruit volunteer readers"}}, -- 232
  {"manage","clean",{"Соседние дворы делят мусорную площадку.","Two yards share one refuse area."},{"Согласовать вывоз","Schedule collections"}}, -- 233
  {"speech","workers",{"Рабочие просят прочесть им договор вслух.","Workers need a contract read aloud."},{"Объяснить спорные пункты","Explain disputed terms"}}, -- 234
  {"med","health",{"Спортивный клуб ищет помощников.","A sports club seeks assistants."},{"Пройти курс первой помощи","Take a first-aid course"}}, -- 235
  {"law","gov",{"Уличному оркестру запретили играть.","Street musicians were banned."},{"Получить разрешение на выступление","Apply for a performance permit"}}, -- 236
  {"surv","fame",{"На прогулке отстал пожилой турист.","An elderly walker is missing."},{"Организовать поиск по следам","Lead a tracking party"}}, -- 237
  {"eng","skill",{"Для праздника нужен фонарь с цветными стёклами.","A festival needs coloured lights."},{"Собрать поворотную рамку","Build a rotating frame"}}, -- 238
  {"fight","workers",{"Подростки ссорятся из-за правил борьбы.","Teenagers dispute wrestling rules."},{"Показать честный поединок","Demonstrate a fair match"}}, -- 239
  {"talk","church",{"Приют не может пристроить щенков.","A shelter has homeless puppies."},{"Найти семьи на базаре","Find homes at the market"}}, -- 240
  -- Crime
  {"probe","police",{"В толпе срезали ремешок сумки.","A bag strap was cut in the crowd."},{"Запомнить приметы вора","Memorise the thief's features"},5,{"Хозяин сумки передал вознаграждение.","The owner sent a reward."},"earn"}, -- 241
  {"law","gov",{"Вам прислали записку: просят подтвердить ложное алиби.","A note asks you to confirm a false alibi."},{"Отдать записку следователю","Hand the note to an investigator"},10,{"Записка помогла раскрыть сговор.","The note exposed a conspiracy."},"police"}, -- 242
  {"talk","workers",{"Вымогатель требует дань у торговки.","A vendor faces extortion."},{"Собрать свидетелей","Rally witnesses"},7,{"Торговцы предложили вам поручительство.","Market traders vouched for you."},"biz"}, -- 243
  {"fight","fame",{"У подъезда грабят курьера.","A courier is being robbed."},{"Отвлечь нападающего","Distract the attacker"},3,{"Курьерская служба дала вам рекомендацию.","The delivery office provided a reference."},"rec"}, -- 244
  {"money","biz",{"На рынке расплачиваются фальшивками.","Forged notes circulate in the market."},{"Сверить купюры в банке","Verify the notes at a bank"},6,{"Банк установил источник подделок.","The bank traced the forgeries."},"police"}, -- 245
  {"probe","press",{"Кто-то подменил итоги лотереи.","Lottery results were switched."},{"Найти дубликат списка","Find a duplicate list"}}, -- 246
  {"mind","police",{"Пропавший мальчик боится назвать адрес.","A lost boy fears giving his address."},{"Заслужить его доверие","Gain his trust"}}, -- 247
  {"lead","workers",{"Складу грозят поджогом.","A warehouse faces an arson threat."},{"Организовать ночное дежурство","Organise a night watch"}}, -- 248
  {"speech","gov",{"Вора собираются судить прямо на рынке.","A market crowd wants instant justice."},{"Позвать [1920:городового|постового]","Call a constable"}}, -- 249
  {"law","police",{"Полицейский требует плату без квитанции.","An officer demands an unreceipted fee."},{"Потребовать номер протокола","Ask for the report number"}}, -- 250
  {"eng","skill",{"Сломан замок общественной кассы.","A public cashbox lock is broken."},{"Зафиксировать следы взлома","Document signs of forced entry"}}, -- 251
  {"drive","police",{"Извозчик увёз чужой сундук.","A cab left with the wrong trunk."},{"Догнать экипаж","Catch the cab"}}, -- 252
  {"probe","intel",{"Продают рукопись с печатью библиотеки.","A manuscript bears a library seal."},{"Разыскать владельца","Trace the owner"}}, -- 253
  {"talk","rest",{"Шантажист грозит напечатать нелепый слух.","A blackmailer threatens a silly rumour."},{"Открыто рассказать правду","Tell the truth publicly"}}, -- 254
  {"manage","workers",{"За сутки исчезли три ящика с пайками.","Three ration crates went missing."},{"Сверить списки получателей","Audit distribution lists"}}, -- 255
  {"sneak","dirty",{"На причале отложили ящик без накладной.","An unlisted crate waits at the dock."},{"Взяться за тайную доставку","Accept a secret delivery"},4,{"На пристани узнали носильщика и заговорили о вас.","A porter was recognised and your name came up."},"risk"}, -- 256
  {"money","dirty",{"Делец ищет подставного получателя перевода.","A dealer needs a front for a transfer."},{"Согласиться за долю","Take a cut"},9,{"Соучастник потребовал свою часть перевода.","An accomplice claimed a share."},"debt"}, -- 257
  {"talk","dirty",{"За молчание о краже предлагают деньги.","Someone offers hush money over a theft."},{"Взять отступные","Accept the money"},12,{"Вор назвал сообщников на допросе.","The thief named accomplices under questioning."},"risk"}, -- 258
  {"trade","dirty",{"Скупщик ищет продавца краденых часов.","A fence needs a seller for stolen watches."},{"Взяться за сбыт","Sell the watches"},3,{"Скупщик удержал комиссию за риск.","The fence collected a risk premium."},"debt"}, -- 259
  {"speech","dirty",{"Игроки нанимают зазывалу в нечестный клуб.","A crooked club needs a tout."},{"Завлечь публику","Draw a crowd"},6,{"Проигравшиеся вспомнили ваше лицо.","The losers remembered your face."},"shame"}, -- 260
  {"drive","dirty",{"Нужен возница для сомнительного груза.","A dubious load needs a driver."},{"Принять ночной рейс","Take the night shift"}}, -- 261
  {"sneak","dirty",{"Билетёр предлагает пропускать без билета.","An usher proposes unrecorded admissions."},{"Поделиться выручкой","Split the takings"}}, -- 262
  {"manage","dirty",{"На торгах ищут мнимого покупателя.","An auction needs a fake bidder."},{"Сыграть роль богача","Play a wealthy buyer"}}, -- 263
  {"law","dirty",{"Подрядчик хочет скрыть нарушение.","A contractor wants a violation buried."},{"Поставить подпись за плату","Sign for a fee"}}, -- 264
  {"probe","dirty",{"За чужие письма сулят премию.","Private letters fetch a bounty."},{"Передать переписку","Hand them over"}}, -- 265
  {"trade","dirty",{"Старую ткань выдают за новую.","Used fabric is sold as new."},{"Стать компаньоном","Join the scheme"}}, -- 266
  {"mind","dirty",{"Самозванцу нужен убедительный свидетель.","An impostor wants a convincing witness."},{"Подтвердить чужую личность","Vouch for the false identity"}}, -- 267
  {"lead","dirty",{"Скупщик нанимает толпу сорвать продажу.","A broker hires a crowd to disrupt a sale."},{"Возглавить шум","Lead the disruption"}}, -- 268
  {"money","dirty",{"Бухгалтер предлагает делить мнимые расходы.","An accountant offers fictitious expenses."},{"Вписаться в ведомость","Join the payroll"}}, -- 269
  {"talk","dirty",{"Посредник торгует местами в очереди.","A broker sells queue positions."},{"Стать его помощником","Act as an assistant"}}, -- 270
  -- Civic life
  {"speech","gov",{"Обсуждают закрытие бесплатной бани.","The free bathhouse faces closure."},{"Защитить льготные часы","Defend free hours"},9,{"Баня снова принимает по воскресеньям.","Sunday baths are free again."},"clean"}, -- 271
  {"law","workers",{"В проекте устава нет выходных для подённых.","New rules omit rest days for labourers."},{"Внести поправку","Propose an amendment"},16,{"Поправку о выходном утвердили.","The rest-day amendment passed."},"rest"}, -- 272
  {"money","biz",{"Купцы оспаривают новый сбор на мост.","Traders dispute the bridge toll."},{"Предложить шкалу по весу","Suggest a weight-based toll"},10,{"Управа опробовала вашу шкалу на переправе.","The council tested your scale at the crossing."},"gov"}, -- 273
  {"probe","press",{"Из протокола исчезло выступление оппозиции.","An opposition speech is missing from the minutes."},{"Найти стенограмму","Find the transcript"},3,{"Газета назвала вас источником публикации.","The paper credited you as its source."},"fame"}, -- 274
  {"lead","workers",{"На сходе нет делегатов от окраины.","The outskirts have no delegates."},{"Организовать второе собрание","Convene another assembly"},7,{"Окраина получила место в комиссии.","The outskirts gained a committee seat."},"gov"}, -- 275
  {"talk","gov",{"Рынок хотят перенести к кладбищу.","The market may move to the cemetery gate."},{"Предложить другое место","Suggest another site"},6,{"Торговцы открыли ряд у новой площади.","Traders opened stalls by the new square."},"biz"}, -- 276
  {"manage","med",{"Амбулатория просит участок для пристройки.","The clinic needs land to expand."},{"Собрать подписи пациентов","Gather patient signatures"},20,{"В новом крыле провели бесплатный осмотр.","The new wing held free check-ups."},"health"}, -- 277
  {"teach","intel",{"Детей сезонных рабочих не берут в школу.","Seasonal workers' children cannot enrol."},{"Добиться пробного класса","Petition for a trial class"},14,{"Новый класс принял двадцать учеников.","Twenty pupils joined the new class."},"workers"}, -- 278
  {"law","police",{"В списках избирателей есть умершие.","The electoral roll lists dead voters."},{"Запросить сверку","Request a review"},5,{"Результаты проверки напечатаны на первой полосе.","The audit made the front page."},"press"}, -- 279
  {"speech","fame",{"Кандидаты избегают вопроса о ценах.","Candidates avoid discussing prices."},{"Организовать открытые дебаты","Host an open debate"},8,{"Вас пригласили вести ещё одни дебаты.","You were asked to chair another debate."},"intel"}, -- 280
  {"money","gov",{"Казна оплачивает пустующее здание.","The town pays for an empty building."},{"Предложить сдавать его в аренду","Propose leasing it"}}, -- 281
  {"mind","workers",{"Митингующие не доверяют посреднику.","Protesters distrust their mediator."},{"Выслушать обе стороны","Hear both sides"}}, -- 282
  {"lead","church",{"Спор о земле расколол приход.","Land disputes split the parish."},{"Созвать совет старейшин","Convene the elders"}}, -- 283
  {"talk","biz",{"Уличные торговцы против единой лицензии.","Street vendors oppose a single licence."},{"Предложить сезонный пропуск","Suggest seasonal permits"}}, -- 284
  {"probe","gov",{"Подряд выиграл родственник чиновника.","An official's relative won a contract."},{"Запросить список участников","Request the bidder list"}}, -- 285
  {"manage","intel",{"Библиотеку хотят превратить в архив.","The library may become an archive."},{"Разработать совместный план","Plan shared use"}}, -- 286
  {"speech","press",{"Печатать ответы читателей запретили.","Readers' replies were banned."},{"Зачитать их на площади","Read them in the square"}}, -- 287
  {"law","workers",{"Ночное собрание жильцов разогнали.","A tenants' meeting was dispersed."},{"Обжаловать запрет собраний","Challenge the ban"}}, -- 288
  {"eng","gov",{"Городу навязывают дорогой проект освещения.","The city faces a costly lighting proposal."},{"Сравнить расходы двух схем","Compare two designs"}}, -- 289
  {"manage","police",{"Участок перегружен мелкими жалобами.","Minor claims swamp the station."},{"Предложить службу примирения","Propose mediation"}}, -- 290
  {"lead","gov",{"Ваш заместитель уходит перед отчётом.","Your deputy quits before reporting day."},{"Подобрать временную замену","Choose an acting deputy"}}, -- 291
  {"money","biz",{"Совет требует от мэра снизить арендный сбор.","Council wants you to cut rental fees."},{"Защитить поэтапное снижение","Argue for phased cuts"}}, -- 292
  {"law","press",{"Мэрию обвиняют в закрытых закупках.","Your office faces procurement complaints."},{"Открыть заседание для прессы","Admit the press"}}, -- 293
  {"speech","workers",{"Рабочие требуют личного ответа мэра.","Workers demand an answer from their mayor."},{"Выступить у проходной","Speak at the factory gate"}}, -- 294
  {"manage","med",{"Две больницы просят один участок у мэрии.","Two hospitals petition you for one site."},{"Организовать совместный приём","Arrange shared admissions"}}, -- 295
  -- Wealth
  {"money","earn",{"Банк предлагает долю в новом складе.","A bank offers a warehouse stake."},{"Проверить расчёт доходности","Audit projected returns"},18,{"Склад выплатил первый дивиденд.","The warehouse paid its first dividend."},"earn"}, -- 296
  {"trade","intel",{"На аукционе продают архив учёного.","A scholar's archive goes to auction."},{"Выкупить для читальни","Buy it for a reading room"},22,{"Ваше имя появилось на обложке каталога.","Your name appeared on the catalogue."},"fame"}, -- 297
  {"build","workers",{"Старый флигель годится для дешёвых комнат.","An old wing could house tenants cheaply."},{"Профинансировать переделку","Fund the conversion"},15,{"На ваш пример ссылается союз домовладельцев.","The landlords' guild cites your example."},"biz"}, -- 298
  {"med","med",{"Клинике нужен меценат для нового кабинета.","A clinic needs a patron."},{"Снарядить кабинет","Equip an examination room"},12,{"Вас пригласили на первый осмотр.","You received the first check-up."},"health"}, -- 299
  {"speech","press",{"На благотворительном вечере ждут первого взноса.","A benefit needs an opening donation."},{"Объявить сбор со сцены","Launch the appeal on stage"},4,{"На собранные деньги открыли столовую.","Donations opened a soup kitchen."},"church"}, -- 300
  {"teach","intel",{"Отличнику нечем платить за пансион.","A top pupil cannot afford board."},{"Учредить стипендию","Endow a scholarship"},30,{"Директор училища рекомендует вас всем знакомым.","The headmaster recommends you to everyone he knows."},"rec"}, -- 301
  {"law","gov",{"Два брокера продают вам один участок.","Two brokers offer you the same land."},{"Заказать проверку прав","Commission a title check"},7,{"Вернулся первый залог за землю.","Your land deposit was returned."},"earn"}, -- 302
  {"eng","biz",{"Мастер предлагает опытный пресс.","A maker offers a prototype press."},{"Оплатить испытания","Fund a trial"},13,{"Отчёт испытателей раскрыл слабость конструкции.","The test report revealed a design flaw."},"skill"}, -- 303
  {"manage","workers",{"Артели не хватает оборотных средств.","A cooperative lacks working capital."},{"Открыть фонд взаимопомощи","Set up a mutual fund"},16,{"Артель расплатилась частью урожая.","The cooperative sent a share of the harvest."},"meal"}, -- 304
  {"probe","fame",{"На продажу выставлена спорная картина.","A disputed painting goes on sale."},{"Оплатить экспертизу","Pay for authentication"},9,{"Эксперт нашёл подпись под рамой.","The expert uncovered a signature."},"intel"}, -- 305
  {"trade","biz",{"Типография предлагает выкупить весь тираж книги.","A printer offers an entire edition."},{"Разместить заказ по подписке","Arrange subscriptions"}}, -- 306
  {"lead","workers",{"Ремесленной премии нужен покровитель и жюри.","A craft prize needs a patron and a jury."},{"Собрать жюри мастеров","Recruit a jury of artisans"}}, -- 307
  {"speech","fame",{"Оркестру не хватает зала для премьеры.","An orchestra needs a premiere venue."},{"Арендовать зал на вечер","Rent a hall for the evening"}}, -- 308
  {"money","skill",{"Страховщик удвоил взнос за ценности.","Insurance on valuables doubled."},{"Заказать независимую оценку","Commission an appraisal"}}, -- 309
  {"mind","joy",{"Дом отдыха продаёт места на весь сезон.","A resort offers season passes."},{"Выбрать тихий заезд","Book a quiet week"}}, -- 310
  {"manage","church",{"Благотворительная кухня закрылась без топлива.","A charity kitchen ran out of fuel."},{"Закупить дрова оптом","Buy firewood in bulk"}}, -- 311
  {"probe","police",{"Вашей фамилией прикрывают ложный сбор.","A fake appeal uses your name."},{"Нанять поверенного","Hire a solicitor"}}, -- 312
  {"cook","joy",{"Повара соревнуются за право вести ваш ужин.","Cooks compete to cater your dinner."},{"Заказать слепую дегустацию","Arrange a blind tasting"}}, -- 313
  {"talk","intel",{"Гастролёры не могут оплатить дорогу домой.","A troupe needs return fares."},{"Выкупить места на прощальный концерт","Buy seats for a farewell show"}}, -- 314
  {"build","fame",{"В парке не на что восстановить беседку.","A park gazebo lacks repair funds."},{"Заказать проект реставрации","Commission restoration plans"}}, -- 315
  {"surv","rest",{"Продаётся участок под летний сад.","A summer garden plot is for sale."},{"Проверить почву до покупки","Test the soil first"}}, -- 316
  {"drive","joy",{"Частная конюшня распродаёт экипажи.","A stable is selling carriages."},{"Заказать пробную поездку","Arrange a test ride"}}, -- 317
  {"trade","earn",{"Купцы собирают пай на дальний караван.","Merchants pool a caravan fund."},{"Выторговать долю в прибыли","Negotiate a profit share"}}, -- 318
  {"law","biz",{"Компаньон предлагает устную сделку на год.","A partner proposes a verbal deal."},{"Оформить договор у нотариуса","Pay for a notarised agreement"}}, -- 319
  {"money","gov",{"Казначей предлагает городской заём.","The treasury offers municipal bonds."},{"Сравнить сроки облигаций","Compare maturities"}}, -- 320
  {"lead","med",{"Врач просит оплатить выезд в деревню.","A doctor needs rural travel funds."},{"Снарядить бригаду","Equip a visiting team"}}, -- 321
  {"teach","fame",{"Клуб ищет покровителя шахматного турнира.","A chess tournament seeks a patron."},{"Внести призовой фонд","Fund the prizes"}}, -- 322
  {"eng","workers",{"В прачечной нет денег на новый котёл.","A laundry cannot afford a boiler."},{"Оплатить монтаж","Cover installation costs"}}, -- 323
  {"talk","press",{"Издатель предлагает именную колонку.","A publisher offers a named column."},{"Заказать цикл интервью","Sponsor an interview series"}}, -- 324
  {"manage","clean",{"Набережная завалена строительным мусором.","Rubble covers the promenade."},{"Нанять бригаду уборщиков","Hire a cleanup crew"}}, -- 325
  -- Hardship
  {"cook","meal",{"На кухне ночлежки остались одни корки.","Only crusts remain in the shelter kitchen."},{"Сварить хлебную похлёбку","Make bread soup"},2,{"Пекарь стал оставлять для вас хлеб.","The baker set bread aside for you."},"meal"}, -- 326
  {"build","earn",{"Лавочник отдаёт сломанные ящики.","A shop discards broken crates."},{"Починить и вернуть за плату","Mend and resell them"},5,{"Лавочник поручился за вас перед мастером.","The shopkeeper recommended you to a carpenter."},"rec"}, -- 327
  {"talk","workers",{"За бесплатным углём стоит очередь.","A crowd queues for free coal."},{"Выпросить остатки для двора","Ask for leftovers for the yard"},4,{"В ответ соседи поделились топливом.","Neighbours shared fuel in return."},"rest"}, -- 328
  {"surv","meal",{"На убранном поле остались колосья.","Grain remains after harvest."},{"Спросить разрешение на сбор","Ask to glean the field"},3,{"Фермер позвал на оплачиваемую уборку.","The farmer paid you for harvest work."},"earn"}, -- 329
  {"law","gov",{"Заявление о пособии вернули без объяснений.","Your relief claim came back unexplained."},{"Подать жалобу","Appeal the decision"},6,{"Назначена разовая помощь из казны.","The town granted emergency aid."},"earn"}, -- 330
  {"money","rest",{"Долги в бакалейной книге задвоились.","Grocer's tabs list duplicate debts."},{"Сверить покупки","Check each purchase"}}, -- 331
  {"teach","meal",{"Семья предлагает ужин за урок счёта.","A family offers supper for a lesson."},{"Объяснить дроби на яблоках","Teach fractions with apples"}}, -- 332
  {"trade","clean",{"У старьёвщика залежались тёплые вещи.","A dealer has warm clothes nobody buys."},{"Выменять пальто на работу","Trade labour for a coat"}}, -- 333
  {"probe","earn",{"В мастерской платят за сортировку лома.","A shop pays for sorting scrap."},{"Отобрать цветной металл","Separate nonferrous pieces"}}, -- 334
  {"mind","health",{"От стыда вы пропускаете бесплатные обеды.","Embarrassment keeps you from free meals."},{"Пойти вместе с волонтёром","Go with a volunteer"}}, -- 335
  {"eng","skill",{"На свалке лежат детали будильника.","Alarm clock parts lie in a dump."},{"Собрать рабочий механизм","Rebuild the mechanism"}}, -- 336
  {"manage","workers",{"Подёнщиков нанимают по одному.","Day labourers are hired singly."},{"Предложить работать бригадой","Offer a ready crew"}}, -- 337
  {"speech","church",{"Приход ищет чтеца за обед.","A parish needs a reader for lunch."},{"Прочесть объявление после службы","Read notices after the service"}}, -- 338
  {"drive","earn",{"Возчик предлагает плату за обратный перегон.","A carter will pay to have his horse taken back."},{"Отвести лошадь в конюшню","Take the horse back"}}, -- 339
  {"cook","health",{"В столовой выдают только жидкий суп.","A canteen serves thin soup."},{"Помочь сытнее составить меню","Plan a heartier menu"}}, -- 340
  {"build","rest",{"В сарае можно ночевать за ремонт крыши.","A barn offers shelter for roof repairs."},{"Заделать пробоину","Patch the hole"},3,{"Хозяин сарая нашёл для вас поручителя.","The barn owner found you a referee."},"rec"}, -- 341
  {"surv","clean",{"Негде сушить вещи после ливня.","After the downpour there is nowhere to dry your clothes."},{"Устроить навес на пустыре","Rig a shelter on vacant land"},2,{"Сухая одежда помогла пережить похолодание.","Dry clothes kept you well in the cold."},"health"}, -- 342
  {"talk","rest",{"В ночлежке закончились места.","The hostel is full."},{"Обменять дежурство на койку","Offer night duty for a bunk"},4,{"Дежурные приняли вас в свою артель.","Night porters admitted you to their guild."},"workers"}, -- 343
  {"lead","workers",{"Постояльцев выгоняют до рассвета.","Lodgers must leave before dawn."},{"Собрать коллективное прошение","Collect signatures"},7,{"Приют продлил часы ночлега.","The shelter extended sleeping hours."},"rest"}, -- 344
  {"manage","church",{"Пункт раздачи вещей не справляется.","A clothing depot is overwhelmed."},{"Помочь вести очередь","Help organise the queue"},3,{"Вам отложили комплект чистого белья.","The depot saved you fresh linen."},"clean"}, -- 345
  {"probe","skill",{"На вокзале ищут владельцев забытых узлов.","The station holds lost bundles."},{"Разобрать бирки за ночлег","Sort tags for shelter"}}, -- 346
  {"law","gov",{"Без адреса не принимают на работу.","No address means no work."},{"Получить временную справку","Obtain temporary papers"}}, -- 347
  {"mind","rest",{"Новый сосед по ночлежке кричит во сне.","A bunkmate cries out in sleep."},{"Попросить тихое место","Ask for a quieter corner"}}, -- 348
  {"trade","meal",{"На разгрузке платят только продуктами.","Unloading pays only in food."},{"Выбрать запас на несколько дней","Choose supplies that keep"}}, -- 349
  {"speech","earn",{"Уличному артисту нужен напарник до темноты.","A busker needs a partner until dark."},{"Объявлять номера","Introduce the acts"}}, -- 350
})}
