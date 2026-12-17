# 10. Рантайм, хранение, время и UI-оболочка

Раздел описывает «скелет» Life17: загрузку, цикл кадра и касаний, кооперативные задачи, сохранения на SD-карту, ход времени, набор UI-примитивов, экраны оболочки, систему сцен/привычек и движок гравюр.
Модули: `src/00_core.lua`, `src/00b_storage.lua`, `src/99_boot.lua`, `src/loader.lua`, `src/06_time_week.lua`, `src/12_ui_shell.lua`, `src/12b_guide.lua`, `src/15_scenes.lua`, `src/43_art.lua`, `src/01b_iso.lua`, `src/04b_face.lua`, `src/57_habit.lua`.
Все ссылки `файл:строка` проверены по текущему дереву (версия `features.json` = 4.3.1).

Экран устройства: 480×800, монохромный e-ink, API прошивки XTOS Licorice (`ctx`). Рисование только через `g:line/rect/text/polyline/clear` (+ необязательные `ctx.layers`).

---

## 1. Рантайм

### 1.1. Сборка и порядок модулей

* Исходники — `src/*.lua`; `build.py` склеивает их в **порядке `MODULE_ORDER` (build.py:28-117)**, а НЕ по номерам файлов. Важно для `App.emit`: хуки вызываются в порядке регистрации. Фрагмент порядка: `core, storage, world, iso, civic, knowledge, social, hero_health, face, items_housing, time_week, jobs_career, …, scenes, odds, family, …, plant, art (43_art), trips, …, habit, …, goal, ui_shell, guide, boot`. То есть `ui_shell`/`guide` регистрируются почти последними, `art` — сразу после `plant`.
* Каждый модуль (кроме `core` и `boot`) оборачивается в `do … end` (build.py:263) — его `local` не видны другим. Общение — только через `App` и `V`.
* Шапка бандла (build.py:250-251): `local App={ver=..., on={флаги модулей из features.json}, cfg={balance}, mods={}, order={}, screens={}, actions={}, only='ru'|'en'?}`. Для языковых сборок добавляются `App.let`/`App.grp` (таблицы однобайтных кодов русских букв, tools/lua_letters.py), которые раскрывает `V.L`.
* Код режется на части `ru1..ruN`/`en1..enN` (до `PARTS=7` на язык, build.py:233) + «полки»: `<lang>p1..p2` — страницы сцен (`SHELVES=2`), `<lang>p3..p8` — «холодные» функции редких экранов (`COLD=6`). Часть 1 делает `L17=App`, остальные — `local App=L17` (build.py:469).
* `App.on[name] == true` обязателен: `App.reg` (00_core.lua:70) молча возвращает `nil` для выключенного модуля.

### 1.2. Загрузчик `src/loader.lua` (становится `Life17/index.lua`)

| Что | Где | Суть |
|---|---|---|
| `COUNT = {ru=15,en=15}` | loader.lua:4 | переписывается build.py:516 реальным числом частей |
| `readLang()` | :9 | язык из `lang.txt` на карте (`en…` → en, иначе ru) |
| `fetch(name)` | :40 | `require(name)` с очисткой `package.loaded` до и после — файл не остаётся в памяти |
| `thin(fn)` | :29 | `string.dump(fn, true)` + `load(...,'b')` — выкидывает имена/номера строк (≈10% памяти); при неудаче `lean=false` |
| `shelf(n)` | :47 | `fetch(lang..'p'..n)`; ставится в `L17.shelf` → это и есть `App.shelf` |
| `step()` | :48 | один шаг: чётный — прочитать часть и `thin`, нечётный — выполнить её. После части 1 ставит `L17.shelf`; после последней — `finish()`. Каждые 3 части `ctx.gc:collect()`, каждые 4 — перерисовка прогресса |
| `plan()` | :78 | следующий шаг через `ctx:after(15)`, иначе `ctx:set_tick(30)` |
| `finish()` | :16 | забирает из `_G` настоящие `on_*` игры в `game`, возвращает в `_G` обёртки `pass.*`, обнуляет `_G.L17`, вызывает `game.on_load(ctx)` |
| `_G.L17swap(code)` | :100 | пишет `lang.txt` и перезапускает загрузку другого языка (вызывается из `finish()` 99_boot при `V.swapTo`) |
| `pass.on_draw` | :116 | пока игра не загружена — экран «Открываю…» с полосой прогресса или текст ошибки `bad` |
| `alive()` | :24 | `ctx.budget:extend(4000)` — просит у сторожевого таймера прошивки ещё времени |

Под `_G.__TEST` загрузка синхронна (loader.lua:95).

### 1.3. Жизненный цикл (99_boot.lua)

Глобальные колбэки прошивки определяет 99_boot (последний модуль); loader оборачивает их.

| Колбэк | Строка | Поведение |
|---|---|---|
| `on_load(c)` | 99_boot.lua:409 | `V.canFilm = ctx.after ~= nil`; `V.home()` |
| `on_tick(c)` | :410 | если у задачи `j.ticking` — `V.step()` |
| `on_resume(c)` | :411 | если есть задача — `V.step()` |
| `on_draw(c, gg)` | :412 | задача или `V.failure` → `V.busy(gg)`; если `V.mapGo` — `V.World.drawMore(gg)` (второй кадр карты); иначе `pcall(drawDispatch)`; при ошибке памяти `V.clean()` и повтор; при иной ошибке — экран «Ошибка экрана» с кнопкой «На карту» |
| `on_input(c, e)` | :480 | см. 1.6 |
| `on_leave()` | :511 | если нет задачи/сбоя и жизнь грязная — `Store.saveSlot(0, true)` |

`V.home()` (:171): останавливает задачу, сбрасывает `V.failure/V.layerKey/hits`, `App.coldHold(0)`, `V.inGame=false`, `V.nav={}`, перечитывает индекс (`Store.index=nil; loadIndex()`), экран `start`, `ctx:invalidate()`.

`V.playing()` (:188): `V.inGame==nil` (тесты) → есть `V.person` и города; иначе `V.inGame and V.person`.

`V.quit()` (:78): сохраняет слот 0, ставит `V.err` «Всё записано…» и `V.leaving`; `bye()` (:83) после завершения задачи пробует `ctx:quit()` / `ctx.system:quit()` (по памяти проекта — не подтверждено на устройстве).

### 1.4. Кооперативный планировщик задач

Любое действие игрока выполняется **внутри корутины** (`V.run`), чтобы длинная работа (неделя, генерация мира) делилась на кусочки и прошивка не закрыла «зависшее» приложение.

| Функция | Строка | Суть |
|---|---|---|
| `V.run(fn, loading)` | 99_boot.lua:119 | без `ctx.set_tick/after/clock` — синхронно `fn()` + autosave + repaint; иначе создаёт `V.task = {from=V.screen, paint, co=coroutine.create(fn), phase=1, loading, auto, taps, slow}` и делает первый `V.step()` |
| `V.step(manual)` | :90 | `j.left = manual and 220 or 110` единиц, `coroutine.resume`; учёт `j.slow`, `j.peak`, `V.tidy()`. Если корутина умерла: `V.stop()`, `App.coldShut()`, при ошибке `V.failure=msg`, иначе `V.autosave(j.from ~= V.screen)` (если не `loading`), `V.repaint`, `bye()`. Иначе `V.schedule(j)` и перерисовка «занятого» экрана не чаще 350 мс (1500 при `hush`) |
| `V.schedule(j)` | :38 | следующий шаг через `ctx:after(hush and 1 or 25)`, иначе `ctx:set_tick(50)` (`j.ticking`) |
| `V.stop()` | :6 | `V.task=nil`; если шла генерация мира (`j.building`) — `V.report={peak,slow,auto,taps,code}`; гасит тик |
| `V.pause(units)` | 00_core.lua:222 | **единственный способ уступить**: `j.left -= units`; уступает (`coroutine.yield`) если бюджет исчерпан или прошло ≥24 мс; при `j.hush` и 0<ms<100 не уступает. Сохраняет/восстанавливает `V.g, V.oy, V.frameOn` вокруг `yield`. Вне задачи — no-op |
| `V.rest()` | 00_core.lua:221 | гарантированный перерыв (временно снимает `hush`, `pause(999)`) |
| `V.stage(n)` | 00_core.lua:235 | фаза генерации мира (1..10) для экрана прогресса; `n==1` ставит `j.building` |
| `V.busy(gg)` | 99_boot.lua:133 | экран во время задачи: при `V.failure` — «Ошибка выполнения»; при ходе времени (`not building and not hush and V.person`) — «Идёт время», дата + `V.busySub`, 4 полосы, кнопка «Остановить» (y 560); при `hush` — «Рисую…»; при генерации — 10 этапов `STAGES_RU/EN` и «Отмена» (y ≥ 706) |
| `V.cancel` | — | ставится кнопкой «Остановить»; `Week.advanceTurn` проверяет после каждого дня |

**`V.dry` и прогрев (warm).** `finish(r)` (99_boot.lua:465, экспортирован как `V.ready`) вызывается в конце каждого действия внутри задачи:
1. если `V.swapTo` — переключение языка через `_G.L17swap`;
2. если действие вернуло истину и жизнь идёт: `shed()` (:453) — для «больших» экранов `BIG` (:452) отпускает чужие кэши (townart, House, Plant, Pen, `App.coldDrop(40)`), `V.gcBase=0`; затем `j.hush=true; V.rest(); V.World.prepare()` (растр карты); затем `warm()`.
2. `warm()` (:435): если экран в `HEAVY` (:434: houses, front, town, home_up, plant, run, fight, hands, burgle, mug, gig, escape, way) **или** экран ещё не открывался в этой сессии при наличии полок (`App.seenScreens`), — рисует экран «вхолостую»: `V.dry=true`, `V.g = NOTHING` (метатаблица, у которой любой метод — пустая функция, :433), `j.hush=true`, `pcall(drawDispatch)`. Тяжёлые картинки при этом считаются с паузами и кэшируются; `Iso.show`/`World.drawMore` при `V.dry` бросают `error('ready', 0)`, чтобы прервать холостую отрисовку сразу после построения картинки. Потом настоящий `on_draw` берёт готовое из кэша без пауз.

