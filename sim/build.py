#!/usr/bin/env python3
"""Build the simulator: sim/src/*.lua -> sim/pkg/index.lua + sim/pkg/data/*.txt -> LifeSim-<version>.xtapp

The same Lua modules run in both languages. Text and data banks are read in bounded blocks.
    python3 sim/build.py            build and pack
    python3 sim/build.py --reorder  let the records of a list change places (see tools/order_guard.py)
    python3 sim/build.py --plain    leave the texts in the code (for looking at the code that runs)
"""
import collections, json, os, pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "tools"))
from build import TOKEN, compact_lua  # noqa: E402
from lua_shrink import shrink_locals  # noqa: E402
from text_bank import bank_texts, data_files, code_of  # noqa: E402
import order_guard  # noqa: E402
from loop_vars import assigned  # noqa: E402
from overlay import name_keys, overlay, profile  # noqa: E402

SRC, PKG = ROOT / "sim" / "src", ROOT / "sim" / "pkg"
# SIM_PKG=<dir> builds into another folder and makes no package; SIM_SKIP=<file name> leaves one module out:
# together they tell how much memory a module costs (see docs/arch/95-simulator.md)
if os.environ.get("SIM_PKG"):
    PKG = pathlib.Path(os.environ["SIM_PKG"])
if os.environ.get("SIM_SRC"):
    SRC = pathlib.Path(os.environ["SIM_SRC"])


# Shown with the app on the reader: English first, as the game starts, then Russian
DESCRIPTION = (
    "Seventeen fates and one ordinary life in an invented world of the last century. Mine or office, wedding or courtroom, a house of your own or a rented room. People remember kindness and grudges, rumours reach the neighbours, the paper writes about the town. And when the life ends, an heir can go on. "
    "十七种命运，一种平常人生，发生在上个世纪一个虚构的国度。矿井还是办公室，婚礼还是法庭，自己的房子还是租来的房间。人们记得恩情，也记得仇怨；闲话会传到邻居耳朵里，报纸写着城里的事。一生结束，还有继承人接着活下去。 "
    "Семнадцать судеб и одна обычная жизнь в выдуманном мире прошлого века. Шахта или контора, свадьба или суд, свой дом или комната внаём. Люди помнят добро и обиды, слухи доходят до соседей, газета пишет о городе. А когда жизнь кончится, её может продолжить наследник. "
    "Diecisiete destinos y una vida corriente en un mundo inventado del siglo pasado. Mina u oficina, boda o juzgado, casa propia o cuarto alquilado. La gente recuerda el bien y los agravios, los rumores llegan a los vecinos y el periódico escribe sobre la ciudad. Y cuando la vida termina, puede seguirla quien herede. "
    "Siedemnaście losów i jedno zwykłe życie w zmyślonym świecie ubiegłego wieku. Kopalnia czy biuro, ślub czy sąd, własny dom czy wynajęty pokój. Ludzie pamiętają dobro i urazy, plotki docierają do sąsiadów, gazeta pisze o mieście. A kiedy życie się skończy, dalej może je prowadzić dziedzic. "
    "Mười bảy số phận và một đời thường trong thế giới hư cấu của thế kỷ trước. Hầm mỏ hay bàn giấy, đám cưới hay phiên tòa, nhà của mình hay phòng thuê. Người ta nhớ cả ơn lẫn oán, lời đồn sang đến nhà hàng xóm, báo viết về thành phố. Đời này hết, còn người thừa kế sống tiếp. EN / ES / PL / VI / 中文 / RU")


class NotData(Exception):
    pass


