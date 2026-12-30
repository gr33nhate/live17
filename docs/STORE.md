# Публикация в магазине XTApp: где что и что вставить

Порядок: соглашение → профиль → проект в Studio → карточка → проверка на читалке → отправка на модерацию.

**Состояние на 30 декабря 2026 года.** Life17 0.51.0 одобрена и стоит в магазине (`listed`). Разделы ниже нужны для обновлений.
**Следующая версия: 1.0.0** (испанский и польский языки, язык по читалке, исправления после тридцати жизней). 30 декабря 2026 года сохранена
в проекте Studio (498db2cb), карточка заполнена текстами ниже. Отправлена на проверку в 22:48,
после одобрения выйдет сама. Галочка согласия внизу страницы для отправки не нужна.
**После неё: 1.1.0** (вьетнамский язык). Собрана 31 декабря 2026 года, лежит только в репозитории. В основной проект Studio не загружать, пока 1.0.0 не одобрена.
Держите открытой одну вкладку Studio: две вкладки хранят разные копии проекта и затирают настройки друг друга.

## 1. Соглашение и профиль (делаете вы)

На 25 декабря 2026 года страница https://xtapp-ai.xteink.com/developer/agreement пишет «The platform has not published a developer
agreement yet»: принимать нечего, кнопка «Agree and continue» серая, шаг Profile закрыт. Проверить страницу ещё раз перед отправкой.
Когда соглашение появится: прочитать, поставить галочку, нажать «Agree and continue», в профиле заполнить Name и нажать Save.

## 2. Настройки проекта в Studio (кнопка с ползунками)

| Поле | Что поставить |
|---|---|
| App name | Life17 |
| Version | как в файле, сейчас 1.0.0 |
| Author | имя, которое увидят игроки |
| Description | текст «Description» ниже |
| Category | Simulation |
| Orientation | Portrait |
| Store icon | `sim/art/store_icon.png` (512×512, цветная) |
| Store cover | `sim/art/store_cover.png` (1200×675, цветная) |
| Small icon | `sim/art/app_icon_s.png` (88×88, чёрно-белая) |
| Cover banner | `sim/art/app_icon_l.png` (200×150) |

Скриншоты: `sim/art/store_1.png` … `store_7.png` (1440×2400, английский), делает `.venv/bin/python sim/shots.py store`.

Кнопки «Try another» и «Create from cover» не нажимать: они заменят эти картинки.

**Две обложки.** До публикации в «My projects» видна автоматическая картинка с китайской подписью, а наша стоит в черновике карточки. После
публикации она сменилась на нашу сама.

**«Hidden in App».** Игра есть в магазине на сайте, страница https://xtapp-ai.xteink.com/1979-life17, но в приложении на телефоне пока не показана.
Это отдельный отбор платформы: поле `appVisible` ставит сервер, переключателя у автора нет (в меню «More» только «Unlist app», он снимает игру
с публикации). По правилам кодов приглашения за показ в приложении дают ещё один код. Как туда попадают, нигде не написано.

**Профиль разработчика.** Плашка «Complete your developer profile» касается новых приложений и версий, опубликованные она не затрагивает. Перед
обновлением её нужно пройти владельцу: соглашение и контакты.

**Номер версии.** Второе сохранение той же версии поднимает её само (0.49.0 → 0.49.1), а игра показывает прежнюю. Тогда вернуть номер
в настройках проекта и сохранить ещё раз.
Сохранять только после сообщения «Overwrote “Life17”: 77 files»: раньше в облако уходит смесь старых и новых файлов. Номер сборки
смотреть на странице выпуска, поле «This build».

## 3. Карточка (языки English, Español, Polski, Tiếng Việt, 中文 и Русский; устройства X4 Pro, Neo, X6, Ultra)

Заполнять на странице выпуска: https://inkapp.xteink.com/merchant?project=498db2cb-1505-43bb-8b5f-fe747dbe9013. Там есть все четыре читалки и
русский язык. Инструмент плагина `xtapp_store_listing` знает только X4 Pro, Classic, Neo и X6 и языки zh-CN и en, русский через него потеряется.

**Title** (до 30): `Life17`

**Subtitle** (до 80): `Seventeen fates and one ordinary life. Live it your way.`

**Description** (до 3000):

С 1.1.0 языков шесть, а поле одно на всех, поэтому тексты короткие (вместе с разделителями `---` должно быть до 3000 знаков): без списка языков и читалок, карточка показывает их сама.

> Live a life in an invented world of the last century. Choose who you are and how old you are, from 17 to 65. Take one of seventeen fates, each with a story of its own, or the plain life.
>
> Work in a mine or an office. Rent a room, build a house, open a business, run for mayor. Marry, raise children, keep friends and make enemies. People remember kindness and grudges, rumours reach the neighbours, and the paper writes about the town.
>
> When the life ends, an heir can go on in the same world, with your name and what you left.

