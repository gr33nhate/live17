"""Checks a translation into a language of Latin letters against sim/texts.txt.

  python3 tools/lang_check.py es                     the whole of sim/es.txt (line n = text n)
  python3 tools/lang_check.py es part.txt 1 1380     lines "number<TAB>text" that must cover the texts 1..1380
  -q                                                 errors only

Errors break the game or show a foreign word, and the exit code is 1; warnings are for the eye."""
import collections, pathlib, re, sys, unicodedata

ROOT = pathlib.Path(__file__).resolve().parent.parent
MARK = re.compile(r'\{\$?[^{}|]+\}|%[a-z](?![a-z])')
MONEY = re.compile(r'(?<!\{)\$\d[\d.,]*\d|(?<!\{)\$\d')
YEAR = re.compile(r'\[(\d{4}):([^\[\]|]*)\|([^\[\]|]*)\]')
OTHER = re.compile(r'\{([^{}|]*)\|([^{}|]*)\}')
HERO = re.compile(r'<([^<>|]*)\|([^<>|]*)>')
# what must not be met in a language, and why; what is only worth a look
NEVER = {'es': [(r'\b(vosotros|vosotras|vuestr[oa]s?)\b', 'vosotros'), (r'(?!\w*s[ée]is\b)\b\w+[áé]is\b', 'vosotros'), (r'\b[Cc]og(er|e|en|í|ió|ieron|es|emos|iendo|ido)\b', 'coger'),
                (r'\b(a el|de el)\b(?! \w*[A-Z])', 'al, del'), (r'\bo/a\b|\w@|\b[Éé]l/ella', 'a sex shown with a stroke')],
         'pl': [(r'\b[Oo]na?/ona?\b|\w/[aey]\b|\w\([aey]\)', 'a sex shown with a stroke'), (r'\b(posiada|dokona|odnośnie)', 'officialese'),
                (r'(?i)\w*(szed|ą)ła[śm]?\b|\b\w*(sz|ę)łe[śm]\b|\b\w*ó\w?łe[śm]\b|\bszłeś\b', 'the stem of the other sex')],
         'vi': [(r'(?i)\b(anh|ông|bố|chú|cậu) ?/ ?(chị|bà|mẹ|cô)\b|\banh chị\b', 'a sex shown with a stroke'),
                (r'(?i)\w*(o[àáảãạèéẻẽẹ]|(?<!q)u[ỳýỷỹỵ])\b', 'the tone stands on the first vowel: hòa, thủy')]}
LOOK = {'es': [(r'\b(estás|eres|estabas|fuiste|quedas|quedaste|sientes|sentiste) (?:muy |tan |más |ya |casi )?\w+[ao]\b', 'the hero without a fork?')],
        'pl': [(r'\w(łeś|łaś)\b', 'the hero without a fork?'), (r'\bbędzie(sz|my|cie)? \w+(ł|ła|li|ły)\b', 'będziesz + infinitive'), (r'«[^»]*\b[Pp]an(i|ie|u|a|em|ią)?\b', 'pan or pani said to the hero?'),
               (r'(?i)\b(jesteś|byłeś|byłaś|czujesz się) (?:już |bardzo |tak |zbyt |jeszcze )?\w+[ya]\b', 'the hero without a fork?')],
        'vi': [(r'(?i)\bmột cách\b|\bcủa \S+ của\b|\b(sự|việc) \S+ (của|sự|việc)\b', 'translationese?'), (r'\d,\d', 'a decimal comma?'), (r'(?i)\b(má|heo|trái cây|xe lửa|xe hơi|muỗng|chén cơm)\b', 'a word of one region?')]}

CASES = ('pl',)


def bare(s):
    return HERO.sub('', OTHER.sub('', YEAR.sub('', s)))


def sexes(s):
    """the forks of the source that tell a man from a woman: {n дня|дней} is a plural"""
    return [m for m in OTHER.findall(s) if not re.match(r'[a-z\d] ', m[0])]


