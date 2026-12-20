#!/usr/bin/env python3
"""Build the simulator: sim/src/*.lua -> sim/pkg/index.lua + sim/pkg/data/*.txt -> LifeSim-<version>.xtapp

One code file for both languages; the texts go to the data section (tools/text_bank.py) and are read by the line.
    python3 sim/build.py            build and pack
    python3 sim/build.py --plain    leave the texts in the code (for looking at the code that runs)
"""
import json, os, pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "tools"))
from build import TOKEN, compact_lua  # noqa: E402
from text_bank import bank_texts, data_files  # noqa: E402

SRC, PKG = ROOT / "sim" / "src", ROOT / "sim" / "pkg"
# SIM_PKG=<dir> builds into another folder and makes no package; SIM_SKIP=<file name> leaves one module out:
# together they tell how much memory a module costs (see docs/arch/95-simulator.md)
if os.environ.get("SIM_PKG"):
    PKG = pathlib.Path(os.environ["SIM_PKG"])
if os.environ.get("SIM_SRC"):
    SRC = pathlib.Path(os.environ["SIM_SRC"])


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
        keys = "{" + ",".join(f"{k}={i}" for k, i in indexes.items()) + "}" if indexes else "nil"
        out.append(code[pos:m.start()] + f"S.data({base + offset},{n},{total},{keys})")
        pos = i + 1
    out.append(code[pos:])
    return "".join(out), lines


def main():
    version = re.search(r"ver = '([\d.]+)'", (SRC / "00_base.lua").read_text(encoding="utf-8")).group(1)
    parts = []
    for path in sorted(SRC.glob("*.lua")):
        if path.name == os.environ.get("SIM_SKIP"):
            continue
        parts.append(f"do -- {path.name}\n{path.read_text(encoding='utf-8')}\nend\n")
    # SIM_RAW=1 keeps the code as written: the lines of the built file are the lines of sim/src (for coverage)
    code = "".join(parts) if os.environ.get("SIM_RAW") else compact_lua("".join(parts))
    (PKG / "data").mkdir(parents=True, exist_ok=True)
    banks = {}
    if "--plain" not in sys.argv:
        code, ru, en = bank_texts(code, TOKEN)
        code, decks = shelve_data(code, len(ru))
        ru += decks; en += decks
        seen = {}
        for i, pair in enumerate(zip(ru, en)):
            if pair in seen:
                sys.exit(f"duplicate RU/EN bank record at lines {seen[pair]} and {i}")
            seen[pair] = i
        print(f"data entries: {len(decks)}")
        banks = data_files(ru, en, compact=True)
        print(f"texts: {len(ru) - 1} lines")
    # Check the complete build before replacing any files used by the emulator.
    if banks and len(code.encode("utf-8")) > 1024 * 1024:
        sys.exit("the Lua entry exceeds 1 MiB")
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
    temp = PKG / "index.tmp"
    temp.write_text(code, encoding="utf-8")
    temp.replace(PKG / "index.lua")
    manifest = {"app_id": "lifesim", "display_name": "Life17 Sim", "version": version, "author": "Life17",
                "description": "Life simulator: a world made of buildings. RU / EN", "entry": "index.lua", "api": "2.0", "permissions": []}
    (PKG / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False), encoding="utf-8")
    icon = ROOT / "Life17" / "icon.png"
    if icon.exists() and not (PKG / "icon.png").exists():
        (PKG / "icon.png").write_bytes(icon.read_bytes())
    print(f"code: {len(code.encode('utf-8'))} bytes")
    if os.environ.get("SIM_PKG"):
        return
    out = ROOT / f"LifeSim-{version}.xtapp"
    if out.exists() and "--force" not in sys.argv:
        sys.exit(f"{out.name} exists: raise ver in sim/src/00_base.lua (the reader's sync refuses a repeated name) or pass --force")
    # Only package a full game that passed the reader-facing regression checks.
    # SIM_PKG builds above may deliberately omit modules for profiling.
    if banks:
        env = dict(os.environ, SIM_PKG=str(PKG))
        for test in ("release", "pulse", "districts"):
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
