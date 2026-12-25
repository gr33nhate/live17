"""Code that lies on the card until it is called, and goes back when the memory is needed.

The studio (and the contract, section 1) promises an app 2 MB of memory; the whole code of LifeSim takes 2.5 MB.
`require` keeps every file it has run, except one that ends with an error: such a file is read again each time.
So a file of cold functions hands them over in Sim.ov and then fails on purpose (sim/src/01_cold.lua reads them).

A function can move when everything it takes from outside is a local of its module's top level:
  - a local that never changes after the module has run is passed by value (one getter per module and file);
  - a local that some function changes becomes a field of a table of the module, for everybody.
In its place stays  zCc(id) , a small closure that reads the file at the call.
"""
import re

BLOCK_END = {"end", "else", "elseif", "until", ""}
KEYWORDS = set("and break do else elseif end false for function goto if in local nil not or repeat return then true until while".split())
UNARY = {"not", "-", "#", "~"}
BINARY = {"+", "-", "*", "/", "//", "^", "%", "&", "~", "|", ">>", "<<", "..", "<", "<=", ">", ">=", "==", "~=", "and", "or"}


class Var:
    __slots__ = ("name", "func", "top", "refs", "changed", "decl_end", "box", "last")

    def __init__(self, name, func, top):
        self.name, self.func, self.top = name, func, top   # top: declared at the module's own level
        self.refs, self.changed, self.decl_end, self.box, self.last = [], False, None, None, True


class Func:
    __slots__ = ("parent", "start", "args", "end", "outer", "name", "form", "head", "in_loop", "key", "id")

    def __init__(self, parent, start):
        self.parent, self.start, self.outer = parent, start, set()
        self.args = self.end = self.key = self.id = None
        self.name, self.form, self.head, self.in_loop = "", "expr", start, False


