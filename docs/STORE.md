# Публикация в магазине XTApp: где что и что вставить

Порядок: соглашение → профиль → проект в Studio → карточка → проверка на читалке → отправка на модерацию.

## 1. Соглашение и профиль (делаете вы)

1. Войти в аккаунт и открыть https://xtapp-ai.xteink.com/developer/agreement (или Store → вкладка Developer Center).
2. Прочитать, поставить галочку «I have read and agree to the InkApp Developer Agreement», нажать «Agree and continue».
3. Developer profile: **Name** — ваше имя, **Additional contact** — по желанию. Почта берётся из аккаунта. Документы не просят,
   автором в магазине это имя не показывается. Нажать Save.

## 2. Настройки проекта в Studio (кнопка с ползунками)

| Поле | Что поставить |
|---|---|
| App name | Life17 |
| Version | как в файле, сейчас 0.47.0 |
| Author | имя, которое увидят игроки |
| Description | текст «Description» ниже |
| Category | Simulation |
| Orientation | Portrait |
| Store icon | `sim/art/store_icon.png` (512×512, цветная) |
| Store cover | `sim/art/store_cover.png` (1200×675, цветная) |
| Small icon | `sim/art/app_icon_s.png` (88×88, чёрно-белая) |
| Cover banner | `sim/art/app_icon_l.png` (200×150) |

Кнопку «Generate icons» не нажимать: она заменит эти картинки.

## 3. Карточка (язык English, устройство X4 Pro)

**Title** (до 30): `Life17`

**Subtitle** (до 80): `Seventeen fates and one ordinary life. Live it your way.`

**Description** (до 3000):

> Be born in an invented world of the last century and live a whole life in it. Start at seventeen with one of seventeen fates, each with a story of its own, or take the plain life and see where it leads.
>
> Work in a mine or an office. Rent a room, build a house, open a business, run for mayor. Marry, raise children, keep friends and make enemies. People remember kindness and grudges, rumours reach the neighbours, and the paper writes about the town. Towns grow and decline by themselves: jobs exist only where a building stands.
>
> When the life ends, an heir can go on in the same world, with your name and what you left.
>
> Every world is made anew. No network, no ads, no purchases. English and Russian.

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
