import sys,collections
def load(p):
    d=collections.OrderedDict()
    for l in open(p,encoding='utf8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4 or f[2]=='N': continue
        d.setdefault(f[1],[]).append(f"{f[3]} {f[4]}".strip().replace('עמודי ירושלים על תלמוד ירושלמי','עי"ר-ספר').replace('תלמוד ירושלמי','ירו'))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2]); n=int(sys.argv[3]) if len(sys.argv)>3 else 4
for q in a:
    if a[q]!=b.get(q):
        print('Q',q); print('  A:',' | '.join(a[q][:n])); print('  B:',' | '.join(b.get(q,[])[:n]))
