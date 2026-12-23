import csv,re,json,collections,sys
rows=list(csv.reader(open('/tmp/w2514b/gist/suspected-ocr-errors.csv',encoding='utf-8-sig')))[1:]
skip={'שות ושב הכהן','חזון איש, חושן משפט נזיקין'}
H=r'[\u05d0-\u05ea]'
out=[]; files={}
for i,(b,ln,w,c,e,ctx,p) in enumerate(rows):
    if b in skip: continue
    if p not in files: files[p]=open('/tmp/w2514b/lib/'+p,encoding='utf-8',newline='').read().split('\n')
    L=files[p][int(ln)-1]
    occ=[m.start() for m in re.finditer(r'(?<!'+H+')'+re.escape(w)+r'(?!'+H+')',L)]
    diff=sum(1 for a,b2 in zip(w,c) if a!=b2) if len(w)==len(c) else 99
    pairs=[(a,b2) for a,b2 in zip(w,c) if a!=b2] if diff<99 else []
    out.append(dict(i=len(out)+1,book=b,ln=int(ln),w=w,c=c,e=e,ctx=ctx,p=p,occ=len(occ),diff=diff,pairs=pairs))
json.dump(out,open('/tmp/w2514b/s/rows.json','w'),ensure_ascii=False)
print(len(out), collections.Counter((o['occ'],o['diff']) for o in out))
print(collections.Counter(tuple(map(tuple,o['pairs'])) for o in out).most_common(12))