**Почему так:** `on_draw` вызывается прошивкой вне корутины, `V.pause` там — no-op, а значит всё тяжёлое должно быть посчитано заранее в `warm()`.

### 1.5. Как рисуется кадр

`drawDispatch()` (99_boot.lua:260, также `V.redraw`): `leaveScreen(V.screen)`, затем до 4 попыток `drawOnce()` (экран может перенаправить на другой во время рисования).

`drawOnce()` (:217):
1. `V.resetHits()`, `g:clear(0)`, `V.oy=0`, `V.toastShown=false`, `V.backFn=nil`, `V.pageMax=1`, `V.tabCount=0`, `V.tabActions=nil`.
2. `V.screen = forcedScreen(V.screen) or V.screen` (:207): плёнка пути `V.Way.film` → `V.Way.force`; мёртвый герой → `bio_end`; тюрьма → `prison`; армия → `front` (кроме `hands`); рейс `V.Runs.locked()` → `run`; иначе `V.Way.force(s)`. Экраны `FREE` (:205) доступны всегда.
3. Флаги рамки: `V.frameOn = (not OWN[s] and V.playing())`; `V.frameModal = MODAL[s] or (s=='run' and Runs.locked())`; `V.frameTabs = TABBED[s]`.
4. `App.screens[s]()`; если нет — `ui_shell.drawFallback` (= стартовый экран), иначе заглушка «Экран не загружен».
5. Если экран сменился во время рисования — вернуть `false` (будет следующая попытка).
6. Для рамочных не-модальных экранов — `ui_shell.dock()` (нижняя панель). Если есть `V.err` и тост не нарисован — тост вверху (y 79 на корневых, иначе 4).

Таблицы классов экранов (99_boot.lua:180-186):

| Таблица | Экраны | Смысл |
|---|---|---|
| `OWN` | start, import11, new, code, creator, pick, letter, origin, bio_end, obit, heir, map, world, place, hero, deals, journal | рисуют весь дисплей сами, без общей рамки (корневые вкладки рисуют `UI.topBar` + `UI.dock` сами) |
| `MODAL` | shift_event, week_report, friend_req, job_leave, biz_event, confirm, bio_end, obit, prison, escape, mug, burgle, way, front, story, world_event, scene, heir | нет кнопки «‹ Назад» в заголовке, нет дока, аппаратная Back ничего не делает; не попадают в стек Назад как «откуда» |
| `ROOT` | map, world, place, hero, deals, journal, start | переход сюда очищает стек `V.nav`; Back на корне отдаётся прошивке (выход) |
| `TABBED` | press, jobs, transit, care, business, underworld, roster, spots, town_sum, wards, housing, life, mayor_office | `V.oy = -70` после заголовка (вкладки `V.tabs` на y=158 оказываются сразу под заголовком) |

**Рамка (framed layout, 00_core.lua:716-747).** Реальные пиксели: статус 0–34, заголовок 35–83, рабочая область 84–702, док 704–800. Экран пишет в своих координатах 0..700, а `V.oy` сдвигает: `PLAIN_SHIFT=18` для обычных, `TAB_SHIFT=-70` для `TABBED`. Все примитивы (`V.line/box/ink/cut/text/hit/wrap`) прибавляют `V.oy`; прямые вызовы `V.g:*` — нет (их надо сдвигать вручную, как делают `V.pic`, `Face.draw`, `sketch`).

**`leaveScreen(s)` (99_boot.lua:249)** — при смене экрана: `townart.reset()` (если не `town`), `V.Iso.out = {}`, `V.Pen.forget()`, `V.House.forget()` (если не `home_up`), `V.Plant.forget()` (если не `plant`), `V.tidy(true)`.

**Перерисовка e-ink:** `V.repaint(changed)` (99_boot.lua:16) — частичный `ctx:invalidate()`, полный `invalidate('full')` раз в ~12 единиц (смена экрана = 3) или сразу при смене на `map`/`start`.

### 1.6. Ввод: касания и клавиши

`on_input(c, e)` (99_boot.lua:480):
* Клавиша проходит `keyFires(e)` (:399): реагировать на `down` (или без фазы), на `up` — только если для этой клавиши никогда не было `down`; повтор той же клавиши <250 мс отбрасывается.
* `V.failure` → любая клавиша/отпускание → `V.home()`.
* Во время задачи: при `hush` любой ввод = `V.step(true)`; клавиша или касание кнопки «Остановить» (y 545–700, не building) → `V.cancel=true`; при генерации мира касание y≥706 → `V.home()`; прочие касания ускоряют шаг (`j.taps`).
* Клавиша вне задачи: Back на корневом экране (кроме `world`) → `return false` (прошивка предложит выйти). Иначе `V.run(function() return finish(act(function() return handleKey(e.key) end)) end)`.
* Указатель: `down` запоминается в `handlePointer` (`dx,dy`), `up` идёт через тот же `V.run(finish(act(handlePointer)))`.

`handlePointer(e)` (:347) на `up`: `V.err=nil`; свайп >30 px на `map` — сдвиг `V.center` (шаг 80×69 px); свайп >90 px при `V.pageMax>1` — листание `V.page`; затем перебор `V.hits[1..hitCount]` **в порядке регистрации** — первая совпавшая зона получает `fn(x, y)`; затем тап по гексу карты (`V.tiles`, упакованы как `x | y<<9 | idx<<19`).

`handleKey(k)` (:306): Back → `confirm` отвечает «нет», MODAL игнорирует, `world`→`map`, ROOT → прошивке, иначе `V.back()`. OK на confirm = «да». Стрелки (одно правило везде): confirm (вниз = да); `V.Guide.press` (назначаемые действия боковых кнопок, см. 5.10); если `V.pageMax>1` — листать; если `V.tabCount>1` — переключить вкладку (через `V.tabActions[n]` если задано); на карте — циклически выбирать города.

`act(fn)` (:295, `V.act`) запоминает `before, filter, page` (для `confirm` — из `V.dlg`), выполняет обработчик и вызывает `syncNav`.

### 1.7. Навигация и стек «Назад»

| API | Где | Суть |
|---|---|---|
| `V.go(s)` | 00_core.lua:667 | возвращает кэшированную функцию `function() V.screen = s end` (без аллокаций на кадр) — удобно как `fn` кнопки |
| `V.open(s, filter, page)` | 00_core.lua:677 | `V.screen=s`, `V.navFilter=filter or 1`, `V.filter, V.page = navFilter, page or 1` — явный выбор вкладки |
| `V.back()` | 99_boot.lua:267 | верх стека `V.nav` или `place`/`map`/`start` |
| `syncNav(before, bf, bp)` | 99_boot.lua:275 | после действия: если экран не сменился или стал `confirm` — ничего. Если новый экран уже есть в стеке — стек обрезается до него и (если вкладку не задали явно) восстанавливаются его `filter/page`. Иначе: ROOT → стек пуст; иначе в стек кладётся `{before, bf, bp}` (кроме MODAL-`before`); сбрасываются `V.filter=1` (если не задан явно) и `V.page=1` |
| `V.home()` | 99_boot.lua:171 | в стартовое меню |

`V.nav` хранит тройки `{screen, filter, page}`. `V.filter` — номер вкладки, `V.page` — страница пейджера; оба глобальны для текущего экрана.

### 1.8. Диалоги, тосты, ошибки

* `V.confirm(title, text, fn, yes)` (00_core.lua:766): кладёт `V.dlg={title,text,fn,yes,from,filter,page}`, экран `confirm`. Ничего не выполняется до нажатия.
* Экран `confirm` (99_boot.lua:193): заголовок, текст, кнопки «Да»/`yes` и «Отмена», подсказка про боковые кнопки.
* `V.dialogAnswer(ok)` (00_core.lua:770): восстанавливает `from/filter/page`, при `ok` вызывает `fn()` (внутри той же задачи `V.run`).
* `V.err` — однострочное сообщение/отказ. Показывается `V.toast` вместо заголовка (в `V.header`) или поверх экрана (drawOnce). Сбрасывается на следующем касании/клавише. Тап по тосту в рамке = `V.back`.
* `V.toast(y, h, w)` (00_core.lua:684): рамка + до 2–3 строк `V.err`.
* `V.failure` — фатальная ошибка корутины; показывается `V.busy`, любой ввод → `V.home()`.

### 1.9. `App.tx` — транзакция, превращающая падение в отказ

`App.tx(fn)` (00_core.lua:153):
```lua
local nextId = V.txSeq + 1
if V.lastTx >= nextId then return false end
local ok, r1, r2, r3 = pcall(fn, nextId)
if not ok then V.err = tostring(r1); return false end
if r1 ~= false then V.txSeq = nextId; V.lastTx = nextId; V.dirty = true end
return r1, r2, r3
```
* `fn` возвращает `false` — отказ без коммита (но **изменения, уже сделанные до `return false`, не откатываются**).
* Исключение внутри — **не падение**, а `V.err` с текстом Lua-ошибки (тост). Поэтому баги в обработчиках «проглатываются»: тесты должны искать в тексте экрана `attempt to`, `nil value` и т. п. (так делает `tests/device.lua:63`), и прогоняться также на русском пакете.
* `V.txSeq` сохраняется в CORE (поле 22).

### 1.10. `V.log`, dirty и автосохранение

* `V.log(tag, text)` (00_core.lua:139): строка `"дд.мм.гггг · [tag] text"` в `V.logbook`; через `Store.pushPagedEntry(V.logbook,'logPages','lg',…)` — старые записи уходят страницами на карту (см. 2.5). Без Store — кольцо на 40.
* `App.markDirty()` / `V.markDirty` (00_core.lua:133) → `V.dirty=true`. Также `V.dirty` ставят `App.tx`, `Week.spend`, `Scene.push` и многие экраны напрямую.
* `V.autosave(changed)` (99_boot.lua:27): только если `V.dirty`, есть Store и `V.inGame ~= false`. Пишет слот 0 если сменился экран, сменился день (`V.elapsed ~= V.savedDay`) или накопилось 6 действий (`V.saveTaps`). Перед записью `V.tidy(true)`; при неудаче — `V.clean()` и повтор («жизнь не должна потеряться из-за памяти»). Вызывается из `V.step` после завершения задачи (кроме `loading`).
* Явные сохранения: `on_leave`, `V.quit`, «Выйти в начало», боковая кнопка `save`, `UI.createLife`, `Store.loadSlot` из ручного слота, `V.otherLang`.