class Module:
    """One module  do ... end : its functions and variables with every place they are used."""

    def __init__(self, code, token):
        self.code = code
        self.m = [m for m in token.finditer(code) if m.lastgroup not in ("comment", "space")]
        self.w = [m.group(0) if m.lastgroup != "string" else "''" for m in self.m] + [""]
        self.k = [m.lastgroup for m in self.m] + [""]
        self.p, self.funcs, self.vars, self.loops = 0, [], [], 0
        self.chunk = self.f = Func(None, 0)
        self.scopes = [{}]
        self.expect("do")
        self.scopes.append({})
        self.block()
        self.expect("end")
        if self.p != len(self.m):
            raise SystemExit("overlay: a module is not one do ... end block")
        self.words = {self.w[i] for i in range(len(self.m)) if self.k[i] == "name"}

    # the grammar of Lua, only as far as names and functions need it
    def peek(self): return self.w[self.p]

    def take(self):
        self.p += 1
        return self.w[self.p - 1]

    def expect(self, t):
        if self.take() != t:
            at = self.m[min(self.p - 1, len(self.m) - 1)].start()
            raise SystemExit(f"overlay: expected {t} near: {self.code[max(0, at - 60):at + 40]!r}")

    def declare(self, name):
        v = Var(name, self.f, self.f is self.chunk and len(self.scopes) == 2)
        old = self.scopes[-1].get(name)
        if old:
            old.last = False
        self.scopes[-1][name] = v
        self.vars.append(v)
        return v

    def use(self, i, write=False):
        for s in reversed(self.scopes):
            v = s.get(self.w[i])
            if v:
                v.refs.append(i)
                f = self.f
                while f is not v.func:
                    f.outer.add(v)
                    f = f.parent
                if write and self.f is not self.chunk:
                    v.changed = True
                return v

    def block(self):
        while self.peek() not in BLOCK_END:
            if self.statement():
                break

    def scoped(self):
        self.scopes.append({})
        self.block()
        self.scopes.pop()

    def statement(self):
        t = self.peek()
        if t == ";":
            self.p += 1
        elif t == "::":
            self.p += 3
        elif t == "goto":
            self.p += 2
        elif t == "break":
            self.p += 1
        elif t == "do":
            self.p += 1; self.scoped(); self.expect("end")
        elif t == "while":
            self.p += 1; self.loops += 1; self.expr(); self.expect("do"); self.scoped(); self.expect("end"); self.loops -= 1
        elif t == "repeat":
            self.p += 1; self.loops += 1
            self.scopes.append({}); self.block(); self.expect("until"); self.expr(); self.scopes.pop(); self.loops -= 1
        elif t == "if":
            self.p += 1; self.expr(); self.expect("then"); self.scoped()
            while self.peek() == "elseif":
                self.p += 1; self.expr(); self.expect("then"); self.scoped()
            if self.peek() == "else":
                self.p += 1; self.scoped()
            self.expect("end")
        elif t == "for":
            self.p += 1
            names = [self.take()]
            while self.peek() == ",":
                self.p += 1; names.append(self.take())
            if self.take() not in ("=", "in"):
                raise SystemExit("overlay: a strange for")
            self.exprs(); self.expect("do"); self.loops += 1
            self.scopes.append({})
            for n in names:
                self.declare(n)
            self.block(); self.scopes.pop(); self.expect("end"); self.loops -= 1
        elif t == "function":
            start = self.p
            self.p += 1
            first = self.p
            self.p += 1
            name, method = self.w[first], False
            while self.peek() in (".", ":"):
                method = self.take() == ":"
                name += "." + self.take()
            self.use(first, write=self.p == first + 1)
            self.body(start, name, "method" if method else "named")
        elif t == "local":
            start = self.p
            self.p += 1
            if self.peek() == "function":
                self.p += 1
                name = self.take()
                v = self.declare(name)
                self.body(start, name, "local")
                v.decl_end = self.p - 1
            else:
                names = []
                while True:
                    names.append(self.take())
                    if self.peek() == "<":
                        self.p += 3
                    if self.peek() != ",":
                        break
                    self.p += 1
                if self.peek() == "=":
                    self.p += 1
                    self.exprs(names[0] if len(names) == 1 else "")
                for n in names:
                    self.declare(n).decl_end = self.p - 1
        elif t == "return":
            self.p += 1
            if self.peek() not in BLOCK_END and self.peek() != ";":
                self.exprs()
            if self.peek() == ";":
                self.p += 1
            return True
        else:
            targets = [self.suffixed()]
            if self.peek() in ("=", ","):
                while self.peek() == ",":
                    self.p += 1; targets.append(self.suffixed())
                self.expect("=")
                for a, b in targets:
                    if b == a + 1 and self.k[a] == "name":
                        self.written(a)
                a, b = targets[0]
                self.exprs("".join(self.w[a:b]) if len(targets) == 1 and b - a < 8 else "")
        return False

    def written(self, i):
        for s in reversed(self.scopes):
            v = s.get(self.w[i])
            if v:
                if self.f is not self.chunk:
                    v.changed = True
                return

    def exprs(self, name=""):
        self.expr(name)
        while self.peek() == ",":
            self.p += 1; self.expr()

    def expr(self, name=""):
        while True:
            while self.peek() in UNARY:
                self.p += 1
            self.simple(name)
            if self.peek() not in BINARY:
                return
            self.p += 1

    def simple(self, name):
        t, k = self.peek(), self.k[self.p]
        if t == "function":
            self.p += 1
            self.body(self.p - 1, name, "expr")
        elif t == "{":
            self.table(name)
        elif t in ("nil", "true", "false", "...") or k in ("number", "string"):
            self.p += 1
            if k == "string" and self.peek() in (":", "."):
                raise SystemExit("overlay: a call on a bare string")
        else:
            self.suffixed()

    def table(self, name=""):
        self.expect("{")
        while self.peek() != "}":
            if self.peek() == "[":
                self.p += 1; self.expr(); self.expect("]"); self.expect("="); self.expr(name + "[]")
            elif self.k[self.p] == "name" and self.w[self.p + 1] == "=":
                key = self.take(); self.p += 1; self.expr(name + "." + key)
            else:
                self.expr(name + "[]")
            if self.peek() in (",", ";"):
                self.p += 1
        self.p += 1

    def suffixed(self):
        a = self.p
        if self.peek() == "(":
            self.p += 1; self.expr(); self.expect(")")
        else:
            if self.k[self.p] != "name" or self.peek() in KEYWORDS:
                self.expect("a name")
            self.use(self.p)
            self.p += 1
        while True:
            t = self.peek()
            if t == ".":
                self.p += 2
            elif t == "[":
                self.p += 1; self.expr(); self.expect("]")
            elif t == ":":
                self.p += 2
            elif t == "(":
                self.p += 1
                if self.peek() != ")":
                    self.exprs("()")
                self.expect(")")
            elif t == "{":
                self.table("()")
            elif self.k[self.p] == "string":
                self.p += 1
            else:
                return a, self.p

    def body(self, start, name, form):
        f = Func(self.f, start)
        f.name, f.form, f.in_loop, f.args = name, form, self.loops > 0, self.p
        self.funcs.append(f)
        self.f = f
        self.expect("(")
        self.scopes.append({"self": Var("self", f, False)} if form == "method" else {})
        while self.peek() != ")":
            n = self.take()
            if n not in (",", "..."):
                self.declare(n)
        self.p += 1
        self.block()
        self.expect("end")
        self.scopes.pop()
        f.end = self.p - 1
        self.f = f.parent

    def text(self, a, b, edits):
        """The code of the tokens a..b with the replacements {token: text} made."""
        out, at = [], self.m[a].start()
        for i in range(a, b + 1):
            if i in edits:
                out.append(self.code[at:self.m[i].start()]); out.append(edits[i]); at = self.m[i].end()
        out.append(self.code[at:self.m[b].end()])
        return "".join(out)

    def movable(self):
        """Functions of the module's level that can live in a file of their own, with a key that stays between builds."""
        seen, out = {}, []
        for f in self.funcs:
            if f.parent is not self.chunk:
                continue
            seen[f.name] = seen.get(f.name, 0) + 1
            f.key = f.name + ("" if seen[f.name] == 1 else f"#{seen[f.name]}")
            if all(v.top and v.last for v in f.outer):
                out.append(f)
        return out


