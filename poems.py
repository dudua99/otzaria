import sys, re
path = sys.argv[1]
src = open(path, encoding='utf-8').read()
lines = src.split('\n')
SEP = '&nbsp;&nbsp;&nbsp;&nbsp;'

def group(start, count, label):
    quarters = lines[start:start + count]
    assert all(q.strip() and '<' not in q for q in quarters), label
    stanzas = []
    for k in range(0, count, 4):
        s = quarters[k:k + 4]
        assert re.search(r'[,.]$', s[3]), (label, k, s)
        assert not any(re.search(r'[,.]$', x) for x in s[:3]), (label, k, s)
        stanzas.append(SEP.join(s))
    return stanzas

# poem 1: right after <h2>סיום הספר</h2>, 64 lines, ends with 'סוד מלולי.'
h = [i for i, l in enumerate(lines) if l == '<h2>סיום הספר</h2>']
assert len(h) == 1
p1 = h[0] + 1
assert lines[p1 + 63] == 'סוד מלולי.' and lines[p1 + 64] == ''
# poem 2: 'הוי כל צמא' .. 'עלי שפרה,' (48 lines)
s2 = [i for i, l in enumerate(lines) if l == 'הוי כל צמא']
assert len(s2) == 1
p2 = s2[0]
assert lines[p2 + 47] == 'עלי שפרה,' and lines[p2 + 48] == ''
new1 = group(p1, 64, 'p1')
new2 = group(p2, 48, 'p2')
assert p1 < p2
out = lines[:p1] + new1 + lines[p1 + 64:p2] + new2 + lines[p2 + 48:]
open(path, 'w', encoding='utf-8', newline='').write('\n'.join(out))
print('poem1 file lines', p1 + 1, '-', p1 + 64, '->', len(new1), 'lines')
print('poem2 file lines', p2 + 1, '-', p2 + 48, '->', len(new2), 'lines')
print('total lines', len(lines), '->', len(out))