### 1.11. Память

| Функция | Где | Суть |
|---|---|---|
| `V.mem()` | 00_core.lua:242 | `ctx.gc:count()` в КБ, обновляет `V.highGC` |
| `V.tidy(now)` | 99_boot.lua:58 | сборка мусора, если память выросла на 4% (`now`) / 15% от `V.gcBase` |
| `V.clean()` | 99_boot.lua:65 | память кончилась: `townart.reset`, `House/Plant/Pen.forget`, `Scene.shut`, `App.coldShut/coldDrop`, `V.bigNow=nil`, `gcBase=0`, `tidy` |
| `V.full(e)` | 99_boot.lua:75 | ошибка содержит `memory` |
| `App.cold(id, ups)` | 00_core.lua:95 | загрузка «холодной» функции: полка `fl(id/1000)` через `App.shelf`, функция `[id%1000](ups())`; кэш в `App.F[id]` (если не `held`) |
| `App.coldShut()` | :111 | забыть открытые полки (после каждого кадра и задачи) |
| `App.coldDrop(few)` | :112 | забыть `App.F`, если функций больше `few`; сбрасывает `App.seenScreens` |
| `App.coldHold(d)` | :114 | счётчик «нельзя кэшировать» на время смены жизни (`resetState`, `loadSlot`) |
| `App.resetState()` | :116 | новая жизнь: для каждого модуля `reset()` или `unpack(nil)` (кроме hero_health/world), `setExtra({})` (кроме hero_health); `Scene.shut()`, `V.hr=19`, обнулить `report/event/dlg/cancel/err/nav` |

---

## 2. Хранение (00b_storage.lua)

Только `ctx.storage:read/write/remove`. Всё пишется текстом.

### 2.1. Низкий уровень

| Функция | Строка | Суть |
|---|---|---|
| `rawRead(f)` | :35 | `pcall`, пустая строка = нет файла; `Store.ioReads++` |
| `rawWrite(f, data)` | :45 | `data==''` → удаление (`remove` или запись пустого); иначе запись + **чтение-проверка**; при ошибке `V.err` «Не удалось записать…» / «запись не прошла проверку» |
| `packChecked(p)` / `unpackChecked(raw)` | :71/:75 | конверт `"<payload>#<V.hash(payload)>"`; битый хеш → `nil` |
| `writeSide/readSide` | :84/:87 | побочные файлы с меткой жизни `"g<V.gid>\n"`: чужой `gid` → игнор (файлы прошлой жизни в слоте 0 не протекают) |
| `writeAtomic(prefix, seq, payload)` | :96 | двойной буфер: файл `prefix_(seq%2).txt`, тело `seq|payload` в конверте |
| `readAtomic(prefix)` | :107 | читает оба буфера, берёт валидный с большим `seq` |
| `nextSeq(sid)` | :558 | продолжает `seq` от максимума (файл на карте, индекс) — старый слот не «победит» новый при потере индекса |

### 2.2. Файлы на карте

| Файл | Кто пишет | Содержимое |
|---|---|---|
| `lang.txt` | loader | `ru`/`en` |
| `idx2_0.txt`/`idx2_1.txt` | `Store.saveIndex` (:252) | реестр: строки `M:` (lastSlot, nextWid, nextHid, nextGid, опции: бит0 en, бит1 sideOff, бит2 mapLite; затем `V.keys` up,down,page), `W:` миры, `H:` герои, `S:` слоты, `B:` биографии (последние 16) |
| `s_<sid>_0/1.txt` | `Store.saveSlot` | сохранение слота (sid 0 = автосейв, 1..5 ручные) |
| `s_<sid>_t<cid>.txt` | `flushActiveTown` | состояние города (полки магазинов и т. п., сериализует `items_housing.packTownState`) |
| `s_<sid>_k<cid>.txt` | `writeCityNotes` (из 03_knowledge) | знания героя о городе |
| `s_<sid>_lg<n>.txt` | `pushPagedEntry` | страницы дневника по 20 записей |
| `s_<sid>_pr<n>.txt` | — | зарезервировано для газет; `V.pressPages` всегда 0 (никто не пишет) |
| `h_<hid>.txt` | `saveHeroTemplate` | шаблон героя (имя, пол, возраст, 6 статов, portraitId, note=внешность) |
| `w_<wid>_hist.txt` | `offloadWorldHistory` (из 01_world:667) | история городов до старта; **читателя нет** — данные только выгружаются из RAM |
| `bio_<id>.txt` | `saveCompletedBio` (из 09_edu_law:428) | текст завершённой жизни |
| `hall.txt`, `dares.txt` | `Store.keep/kept` (:531) из 63_clan, 67_obit | данные «поверх жизней» (`V.packT`) |
| `world0/1.txt` | наследие 1.1 | только читаются (`readLegacy11`, :749) |

### 2.3. Формат сохранения слота

`Store.buildPayload()` (:568) — строки, разделённые `\n`:

1. `CORE=` 29 целых через запятую (порядок важен, `coreNumbers` требует ≥20):

| # | Поле | # | Поле |
|---|---|---|---|
| 1 | `V.seed` | 16 | `V.day` |
| 2 | `V.profile` (климат) | 17 | `V.hour` |
| 3 | `V.encode()` (слои карты + месяц) | 18 | `V.minute` |
| 4 | `V.sel` | 19 | `V.elapsed` (дней с начала) |
| 5 | `V.center` | 20 | способ движения: 2 машина, 3 лодка, 1 пешком |
| 6 | `V.ru` | 21 | `V.atlasMode` |
| 7 | `V.boat` | 22 | `V.txSeq` |
| 8 | `V.hero` (гекс героя) | 23 | `V.hr` (поток `rollHero`) |
| 9 | `V.sizeId` | 24 | `Store.worldId` |
| 10 | 2 океан / 0 legacy / 1 | 25 | `Store.heroId` |
| 11 | `V.nations` | 26 | `V.logPages` |
| 12 | `V.density` | 27 | `V.pressPages` |
| 13 | `V.chance` | 28 | `V.gid` (id жизни) |
| 14 | `V.base` (год начала мира) | 29 | `V.gv` (версия жизни; 2 у новых) |
| 15 | `V.year` | | |

2. `WDELTA=` — `world.packWorldDelta()`: изменения мира относительно генерации по seed.
3. `LOG=` — горячая часть `V.logbook` (escape, `;`-разделитель).
4. Для каждого модуля в порядке `App.order`: `MOD:<name>=<m.pack()>` (старые ручные форматы, `\n` → пробел) и `EXT:<name>=<V.packT(m.extra())>` (если не `{}`).

`Store.peek(payload)` (:132) достаёт описание слота (имя героя из начала `MOD:hero_health`, деньги — 18-е поле этой строки).

**`V.packT/V.unpackT` (00_core.lua:981-1040)** — компактный сериализатор для `extra()`: числа `n…` (целые `%.0f`, дробные `%.4f`), булевы `b0/b1`, строки `s…` с %XX-экранированием `%|;:,~={}\n`, таблицы `{k=v,…}` с **отсортированными ключами** (одинаковое состояние → одинаковая строка). Глубина ≤6, вложенные таблицы ≤5; функции и прочие типы пропускаются; NaN/inf → `n0`. Ключи — только number/string.

**Правило для модулей:** новое состояние модуля — через `extra()`/`setExtra(t)`; `setExtra` обязан принимать `{}` (новая жизнь) и отсутствующие поля (старые сейвы). `pack/unpack` — устаревший путь, используется старыми модулями (например `time_week`: `"tempo:foodPlan:remainingDays"`, 06_time_week.lua:589).

### 2.4. Загрузка и миграция

`Store.loadSlot(sid)` (:641):
1. Валидация: CORE читается и есть `\nMOD:hero_health=`, иначе `V.err` и `false` — **текущая игра не трогается**.
2. Разбор секций `WDELTA/LOG/MOD:/EXT:`.
3. `App.coldHold(1)`, `App.resetState()`, восстановление CORE-полей в `V`, `V.decode(v[3])`, лог.
4. **Мир регенерируется из seed**: `world.resize(sizeId)`; `V.restoredDelta = wdelta`; `world.gen(savedHero, true)`.
5. `V.quiet=true`; для каждого модуля по `App.order`: `V.pause(6)`, `m.unpack(modData[name])`, `m.setExtra(V.unpackT(extData[name]))`.
6. `Scene.shut()`, `V.hr`, `V.sel/center`, `Civic.refresh()`, `world.pickMode(v[20])`, `updateRoutes()`.
7. Побочные файлы копируются в слот 0 (`copySlotSidecars(sid, 0, …)`), `Store.slot=0` — дальше жизнь всегда идёт в слоте 0, ручной слот не трогается.
8. `swapActiveTown(текущий город)`, `V.inGame=true`, `V.nav={}`; если `sid~=0` — сразу `saveSlot(0,true)`; экран `place` или `map` (или `bio_end`, если герой мёртв).

Что **не сохраняется**, а строится заново: весь мир (рельеф, города, дороги, производство) из `V.seed` + параметров + `WDELTA`; кэши картинок; маршруты (`updateRoutes`); растр карты; страницы сцен (код на полках). Знания о неактивных городах и состояние неактивных городов лежат в побочных файлах.

Миграции: CORE-поля читаются с дефолтами (`v[n] or …`); `Store.importLegacy11(asSimulator)` (:770) — импорт сейва 1.1 в новую жизнь (атлас/симулятор), `hero_health.migrateFrom11`. Модули обязаны терпеть отсутствие своих `MOD:`/`EXT:` строк.

### 2.5. Пейджинг RAM

