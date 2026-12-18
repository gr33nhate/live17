#!/usr/bin/env python3
"""
Modular bundler for Life17 (XTOS Licorice 2.0 / Xteink X4 Pro).
Combines enabled modules from src/ with features.json into a single Life17/index.lua,
isolating module scopes in `do ... end` blocks to avoid Lua's 200-local limit,
stripping comments/indentation for minimal e-ink RAM footprint, and validating via luac.
"""
import argparse
import json
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "tools"))
from lua_shrink import shrink_locals  # noqa: E402
from cold_code import candidates
from text_bank import bank_texts, data_files
from lua_letters import CLOSE, OPEN, pack_letters, to_bytes  # noqa: E402
from lua_lang import one_language  # noqa: E402
from lua55 import const_loop_errors  # noqa: E402
SRC_DIR = ROOT / "src"
CFG_PATH = ROOT / "features.json"
OUT_PATH = ROOT / "Life17" / "index.lua"

MODULE_ORDER = [
    ("core",          "00_core.lua",          False),  # root App & V namespace
    ("storage",       "00b_storage.lua",      True),   # SD-card worlds, heroes, slots & RAM pager
    ("world",         "01_world.lua",         True),
    ("iso",           "01b_iso.lua",          True),   # bird's-eye drawing with hidden lines removed
    ("civic",         "02_civic.lua",         True),
    ("knowledge",     "03_knowledge.lua",     True),
    ("social",        "03b_social.lua",       True),
    ("hero_health",   "04_hero_health.lua",   True),
    ("face",          "04b_face.lua",         True),   # faces made of parts and their editor
    ("items_housing", "05_items_housing.lua", True),
    ("time_week",     "06_time_week.lua",     True),
    ("jobs_career",   "07_jobs_career.lua",   True),
    ("transit",       "08_transit.lua",       True),
    ("politics",      "08b_politics.lua",     True),
    ("edu_law",       "09_edu_law.lua",       True),
    ("business",      "10_business.lua",      True),
    ("underworld",    "11_underworld.lua",    True),
    ("story",         "13_story.lua",         True),   # origins, stories, goals, world events
    ("press",         "14_press.lua",         True),   # monthly newspaper, small happenings
    ("scenes",        "15_scenes.lua",        True),   # pages with a decision, holidays, seasonal work, villagers' stories
    ("odds",          "15b_odds.lua",         True),   # chances from the hero and the town, training
    ("family",        "16_family.lua",        True),   # love, children, parents, the heir
    ("home",          "17_home.lua",          True),   # house improvements, wear and the cost of wealth
    ("town",          "18_town.lua",          True),   # plan of a town, land and building, my places, nerves
    ("townart",       "18b_townart.lua",      True),   # what every building of the plan looks like
    ("works",         "18c_works.lua",        True),   # contractors, pulling down, moving and closing
    ("market",        "19_market.lua",        True),   # vehicles and homes for sale
    ("house",         "19b_house.lua",         True),   # a house in section, room by room
    ("plant",         "19c_plant.lua",        True),   # a business in section: workshops, departments, equipment
    ("art",           "43_art.lua",           True),   # the burin for small scenes, the rules of games, the seal
    ("trips",         "23_trips.lua",         True),   # business trips, courses, trade fairs, people on the road
    ("past",          "20_past.lua",          True),   # wars and epidemics by country, the backstory, the line of fate
    ("prison",        "21_prison.lua",        True),   # life behind bars
    ("mayor",         "22_mayor.lua",         True),   # campaign, town budget, dilemmas, corruption
    ("power",         "24_power.lua",         True),   # permits, bribes, honest or not in office
    ("body",          "25_body.lua",          True),   # diseases, injuries, accidents, old age
    ("days",          "26_days.lua",          True),   # stories of every trade and of the street
    ("runs",          "27_runs.lua",          True),   # drivers, engine drivers, pilots: runs over the map
    ("hands",         "28_hands.lua",         True),   # the work itself: ten puzzles by trade
    ("talk",          "29_talk.lua",          True),   # conversations: topics, tempers, questions, presents
    ("goods",         "30_goods.lua",         True),   # shops of every town, what things do
    ("band",          "31_band.lua",          True),   # music: songs, a group, concerts, tours
    ("street",        "32_street.lua",        True),   # robbers, burglary, the gang and the king of the streets
    ("gigs",          "40_gigs.lua",          True),   # odd jobs and dark deeds as small games
    ("ring",          "41_ring.lua",          True),   # boxing, wrestling and fights in a cellar
    ("play",          "44_play.lua",          True),   # operation, melody, seating, lock, safe, shop and the drawn boards
    ("desk",          "46_desk.lua",          True),   # papers with a mistake, the scales, the field from above
    ("way",           "45_way.lua",           True),   # from town to town square by square, the map behind the train window
    ("night",         "47_night.lua",         True),   # a stranger's house: the same houses as those for sale, in the dark
    ("repair",        "48_repair.lua",        True),   # a circuit, a wheel, an engine; breakdowns on the road and the garage
    ("court",         "49_court.lua",         True),   # a judge and a lawyer at work, the hero's own speech
    ("army",          "51_army.lua",          True),   # service, the battlefield, the staff map, lasting injuries
    ("chance",        "50_chance.lua",        True),   # more things that happen: streets, weather, trades, the road
    ("care",          "52_care.lua",          True),   # what to do when health, energy, food or nerves run low
    ("purse",         "53_purse.lua",         True),   # the town purse: where money goes, theft, flight abroad, gifts
    ("code",          "54_code.lua",          True),   # the criminal code: terms, trial day, appeal, pardon, life and death
    ("great",         "33_great.lua",         True),   # disasters with real ruins, great works on the map
    ("facts",         "34_facts.lua",         True),   # true curiosities, inventions by year, chance meetings
    ("stock",         "38_stock.lua",         True),   # the exchange
    ("alive",         "36_alive.lua",         True),   # towns change by themselves
    ("block",         "37_block.lua",         True),   # buildings by floors
    ("owner",         "39_owner.lua",         True),   # owners, notices, the journalist
    ("ward",          "42_wards.lua",         True),   # districts: names, wealth, lists of buildings, raids
    ("serv",          "35_serv.lua",          True),   # a cafe, a hotel, a cinema and other houses of one's own
    ("foe",           "55_foe.lua",           True),   # an enemy for life who grows along with the hero
    ("echo",          "56_echo.lua",          True),   # deeds that come back years later
    ("habit",         "57_habit.lua",         True),   # familiar pages settle themselves
    ("dream",         "58_dream.lua",         True),   # one big dream in four chapters
    ("rival",         "59_rival.lua",         True),   # rivals of every lawful business, the fight for the market
    ("mogul",         "60_mogul.lua",         True),   # big stakes: a bank, a railway, a newspaper for the whole country
    ("friend",        "61_friend.lua",        True),   # a friend for life
    ("temper", "62_temper.lua", True),
    ("clan", "63_clan.lua", True),
    ("secret", "64_secret.lua", True),
    ("fork", "65_fork.lua", True),
    ("opus", "66_opus.lua", True),
    ("obit", "67_obit.lua", True),
    ("heist", "68_heist.lua", True),
    ("riddle", "69_riddle.lua", True),
    ("era", "70_era.lua", True),
    ("kin", "71_kin.lua", True),
    ("feast", "72_feast.lua", True),
    ("axe", "73_axe.lua", True),
    ("stake", "74_stake.lua", True),
    ("goal", "75_goal.lua", True),
    ("ui_shell",      "12_ui_shell.lua",      True),
    ("guide",         "12b_guide.lua",        True),   # how to play, ready heroes, side buttons
    ("boot",          "99_boot.lua",          False),  # global XTOS callbacks
]


