import collections
def load(p):
    d=collections.OrderedDict()
    for l in open(p):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        q=f[1]; d.setdefault(q,{'rows':[],'n':None,'us':0})
        if f[2]=='N': d[q]['n']=f[3]; d[q]['us']=int(f[4] or 0)
        elif f[2] not in ('0',): d[q]['rows'].append((f[3],f[4]))
    return d
a=load('out-qabase.tsv'); b=load('out-qa.tsv')
exp=dict(l.rstrip('\n').split('\t') for l in open('exp.tsv'))
def rank(rows,t):
    for i,(ti,ref) in enumerate(rows):
        if ti==t: return i
    return 99
better=worse=same=0; W=[];B=[]
for q,e in exp.items():
    if not e or q not in a or q not in b: continue
    ra,rb=rank(a[q]['rows'],e),rank(b[q]['rows'],e)
    if a[q]['rows']==b[q]['rows']: continue
    if rb<ra: better+=1; B.append((q,ra,rb))
    elif rb>ra: worse+=1; W.append((q,ra,rb))
    else: same+=1
print('generated queries changed: better',better,'worse',worse,'same rank',same)
for w in W: print('WORSE',w, '| base:', a[w[0]]['rows'][:2], '| br:', b[w[0]]['rows'][:2])
import statistics
ta=[v['us'] for v in a.values()]; tb=[v['us'] for v in b.values()]
print('time median us base',statistics.median(ta),'branch',statistics.median(tb),'total s',sum(ta)/1e6,sum(tb)/1e6)
print('--- both miss expected, changed:')
for q,e in exp.items():
    if not e or a[q]['rows']==b[q]['rows']: continue
    if rank(a[q]['rows'],e)==99 and rank(b[q]['rows'],e)==99:
        print(q,'| exp',e,'| base:',[x[1][:60] for x in a[q]['rows'][:2]],'| br:',[x[1][:60] for x in b[q]['rows'][:2]])
