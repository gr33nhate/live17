# Life17

**English** · [Русский](README.ru.md)

A life simulator for the Xteink X4 Pro e-ink reader (XTOS Licorice, 480×800 screen). It also runs right in the browser. English and Russian.

**[Play in the browser](https://gr33nhate.github.io/live17/)** · **[Download for the reader](Life17-3.5.0.xtapp)**

| Map | Town plan | Hero |
|:---:|:---:|:---:|
| ![Map](docs/img/en/map.png) | ![Town plan](docs/img/en/plan.png) | ![Hero](docs/img/en/hero.png) |
| **Work** | **Your factory** | **Law of the land** |
| ![Work](docs/img/en/jobs.png) | ![Your factory](docs/img/en/business.png) | ![Law of the land](docs/img/en/code.png) |
| **A run in fog** | **Cellar fight** | **In court** |
| ![A run in fog](docs/img/en/run.png) | ![Cellar fight](docs/img/en/fight.png) | ![In court](docs/img/en/court.png) |
| **A house at night** | **Shoplifting** | **The staff map** |
| ![A house at night](docs/img/en/house.png) | ![Shoplifting](docs/img/en/shelf.png) | ![The staff map](docs/img/en/war.png) |

## What is in the game

You live one life in an invented world, starting in any year from 1910 to 2005. A turn is a day or a week. There is no goal you must reach.

- **The world.** The map, countries and towns are made anew for every game. Towns grow rich, grow poor, burn and are rebuilt.
- **Work.** Dozens of jobs. Truck drivers, train drivers and pilots travel the real map against the clock, doctors and electricians solve problems by hand, judges and lawyers run cases.
- **Your own business.** From a $350 stall to a $2.2 million plant. The bank lends money for a big one, and a plant can go public.
- **The town.** You can try to buy any plot: talk the owner round, overpay or threaten. A house is built room by room, a building floor by floor.
- **Family.** A wedding, children and an heir you can play on as.
- **Power.** Elections, the budget, decrees, bribes and audits. Or gifts to the town in your own name.
- **The dark side.** Thefts, a gang, illegal workshops, a flight abroad with the treasury.
- **The law.** Every country has its own code. The term depends on the crime and the sum, up to life in prison and the death penalty. Hire a lawyer, defend yourself, appeal or ask for a pardon.
- **The army.** Service from private to general. If war comes, a private runs across the field and a general moves battalions on the map. Or life may stay peaceful.
- **Growth.** Six traits, 18 skills, training, boxing, wrestling and cellar fights.
- **An enemy for life.** Somebody whose way you crossed grows along with you: a detective, a merchant, an official or a gang leader. Fight, make peace or become relatives.
- **The past comes back.** The boy you saved treats you twenty years later, the partner you cheated judges you, an old theft surfaces before the elections.
- **Habits.** Familiar small things settle themselves, in one line of the weekly report.
- **Death.** Old age, illness, accidents and silly chance.

Notes on every version are in Russian: [Life17-2.5-gameplay.md](Life17-2.5-gameplay.md).

## Play in the browser

Open [the game page](https://gr33nhate.github.io/live17/). There is nothing to install, and it works on a phone too. If it opens in Russian, press English on the first screen.

- Tap the screen itself, and drag the map to move it.
- On a keyboard, the up and down arrows stand for the side buttons and Esc for Back.
- Saves are kept in your browser. If you clear the site data, they are gone.

## Install on the reader

You need the usual XTOS Licorice firmware, with no changes to it.

1. Download [Life17-3.5.0.xtapp](Life17-3.5.0.xtapp).
2. Copy the file to the root of the microSD card.
3. Open it on the reader in All Files with the "All" filter. The game then appears among the apps.

The game takes a while to start, because the reader loads it in parts. If syncing refuses the file, check whether the reader already has a file with the same name.

## For developers

You need Python 3 and Lua 5.4 (with `luac`). The `.xtapp` file and the local emulator also need Pillow and cryptography.

```bash
python3 -m venv .venv
```

```bash
.venv/bin/pip install pillow cryptography
```

Build the game from `src/`. You get the parts in `Life17/` and the file `Life17-<version>.xtapp`:

```bash
python3 build.py
```

Run the browser version locally at http://127.0.0.1:8171:

```bash
python3 tools/build_web.py --serve
```

Run the developer emulator at http://127.0.0.1:8170. It shows memory and the number of draw commands, and it has cheats:

```bash
.venv/bin/python tools/web_sim.py
```

Test the game in conditions close to the reader:

```bash
LANG17=en lua5.4 tests/device.lua
```

Take the screenshots for both READMEs again:

```bash
.venv/bin/python tools/readme_shots.py
```

Run the general check:

```bash
LUA_PATH="./Life17/?.lua;;" lua5.4 tests/verify_all.lua
```

| Folder | What is inside |
|---|---|
| `src/` | The game code by module |
| `Life17/` | The built game, do not edit by hand |
| `web/` | The page of the browser version |
| `tools/` | Build, packing into `.xtapp`, emulator |
| `tests/` | Checks and runs of whole lives |
| `docs/img/` | README screenshots: `ru` and `en` |
| `features.json` | Version, enabled modules, balance |

The browser version updates itself after every push to `main` ([pages.yml](.github/workflows/pages.yml)). Lua runs in the browser on [wasmoon](https://github.com/ceifa/wasmoon), loaded from jsDelivr.

The version number is set in `features.json` and in the links of both READMEs. Raise it before every file for the reader: syncing refuses a repeated name.