def lua_literal(val) -> str:
    if isinstance(val, bool):
        return "true" if val else "false"
    if isinstance(val, (int, float)):
        return repr(val)
    if isinstance(val, str):
        escaped = val.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
        return f'"{escaped}"'
    if isinstance(val, list):
        return "{" + ",".join(lua_literal(x) for x in val) + "}"
    if isinstance(val, dict):
        items = []
        for k, v in val.items():
            if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", str(k)):
                items.append(f"{k}={lua_literal(v)}")
            else:
                items.append(f"[{lua_literal(k)}]={lua_literal(v)}")
        return "{" + ",".join(items) + "}"
    raise TypeError(f"Unsupported config value: {val!r}")


TOKEN = re.compile(r"""
    (?P<comment>--\[\[.*?\]\]|--[^\n]*)
  | (?P<string>\[\[.*?\]\]|'(?:[^'\\\n]|\\.)*'|"(?:[^"\\\n]|\\.)*")
  | (?P<number>0[xX][0-9a-fA-F]+|\d+\.?\d*(?:[eE][+-]?\d+)?|\.\d+)
  | (?P<name>[A-Za-z_]\w*)
  | (?P<space>\s+)
  | (?P<op>\.\.\.|\.\.|==|~=|<=|>=|<<|>>|//|::|.)
""", re.S | re.X)


