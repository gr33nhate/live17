"""Lua 5.5 on the reader does not compile an assignment to the first variable of a `for` loop; Lua 5.4 of the tests does."""
OPEN, CLOSE = {"function", "if", "do", "repeat"}, {"end", "until"}


def const_loop_errors(code, token):
    toks = [(m.lastgroup, m.group(0), m.start()) for m in token.finditer(code) if m.lastgroup not in ("comment", "space")]
    text = [t[1] for t in toks]
    bad, scopes, i = [], [], 0   # a scope: {name: True for a loop variable, False for a plain local that hides it}
    waiting = None
    n = len(toks)
    par = 0
    while i < n:
        s = text[i]
        if toks[i][0] == "name" or toks[i][0] == "op":
            if s in "([{":
                par += 1
            elif s in ")]}":
                par -= 1
            if s == "for":
                j, waiting = i + 1, {}
                while text[j] not in ("=", "in"):
                    if text[j] != ",":
                        waiting[text[j]] = not waiting  # only the first one is read-only
                    j += 1
                i = j
            elif s in OPEN:
                scope = waiting if s == "do" and waiting is not None else {}
                if s == "do":
                    waiting = None
                if s == "function":
                    j = i + 1
                    while text[j] != "(":
                        j += 1
                    while text[j] != ")":
                        if toks[j][0] == "name":
                            scope[text[j]] = False
                        j += 1
                scopes.append(scope)
            elif s in ("else", "elseif") and scopes:
                scopes[-1] = {}
            elif s in CLOSE and scopes:
                scopes.pop()
            elif s == "local" and scopes:
                j = i + 1
                if text[j] == "function":
                    scopes[-1][text[j + 1]] = False
                else:
                    while toks[j][0] == "name" and text[j] not in OPEN:
                        scopes[-1][text[j]] = False
                        if text[j + 1] != ",":
                            break
                        j += 2
                    i = j
            elif toks[i][0] == "name" and text[i - 1] not in (".", ":", "::", "goto") and i + 1 < n:
                # an assignment list: name {, name} =, at the start of a statement
                j = i + 1
                if text[j] == "=" and not (par and text[i - 1] in ("{", ",", ";")):
                    for sc in reversed(scopes):
                        if s in sc:
                            if sc[s]:
                                bad.append((code.count("\n", 0, toks[i][2]) + 1, s))
                            break
                elif text[j] == "," and not par:
                    k = i
                    names = []
                    while k + 1 < n and toks[k][0] == "name":
                        names.append(k)
                        if text[k + 1] != ",":
                            break
                        k += 2
                    if text[k + 1] == "=" and text[i - 1] != ",":
                        for q in names:
                            for sc in reversed(scopes):
                                if text[q] in sc:
                                    if sc[text[q]]:
                                        bad.append((code.count("\n", 0, toks[q][2]) + 1, text[q]))
                                    break
        i += 1
    return bad