* **Активный город** — `Store.swapActiveTown(cid)` (:450): в RAM только один город (`Store.activeTownId/Data`); прежний сбрасывается в `s_0_t<cid>.txt` если `data.dirty`; новый читается или создаётся `items_housing.initTownState`. Вызывается при каждом прибытии (08_transit:38, 45_way:122, 21_prison, 53_purse, hero spawn) и при доступе к магазинам/жилью. `saveSlot` всегда начинает с `flushActiveTown()`.
* **Дневник** — `Store.pushPagedEntry(buf, counterKey, tag, s)` (:491): при `#buf ≥ hotLogLimit(14)+pageSize(20)=34` первые 20 записей уходят в `s_<slot>_<tag><n>.txt`, `V[counterKey]++`. Чтение — `Store.readArchivePage(tag, n)` (:510); журнал читает по одной странице (кэш `UI.arch`, 12_ui_shell.lua:967).
* **Знания о далёких городах** — `writeCityNotes/readCityNotes` (:520/:525), вызывает 03_knowledge.
* **История мира** — `offloadWorldHistory` (:407) вырезает `t.log` городов после генерации.
* `copySlotSidecars(from, to, visitedIds, logPages, pressPages)` (:471) — копирует `t/k` файлы посещённых городов (`knowledge.visitedCityIds()`) и страницы дневника при записи в ручной слот / загрузке; с `V.pause(12)` между файлами.

### 2.6. Прочее API Store

`Store.newGame()` (:740) — новый `V.gid` из `idx.nextGid`, слот 0. `saveHeroTemplate` (:293) — не более 8 героев (иначе `V.err`). `registerWorld` (:363) — до 6 миров, удаляет старые неиспользуемые. `deleteSlot` (:730). `saveCompletedBio` (:535) — не более 16 биографий.

---

## 3. Время (06_time_week.lua)

### 3.1. Модель

* Календарь в `V`: `V.day`, `V.month` (через `V.date(m)`, который ставит и `V.season`), `V.year`, `V.hour`, `V.minute`, `V.elapsed` (счётчик дней). `V.current()` (00_core.lua:345) — текущий месяц с учётом сезона; `V.future(days)` → `d, m, y`; `V.stamp(days)` → `"дд.мм.гггг"`; `V.weekday()` 1=Пн..7=Вс.
* **Минуты дня** — `Week.spend(mins)` (:73): тратит свободное время до `Week.dayLimit()` (:62): 23:00, а в рабочий день до смены — 15:00. Не хватает → `V.err` «нажмите День» и `false`. Каждое городское действие должно звать `Week.spend` **до** `App.tx`.
* **Единственный путь через полночь** — `Week.passNight(led, shelter)` (:145). Любые поездки, ночёвки, тюрьма, «День/Неделя» идут через неё, поэтому зарплата, аренда и хуки не пропускаются.

### 3.2. Сутки

`Week.stepOneDay(led)` (:234): `App.emit('morning', p, led)` → тюрьма (`passNight(led,'dorm')`) → тяжёлая болезнь (день в постели, `paused`) → рабочий день: `Jobs.workShift(tempo)` (может вернуть `'event'` — развилка на смене → экран `shift_event`; строка — остановка по усталости/болезни) → командировка `V.Trip.shift()` → выходной (стресс −12, настроение +6) → `passNight`.

`Week.passNight` по порядку:
1. `App.emit('day_step', p, led)`.
2. Если наличных <4 — берёт $10 из кассы своей фирмы.
3. `dinner(p, led)` (:96): еда по плану `Week.foodPlan` (план понижается, если денег не хватит до понедельника), паёк, обед в долг у столовой, благотворительная кухня; «деньги на исходе» → `led.stopReason`; голод → `stopCode='hunger'`.
4. Аренда за ночь (`Items.accrueRentNight`).
5. Ночлег: при `open` и ≥$2 в городе — ночлежка; `Hero.sleepNight(p, bed)`; падение здоровья ниже 35 → `stopCode='ill'`.
6. Дата +1, 08:00, `led.daysLived++`; день рождения; смена года → `App.emit('year_end', year)`.
7. Понедельник: `Jobs.closePayWeek(led)` (зарплата) и `App.emit('week_end', p, led)`.
8. Возврат `'dead'` (через `Week.die`), `'paused'` (есть `stopReason`) или `'ok'`.

Леджер `freshLedger(p)` (:45, также `Week.newLedger`): `startCash, earned, bizProfit, foodSpent, rentAccrued, transitSpent, daysWorked, daysLived, stopReason, stopCode, start{Health,Energy,Satiety,Stress}, craftId, startCraft` + поля, которые дописывают хуки (`note`, `diary`, `family`, `tax`, `usual`, `sickDays`, `plan`, `loadToday`).

### 3.3. Хуки времени

| Хук | Когда | Аргументы | Назначение (подписчики) |
|---|---|---|---|
| `morning` | начало `stepOneDay` | `p, led` | утренние события (11_underworld, 29_talk) |
| `day_step` | начало каждой ночи (`passNight`) | `p, led` | ежедневная симуляция ~18 модулей: болезни, семья, пресса, праздники сцен, рейсы… |
| `week_end` | понедельник после зарплаты | `p, led` | недельные расчёты ~55 модулей: бизнес, аренда, выборы, рынок, сцены жителей, привычки и т. д. |
| `year_end` | смена года (и при перемотке лет в 71_kin) | `year` | 02_civic (перерасчёт городов), 18_town, 55_foe, 61_friend, 71_kin |
| `city_mod` | 02_civic.lua:416 при пересчёте шкал города | `t, d` | поправки к шкалам города (мэр, история, события, эры) |
| `deal_cards` | рисование вкладки «Дела» | `cards` | модуль добавляет `{label, fn}` карточку |

### 3.4. Ход недели и прерывания

`Week.advanceTurn(forcedDays)` (:318):
* Сначала незакрытые решения: `Jobs.pendingEvent` → `shift_event`; `Biz.pendingEvent` → `biz_event`; `Social.pendingReq` → `friend_req`; `Scene.q[1]` → `scene`. Время не идёт.
* Дни: `forcedDays` или остаток прерванной недели `Week.remainingDays`, или 7 (если есть работа/мэрство/фирма) / 1.
* Внутри `App.tx`: цикл по дням с `V.busySub`, `V.pause(6)`, `stepOneDay`. Остановка, если: `'event'` (при перемотке ≥20 дней развилка на смене автоматически отклоняется `opts[3]`), `'paused'`/`'dead'`, появилось ожидающее (`Biz/Social/Scene/Events/Story.pending`) или нажали «Остановить» (`V.cancel`). Остаток дней — в `Week.remainingDays`.
* `afterTurn(led, showReport)` (:285): приоритет экранов: `bio_end` → `biz_event` → `friend_req` → `scene` → `world_event` → `story` → `week_report`; при одном дне без отчёта — краткая сводка в `V.err` (`led.diary` или «деньги ±, бодрость ±…»).
* `Week.resolveShiftChoice(choiceFn)` (:306) — ответ на развилку смены: выполняет выбор, дожигает ночь и продолжает `advanceTurn` с остатком.
* `UI.live(n)` (12_ui_shell.lua:41) — кнопки День/Неделя/Месяц: запоминает `UI.from` (экран, вкладка, страница) и зовёт `advanceTurn(n)`; `UI.resume()` (:46) по «Закрыть» отчёта возвращает туда.
* `Week.travel(hours, shelter, led)` (:207) — часы в пути с ночёвками через `passNight`. `Week.restDay()` (:223) — день отдыха без смены.
* `Week.pendingAny()` (:369).

### 3.5. Экраны времени

| Экран | Функция | Что видит игрок |
|---|---|---|
| `shift_event` (MODAL) | `drawShiftEvent` :372 | развилка на смене: описание и варианты `ev.opts` |
| `week_plan` | `drawWeekPlan` :489 | баланс недели (жалованье/жильё/еда/кредит), темп `mentor/normal/hard`, стол (→ `table`), «хватит ли сил» (`Week.balance` :482), кнопки «Дожить прерванные дни», «Неделя», «Месяц» (через `V.confirm`) |
| `week_report` (MODAL) | `drawWeekReport` :533 | итог: причина остановки/заметка, строка привычек `V.Habit.line()`, деньги и разбивка, рост ремесла, 4 потребности до→после, дневник, совет `Week.diagnose` (:385) с кнопкой действия, «Жить дальше», «Закрыть» → `UI.resume()` |

`Week.diagnose(p, r)` возвращает `{title, body, btn, act}` по приоритету: болезнь → нет жилья → истощение → голод → стресс → «всё в норме».

---

## 4. Справочник UI-инструментов

Координаты — в системе экрана (с учётом `V.oy`), кроме отмеченных. Шрифты кэшируются в `V.fontCache[sz]` (`getFontEntry`, 00_core.lua:404).

### 4.1. Правило общих инструментов

* **Длинный текст → `V.flow`**, длинный список → **`V.pager`**. Не писать собственных постраничников/переносов (память проекта «universal tools»).
* Шрифт устройства не имеет стрелок/кругов/треугольников: символы `‹ › ▲ ▼ → ● ○` рисуются линиями (`SIGN`, 00_core.lua:448, `drawSign` :475), а `№ × … – − •` заменяются (`PLAIN` :447). Не использовать иных спецсимволов (в эмуляторе их видно, на устройстве — пустые квадраты).

### 4.2. Примитивы рисования (00_core.lua)

| Функция | Строка | Назначение |
|---|---|---|
| `V.line(x,y,u,v)` | :429 | линия (x обрезается 0..479) |
| `V.box(x,y,w,h)` | :433 | контур прямоугольника |
| `V.ink(x,y,w,h)` | :437 | чёрная заливка |
| `V.cut(x,y,w,h)` | :441 | белая заливка (стирание) |
| `V.text(x,y,s,w,sz,mid)` | :534 | строка; `w` по умолчанию до 470; `sz` 22; уменьшает шрифт до 16, затем обрезает с `..`; `mid` — по центру |
| `V.bold(x,y,s,w,n,mid)` | :581 | жирный = текст дважды со сдвигом 1px (2 команды) |
| `V.right(x,y,s,sz)` | :564 | текст, оканчивающийся в x |
| `V.wrap(s,y,maxW,lineH,maxLines)` | :588 | перенос по словам с x=17; шрифт от `lineH` (<20→16, ≤22→18, иначе 20); `\n` — абзац; `maxLines` обрезает с `..`; не рисует ниже y 684 (рамка) / 776; возвращает y под текстом. При `V.cap ~= nil` только собирает строки в `V.cap` |
| `V.wrapAt(s,x,y,w,lineH,maxLines)` | :295 | перенос в колонке с произвольным x (грубая оценка ширины) |
| `V.years(n)` | :530 | «1 год / 2 года / 5 лет» |
| `V.num`, `V.dollars`, `V.money`, `V.pct`, `V.per` | :263-:288 | форматирование чисел; `V.money` короткий вид `$50.5k/$5.5M/$1.2B` |
| `V.lower/V.upper` | :311/:319 | регистр первой буквы с кириллицей |
| `V.L(ru,en)` | :176 | текст на текущем языке (раскрывает упакованные буквы `App.let/App.grp`); `V.Ltbl` :184 |