По-китайски:

> 在上个世纪一个虚构的世界里，过完一生。选好你是谁，几岁开始，从17岁到65岁都行。十七种命运，各有各的故事；也可以选平常人生，看它把你带到哪儿。
>
> 下矿井，或者坐办公室。租一间房，盖一栋楼，开一家店，竞选市长。结婚，养孩子，交朋友，也结仇人。人们记得恩情，也记得仇怨；闲话会传到邻居耳朵里，报纸写着城里的事。
>
> 一生结束，继承人可以在同一个世界里接着活，带着你的姓，和你留下的一切。

По-испански:

> Vive una vida en un mundo inventado del siglo pasado. Elige quién eres y cuántos años tienes, de 17 a 65. Toma uno de los diecisiete destinos, cada uno con su propia historia, o la vida corriente.
>
> Trabaja en una mina o en una oficina. Alquila un cuarto, construye una casa, abre un negocio, aspira a la alcaldía. Cásate, cría hijos, cuida las amistades y gánate enemigos. La gente recuerda el bien y los agravios, los rumores llegan a los vecinos y el periódico escribe sobre la ciudad.
>
> Cuando la vida termina, quien herede puede seguir en el mismo mundo, con tu apellido y lo que dejaste.

По-польски:

> Przeżyj życie w zmyślonym świecie ubiegłego wieku. Wybierz, kim jesteś i ile masz lat, od 17 do 65. Weź jeden z siedemnastu losów, każdy z własną historią, albo zwykłe życie.
>
> Pracuj w kopalni albo w biurze. Wynajmij pokój, postaw dom, otwórz własny interes, kandyduj na burmistrza. Weź ślub, wychowaj dzieci, dbaj o przyjaźnie i rób sobie wrogów. Ludzie pamiętają dobro i urazy, plotki docierają do sąsiadów, a gazeta pisze o mieście.
>
> Kiedy życie się skończy, w tym samym świecie może je prowadzić dalej dziedzic, z twoim nazwiskiem i tym, co po tobie zostało.

По-вьетнамски:

> Sống trọn một đời trong thế giới hư cấu của thế kỷ trước. Chọn bạn là ai, bao nhiêu tuổi, từ 17 đến 65. Nhận một trong mười bảy số phận, mỗi số phận một câu chuyện, hoặc một đời thường.
>
> Làm ở mỏ hay ở bàn giấy. Thuê phòng, xây nhà, mở tiệm, tranh chức thị trưởng. Cưới xin, nuôi con, giữ bạn và gây thù. Người ta nhớ cả ơn lẫn oán, lời đồn sang đến nhà hàng xóm, còn báo thì viết về thành phố.
>
> Đời này hết, người thừa kế sống tiếp trong chính thế giới ấy, mang họ của bạn và những gì bạn để lại.

Ниже в том же поле, по-русски:

> Проживите жизнь в выдуманном мире прошлого века. Выберите, кто вы и сколько вам лет, от 17 до 65. Возьмите одну из семнадцати судеб, у каждой своя история, или обычную жизнь.
>
> Работайте на шахте или в конторе. Снимайте комнату, стройте дом, открывайте дело, идите в мэры. Женитесь, растите детей, храните дружбу и наживайте врагов. Люди помнят добро и обиды, слухи доходят до соседей, газета пишет о городе.
>
> Когда жизнь кончится, в том же мире её может продолжить наследник, с вашей фамилией и тем, что вы оставили.

**Gameplay** (до 3000):

> Everything is done by touch. The bar at the bottom opens the map, the town, your hero and your affairs. Tap a building to see what can be done there; a grey button says what is missing.
>
> Two buttons, Day and Week, move time. Eat, sleep and earn first: hunger and cold are the real enemies of the first year. Pages with a choice come up as you live; what you answer comes back years later.
>
> The game saves by itself. Five more slots are in Menu, Saves. The language is on the start screen and in the menu.

По-испански, по-польски, по-вьетнамски, по-китайски и по-русски там же, через `---`. Испанский текст:

> Todo se maneja tocando la pantalla. La barra de abajo abre el mapa, la ciudad, tu personaje y tus asuntos. Toca un edificio para ver qué se puede hacer allí; un botón gris te dice qué falta.
>
> Dos botones, Día y Semana, mueven el tiempo. Primero come, duerme y gana dinero: el hambre y el frío son los verdaderos enemigos del primer año. A lo largo de la vida aparecen páginas con una elección, y lo que respondas volverá años después.
>
> El juego se guarda solo. Hay cinco espacios más en Menú, Partidas. El idioma se cambia en la pantalla de inicio y en el menú.

