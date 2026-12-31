import json
from rapidfuzz.distance import Levenshtein
from rapidfuzz import process
vocab=open('/root/vocab/vocab.txt').read().split('\n')
var={}
for l in open('/root/vocab/variants.tsv'):
    k,v=l.rstrip('\n').split('\t'); var[k]=int(v)
MK=['\u05B0','\u05B1','\u05B2','\u05B3','\u05B4','\u05B5','\u05B6','\u05B7','\u05B8','\u05B9','\u05BB','\u05BC','\u05C1','\u05C2','\u0591','\u0596','\u05A5','\u05A3']
def forms(w,k):
    out=[];i=0
    while len(out)<k:
        a=MK[i%len(MK)]; b=MK[(i//len(MK))%len(MK)]; pos=(i//(len(MK)**2))%len(w)
        out.append(w[:1]+a+w[1:pos+1]+b+w[pos+1:]); i+=1
    return out
res={}
for q in ['ואם תאמר למה לא כתב כן','אמר רבי יוחנן משום רבי שמעון']:
    per=[]
    for w in q.split():
        r=[x[0] for x in process.extract(w, vocab, scorer=Levenshtein.distance, score_cutoff=2, limit=None)]
        terms=[]
        for x in r: terms.append(x); terms+=forms(x,var.get(x,0))
        per.append(terms)
    res[q]=per
    print(q,[len(p) for p in per])
json.dump(res,open('/root/vocab/lists.json','w'),ensure_ascii=False)