### 4.3. Интерактивные элементы

| Функция | Строка | Назначение |
|---|---|---|
| `V.hit(x,y,w,h,fn,label)` | :629 | зона касания; пул `V.hits` переиспользуется, `V.hitCount` сбрасывается `V.resetHits()` в начале кадра. **Первая зарегистрированная зона выигрывает** при перекрытии. `fn(x, y)` получает точку касания |
| `V.btn(x,y,w,h,s,fn)` | :641 | кнопка: рамка с отступом 2, текст 22 по центру, `V.hit` при `fn` |
| `V.card(x,y,w,h,fn)` | :649 | рамка со скошенными углами (одна polyline), опционально кликабельна |
| `V.tabs(labels, actions)` | :845 | ряд вкладок на y=158 (в TABBED-рамке оказывается под заголовком), активная — `V.filter`, подчёркнута. По умолчанию тап ставит `V.filter=i; V.page=1`; `actions[i]` заменяет. Заполняет `V.tabCount/V.tabActions` для боковых кнопок |
| `V.tab(n,s,fn)` / `V.info(n,s)` | :820/:824 | старые строки-кнопки/строки на фиксированных y |
| `V.pager(y,total,per)` | :780 | **список**: `V.pageMax`, клампит `V.page`, рисует «‹ 2 / 5 ▲▼ ›» на y при >1 стр.; возвращает `first, last` индексы. Боковые кнопки и свайпы листают автоматически |
| `V.flow(blocks,y,bottom,key)` | :795 | **длинный текст**: `blocks = {{head, text}, …}`; режет на строки (через `V.cap`), раскладывает между y и bottom, при переполнении — кнопки «‹ Назад»/«Дальше ›» у `bottom`; страница хранится в `V.flowAt[key]`. Возвращает `y, n` |
| `V.scale(x,y,w,i,n,lo,hi,set,marks)` | :570 | шкала с ползунком; тап/драг в любую точку → `set(k)` |
| `V.bar(y,label,value,maxVal)` | :828 | полоса: при `maxVal==10` — 10 квадратиков, иначе заливка 0..maxVal |
| `V.confirm(...)` | :766 | см. 1.8 |
| `V.toast(y,h,w)` | :684 | см. 1.8 |

### 4.4. Каркас экрана

| Функция | Строка | Назначение |
|---|---|---|
| `V.header(s, sub)` | :719 | в рамке: статусная строка, затем тост (`V.err`) или заголовок с «‹» и хит-зоной `V.back` (не в модальных), подзаголовок `sub` (y 63), линия 83, затем `V.oy = TAB_SHIFT/PLAIN_SHIFT`; правые 129 px заголовка занимают кнопки День/Неделя (`UI.skips(83)`). Без рамки — крупный заголовок y 10 и двойная линия |
| `V.statusLine()` | :698 | строка 0–34: время, деньги, Зд/Бодр/Сыт/Нерв (рамка при плохом значении; тап → `V.open('care', k)`), батарея или `DBG` |
| `V.bottom(fn, label)` | :751 | в рамке: кнопка рисуется **только** при `label` (y 646, модальные 726), иначе лишь `V.backFn = fn` — **`V.backFn` нигде не читается** (кроме записи в 41_ring), Back идёт через стек `V.nav`. Без рамки — кнопка «Назад» на y 722 |
| `UI.topBar(onMap)` | 12_ui_shell.lua:14 | шапка корневых вкладок (0–78): статус, меню-бургер (→ `menu`), день недели+дата (→ `season`), блок «Смена/план недели» (→ `week_plan` или `run`) или на карте «В путь» (→ `trip`), справа `UI.skips(77)` |
| `UI.skips(h)` | 12_ui_shell.lua:101 | кнопки «День» (`UI.live(1)`) и «Неделя» (`UI.live(7)`) в x 351–480 |
| `UI.dock()` | 12_ui_shell.lua:87 | нижняя панель 704–800: 5 вкладок с гравюрами, активная подчёркнута; тап → `V.open(target, 1)` |

### 4.5. Картинки и символы

| Функция | Где | Назначение |
|---|---|---|
| `V.pic(name,x,y,keep)` | 12_ui_shell.lua:74 | гравюры из `PIC` (:54): map, place, hero, lady, deals, journal, flag, layers, aim, peak, pine, sea, hut, lorry, bus, train, plane, call. Данные — пары символов (код−40/41), полилинии; `keep` кэширует точки для повторного кадра. Центр (x,y) |
| `V.icon(x,y,k)` | 00_core.lua:950 | логотип стартового экрана из RLE `LOGO_RLE`, масштаб k |
| `V.symbol(x,y,k,s,inv)` | 00_core.lua:930 | 11×11 символы `V.symbols` (1 Map … 8 Gear), строки слиты `V.mergeRuns` (:916) |
| `V.badge(x,y,k,s)` | 00_core.lua:886 | штампы 11×9 `V.stamps` |
| `Hero.portrait(x,y,p,scale,mood)` | 04b_face.lua:381 | портрет героя (см. 7.3) |
| `V.Face.who(x,y,scale,o,mood)` | 04b_face.lua:174 | лицо любого NPC по имени |

### 4.6. Случайность и утилиты

| Функция | Где | Суть |
|---|---|---|
| `V.rand(n)` | 00_core.lua:192 | Шраге 31 бит, поток `V.rng` — только генерация мира |
| `V.roll(i,s,n)` | :200 | без состояния: хеш от seed, i, s, `V.totalHex`, profile |
| `V.rollHero(n)` | :209 | поток героя `V.hr` (сохраняется) |
| `Scene.dice(n)` | 15_scenes.lua:11 | отдельный поток `Scene.rng` для страниц (сохраняется в extra) |
| `V.hash/V.esc/V.unesc` | :961-:975 | хеш строки; %XX-экранирование `%|;:,~=` |
| `V.encode()/V.decode(v)` | :388/:394 | 7 флагов слоёв карты `V.on` + месяц в одно число |
| `V.clockStr()`, `V.calendar()`, `V.weekdays()` | :384/:336/:337 | |

---

## 5. Каталог экранов оболочки

### 5.1. Регистрация

`mod.screens = {name = drawFn}` в `App.reg` → `App.screens[name]`. Экран — функция без аргументов, вызывается из `drawOnce` в каждом кадре; может сменить `V.screen` (перенаправление). Состояние экрана держать в таблице модуля, а не в замыканиях кадра.

### 5.2. Пять корневых вкладок (док)

| Вкладка | Экран | Функция | Содержимое |
|---|---|---|---|
| Карта | `map` / `world` | `drawMapScreen` 12_ui_shell.lua:481 | `W.prepare()`, `W.showmap(big)`, `UI.topBar(true)`; справа 5 кнопок (y 327+49k): «Мои места» → `spots`, «Слои» → `layers`, «Ближе» (world→map, map→план города `V.Town.show(cid)`), «Дальше» → `world`, «Ко мне»; низ 580–698: мини-иконка, имя, население/экономика или температура, время пешком; кнопки «В город/Привал» → `place` или «О городе» → `inspect`, «Маршрут» → `trip`. В конце `W.askMore()` — второй кадр карты |
| Место | `place` | `drawPlaceScreen` :732 | вне города/в заброшенном — `campScreen` (:698: привал +энергия раз в день, ночёвка = `advanceTurn(1)`, попутка → `transit` вкладка 3, паёк, риск болезни). В городе: `Know.onArrive`, заголовок города, вкладки «Куда / О городе / Люди / План» (План = `V.Town.show(cid)`). «Куда» — плитки по группам (см. 5.3). «О городе» — `scaleRows` (8 шкал 1..10, тап → `city_item`). «Люди» — NPC города (`V.Social.townPeople`, тап → `Social.openTalk`), кнопка мэра → `politics` |
| Герой | `hero` | `drawHeroScreen` :812 | портрет (тап → `face`), вкладки «Сейчас / Умения / Сумка / Семья / Судьба». Сейчас: работа, жильё, 5 полос (тап → `care` k), совет `Week.diagnose`. Умения: образование, ремёсла (`V.pager` по 3), 6 статов, «Развитие» → `train`. Сумка: вес/объём, паёк/лекарства/палатка/вещи (надеть/применить), `V.pager` по 5. Семья: `V.Kin.tree(212)`, → `family`. Судьба: биография, черты, линия жизни `V.Past.life`, → `life`, `fate`, `journal` |
| Дела | `deals` | `drawDealsScreen` :937 | заголовок + наличные; карточки от `App.emit('deal_cards', cards)`, `V.pager` по 7 |
| Дневник | `journal` | `drawJournalScreen` :977 | вкладки «Хроника» (`logEntry(n)` :967 — новые сверху, старые страницы читаются с карты, `V.pager` по 4), «О городе» (факты `Know.ensureCity`, пометка устаревших), «Знакомые» (`Know.contacts` по доверию), «Газеты» (`V.Press.issues` → `press`) |

### 5.3. Плитки экрана «Место» (вкладка «Куда», 12_ui_shell.lua:752-786)

Плитка показывается, только если экран-цель зарегистрирован (`App.screens[target]`) или цель — функция. Тап → `V.open(target, tl[4] or 1)`.