def compact_lua(code: str) -> str:
    """Drop comments and every space Lua does not need (the .xtapp code section is limited to 512 KB).
    A line still breaks after about 240 characters, so an error message points near the right place."""
    out, prev, gap, width = [], "", "", 0
    for m in TOKEN.finditer(code):
        kind, s = m.lastgroup, m.group(0)
        if kind in ("comment", "space"):
            gap = "\n" if "\n" in s or gap == "\n" else " "
            continue
        if gap == "\n" and width > 240:
            out.append("\n")
            width = 0
        elif out and gap:
            a, b = prev[-1], s[0]
            word = (a.isalnum() or a == "_") and (b.isalnum() or b == "_")
            if word or (a == "-" and b == "-") or (a == "." and (b == "." or b.isdigit())) or (a.isdigit() and b == ".") or (a == "[" and b in "[="):
                out.append("\n" if gap == "\n" else " ")
        width += len(s)
        out.append(s)
        prev, gap = s, ""
    return "".join(out)


def shrink_checked(bundle: str) -> str:
    """Short names for local variables, accepted only when the byte code stays exactly the same."""
    luac = shutil.which("luac")
    if not luac:
        print("[WARN] luac not found: local names are left long", file=sys.stderr)
        return bundle
    small = shrink_locals(bundle, TOKEN)
    codes = []
    with tempfile.TemporaryDirectory() as tmp:
        for text in (bundle, small):
            src, out = pathlib.Path(tmp) / "x.lua", pathlib.Path(tmp) / "x.out"
            src.write_text(text, encoding="utf-8")
            # run inside tmp so the chunk name is the same for both
            res = subprocess.run([luac, "-s", "-o", "x.out", "x.lua"], cwd=tmp, capture_output=True, text=True)
            if res.returncode != 0:
                print(f"[ERROR] luac: {res.stderr}", file=sys.stderr)
                sys.exit(1)
            codes.append(out.read_bytes())
    if codes[0] != codes[1]:
        print("[ERROR] renaming locals changed the byte code", file=sys.stderr)
        sys.exit(1)
    return small


def check_module_locals(mod_path: pathlib.Path, code: str) -> int:
    """Quick static estimate of top-level locals inside a module chunk."""
    count = 0
    depth = 0
    for raw in code.splitlines():
        s = raw.strip()
        if not s or s.startswith("--"):
            continue
        if depth == 0 and s.startswith("local "):
            if s.startswith("local function "):
                count += 1
            else:
                lhs = s[6:].split("=")[0]
                count += len(lhs.split(","))
        # Rough block depth tracking for top-level sanity warning
        opens = len(re.findall(r"\b(function|do|then|repeat)\b", s))
        closes = len(re.findall(r"\b(end|until)\b", s))
        depth = max(0, depth + opens - closes)
    return count


