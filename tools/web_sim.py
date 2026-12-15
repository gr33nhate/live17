#!/usr/bin/env python3
"""
Local Browser E-Ink Simulator & PNG Screenshot Renderer for Life17 (Xteink X4 Pro 480x800).
- Interactive web UI at http://127.0.0.1:8170 (click, map swipe, back key, hot-reload, test cheats, PNG export).
- CLI screenshot mode (`--render-demos out_dir`) for automated visual verification.
"""
import argparse
import io
import json
import os
import pathlib
import subprocess
import threading
from functools import lru_cache
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from PIL import Image, ImageDraw, ImageFont

ROOT = pathlib.Path(__file__).resolve().parent.parent
SD_DIR = ROOT / ".sim_sd"
LUA_BIN = "/opt/homebrew/bin/lua"
HOST_LUA = ROOT / "tools" / "lua_host.lua"


@lru_cache(None)
def get_font(sz: int, bold: bool = False):
    candidates = (
        [
            "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
            "/System/Library/Fonts/Helvetica.ttc",
            "/System/Library/Fonts/Supplemental/Arial.ttf",
        ]
        if bold
        else [
            "/System/Library/Fonts/Supplemental/Arial.ttf",
            "/System/Library/Fonts/Helvetica.ttc",
        ]
    )
    for path in candidates:
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, max(10, int(sz)))
            except OSError:
                pass
    return ImageFont.load_default()


def render_ops_to_image(ops) -> Image.Image:
    im = Image.new("L", (480, 800), 248)
    dr = ImageDraw.Draw(im)
    for op in ops:
        kind = op[0]
        if kind == "C":
            dr.rectangle((0, 0, 479, 799), fill=248 if op[1] == 0 else 18)
        elif kind == "R":
            x, y, w, h, fill, col = op[1], op[2], op[3], op[4], op[5], op[6]
            if w <= 0 or h <= 0:
                continue
            ink_val = 248 if col == 0 else 18
            if fill:
                dr.rectangle((x, y, x + w - 1, y + h - 1), fill=ink_val)
            else:
                dr.rectangle((x, y, x + w - 1, y + h - 1), outline=18)
        elif kind == "L":
            dr.line((op[1], op[2], op[3], op[4]), fill=18, width=1)
        elif kind == "T":
            x, y, sz, bold, txt = op[1], op[2], op[3], op[4], op[5]
            dr.text((x, y), txt, fill=18, font=get_font(sz, bool(bold)))
    return im


class LuaBridge:
    def __init__(self, sd_path: pathlib.Path):
        sd_path.mkdir(parents=True, exist_ok=True)
        self.sd_path = sd_path
        self.lock = threading.Lock()
        self.proc = None
        self._start()

    def _start(self):
        if self.proc and self.proc.poll() is None:
            try:
                self.proc.terminate()
            except Exception:
                pass
        self.proc = subprocess.Popen(
            [LUA_BIN, str(HOST_LUA), str(self.sd_path)],
            cwd=str(ROOT),
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            text=True,
            bufsize=1,
        )

    def cmd(self, line: str) -> dict:
        with self.lock:
            if not self.proc or self.proc.poll() is not None:
                self._start()
            self.proc.stdin.write(line.strip() + "\n")
            self.proc.stdin.flush()
            out = self.proc.stdout.readline()
            if not out:
                self._start()
                return {"screen": "error", "gc": 0, "ops": []}
            data = json.loads(out)
            data["sd_files"] = sorted(p.name for p in self.sd_path.glob("*.txt"))
            return data


