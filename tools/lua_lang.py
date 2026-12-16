"""Cut one of the two languages out of the bundle: the reader loads only the texts it shows.

Three shapes hold texts: L(russian, english), the pair {'русский', 'English'} and tables named *_EN.
Russian that is cut leaves `false` in its place, so that the English text keeps its number."""
import re

CYR = re.compile("[а-яёА-ЯЁ]")
LAT = re.compile("[A-Za-z]")
KEEP = {"ROOT_EN", "PREF_EN", "SUFF_EN", "TAIL_EN"}  # joined into town names, which saves hold in both languages
OPEN, CLOSE = {"(", "{", "["}, {")", "}", "]"}


def one_language(code, token_re, lang):
    ru = lang == "ru"
    toks = [(m.lastgroup, m.group(0)) for m in token_re.finditer(code)]
    real = [i for i, (k, _) in enumerate(toks) if k not in ("comment", "space")]
    text = [s for _, s in toks]
    drop = set()

    def is_str(n):
        return toks[real[n]][0] == "string"

    def close_of(n):
        depth = 0
        for k in range(n, len(real)):
            s = text[real[k]]
            if toks[real[k]][0] != "string":
                depth += (s in OPEN) - (s in CLOSE)
                if depth == 0:
                    return k
        raise ValueError("unbalanced brackets")

    put = {}

    def blank(a, b):  # tokens real[a]..real[b-1]
        if not ru:
            put[real[a]] = "false"
        for i in range(real[a], real[b - 1] + 1):
            drop.add(i)

    for n in range(len(real) - 3):
        s = text[real[n]]
        prev = text[real[n - 1]] if n else ""
        if s == "L" and text[real[n + 1]] == "(" and prev not in (".", ":", "function"):
            end = close_of(n + 1)
            depth, comma = 0, None
            for k in range(n + 2, end):
                t = text[real[k]]
                if toks[real[k]][0] == "string":
                    continue
                if t == "," and depth == 0:
                    comma = k
                    break
                depth += (t in OPEN) - (t in CLOSE)
            # only texts: an argument such as d[3] costs a few bytes and stays
            if comma and any(is_str(k) for k in (range(comma + 1, end) if ru else range(n + 2, comma))):
                blank(*((comma, end) if ru else (n + 2, comma)))
        elif s == "{" and n + 4 < len(real) and is_str(n + 1) and text[real[n + 2]] == "," and is_str(n + 3) and text[real[n + 4]] == "}":
            a, b = text[real[n + 1]], text[real[n + 3]]
            if CYR.search(a) and LAT.search(b) and not CYR.search(b):
                blank(*((n + 2, n + 4) if ru else (n + 1, n + 2)))
        elif ru and s.endswith("_EN") and s not in KEEP and prev in ("local", ",") and text[real[n + 1]] == "=" and text[real[n + 2]] == "{":
            blank(n + 3, close_of(n + 2))
    return "".join(put.get(i, "") if i in drop else s for i, s in enumerate(text))