def device_problems(bundle: str) -> list:
    """The reader has no io/os/print/collectgarbage, so calling one of them stops the app."""
    bad = []
    for n, line in enumerate(bundle.splitlines(), 1):
        code = re.sub(r"'(?:[^'\\]|\\.)*'|\"(?:[^\"\\]|\\.)*\"", "''", line).split("--")[0]
        m = re.search(r"(?<![\w.:])(collectgarbage|print|dofile|loadfile|require)\s*\(|(?<![\w.:])(io|os|debug)\.\w", code)
        if m:
            bad.append(f"line {n}: {m.group(0)} in {line[:80]}")
    return bad


IN_RAM = 0x80000      # a code section up to this size is read into RAM whole; above it the firmware streams it from the card
FILE_MAX = 0x100000   # the firmware refuses to install a package with a larger code file
PART_MAX = 118 * 1024  # a part is read and compiled in one go: small ones keep the peak of memory and the pause low
PARTS = 7             # for each language; a package holds 32 code files at most
SHELVES = 2           # files with the pages of the story, read one at a time when a page is shown
COLD = 20             # files with the functions of rare screens, see tools/cold_code.py
COLD_MIN = 450        # a stub takes memory too: smaller functions stay
SHARED = {"App", "L17", "ctx"}


LETTERS = {}  # one letter table for every build of this run


def bundle_chunks(compact, disable, only=None, bank=None):
    """The bundle as chunks [module name, code] with the texts of one language or of both."""
    cfg = json.loads(CFG_PATH.read_text(encoding="utf-8"))
    on = dict(cfg.get("modules", {}))
    on.update({m: False for m in disable or []})
    on["core"] = on["boot"] = True
    chunks = ["-- Life17 (auto-generated by build.py: edit files in src/)\n"
              f"local App={{ver={lua_literal(cfg.get('version', '2.0.0'))},on={lua_literal(on)},cfg={lua_literal(cfg.get('balance', {}))},"
              f"mods={{}},order={{}},screens={{}},actions={{}}{f',only={lua_literal(only)}' if only else ''}}}"]
    names = []
    for key, filename, wrap_do in MODULE_ORDER:
        path = SRC_DIR / filename
        if not on.get(key, True) or not path.exists():
            continue
        raw = path.read_text(encoding="utf-8")
        if check_module_locals(path, raw) > 180:
            print(f"[WARN] {filename} is near the limit of 200 locals", file=sys.stderr)
        for line, name in const_loop_errors(raw, TOKEN):
            sys.exit(f"[ERROR] {filename}:{line}: the loop variable {name} is read-only in Lua 5.5")
        body = compact_lua(raw) if compact else raw
        chunks.append(f"--@{key}\n" + (f"do\n{body}\nend" if wrap_do else body))
        names.append(key)
    bundle = "\n".join(chunks) + "\n"
    if only:
        bundle = one_language(bundle, TOKEN, only)
    if bank is not None:  # the texts go to the data section: nothing is left to pack
        bundle, bank["ru"], bank["en"] = bank_texts(bundle, TOKEN)
    elif compact:
        bundle = pack_letters(bundle, TOKEN, only == "ru", LETTERS)  # the full bundle is built first and sets the table
    pieces = re.split(r"^--@(\w+)\n", bundle, flags=re.M)
    assert pieces[1::2] == names, "a module was lost on the way"
    return pieces[0], list(zip(names, pieces[2::2]))


def finished(code, compact, where):
    if compact:
        code = shrink_checked(code)
    problems = device_problems(code)
    if problems:
        sys.exit(f"[ERROR] {where}: the stock firmware would reject this:\n  " + "\n  ".join(problems))
    return to_bytes(code)


