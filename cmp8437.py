import sys,collections,re
def norm(s):
    s=s.replace('״','"').replace('׳',"'")
    s=re.sub(r'[\"\'\u05b0-\u05c7]','',s)
    return s
def load(p):
    d={}
    for l in open(p):
        f=l.rstrip('\n').split('\t')
        if len(f)<4 or not f[0].isdigit(): continue
        q=f[1]; e=d.setdefault(q,{'rows':[],'n':None})
        if f[2]=='N': e['n']=int(f[3]); e['us']=int(f[4])
        elif f[2] not in ('0',) and f[3]!='ERROR': e['rows'].append((f[3],f[4]))
    return d
dev=load(sys.argv[1]); br=load(sys.argv[2])
qs=[l.rstrip('\n') for l in open(sys.argv[3]) if l.strip()]
sets=[l.split() for l in open(sys.argv[4])]
def setof(i):
    for n,a,b in sets:
        if int(a)<=i<int(b): return n
SEC={'בק':'בבא קמא','במ':'בבא מציעא','בב':'בבא בתרא','עז':'עבודה זרה','רה':'ראש השנה','מוק':'מועד קטן','אוח':'אורח חיים','יוד':'יורה דעה','אהע':'אבן העזר','חומ':'חושן משפט'}
SECW=None
STOP={'על','דף','עמוד','סימן','פרק','מסכת'}
UN='אבגדהוזחט';TE='יכלמנסעפצ';HU='קרשת'
def isnum(x):
    x=x.rstrip('.:')
    if x in ('טו','טז'): return True
    if not x or len(x)>4: return False
    place=4
    for c in x:
        p=1 if c in UN else 2 if c in TE else 3 if c in HU else None
        if p is None: return False
        if p>place or (p==place and p!=3): return False
        place=p
    return True
def qwords(q):
    w=[x for x in norm(q).split() if x not in STOP]
    sec=list(dict.fromkeys(SEC[x] for x in w if x in SEC))
    rest=[x for x in w if x not in SEC and not isnum(x)]
    return rest,sec
def tw(title): return norm(title).split()
SECW={w for v in SEC.values() for w in v.split()}
import sqlite3
_db=sqlite3.connect('file:/tmp/w/lib/seforim.db?mode=ro',uri=True)
_al=collections.defaultdict(set)
for t,a in _db.execute('select b.title,a.term from book b join book_acronym a on a.bookId=b.id'):
    for x in norm(a).split():
        if x not in SECW: _al[t].add(x)
def initials(ws):
    out=set()
    for i in range(len(ws)):
        for j in range(i+2,len(ws)+1):
            out.add(''.join(w[0] for w in ws[i:j]))
    return out
def contains_words(title,words,orig=None):
    t=tw(title); ini=initials(t); al=_al.get(orig or title,set())
    for x in words:
        if any(y==x or y=='ה'+x or y=='ו'+x or y=='ל'+x for y in t): continue
        if x in ini or x in al or 'ה'+x in al: continue
        return False
    return True
def strip_secs(title,secs):
    tj=' '+' '.join(tw(title))+' '
    for x in secs: tj=tj.replace(' '+x+' ',' ',1)
    return tj.strip()
def has_sec(title,secs):
    tj=' '+' '.join(tw(title))+' '
    return all(' '+s+' ' in tj for s in secs)
out=collections.defaultdict(list); stats=collections.Counter()
for i,q in enumerate(qs):
    s=setof(i); a=dev.get(q); b=br.get(q)
    if a is None or b is None: stats[s+':missing']+=1; continue
    stats[s+':n']+=1
    rest,secs=qwords(q)
    at=[t for t,_ in a['rows']]; bt=[t for t,_ in b['rows']]
    if a['rows']!=b['rows']: stats[s+':changed']+=1
    # (a) dev book containing all query words + full section names, missing in branch
    if secs:
        for t in dict.fromkeys(at):
            if contains_words(strip_secs(t,secs),rest,t) and has_sec(t,secs) and t not in bt:
                out['a'].append((s,q,t)); stats[s+':a']+=1
    # (b) new rows in branch whose title lacks a non-section query word
    aset=set(a['rows'])
    newbad=[(t,r) for t,r in b['rows'] if (t,r) not in aset and not contains_words(t,rest)]
    if newbad:
        out['b'].append((s,q,newbad[:3],len(newbad))); stats[s+':b']+=1
    # (c) top
    if a['rows'][:1]!=b['rows'][:1]:
        stats[s+':top']+=1
        def ok(rows):
            if not rows: return None
            t=rows[0][0]; return contains_words(t,rest) and (has_sec(t,secs) or any(norm(x) in norm(rows[0][1]) for x in secs) or not secs)
        oa,ob=ok(a['rows']),ok(b['rows'])
        kind=('right' if oa else 'wrong' if oa is False else 'none')+'->'+('right' if ob else 'wrong' if ob is False else 'none')
        stats[s+':top:'+kind]+=1
        out['c:'+kind].append((s,q,a['rows'][:1],b['rows'][:1]))
for k in sorted(stats): print(k,stats[k])
import json
with open(sys.argv[5],'w') as f:
    for k in sorted(out):
        f.write(f'### {k} ({len(out[k])})\n')
        for x in out[k]: f.write(json.dumps(x,ensure_ascii=False)+'\n')
