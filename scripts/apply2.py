import json,re,sys,random
sys.path.insert(0,'/tmp/w2514'); import decisions; DOUBT=getattr(decisions,sys.argv[3]); NAMES=getattr(decisions,sys.argv[4]) if sys.argv[4]!='-' else {}
F=sys.argv[1]
raw=open(F,encoding='utf-8',newline='').read()
lines=raw.split('\n')
o=json.load(open(sys.argv[2]))
H=r'[\u05d0-\u05ea]'
edits={}  # (ln)->list of (start,w,c)
for x in o:
    L=lines[x['ln']-1]
    pat=r'(?<!'+H+')'+re.escape(x['w'])+r'(?!'+H+')'
    occ=[m.start() for m in re.finditer(pat,L)]
    # locate via context: text before [w] in ctx
    ctx=x['ctx'].strip('«»').strip('…')
    pre,post=ctx.split('['+x['w']+']',1) if '['+x['w']+']' in ctx else (None,None)
    cands=[p for p in occ if pre is not None and L[:p].endswith(pre[-25:]) ]
    if len(occ)==1: pos=occ[0]
    elif len(cands)==1: pos=cands[0]
    else: print('AMBIG',x['i'],len(occ),len(cands)); continue
    x['pos']=pos
    dec='accept'
    if x['i'] in DOUBT: dec='doubt'
    if x['i'] in NAMES: dec='name'
    x['dec']=dec
    if dec=='accept': edits.setdefault(x['ln'],[]).append((pos,x['w'],x['c']))
# check uniqueness of positions
from collections import Counter
pc=Counter((x['ln'],x['pos']) for x in o if 'pos' in x); assert max(pc.values())==1, [k for k,v in pc.items() if v>1]
for ln,es in edits.items():
    L=lines[ln-1]
    for pos,w,c in sorted(es,reverse=True):
        assert L[pos:pos+len(w)]==w; L=L[:pos]+c+L[pos+len(w):]
    lines[ln-1]=L
open(F,'w',encoding='utf-8',newline='').write('\n'.join(lines))
json.dump(o,open(sys.argv[2].replace('.json','_dec.json'),'w'),ensure_ascii=False)
print(Counter(x.get('dec') for x in o), sum(len(v) for v in edits.values()))
