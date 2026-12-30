#!/usr/bin/env python3
"""The browser version with only the files the page mounts (parts.json and the two of web/app.js): the game must
start in every language and answer the finger. A file that is on the disk but not in the list was missed before 0.49.0.

  python3 sim/tests/web.py
"""
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
import build_web  # noqa: E402

RUN = """
L17SD = 'sd'
dofile('tools/sim_web.lua')
local seen, n = {}, 0
local function send(c)
  local r = L17handle(c)
  assert(#r > 200 and not r:find('"ERR"', 1, true), c .. ': ' .. r:sub(1, 300))
  if not seen[r] then seen[r] = true; n = n + 1 end
end
send('DRAW')
send('CLICK 360 490') -- a random fate
send('CLICK 315 750') -- start this life
assert(Sim.st and Sim.st.hero, 'the life did not start')
local v = 17
local function dice(k) v = (v * 1103515245 + 12345) % 2147483648; return v // 65536 % k end
for _ = 1, 400 do send(('CLICK %d %d'):format(20 + dice(440), 45 + dice(745))) end
send('DRAG 240 600 240 200'); send('KEY down'); send('BACK')
assert(n > 20, 'the walk saw only ' .. n .. ' screens')
print(n .. ' screens')
"""


def main():
    with tempfile.TemporaryDirectory() as tmp:
        site, page = pathlib.Path(tmp, "site"), pathlib.Path(tmp, "page")
        build_web.sim(site)
        for name in ["tools/sim_web.lua", "tools/font_widths.lua", *json.loads((site / "parts.json").read_text())]:
            (page / name).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(site / name, page / name)
        (page / "run.lua").write_text(RUN)
        for lang in ("en", "ru", "zh", "es", "pl", "vi"):
            shutil.rmtree(page / "sd", ignore_errors=True)
            (page / "sd").mkdir()
            (page / "sd" / "simlang.txt").write_text(lang)
            r = subprocess.run(["lua5.4", "run.lua"], cwd=page, capture_output=True, text=True, timeout=60)
            if r.returncode:
                sys.exit(f"web {lang}: {r.stderr.strip()[:600]}")
            print(f"web {lang}: {r.stdout.strip()}")


if __name__ == "__main__":
    main()
