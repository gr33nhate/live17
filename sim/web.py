#!/usr/bin/env python3
"""The debug emulator of the simulator: a page with the reader's screen, driven by sim/host.lua.
    python3 sim/web.py --port 8173 [--src]      --src runs sim/src instead of the built package
    python3 sim/web.py --shot out.png CLICK 240 300 ...   draw the screen after the commands into a picture"""
import argparse, json, os, pathlib, shutil, subprocess, sys, tempfile, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

ROOT = pathlib.Path(__file__).resolve().parent.parent
LUA = "/opt/homebrew/bin/lua5.4"
PAGE = """<!doctype html><meta charset=utf-8><title>Life17 Sim — эмулятор</title>
<style>body{margin:0;background:#2b2b2b;color:#ddd;font:14px -apple-system,sans-serif;display:flex;gap:24px;padding:16px}
canvas{background:#f4f2ea;border:10px solid #111;border-radius:14px;cursor:pointer;flex:none;align-self:flex-start;height:min(800px,calc(100vh - 52px));width:auto}
button{font:14px inherit;margin:3px 3px 3px 0;padding:6px 10px}pre{white-space:pre-wrap;color:#f88}td{padding:2px 10px 2px 0}</style>
<canvas id=c width=480 height=800></canvas>
<div><h3>Life17 Sim · 480×800</h3><table id=info></table>
<p><button onclick="send('KEY up')">Кнопка ▲</button><button onclick="send('KEY down')">Кнопка ▼</button><button onclick="send('KEY back')">Назад</button></p>
<h4>Проверка (в игре этих кнопок нет)</h4>
<p>Прожить: <button onclick="live(1)">день</button><button onclick="live(7)">неделю</button><button onclick="live(28)">месяц</button><button onclick="live(336)">год</button><button onclick="live(1680)">5 лет</button><br>
<label><input type=checkbox id=safe> сыт и здоров каждое утро</label></p>
<p>Деньги: <button onclick="send('CASH 100')">+$100</button><button onclick="send('CASH 1000')">+$1 000</button><button onclick="send('CASH 10000')">+$10 000</button><button onclick="send('CASH -100')">−$100</button></p>
<p>Герой: <button onclick="send('HEAL')">здоровье и силы 100</button><button onclick="send('SKILL 10')">умение +10</button><button onclick="send('EDU')">образование +1</button><button onclick="send('FAME 10')">слава в городе +10</button></p>
<p>Работа и власть: <button onclick="cheat('job 1')">рабочий</button><button onclick="cheat('job 2')">мастер</button><button onclick="cheat('job 3')">специалист</button><button onclick="cheat('job 4')">начальник</button><button onclick="cheat('mayor')">стать мэром</button><button onclick="cheat('unmayor')">снять с поста</button><button onclick="cheat('gang')">главарь банды</button><br>
Своё дело: <button onclick="cheat('biz shop')">лавка</button><button onclick="cheat('biz tavern')">трактир</button><button onclick="cheat('biz workshop')">мастерская</button><button onclick="cheat('biz factory')">фабрика</button></p>
<p>Жизнь: <button onclick="cheat('home')">купить дом</button><button onclick="cheat('car')">машина</button><button onclick="cheat('spouse')">супруг</button><button onclick="cheat('child 0')">младенец</button><button onclick="cheat('child 17')">ребёнок 17 лет</button><button onclick="cheat('age 10')">+10 лет герою</button><button onclick="cheat('ill')">тяжёлая болезнь</button><button onclick="cheat('die')">умереть</button></p>
<p>Закон: <button onclick="cheat('court')">суд через 3 дня</button><button onclick="cheat('jail')">в тюрьму</button><button onclick="cheat('free')">чист перед законом</button></p>
<p>Города: <button onclick="cheat('town big')">самый большой</button><button onclick="cheat('town small')">самый маленький</button><button onclick="cheat('town rich')">богатый</button><button onclick="cheat('town poor')">бедный</button><button onclick="cheat('town gone')">заброшенный</button><button onclick="cheat('town next')">следующий</button><br>
С этим городом: <button onclick="cheat('abandon')">забросить</button><button onclick="cheat('sick')">эпидемия</button><button onclick="cheat('dry')">запасы на исходе</button></p>
<p>Сцена: <input id=scene size=14 placeholder="имя сцены"><button onclick="cheat('scene '+document.getElementById('scene').value)">показать</button><button onclick="cheat('list')">список сцен</button></p>
<p>Экран: <select id=scr></select><button onclick="send('GO '+document.getElementById('scr').value)">открыть</button></p>
<p><button onclick="send('SAVE')">Сохранить</button><button onclick="send('RELOAD')">Перезагрузить код</button></p>
<p>Деньги добавляются и отнимаются через счёт «остальной мир», так что касса игры сходится. «Прожить» — обычные дни героя, как кнопки «День» и «Неделя»: смена, еда, ночлег; останавливается только на смерти.</p><pre id=err></pre></div>
<script>
const c=document.getElementById('c'),g=c.getContext('2d');
function paint(st){g.fillStyle='#f4f2ea';g.fillRect(0,0,480,800);g.strokeStyle=g.fillStyle='#111';g.lineWidth=1;g.textBaseline='top';
 for(const o of st.ops){const k=o[0];
  if(k=='R'){if(o[5]){g.fillStyle=o[6]?'#111':'#f4f2ea';g.fillRect(o[1],o[2],o[3],o[4]);g.fillStyle='#111'}else g.strokeRect(o[1]+.5,o[2]+.5,o[3]-1,o[4]-1)}
  else if(k=='L'){g.beginPath();g.moveTo(o[1]+.5,o[2]+.5);g.lineTo(o[3]+.5,o[4]+.5);g.stroke()}
  else if(k=='P'){g.beginPath();g.moveTo(o[1]+.5,o[2]+.5);for(let i=3;i<o.length;i+=2)g.lineTo(o[i]+.5,o[i+1]+.5);g.stroke()}
  else if(k=='G'){g.beginPath();g.moveTo(o[3],o[4]);for(let i=5;i<o.length;i+=2)g.lineTo(o[i],o[i+1]);g.closePath();if(o[1]){g.fillStyle=o[2]?'#111':'#f4f2ea';g.fill();g.fillStyle='#111'}else g.stroke()}
  else if(k=='O'){g.beginPath();g.arc(o[1],o[2],o[3],0,7);if(o[4]){g.fillStyle=o[5]?'#111':'#f4f2ea';g.fill();g.fillStyle='#111'}else g.stroke()}
  else if(k=='T'){g.font=o[3]+'px Arial';g.fillText(o[5],o[1],o[2])}}
 document.getElementById('info').innerHTML=[['Экран',st.screen],['Память Lua, КБ',st.gc],['Команд рисования',st.draws+' из 1024'],['Работа нажатия, тыс. инстр.',st.work/1000],['Работа рисования, тыс. инстр.',st.paint/1000],['Год, день',st.year+', '+st.day],['Деньги',(st.cash/100).toFixed(2)+' $, в банке '+(st.bank/100).toFixed(2)+' $'],['Герой',st.who]].map(r=>'<tr><td>'+r[0]+'<td>'+r[1]).join('');
 document.getElementById('err').textContent=st.err}
function cheat(c){send('CHEAT '+c)}
function live(n){send('LIVE '+n+(document.getElementById('safe').checked?' safe':''))}
const SCREENS=['map','place','hero','deals','work','home','people','family','journal','press','events','bag','shop','body','self','law','hall','great','front','ring','band','estates','menu','creator'];
document.getElementById('scr').innerHTML=SCREENS.map(s=>'<option>'+s).join('');
async function send(cmd){paint(await (await fetch('/api',{method:'POST',body:cmd})).json())}
const at=e=>{const r=c.getBoundingClientRect();return [Math.round((e.clientX-r.left-10)*480/(r.width-20)),Math.round((e.clientY-r.top-10)*800/(r.height-20))]};
let down=null;
c.onpointerdown=e=>{down=at(e);c.setPointerCapture(e.pointerId)};
c.onpointerup=e=>{const u=at(e);const d=down||u;down=null;send('CLICK '+u[0]+' '+u[1]+' '+d[0]+' '+d[1])};
c.style.touchAction='none';
send('LOOK');
</script>"""