def name_keys(sources, token):
    """The keys of every module by the names in the source: the packed code has short names that change with a build."""
    return [[f.key for f in Module(code, token).movable()] for code in sources]


def named(mod, keys):
    found = mod.movable()
    if len(found) != len(keys):
        raise SystemExit("overlay: the packed module has other functions than its source")
    for f, key in zip(found, keys):
        f.key = key
    return found


def size(mod, f):
    return mod.m[f.end].end() - mod.m[f.start].start()


def cuts(cold, files, goal):
    """The ordered functions in files of nearly the same size: a file is read whole, so a large one costs memory. A cut
    inside a group costs a little; inside the drawing of the map a lot: three files in turn would be read at every opening."""
    n, at = len(cold), [0]
    for c in cold:
        at.append(at[-1] + c[2])
    split = [0.0] * (n + 1)
    for i in range(1, n):
        g = cold[i][3]
        split[i] = 0.0 if g != cold[i - 1][3] or g == "~" else 1.0 if g == "map 1" else 0.002
    inf = float("inf")
    best, back = [0.0] + [inf] * n, []
    for _ in range(files):
        now, frm, lo = [inf] * (n + 1), [0] * (n + 1), 0
        for i in range(1, n + 1):
            while at[i] - at[lo] > goal * 1.06 or i - lo > 255:
                lo += 1
            for k in range(lo, i):
                if best[k] < inf:
                    d = (at[i] - at[k]) / goal - 1
                    c = best[k] + d * d + split[i]
                    if c < now[i]:
                        now[i], frm[i] = c, k
        best = now
        back.append(frm)
    if best[n] == inf:  # few or very large functions: no even way
        return [cold]
    bins, i = [], n
    for frm in reversed(back):
        bins.append(cold[frm[i]:i])
        i = frm[i]
    return bins[::-1]


