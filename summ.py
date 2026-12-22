import re,sys,statistics
def load(f):
    d={}
    for l in open(f):
        if not l.startswith('RAW'): continue
        m=dict(re.findall(r'(\w+)=(\S+)',l.replace('q=','q=').split(' n=')[0]))
        k=re.search(r'kind=(\S+) q=(.*?) counts=',l)
        key=(k.group(1),k.group(2))
        first=float(re.search(r'first=(\S+)',l).group(1)); done=float(re.search(r'done=(\S+)',l).group(1))
        hr=re.search(r'hlReady=(\S+)',l).group(1); hr=float(hr) if hr!='-' else None
        hl=float(re.search(r'hl100=(\S+)',l).group(1))
        d.setdefault(key,[]).append((first,done,hr,hl))
    return d
def med(v):
    v=[x for x in v if x is not None]
    return statistics.median(v) if v else None
import os
NAMES=os.environ.get('NAMES','dev,0.9.98.3,dev 2 cores').split(',')
files=sys.argv[1:]
ds=[load(f) for f in files]
keys=list(ds[0].keys())
def f(x): return '-' if x is None else f'{x:.0f}'
print('| kind | query | '+' | '.join(f'{n} first/done/hl' for n in NAMES[:len(files)])+' |')
print('|---|---|'+'---|'*len(files))
for k in keys:
    cells=[]
    for d in ds:
        v=d.get(k)
        if not v: cells.append('n/a'); continue
        cells.append(f"{f(med([x[0] for x in v]))} / {f(med([x[1] for x in v]))} / {f(med([x[2] for x in v]))}")
    print(f'| {k[0]} | {k[1]} | '+' | '.join(cells)+' |')
