"""Makes data/big.txt of the font probe: 240 KB of lines from 20 to 1300 bytes, and prints where a few of them lie."""
import pathlib, random
random.seed(1)
words = 'เมือง คน บ้าน ทำงาน เงิน วันนี้ ฝนตก ข้าว ถนน หัวใจ'.split()
lines, size = [], 0
while size < 238000:
    s = ''.join(random.choice(words) for _ in range(random.randint(2, 80)))
    lines.append(s); size += len(s.encode()) + 1
off, at = [], 0
for s in lines:
    off.append(at); at += len(s.encode()) + 1
long = max(range(len(lines)), key=lambda i: len(lines[i].encode()))
short = min(range(len(lines) // 2, len(lines)), key=lambda i: len(lines[i].encode()))
pathlib.Path(__file__).with_name('data').joinpath('big.txt').write_text('\n'.join(lines) + '\n', encoding='utf-8', newline='\n')
print('AT = {' + ', '.join('{%d, %d}' % (off[i], len(lines[i].encode())) for i in (short, long, len(lines) - 1)) + '}')
