import re, sys, collections
sys.argv = ['', 'base8458.tsv', 'qa8437.tsv']
exec(open('cmp_mine.py').read().split("dev, br = ")[0])
dev, br = load('base8458.tsv'), load('qa8437.tsv')
SEC = {'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
def norm(s): return re.sub(r'[\"\'״׳]', '', s)
STOP = {'על','דף','מסכת','פרק','סי','עא','עב','סימן'}
def judge(q, row):
    if row is None: return 'none'
    title = norm(row[0]); qn = norm(q).replace('.', ' ').replace(':', ' ').split()
    sec = [SEC[w] for w in qn if w in SEC]
    full = [v for v in SEC.values() if v in norm(q)]
    secs = sec + full
    if not secs: return '?'
    if not any(s in title for s in secs): return 'wrong'
    words = [w for w in qn if w not in SEC and w not in STOP and not any(w in s.split() for s in secs) and len(w) > 1]
    if not words: return 'right'
    name = words[0]
    tw = title.split()
    ok = any(t == name or t == 'ה' + name or name == 'ה' + t or t.startswith(name) for t in tw)
    return 'right' if ok else 'wrong'
trans = collections.Counter(); bad = []
for q in dev:
    a = dev[q]['rows'][0] if dev[q]['rows'] else None
    b = br[q]['rows'][0] if br[q]['rows'] else None
    ja, jb = judge(q, a), judge(q, b)
    if a == b: continue
    trans[(ja, jb)] += 1
    if ja == 'right' and jb != 'right': bad.append((q, a, b))
for k, v in sorted(trans.items(), key=lambda x: -x[1]): print(k, v)
print('right -> not right:')
for q, a, b in bad: print(' ', q, '|', a, '|', b)
print('--- none->wrong / wrong->wrong')
for q in dev:
    a = dev[q]['rows'][0] if dev[q]['rows'] else None
    b = br[q]['rows'][0] if br[q]['rows'] else None
    if a == b: continue
    ja, jb = judge(q, a), judge(q, b)
    if jb == 'wrong' and ja in ('none', 'wrong'): print(' ', ja, '>', jb, '|', q, '|', a, '|', b)
print('--- (a) lost: dev book containing every query word + full tractate, missing in branch')
def contains_all(q, title):
    t = norm(title); qn = norm(q).replace('.', ' ').split()
    secs = [SEC[w] for w in qn if w in SEC] + [v for v in SEC.values() if v in norm(q)]
    if not secs or not any(s in t for s in secs): return False
    words = [w for w in qn if w not in SEC and w not in STOP and not any(w in s.split() for s in secs) and len(w) > 1 and not re.fullmatch(r'[א-ת]{1,3}', w) or (w in ('רש','רן','ריף') )]
    tw = t.split()
    return all(any(x == w or x == 'ה' + w or w == 'ה' + x for x in tw) for w in words)
n = 0
for q in dev:
    A = list(dict.fromkeys(r[0] for r in dev[q]['rows'])); B = set(r[0] for r in br[q]['rows'])
    for t in A:
        if t not in B and contains_all(q, t):
            n += 1; print(' ', q, '|', t, '| dev n', dev[q]['n'], 'br n', br[q]['n'])
print('lost rows', n)
