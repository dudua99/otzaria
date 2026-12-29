import collections,pickle
qs=[l.rstrip('\n') for l in open('queries.txt',encoding='utf-8') if l.strip()]
fam={}
for l in open('families.tsv',encoding='utf-8'):
    f,q=l.rstrip('\n').split('\t'); fam.setdefault(q,f)
def load(p):
    d=collections.defaultdict(list)
    for l in open(p,encoding='utf-8'):
        c=l.rstrip('\n').split('\t')
        if len(c)<4 or not c[0].isdigit() or c[2]=='N': continue
        d[int(c[0])].append((c[3],c[4] if len(c)>4 else '',c[5] if len(c)>5 else ''))
    return d
dv=load('full_dev.tsv'); br=load('full_br.tsv')
def F(q): return 'Z' if fam[q].startswith('Z') else fam[q]
changed=[i for i in range(len(qs)) if dv[i]!=br[i]]
cnt=collections.Counter(F(qs[i]) for i in changed); tot=collections.Counter(F(q) for q in qs)
print('changed',len(changed),'of',len(qs))
for f in sorted(tot): print(f,tot[f],'changed',cnt.get(f,0))
pickle.dump((qs,fam,dict(dv),dict(br),changed),open('cmp.pkl','wb'))
