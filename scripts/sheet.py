import json,re
o=json.load(open('/tmp/w2514b/s/rows.json'))
H=r'[\u05d0-\u05ea]'
files={}
for x in o:
    p=x['p']
    if p not in files: files[p]=open('/tmp/w2514b/lib/'+p,encoding='utf-8',newline='').read().split('\n')
    L=files[p][x['ln']-1]
    occ=[m.start() for m in re.finditer(r'(?<!'+H+')'+re.escape(x['w'])+r'(?!'+H+')',L)]
    ctx=x['ctx'].strip('«»').strip('…')
    pre=ctx.split('['+x['w']+']',1)[0] if '['+x['w']+']' in ctx else None
    cands=[q for q in occ if pre is not None and L[:q].endswith(pre[-20:])]
    pos=occ[0] if len(occ)==1 else (cands[0] if len(cands)==1 else None)
    x['pos']=pos
json.dump(o,open('/tmp/w2514b/s/rows.json','w'),ensure_ascii=False)
amb=[x['i'] for x in o if x['pos'] is None]; print('ambiguous',amb)