def check(lang, n, ru, en, to):
    bad, eye = [], []
    if '=1;' in en:  # the words by which a line of the diary finds its rubric, not a text
        return bad, eye
    if not to.strip():
        return (['empty'], []) if en.strip() else ([], [])
    if '\t' in to:
        bad.append('a tab')
    for form in (0, 1):  # a mark may stand inside a fork: then it must stand in both halves
        flat = lambda s: YEAR.sub(lambda m: m.group(2 + form), HERO.sub(lambda m: m.group(1 + form), OTHER.sub(lambda m: m.group(1 + form) if sexes(m.group(0)) else m.group(0), s)))
        one, two = collections.Counter(MARK.findall(flat(to))), collections.Counter(MARK.findall(flat(en)))
        # a language with cases may take the marks of the Russian line: {g} {v} {j} {u} are forms of a name
        if one != two and not (lang in CASES and one == collections.Counter(MARK.findall(flat(ru)))):
            bad.append('marks %s, not %s' % (sorted(one.elements()), sorted(two.elements())))
            break
    if set(MONEY.findall(to)) != set(MONEY.findall(en)):
        bad.append('money %s, not %s' % (MONEY.findall(to), MONEY.findall(en)))
    if bare(to).count('|') != bare(en).count('|'):
        bad.append('parts of a list')
    if [y for y, _, _ in YEAR.findall(to)] and {y for y, _, _ in YEAR.findall(to)} - {y for y, _, _ in YEAR.findall(ru + en)}:
        bad.append('a year that the source has not')
    if re.search(r'\[\d{4}:[^\]]*[<{][^\]]*\|', to) or re.search(r'[<{][^<>{}]*\[\d{4}:', to):
        bad.append('a fork and a year mark inside each other')
    if sexes(to) and not (sexes(ru) or sexes(en) or HERO.search(ru)):
        bad.append('a fork {|} where the game fills none')
    if re.search(r'[{}<>\[\]]', re.sub(MARK, '', bare(to))):
        bad.append('a broken bracket')
    for edge in (r'^ *', r' *$'):
        if len(re.search(edge, to).group()) != len(re.search(edge, en).group()):
            bad.append('edge spaces are not those of the English')
            break
    rest = re.sub(MARK, '', to).replace('\\n', ' ')
    if re.search('[\u0370-\u04ff\u3000-\u9fff]', rest):
        bad.append('foreign letters')
    if re.search('["“”„]', rest):
        bad.append('quotes: « » only')
    if rest.count('«') != rest.count('»') and en.count('"') % 2 == 0 and ru.count('«') == ru.count('»'):
        bad.append('« » not in pairs')
    if lang == 'pl':
        for a, b in HERO.findall(to) + OTHER.findall(to):
            if re.search(r'(łaś|łam|ła)$', a) and not re.search(r'(łaś|łam|ła)$', b):
                bad.append('a woman first: ' + a)
        if re.search('[^\x00-\x7fąćęłńóśźżĄĆĘŁŃÓŚŹŻ«»…—–·×−→←↑↓№°½‹›é]', to):
            eye.append('not a Polish letter')
    if lang == 'vi':
        if unicodedata.normalize('NFC', to) != to:
            bad.append('a mark apart from its letter (NFC)')
        if re.search('[^\x00-\x7fàáảãạăằắẳẵặâầấẩẫậèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ«»…—–·×−→←↑↓№°½‹›]', to.lower()):
            eye.append('not a Vietnamese letter')
        said = ' '.join(re.findall('«([^»]*)', to))
        if re.search(r'(?i)«[^»]*\b(вы|вас|вам|вами|ваш\w*)\b', ru) and re.search(r'(?i)\b(anh|chị|ông|bà|bạn)\b', HERO.sub('', said)):
            eye.append('said to the hero without a fork?')
    if lang == 'es':
        for a, b in ('¿?', '¡!'):
            if rest.count(a) != rest.count(b) and not (to.strip() == b):
                eye.append(a + b + ' not in pairs')
    for rule, why in NEVER.get(lang, []):
        m = re.search(rule, HERO.sub(' ', to)) or lang == 'pl' and (re.search(rule, HERO.sub(r'\1', OTHER.sub(r'\1', to))) or re.search(rule, HERO.sub(r'\2', OTHER.sub(r'\2', to))))
        if m:
            bad.append(why + ': ' + m.group())
    for rule, why in LOOK.get(lang, []):
        m = re.search(rule, HERO.sub('', to) if lang == 'pl' else to)
        if m:
            eye.append(why + ' ' + m.group())
    if to == en and len(re.findall('[A-Za-z]{3,}', rest)) > 1:
        eye.append('the same as the English')
    top = max(len(en), len(ru))
    if top <= 26 and len(bare(to)) > top * 5 // 4 + 3:
        eye.append('long for a label')
    if len(to.encode()) > 4000:
        bad.append('too long for the bank')
    return bad, eye


def main():
    args = [a for a in sys.argv[1:] if a != '-q']
    quiet = '-q' in sys.argv
    lang = args[0]
    rows = [l.rstrip('\n').split('\t') for l in open(ROOT / 'sim/texts.txt', encoding='utf8')]
    if len(args) > 1:
        lo, hi, got = int(args[2]), int(args[3]), {}
        for f in args[1].split(','):
            for l in open(f, encoding='utf8'):
                if l.strip():
                    n, _, t = l.rstrip('\n').partition('\t')
                    if n.isdigit():
                        if int(n) in got:
                            print(n, 'ERROR twice')
                        got[int(n)] = t
                    else:
                        print('ERROR not a line:', l[:60])
    else:
        lo, hi = 1, len(rows)
        got = dict(enumerate((l.rstrip('\n') for l in open(ROOT / f'sim/{lang}.txt', encoding='utf8')), 1))
    errors = eyes = 0
    for n in range(lo, min(hi, len(rows)) + 1):
        bad, eye = check(lang, n, *rows[n - 1], got.get(n, ''))
        errors += bool(bad)
        eyes += bool(eye)
        if bad:
            print(n, 'ERROR', '; '.join(bad), '|', got.get(n, '')[:110])
        if eye and not quiet:
            print(n, 'look', '; '.join(eye), '|', got.get(n, '')[:70], '|', rows[n - 1][1][:40])
    print('%d..%d: %d with errors, %d to look at' % (lo, hi, errors, eyes))
    return errors > 0


if __name__ == '__main__':
    sys.exit(main())
