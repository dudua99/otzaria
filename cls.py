import sys,collections,re
exec(open('/tmp/claude-0/-home-user-otzaria/3697901e-889f-5b2d-a7d0-d813418fed86/scratchpad/fv/cmp.py').read().split('a=load')[0])
a=load('/tmp/claude-0/-home-user-otzaria/3697901e-889f-5b2d-a7d0-d813418fed86/scratchpad/fv/dev.tsv'); b=load(sys.argv[1] if len(sys.argv)>1 else '/tmp/claude-0/-home-user-otzaria/3697901e-889f-5b2d-a7d0-d813418fed86/scratchpad/fv/branch.tsv')
secs={'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
cat=collections.Counter(); ex=collections.defaultdict(list)
for q in a:
    ra=a[q]['rows']; rb=b[q]['rows']
    if ra==rb and a[q]['n']==b[q]['n']: continue
    toks=[t.replace('"','') for t in q.split()]
    sec=[secs[t] for t in toks if t in secs]
    def ok(rows):
        return bool(rows) and any(rows[0][0].endswith(' '+s) for s in sec)
    da,db=ok(ra),ok(rb)
    if ra[:1]==rb[:1]: k='same-top'
    elif db and not da: k='better'
    elif da and not db: k='WORSE'
    else: k='other'
    cat[k]+=1; ex[k].append(q)
print(cat)
for k in ('WORSE','other'):
    for q in ex[k]:
        print(k,'|',q); print('  dev:',' || '.join(x[1] for x in a[q]['rows'][:2]),'n=',a[q]['n']); print('  fix:',' || '.join(x[1] for x in b[q]['rows'][:2]),'n=',b[q]['n'])
