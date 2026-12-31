from rapidfuzz.distance import Levenshtein
from rapidfuzz import process
vocab=open('/root/vocab/vocab.txt').read().split('\n')
qs=['אמר רבי יוחנן משום רבי שמעון','ואם תאמר למה לא כתב כן','מצות עשה שהזמן גרמא נשים פטורות','כל ישראל יש להם חלק לעולם','שמעון יוחנן אלעזר יהודה נחמיה זכריה']
for q in qs:
    counts=[]
    for w in q.split():
        r=process.extract(w, vocab, scorer=Levenshtein.distance, score_cutoff=2, limit=None)
        counts.append(len(r))
    print(q, counts, 'capped at 50,000:', [min(x,50000) for x in counts])
