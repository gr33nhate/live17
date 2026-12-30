"""The reader has Lua 5.5 (docs, section 1): the first variable of a for loop cannot be assigned (the
second one can), and the file with such a line does not load. Lua 5.4 of the computer takes it, so the tests say nothing. assigned(code) gives the lines that do it.

  python3 tools/loop_vars.py sim/src/*.lua"""
import re, sys

LEX = re.compile(r'--\[(=*)\[.*?\]\1\]|--[^\n]*|\[(=*)\[.*?\]\2\]|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'|[A-Za-z_]\w*'
                 r'|0[xX][\da-fA-F.]+|\d[\w.]*|\.\.\.?|[=~<>]=|//|<<|>>|::|\S', re.S)


def assigned(code):
    toks = [(m.group(), m.start()) for m in LEX.finditer(code) if not m.group().startswith('--')]
    word = lambda i: toks[i][0] if 0 <= i < len(toks) else ''
    isname = lambda t: re.fullmatch(r'[A-Za-z_]\w*', t) is not None
    out, scopes, i, pending = [], [{}], 0, None
    while i < len(toks):
        t = word(i)
        if t == 'for':
            names, j = {}, i + 1
            while isname(word(j)) and word(j) != 'in':
                names[word(j)] = not names
                j += 1
                if word(j) == ',':
                    j += 1
            pending, i = names, j
            continue
        if t == 'while':
            pending = {}
        elif t == 'do':
            scopes.append(pending or {})
            pending = None
        elif t in ('if', 'repeat'):
            scopes.append({})
        elif t in ('else', 'elseif'):
            scopes[-1] = {}
        elif t in ('end', 'until'):
            scopes.pop()
        elif t == 'function':
            j = i + 1
            while word(j) != '(':
                j += 1
            args = {}
            while word(j) != ')':
                if isname(word(j)):
                    args[word(j)] = False
                j += 1
            scopes.append(args)
            i = j
        elif t == 'local' and word(i + 1) != 'function':
            j, names = i + 1, []
            while isname(word(j)):
                names.append(word(j))
                j += 1
                if word(j) == '<':
                    j += 3
                if word(j) != ',':
                    break
                j += 1
            for n in names:  # a little early for the values on the right, which cannot assign
                scopes[-1][n] = False
            i = j
            continue
        elif isname(t) and word(i - 1) not in ('.', ':', '::', 'goto'):
            # a target: a name before '=' or in a list of targets, not a key of a table
            j = i + 1
            while word(j) == ',' and isname(word(j + 1)):
                j += 2
            if word(j) == '=' and not table_key(toks, i):
                for s in reversed(scopes):
                    if t in s:
                        if s[t]:
                            out.append((code.count('\n', 0, toks[i][1]) + 1, t))
                        break
        i += 1
    return out


def table_key(toks, i):
    """inside { } the name before '=' is a key: the nearest open bracket is a brace with no function between"""
    depth, blocks = 0, 0
    for k in range(i - 1, max(-1, i - 4000), -1):
        t = toks[k][0]
        if t in ')}]':
            depth += 1
        elif t in '([{':
            if depth == 0:
                return t == '{' and blocks == 0
            depth -= 1
        elif depth == 0 and t == 'end':
            blocks -= 1
        elif depth == 0 and t in ('function', 'do', 'if'):
            blocks += 1
            if blocks > 0:
                return False
    return False


if __name__ == '__main__':
    bad = 0
    for f in sys.argv[1:]:
        for line, name in assigned(open(f, encoding='utf-8').read()):
            print(f'{f}:{line}: the loop variable {name} is assigned')
            bad += 1
    sys.exit(bad > 0)
