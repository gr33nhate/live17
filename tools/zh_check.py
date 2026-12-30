"""Checks a Chinese translation against sim/texts.txt.

  python3 tools/zh_check.py                 the whole of sim/zh.txt (line n = text n)
  python3 tools/zh_check.py part.txt 1 1380 lines "number<TAB>text" that must cover the texts 1..1380

Errors break the game or show a foreign word, and the exit code is 1; warnings are for the eye."""
import re, sys, collections, pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
MARK = re.compile(r'\{\$?[^{}|]+\}|%[a-z]')
MONEY = re.compile(r'(?<!\{)\$\d[\d.,]*\d|(?<!\{)\$\d')
YEAR = re.compile(r'\[(\d{4}):([^\[\]|]*)\|([^\[\]|]*)\]')
FORK = re.compile(r'[{<]([^{}<>|]*)\|([^{}<>|]*)[}>]')
HAN = '\u3400-\u9fff'

def bare(s):
    return FORK.sub('', YEAR.sub('', s))

def check(n, ru, en, zh):
    bad, eye = [], []
    if '=1;' in en:  # the words by which a line of the diary finds its rubric, not a text
        return bad, eye
    if not zh.strip():
        return (['empty'], []) if en.strip() else ([], [])
    if collections.Counter(MARK.findall(bare(zh))) != collections.Counter(MARK.findall(bare(en))):
        bad.append('marks %s, not %s' % (MARK.findall(bare(zh)), MARK.findall(bare(en))))
    if set(MONEY.findall(zh)) != set(MONEY.findall(en)):
        bad.append('money %s, not %s' % (MONEY.findall(zh), MONEY.findall(en)))
    if bare(zh).count('|') != bare(en).count('|'):
        bad.append('parts of a list')
    for a, b in FORK.findall(zh):
        if {a, b} - {'他', '她', '他们', '她们', '先生', '女士', '父亲', '母亲', '爸爸', '妈妈', '儿子', '女儿', '丈夫', '妻子', '小伙子', '姑娘', '男', '女', '哥哥', '姐姐', '弟弟', '妹妹'}:
            eye.append('fork {%s|%s}' % (a, b))
    if {y for y, _, _ in YEAR.findall(zh)} - {y for y, _, _ in YEAR.findall(ru + en)}:
        bad.append('a year that the source has not')
    if re.search(r'[{}<>\[\]]', re.sub(MARK, '', bare(zh))):
        bad.append('a broken bracket')
    rest = re.sub(MARK, '', zh).replace('\\n', '')
    if re.search('[\u0400-\u04ff]', rest):
        bad.append('Cyrillic')
    if re.search('[A-Za-z]{2}', rest):
        eye.append('Latin: ' + ' '.join(re.findall('[A-Za-z]{2,}', rest))[:40])
    if re.search('[«»"]', rest):
        bad.append('quotes « » "')
    if re.search('[%s][,;:?!()]|[%s]\\.(?!\\d)' % (HAN, HAN), rest):
        bad.append('half-width punctuation')
    if re.search('[%s] +[%s]' % (HAN, HAN), rest):
        bad.append('a space between characters')
    if '\t' in zh:
        bad.append('a tab')
    if len(en) <= 24 and len(ru) <= 24 and 2 * len(zh.strip()) > max(len(en), len(ru)) + 4:
        eye.append('long for a label')
    if len(zh.encode()) > 4000:
        bad.append('too long for the bank')
    return bad, eye

def main():
    rows = [l.rstrip('\n').split('\t') for l in open(ROOT / 'sim/texts.txt', encoding='utf8')]
    if len(sys.argv) > 1:
        lo, hi = int(sys.argv[2]), int(sys.argv[3])
        got = {}
        for f in sys.argv[1].split(','):
            for l in open(f, encoding='utf8'):
                if l.strip():
                    n, _, t = l.rstrip('\n').partition('\t')
                    if n.isdigit():
                        if int(n) in got: print(n, 'ERROR twice')
                        got[int(n)] = t
                    else:
                        print('ERROR not a line:', l[:60])
    else:
        lo, hi = 1, len(rows)
        got = dict(enumerate((l.rstrip('\n') for l in open(ROOT / 'sim/zh.txt', encoding='utf8')), 1))
    errors = eyes = 0
    quiet = '-q' in sys.argv
    for n in range(lo, min(hi, len(rows)) + 1):
        bad, eye = check(n, *rows[n - 1], got.get(n, ''))
        errors += bool(bad); eyes += bool(eye)
        if bad: print(n, 'ERROR', '; '.join(bad), '|', got.get(n, '')[:90])
        if eye and not quiet: print(n, 'look', '; '.join(eye), '|', got.get(n, '')[:60], '|', rows[n - 1][1][:40])
    print('%d..%d: %d with errors, %d to look at' % (lo, hi, errors, eyes))
    return errors > 0

if __name__ == '__main__':
    sys.exit(main())
