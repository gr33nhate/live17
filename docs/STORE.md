# Публикация в магазине XTApp: где что и что вставить

Порядок: соглашение → профиль → проект в Studio → карточка → проверка на читалке → отправка на модерацию.

**Состояние на 25 декабря 2026 года.** Life17 0.49.0 одобрена и стоит в магазине (`listed`). Разделы ниже нужны для обновлений.
Держите открытой одну вкладку Studio: две вкладки хранят разные копии проекта и затирают настройки друг друга.

## 1. Соглашение и профиль (делаете вы)

На 25 декабря 2026 года страница https://xtapp-ai.xteink.com/developer/agreement пишет «The platform has not published a developer
agreement yet»: принимать нечего, кнопка «Agree and continue» серая, шаг Profile закрыт. Проверить страницу ещё раз перед отправкой.
Когда соглашение появится: прочитать, поставить галочку, нажать «Agree and continue», в профиле заполнить Name и нажать Save.

## 2. Настройки проекта в Studio (кнопка с ползунками)

| Поле | Что поставить |
|---|---|
| App name | Life17 |
| Version | как в файле, сейчас 0.49.0 |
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

## 3. Карточка (язык English, устройство X4 Pro)

**Title** (до 30): `Life17`

**Subtitle** (до 80): `Seventeen fates and one ordinary life. Live it your way.`

**Description** (до 3000):

В магазине с 0.49.0 стоит прежний первый абзац, где жизнь начинается в семнадцать. Это неверно: возраст выбирают от 17 до 65. Поправить при
следующем обновлении карточки.

> Live a life in an invented world of the last century. Choose who you are and how old you are, from 17 to 65. Take one of seventeen fates, each with a story of its own, or the plain life and see where it leads.
>
> Work in a mine or an office. Rent a room, build a house, open a business, run for mayor. Marry, raise children, keep friends and make enemies. People remember kindness and grudges, rumours reach the neighbours, and the paper writes about the town. Towns grow and decline by themselves: jobs exist only where a building stands.
>
> When the life ends, an heir can go on in the same world, with your name and what you left.
>
> Every world is made anew. No network, no ads, no purchases. English and Russian.

Ниже в том же поле, по-русски:

> Проживите жизнь в выдуманном мире прошлого века. Выберите, кто вы и сколько вам лет, от 17 до 65. Возьмите одну из семнадцати судеб, у каждой своя история, или обычную жизнь и посмотрите, куда она приведёт.
>
> Работайте на шахте или в конторе. Снимайте комнату, стройте дом, открывайте дело, идите в мэры. Женитесь, растите детей, храните дружбу и наживайте врагов. Люди помнят добро и обиды, слухи доходят до соседей, газета пишет о городе. Города растут и пустеют сами: работа есть только там, где стоит здание.
>
> Когда жизнь кончится, в том же мире её может продолжить наследник, с вашей фамилией и тем, что вы оставили.
>
> Каждый мир создаётся заново. Без сети, рекламы и покупок. Русский язык включается на стартовом экране.

**Gameplay** (до 3000):

> Everything is done by touch. The bar at the bottom opens the map, the town, your hero and your affairs. Tap a building to see what can be done there; a grey button says what is missing.
>
> Two buttons, Day and Week, move time. Eat, sleep and earn first: hunger and cold are the real enemies of the first year. Pages with a choice come up as you live; what you answer comes back years later.
>
> The game saves by itself. Five more slots are in Menu, Saves. The language is on the start screen and in the menu.

**Release notes** (до 1000): `First release.`

**Для проверяющих:**

> Touch only, X4 Pro (480×800). Works offline, no permissions. The game mentions crime, war, illness and death in plain text, without graphic images. Card games and bets use the game's own money only; nothing can be bought. To look around quickly: Random fate, then the Week button.

## 4. Что помнить

- Магазин выдаст игре новый `app_id`. Жизни из файла, поставленного вручную, в версию из магазина не перейдут.
- Каждая следующая версия должна иметь больший номер.
- Международный магазин: описание на английском. Для китайского нужен китайский текст.
