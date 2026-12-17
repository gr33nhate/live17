"""One byte instead of two for the most frequent Russian letters in the texts of the bundle.

UTF-8 spends two bytes on every Cyrillic letter and the code section must stay under 512 KB, so the texts that
always pass through L() are written with bytes UTF-8 never uses. L() in 00_core.lua turns them back with App.let.
Only these shapes are packed: the arguments of L(...), and pairs {'русский', 'English'}, which go to L() later."""
import collections
import re

CYR = re.compile("[а-яёА-ЯЁ]")
LAT = re.compile("[A-Za-z]")
# control bytes (not \t \n \v \f \r, not 0, not 127) and the bytes that are invalid anywhere in UTF-8
SLOTS = [*range(1, 9), *range(14, 32), 0xC0, 0xC1, *range(0xF5, 0x100)]
OPEN, CLOSE = {"(", "{", "["}, {")", "}", "]"}
# Whole texts (not parts of a joined one) go further: after the mark MARK the Latin letters and signs below stand for the
# most frequent groups of Russian letters. A text that needs one of these signs itself is left as it is
MARK = "\x7f"
# the second half are first bytes of UTF-8 letters that the game never shows; as private-use characters until to_bytes()
WIDE = [*range(0xC3, 0xD0), *range(0xD2, 0xE0), 0xE0, 0xE1, *range(0xE3, 0xF5)]
WIDE_SET = set(WIDE)  # a text with a letter that starts with one of these bytes would be misread
CODES = "ABCDEFGHIJKLMNOPQRSTUVWXYZ~^@&*+=[]defhijopqrstuwyz" + "".join(chr(0xE000 + b) for b in WIDE)


def groups(texts, size):
    """Byte pair encoding: the groups worth a sign, and the texts rewritten with them."""
    words = [list(t) for t in texts]
    merged = []
    for code in CODES:
        count = collections.Counter()
        for w in words:
            last = None
            for a, b in zip(w, w[1:]):
                if (a, b) != last:
                    count[a, b] += size.get(a, 1) + size.get(b, 1) - 1
                    last = (a, b)
                else:
                    last = None
        if not count:
            break
        (a, b), _ = count.most_common(1)[0]
        merged.append((code, a, b))
        size[code] = 1
        for w in words:
            if a not in w:
                continue
            k, out = 0, []
            while k < len(w):
                if k + 1 < len(w) and w[k] == a and w[k + 1] == b:
                    out.append(code)
                    k += 2
                else:
                    out.append(w[k])
                    k += 1
            w[:] = out
    full = {}
    for code, a, b in merged:
        full[code] = full.get(a, a) + full.get(b, b)
    return full, ["".join(w) for w in words]


def pack_letters(code, token_re, ru_only=False, keep=None):
    """The code with packed texts; to_bytes() makes the final file of it.
    keep: a dict that carries the letter table from the first build to the next ones, so all builds pack the same way."""
    toks = [(m.lastgroup, m.group(0)) for m in token_re.finditer(code)]
    real = [i for i, (k, _) in enumerate(toks) if k not in ("comment", "space")]
    text = [s for _, s in toks]
    pick = set()
    for n in range(len(real) - 3):
        s, prev = text[real[n]], text[real[n - 1]] if n else ""
        if s == "L" and text[real[n + 1]] == "(" and prev not in (".", ":", "function"):
            depth = 0
            for k in range(n + 1, len(real)):
                kind, t = toks[real[k]]
                if kind == "string":
                    # only literals that are themselves part of the text: not arguments of inner calls
                    if depth == 1 and CYR.search(t):
                        pick.add(real[k])
                    continue
                depth += (t in OPEN) - (t in CLOSE)
                if depth == 0:
                    break
        elif s == "{" and n + 2 < len(real) and toks[real[n + 1]][0] == "string":
            a = text[real[n + 1]]
            if CYR.search(a):
                end = n + 4 if n + 4 < len(real) and text[real[n + 2]] == "," and toks[real[n + 3]][0] == "string" else n + 2
                second = text[real[n + 3]] if end == n + 4 else None
                if ru_only and end == n + 2 and text[real[end]] == "}":
                    pick.add(real[n + 1])
                elif text[real[end]] == "}" and second and LAT.search(second) and not CYR.search(second):
                    pick.add(real[n + 1])
    count = collections.Counter()
    for i in pick:
        for ch in text[i]:
            size = len(ch.encode("utf-8"))
            if size > 1:
                count[ch] += size - 1
    if keep is not None and 'best' in keep:
        best = keep['best']
    else:
        best = [c for c, _ in sorted(count.items(), key=lambda kv: (-kv[1], kv[0]))[:len(SLOTS)]]
        if keep is not None:
            keep['best'] = best
    # private-use characters stand in for the bytes until the other build steps are done
    table = {c: chr(0xE000 + SLOTS[i]) for i, c in enumerate(best)}
    rich, place = [], {real[n]: n for n in range(len(real))}
    for i in sorted(pick):
        n, body = place[i], text[i][1:-1]
        whole = text[real[n - 1]] in ("(", "{") and text[real[n + 1]] in (",", ")", "}")
        if whole and len(body) > 5 and "\\" not in body and not any(c in CODES or c.encode("utf-8")[0] in WIDE_SET for c in body):
            rich.append(i)
    size = {c: len(c.encode("utf-8")) for c in count}
    size.update({c: 1 for c in table})
    full, packed = groups([text[i][1:-1] for i in rich], size)
    for i, body in zip(rich, packed):
        if len(body) + 3 < len(text[i]) - 2:
            # a text from a pair may be joined to others before it is decoded, so its end is marked too
            text[i] = text[i][0] + MARK + body + (MARK if text[real[place[i] - 1]] == "{" else "") + text[i][-1]
    out = "".join("".join(table.get(ch, ch) for ch in s) if i in pick else s for i, s in enumerate(text))
    key = "let={" + ",".join(f"[{SLOTS[i]}]='{c}'" for i, c in enumerate(best)) + "},"
    if full:
        key += "grp={" + ",".join(f"['{c if c < '\x7f' else chr(92) + str(ord(c) - 0xE000)}']='{v}'" for c, v in full.items()) + "},"
    # the second line of the bundle opens the App table
    head, line, rest = out.split("\n", 2)
    return head + "\n" + line.replace("={", "={" + key, 1) + "\n" + rest


def to_bytes(code):
    out = bytearray()
    for part in re.split("([\ue000-\ue0ff]+)", code):
        out += bytes(ord(c) - 0xE000 for c in part) if part and 0xE000 <= ord(part[0]) <= 0xE0FF else part.encode("utf-8")
    return bytes(out)
