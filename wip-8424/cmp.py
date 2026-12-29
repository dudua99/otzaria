import sys,collections
def load(p):
    d=collections.OrderedDict(); t={}
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        q=f[1]
        if f[2]=='N': t[q]=int(f[4]) if f[4] else 0; continue
        d.setdefault(q,[]).append('\t'.join(f[2:7]))
    return d,t
b,tb=load(sys.argv[1]); a,ta=load(sys.argv[2])
ch=[q for q in b if b[q]!=a.get(q)]
print('queries',len(b),'changed',len(ch))
emp=[q for q in ch if b[q][0].startswith('0\t')]
print('changed that were empty before',len(emp))
for q in ch:
    print('##',q,'| before:',b[q][0].split('\t')[1] if b[q][0].startswith('0') else len(b[q]),'| after:',a[q][0].split('\t')[1] if a[q][0].startswith('0') else len(a[q]))
    if not b[q][0].startswith('0\t'):
        for x in b[q][:4]: print('   B',x)
    for x in a[q][:3]: print('   A',x)
import statistics
print('time median us before',statistics.median(tb.values()),'after',statistics.median(ta.values()))
print('time p95 before',sorted(tb.values())[int(len(tb)*.95)],'after',sorted(ta.values())[int(len(ta)*.95)])
print('max before',max(tb.values()),'after',max(ta.values()))
