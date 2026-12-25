# Life17 4.x (the old game)

**English** · [Русский](README.ru.md)

A life simulator for the Xteink X4 Pro e-ink reader (XTOS Licorice, 480×800 screen). It also runs right in the browser. English and Russian.

**[Play in the browser](https://gr33nhate.github.io/live17/old/)** · **[Download for the reader](../../archive/Life17-4.3.3.xtapp)**

| Map | Town plan | Hero |
|:---:|:---:|:---:|
| ![Map](../img/en/map.png) | ![Town plan](../img/en/plan.png) | ![Hero](../img/en/hero.png) |
| **Work** | **Your factory** | **Law of the land** |
| ![Work](../img/en/jobs.png) | ![Your factory](../img/en/business.png) | ![Law of the land](../img/en/code.png) |
| **A run in fog** | **Cellar fight** | **In court** |
| ![A run in fog](../img/en/run.png) | ![Cellar fight](../img/en/fight.png) | ![In court](../img/en/court.png) |
| **A house at night** | **Shoplifting** | **The staff map** |
| ![A house at night](../img/en/house.png) | ![Shoplifting](../img/en/shelf.png) | ![The staff map](../img/en/war.png) |

## What is in the game

You live one life in an invented world, starting in any year from 1910 to 2005. A turn is a day or a week. There is no goal you must reach.

- **The world.** The map, countries and towns are made anew for every game. Towns grow rich, grow poor, burn and are rebuilt.
- **Work.** Dozens of jobs. Truck drivers, train drivers and pilots travel the real map against the clock, doctors and electricians solve problems by hand, judges and lawyers catch witnesses on a lie with the evidence. Villages pay less and feed you cheaply, capitals pay more and take more. No post is for life: plants close, machines arrive, the owner's son takes your chair, and those who stopped learning fall behind.
- **Your own business.** From a $350 stall to a $2.2 million plant. The bank lends money for a big one, and a plant can go public.
- **The town.** You can try to buy any plot: talk the owner round, overpay or threaten. A house is built room by room, a building floor by floor.
- **Family.** A wedding and children with figures and a character of their own. A nanny, a private school, a boarding school, a tutor, a cheap or a dear university. Grown children have jobs, savings, families and requests. When a life ends, any child, the spouse or a distant relation goes on. A family tree on the hero's page shows the house before you, the children and the grandchildren. A grown child who knows the law defends a parent in court for free.
- **Power.** Elections, the budget, decrees, bribes and audits. Or gifts to the town in your own name.
- **The dark side.** Thefts, a gang, illegal workshops, a flight abroad with the treasury.
- **The law.** Every country has its own code. The term depends on the crime and the sum, up to life in prison and the death penalty. Hire a lawyer, defend yourself, appeal or ask for a pardon.
- **The army.** Service from private to general. If war comes, a private runs across the field and a general moves battalions on the map. Or life may stay peaceful.
- **Growth.** Six traits, 18 skills, training, boxing, wrestling and cellar fights.
- **A big dream.** One of six for the whole life: a theatre of your own, a lost brother, your name on the map. Four chapters and three different endings.
- **A rival across the street.** Every honest business has one: price wars, rumours, a secret deal over tea. Buy the rival out, or lose the street.
- **Buildings of your own.** Offices, a hotel and shops by floors, each with its own guests, prices and occupancy. They cost a worker's whole life and stand empty without a manager.
- **Big stakes.** A bank of your own with a queue round the corner, a railway that stays on the map, and a newspaper that mayors fear.
- **A friend for life.** Brings a pie to prison, borrows money, grows old along with you.
- **The world remembers.** Those who lived before you leave streets, debts, ghosts and songs behind, and a family becomes a house with its honour, a last wish and one thing from the drawer.
- **Character.** Sixteen traits grow out of what was really lived: poverty, roads, prison, kindness.
- **A secret, a fork and a letter.** Something about you that you do not know, choices that come back years later, and a letter to yourself to be opened in twenty years.
- **A life's work.** A novel, a clock, a cure, a bridge, an opera or an apple tree, made with your own hands in five steps.
- **The heist of the century.** A crew, scouting, a plan and one night in three acts.
- **Town mysteries.** Five people, five traces, one mistaken witness.
- **Nine eras.** Each changes what is dear, what pays and who gets caught.
- **The last page and challenges.** An obituary with a score, and ten challenges whose stars stay for ever.
- **An enemy for life.** Somebody whose way you crossed grows along with you: a detective, a merchant, an official or a gang leader. Fight, make peace or become relatives.
- **The past comes back.** The boy you saved treats you twenty years later, the partner you cheated judges you, an old theft surfaces before the elections.
- **Shares in other people's ventures.** Friends bring their ideas: an ostrich farm, a cafe with a piano, a radio works. Read the papers, invest, help with your own hands; twice a year the accounts bring profit, ruin or gold. Take a ruined friend to court, and you may get an enemy for life. A way to get rich, if not in the first generation.
- **The table and the pleasures.** From bread and tea to a cook of your own, priced by the town. For those with money: an expensive restaurant, an opera box, the races, a spa, a ball at home, a fountain with your name, a cruise.
- **Three life goals.** Capital, a house, a diploma, a craft, the road, a long life and more. They cannot be changed, and each one reached makes the heir born stronger. The start is smaller now: 24 points and 7 at most, so growing matters.
- **Habits.** Familiar small things settle themselves, in one line of the weekly report.
- **Death.** Old age, illness, accidents and silly chance.

Notes on every version are in Russian: [Life17-2.5-gameplay.md](../../Life17-2.5-gameplay.md).

## Play in the browser

Open [the game page](https://gr33nhate.github.io/live17/old/). There is nothing to install, and it works on a phone too. If it opens in Russian, press English on the first screen.

- Tap the screen itself, and drag the map to move it.
- On a keyboard, the up and down arrows stand for the side buttons and Esc for Back.
- Saves are kept in your browser. If you clear the site data, they are gone.

## Install on the reader

You need the usual XTOS Licorice firmware, with no changes to it.

1. Download [Life17-4.3.3.xtapp](../../archive/Life17-4.3.3.xtapp).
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

The browser version updates itself after every push to `main` ([pages.yml](../../.github/workflows/pages.yml)). Lua runs in the browser on [wasmoon](https://github.com/ceifa/wasmoon), loaded from jsDelivr.

The version number is set in `features.json` and in the links of both READMEs. Raise it before every file for the reader: syncing refuses a repeated name.