| Группа | Плитка → экран (вкладка) |
|---|---|
| Каждый день | Прогулка → `go_walk`; Магазины → `shop`; Жильё → `housing`; Больница → `clinic` |
| Дело и деньги | Работа → `jobs` (или Командировка → `mission`, если `V.Trip.cur`); Подработки → `gigs`; Своё дело → `business` (1 если есть фирмы, иначе 2); Банк → `bank` |
| Город | Учёба → `edu_law`; Суд и закон → `law`; Ратуша → `politics`; Вокзал → `transit` (1); Газета → функция (`V.Press.view=nil; V.open('press',1)`); Клуб → `underworld` (1) |

### 5.4. Прогулка `go_walk` (drawWalkMenuScreen :621)

Список карточек-действий; каждое через `act(mins, cost, energy, fn)` (:628): проверка бодрости и денег → `Week.spend(mins)` → `App.tx`. Результат — в `UI.walkMsg` (показывается вверху).

| Действие | Время/цена | Эффект |
|---|---|---|
| Осмотреться и прочесть вывески | 60 мин, −4 бодр. | записывает в знания аренду и зарплату (`Know.record`) |
| Расспросить прохожих | 30 мин | знакомство (`Social.bond`), новость/событие, факт о больнице |
| Столовая / Обед у хозяйки | 45 мин, `Civic.at(2)` | сытость +42 |
| Парк / Прогулка за околицей | 60 мин | нервы −10 |
| Бар / Посиделки (в деревне без бара) | 90 мин, `Civic.at(4)` | нервы −18, знакомство |
| Рестораны и удовольствия | — | → `luxe` (не в деревне) |
| Подёнщина (без работы) | 240 мин, −24 бодр. | +$3, раз в день |
| Читальня (с работой, если есть служба 1) | 120 мин | нервы −6, учёт +1 раз в день |
| Подработки | — | → `gigs` (если есть `V.Scene`) |

### 5.5. Старт, сохранения, новая жизнь

| Экран | Функция | Суть |
|---|---|---|
| `start` | `drawStart` 12_ui_shell.lua:122 (также `drawFallback`) | логотип; «Продолжить: <герой · дата>» (слот `idx.lastSlot`, `Store.loadSlot`); «Новая жизнь» → `V.Guide.newGame()` → `pick`; «Случайная судьба» (случайный герой + `origin`); «Сохранения» → `slots`; «Миры и судьбы» → `roster` (2); импорт 1.1 → `import11`; язык (`V.otherLang`), «Как играть» → `help`, «Выход» (`V.quit`) |
| `import11` | `drawImport11` :151 | жить в мире 1.1 / открыть как атлас |
| `slots` | `drawSlots` :160 | 6 ячеек (Авто + 1..5): Открыть (с `V.confirm`, если есть автосейв), Записать (подтверждение перезаписи), Удалить |
| `roster` (TABBED) | `drawRoster` :197 | вкладки Герои/Миры/Биографии, `V.pager` по 5; «Играть» героем → `new`; «Выбрать» мир → `pick` с параметрами мира; биография → `bio` |
| `bio` | `drawBio` :239 | текст `Store.readCompletedBio` |
| `pick` | `drawPick` 12b_guide.lua:149 | до 8 сохранённых героев с лицами (`V.Face.coarse` при >5), выбор → «Играть» (→ `new`), «Изменить» (→ `creator`), «Убрать»; «Создать героя», «Первый встречный» |
| `new` | `drawNewWorld` 12_ui_shell.lua:304 | эскиз острова (`sketch` :259), эпоха по году (`ERA`), шкалы: год (`App.cfg.min/maxStartYear`), размер (1..4), страны (1..6), плотность городов (`TOWNS`), климат (4 карточки с гравюрами), код мира → `code`; «Дальше: судьба» → `origin` (13_story) или `UI.startLife()` |
| `code` | `drawCode` :350 | цифровая клавиатура для `V.draft` (до 7 цифр) |
| `creator` | `drawCreator` :364 | портрет, имя (→ `letter`), внешность (→ `face`), случайно, пол, возраст ±1 (18..65), 6 статов (1..`Hero.TOP`=7, 24 очка), «Сохранить героя» (`Store.saveHeroTemplate`) → `pick` |
| `letter` | `drawKeyboard` :446 | экранная клавиатура кириллица/латиница для имени (`UI.edit`, ≤24 символа) |
| `face` | `edit` 04b_face.lua:384 | редактор внешности: 12 частей `Face.PARTS` ‹/›, «Случайно», «Старость» (`p.age2=70`) |
| `origin` | 13_story (не этот раздел) | выбор происхождения, затем `UI.startLife` |

`UI.startLife()` (:438) — подтверждение, если есть автосейв, затем `beginLife` (:434) → `UI.createLife()` (:405): `App.resetState()`, seed из `V.draft` или часов, `V.hr`, параметры мира, `Store.newGame()`, `V.inGame=true`, `W.resize/gen`, `Hero.spawn(p)`, `W.updateRoutes()`, `V.open('place',1)`, `Store.saveSlot(0,true)`; если есть `V.Story.pending` → `story`; если у героя есть предыстория — `V.open('life', 2)`.

### 5.6. Карта и города

| Экран | Функция | Суть |
|---|---|---|
| `inspect` | `drawInspect` :587 | о городе (шкалы, если известен уровень ≥1; заброшенный; неизвестный) или о местности (вода, лёд, великие стройки `V.Great.note`); «Пешком» → `trip`, «Билеты» → `transit` |
| `city_item` | `drawCityItem` :549 | одна шкала города крупно: значение, текст, «Почему так», «Что это значит для вас», сравнение со своим городом, кнопки действий `r[7]` (только в своём городе), листание ‹ › по шкалам. Данные — `Know.cityScale(t)` → строки `{id, name, value, text, why, means, actions}` |
| `trip` | `drawTrip` :1044 | маршрут пешком: часы, ночёвки, бодрость, пайки; «Идти пешком» (`UI.walkTo` → `V.Way.start('foot', target)`, через `Jobs.guardLeaveTown`), варианты `V.Transit.tripOptions`, «Билеты», «Попутка» |
| `layers` | `drawLayers` :1086 | 7 слоёв карты `V.on[k]` + «Простая карта» (`V.mapLite`, сохраняется в индексе) |
| `season` | `drawSeason` :1097 | 12 месяцев с температурой в выбранной точке; «Прожить месяц», «План недели»; в отладке тап по месяцу меняет дату |

### 5.7. Меню и служебные

| Экран | Функция | Суть |
|---|---|---|
| `menu` | `drawMenu` :1114 | Сохранения, Миры, Боковые кнопки (`keys`), Как играть, Настройки, Новая жизнь, Выйти в начало (сохранить + `V.home`), Выйти из игры (`V.quit`) |
| `settings` | `drawSettings` :1131 | язык, боковые кнопки, простая карта, события мира (`V.noEvents`), состояние программы, отладка (`V.debug`) |
| `diagnostics` | `drawDiagnostics` :1143 | Lua, версия, память/пик, `App.lean`, чтения/записи, размер сейва, seed |
| `help` | `drawHelp` 12b_guide.lua:113 | список тем `TOPICS` (:22) или тема; тема 1 — чек-лист «первых шагов» `STEPS` (:11) с кнопкой «Перейти» к следующему невыполненному (`G.nextStep` :20) |
| `keys` | `drawKeys` 12b_guide.lua:215 | назначение действий верхней/нижней боковой кнопке из `ACT` (:189), флаг «сначала листать» |
| `confirm` | 99_boot.lua:193 | диалог |

### 5.8. Экраны других разделов, зарегистрированные в этих модулях

| Экран | Модуль | Функция |
|---|---|---|
| `shift_event`, `week_plan`, `week_report` | 06_time_week | см. 3.5 |
| `scene`, `season_work` | 15_scenes | `drawScene` :151, `drawWork` :307 |
| `habits` | 57_habit | `draw` :162 |
| `face` | 04b_face | `edit` :384 |
| `help`, `pick`, `keys` | 12b_guide | :236 |

### 5.9. Полный список экранов, зарегистрированных в модулях раздела

`start, import11, slots, roster, bio, new, code, creator, letter, map, world, place, go_walk, city_item, hero, deals, journal, trip, inspect, layers, season, menu, settings, diagnostics` (12_ui_shell.lua:1172-1179); `help, pick, keys` (12b_guide); `shift_event, week_plan, week_report` (06_time_week); `scene, season_work` (15_scenes); `face` (04b_face); `habits` (57_habit); `confirm` (99_boot, напрямую в `App.screens`).

### 5.10. Боковые кнопки (12b_guide.lua:187-214)

`V.keys = {up=1, down=1, page=true}` (индексы в `ACT`; сохраняются в строке `M:` индекса). `ACT`: page, day, week, month, rest, eat, back, save, map, place, hero, deals, body, plan, none. `G.press(k)` вызывается из `handleKey` до листания: если действие `page`, жизнь не идёт, или `keys.page` и есть страницы — `false` (дальше общее правило).

---

## 6. Сцены (15_scenes.lua) и привычки (57_habit.lua)

### 6.1. Формат страницы

Страница — запись в `Scene.defs[key]`:

| Поле | Тип | Смысл |
|---|---|---|
| `t` | `{ru, en}` | заголовок (идёт и в дневник) |
| `x` | `{ru, en}` | текст ситуации |
| `o` | список или `function(p, a) → список` | варианты `{label, fx, said}` |
| `more` | список `{ru,en}` | доп. строка, выбирается по `(V.year + #key) % #more + 1` |
| `quiet` | bool | не писать выбор в дневник (`V.log`) |
| `must` | bool | показывается даже при `V.noEvents` (рождение, смерть, свадьба…) |
| `jail` | bool | может прийти в тюрьме (`V.jailed()`) |
| `thing` | bool | страница о вещи: лицо не рисуется |
| `when` | год | не раньше этого года (проверяет 50_chance `Days.fits`) |
| `cold` / `hot` | 1 | только в мороз (`V.heat ≤ -1`) / в жару (≥22) |
| `group`, `big`, `year` | — | условия музыкальных страниц (31_band) |

Список «меток», которые доступны без открытия полки, — `MARKS` в build.py:319: `must, jail, quiet, group, big, year, cold, hot, when, thing`.

