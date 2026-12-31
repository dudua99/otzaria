# usage: threads.py <run dir> -> CPU ms per thread name in [0,book] [book,reveal] [reveal,reveal+30s]
import json,sys,collections
d=sys.argv[1]
L=int(open(d+'/launch_epoch_ms').read()); p=json.load(open(d+'/probe.json')); tl=json.load(open(d+'/probe.json.timeline.json'))
rev=p['REVEAL']['epoch_ms']-L; main0=rev-tl['revealMs']; marks={m['name']:m['atMs'] for m in tl['marks']}
book=main0+marks['activeBookLoaded']
T=collections.defaultdict(dict); names={}
for line in open(d+'/threads.tsv').readlines()[1:]:
    e,tid,name,c=line.rstrip('\n').split('\t'); T[int(e)-L][tid]=int(c); names[tid]=name
times=sorted(T)
def at(t):
    b=times[0]
    for x in times:
        if x<=t: b=x
    return T[b]
def win(a,b):
    A=at(a);B=at(b);g=collections.Counter()
    for tid,c in B.items(): g[names[tid]]+=c-A.get(tid,0)
    return g
for label,(a,b) in {'launch->book':(0,book),'book->reveal':(book,rev),'reveal->+30s':(rev,rev+30000),'+30s->+45s':(rev+30000,rev+45000)}.items():
    g=win(a,b); print(f'{label} ({a}-{b} ms): total {sum(g.values())} ms:', ', '.join(f'{k}={v}' for k,v in g.most_common(12) if v))
