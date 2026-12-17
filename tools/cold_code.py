"""Code that lies on the card until somebody calls it.

The memory of the reader holds the whole game, though most screens and small games sleep for weeks. The build takes the
big functions nobody calls at the start, on the map or while weeks go by (tools/hot.txt has the names of those that are
called) out of the parts, puts them into files of their own and leaves short stubs: App.cold in 00_core.lua reads a
function at the first call and lets it go when memory is needed.
"""
import re

BLOCK = {"function": 1, "do": 1, "then": 1, "repeat": 1, "end": -1, "until": -1, "elseif": -1}
OPEN, CLOSE = {"(", "{", "["}, {")", "}", "]"}


class Code:
    def __init__(self, code, token):
        self.code = code
        self.toks = [m for m in token.finditer(code) if m.lastgroup not in ("comment", "space")]
        self.word = [m.group(0) if m.lastgroup != "string" else "''" for m in self.toks]
        self.name = [m.lastgroup == "name" for m in self.toks]
        self.level = 1 if self.word[:1] == ["do"] else 0  # modules are wrapped in do ... end

    def scan(self):
        """names of the module with the number of declarations; functions of the top level; places of assignments."""
        w, names, funcs = self.word, {"App": 1}, []
        self.born = {"App": -1}  # a name is seen only below the place where it is declared
        depth, rnd, n, stack = 0, 0, 0, []
        while n < len(w):
            t = w[n]
            if self.name[n]:
                if t == "function":
                    head = [w[n - 1] if n else "", n]
                    stack.append((depth, rnd, n, head))
                    if depth == self.level and rnd == 0:
                        local = n > 0 and w[n - 1] == "local"
                        k = n + 1
                        while w[k] != "(":
                            k += 1
                        funcs.append({"local": local, "name": "".join(w[n + 1:k]), "from": n - 1 if local else n, "args": k, "head": n})
                        if local:
                            names[w[n + 1]] = names.get(w[n + 1], 0) + 1
                            self.born.setdefault(w[n + 1], n)
                d = BLOCK.get(t, 0)
                depth += d
                if d < 0 and stack and depth == stack[-1][0] and t == "end":
                    f = stack.pop()
                    if funcs and funcs[-1]["head"] == f[2]:
                        funcs[-1]["to"] = n
                if t == "local" and depth == self.level and rnd == 0 and w[n + 1] != "function":
                    k = n + 1
                    while True:
                        names[w[k]] = names.get(w[k], 0) + 1
                        self.born.setdefault(w[k], n)
                        k += 1
                        if w[k] == "<":
                            k += 3
                        if w[k] != ",":
                            break
                        k += 1
                    n = k
                    continue
            rnd += (t in OPEN) - (t in CLOSE)
            n += 1
        return names, funcs

    def used(self, a, b, names):
        """Names of the module read between two tokens; a field or a key of a table is not a name."""
        out, w, stack = set(), self.word, []
        for q in range(a, b + 1):
            t = w[q]
            if t in OPEN or t == "function":
                stack.append(t)
            elif t in CLOSE:
                while stack and stack[-1] not in OPEN:
                    stack.pop()
                if stack:
                    stack.pop()
            if self.name[q] and t in names and w[q - 1] not in (".", ":"):
                if w[q + 1] == "=" and w[q - 1] in ("{", ",", ";") and stack and stack[-1] == "{":
                    continue
                out.add(t)
        return out

    def written(self, names, funcs):
        """Names of the module that some function changes while the game runs (a local of the same name counts too)."""
        w, out = self.word, set()
        inside = []
        for f in funcs:
            inside.append((f["args"], f["to"], f["name"].split(".")[-1]))
        # functions inside tables (App.reg{...}) and calls of the top level
        depth, rnd, start = 0, 0, None
        spans, stack = [], []
        for n, t in enumerate(w):
            if self.name[n]:
                if t == "function":
                    key = w[n - 2] if n > 1 and w[n - 1] == "=" else w[n + 1]
                    stack.append((depth, n, key))
                depth += BLOCK.get(t, 0)
                if t == "end" and stack and depth == stack[-1][0]:
                    d, a, key = stack.pop()
                    if d == self.level:
                        spans.append((a, n, key))
        for a, b, key in spans:
            if key in ("reset", "setExtra"):
                continue  # a new life or a loaded one: everything read from the card is let go after it
            level = []
            for q in range(a, b):
                t = w[q]
                if t in OPEN or t == "function":
                    level.append(t)
                elif t in CLOSE:
                    while level and level[-1] not in OPEN:
                        level.pop()
                    if level:
                        level.pop()
                if not (self.name[q] and t in names and w[q - 1] not in (".", ":", "local", "function", "for")):
                    continue
                if level and level[-1] == "{":
                    continue
                k = q + 1
                while w[k] == "," and self.name[k + 1] and w[k + 2] in (",", "="):  # a, b = ...
                    k += 2
                if w[k] == "=" and not (w[q - 1] == "," and self.in_local(q)):
                    out.add(t)
                # x.y, name = ...: the name is not the first of the list
        return out

    def in_local(self, q):
        """Is this name a part of  local a, b, name = ... ?"""
        w = self.word
        while q > 0 and w[q - 1] == ",":
            q -= 2
            if not self.name[q]:
                return False
        return w[q - 1] in ("local", "for")


def candidates(code, token):
    c = Code(code, token)
    names, funcs = c.scan()
    written = c.written(names, funcs)
    seen = {}
    for f in funcs:
        seen[f["name"]] = seen.get(f["name"], 0) + 1
    out = []
    for f in funcs:
        a, b = c.toks[f["from"]].start(), c.toks[f["to"]].end()
        used = {u for u in c.used(f["args"], f["to"], names) if c.born[u] <= f["head"]}
        # a name declared twice means different things in different places
        bad = used & written or [u for u in used if names[u] > 1] or ":" in f["name"] or seen[f["name"]] > 1
        out.append({"name": f["name"], "from": a, "to": b, "used": sorted(used), "why": sorted(bad) if isinstance(bad, (set, list)) else bad,
                    "ok": not bad, "local": f["local"], "args": c.toks[f["args"]].start()})
    return out