def lua_string(code, i):
    """A Lua string literal at code[i] -> (text, index after it)."""
    q, out, i = code[i], [], i + 1
    while code[i] != q:
        c = code[i]
        if c == "\\":
            i += 1
            c = code[i]
            if c in "0123456789":
                j = i
                while j < i + 3 and code[j] in "0123456789":
                    j += 1
                out.append(chr(int(code[i:j]))); i = j
                continue
            if c == "x":
                out.append(chr(int(code[i + 1:i + 3], 16))); i += 3
                continue
            c = {"n": "\n", "t": "\t", "r": "\r", "a": "\a", "\n": "\n"}.get(c, c)
        out.append(c); i += 1
    return "".join(out), i + 1


def lua_value(code, i):
    """A plain Lua value at code[i] -> (its line form, index after it). Tables come out as '{...}'."""
    while code[i] in " \t\r\n":
        i += 1
    c = code[i]
    if c in "'\"":
        text, i = lua_string(code, i)
        if "\1" in text or "\2" in text:
            raise NotData("a string with the bytes 1 or 2")
        return '"' + text.replace("\n", "\1").replace('"', "\2") + '"', i
    if c == "{":
        out, i = ["{"], i + 1
        while True:
            while code[i] in " \t\r\n,;":
                i += 1
            if code[i] == "}":
                # Both halves of a localised pair hold the same four-byte lookup mark.
                if len(out) == 3 and out[1] == out[2] and re.fullmatch(r'"\x0b[\w+-]{3}"', out[1]):
                    return "@" + out[1][1:-1], i + 1
                return "".join(out) + "}", i + 1
            m = re.match(r"([A-Za-z_]\w*)\s*=(?!=)", code[i:])
            if m:
                value, i = lua_value(code, i + m.end())
                out.append('="' + m.group(1) + '"' + value)
            elif code[i] == "[":
                key, j = lua_value(code, i + 1)
                j = code.index("=", code.index("]", j)) + 1
                value, i = lua_value(code, j)
                out.append("=" + key + value)
            else:
                value, i = lua_value(code, i)
                out.append(value)
    m = re.match(r"-?\s*\d+\b(?![.xXeE])", code[i:])
    if m:
        return m.group(0).replace(" ", "") + ";", i + m.end()
    for word, sign in (("true", "T"), ("false", "F")):
        if re.match(word + r"\b", code[i:]):
            return sign, i + len(word)
    raise NotData(code[i:i + 60])


def shelve_data(code, base):
    """S.data({ ... }) -> S.data(first line, array length, entries, keys); the entries become lines of the data files."""
    lines, out, pos = [], [], 0
    for m in re.finditer(r"\bS\.data\(\s*(?=\{)", code):
        i, entries, keyed = m.end() + 1, [], []
        try:
            while True:
                while code[i] in " \t\r\n,;":
                    i += 1
                if code[i] == "}":
                    i += 1
                    break
                k = re.match(r"([A-Za-z_]\w*)\s*=(?!=)", code[i:])
                if k:
                    value, i = lua_value(code, i + k.end())
                    keyed.append((k.group(1), value))
                elif code[i] == "[":
                    name, j = lua_string(code, i + 1) if code[i + 1] in "'\"" else (None, 0)
                    if name is None or not re.fullmatch(r"[A-Za-z_]\w*", name):
                        raise NotData("a key that is not a plain name")
                    value, i = lua_value(code, code.index("=", code.index("]", j)) + 1)
                    keyed.append((name, value))
                else:
                    value, i = lua_value(code, i)
                    entries.append(value)
        except NotData as e:
            line = code.count("\n", 0, i) + 1
            sys.exit(f"S.data near line {line} of the glued code holds something that is not plain data: {e}")
        while code[i] in " \t\r\n":
            i += 1
        if code[i] != ")":
            sys.exit("S.data takes one table")
        offset, n = len(lines), len(entries)
        # Keep numbered positions stable. Only named, immutable strings can share a line.
        lines.extend(entries)
        indexes, strings = {}, {}
        for key, value in keyed:
            if key in indexes:
                sys.exit(f"duplicate S.data key: {key}")
            if value in strings:
                indexes[key] = strings[value]
                continue
            lines.append(value)
            indexes[key] = len(lines) - offset
            if value.startswith('"'):
                strings[value] = indexes[key]
        total = len(lines) - offset
        # Store the name and a fixed-width index together, without a Lua hash table per deck.
        keys = json.dumps("".join(f"|{k}:{code_of(i, 2)}" for k, i in indexes.items())) if indexes else "nil"
        out.append(code[pos:m.start()] + f"S.data({base + offset},{n},{total},{keys})")
        pos = i + 1
    out.append(code[pos:])
    return "".join(out), lines