HTML_PAGE = """<!doctype html>
<html lang="ru">
<head>
<meta charset="utf-8">
<title>Life17 2.1 — Эмулятор Xteink X4 Pro (480×800)</title>
<style>
  * { box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Arial, sans-serif; }
  body { margin: 0; background: #1e2024; color: #eceef2; display: flex; justify-content: center; align-items: flex-start; gap: 24px; padding: 18px; min-height: 100vh; }
  .device { background: #2b2e35; border: 3px solid #454a54; border-radius: 24px; padding: 18px 18px 14px; box-shadow: 0 20px 50px rgba(0,0,0,0.55); display: flex; flex-direction: column; align-items: center; }
  .bezel-top { font-size: 12px; letter-spacing: 2px; color: #8c93a0; margin-bottom: 8px; text-transform: uppercase; }
  canvas { background: #f7f6f2; border: 2px solid #141518; cursor: pointer; image-rendering: pixelated; width: 480px; height: 800px; user-select: none; }
  .hw-bar { display: flex; gap: 12px; margin-top: 10px; width: 100%; justify-content: center; }
  button { background: #383c46; color: #f0f2f6; border: 1px solid #575d6b; border-radius: 8px; padding: 8px 12px; font-size: 13px; font-weight: 600; cursor: pointer; transition: 0.12s; }
  button:hover { background: #4b5160; }
  button.primary { background: #2f6feb; border-color: #58a6ff; }
  button.primary:hover { background: #388bfd; }
  .panel { width: 340px; background: #262930; border: 1px solid #3c4049; border-radius: 16px; padding: 16px; display: flex; flex-direction: column; gap: 14px; }
  h2 { margin: 0; font-size: 17px; }
  .meta { background: #1b1d22; border-radius: 10px; padding: 10px 12px; font-size: 13px; line-height: 1.6; color: #c9d1d9; }
  .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; }
  .sd-box { max-height: 150px; overflow-y: auto; font-family: ui-monospace, monospace; font-size: 12px; background: #181a1f; padding: 8px 10px; border-radius: 8px; color: #9da7b3; }
  .hint { font-size: 12px; color: #9aa1ae; line-height: 1.45; }
</style>
</head>
<body>
  <div class="device">
    <div class="bezel-top">Xteink X4 Pro · E-Ink 480×800</div>
    <canvas id="screen" width="480" height="800"></canvas>
    <div class="hw-bar">
      <button onclick="sendCmd('BACK')">◀ Кнопка Назад</button>
      <button onclick="window.open('/shot.png?'+Date.now(),'_blank')">📷 Скриншот PNG</button>
    </div>
  </div>
  <div class="panel">
    <h2>Панель разработчика Life17</h2>
    <div class="meta" id="stats">Загрузка...</div>
    <div class="grid">
      <button class="primary" onclick="sendCmd('CHEAT quickgame')">⚡ Быстрый старт мира</button>
      <button onclick="sendCmd('RELOAD')">🔄 Перезагрузить код</button>
      <button onclick="sendCmd('CHEAT cash')">💵 +$250 в кошелёк</button>
      <button onclick="sendCmd('CHEAT energy')">❤️ Полные силы/здоровье</button>
      <button onclick="sendCmd('CHEAT edu')">🎓 Диплом ВУЗа (4/4)</button>
      <button onclick="sendCmd('CHEAT fame')">🏛 +35 Известности</button>
      <button onclick="sendCmd('CHEAT skill')">🛠 +25 к ремеслу</button>
      <button onclick="sendCmd('CHEAT goto place')">🏙 Вкладка «Место»</button>
    </div>
    <div>
      <div style="font-size:12px;font-weight:600;margin-bottom:5px;">Файлы на виртуальной SD-карте (.sim_sd):</div>
      <div class="sd-box" id="sdlist">—</div>
    </div>
    <div class="hint">
      • <b>Клики:</b> нажимай прямо по элементам на экране читалки.<br>
      • <b>Свайп карты:</b> зажми кнопку мыши на гексах и потяни в сторону.<br>
      • Любая правка <code>src/*.lua</code> + <code>python3 build.py</code> подхватывается кнопкой «Перезагрузить код».
    </div>
  </div>
<script>
const cv = document.getElementById('screen');
const g = cv.getContext('2d');
let downPt = null;

function renderFrame(data) {
  g.fillStyle = '#f6f5f0';
  g.fillRect(0, 0, 480, 800);
  for (const op of (data.ops || [])) {
    const k = op[0];
    if (k === 'C') {
      g.fillStyle = op[1] === 0 ? '#f6f5f0' : '#141518';
      g.fillRect(0, 0, 480, 800);
    } else if (k === 'R') {
      const [_, x, y, w, h, fill, col] = op;
      if (fill) {
        g.fillStyle = col === 0 ? '#f6f5f0' : '#141518';
        g.fillRect(x, y, w, h);
      } else {
        g.strokeStyle = '#141518';
        g.lineWidth = 1;
        g.strokeRect(x + 0.5, y + 0.5, Math.max(0, w - 1), Math.max(0, h - 1));
      }
    } else if (k === 'L') {
      g.strokeStyle = '#141518';
      g.lineWidth = 1;
      g.beginPath();
      g.moveTo(op[1] + 0.5, op[2] + 0.5);
      g.lineTo(op[3] + 0.5, op[4] + 0.5);
      g.stroke();
    } else if (k === 'T') {
      const [_, x, y, sz, bold, txt] = op;
      g.fillStyle = '#141518';
      g.font = (bold ? 'bold ' : '') + sz + 'px Arial, sans-serif';
      g.textBaseline = 'top';
      g.fillText(txt, x, y + 1);
    }
  }
  document.getElementById('stats').innerHTML =
    `Экран: <b>${data.screen}</b> &nbsp;|&nbsp; Год: <b>${data.year}</b><br>` +
    `GC RAM: <b>${data.gc} KB</b> &nbsp;|&nbsp; Кошелёк: <b>$${data.cash}</b><br>` +
    `Бодрость: <b>${data.energy}/100</b> &nbsp;|&nbsp; Образование: <b>${data.edu}/4</b>`;
  const files = data.sd_files || [];
  document.getElementById('sdlist').textContent = files.length ? files.join('\\n') : '(пока пусто)';
}

async function sendCmd(cmd) {
  const res = await fetch('/api', { method: 'POST', body: cmd });
  renderFrame(await res.json());
}

function coords(e) {
  const r = cv.getBoundingClientRect();
  return [Math.round((e.clientX - r.left) * (480 / r.width)), Math.round((e.clientY - r.top) * (800 / r.height))];
}

cv.addEventListener('mousedown', e => { downPt = coords(e); });
cv.addEventListener('mouseup', e => {
  if (!downPt) return;
  const [x2, y2] = coords(e);
  const [x1, y1] = downPt;
  downPt = null;
  if (Math.abs(x2 - x1) + Math.abs(y2 - y1) > 30) {
    sendCmd(`DRAG ${x1} ${y1} ${x2} ${y2}`);
  } else {
    sendCmd(`CLICK ${x2} ${y2}`);
  }
});

sendCmd('DRAW');
</script>
</body>
</html>
"""


