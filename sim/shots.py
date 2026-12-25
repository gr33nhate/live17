#!/usr/bin/env python3
"""The README screenshots of LifeSim in both languages: docs/img/sim/ru and docs/img/sim/en.

Run it after the build (SIM_PKG=sim/pkg python3 sim/build.py):  .venv/bin/python sim/shots.py
With "store" it makes the seven pictures of the store listing instead: sim/art/store_1.png ... 1440x2400, in English.
Every picture comes from the debug emulator's host in a clean temporary folder: the saves are not touched.
"""
import os
import pathlib
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "sim"))

# a life of a worker in a middle town: a job, a home, a family, some days lived, so that every page has something
LIFE = ("EVAL local S = Sim; S.st = nil; S.Create.reroll(); S.Create.p.age = 24; S.begin(1928, 2, S.Create.p, nil, '23', 3); "
        "S.U.home('hero')")
SHOTS = [
    ("start", []),
    ("hero", [LIFE, "CHEAT job 2", "CHEAT home", "CHEAT spouse", "CHEAT child 6", "LIVE 40 safe", "EVAL Sim.said = nil", "GO hero"]),
    ("place", ["GO place"]),
    ("map", ["GO map"]),
    ("work", ["GO work"]),
    ("family", ["GO family"]),
    ("body", ["GO body"]),
    ("press", ["GO press"]),
    ("law", ["GO law"]),
]

YEVSEY = ("EVAL local S = Sim; S.Story.start('letter', S.st.hero.town); S.Story.choose(1); S.st.hero.town = S.st.story.cid; "
          "S.Town.touch(S.Hero.town()); S.Story.check(); Sim.said = nil; S.U.home('hero')")
STORE = [
    ("start", []),
    ("place", [SHOTS[1][1][0], "CHEAT job 2", "CHEAT home", "CHEAT spouse", "CHEAT child 6", "LIVE 40 safe", "EVAL Sim.said = nil", "CHEAT town big", "EVAL Sim.said = nil", "GO place"]),
    ("map", ["GO map"]),
    ("story", [YEVSEY, "GO story"]),
    ("hero", [LIFE, "CHEAT job 2", "CHEAT home", "CHEAT spouse", "CHEAT child 6", "LIVE 40 safe", "EVAL Sim.said = nil", "GO hero"]),
    ("family", ["GO family"]),
    ("work", ["GO work"]),
]


def store():
    with tempfile.TemporaryDirectory() as sd:
        (pathlib.Path(sd) / "simlang.txt").write_text("en")
        os.environ["SIM_SD"] = sd
        import web  # noqa: E402
        host = web.Host(False)
        for n, (_, cmds) in enumerate(STORE, 1):
            web.shot(host, str(ROOT / "sim" / "art" / f"store_{n}.png"), cmds, 3)
        host.cmd("QUIT")


def main():
    os.chdir(ROOT)
    if sys.argv[1:] == ["store"]:
        return store()
    for lang in ("ru", "en"):
        out = ROOT / "docs" / "img" / "sim" / lang
        out.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory() as sd:
            (pathlib.Path(sd) / "simlang.txt").write_text(lang)
            os.environ["SIM_SD"] = sd
            import web  # noqa: E402  (reads SIM_SD when a Host is made)
            host = web.Host(False)
            for name, cmds in SHOTS:
                web.shot(host, str(out / f"{name}.png"), cmds)
            host.cmd("QUIT")


if __name__ == "__main__":
    main()