def overlay(names, keys, modules, token, hot, first_file, files, least=48):
    """names, keys, modules: the source file names, name_keys() of them and their packed code; hot: {"module function": group}, the group
    "stay" is kept in memory and functions of one group lie together.
    Returns the modules with stubs, the texts of the cold files and a report line for every movable function."""
    parsed, cold, report = [], [], []
    for name, own, code in zip(names, keys, modules):
        if name in ("00_base.lua", "01_cold.lua", "99_boot.lua"):
            parsed.append(None)
            continue
        mod = Module(code, token)
        parsed.append(mod)
        for f in named(mod, own):
            n = size(mod, f)
            group = hot.get(f"{name} {f.key}", "~")
            stay = n < least or group == "stay"
            report.append((name, f.key, n, stay))
            if not stay:
                cold.append((len(parsed) - 1, f, n, group))
    # what is needed together is read at once; inside a group (and for code no run has called) neighbours stay together
    order = ["day", "hero", "map", "place", "deals", "journal"]
    cold.sort(key=lambda c: (c[3] == "~", order.index(c[3][:-2]) if c[3][:-2] in order else 99, c[3], c[0], c[1].start))
    total = sum(n for _, _, n, _ in cold)
    bins = cuts(cold, files, total / files)
    texts, tails, edits = [], {}, [dict() for _ in modules]
    boxes = {}
    for i, f, _, _ in cold:
        for v in f.outer:
            if v.changed:
                boxes.setdefault(i, {})[v] = None
    for i, mod in enumerate(parsed):
        if not mod:
            continue
        for n, v in enumerate(sorted(boxes.get(i, {}), key=lambda v: v.decl_end)):
            v.box = f"zZz.{v.name}{n}"
            for r in v.refs:
                edits[i][r] = v.box
    after = [dict() for _ in modules]
    for i, group in boxes.items():
        for v in group:
            after[i].setdefault(v.decl_end, []).append(f"{v.box}={v.name};")
    for b, items in enumerate(bins):
        parts, by_mod = [], {}
        for n, (i, f, _, _) in enumerate(items, 1):
            f.id = (first_file + b) * 256 + n
            by_mod.setdefault(i, []).append(f)
        for i, group in by_mod.items():
            mod = parsed[i]
            need = sorted({v.name for f in group for v in f.outer if not v.box})
            if any(v.box for f in group for v in f.outer):
                need.append("zZz")
            if len(need) > 180:
                raise SystemExit(f"overlay: {names[i]} gives {len(need)} names to one file")
            lines = []
            if need:
                key = (first_file + b) * 256 + i
                lines.append(f"local {','.join(need)}=Sim.coldEnv[{key}]()")
                tails.setdefault(i, []).append(f"Sim.coldEnv[{key}]=function()return {','.join(need)} end")
            for f in group:
                args = mod.text(f.args, f.end, edits[i])
                if f.form == "method":
                    args = "(self" + ("" if mod.w[f.args + 1] == ")" else ",") + args[1:]
                lines.append(f"zOo[{f.id % 256}]=function{args}")
            parts.append("do\n" + "\n".join(lines) + "\nend")
        texts.append("local zOo={}\n" + "\n".join(parts) + "\nSim.ov=zOo error('',0)\n")
    out = []
    for i, (code, mod) in enumerate(zip(modules, parsed)):
        if not mod:
            out.append(code); continue
        gone = sorted((f for j, f, _, _ in cold if j == i), key=lambda f: f.start)
        if not gone:
            out.append(code); continue
        if {"zZz", "zCc", "zOo"} & mod.words:
            raise SystemExit(f"overlay: {names[i]} uses a name of the overlay")
        res, at, t, nxt = [], mod.m[0].end(), 1, {f.start: f for f in gone}
        res.append("do local zCc,zZz=Sim.cold,{}\n")
        while t < len(mod.m) - 1:
            f = nxt.get(t)
            if f:
                res.append(mod.code[at:mod.m[t].start()])
                if f.form == "expr":
                    res.append(f"zCc({f.id})")
                elif f.form == "local":
                    res.append(f"local {f.name}=zCc({f.id});")
                else:
                    head = mod.text(t + 1, f.args - 1, edits[i]).replace(":", ".")
                    res.append(f"{head}=zCc({f.id});")
                t = f.end
                at = mod.m[t].end()
            elif t in edits[i]:
                res.append(mod.code[at:mod.m[t].start()]); res.append(edits[i][t]); at = mod.m[t].end()
            if t in after[i]:
                res.append(mod.code[at:mod.m[t].end()] if at < mod.m[t].end() else "")
                at = max(at, mod.m[t].end())
                res.append(" " + "".join(after[i][t]))
            t += 1
        res.append(mod.code[at:mod.m[-1].start()])
        res.append("\n" + "\n".join(tails.get(i, [])) + "\nend" + mod.code[mod.m[-1].end():])
        out.append("".join(res))
    return out, texts, report


def profile(names, keys, modules, token):
    """The same code with a counter at the head of every movable function: Sim.hits[key] (sim/tests/hot.lua)."""
    out = []
    for name, own, code in zip(names, keys, modules):
        if name in ("00_base.lua", "01_cold.lua", "99_boot.lua"):
            out.append(code); continue
        mod, res, at = Module(code, token), [], 0
        for f in sorted(named(mod, own), key=lambda f: f.start):
            i = f.args
            while mod.w[i] != ")":
                i += 1
            res.append(code[at:mod.m[i].end()]); at = mod.m[i].end()
            res.append(f" local zHh=Sim.hits zHh['{name} {f.key}']=(zHh['{name} {f.key}']or 0)+1 ")
        out.append("".join(res) + code[at:])
    return out