def write_lua(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    res = subprocess.run(["luac", "-p", str(path)], capture_output=True, text=True)
    if res.returncode != 0:
        sys.exit(f"[ERROR] {path.name}: {res.stderr}")


def globals_of(path):
    """Names the byte code reads or writes in _ENV."""
    out = subprocess.run(["luac", "-l", "-l", "-p", str(path)], capture_output=True).stdout.decode("utf-8", "replace")
    return set(re.findall(r'_ENV "(\w+)"', out))


def split_even(sizes, parts):
    """Cut a row of sizes into at most `parts` runs with the largest run as small as possible."""
    lo, hi = max(sizes), sum(sizes)
    while lo < hi:
        mid, runs, acc = (lo + hi) // 2, 1, 0
        for x in sizes:
            if acc + x > mid:
                runs, acc = runs + 1, 0
            acc += x
        lo, hi = (lo, mid) if runs <= parts else (mid + 1, hi)
    cuts, acc = [[]], 0
    for i, x in enumerate(sizes):
        if acc + x > lo:
            cuts.append([])
            acc = 0
        cuts[-1].append(i)
        acc += x
    return cuts


PAGE_CALLS = {"turn", "page"}  # calls in a module that make one page each, the first argument is its key
MARKS = {"must", "jail", "quiet", "group", "big", "year", "cold", "hot", "when", "thing"}  # what Scene.mark tells without opening a page
OPENERS = {"function": 1, "do": 1, "then": 1, "repeat": 1, "end": -1, "until": -1, "elseif": -1}


def page_blocks(code):
    """Top-level statements of a module that only describe pages: [from, to, keys, names of the module they use]."""
    toks = [m for m in TOKEN.finditer(code) if m.lastgroup not in ("comment", "space")]
    word = [m.group(0) if m.lastgroup != "string" else "''" for m in toks]
    names, found, depth, round_, n = set(), [], 0, 0, 0
    while n < len(toks):
        w = word[n]
        if depth == 1 and round_ == 0:
            if w == "local":
                k = n + 1
                if word[k] == "function":
                    names.add(word[k + 1])
                else:
                    while True:
                        names.add(word[k])
                        k += 1
                        if word[k] == "<":
                            k += 3
                        if word[k] != ",":
                            break
                        k += 1
            start = None
            if word[n:n + 4] == ["Scene", ".", "add", "("] and word[n + 4] == "{":
                start = n + 3
            elif w in PAGE_CALLS and word[n + 1] == "(" and toks[n + 2].lastgroup == "string" and word[n - 1] != "function":
                start = n + 1
            if start:
                level, k = 0, start
                while True:
                    level += (word[k] in OPEN) - (word[k] in CLOSE)
                    if level == 0:
                        break
                    k += 1
                if word[start + 1] == "{":
                    keys, level = [], 0
                    for q in range(start, k):
                        level += (word[q] in OPEN) - (word[q] in CLOSE)
                        if level == 3 and keys and word[q] in MARKS and word[q + 1] == "=" and word[q - 1] in ("{", ",", ";"):
                            plain = word[q + 2] == "true" or word[q + 2].isdigit()
                            keys[-1] += ":?" if not plain or word[q + 3] not in (",", ";", "}") else f":{word[q]}" + ("" if word[q + 2] == "true" else "=" + word[q + 2])
                        if level == 2 and word[q] in ("{", ",", ";") and word[q + 1:q + 2] != ["}"]:
                            if word[q + 1] == "[" or word[q + 2] != "=":
                                keys = None
                                break
                            keys.append(word[q + 1])
                else:
                    keys = [toks[start + 1].group(0)[1:-1] + ":?"]
                used, own, stack = set(), True, []
                for q in range(n, k):
                    t = word[q]
                    if t in OPEN or t == "function":
                        stack.append(t)
                    elif t in CLOSE:
                        while stack and stack[-1] not in OPEN:
                            stack.pop()
                        stack.pop()
                    if toks[q].lastgroup == "name" and t in names and word[q - 1] not in (".", ":"):
                        field = word[q + 1] == "=" and word[q - 1] in ("{", ",", ";") and stack and stack[-1] == "{"
                        if not field:
                            used.add(t)
                            # a page that writes to a local of its module has to stay there
                            if word[q + 1] == "=" or (word[q + 1] == "," and word[q - 1] not in ("(", ",", "{", "=", "return", "in", "local") and "{" not in stack[-1:] and "(" not in stack[-1:]):
                                own = False
                if keys and own:
                    found.append((toks[n].start(), toks[k].end(), keys, sorted(used)))
                n = k + 1
                continue
        if toks[n].lastgroup == "name":
            depth += OPENERS.get(w, 0)
        round_ += (w in OPEN) - (w in CLOSE)
        n += 1
    return found


def shelves(mods):
    """Takes the pages out of the modules: the modules without them and the text of every shelf."""
    blocks = []  # [module number, from, to, keys, names]
    for i, (name, code) in enumerate(mods):
        run = []
        for a, b, keys, used in page_blocks(code) if name not in ("core", "boot") else []:
            if run and run[-1][2] >= a - 1 and run[-1][2] - run[-1][1] < 9000 and not code[run[-1][2]:a].strip(" \n;"):
                last = run[-1]
                run[-1] = [i, last[1], b, last[3] + keys, sorted(set(last[4]) | set(used))]
            else:
                run.append([i, a, b, keys, used])
        blocks += run
    sizes = [len(to_bytes(mods[i][1][a:b])) for i, a, b, _, _ in blocks]
    texts, cuts = [], {}
    for s, row in enumerate(split_even(sizes, SHELVES), 1):
        out = []
        for q, n in enumerate(row, 1):
            i, a, b, keys, used = blocks[n]
            out.append(f"[{q}]=function({','.join(used)})\n{mods[i][1][a:b]}\nend")
            cuts.setdefault(i, []).append((a, b, f"Scene.later('{' '.join(keys)}',{s * 100 + q},function()return {','.join(used)} end)"))
        texts.append("return{" + ",\n".join(out) + "}")
    new = []
    for i, (name, code) in enumerate(mods):
        for a, b, text in reversed(cuts.get(i, [])):
            code = code[:a] + text + code[b:]
        new.append((name, code))
    return new, texts, sum(len(b[3]) for b in blocks)


def cold_files(mods, first):
    """Moves the functions nobody calls in an ordinary week to files of their own."""
    hot = set((ROOT / "tools" / "hot.txt").read_text(encoding="utf-8").split())
    items = []
    for i, (name, code) in enumerate(mods):
        if name in ("core", "boot", "storage", "scenes"):
            continue
        for f in candidates(code, TOKEN):
            if f["ok"] and f["to"] - f["from"] >= COLD_MIN and f"{name}:{f['name']}" not in hot:
                items.append((i, f))
    texts, cuts = [], {}
    for s, row in enumerate(split_even([f["to"] - f["from"] for _, f in items], COLD), first):
        out = []
        for q, n in enumerate(row, 1):
            i, f = items[n]
            code = mods[i][1]
            ups = ",".join(f["used"])
            out.append(f"[{q}]=function({ups})\nreturn function{code[f['args']:f['to']]}\nend")
            cuts.setdefault(i, []).append((f["args"], f["to"], f"(...)return(App.F[{s * 1000 + q}]or App.cold({s * 1000 + q},function()return {ups} end))(...)end"))
        texts.append("return{" + ",\n".join(out) + "}")
    new = []
    for i, (name, code) in enumerate(mods):
        for a, b, text in sorted(cuts.get(i, []), reverse=True):
            code = code[:a] + text + code[b:]
        new.append((name, code))
    return new, texts, len(items)


def write_parts(compact, disable, out_dir, known):
    """One code for both languages: parts c1..cN, shelves p1..pN and the texts in data/."""
    bank, lang = {}, "code"
    head, mods = bundle_chunks(compact, disable, None, bank)
    ddir = out_dir / "data"
    ddir.mkdir(exist_ok=True)
    for name, blob in data_files(bank["ru"], bank["en"]).items():
        (ddir / name).write_bytes(blob)
    print(f"texts: {len(bank['ru'])} lines, ru {len((ddir / 'ru.txt').read_bytes()) / 1024:.0f} KB, en {len((ddir / 'en.txt').read_bytes()) / 1024:.0f} KB")
    mods, pages, count = shelves(mods)
    mods, cold, moved = cold_files(mods, len(pages) + 1)
    pages += cold
    for n, text in enumerate(pages, 1):
        path = out_dir / f"p{n}.lua"
        write_lua(path, finished(text, compact, path.name))
        stray = globals_of(path) - known - SHARED
        if stray:
            sys.exit(f"[ERROR] {path.name} uses locals of its module: {', '.join(sorted(stray))}")
    print(f"{lang}: {count} pages and {moved} functions on {len(pages)} shelves, the largest {max((out_dir / f'p{n}.lua').stat().st_size for n in range(1, len(pages) + 1)) / 1024:.0f} KB")
    runs = split_even([len(to_bytes(c)) for _, c in mods], PARTS)
    total = 0
    for n, run in enumerate(runs, 1):
        # the reader remembers what a file returned for good: a table can be emptied by the loader, a function could not
        code = "return{function()\n" + (head + "L17=App\n" if n == 1 else "local App=L17\n") + "".join(mods[i][1] for i in run) + "\nend}"
        data = finished(code, compact, f"c{n}")
        path = out_dir / f"c{n}.lua"
        write_lua(path, data)
        stray = globals_of(path) - known - SHARED
        if stray:
            sys.exit(f"[ERROR] {path.name} uses locals of another part: {', '.join(sorted(stray))}")
        if len(data) > PART_MAX:
            print(f"[WARN] {path.name}: {len(data) / 1024:.0f} KB in one part", file=sys.stderr)
        total += len(data)
    print(f"{lang}: {total / 1024:.0f} KB in {len(runs)} parts, the largest {max((out_dir / f'c{n}.lua').stat().st_size for n in range(1, len(runs) + 1)) / 1024:.0f} KB")
    return len(runs)


def pack(app_dir: pathlib.Path, out: pathlib.Path) -> None:
    venv_py, xtpack_py = ROOT / ".venv" / "bin" / "python", ROOT / "tools" / "xtpack.py"
    files = sorted(app_dir.glob("*.lua"))
    big = [f.name for f in files if f.stat().st_size > FILE_MAX]
    if big or len(files) > 32:
        sys.exit(f"[ERROR] the reader would refuse this package: {big or len(files)}")
    if not (venv_py.exists() and xtpack_py.exists()):
        return
    res = subprocess.run([str(venv_py), str(xtpack_py), str(app_dir), "-o", str(out), "--big"], capture_output=True, text=True)
    if res.returncode != 0:
        sys.exit(f"[ERROR] xtpack failed: {res.stderr}")
    print(f"Packed {out.name}: {out.stat().st_size / 1024:.0f} KB, {len(files)} code files")


def build_all(compact: bool, disable) -> None:
    """Life17/: what goes to the reader, a loader and the parts of both languages. build/: whole bundles for the tests."""
    cfg = json.loads(CFG_PATH.read_text(encoding="utf-8"))
    version = str(cfg.get("version", "2.0.0"))
    app_dir = OUT_PATH.parent
    manifest_path = app_dir / "manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    if manifest.get("version") != version:
        manifest["version"] = version
        manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")

    head, mods = bundle_chunks(compact, disable)
    full = ROOT / "build" / "index-full.lua"
    write_lua(full, finished(head + "".join(c for _, c in mods), compact, "bundle"))
    known = globals_of(full)  # whatever else a part reads from _ENV must be a local of another part
    for old in app_dir.glob("*.lua"):
        old.unlink()
    count = write_parts(compact, disable, app_dir, known)
    loader = (SRC_DIR / "loader.lua").read_text(encoding="utf-8")
    loader = re.sub(r"local COUNT = \d+", "local COUNT = %d" % count, loader)
    write_lua(OUT_PATH, finished(compact_lua(loader) + "\n", False, "loader"))
    pack(app_dir, ROOT / f"Life17-{version}.xtapp")


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description="Build Life17/index.lua from modular src/")
    ap.add_argument("--readable", action="store_true", help="Keep comments and indentation")
    ap.add_argument("--disable", action="append", default=[], help="Temporarily disable a module")
    args = ap.parse_args()
    build_all(compact=not args.readable, disable=args.disable)
