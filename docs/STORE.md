# Публикация в магазине XTApp: где что и что вставить

Порядок: соглашение → профиль → проект в Studio → карточка → проверка на читалке → отправка на модерацию.

**Состояние на 25 декабря 2026 года.** Life17 0.49.0 одобрена и стоит в магазине (`listed`). Разделы ниже нужны для обновлений.
**Следующая версия: 0.51.0** (китайский язык; X6, Neo и Ultra). Тексты ниже уже для неё, в магазин ещё не отправлены.
Держите открытой одну вкладку Studio: две вкладки хранят разные копии проекта и затирают настройки друг друга.

## 1. Соглашение и профиль (делаете вы)

На 25 декабря 2026 года страница https://xtapp-ai.xteink.com/developer/agreement пишет «The platform has not published a developer
agreement yet»: принимать нечего, кнопка «Agree and continue» серая, шаг Profile закрыт. Проверить страницу ещё раз перед отправкой.
Когда соглашение появится: прочитать, поставить галочку, нажать «Agree and continue», в профиле заполнить Name и нажать Save.

## 2. Настройки проекта в Studio (кнопка с ползунками)

| Поле | Что поставить |
|---|---|
| App name | Life17 |
| Version | как в файле, сейчас 0.51.0 |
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

## 3. Карточка (языки English и 中文, устройства X4 Pro, Neo, X6)

На 30 декабря 2026 года в карточке можно выбрать X4 Pro, Neo (только международный магазин) и X6. Ultra в списке нет: игра под неё готова,
отметить её можно будет, когда устройство появится в магазине.

**Title** (до 30): `Life17`

**Subtitle** (до 80): `Seventeen fates and one ordinary life. Live it your way.`

**Description** (до 3000):

В магазине с 0.49.0 стоит прежний первый абзац, где жизнь начинается в семнадцать. Это неверно: возраст выбирают от 17 до 65. Текст ниже
исправлен, он уйдёт вместе с 0.51.0.

> Live a life in an invented world of the last century. Choose who you are and how old you are, from 17 to 65. Take one of seventeen fates, each with a story of its own, or the plain life and see where it leads.
>
> Work in a mine or an office. Rent a room, build a house, open a business, run for mayor. Marry, raise children, keep friends and make enemies. People remember kindness and grudges, rumours reach the neighbours, and the paper writes about the town. Towns grow and decline by themselves: jobs exist only where a building stands.
>
> When the life ends, an heir can go on in the same world, with your name and what you left.
>
> Every world is made anew. No network, no ads, no purchases. English, Chinese and Russian. Fits the screens of X4 Pro, Neo, X6 and Ultra.

По-китайски:

> 在上个世纪一个虚构的世界里，过完一生。选好你是谁，几岁开始，从17岁到65岁都行。十七种命运，各有各的故事；也可以选平常人生，看它把你带到哪儿。
>
> 下矿井，或者坐办公室。租一间房，盖一栋楼，开一家店，竞选市长。结婚，养孩子，交朋友，也结仇人。人们记得恩情，也记得仇怨；闲话会传到邻居耳朵里，报纸写着城里的事。城市自己兴旺，自己衰落：哪儿有房子立着，哪儿才有活干。
>
> 一生结束，继承人可以在同一个世界里接着活，带着你的姓，和你留下的一切。
>
> 每个世界都是新的。不联网，没有广告，没有内购。中文、英文、俄文。适配 X4 Pro、Neo、X6 和 Ultra 的屏幕。

Ниже в том же поле, по-русски:

> Проживите жизнь в выдуманном мире прошлого века. Выберите, кто вы и сколько вам лет, от 17 до 65. Возьмите одну из семнадцати судеб, у каждой своя история, или обычную жизнь и посмотрите, куда она приведёт.
>
> Работайте на шахте или в конторе. Снимайте комнату, стройте дом, открывайте дело, идите в мэры. Женитесь, растите детей, храните дружбу и наживайте врагов. Люди помнят добро и обиды, слухи доходят до соседей, газета пишет о городе. Города растут и пустеют сами: работа есть только там, где стоит здание.
>
> Когда жизнь кончится, в том же мире её может продолжить наследник, с вашей фамилией и тем, что вы оставили.
>
> Каждый мир создаётся заново. Без сети, рекламы и покупок. Русский, английский и китайский: язык выбирается на стартовом экране. Подходит экранам X4 Pro, Neo, X6 и Ultra.

**Gameplay** (до 3000):

> Everything is done by touch. The bar at the bottom opens the map, the town, your hero and your affairs. Tap a building to see what can be done there; a grey button says what is missing.
>
> Two buttons, Day and Week, move time. Eat, sleep and earn first: hunger and cold are the real enemies of the first year. Pages with a choice come up as you live; what you answer comes back years later.
>
> The game saves by itself. Five more slots are in Menu, Saves. The language is on the start screen and in the menu.

**Release notes** (до 1000), 0.51.0:

> 0.51.0
> - New language: Chinese. Choose it on the start screen or in the menu.
> - New readers: the game now fills the screens of X6, Neo and Ultra as well as X4 Pro.
> - Your lives from 0.49.0 go on.
>
> - 新增中文：在开始画面或菜单里选择。
> - 新增机型：除 X4 Pro 外，现已适配 X6、Neo 和 Ultra 的屏幕。
> - 0.49.0 的存档可以接着玩。
>
> - Новый язык: китайский. Выбирается на стартовом экране или в меню.
> - Новые читалки: кроме X4 Pro игра заполняет экраны X6, Neo и Ultra.
> - Жизни из 0.49.0 продолжаются.

**Для проверяющих:**

> Touch only. X4 Pro, Neo, X6 (one package for all screens). Works offline, no permissions. The game mentions crime, war, illness and death in plain text, without graphic images. Card games and bets use the game's own money only; nothing can be bought. To look around quickly: Random fate, then the Week button.

## 4. Что помнить

- Магазин выдаст игре новый `app_id`. Жизни из файла, поставленного вручную, в версию из магазина не перейдут.
- Каждая следующая версия должна иметь больший номер.
- Международный магазин: описание на английском. Для китайского есть китайский текст выше.
