# Porting brief (shared by all porting agents)

Repo: /Users/konstantinbelousov/VSCode/Game

Two games live here:
- OLD game: `src/*.lua` (~35k lines), a life simulator for an e-ink reader (480x800, 1-bit). Complete, rich, the owner loves how it looks and plays. Docs: `docs/arch/10..50-*.md` (big; grep them, don't read whole).
- NEW game: `sim/src/*.lua` — logic rewritten from scratch (world of real buildings, every dollar accounted). It must end up looking and playing like the old one. The checklist of what is missing: `docs/arch/96-parity.md`.

You port ONE area from old to new. The owner's bar: "the game I had, with fixed logic, economy and speed. Don't make it worse." Carry the old texts over verbatim (they are the owner's content, pairs `{'рус','eng'}`), carry the screens' layout and controls, and tie the consequences to the NEW rules. Main goals besides completeness: speed and memory, without harm to the graphics.

## Read first (all short)
- `sim/src/00_base.lua` — S.L / S.T / S.F texts, S.hash, S.rnd, calendar, S.money, S.news, S.pay, hooks S.on/S.fire.
- `sim/src/60_ui.lua` — screens are functions in `U.screens` returning a list of blocks: `{'h',text}`, `{'t',text}`, `{'s',small text}`, `{'note',text}`, `{'r',label,value}`, `{'bar',label,0..100[,shown]}`, `{'gap',px}`, `{'b',label,fn,right-side text,reason-why-disabled}`, `{'g',{label,fn,chosen},...}` (two-column grid), `{'img',height,function(g,x,y,w,h) ... end}` (free drawing: g:rect, g:line, g:polyline, U.text(x,y,s,size), U.bold, U.mid, U.fill, U.paper, U.round, U.chevron, U.hit(x,y,w,h,fn)). `U.go(name,arg)`, `U.back()`, `U.home(name)`. Long lists page themselves.
- `sim/src/73_scene.lua` — the "something happened" page with choices and a queue: `Scene.def(id, {...})`, `Scene.push(id, args)`.
- `sim/src/74_fate.lua` — an example of carrying old content over verbatim with small adapters on top.
- `sim/src/72_create.lua` — an example of hand-laid-out screens (`U.plain`, `U.bare`).
- `sim/src/40_hero.lua`, `sim/src/50_acts.lua` (actions: `act(id, cat, name, {...})`, `A.can`, `A.run`), `sim/src/55_people.lua` (people the hero knows: `h.pp`), `sim/src/30_town.lua` (plots, `Town.at`, condition, price, rent), `sim/src/70_screens.lua` (existing screens; `button(...)` helper is local there).
- `sim/src/58_face.lua` — portraits: `S.Face.who(g, x, y, scale, person)`, `S.Face.hero(g, x, y, scale)`.
- `docs/arch/95-simulator.md` — how the new game is built.

## Hard rules
1. Create exactly ONE new file, the one named in your task. Do NOT edit any other file under `sim/src`, `sim/tests`, `src`, `docs` — other agents are writing other files at the same time. If you need something elsewhere, use: `S.on('night'|'week'|'year'|'begin', fn)`; `U.dealsMore` (entries `{pair, screenName, shownFn}` add a button to Affairs); `U.spotMore` (`fn(blocks, town, plotIndex)` adds blocks to a building's page); `U.personMore` (`fn(blocks, person)`); reassigning `U.screens.<name>` ONLY for screens your task names; wrapping a function of another module from inside your file (`local old = Town.price; Town.price = function(...) ... end`) when your task needs it. Anything else: list the exact edit you need in your final report.
2. The reader runs Lua 5.5 with 32-bit integers, single-precision floats, no `load`, no bytecode. Count in integers (`//`). Money is in cents and moves ONLY through `S.pay(from, to, sum, why)`; accounts are 'hero', 'bank', 'world', `{townId,'folk'|'biz'|'gov'}`. Nothing appears from nowhere: a gift from outside the towns comes from 'world'.
3. Old sums: one old dollar = 40 cents here (`S.Story.RATE`); `S.Story.sums(text)` converts every `$N` inside an old text.
4. State must survive the save (`sim/src/80_save.lua`): only tables, integers, strings, booleans; no functions, no floats, no cycles. Keep it in `S.st.<yourKey>` or in fields of `S.st.hero`. Create it lazily: a save made before your module must still load and play. `S.st` is nil before a life starts.
5. Texts must be literal `L('рус', 'eng')` calls or literal pairs `{'рус', 'eng'}` in the code: the build moves them into a data file and reads them by the line. Both languages always. Allowed glyphs: ASCII, Cyrillic, « » — · ° …. No arrows, no ‹ ›, no U+2212: the reader's font draws squares (use `U.chevron` for arrows).
6. Never show a hidden chance or price formula as a number. Chances are told in words that come from the hero's qualities, the town and the hero's name there.
7. Speed and memory: a frame may issue at most 1024 drawing commands; one call (a tap, a draw, a night) may run about 1.5 million VM instructions; the whole Lua pool is 5.3 MB and the game already rests at ~1.5 MB. No loops over every plot of every town inside a draw. No big tables built at load beyond the content itself. A week of game time (7 nights in one tap) must stay cheap: do the least each night.
8. Icons and pictures are pen engravings (lines, hatching), never filled blobs or emoji.
9. Do not commit, do not touch git.

## Checking your work
- `luac5.4 -p sim/src/<your file>` — syntax.
- `python3 sim/build.py --force` — builds `sim/pkg` (the version does not change). If the build fails in a file that is not yours, another agent is mid-edit: wait a little and retry.
- `lua5.4 sim/tests/logic.lua` (must end with `logic OK`), `lua5.4 sim/tests/lives.lua 20` (`lives OK`), `lua5.4 sim/tests/ui.lua 2000 <any seed>` (`ui OK`; it taps at random in both languages and checks instruction budgets, drawing command counts and stray Russian on English screens). A failure "the walk never saw the screen X" on one seed is only coverage: try another seed. Failures inside another agent's file are theirs; say so in the report.
- Make sure your screens are reachable by random taps (a button somewhere leads to them), so the ui test exercises them.

## Final report (to me, short)
What you ported (screens, content counts), what you simplified and why, what you left out, any edit you need in another file (exact lines), and the test results you saw.

## Added on 18 December (second wave) — read this too
Already ported (read the ones your area touches; do not redo them): `75_house.lua` (rooms, comforts, letting; `S.House.has(room)`), `76_press.lua` (diary with rubrics `S.Press.note(rubric, pair, town, ...)`, newspaper, world events `S.Press.active(kind, townId)`), `77_talk.lua` (person page, conversations, friends' requests), `78_days.lua` (93 daily scenes), `79_family.lua` (partner, children, heir: it wraps `U.screens.dead`; `S.fire('begin')` is fired again when an heir takes over), `72_create.lua`, `74_fate.lua`.
- `A.by.<act>.cost` may be a function `(t, i)`: always use `A.costOf`.
- Countries exist: every town has `t.nat` (1..`S.st.nn`), capitals have `t.cap`; `S.W.natOf(town)`, `S.W.natName(k)`, `S.W.nat(i)` for a land cell. The law of one country does not reach into another: use this for fleeing and hiding.
- Fields other modules agreed on: `h.jail` (truthy while in prison), `h.army` (truthy while serving), `h.mayor` (town id while the hero is the mayor), `p.mate` (partner), `S.st.fam.kids`.
- Your file name starts with a number above 80, so it loads after `80_save.lua`; you may wrap functions of earlier modules directly.

### Memory is now the main limit — hard rule
The game rests at 2.56 MB of the reader's ~3.6 MB usable; the five modules of the first wave took 130–210 KB each, and that cannot go on. Code that was loaded never leaves memory on the reader, and a table built at load stays for good.
- Budget for your module: **at most 70 KB** (the figure in your task wins if it names another), measured with `work.sh <tag> cost <your file name>` (see below). Report the figure. Over budget = not done: move content to `S.data`, make outcomes data, merge look-alike functions.
- Big plain content (pages of scenes, lists of lines, tables of goods) goes to the data section: write `local DECK = S.data({ ...literals only... })` and read ONE entry when needed with `DECK:get(key_or_index)`; `DECK.n` is the array length. Inside: strings, integers, booleans, text pairs `{'рус','eng'}`, nested tables. No functions, no calls, no `L(...)`, no variables, no arithmetic, no floats. The build moves each top-level entry to a line on the card; memory cost at rest is zero. An entry is read-only and should not be kept after the screen is left. Do not iterate over a whole deck in a nightly hook (each get reads the card); keep a tiny index (ids, weights, conditions as short strings) in code if you need to choose among entries.
- Express outcomes as DATA interpreted by one shared function of yours (e.g. `{ cash = -5, mood = 3, chance = { 'luck', 60 }, ok = {...}, bad = {...} }`), not as one closure per option. A closure per option is the most expensive way to write content.
- Screens: one function per screen is fine; avoid building tables at load that exist only for one screen.

### Your private workshop (replaces "Checking your work" above; rule 1 changes accordingly)
Many agents work at once, so nobody builds in the shared folders. Use `/private/tmp/claude-501/s/012989760394/scratchpad/work.sh <tag> ...` where `<tag>` is your file's number (e.g. `81`):
- `work.sh <tag> setup` once: makes your own copy of `sim/src`. Write your ONE new file in the folder it prints (not in the real `sim/src`). Read other modules from the real repo or your copy, but edit nothing except your file.
- `work.sh <tag> build`, then `work.sh <tag> logic`, `work.sh <tag> lives 20`, `work.sh <tag> ui 2000 <seed>` (must print `logic OK`, `lives OK`, `ui OK`; try at least three seeds; a failure "the walk never saw the screen X" for a screen that is not yours is not yours to fix).
- `work.sh <tag> lua <script> ...` / `lua55` run your own driver scripts with `SIM_PKG` and `SIM_SRC` set: load the game with `dofile('sim/tests/fake.lua')` and `dofile(os.getenv('SIM_PKG') .. '/index.lua')` as `sim/tests/ui.lua` does. Write a driver that walks every screen and every scene option of yours in both languages and checks that the sum of all money stays constant; run it on `lua55` too (32-bit integers!).
- `work.sh <tag> cost <file>` for the memory figure.
- `work.sh <tag> deliver <file>` at the very end copies your finished file into the real `sim/src`. Deliver only a file that builds and passes.
Never run `python3 sim/build.py` yourself and never write into the real `sim/src`, `sim/pkg` or `sim/tests`.
