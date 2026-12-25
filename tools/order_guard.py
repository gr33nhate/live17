"""Saves point into the lists of the game by number: the kind of a building, a name, an incident that was seen. A record put
in the middle of a list, or taken out, would quietly turn one thing into another in every saved life. This module writes
down the order of the lists and tells when a record has moved. The words of a record may be edited freely, and new
records go to the end.

A list is a table of four or more records with texts, outside of functions or in S.data(...), and the kinds of 10_catalog."""
import hashlib, re

LEAST = 4
OPEN, CLOSE = {"(", "{", "["}, {")", "}", "]"}


def digest(s):
    return hashlib.sha1(re.sub(r"\s+", "", s).encode()).hexdigest()[:8]


def lists_of(code, token_re):
    """-> [(name, [hash of a record])] of one module, in the order of the code"""
    toks = [m.group(0) for m in token_re.finditer(code) if m.lastgroup not in ("comment", "space")]
    kinds = [m.lastgroup for m in token_re.finditer(code) if m.lastgroup not in ("comment", "space")]
    out, depth, stack = [], 0, []
    calls = []
    for i, t in enumerate(toks):
        if kinds[i] != "string":
            if t in ("function", "if", "do", "repeat"):
                depth += 1
            elif t in ("end", "until"):
                depth -= 1
        if t == "kind" and toks[i + 1] == "(" and kinds[i + 2] == "string":
            calls.append(digest(toks[i + 2]))
        if t != "{" or kinds[i] == "string":
            continue
        deck = i >= 4 and toks[i - 4:i] == ["S", ".", "data", "("]
        if not deck and (depth or toks[i - 1] != "="):
            continue
        name = "deck" if deck else toks[i - 2]
        records, start, level, text, k = [], i + 1, 0, False, i + 1
        while True:
            s = toks[k]
            quoted = kinds[k] == "string"
            text = text or quoted
            if not quoted and s in CLOSE and level == 0 or not quoted and s in (",", ";") and level == 0:
                part = toks[start:k]
                if part and not (len(part) > 1 and part[1] == "=") and part[0] != "[":
                    records.append(digest(" ".join(part)))
                start = k + 1
                if s in CLOSE:
                    break
            elif not quoted:
                level += (s in OPEN) - (s in CLOSE)
            k += 1
        if text and len(records) >= LEAST:
            out.append((name, records))
    if len(calls) >= LEAST:
        out.append(("kind()", calls))
    return out


def read(text):
    was = {}
    for line in text.splitlines():
        if line:
            file, name, records = line.split("\t")
            was.setdefault((file, name), []).append(records.split())
    return was


def write(now):
    return "".join(f"{file}\t{name}\t{' '.join(r)}\n" for (file, name), lists in sorted(now.items()) for r in lists)


def moved(was, now):
    """-> what is wrong with the lists of now, against those that saves already know"""
    bad = []
    for key, olds in was.items():
        free = [list(r) for r in now.get(key, [])]
        # the lists that did not change find each other first, then those that share the most records
        for old in sorted(olds, key=lambda r: r not in free):
            best = max(free, key=lambda r: (r == old, len(set(r) & set(old)), r[:1] == old[:1]), default=None)
            if best is None or best != old and not set(best) & set(old):
                bad.append(f"{key[0]} {key[1]}: a list of {len(old)} records is gone")
                continue
            free.remove(best)
            if len(best) < len(old):
                bad.append(f"{key[0]} {key[1]}: {len(old)} records became {len(best)}")
            for i, h in enumerate(old):
                if i < len(best) and best[i] != h and h in best and old.count(h) == best.count(h) == 1:
                    bad.append(f"{key[0]} {key[1]}: record {i + 1} of {len(old)} moved to place {best.index(h) + 1}")
                    break
    return bad
