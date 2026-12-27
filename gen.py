import sqlite3, re, random, collections
random.seed(4242)
db = sqlite3.connect('/root/db/seforim.db')
titles = {i: t for i, t in db.execute('select id,title from book')}
acr = collections.defaultdict(set)
for b, t in db.execute('select bookId, term from book_acronym'):
    acr[t].add(b)
def norm(s): return re.sub(r'[\u0591-\u05C7]', '', s).replace('"', '').replace('״','').replace("'", '').replace('׳','')
H = 'תשרק'; T = 'צפעסנמלכי'; U = 'טחזוהדגבא'
def valid(n):
    if n in ('טו', 'טז'): return True
    if n in ('יה', 'יו'): return False
    i = 0; s = n
    while s and s[0] == 'ת': s = s[1:]
    if s and s[0] in 'שרק': s = s[1:]
    if s.startswith('טו') or s.startswith('טז'): return len(s) == 2
    if s and s[0] in T: s = s[1:]
    if s and s[0] in U: s = s[1:]
    return s == '' and n != ''
names = collections.defaultdict(set)  # name -> book ids (titles + aliases)
for i, t in titles.items(): names[norm(t)].add(i)
for t, bs in acr.items(): names[norm(t)] |= bs
full = [norm(t) for t in titles.values()]
byfirst = collections.defaultdict(list)
for f in full: byfirst[f.split(' ')[0]].append(f)
qs = set()
for name in list(names):
    if not name.strip(): continue
    for f in byfirst[name.split(' ')[0]]:
        if not f.startswith(name + ' '): continue
        w = f[len(name)+1:].split(' ')[0]
        for L in range(1, min(4, len(w)) + 1):
            n = w[:L]
            if valid(n):
                qs.add(f'{name} {n}')
qs = sorted(qs)
random.shuffle(qs)
base = qs[:2500]
out = []
for q in base:
    out.append(q)
    r = random.random()
    if r < 0.35: out.append(q + '.')
    elif r < 0.7: out.append(q + ':')
# amud-order: books with daf/amud TOC headings and a swallowed numeral
print(len(qs), 'candidates', len(out), 'queries')
open('/root/qaw/q_mine.txt', 'w').write('\n'.join(out) + '\n')