def run_demo_renders(out_dir: pathlib.Path):
    out_dir.mkdir(parents=True, exist_ok=True)
    br = LuaBridge(SD_DIR)
    br.cmd("CHEAT quickgame")
    br.cmd("CHEAT cash")
    br.cmd("CHEAT edu")
    br.cmd("CHEAT fame")

    shots = [
        ("01_map_25d.png", "CHEAT goto map"),
        ("02_place_tiles.png", "CHEAT goto place"),
        ("03_walk_venues.png", "CHEAT goto go_walk"),
        ("04_hero_profile.png", "CHEAT goto hero"),
        ("05_jobs_educated.png", "CHEAT goto jobs"),
        ("06_politics_mayor.png", "CHEAT goto politics"),
    ]
    for fname, c in shots:
        st = br.cmd(c)
        im = render_ops_to_image(st["ops"])
        im.save(out_dir / fname)
        print(f"Rendered {fname} (screen={st['screen']}, gc={st['gc']} KB)")


def serve(port: int):
    bridge = LuaBridge(SD_DIR)

    class Handler(BaseHTTPRequestHandler):
        def log_message(self, fmt, *args):
            pass

        def do_GET(self):
            if self.path.startswith("/shot.png"):
                st = bridge.cmd("DRAW")
                im = render_ops_to_image(st["ops"])
                buf = io.BytesIO()
                im.save(buf, format="PNG")
                raw = buf.getvalue()
                self.send_response(200)
                self.send_header("Content-Type", "image/png")
                self.send_header("Content-Length", str(len(raw)))
                self.end_headers()
                self.wfile.write(raw)
                return
            body = HTML_PAGE.encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)

        def do_POST(self):
            ln = int(self.headers.get("Content-Length", "0"))
            cmd = self.rfile.read(ln).decode("utf-8", errors="replace")
            st = bridge.cmd(cmd)
            raw = json.dumps(st, ensure_ascii=False).encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(raw)))
            self.end_headers()
            self.wfile.write(raw)

    srv = ThreadingHTTPServer(("127.0.0.1", port), Handler)
    print(f"Life17 Web Simulator running at http://127.0.0.1:{port}", flush=True)
    srv.serve_forever()


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=8170)
    ap.add_argument("--render-demos", type=str, default="")
    args = ap.parse_args()
    if args.render_demos:
        run_demo_renders(pathlib.Path(args.render_demos))
    else:
        serve(args.port)
