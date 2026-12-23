import csv,re,sys,json,collections
book,F,out=sys.argv[1],sys.argv[2],sys.argv[3]
rows=[x for x in csv.reader(open('/tmp/w2514/gist/suspected-ocr-errors.csv',encoding='utf-8-sig'))][1:]
rows=[x for x in rows if x[0]==book]
lines=open(F,encoding='utf-8').read().split('\n')
H=r'[\u05d0-\u05ea]'
o=[]
for i,(b,ln,w,c,e,ctx,p) in enumerate(rows):
    ln=int(ln); L=lines[ln-1] if ln<=len(lines) else ''
    occ=[m.start() for m in re.finditer(r'(?<!'+H+')'+re.escape(w)+r'(?!'+H+')',L)]
    o.append(dict(i=i,ln=ln,w=w,c=c,e=e,occ=len(occ),ctx=ctx))
json.dump(o,open(out,'w'),ensure_ascii=False)
print(len(o),collections.Counter(x['occ'] for x in o), len(lines))