Польский текст:

> Wszystko robi się dotykiem. Pasek na dole otwiera mapę, miasto, twoją postać i sprawy. Dotknij budynku, żeby zobaczyć, co można w nim zrobić; szary przycisk mówi, czego brakuje.
>
> Dwa przyciski, Dzień i Tydzień, przesuwają czas. Najpierw jedz, śpij i zarabiaj: głód i zimno to prawdziwi wrogowie pierwszego roku. W ciągu życia pojawiają się strony z wyborem, a twoja odpowiedź wraca po latach.
>
> Gra zapisuje się sama. Pięć dodatkowych miejsc jest w Menu, Zapisy. Język zmienia się na ekranie startowym i w menu.

Вьетнамский текст:

> Mọi việc đều làm bằng ngón tay. Thanh dưới cùng mở bản đồ, thành phố, nhân vật và việc của bạn. Chạm vào một ngôi nhà để xem ở đó làm được gì; nút xám cho biết còn thiếu gì.
>
> Hai nút Ngày và Tuần đẩy thời gian đi. Trước hết hãy ăn, ngủ và kiếm tiền: đói và rét mới là kẻ thù thật sự của năm đầu. Trong đời sẽ có những trang phải chọn; câu trả lời của bạn nhiều năm sau còn quay lại.
>
> Trò chơi tự lưu. Còn năm chỗ nữa trong Menu, mục Bản lưu. Ngôn ngữ đổi ở màn hình đầu và trong menu.

Китайский текст:

> 全部用手指点。底部的栏打开地图、城市、主角和事务。点一栋楼，就能看到在那儿能做什么；灰色的按钮会告诉你还缺什么。
>
> 时间靠两个按钮走：“一天”和“一周”。先顾吃、睡和挣钱：头一年里，饥饿和寒冷才是真正的敌人。日子过着过着，会出现要你选择的页面；你的回答，多年以后还会找回来。
>
> 游戏自动存档。菜单的“存档”里还有五个位置。语言在开始画面和菜单里都能换。

**Release notes** (до 1000), 1.0.0. Испанский и польский новые для магазина: там пока 0.51.0.

> 1.0.0
> - New languages: Spanish and Polish. Choose them on the start screen or in the menu.
> - The game opens in the language of your reader if it has it.
> - Over thirty fixes in events, texts and layout. Your lives go on.
>
> - Nuevos idiomas: español y polaco. Se eligen en la pantalla de inicio o en el menú.
> - El juego se abre en el idioma de tu lector, si lo tiene.
> - Más de treinta correcciones. Tus vidas continúan.
>
> - Nowe języki: hiszpański i polski. Wybiera się je na ekranie startowym albo w menu.
> - Gra otwiera się w języku czytnika, jeśli go zna.
> - Ponad trzydzieści poprawek. Twoje życia trwają dalej.
>
> - 新增西班牙文和波兰文：在开始画面或菜单里选择。
> - 游戏支持阅读器的系统语言时，会自动用该语言打开。
> - 修正三十多处问题。原有存档可以接着玩。
>
> - Новые языки: испанский и польский. Выбираются на стартовом экране или в меню.
> - Игра открывается на языке читалки, если он в ней есть.
> - Больше тридцати исправлений. Ваши жизни продолжаются.

**Release notes** 1.1.0 (ставить вместо текста 1.0.0, когда 1.0.0 одобрят):

> 1.1.0
> - New language: Vietnamese. Choose it on the start screen or in the menu.
> - A few long labels in English and Spanish now fit the screen.
>
> - Ngôn ngữ mới: tiếng Việt. Chọn ở màn hình đầu hoặc trong menu.
> - Tên có dấu gõ bằng bàn phím của máy: nút «Hệ thống».
>
> - Nuevo idioma: vietnamita. Algunos rótulos largos ya caben en la pantalla.
>
> - Nowy język: wietnamski.
>
> - 新增越南文。
>
> - Новый язык: вьетнамский. Длинные надписи на английском и испанском теперь помещаются на экран.

**Для проверяющих:**

> Touch only. X4 Pro, Neo, X6, Ultra (one package for all screens). Works offline, no permissions. The game mentions crime, war, illness and death in plain text, without graphic images. Card games and bets use the game's own money only; nothing can be bought. To look around quickly: Random fate, then the Week button.

## 4. Что помнить

- Магазин выдаст игре новый `app_id`. Жизни из файла, поставленного вручную, в версию из магазина не перейдут.
- Каждая следующая версия должна иметь больший номер.
- Международный магазин: описание на английском. Для китайского есть китайский текст выше.