# The most bytes in a file of texts. The larger, the fewer files; but a reader without a working open_text takes a whole
# file into memory. 128 KB leave room for twelve languages (docs/arch/101-more-languages.md)
BLOCK = 128 * 1024
LANGS = ("zh", "es", "pl", "vi")  # beside Russian and English: sim/<code>.txt, line n = text n


def split_banks(files):
    """Keep an indexed record inside one bounded file even on readers with no working open_text."""
    out = {}
    for name, blob in files.items():
        if name.endswith("idx.txt"):
            continue
        # Record numbers stay global. A file holds as many records as fit, in eights (the block of the compact index), and
        # the index ends with the first record of every file (bankOpen in 00_base).
        lines = blob.split(b"\n")
        assert lines.pop() == b""
        eights = [b"".join(line + b"\n" for line in lines[i:i + 8]) for i in range(0, len(lines), 8)]
        starts, blocks = [], []
        for i, eight in enumerate(eights):
            if not blocks or len(blocks[-1]) + len(eight) > BLOCK:
                starts.append(i)
                blocks.append(bytearray())
            blocks[-1] += eight
        for i, block in enumerate(blocks):
            out[f"{name[:-4]}{i}.txt"] = bytes(block)
        index = name[:-4] + "idx.txt"
        out[index] = files[index].rstrip(b"\n") + b"|" + "".join(code_of(i, 3) for i in starts).encode("ascii") + b"\n"
    if len(out) + 1 > 120:  # the reader takes 128; banks.tsv is generated by xtpack
        sys.exit(f"{len(out) + 1} files in the data section: raise BLOCK")
    print(f"data files: {len(out) + 1}, the largest {max(map(len, out.values()))} bytes")
    return out


TEXTS, ORDER = ROOT / "sim" / "texts.txt", ROOT / "sim" / "order.txt"


def committed(path):
    """What git keeps of a file; the file itself outside of git; None if there is none."""
    res = subprocess.run(["git", "show", f"HEAD:{path.relative_to(ROOT)}"], cwd=ROOT, capture_output=True)
    if res.returncode == 0:
        return res.stdout.decode("utf-8")
    inside = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True).returncode == 0
    return None if inside or not path.exists() else path.read_text(encoding="utf-8")


def check_order():
    now = {}
    for path in sorted(SRC.glob("*.lua")):
        for name, records in order_guard.lists_of(path.read_text(encoding="utf-8"), TOKEN):
            now.setdefault((path.name, name), []).append(records)
    bad = order_guard.moved(order_guard.read(committed(ORDER) or ""), now)
    if bad and "--reorder" not in sys.argv and not os.environ.get("SIM_SKIP"):
        sys.exit("Saves point into lists by number, and these have changed places:\n  " + "\n  ".join(bad)
                 + "\nPut new records at the end. If no save uses the list, or a step of S.STEPS mends it: --reorder")
    return order_guard.write(now)


def known_texts():
    """The numbers of the texts never change once they are committed: saves hold them. sim/texts.txt is the list, line n is
    text n, new texts go to the end. The committed list counts, so words tried between two commits leave no trace."""
    out = [tuple(line.split("\t")) for line in (committed(TEXTS) or "").split("\n")[:-1]]
    if any(len(p) != 2 for p in out):
        sys.exit("sim/texts.txt: a line is not a pair of texts")
    return [(a.replace("\\n", "\x01"), b.replace("\\n", "\x01")) for a, b in out]


