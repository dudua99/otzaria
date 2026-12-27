import collections,re,random
def load(p):
    d=collections.defaultdict(list)
    for l in open(p):
        f=l.rstrip('\n').split('\t')
        if len(f)<6: continue
        if f[2] not in ('0','N','-1'): d[f[1]].append((f[3],f[4],f[5]))
    return d
dev=load('dev.tsv'); br=load(__import__('sys').argv[1])
tags={}
for l in open('tags.tsv'):
    t,q=l.rstrip('\n').split('\t',1); tags[q]=t
cls=collections.Counter(); ex=collections.defaultdict(list)
for q,t in tags.items():
    a=dev.get(q,[]); b=br.get(q,[])
    if a==b: continue
    if not a: cls[(t,'none->result')]+=1; ex['nr'].append((q,b[0]))
    elif not b: cls[(t,'result->none')]+=1; ex['rn'].append((q,a[0]))
    elif a[0]!=b[0]: cls[(t,'first changed')]+=1; ex['fc'].append((q,a[0],b[0]))
    else: cls[(t,'tail changed')]+=1; ex['tc'].append((q,a[:3],b[:3]))
print(cls)
for k in ('rn','fc','tc'):
    for e in ex[k]: print(k,e)
random.seed(1)
for e in random.sample(ex['nr'],25): print('nr',e)
import json; json.dump(ex,open('ex.json','w'),ensure_ascii=False)
