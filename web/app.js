// Life17 in the browser: the same Lua host as the desktop emulator (tools/lua_host.lua), run by Lua 5.4 in WebAssembly.
'use strict';
const WASM = 'https://cdn.jsdelivr.net/npm/wasmoon@1.16.0/dist/glue.wasm';
// <html data-game="sim"> is LifeSim (tools/sim_web.lua runs sim/pkg); without it, the old Life17 (tools/lua_host.lua)
const SIM = document.documentElement.dataset.game === 'sim';
const HOST = SIM ? 'tools/sim_web.lua' : 'tools/lua_host.lua', LANG = SIM ? 'simlang.txt' : 'lang.txt';
const MANIFEST = SIM ? 'sim/pkg/manifest.json' : 'Life17/manifest.json';
const PAPER = '#f6f5f0', INK = '#141518', SAVE = SIM ? 'lifesim:' : 'life17:';

const TEXT = {
  ru: {
    loading: 'Загружаю игру…', broken: 'Не удалось запустить игру.\nОбновите страницу.\n\n', crashed: 'Ошибка в игре. Обновите страницу, сохранения останутся.\n\n',
    nosave: 'Браузер не дал записать сохранение. Освободите место или выйдите из приватного режима.',
    back: 'Назад', up: 'Предыдущая страница', down: 'Следующая страница', bye: 'Игра закрыта, всё записано.\nНажмите, чтобы вернуться.', about: 'Симулятор жизни для читалки Xteink X4 Pro. Здесь та же игра, что ставится на читалку.',
    keys: 'Нажимайте прямо на экран. Карту можно тянуть. Кнопки по бокам листают страницы и вкладки, как на читалке. На клавиатуре: стрелки и Esc для кнопки «Назад».',
    saves: 'Сохранения лежат в этом браузере. Если очистить данные сайта, они пропадут.',
    source: 'Код и файл для читалки', more: 'Ещё', shot: 'Сохранить экран картинкой', cash: 'Добавить $250', energy: 'Вернуть силы', wipe: 'Стереть все сохранения',
    fresh: 'Вышла новая версия. Нажмите, чтобы обновить: сохранения останутся.',
    sure: 'Стереть все сохранения в этом браузере? Вернуть их будет нельзя.',
  },
  en: {
    loading: 'Loading the game…', broken: 'Could not start the game.\nReload the page.\n\n', crashed: 'The game hit an error. Reload the page, your saves are kept.\n\n',
    nosave: 'The browser refused to store the save. Free some space or leave private mode.',
    back: 'Back', up: 'Previous page', down: 'Next page', bye: 'The game is closed, everything is saved.\nTap to come back.', about: 'A life simulator for the Xteink X4 Pro e-ink reader. This is the same game that runs on the device.',
    keys: 'Tap right on the screen. The map can be dragged. The buttons at the sides turn pages and tabs, as on the reader. On a keyboard: arrows, and Esc for Back.',
    saves: 'Saves stay in this browser. Clearing the site data removes them.',
    source: 'Source code and the file for the reader', more: 'More', shot: 'Save the screen as a picture', cash: 'Add $250', energy: 'Restore energy', wipe: 'Erase all saves',
    fresh: 'A new version is out. Tap to update: your saves are kept.',
    sure: 'Erase all saves in this browser? This cannot be undone.',
  },
};
const $ = id => document.getElementById(id);
const russian = /^(ru|uk|be|kk)/i.test(navigator.language || '');
// The first visit: the language of the browser if the game has it, else English
const first = russian ? 'ru' : (SIM && /^(es|pl|zh)/i.exec(navigator.language || '')?.[0].toLowerCase()) || 'en';
let t;
// The words around the screen follow the language chosen in the game
function label(lang) {
  t = TEXT[lang];
  document.documentElement.lang = lang;
  for (const el of document.querySelectorAll('[data-t]')) el.textContent = t[el.dataset.t];
  for (const el of document.querySelectorAll('[data-label]')) { el.ariaLabel = el.title = t[el.dataset.label]; }
}
let chosen = null;
try { chosen = localStorage.getItem(SAVE + LANG); } catch { /* storage is off */ }
label((chosen ? chosen.startsWith('ru') : russian) ? 'ru' : 'en');
const note = text => { $('note').textContent = text; $('note').hidden = !text; };
note(t.loading);

const cv = $('screen'), g = cv.getContext('2d');
let widths = [{}, {}], handle = null, warned = false, wiping = false, closed = false;

