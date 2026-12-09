import sqlite3, sys
q = '''select sb.title, tb.title, count(*) from link_anchor a join link k on k.id=a.linkId
       join book sb on sb.id=k.sourceBookId join book tb on tb.id=k.targetBookId group by 1,2'''
def load(p): return {(s, t): c for s, t, c in sqlite3.connect(p).execute(q)}
b, f = load(sys.argv[1]), load(sys.argv[2])
print('total anchors base', sum(b.values()), 'fix', sum(f.values()))
diff = sorted(((f.get(k, 0) - b.get(k, 0), k) for k in set(b) | set(f) if f.get(k, 0) != b.get(k, 0)), reverse=True)
print('pairs changed', len(diff))
for d, (s, t) in diff: print(f'{d:+7d}  base={b.get((s,t),0):6d} fix={f.get((s,t),0):6d}  {s} -> {t}')
