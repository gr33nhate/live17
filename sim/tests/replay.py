"""Check that the same scenario replays from scratch and inside a batch."""
import os
from pathlib import Path
import subprocess
import tempfile


def run(first, target):
    env = dict(os.environ, PROFILE="1", JOURNEY="1", SCEN="dozen", ORIGINS="1",
               LEVEL="2", LIVES="12", FIRST=str(first), YEARS="6", SAVEOUT=str(target))
    env.pop("ONLY", None)
    env.setdefault("SIM_PKG", "sim/pkg")
    result = subprocess.run([env.get("LUA", "lua5.4"), "sim/tests/bots.lua"],
                            env=env, check=True, stdout=subprocess.PIPE)
    lives = sum(line.startswith(b"profile\t") for line in result.stdout.splitlines())
    if b"MOVED" in result.stdout or lives != 13 - first:
        raise SystemExit("Missing bot or inconsistent ledger")


with tempfile.TemporaryDirectory() as root:
    base = Path(root)
    run(1, base / "batch")
    run(9, base / "tail")
    for life in range(9, 13):
        if (base / f"batch{life}.txt").read_bytes() != (base / f"tail{life}.txt").read_bytes():
            raise SystemExit(f"Replay mismatch for life {life}")
    print("OK replayed four six-year saves byte for byte")