def write_texts(ru, en):
    lines = []
    for a, b in zip(ru[1:], en[1:]):
        if "\t" in a + b or "\\n" in a + b:
            sys.exit(f"a text with a tab or a written \\n cannot be listed: {a}")
        lines.append(f"{a}\t{b}\n".replace("\x01", "\\n"))
    TEXTS.write_text("".join(lines), encoding="utf-8")


def translated(lang, ru, en):
    """The lines of a language: sim/<lang>.txt, line n = text n (docs/<lang>-guide.md, tools/<lang>_check.py). A text without
    a translation is shown in English and counted. Line 0 of Chinese holds the commonest signs: the game draws them ahead."""
    path = ROOT / "sim" / f"{lang}.txt"
    got = path.read_text(encoding="utf-8").split("\n")[:-1] if path.exists() else []
    if len(got) > len(ru) - 1:
        sys.exit(f"sim/{lang}.txt has more lines than there are texts")
    if any("\t" in s or "\r" in s for s in got):
        sys.exit(f"sim/{lang}.txt: a tab in a line")
    out, missing = [""], []
    for n in range(1, len(ru)):
        s = got[n - 1] if n <= len(got) else ""
        if not s and en[n].strip():
            missing.append(n)
        out.append(s.replace("\\n", "\x01") or en[n])
    signs = collections.Counter(c for s in got for c in s if "\u4e00" <= c <= "\u9fff")
    out[0] = "".join(c for c, _ in signs.most_common(300)) or ru[0]
    if missing:
        print(f"{lang}: {len(missing)} texts without a translation")
        for n in missing[:20]:
            print(f"  {n}\t{ru[n]}\t{en[n]}")
    return out


def compact_checked(code):
    # A name that is local in one module can also be a global in another.
    small = shrink_locals(code, TOKEN, preserve=("ctx", "Sim", "self", "_ENV"))
    def compile_lua(source):
        result = subprocess.run(["luac5.4", "-s", "-o", "-", "-"], input=source.encode(), capture_output=True)
        if result.returncode or not result.stdout:
            sys.exit("could not check packed Lua: " + result.stderr.decode())
        return result.stdout
    if compile_lua(code) != compile_lua(small):
        sys.exit("local name compression changed the Lua bytecode")
    return small


PART_MAX = 120_000
BOUNDARY = "--@sim-module\n"
# index.lua on the reader: the code lies in c1..cN.lua, read, run and let go one by one with a collection between
# them, so the parser's leftovers of the whole code never pile up at once (0.34.0: 4082 -> 3739 KB at the start on a
# Mac). Hosts with collectgarbage (computer tests, emulator, browser) read the parts at once, next to this file.
# The reader has neither collectgarbage nor package: its parts come by require when on_load brings ctx.gc, and the
# callbacks it gets stay these forwarders, in case the firmware keeps the functions it saw first.
LOADER = """local N=%d
local NAMES={'on_load','on_draw','on_input','on_tick','on_resume','on_leave'}
local dir
if rawget(_G,'package')and dofile then
local d=debug and debug.getinfo and debug.getinfo(1,'S')local s=d and d.source
dir=type(s)=='string'and s:sub(1,1)=='@'and(s:sub(2):match('^(.*/)')or'')or''
end
local function read(i)
if i==0 then i=N+1 end
if dir then return pcall(dofile,dir..'c'..i..'.lua')end
return pcall(require,'c'..i)
end
local function run(c)
for i=1,N do
local t=dir and dofile(dir..'c'..i..'.lua')or require('c'..i)
local f=t[1]t[1]=nil
f(read)f,t=nil,nil
if c and c.gc then pcall(c.gc.collect,c.gc)elseif rawget(_G,'collectgarbage')then collectgarbage()end
end
end
if rawget(_G,'collectgarbage')then run()return end
local game,pass={},{}
for _,n in ipairs(NAMES)do pass[n]=function(...)local g=game[n]if g then return g(...)end end end
function pass.on_load(c,...)
if not game.on_load then
run(c)
for _,n in ipairs(NAMES)do game[n]=rawget(_G,n)_G[n]=pass[n]end
end
return game.on_load(c,...)
end
for _,n in ipairs(NAMES)do _G[n]=pass[n]end
"""


