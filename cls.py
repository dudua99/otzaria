import sys,collections
exec(open('cmp.py').read().split('a=load')[0])
a=load('dev.tsv'); b=load('branch.tsv')
secs={'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
def intent(q):
    toks=q.split()
    for i,t in enumerate(toks):
        tt=t.replace('"','')
        if t=='על' and i+1<len(toks):
            # full name or abbr after al
            rest=' '.join(toks[i+1:])
            for s in secs.values():
                if rest.startswith(s): return ' '.join(toks[:i]), s, rest[len(s):].strip()
            n=toks[i+1].replace('"','')
            if n in secs: return ' '.join(toks[:i]), secs[n], ' '.join(toks[i+2:])
        if i>0 and tt in secs and '"' in t:
            return ' '.join(toks[:i]), secs[tt], ' '.join(toks[i+1:])
    return None
cat=collections.Counter(); ex=collections.defaultdict(list)
for q in a:
    ra=a[q]['rows']; rb=b[q]['rows']
    if ra==rb and a[q]['n']==b[q]['n']: continue
    it=intent(q)
    def ok(rows):
        if not it or not rows: return False
        name,s,num=it
        t=rows[0][0]
        return t.startswith(name) and t.endswith(s)
    def page(rows):
        if not it or not rows: return False
        num=it[2].replace('דף','').replace('סימן','').strip()
        return bool(num) and num in rows[0][1]
    da,db=ok(ra),ok(rb)
    pa,pb=page(ra),page(rb)
    if not it: k='no-intent'
    elif db and not da: k='better'
    elif da and not db: k='WORSE'
    elif da and db:
        k='better-page' if pb and not pa else ('WORSE-page' if pa and not pb else 'same-book')
    else: k='other'
    cat[k]+=1; ex[k].append(q)
print(cat)
for k in sorted(ex):
    if k in ('better',): continue
    for q in ex[k]:
        print(k,'|',q); print('  dev:',' || '.join(x[1] for x in a[q]['rows'][:2]) or '(none)','n=',a[q]['n']); print('  fix:',' || '.join(x[1] for x in b[q]['rows'][:2]) or '(none)','n=',b[q]['n'])