**Вариант `o[i] = {label, fx, said}`:**
* `label` — `{ru,en}` (через `Scene.say`).
* `fx` — таблица эффектов **или** `function(p, a)` → строка-результат / `false` (= отказ, ничего не меняется). Если в таблице `cash<0` и денег не хватает — отказ с `V.err`.
* `said` — `{ru,en}` текст исхода.

Эффекты-таблицы применяет `Scene.fx(p, fx, a)` (:93): базовые ключи (cash, health, energy, satiety, mood, stress, trust, fame, craft = {id, n}, rations, meds, …) обрабатывает `V.Press.fx` (14_press), остальные — `Scene.ext[key](p, v, a)`, регистрируемые модулями: `tr` (доверие NPC по `a.n`), `fame`, `rec` (здесь, :101-110), `love/bond/kidcraft/kidedu/away` (16_family), `cond` (17_home), `resp/guard/days` (21_prison), `appr/treas/kick/susp/votes` (22_mayor), `dirt/honor/pay` (24_power), `hurt` (25_body), `skl/raise/fine/bonus/sack` (26_days), `pop/band/muz` (31_band), `hrep` (35_serv), `hate` (55_foe).

**Аргументы страницы `a`** (`e.a`): `n` имя, `f` женский род, `c` id города, `m` число, `s2`, `k` (ребёнок/ключ), `key` (жители). Подстановки `Scene.say(v, a)` (:37): `{n}` имя, `{g}`/`{v}` родительный/винительный падеж имени (`Scene.cases` :20), `{c}` город, `{m}`, `{s}`, `{$60}` — сумма в масштабе города (`V.Politics.big`), `{муж|жен}` по `a.f`, `<муж|жен>` по полу героя.

### 6.2. Очередь и экран

* `Scene.push(k, a)` (:82): берёт метки `Scene.mark(k)`; отказ, если страницы нет, если `V.noEvents and not must`, в тюрьме без `jail`/`must`, или страница уже в очереди. Иначе `Scene.q[#+1] = {k, a}`, `V.dirty=true`. **Обёрнута 57_habit** (см. 6.5).
* Очередь `Scene.q` сохраняется в `extra` (`q`); при загрузке выкидываются записи с неизвестными ключами (:437).
* Показ: `advanceTurn`/`afterTurn` открывают экран `scene` (MODAL), пока `Scene.q[1]` не пуст.
* `drawScene` (:151): заголовок, текст (с лицом слева, если у страницы есть персона `a.n` строкой и `a.f ~= nil`, не `thing`; ребёнок — `Face.kid`), `more`, кнопки вариантов. После выбора (`e.r`) — текст результата, лицо с улыбкой (`mood=1`), «Дальше» (`Scene.close`) и кнопка привычки `V.Habit.button`.
* `Scene.choose(i)` (:117): проверка денег, `App.tx`: `fx`, текст `said` + хвост эффектов → `e.r`; `V.Odds.xp(1)`; в дневник (если не `quiet`). **Обёрнута 56_echo** (56_echo.lua:50): ставит `e.i = i`, запоминает выбор для «эха» и зовёт `V.Habit.scene(e, i)`.
* `Scene.close()` (:143): удалить из очереди; следующая страница, иначе `week_report` (если не просмотрен) или `place/map`; затем `Scene.after()` (одноразовый колбэк, которым страница может открыть экран, например 52_care, 58_dream).
* `Scene.options(e)` (:112) — список вариантов (вычисляет функцию `o`).

### 6.3. Откуда берутся страницы в этом модуле

* **Праздники** `HOLIDAYS` (:183): 1.1 newyear, 1.3 thaw, 1.5 labour, 24.6 fires, 28.9 fair, 8.11 memory; `day_step` пушит страницу накануне даты (в городе, не в тюрьме). `Scene.nextHoliday()` (:229).
* **Жители** (`villagers`, :399, по `week_end`): не раньше `Scene.vnext`; для NPC города (`Social.townPeople`) по ключу `cid:slot` ведётся состояние `Scene.vil[key] = {s=0|1|2, q=день ссоры}`: доверие ≥30 → часть `v<N>a`, ≥60 → `v<N>b` (история `vilOf(npc)` из 10 `VIL`), при s≥1 и доверии ≥45 шанс 1/60 → `quarrel`; через 21 день после ссоры → `peace`. После страницы `vnext = now + 14 + dice(14)`.
* **Сезонная работа** (экран `season_work`): `WORK` (:238) — `{месяц_с, месяц_по, имя, часы, бодрость, эффекты|'fish', текст, риск%}`; `Scene.workNow(m)` (:256) — доступные; `Scene.playWork(i)` (:270) запускает мини-игру `V.Hands.gig(PLAY[i], …)` с возвратом на `season_work`, иначе `Scene.doWork(i, stars)` (:282) — раз в день, деньги ×(0.5/1/1.3/1.7) по звёздам.

### 6.4. Полки: `Scene.later`, `Scene.mark`, `Scene.shut`

Тексты страниц — около пятой части памяти, поэтому в сборке для устройства build.py (`shelves`, build.py:397) вырезает верхнеуровневые `Scene.add({...})` и вызовы `page('key', …)`/`turn('key', …)` (`PAGE_CALLS`) из модулей и заменяет их на
`Scene.later('<ключи с метками>', <s*100+q>, function() return <локали модуля> end)`.

* `Scene.later(keys, id, ups)` (:52): `where[key] = id`, метки вида `key:must:year=1950` в `marks[key]`; `:?` — метки не статичны (нужно открыть полку).
* `Scene.mark(k)` (:54): метки без чтения полки; для `:?` и обычных страниц — сам `Scene.defs[k]`.
* `Scene.defs` с метатаблицей `__index` (:63): при обращении к отсутствующему ключу открывает полку `App.shelf(fl(id/100))`, выполняет `shelf[id%100](ups())` внутри `into={}` (так `Scene.add` пишет в книгу, а не в `defs`), кэширует **одну** книгу (`book, bookId`). Ошибка → `V.lost`.
* `Scene.shut()` (:62): забыть открытую книгу (книга замыкает локали модулей → после новой/загруженной жизни обязательно; зовут `resetState`, `loadSlot`, `V.clean`).
* `Scene.names()` (:81) — все ключи (определённые + на полках).

**Как другой модуль добавляет страницы:** верхнеуровневым `Scene.add({ key = { t=…, x=…, o=… }, … })` или локальной функцией-хелпером с именем `page`/`turn`, первый аргумент — строковый ключ (59_rival.lua:63, 60_mogul:225, 61_friend:43, 58_dream:93 `turn`; 62_temper `K.page`). Условия, чтобы блок унесли на полку: он верхнего уровня, ключи — простые идентификаторы, страница не присваивает локалям своего модуля (иначе остаётся в модуле, build.py:383-386). Код на полке может читать только глобали и переданные локали (`build.py` проверяет `globals_of`).

Ещё модули, выбирающие страницы сами: 26_days/50_chance (`Days.STREET/TRADE`, `Days.fits` по `cold/hot/when`), 31_band (`bd_*` по `group/big/year`), 56_echo, 16_family и др. — все через `Scene.push`.

### 6.5. Привычки (57_habit.lua)

Цель: повторяющаяся страница, на которую трижды ответили одинаково, дальше решается сама и попадает одной строкой в недельный отчёт.

| Элемент | Строка | Суть |
|---|---|---|
| `ROUTINE` | :14 | ключ страницы → сколько одинаковых ответов нужно (2–3): праздники, мелочи работы, `fc_2..13`, все `q_*`/`d_*` из `Scene.names()` (:18) |
| `H.did(k, i, title, label, times)` | :26 | счётчик `H.seen[k] = {i, n}`; при n ≥ times → `H.on[k] = {i, title, label}` |
| `H.scene(e, i)` | :36 | из обёртки `Scene.choose` (56_echo) — учесть ответ; при превращении в привычку дописывает к `e.r` пояснение |
| `H.button(e, y)` | :42 | кнопка «Впредь решать так же» под результатом (нужен `e.i`, т. е. модуль echo) |
| обёртка `Scene.push` | :85 | если для страницы есть привычка: страница пушится и тут же вынимается и решается `settle()` (:67) — `Scene.choose` в изолированной очереди (`H.busy`), с сохранением `V.screen/V.err/Scene.after`; дорогой вариант (>25% наличных) — не авто. `trip_offer` решается `H.trip` |
| обёртка `Jobs.workShift` | :99 | развилки на смене (`ev.key = 'shift:<idx>'`) |
| обёртка `V.Week.resolveShiftChoice` | :114 | учёт ответов на смене |
| обёртка `V.Events.spawn` | :123 | мировые события из `WORLD` (:20) |
| `H.world`, `H.friend`, `H.settleFriend` | :135-:153 | события мира и просьбы друзей (зовут 13_story, 03b_social) |
| `H.line()` | :155 | «Как обычно. …» — строки за 8 дней, очищает буфер; зовёт `drawWeekReport` |
| экран `habits` | :162 | список привычек (`V.pager` по 6), тап — отменить (`H.no[k]=1`), выключатель `H.off` |
| сохранение | :178 | `extra = {o=on, s=seen, n=no, x=off}` |

Важно: обёртки ставятся при загрузке модуля 57 и подменяют поля таблиц (`Scene.push`, `Jobs.workShift`, …). Код, который сохранил ссылку раньше (`local push = Scene.push` до 57), обходит привычки — сейчас так делает только сама 57_habit.

---

## 7. Движок гравюр

### 7.1. `01b_iso.lua` — вид сверху со скрытыми линиями

Устройство умеет только тонкие линии и прямоугольники, поэтому рисунок строится **спереди назад**: каждая готовая стена/крыша закрывает свои пиксели в битовой маске, и более дальние линии в закрытых местах не рисуются.

