# Life17

Симулятор жизни для читалки Xteink X4 Pro (XTOS Licorice, экран 480×800). Работает и прямо в браузере. Русский и английский.

**[Играть в браузере](https://gr33nhate.github.io/live17/)** · **[Скачать для читалки](Life17-3.4.0.xtapp)** · [English](#english)

| Карта | План города | Герой |
|:---:|:---:|:---:|
| ![Карта с горами, лесом и городом](docs/img/map.png) | ![План города сверху](docs/img/plan.png) | ![Экран героя](docs/img/hero.png) |
| **Бой** | **Кража в лавке** | **Работа** |
| ![Бой в подвале](docs/img/fight.png) | ![Мини-игра: кража в лавке](docs/img/shelf.png) | ![Список работ](docs/img/jobs.png) |

## Что в игре

Вы проживаете одну жизнь в придуманном мире, начиная с любого года между 1910 и 2005. Ход длится день или неделю. Обязательной цели нет.

- **Мир.** Карта, страны и города создаются заново для каждой игры. Города богатеют, беднеют, горят и отстраиваются.
- **Работа.** Десятки профессий. Водитель, машинист и пилот едут по настоящей карте и успевают к сроку, врач и монтёр решают задачи руками, судья и адвокат ведут дела.
- **Своё дело.** От ларька до сети заведений и завода, который можно вывести на биржу.
- **Город.** Любой участок можно попробовать выкупить: уговорить хозяина, переплатить, пригрозить. Дом строится по комнатам, здание по этажам.
- **Семья.** Свадьба, дети и наследник, за которого можно играть дальше.
- **Власть.** Выборы, бюджет, указы, взятки и ревизии.
- **Тёмная сторона.** Кражи, банда, суд, тюрьма и побег.
- **Армия.** Служба от рядового до генерала. Если случится война: рядовой бежит через поле, генерал двигает батальоны по карте. Может быть и мирная жизнь.
- **Развитие.** Шесть характеристик, 18 умений, тренировки, бокс, борьба и подпольные бои.
- **Смерть.** Старость, болезни, аварии и глупые случайности.

Подробно по версиям: [Life17-2.5-gameplay.md](Life17-2.5-gameplay.md).

## Как играть в браузере

Откройте [страницу игры](https://gr33nhate.github.io/live17/). Ставить ничего не нужно, на телефоне тоже работает.

- Нажимайте прямо на экран, карту можно тянуть.
- На клавиатуре: стрелки вверх и вниз вместо боковых кнопок, Esc вместо «Назад».
- Сохранения лежат в вашем браузере. Если очистить данные сайта, они пропадут.

## Как поставить на читалку

Нужна обычная прошивка XTOS Licorice, менять её не надо.

1. Скачайте [Life17-3.4.0.xtapp](Life17-3.4.0.xtapp).
2. Скопируйте файл в корень карты microSD.
3. Откройте его на читалке в «Все файлы» с фильтром «Все». Игра появится среди приложений.

Игра запускается не сразу: читалка загружает её по частям. Если синхронизация не принимает файл, проверьте, нет ли на читалке файла с таким же именем.

## Для разработки

Нужны Python 3 и Lua 5.4 (вместе с `luac`). Для файла `.xtapp` и локального эмулятора ещё Pillow и cryptography.

```bash
python3 -m venv .venv
```

```bash
.venv/bin/pip install pillow cryptography
```

Собрать игру из `src/`. Получатся части в `Life17/` и файл `Life17-<версия>.xtapp`:

```bash
python3 build.py
```

Запустить браузерную версию у себя на http://127.0.0.1:8171:

```bash
python3 tools/build_web.py --serve
```

Запустить эмулятор разработчика на http://127.0.0.1:8170. В нём видны память и число команд рисования, есть читы:

```bash
.venv/bin/python tools/web_sim.py
```

Проверить игру в условиях, похожих на читалку:

```bash
LANG17=ru lua5.4 tests/device.lua
```

Прогнать общую проверку:

```bash
LUA_PATH="./Life17/?.lua;;" lua5.4 tests/verify_all.lua
```

| Папка | Что внутри |
|---|---|
| `src/` | Код игры по модулям |
| `Life17/` | Собранная игра, руками не править |
| `web/` | Страница браузерной версии |
| `tools/` | Сборка, упаковка в `.xtapp`, эмулятор |
| `tests/` | Проверки и прогоны целых жизней |
| `features.json` | Версия, включённые модули, баланс |

Браузерная версия обновляется сама после каждого пуша в `main` ([pages.yml](.github/workflows/pages.yml)). Lua в браузере исполняет [wasmoon](https://github.com/ceifa/wasmoon), он загружается с jsDelivr.

Номер версии меняется в `features.json`. Поднимайте его перед каждым файлом для читалки: синхронизация не принимает повторное имя.

## English

Life17 is a life simulator for the Xteink X4 Pro e-ink reader (stock XTOS Licorice firmware). It also runs in the browser, in English and Russian.

**[Play in the browser](https://gr33nhate.github.io/live17/)** · **[Download for the reader](Life17-3.4.0.xtapp)**

You live one life in a generated world, starting in any year from 1910 to 2005. Find work, open a shop or a factory, build a house room by room, marry, run for mayor, fight in a cellar, go to prison, or die of something silly. If you have children, you can play on as your heir.

**On the reader:** copy the `.xtapp` file to the root of the microSD card, open it in All Files with the "All" filter, then start Life17 from the app list.

**In the browser:** tap the screen, drag the map, use the up and down arrows for the side buttons and Esc for Back. Saves stay in your browser.

**To build:** run `python3 build.py` (needs Python 3 and Lua 5.4), then `python3 tools/build_web.py --serve` for the browser version.
