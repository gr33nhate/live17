#!/usr/bin/env python3
"""Put the browser version together: web/ + Lua host + built game parts -> build/site (also used by GitHub Pages).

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


def build():
    if OUT.exists():
        shutil.rmtree(OUT)
    shutil.copytree(ROOT / "web", OUT)
    shutil.copytree(ROOT / "Life17", OUT / "Life17")
    (OUT / "parts.json").write_text(json.dumps([f"Life17/{p.name}" for p in sorted((OUT / "Life17").glob("*.lua"))] + [f"Life17/data/{p.name}" for p in sorted((OUT / "Life17" / "data").glob("*.txt"))]))
    (OUT / "tools").mkdir()
    for name in ("lua_host.lua", "font_widths.lua"):
        shutil.copy(ROOT / "tools" / name, OUT / "tools" / name)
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