class Host:
    def __init__(self, src):
        self.sd = pathlib.Path(os.environ.get("SIM_SD", ROOT / ".sim_sd"))
        self.sd.mkdir(exist_ok=True)
        self.src = src
        self.package = None
        self.start()
        self.lock = threading.Lock()

    def stamp(self):
        # the newest file of the built package: code and texts change together, so they are loaded together
        if self.src:
            return 0
        try:
            return max(f.stat().st_mtime for f in (ROOT / "sim" / "pkg").rglob("*") if f.is_file())
        except ValueError:
            return 0

    def start(self):
        self.built = self.stamp()
        env = os.environ.copy()
        if not self.src:
            # Lazy language reads must use the same build as the running Lua code.
            if self.package:
                self.package.cleanup()
            self.package = tempfile.TemporaryDirectory(prefix="lifesim-")
            env["SIM_PKG"] = str(shutil.copytree(ROOT / "sim" / "pkg", pathlib.Path(self.package.name) / "pkg"))
        self.p = subprocess.Popen([LUA, "sim/host.lua", str(self.sd)] + (["src"] if self.src else []), cwd=ROOT, env=env, stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

    def cmd(self, line):
        with self.lock:
            # a package rebuilt under a running host would pair old code with new texts: reload once the build settles
            now = self.stamp()
            if now > self.built and time.time() - now > 1.5 and line.strip() != "RELOAD":
                result = self.reload()
                if json.loads(result).get("saveFailed"):
                    self.built = now  # keep the running host usable until a manual retry
                    return result
            if line.strip() == "RELOAD":
                return self.reload()
            self.p.stdin.write(line.strip() + "\n")
            self.p.stdin.flush()
            return self.p.stdout.readline()

    def reload(self):
        # the life is saved by the old host as it leaves; a new host reads the new code, its own included
        # the screens the player had open are kept too, so that a new build does not throw them back to the hero
        keep = str(self.sd / ".screens").replace("\\", "/")
        self.p.stdin.write("EVAL local U, S = Sim.U, Sim; local out = {}; for _, e in ipairs(U.stack) do local ok, s = pcall(S.dump, { e[1], e[2] }); if not ok then break end; out[#out + 1] = s end; local f = io.open('" + keep + "', 'w'); if f then f:write(U.page, '\\n', table.concat(out, '\\n')); f:close() end\n")
        self.p.stdin.flush()
        self.p.stdout.readline()
        self.p.stdin.write("SAVE\n")
        self.p.stdin.flush()
        result = self.p.stdout.readline()
        if json.loads(result).get("saveFailed"):
            return result
        self.p.stdin.write("QUIT\n")
        self.p.stdin.flush()
        self.p.wait(timeout=30)
        self.start()
        self.p.stdin.write("EVAL if Sim.saved() and Sim.load() then local U, S = Sim.U, Sim; U.home(S.st.hero.dead and 'dead' or 'hero'); local f = io.open('" + keep + "'); if f and not S.st.hero.dead then local page = tonumber(f:read('l')) or 1; local list = {}; for line in f:lines() do local ok, e = pcall(S.parse, line); if ok and type(e) == 'table' and U.screens[e[1]] then list[#list + 1] = e end end; f:close(); if #list > 0 then U.stack = {}; for _, e in ipairs(list) do U.go(e[1], e[2]) end; U.page = page end end end\n")
        self.p.stdin.flush()
        return self.p.stdout.readline()


def shot(host, path, cmds, k=1):
    """The screen after the commands as a picture; k times the size of the reader's screen (the store asks for 3)."""
    from PIL import Image, ImageDraw, ImageFont
    st = json.loads(host.cmd("LOOK"))
    for c in cmds:
        st = json.loads(host.cmd(c))
    im = Image.new("L", (480 * k, 800 * k), 244)
    d = ImageDraw.Draw(im)
    fonts = {}

    def line(pts):
        d.line([(x * k + k // 2, y * k + k // 2) for x, y in pts], fill=17, width=k, joint="curve" if k > 1 else None)

    for o in st["ops"]:
        t = o[0]
        if t == "R":
            box = (o[1] * k, o[2] * k, (o[1] + o[3]) * k - 1, (o[2] + o[4]) * k - 1)
            if box[2] < box[0] or box[3] < box[1]:
                continue
            if o[5]:
                d.rectangle(box, fill=17 if o[6] else 244)
            else:
                d.rectangle(box, outline=17, width=k)
        elif t == "L":
            line([(o[1], o[2]), (o[3], o[4])])
        elif t == "P":
            line([(o[i], o[i + 1]) for i in range(1, len(o) - 1, 2)])
        elif t == "G":
            pts = [(o[i], o[i + 1]) for i in range(3, len(o) - 1, 2)]
            if o[1]:
                d.polygon([(x * k, y * k) for x, y in pts], fill=17 if o[2] else 244)
            else:
                line(pts + pts[:1])
        elif t == "O":
            box = ((o[1] - o[3]) * k, (o[2] - o[3]) * k, (o[1] + o[3]) * k + k - 1, (o[2] + o[3]) * k + k - 1)
            if o[4]:
                d.ellipse(box, fill=17 if o[5] else 244)
            else:
                d.ellipse(box, outline=17, width=k)
        elif t == "T":
            f = fonts.setdefault(o[3], ImageFont.truetype("/System/Library/Fonts/Supplemental/Arial.ttf", o[3] * k))
            d.text((o[1] * k, o[2] * k), o[5], fill=17, font=f)
    im.save(path)
    print(path, st["screen"], "draws", st["draws"], "err", st["err"])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=8173)
    ap.add_argument("--src", action="store_true")
    ap.add_argument("--shot")
    ap.add_argument("cmds", nargs="*")
    a = ap.parse_args()
    host = Host(a.src)
    if a.shot:
        cmds, cur = [], []
        for w in a.cmds:
            if w.isupper() and cur:
                cmds.append(" ".join(cur)); cur = []
            cur.append(w)
        if cur:
            cmds.append(" ".join(cur))
        shot(host, a.shot, cmds)
        host.cmd("QUIT")
        return

    class H(BaseHTTPRequestHandler):
        def log_message(self, *x):
            pass

        def do_GET(self):
            body = PAGE.encode()
            self.send_response(200); self.send_header("Content-Type", "text/html; charset=utf-8"); self.send_header("Content-Length", str(len(body))); self.end_headers(); self.wfile.write(body)

        def do_POST(self):
            line = self.rfile.read(int(self.headers.get("Content-Length", "0"))).decode()
            body = host.cmd(line).encode()
            self.send_response(200); self.send_header("Content-Type", "application/json"); self.send_header("Content-Length", str(len(body))); self.end_headers(); self.wfile.write(body)

    print(f"Life17 Sim emulator at http://127.0.0.1:{a.port}", flush=True)
    ThreadingHTTPServer(("127.0.0.1", a.port), H).serve_forever()


if __name__ == "__main__":
    main()
