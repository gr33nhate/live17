"""Writes tools/hot.txt: functions called at the start, on the map, at the place and while weeks go by.
Everything else is read from the card when it is needed (see cold_code.py). Run it after big changes: python3 tools/hot_profile.py"""
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path[:0] = [str(ROOT), str(ROOT / "tools")]
import build  # noqa: E402
import cold_code  # noqa: E402

head, mods = build.bundle_chunks(False, [], None)
out = [head]
for name, code in mods:
    for f in reversed(cold_code.candidates(code, build.TOKEN)):
        at = code.index(")", f["args"]) + 1
        code = code[:at] + f" HOT('{name}:{f['name']}') " + code[at:]
    out.append(code)
path = ROOT / "build" / "profile.lua"
path.write_text("\n".join(out), encoding="utf-8")
res = subprocess.run(["lua5.4", str(ROOT / "tools" / "hot_run.lua")], capture_output=True, text=True, cwd=ROOT)
if res.returncode:
    sys.exit(res.stdout[-2000:] + res.stderr[-2000:])
names = sorted(set(res.stdout.split()))
(ROOT / "tools" / "hot.txt").write_text("\n".join(names) + "\n", encoding="utf-8")
print(len(names), "hot functions")