def split_parts(modules, low=24_000):
    # Only split at source file boundaries. An end followed by do can also occur inside a module.
    parts, current, size = [], [], 0
    # Leave less parser scratch space in use as the resident game grows towards the end.
    lengths = [len(module.encode("utf-8")) for module in modules]
    remaining = sum(lengths)
    for module, length in zip(modules, lengths):
        limit = max(low, min(PART_MAX, remaining // 2))
        if current and size + length > limit:
            parts.append("".join(current))
            current, size = [], 0
        current.append(module)
        size += length
        remaining -= length
    parts.append("".join(current))
    out = []
    for i, body in enumerate(parts, 1):
        text = "return{function(...)\n" + body + "\nend}\n"
        res = subprocess.run(["luac5.4", "-p", "-"], input=text, capture_output=True, text=True)
        if res.returncode:
            sys.exit(f"code part {i} does not compile on its own: " + res.stderr)
        out.append(text)
    if len(out) > 30:
        sys.exit("too many code parts for the reader (32 files at most)")
    return out


FILES = 32  # code files in a package, index.lua among them


def hot_names():
    """sim/hot.txt (made by sim/tests/hot.lua): which functions stay in memory and which lie together on the card."""
    if os.environ.get("SIM_HOT") == "none":
        return {}
    path = pathlib.Path(os.environ.get("SIM_HOT") or ROOT / "sim" / "hot.txt")
    return dict(reversed(line.split("\t")) for line in path.read_text(encoding="utf-8").splitlines())


def main():
    version = re.search(r"ver = '([\d.]+)'", (SRC / "00_base.lua").read_text(encoding="utf-8")).group(1)
    order = check_order()
    parts = []
    for path in sorted(SRC.glob("*.lua")):
        if path.name == os.environ.get("SIM_SKIP"):
            continue
        parts.append(f"do -- {path.name}\n{path.read_text(encoding='utf-8')}\nend\n")
    # SIM_RAW=1 keeps the code as written: the lines of the built file are the lines of sim/src (for coverage)
    if not os.environ.get("SIM_RAW"):
        parts = [compact_lua(part) + "\n" for part in parts]
    keys = name_keys(parts, TOKEN) if not os.environ.get("SIM_RAW") else None
    code = BOUNDARY.join(part.removesuffix("\n") for part in parts) + "\n"
    (PKG / "data").mkdir(parents=True, exist_ok=True)
    banks = {}
    if "--plain" not in sys.argv:
        known = known_texts()
        code, ru, en = bank_texts(code, TOKEN, known)
        code, decks = shelve_data(code, 1)
        if len(set(decks)) != len(decks):
            sys.exit("duplicate record in shared game data")
        seen = {}
        for i, pair in enumerate(zip(ru, en)):
            if pair in seen:
                sys.exit(f"duplicate RU/EN bank record at lines {seen[pair]} and {i}")
            seen[pair] = i
        print(f"data entries: {len(decks)}")
        banks = split_banks(data_files(ru, en, compact=True, decks=decks, more={lang: translated(lang, ru, en) for lang in LANGS}))
        if not os.environ.get("SIM_RAW"):
            code = compact_checked(code)
        print(f"texts: {len(ru) - 1} lines, {len(ru) - 1 - len(known)} of them new")
    modules = code.split(BOUNDARY)
    if len(modules) != len(parts):
        sys.exit("module boundary lost or duplicated during packing")
    modules = [m + "\n" for m in modules[:-1]] + modules[-1:]
    code = "".join(modules)
    # Check the complete build before replacing any files used by the emulator.
    # Conservative target for individual reader files. The device installer gives no size diagnostic.
    if banks and not os.environ.get("SIM_RAW"):
        for name, content in banks.items():
            if len(content) > 990_000:
                sys.exit(f"{name} exceeds the reader build target of 990000 bytes")
    res = subprocess.run(["luac5.4", "-p", "-"], input=code, capture_output=True, text=True)
    if res.returncode != 0:
        sys.exit("the code does not compile: " + res.stderr)
    for name, blob in banks.items():
        target = PKG / "data" / name
        temp = target.with_suffix(".tmp")
        temp.write_bytes(blob)
        temp.replace(target)
    for old in (PKG / "data").glob("*.txt"):
        if old.name not in banks:
            old.unlink()
    names = [p.name for p in sorted(SRC.glob("*.lua")) if p.name != os.environ.get("SIM_SKIP")]
    # Cold functions leave for files of their own: c1..cN stay in memory, cN+1 tells whether the host reads a file
    # twice, the rest are read at a call and let go. SIM_COLD=0 keeps the whole code in memory.
    cold_files = []
    if not os.environ.get("SIM_RAW") and os.environ.get("SIM_COLD") != "0" and not os.environ.get("SIM_PROFILE") and "--plain" not in sys.argv:
        stay = hot_names()
        # the numbers of the cold files are part of the code that stays: near a border they can make one file more or
        # less than was counted, and then the smallest part is made a little larger
        whole = modules
        for low in (24_000, 26_000, 28_000, 30_000):
            staying = split_parts(overlay(names, keys, list(whole), TOKEN, stay, 1, 1)[0], low)
            first = len(staying) + 2
            modules, cold_files, report = overlay(names, keys, list(whole), TOKEN, stay, first, FILES - first)
            if len(split_parts(modules, low)) == first - 2:
                break
        for text in cold_files:
            res = subprocess.run(["luac5.4", "-p", "-"], input=text, capture_output=True, text=True)
            if res.returncode:
                sys.exit("a cold file does not compile: " + res.stderr)
        # nameless functions are listed by their place in the module: after one is taken out, the rest answer to other numbers
        lost = set(stay) - {f"{r[0]} {r[1]}" for r in report}
        if lost and not os.environ.get("SIM_SKIP"):
            sys.exit("sim/hot.txt names functions that are not there: " + ", ".join(sorted(lost)))
        away = [r for r in report if not r[3]]
        print(f"cold: {len(away)} functions, {sum(r[2] for r in away)} bytes in {len(cold_files)} files; "
              f"the largest {max(len(t.encode()) for t in cold_files)}")
        if os.environ.get("SIM_REPORT"):
            pathlib.Path(os.environ["SIM_REPORT"]).write_text("".join("\t".join(map(str, r)) + "\n" for r in report))
    if os.environ.get("SIM_PROFILE"):
        modules = profile(names, keys, modules, TOKEN)
    pieces = split_parts(modules, low if cold_files else 24_000)
    if cold_files:
        if len(pieces) != first - 2:
            sys.exit("the number of code parts changed while the cold files were made")
    # the whole code is over this since 0.42.0, but it never goes to the reader in one file
    if max(len(t.encode()) for t in pieces + cold_files) > 990_000 and not os.environ.get("SIM_RAW"):
        sys.exit("a code file exceeds the reader build target of 990000 bytes")
    for i, text in enumerate(pieces, 1):
        temp = PKG / f"c{i}.tmp"
        temp.write_text(text, encoding="utf-8")
        temp.replace(PKG / f"c{i}.lua")
    resident = len(pieces)
    if cold_files:
        pieces = pieces + ["Sim.ov={}error('',0)\n"] + cold_files
        for i, text in enumerate(pieces[resident:], resident + 1):
            temp = PKG / f"c{i}.tmp"
            temp.write_text(text, encoding="utf-8")
            temp.replace(PKG / f"c{i}.lua")
    for stale in PKG.glob("c*.lua"):
        if re.fullmatch(r"c\d+\.lua", stale.name) and int(stale.name[1:-4]) > len(pieces):
            stale.unlink()
    for i, text in enumerate(pieces, 1):
        for line, name in assigned(text):
            sys.exit(f"c{i}.lua:{line}: the loop variable {name} is assigned: Lua 5.5 of the reader does not load it (tools/loop_vars.py finds it in sim/src)")
    temp = PKG / "index.tmp"
    temp.write_text(LOADER % resident, encoding="utf-8")
    temp.replace(PKG / "index.lua")
    manifest = {"app_id": "lifesim", "display_name": "Life17", "version": version, "author": "Life17",
                "description": DESCRIPTION, "entry": "index.lua", "api": "2.0", "permissions": [],
                "requires": ["pointer"], "display": {"orientation": "portrait"}, "app_icon_s": "app_icon_s", "app_icon_l": "app_icon_l"}
    # ctx.package reads only the files that the manifest lists (docs, section 8). Until 0.39.0 the package for the reader
    # had no list: the firmware of the day reads the data without it, a later one need not. xtpack checks the list
    # against what it packs and adds its own banks.tsv.
    manifest["data_files"] = [{"name": p.name, "format": "txt", "max_bytes": (p.stat().st_size + 4095) // 4096 * 4096}
                              for p in sorted((PKG / "data").glob("*.txt"))]
    (PKG / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False), encoding="utf-8")
    # the icons (tools/store_art.py): assets/ is what the Studio and the store read, icon.png is for xtpack and the web page
    art = ROOT / "sim" / "art"
    (PKG / "assets").mkdir(exist_ok=True)
    for name in ("app_icon_s", "app_icon_l"):
        (PKG / "assets" / f"{name}.png").write_bytes((art / f"{name}.png").read_bytes())
    (PKG / "icon.png").write_bytes((art / "app_icon_s.png").read_bytes())
    print(f"code: {len(code.encode('utf-8'))} bytes in {len(pieces)} parts, the largest {max(len(t.encode()) for t in pieces)}")
    if os.environ.get("SIM_PKG"):
        return
    out = ROOT / f"LifeSim-{version}.xtapp"
    if (out.exists() or (ROOT / "archive" / out.name).exists()) and "--force" not in sys.argv:
        sys.exit(f"{out.name} exists: raise ver in sim/src/00_base.lua (the reader's sync refuses a repeated name) or pass --force")
    if banks:
        write_texts(ru, en)
        ORDER.write_text(order, encoding="utf-8")
    # Only package a full game that passed the reader-facing regression checks.
    # SIM_PKG builds above may deliberately omit modules for profiling.
    if banks:
        env = dict(os.environ, SIM_PKG=str(PKG))
        for test in ("release", "pulse", "districts", "consistency", "reader", "banks", "raster", "create", "tongue", "polish", "viet"):
            result = subprocess.run(["lua5.4", f"sim/tests/{test}.lua"], env=env, cwd=ROOT,
                                    stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            if result.returncode:
                sys.exit(result.stdout)
            print(f"{test} OK")
    py = ROOT / ".venv" / "bin" / "python"
    res = subprocess.run([str(py), str(ROOT / "tools" / "xtpack.py"), str(PKG), "-o", str(out), "--big"], capture_output=True, text=True)
    if res.returncode != 0:
        sys.exit("xtpack failed: " + res.stderr)
    print(res.stdout.strip().splitlines()[-1] if res.stdout.strip() else "", f"-> {out.name}, {out.stat().st_size} bytes")


if __name__ == "__main__":
    main()
