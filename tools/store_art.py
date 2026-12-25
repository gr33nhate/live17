#!/usr/bin/env python3
"""Draw the icons of the game from one emblem: mountains with snow, a road, firs and the sun, like an old engraving.

    .venv/bin/python tools/store_art.py      -> sim/art/*.png

app_icon_s 88x88 and app_icon_l 200x150 go into the package (pure black and white, corners left empty: the reader rounds the
tile and draws its border); store_icon 512x512 and store_cover 1200x675 are in colour and are uploaded in XTApp Studio."""
import math, pathlib
from PIL import Image, ImageDraw, ImageFont

OUT = pathlib.Path(__file__).resolve().parent.parent / "sim" / "art"
INK, PAPER, SUN, MIST, FIR = (28, 32, 38), (242, 233, 214), (198, 66, 40), (214, 200, 172), (30, 62, 56)


class Pen:
    """Draws in points of the emblem, four times as large as asked for"""
    K = 4

    def __init__(self, w, h, scale, ox, oy, paper, colour=True):
        self.im = Image.new("RGB", (w * self.K, h * self.K), paper)
        self.d, self.s, self.ox, self.oy, self.size = ImageDraw.Draw(self.im), scale * self.K, ox, oy, (w, h)
        self.colour, self.paper = colour, paper

    def at(self, p): return ((p[0] - self.ox) * self.s, (p[1] - self.oy) * self.s)
    def poly(self, pts, c): self.d.polygon([self.at(p) for p in pts], fill=c)
    def line(self, a, b, c, w): self.d.line([self.at(a), self.at(b)], fill=c, width=max(1, round(w * self.s)))
    def disc(self, x, y, r, c):
        (x0, y0), (x1, y1) = self.at((x - r, y - r)), self.at((x + r, y + r)); self.d.ellipse([x0, y0, x1, y1], fill=c)

    def done(self):
        im = self.im.resize(self.size, Image.LANCZOS)
        return im if self.colour else im.convert("L").point(lambda v: 255 if v > 127 else 0).convert("1")


def mount(p, top, left, right, base, snow, fine):
    """A peak: a body of ink, a cap of snow with a jagged foot, strokes of light down its left side"""
    x, y = top
    seam = 5 if fine else 7
    p.poly([(x, y - seam * 1.6), (right + seam * 1.8, base), (left - seam * 1.8, base)], p.paper)
    p.poly([(x, y), (right, base), (left, base)], INK if p.colour else (0, 0, 0))
    t = snow / (base - y)
    ax, bx, sy = x + (left - x) * t, x + (right - x) * t, y + snow
    w = bx - ax
    cap = [(x, y + 5), (bx - 4, sy - 2), (ax + w * .8, sy + 10), (ax + w * .62, sy - 6), (ax + w * .43, sy + 15), (ax + w * .24, sy - 3), (ax + 4, sy + 1)]
    p.poly(cap, p.paper)
    if fine:
        # the shaded side of the snow
        for k in range(1, 7):
            f = k / 7
            p.line((x + (bx - x) * f, y + 5 + snow * f), (x + (bx - x) * f * .72, y + 9 + snow * f * 1.02), INK, 1.3)
        # strokes along the lit slope
        for k in range(1, 15):
            f = t + (1 - t) * k / 15
            x0, y0 = x + (left - x) * f, y + (base - y) * f
            length = 15 + 17 * math.sin(k * 1.7) ** 2 + 26 * f
            p.line((x0 + 9, y0 + 2), (x0 + 9 + length, y0 + 2 + length * .5), MIST, 1.5)


def fir(p, x, base, h, body):
    for grow, c in ((h * .07, p.paper), (0, body)):
        p.poly([(x - h * .07 - grow, base - h * .12), (x + h * .07 + grow, base - h * .12), (x + h * .07 + grow, base + h * .1 + grow), (x - h * .07 - grow, base + h * .1 + grow)], c)
        for i in range(3):
            top, foot, half = base - h + i * h * .24, base - h * .5 + i * h * .22, h * (.2 + i * .09)
            p.poly([(x, top - grow * 1.6), (x + half + grow, foot + grow), (x - half - grow, foot + grow)], c)


