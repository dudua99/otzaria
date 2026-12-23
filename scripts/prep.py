import csv,re,sys,json
rows=[x for x in csv.reader(open(sys.argv[1],encoding='utf-8-sig'))][1:]
rows=[x for x in rows if x[0]=='שות ושב הכהן']
lines=open(sys.argv[2],encoding='utf-8').read().split('\n')
out=[]
import collections
ev=collections.Counter(x[4] for x in rows); print(ev, file=sys.stderr)
for i,(b,ln,w,c,e,ctx,p) in enumerate(rows):
    ln=int(ln); L=lines[ln-1]
    # count occurrences as whole word
    pat=r'(?<![\u05d0-\u05ea])'+re.escape(w)+r'(?![\u05d0-\u05ea])'
    occ=[m.start() for m in re.finditer(pat,L)]
    diff=sum(1 for a,b2 in zip(w,c) if a!=b2) if len(w)==len(c) else 99
    out.append(dict(i=i,ln=ln,w=w,c=c,e=e,occ=len(occ),diff=diff,ctx=ctx))
json.dump(out,open(sys.argv[3],'w'),ensure_ascii=False)
print(len(out), collections.Counter((o['occ'],o['diff']) for o in out), file=sys.stderr)
