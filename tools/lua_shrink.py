"""Give local variables short names. A renamed bundle must compile to the same byte code:
build.py compares both with `luac -s`, so a mistake here stops the build instead of reaching the reader."""
import itertools
import re

KEYWORDS = set("and break do else elseif end false for function goto if in local nil not or repeat return then true until while".split())
FIRST = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_"
REST = FIRST + "0123456789"


def short_names():
    for n in itertools.count(1):
        for head in FIRST:
            for tail in itertools.product(REST, repeat=n - 1):
                yield head + "".join(tail)


def shrink_locals(code: str, token, *, preserve=()) -> str:
    toks = [(m.lastgroup, m.group(0)) for m in token.finditer(code)]
    sig = [i for i, (k, _) in enumerate(toks) if k not in ("comment", "space")]
    text = [toks[i][1] for i in sig]
    kind = [toks[i][0] for i in sig]
    n = len(sig)

    # 1. which names are fields or labels, and not variables
    field, stack = [False] * n, []
    for i, s in enumerate(text):
        prev = text[i - 1] if i else ""
        nxt = text[i + 1] if i + 1 < n else ""
        if kind[i] == "op":
            if s in "{([":
                stack.append(s)
            elif s in "})]":
                stack.pop()
        elif kind[i] == "name":
            if s in KEYWORDS:
                if s in ("function", "if", "do", "repeat"):
                    stack.append(s)
                elif s in ("end", "until"):
                    stack.pop()
            elif prev in (".", ":", "::", "goto"):
                field[i] = True
            elif nxt == "=" and stack and stack[-1] == "{" and prev in ("{", ",", ";"):
                field[i] = True

    # 2. every name that is declared local somewhere
    declared = set()
    i = 0
    while i < n:
        s = text[i]
        if kind[i] == "name" and s in ("local", "for", "function"):
            j = i + 1
            if s == "local" and text[j] == "function":
                declared.add(text[j + 1])
                i += 1
                continue
            if s == "function":
                while text[j] != "(":
                    j += 1
                j += 1
            while kind[j] == "name" and text[j] not in KEYWORDS or text[j] == ",":
                if text[j] != ",":
                    declared.add(text[j])
                j += 1
        i += 1

    # 3. the most used names get the shortest replacements
    declared.difference_update(preserve)
    uses, taken = {}, set(KEYWORDS) | {"io", "os"} | set(preserve)
    for i in range(n):
        if kind[i] == "name" and not field[i] and text[i] not in KEYWORDS:
            if text[i] in declared:
                uses[text[i]] = uses.get(text[i], 0) + 1
            else:
                taken.add(text[i])
    names = (x for x in short_names() if x not in taken)
    new = {old: next(names) for old in sorted(uses, key=lambda k: (-uses[k], k))}
    for i in range(n):
        if kind[i] == "name" and not field[i] and text[i] in new:
            toks[sig[i]] = ("name", new[text[i]])
    return "".join(s for _, s in toks)