def road(p, pts, c):
    for k, (dr, col) in enumerate(((0, c),)):
        for (x0, y0, w0), (x1, y1, w1) in zip(pts, pts[1:]):
            n = math.hypot(x1 - x0, y1 - y0); nx, ny = -(y1 - y0) / n, (x1 - x0) / n
            p.poly([(x0 + nx * w0 / 2, y0 + ny * w0 / 2), (x1 + nx * w1 / 2, y1 + ny * w1 / 2), (x1 - nx * w1 / 2, y1 - ny * w1 / 2), (x0 - nx * w0 / 2, y0 - ny * w0 / 2)], col)
            p.disc(x1, y1, w1 / 2, col)


def scene(p, fine, left=-80, right=480):
    ink, sun = (INK, SUN) if p.colour else ((0, 0, 0), (0, 0, 0))
    p.disc(300, 78, 34, sun)
    mount(p, (196, 48), 40, 352, 262, 62, fine)
    mount(p, (92, 118), -20, 204, 262, 44, fine)
    mount(p, (312, 122), 200, 430, 262, 44, fine)
    # the ground: a hill of ink that the road climbs
    p.poly([(left, 262), (60, 250), (200, 244), (340, 250), (right, 262), (right, 460), (left, 460)], ink)
    road(p, [(176, 470, 104), (252, 366, 56), (164, 312, 32), (226, 276, 17), (200, 250, 9)], p.paper)
    if fine:
        for y in range(286, 440, 13):  # furrows of the field
            for x in range(left, right, 46):
                dx = 9 * math.sin(y * .7 + x)
                if not 95 + (y - 286) * .1 < x + dx < 300: p.line((x + dx, y), (x + dx + 26, y + 1.5), (74, 80, 86), 1.5)
    # in black and white the firs are white on the dark hill: an outline breaks up in so few points
    if p.colour: trees = ((66, 316, 84), (112, 296, 58), (330, 318, 92), (288, 294, 56))
    else: trees = ((82, 322, 82), (316, 322, 92))
    for x, base, h in trees: fir(p, x, base, h, FIR if p.colour else p.paper)


def small(w, h, scale, ox, oy):
    p = Pen(w, h, scale, ox, oy, (255, 255, 255), colour=False); scene(p, False); return p.done()


def font(size, names):
    for n in names:
        try: return ImageFont.truetype(n, size, index=2 if n.endswith(".ttc") else 0)
        except OSError: pass
    raise SystemExit("no font for the cover: " + ", ".join(names))


def main():
    OUT.mkdir(exist_ok=True)
    small(88, 88, .2716, 38, 26).save(OUT / "app_icon_s.png", optimize=True)
    small(200, 150, .46, -20, 24).save(OUT / "app_icon_l.png", optimize=True)
    p = Pen(512, 512, 1.42, 18, 14, PAPER); scene(p, True); p.done().save(OUT / "store_icon.png", optimize=True)
    p = Pen(1200, 675, 1.72, -304, 8, PAPER)
    mount(p, (-150, 196), -290, -20, 262, 24, True); mount(p, (-262, 212), -370, -160, 262, 20, True)
    scene(p, True, -320, 480)
    for x, base, h in ((-250, 326, 82), (-206, 304, 56), (-20, 300, 62), (-66, 322, 80)): fir(p, x, base, h, FIR)
    im = p.done(); d = ImageDraw.Draw(im)
    serif = ["/System/Library/Fonts/Supplemental/Rockwell.ttc", "/System/Library/Fonts/Supplemental/Georgia Bold.ttf", "DejaVuSerif-Bold.ttf"]
    d.text((60, 50), "LIFE17", font=font(150, serif), fill=INK)
    d.text((66, 206), "Seventeen fates", font=font(38, serif), fill=SUN)
    d.text((66, 250), "and one ordinary life", font=font(38, serif), fill=SUN)
    im.save(OUT / "store_cover.png", optimize=True)


if __name__ == "__main__":
    main()
