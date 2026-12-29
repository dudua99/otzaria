import sys, re
exec(open('cmp_mine.py').read().split("dev, br = ")[0])
dev, b = load(sys.argv[1]), load(sys.argv[2])
SEC = {'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
def norm(s): return re.sub(r'["\'״׳]', '', s)
right=other=0; samples=[]
for q in dev:
    s=set(b.get(q,{'rows':[]})['rows'])
    secs=[SEC[w] for w in norm(q).split() if w in SEC]
    for r in dev[q]['rows']:
        if r in s: continue
        if secs and any(x in norm(r[1]) for x in secs): right+=1; samples.append((q,r[1]))
        else: other+=1
print('lost rows naming the query tractate:', right, 'other:', other)
for q,r in samples[:40]: print('  ', q, '|', r)
