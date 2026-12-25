#!/usr/bin/env python3
"""Put the browser version together -> build/site (also used by GitHub Pages): LifeSim (sim/pkg) at the root, the
old Life17 4.x under old/.

  python3 tools/build_web.py            build the folder
  python3 tools/build_web.py --serve    build it and open http://127.0.0.1:8171
"""
import argparse
import functools
import http.server
import json
import pathlib
import shutil

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "build" / "site"


def old(out):
    """The old game, Life17 4.x, as it was: web/ + tools/lua_host.lua + Life17/."""
    shutil.copytree(ROOT / "web", out)
    shutil.copytree(ROOT / "Life17", out / "Life17")
    (out / "parts.json").write_text(json.dumps([f"Life17/{p.name}" for p in sorted((out / "Life17").glob("*.lua"))] + [f"Life17/data/{p.name}" for p in sorted((out / "Life17" / "data").glob("*.txt"))]))
    (out / "tools").mkdir()
    for name in ("lua_host.lua", "font_widths.lua"):
        shutil.copy(ROOT / "tools" / name, out / "tools" / name)


def sim(out):
    """LifeSim, the main game: the same page with <html data-game="sim">, tools/sim_web.lua and the built sim/pkg."""
    shutil.copytree(ROOT / "web", out, dirs_exist_ok=True)
    page = (out / "index.html").read_text()
    page = page.replace('<html lang="ru">', '<html lang="ru" data-game="sim">').replace('href="Life17/icon.png"', 'href="sim/pkg/icon.png"')
    page = page.replace('<p><a href="https://github.com/gr33nhate/live17" data-t="source"></a></p>', '<p><a href="https://github.com/gr33nhate/live17" data-t="source"></a> · <a href="old/">Life17 4.x</a></p>')
    (out / "index.html").write_text(page)
    shutil.copytree(ROOT / "sim" / "pkg", out / "sim" / "pkg")
    files = ["sim/tests/fake.lua", "tests/pkg.lua", "tools/font_widths.lua", "tools/sim_web.lua"]
    for name in files:
        (out / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(ROOT / name, out / name)
    # the manifest too: fake.lua gives the game only the data files listed there, as the reader does
    parts = ["sim/tests/fake.lua", "tests/pkg.lua", "sim/pkg/manifest.json", "sim/pkg/index.lua"] + [f"sim/pkg/{p.name}" for p in sorted((out / "sim" / "pkg").glob("c*.lua"), key=lambda p: int(p.stem[1:]))] + [f"sim/pkg/data/{p.name}" for p in sorted((out / "sim" / "pkg" / "data").glob("*.txt"))]
    (out / "parts.json").write_text(json.dumps(parts))


def build():
    if OUT.exists():
        shutil.rmtree(OUT)
    sim(OUT)
    old(OUT / "old")
    print(f"{OUT.relative_to(ROOT)}: {sum(f.stat().st_size for f in OUT.rglob('*') if f.is_file()) // 1024} KB")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--serve", action="store_true")
    ap.add_argument("--port", type=int, default=8171)
    args = ap.parse_args()
    build()
    if args.serve:
        handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory=str(OUT))
        print(f"http://127.0.0.1:{args.port}", flush=True)
        http.server.ThreadingHTTPServer.request_queue_size = 64  # the page asks for all the parts at once
        http.server.ThreadingHTTPServer(("127.0.0.1", args.port), handler).serve_forever()
