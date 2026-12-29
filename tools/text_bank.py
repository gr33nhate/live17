"""Move the texts of the game out of the code: the reader keeps every code file it has opened in memory until the
app is closed, and a text in a data file costs nothing until it is shown.

Two shapes hold texts, the same ones tools/lua_lang.py knows: L('русский', 'English') and the pair
{'русский', 'English'}, which reaches L() later. L('русский', 'English') becomes L(-n), where n is a line of ru.txt and en.txt: the number costs no memory of its own. A pair, and a text inside a longer argument of L(), becomes a mark of
four bytes instead, \\11 and three signs: the code measures and joins those before L() sees them. L() in 00_core.lua reads the line of the language in use; a number that was joined
to other text before L() saw it is found by its look, there and where a line is drawn. A text inside a longer
argument of L() gets a mark of its own, with the same line in both files."""
import re

ALPHA = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-"
MARK = "\x0b"  # not one of the bytes tools/lua_letters.py writes letters with
FIRST = "OK17"  # line 0: the game reads it to see that the reader of lines works
CYR = re.compile("[а-яёА-ЯЁ]")
LAT = re.compile("[A-Za-z]")
OPEN, CLOSE = {"(", "{", "["}, {")", "}", "]"}
ESC = {"n": "\n", "t": "\t", "r": "\r", "\\": "\\", "'": "'", '"': '"', "a": "\a", "b": "\b", "f": "\f", "v": "\v", "\n": "\n"}
MIN_SINGLE = 8  # a shorter piece of a joined text is cheaper where it is


def code_of(n, width=3):
    out = ""
    for _ in range(width):
        out = ALPHA[n % 64] + out
        n //= 64
    assert n == 0, "too many texts for the mark"
    return out


def value_of(lit):
    """The text a quoted Lua literal stands for; None for what is better left alone."""
    if lit[0] not in "'\"":
        return None
    body, out, i = lit[1:-1], [], 0
    while i < len(body):
        c = body[i]
        if c != "\\":
            out.append(c); i += 1; continue
        d = body[i + 1]
        if d in ESC:
            out.append(ESC[d]); i += 2
        elif d.isdigit():
            m = re.match(r"\d{1,3}", body[i + 1:])
            return None  # a byte by its number: the text is not plain
        else:
            return None
    s = "".join(out)
    if any(ch in s for ch in "\x01\x0b\r") or "\x00" in s:
        return None
    return s


def bank_texts(code, token_re, known=()):
    """-> the code with marks, the lines of ru.txt, the lines of en.txt. known: the lines (ru, en) that already have a number,
    from 1 on. They keep it, used or not: saves refer to texts by number."""
    toks = [(m.lastgroup, m.group(0)) for m in token_re.finditer(code)]
    real = [i for i, (k, _) in enumerate(toks) if k not in ("comment", "space")]
    text = [s for _, s in toks]
    ru, en, ids = [FIRST], [FIRST], {}
    drop = set()
    for a, b in known:
        ids[(a.replace("\x01", "\n"), b.replace("\x01", "\n"))] = len(ru)
        ru.append(a); en.append(b)

    def mark(a, b, plain=False):
        key = (a, b)
        if key not in ids:
            ids[key] = len(ru)
            ru.append(a.replace("\n", "\x01")); en.append(b.replace("\n", "\x01"))
        # a small number below zero sits inside the instruction itself: no memory of its own at all
        return str(-ids[key]) if plain else "'" + MARK + code_of(ids[key]) + "'"

    def is_str(n):
        return toks[real[n]][0] == "string"

    def close_of(n):
        depth = 0
        for k in range(n, len(real)):
            if not is_str(k):
                s = text[real[k]]
                depth += (s in OPEN) - (s in CLOSE)
                if depth == 0:
                    return k
        raise ValueError("unbalanced brackets")

    n = 0
    while n < len(real) - 3:
        s = text[real[n]]
        prev = text[real[n - 1]] if n else ""
        if s == "L" and text[real[n + 1]] == "(" and prev not in (".", ":", "function"):
            end = close_of(n + 1)
            if end == n + 5 and is_str(n + 2) and text[real[n + 3]] == "," and is_str(n + 4):
                a, b = value_of(text[real[n + 2]]), value_of(text[real[n + 4]])
                if a is not None and b is not None:
                    text[real[n + 2]] = mark(a, b, True)  # L(number): no string is kept for it at all
                    for i in range(real[n + 2] + 1, real[n + 4] + 1):
                        drop.add(i)
            else:
                depth = 0
                for k in range(n + 2, end):
                    if is_str(k):
                        v = value_of(text[real[k]])
                        nxt = text[real[k + 1]]
                        if depth == 0 and v is not None and len(v.encode("utf-8")) >= MIN_SINGLE and nxt not in (":", "[", "."):
                            text[real[k]] = mark(v, v)
                    else:
                        t = text[real[k]]
                        depth += (t in OPEN) - (t in CLOSE)
            n = end
        elif s == "{" and n + 4 < len(real) and is_str(n + 1) and text[real[n + 2]] == "," and is_str(n + 3) and text[real[n + 4]] == "}":
            a, b = text[real[n + 1]], text[real[n + 3]]
            if CYR.search(a) and LAT.search(b) and not CYR.search(b):
                va, vb = value_of(a), value_of(b)
                if va is not None and vb is not None:
                    # a mark, not a number: the code measures, cuts and joins these texts before L() sees them
                    text[real[n + 1]] = text[real[n + 3]] = mark(va, vb)
            n += 4
        n += 1
    out = "".join("" if i in drop else s for i, s in enumerate(text))
    return out, ru, en


def compact_offsets(at):
    """Eight line lengths per block with a 24-bit starting position."""
    parts = []
    for i, offset in enumerate(at[:-1]):
        if i % 8 == 0:
            parts.append(code_of(offset, 4))
        length = at[i+1] - offset
        if length >= 4096:
            raise ValueError(f"text line {i} exceeds the 12-bit length range")
        parts.append(code_of(length, 2))
    return "".join(parts)


def data_files(ru, en, *, compact=False, decks=None, more=None):
    """The lines and a single line of encoded offsets, including the final line. more: { language: its lines }, with the
    same numbers as ru and en."""
    files = {}
    sections = [("ru", ru), ("en", en), *(more or {}).items()]
    if decks is not None:
        sections.append(("decks", [FIRST, *decks]))
    for name, lines in sections:
        blob, at, off = bytearray(), [], 0
        for line in lines:
            assert "\n" not in line and "\r" not in line
            b = line.encode("utf-8") + b"\n"
            at.append(off); off += len(b); blob += b
        at.append(off)
        files[name + ".txt"] = bytes(blob)
        idx = compact_offsets(at) if compact else "".join(code_of(a, 4) for a in at)
        files[name + "idx.txt"] = (idx + "\n").encode("ascii")
    return files