* Состояние: `mask` (закрытые пиксели) и `black` (уже нарисованные), по `WORDS=16` слов × 30 бит на строку (480 px), окно `X0..Y1`; проекция `P(u, v, z) = ox + (u−v)·hx, oy + (u+v)·hy − z` (:24) со смещением участка `Iso.at(u, v)`.
* `Iso.begin(x0,y0,x1,y1,hx,hy,ox,oy)` (:14) — новое окно, обнуляет маски и `Iso.out`.
* `Iso.mark(p)` (:44) — закрыть многоугольник (экранные координаты); `Iso.cover(t)` (:171) — то же в координатах участка `{u,v,z,…}`.
* `Iso.path(p)` (:107) — линия пера: рисуются только открытые пиксели, результат — штрихи в `Iso.out` (полилинии ≤112 чисел). Каждые 150 штрихов `V.pause(1)`, каждые ~2500 единиц работы `V.pause(8)`.
* Детали: `Iso.line` (:165), `Iso.hatch` (:178, параллельная штриховка, шаг + `Iso.lod`), `walls` (:218, стены с окнами и тенью), `flat` (:231), `gable` (:239), `hip` (:257), `round` (:277, цилиндр/купол/конус), `disc` (:318), `tree` (:326), `flag/cross/redcross/smoke/car` (:361-:398).
* `Iso.tidy(reach)` (:411) — склейка штрихов в длинные полилинии (переход к ближайшему концу, если путь уже чёрный или ≤2 px; сетка 13 px), выбрасывает штрихи короче 3 px, сжимает таблицы; освобождает `mask/black`. Нужна из-за лимита ~1000 команд на кадр.
* `Iso.show(out)` (:400) — вывести готовые полилинии; при `V.dry` бросает `error('ready', 0)`.
* `Iso.lod` — грубость штриховки (>0 — реже).
* `V.Iso.out` очищается в `leaveScreen`.

### 7.2. `43_art.lua` — Pen, правила, печать

* `Pen.show(key, x0,y0,x1,y1, fn, view)` (:15): если `kept[key]` нет — `Iso.begin` (view `{hx,hy,ox,oy}`, по умолчанию `{0.5,0.5,0,0}` ≈ плоский рисунок в пикселях), `fn()`, `V.pause(4)`, `Iso.tidy(14)`, кэш (последние 4 ключа, `order`). При `V.dry` — только построение. Иначе `Iso.show`.
* `Pen.forget()` (:31) — очистка; зовут `leaveScreen`, `shed`, `V.clean`.
* Детали (экранные координаты внутри `fn`): `box, shape(p, kind 1 чёрный/2 белый/3 тень справа/4 серый, smooth), ball, limb, slope, lines, oval, soft, path, mark` (:90), `solid`, `tree`, `man(x, g, h, o)` (:96: человечек с шляпами cap/bowler/top/helm/scarf, fem, back, arms, step, belt, hold), `house`, `water`, `wheat`, `hill`, `lamp`.
* `Pen.seal(stars, word)` (:158) — печать конца мини-игры (0 — порванный лист, 1–3 — щит с галочкой, лавры, лучи) и подпись `WORD`.
* **Правила игр** `V.Rules` (:191): `Rules.add(key, name, aim, how, ends)` — каждое `{ru,en}`; `Rules.page(key, y, bottom)` (:198) рисует через `V.flow` (ключ страницы `rules:<key>`), возвращает число страниц; `Rules.gate(key)` (:205) — **вызывать первым на экране игры**: если правила ещё не видели (`Rules.seen[key]`) или открыты знаком «?» (`Rules.over == key`) — рисует их с кнопкой «Понятно» и возвращает `true` (экран игры должен сделать `return`); `Rules.mark(key, x, y, fn)` (:213) — кнопка «?». `Rules.seen` сохраняется в `extra` модуля `art`.

### 7.3. `04b_face.lua` — гравированные портреты

* Внешность — строка `"a.b.c…"` из 12 чисел по `Face.PARTS` (:10): лицо(8), причёска(16), цвет волос(3), глаза(6), брови(6), нос(6), рот(6), борода(9), одежда(9), вещь(13), пропорции(7), примета(6). `Face.parse(s)` (:135) клампит, недостающие = 1.
* `Face.random(sex, s, craft)` (:144): при `s` — детерминированно через `V.roll(s, …)`, иначе через `V.rollHero`; одежда/головной убор по ремеслу (`DRESS`, `HAT`).
* `Face.of(p)` (:155): `p.look` или из хеша имени (старые сейвы); повязка/очки по чертам `eye/blind`.
* `Face.who(x,y,scale,o,mood)` (:174): лицо NPC — `Face.full(name, cid)` ищет полное имя среди семьи, жителей города, контактов; пол по `o.fem` или списку женских имён `FEM`; возраст по хешу; одно имя → всегда одно лицо.
* `Face.kid(k)` (:184): ребёнок наследует черты обоих родителей.
* `Face.draw(x,y,scale,look,age,mood)` (:347): картинка 100×113 × scale, левый верхний угол (x, y). `V.pause(3)` до и после построения. Возраст квантуется в полосы (10, 30, 40, 50, 52, 58, 60, 66). `mood`: 1 улыбка, 2 грусть. **Кэш** 8 ключей `scale:look:band:mood`, каждый штрих хранится байтовой строкой (`+40`, первый байт — ширина для белых прямоугольников). `big = scale ≥ 0.7 and not Face.coarse` — у мелких нет штриховки (меньше команд). `Face.coarse` ставят экраны с многими лицами (`drawPick`).
* `Face.forget()` (:380) — **не вызывается ни из `leaveScreen`, ни из `V.clean`**: кэш лиц живёт до вытеснения (8 записей).
* `Hero.portrait(x,y,p,scale,mood)` (:381).

---

## 8. Ловушки и инварианты

1. **`on_draw` не может уступать.** `V.pause` вне `V.task` — no-op. Всё тяжёлое (план города, дом в разрезе, путь, гравюры `Pen.show`, лица) должно быть построено в `warm()` во время задачи и закэшировано; новый тяжёлый экран добавлять в `HEAVY` (99_boot.lua:434) и при необходимости в `BIG` (:452).
2. **Сторожевой таймер прошивки:** любая долгая работа внутри задачи должна регулярно звать `V.pause(n)` (по памяти проекта: проверять `tests/v36_slices.lua`). Циклы по всем городам/дням — `V.pause` в теле цикла. Загрузчик дополнительно просит `ctx.budget:extend`.
3. **≤1024 команды рисования на кадр** (`tests/device.lua:75` падает при ≥1024; `g:clear` сбрасывает счётчик). Полилиния ≤122 чисел (61 точка, device.lua:28) — поэтому лимиты 112/120 в Iso/Face. `V.bold` = 2 команды, `V.btn` = 2–3, `V.card` = 1. Карта рисуется в два кадра (`W.askMore` → `V.mapGo` → `World.drawMore`).
4. **Кэши картинок надо отпускать** при уходе с экрана: `leaveScreen` (Iso.out, Pen, House, Plant, townart) и `shed()` для BIG-экранов. Новый модуль с кэшем — добавить `forget()` в `leaveScreen`, `shed` и `V.clean`.
5. **`App.tx` глотает исключения** (→ `V.err`) и не откатывает частичные изменения. Возврат `false` = отказ. Тесты должны искать в тексте экрана сообщения ошибок; прогонять и русский пакет (там другие строки и упакованные буквы).
6. **`V.err` живёт до следующего ввода** и заменяет заголовок; не используйте его как постоянную надпись. Тап по тосту в рамке = Назад.
7. **Хит-зоны: первая выигрывает.** Регистрируйте узкие кнопки до широких карточек-подложек; кнопки рисуйте после `V.cut`, если перекрывают карту.
8. **`V.oy`:** все `V.*` примитивы его учитывают, прямые `V.g:*` — нет. Сохраните/восстановите `V.oy`, если меняете его внутри экрана (как `V.statusLine`, `V.bottom`).
9. **`V.wrap` не рисует ниже 684 px в рамке** (776 без рамки) — длинный текст обрежется молча; для длинного текста — `V.flow`, для списков — `V.pager`.
10. **`V.bottom(fn)` без label в рамке не рисует кнопку и `fn` фактически игнорируется** (`V.backFn` никто не читает); путь назад — стек `V.nav`. Если нужен особый «назад», делайте явную кнопку с `label`.
11. **Порядок хуков = `MODULE_ORDER` в build.py**, а не номера файлов (`ui_shell`, `guide` почти в конце; `art` после `plant`).
12. **Модальные экраны** (`MODAL`) должны сами давать выход своими кнопками: Back не работает, дока нет.
13. **Состояние жизни — только через `extra/setExtra`** (или `pack/unpack`) и обязательно сбрасываться в `reset()`/`setExtra({})`: `App.resetState` вызывает их при новой жизни и перед загрузкой. Ключи `extra` — строки/числа, глубина ≤5, без функций.
14. **Страницы сцен на полках** замыкают локали модуля — после смены жизни нужно `Scene.shut()` (делается в `resetState`/`loadSlot`/`V.clean`). Страница, которая присваивает локаль своего модуля, на полку не уходит (остаётся в RAM). Ключи страниц — простые идентификаторы.
15. **Время только через `Week.spend` (днём) и `Week.passNight` (через полночь)** — иначе пропустятся зарплата, аренда, хуки `day_step/week_end/year_end`.
16. **Активный город один**: данные города (`Store.activeTownData`) валидны только для `Store.activeTownId`; при доступе к другому городу — `Store.swapActiveTown(cid)` и `st.dirty = true` после изменения.
17. **Побочные файлы помечены `V.gid`** — файл прошлой жизни в слоте 0 будет проигнорирован; новая жизнь обязана пройти через `Store.newGame()`.
18. **Данные, которые только пишутся:** `w_<wid>_hist.txt` (нет читателя) и `pressPages` (всегда 0).
19. **Символы шрифта:** только перечисленные в `SIGN/PLAIN` спецзнаки; эмулятор не покажет проблему (память проекта «device font glyphs»).
20. **Языки:** пакет содержит один язык (`App.only`); `V.otherLang` в таком пакете сохраняет игру и перезапускает загрузчик (`V.swapTo` → `_G.L17swap`). `V.L(ru, en)` всегда с обоими текстами.
21. **Уникальное имя файла пакета на каждую сборку** (память проекта) — поднимайте версию в `features.json` перед отправкой.
22. `Face.forget` не вызывается при нехватке памяти; кэш лиц ограничен 8 записями — учитывайте при экранах с большим числом разных лиц (`Face.coarse`).
