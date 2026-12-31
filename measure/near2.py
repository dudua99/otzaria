from rapidfuzz.distance import Levenshtein
from rapidfuzz import process
vocab=open('/root/vocab/vocab.txt').read().split('\n')
var={}
for l in open('/root/vocab/variants.tsv'):
    k,v=l.rstrip('\n').split('\t'); var[k]=int(v)
qs=['אמר רבי יוחנן משום רבי שמעון','ואם תאמר למה לא כתב כן','מצות עשה שהזמן גרמא נשים פטורות','כל ישראל יש להם חלק לעולם','ויאמר משה אל העם לאמר זכור']
for q in qs:
    out=[]
    for w in q.split():
        r=process.extract(w, vocab, scorer=Levenshtein.distance, score_cutoff=2, limit=None)
        plain=len(r); raw=plain+sum(var.get(x[0],0) for x in r)
        out.append((plain,raw))
    print(q, 'plain', [p for p,_ in out], 'plain+marked', [r for _,r in out])
