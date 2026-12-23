import sqlite3, collections
db = sqlite3.connect('/tmp/w/h/small.db')
def load(p):
    d = {}
    for l in open(p, encoding='utf-8'):
        if l.startswith('#'): continue
        a, s, c, lab = l.rstrip('\n').split('\t'); d[int(a)] = (int(s), int(c), lab)
    return d
b = load('/tmp/w/h/out_b.tsv'); n = load('/tmp/w/h/out_n.tsv')
rel = {a: (c, lab) for a, s, c, e, lab in db.execute('select * from released_anchor')}
print('base vs released: only base', sum(1 for k in b if k not in rel), 'only rel', sum(1 for k in rel if k not in b), 'diff pos', sum(1 for k in b if k in rel and (b[k][1], b[k][2]) != rel[k]))
info = {}
for lid, sb, tb, sl, tl in db.execute('select id, sourceBookId, targetBookId, sourceLineId, targetLineId from link'):
    info[lid] = (sb, tb, sl, tl)
title = dict(db.execute('select id,title from book'))
rows = []
cnt = collections.Counter()
for k in set(b) | set(n):
    kind = 'added' if k not in b else 'removed' if k not in n else ('moved' if b[k] != n[k] else None)
    if not kind: continue
    sb, tb, sl, tl = info[k]
    group = 'יכין' if title[tb].startswith('יכין') else title[tb]
    cnt[(group, kind)] += 1
    rows.append((group, kind, k, title[sb], b.get(k), n.get(k), tl))
for k, v in sorted(cnt.items()): print(k, v)
import pickle; pickle.dump(rows, open('/tmp/w/h/rows.pkl', 'wb'))
