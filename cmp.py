import sys,re,collections
def load(p):
    d=collections.OrderedDict()
    for line in open(p,encoding='utf-8'):
        f=line.rstrip('\n').split('\t')
        if len(f)<4: continue
        q=f[1]; e=d.setdefault(q,{'rows':[],'n':0,'us':0})
        if f[2]=='N': e['n']=int(f[3]); e['us']=int(f[4])
        elif f[2] not in ('0','-1'): e['rows'].append((f[3],f[4]))
    return d
TR=['ברכות','שבת','עירובין','פסחים','שקלים','יומא','סוכה','ביצה','ראש השנה','תענית','מגילה','מועד קטן','חגיגה','יבמות','כתובות','נדרים','נזיר','סוטה','גיטין','קידושין','בבא קמא','בבא מציעא','בבא בתרא','סנהדרין','מכות','שבועות','עבודה זרה','הוריות','זבחים','מנחות','חולין','בכורות','ערכין','תמורה','כריתות','מעילה','תמיד','נדה','אורח חיים','יורה דעה','אבן העזר','חושן משפט']
SEC={'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
def norm(s): return re.sub(r'["\'״׳]','',s)
def qsecs(q):
    n=norm(q); w=n.replace('.',' ').replace(':',' ').split()
    s={SEC[x] for x in w if x in SEC}
    s|={t for t in TR if re.search(r'(^| )'+t+r'( |$)',n)}
    return s
def rsecs(text):
    n=norm(text)
    return {t for t in TR if re.search(r'(^|[ ,])'+t+r'($|[ ,])',n)}
if __name__=='__main__':
    dev,br=load(sys.argv[1]),load(sys.argv[2])
    cls={l.split('\t')[0]:l.rstrip('\n').split('\t')[1] for l in open(sys.argv[3],encoding='utf-8')} if len(sys.argv)>3 else {}
    foreign=[];other=[];lost=[];top=collections.Counter();nchg=0
    for q in dev:
        if q not in br: print('MISSING',q); continue
        D=dev[q]['rows'];B=br[q]['rows']
        if D!=B: nchg+=1
        Ds=set(D); qs=qsecs(q)
        for r in B:
            if r in Ds: continue
            rs=rsecs(r[0]+' '+r[1])
            if rs and not (rs & qs): foreign.append((cls.get(q,''),q,r,sorted(qs)))
            elif not rs: other.append((cls.get(q,''),q,r))
        Bt={r[0] for r in B}
        for r in D:
            if r[0] not in Bt and (rsecs(r[0]) & qs):
                lost.append((cls.get(q,''),q,r[0]))
        a=D[0] if D else None;b=B[0] if B else None
        if a!=b:
            ja='none' if a is None else ('ok' if rsecs(a[0]+' '+a[1])&qs else 'foreign' if rsecs(a[0]+' '+a[1]) else '?')
            jb='none' if b is None else ('ok' if rsecs(b[0]+' '+b[1])&qs else 'foreign' if rsecs(b[0]+' '+b[1]) else '?')
            top[(ja,jb)]+=1
    print('queries',len(dev),'changed',nchg)
    print('NEW rows naming ANOTHER tractate/section:',len(foreign),'in',len({f[1] for f in foreign}),'queries')
    for f in foreign: print('  F',f[0],'|',f[1],'|',f[2][0],'|',f[2][1],'| q:',','.join(f[3]))
    print('NEW rows naming no tractate:',len(other),'in',len({f[1] for f in other}),'queries')
    for f in other[:400]: print('  O',f[0],'|',f[1],'|',f[2][0],'|',f[2][1])
    print('LOST titles naming the query tractate:',len(lost))
    for f in lost: print('  L',f[0],'|',f[1],'|',f[2])
    print('top-1 transitions:',dict(top))
    import statistics
    print('median us dev',statistics.median(dev[q]['us'] for q in dev),'br',statistics.median(br[q]['us'] for q in br if q in br))