// Line breaks in the game follow Arial widths; on a system without Arial the text is squeezed to fit them
function textWidth(s, size, bold) {
  let sum = 0;
  for (const c of s) sum += widths[bold][c.codePointAt(0)] || 600;
  return Math.ceil(sum * size / 1000) + 1;
}

function drawFrame(ops) {
  g.lineWidth = 1;
  g.textBaseline = 'alphabetic';
  for (const op of ops) {
    const k = op[0];
    if (k === 'C') {
      g.fillStyle = op[1] === 0 ? PAPER : INK;
      g.fillRect(0, 0, 480, 800);
    } else if (k === 'R') {
      const [, x, y, w, h, fill, col, radius = 0, weight = 1] = op;
      if (w <= 0 || h <= 0) continue;
      if (fill) { g.fillStyle = col === 0 ? PAPER : INK; g.fillRect(x, y, w, h); }
      else if (radius || weight > 1) {
        g.save();
        g.strokeStyle = INK;
        g.lineWidth = weight;
        g.beginPath();
        const method = g.roundRect ? 'roundRect' : 'rect';
        g[method](x + weight / 2, y + weight / 2, w - weight, h - weight, radius);
        g.stroke();
        g.restore();
      } else { g.strokeStyle = INK; g.strokeRect(x + 0.5, y + 0.5, w - 1, h - 1); }
    } else if (k === 'L' || k === 'P') {
      g.strokeStyle = INK;
      g.beginPath();
      g.moveTo(op[1] + 0.5, op[2] + 0.5);
      for (let i = 3; i + 1 < op.length; i += 2) g.lineTo(op[i] + 0.5, op[i + 1] + 0.5);
      g.stroke();
    } else if (k === 'G' || k === 'O') {
      // filled shapes of the reader (polygon, circle): black, or white with color 0
      const [fill, col] = k === 'G' ? [op[1], op[2]] : [op[4], op[5]];
      g.beginPath();
      if (k === 'G') { g.moveTo(op[3], op[4]); for (let i = 5; i + 1 < op.length; i += 2) g.lineTo(op[i], op[i + 1]); g.closePath(); }
      else g.arc(op[1], op[2], op[3], 0, 2 * Math.PI);
      if (fill) { g.fillStyle = col === 0 ? PAPER : INK; g.fill(); } else { g.strokeStyle = INK; g.stroke(); }
    } else if (k === 'T') {
      const [, x, y, size, bold, s] = op;
      g.fillStyle = INK;
      g.font = `${bold ? 'bold ' : ''}${size}px Arial, "Liberation Sans", Helvetica, sans-serif`;
      g.fillText(s, x, y + Math.round(size * 0.92), textWidth(s, size, bold));
    }
  }
}

let film = 0; // the next picture of a journey by train or plane
function send(cmd) {
  clearTimeout(film);
  if (!handle) return;
  if (closed) cmd = 'DRAW'; // the first tap only opens the game again
  try {
    const frame = JSON.parse(handle(cmd));
    drawFrame(frame.ops);
    closed = frame.left;
    if (frame.film && !closed) film = setTimeout(() => send('FILM'), 450);
    note(closed ? t.bye : '');
  } catch (e) {
    console.error(e);
    handle = null;
    note(t.crashed + (e.message || e));
  }
}

// The host sends a save as text with every byte outside ASCII written as %XX
function unpack(s) {
  const out = [];
  for (let i = 0; i < s.length; i++) {
    if (s[i] === '%') { out.push(parseInt(s.substr(i + 1, 2), 16)); i += 2; } else out.push(s.charCodeAt(i));
  }
  return new Uint8Array(out);
}

const storage = {
  all() {
    try { return Object.keys(localStorage).filter(k => k.startsWith(SAVE)).map(k => [k.slice(SAVE.length), localStorage.getItem(k)]); }
    catch { return []; }
  },
  saved(k, v) {
    if (k === LANG) label(v.startsWith('ru') ? 'ru' : 'en');
    try { localStorage.setItem(SAVE + k, v); return true; }
    catch { if (!warned) { warned = true; setTimeout(() => alert(t.nosave)); } return false; }
  },
  removed(k) { try { localStorage.removeItem(SAVE + k); } catch { /* storage is off */ } },
};

async function boot() {
  // the list of the code files is written by tools/build_web.py: their number changes from version to version
  const list = await fetch('parts.json', { cache: 'no-cache' });
  if (!list.ok) throw new Error(`parts.json: ${list.status}`);
  const names = [HOST, 'tools/font_widths.lua', ...await list.json()];
  const files = await Promise.all(names.map(async n => {
    for (let left = 3; ; left--) {
      try {
        const r = await fetch(n, { cache: 'no-cache' });
        if (!r.ok) throw new Error(`${n}: ${r.status}`);
        return [n, new Uint8Array(await r.arrayBuffer())];
      } catch (e) {
        if (!left) throw e;
        await new Promise(go => setTimeout(go, 400 * (4 - left)));
      }
    }
  }));
  const src = new TextDecoder().decode(files[1][1]);
  widths = src.slice(src.indexOf('return')).split('},{').map(part => Object.fromEntries([...part.matchAll(/\[(\d+)\]=(\d+)/g)].map(m => [m[1], +m[2]])));

  const factory = new wasmoon.LuaFactory(WASM);
  for (const [n, body] of files) await factory.mountFile('/' + n, body);
  await factory.mountFile('/sd/.keep', '');
  if (!storage.all().some(([k]) => k === LANG)) await factory.mountFile('/sd/' + LANG, first);
  for (const [k, v] of storage.all()) await factory.mountFile('/sd/' + k, unpack(v));
  const lua = await factory.createEngine();
  lua.global.set('L17WEB', { saved: storage.saved, removed: storage.removed });
  await lua.doFile('/' + HOST);
  handle = lua.global.get('L17handle');
  send('DRAW');
  if (handle) note('');
}

const point = e => {
  const r = cv.getBoundingClientRect();
  return [Math.round((e.clientX - r.left) * 480 / r.width), Math.round((e.clientY - r.top) * 800 / r.height)];
};
let down = null;
cv.addEventListener('pointerdown', e => { if (e.isPrimary && e.button === 0) { down = point(e); cv.setPointerCapture(e.pointerId); } });
cv.addEventListener('pointercancel', () => { down = null; });
cv.addEventListener('pointerup', e => {
  if (!down) return;
  const [x1, y1] = down, [x2, y2] = point(e);
  down = null;
  send(Math.abs(x2 - x1) + Math.abs(y2 - y1) > 30 ? `DRAG ${x1} ${y1} ${x2} ${y2}` : `CLICK ${x2} ${y2}`);
});
document.addEventListener('keydown', e => {
  const cmd = { ArrowUp: 'KEY up', ArrowLeft: 'KEY up', ArrowDown: 'KEY down', ArrowRight: 'KEY down', Escape: 'BACK' }[e.key];
  if (cmd) { e.preventDefault(); send(cmd); }
});
for (const b of document.querySelectorAll('[data-cmd]')) b.addEventListener('click', () => send(b.dataset.cmd));
$('note').addEventListener('click', () => { if (closed) send('DRAW'); });
$('shot').addEventListener('click', () => {
  const a = document.createElement('a');
  a.href = cv.toDataURL('image/png');
  a.download = 'life17.png';
  a.click();
});
$('wipe').addEventListener('click', () => {
  if (!confirm(t.sure)) return;
  wiping = true;
  for (const [k] of storage.all()) storage.removed(k);
  location.reload();
});
// The reader tells the game when it is closed; a tab that goes to the background is the same for us
document.addEventListener('visibilitychange', () => { if (document.hidden && handle && !wiping) { try { handle('LEAVE'); } catch (e) { console.error(e); } } });

// A tab can stay open for days and keep an old game with its old bugs: look for a newer one on every return to it
const version = async () => {
  try { return (await (await fetch(MANIFEST, { cache: 'no-cache' })).json()).version; } catch { return null; } // no network
};
const loaded = version();
let checked = 0;
async function check() {
  if (document.hidden || Date.now() - checked < 60000) return;
  checked = Date.now();
  const mine = await loaded, now = await version();
  if (!mine || !now || mine === now || $('fresh')) return;
  const bar = document.createElement('button'); // made here: the page itself may come from the cache and know nothing of it
  bar.id = 'fresh';
  bar.textContent = t.fresh;
  bar.style.cssText = `position:fixed;top:0;left:0;right:0;z-index:9;padding:14px;border:0;background:${INK};color:${PAPER};font:inherit;cursor:pointer`;
  bar.addEventListener('click', () => location.reload()); // leaving the page writes the life down
  document.body.append(bar);
}
document.addEventListener('visibilitychange', check);
window.addEventListener('focus', check);
setInterval(check, 600000);

boot().catch(e => { console.error(e); note(t.broken + (e.message || e)); });
