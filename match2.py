import json,re,math,collections
from match import parse_ref,FINAL
def norm_tokens(t):
    t=re.sub(r'<[^>]+>',' ',t)
    t=re.sub(r'[\u0591-\u05C7]','',t.replace('\u05BE',' '))
    t=re.sub('[״"\'׳]','',t)
    t=re.sub(r'[^א-ת ]',' ',t).translate(FINAL)
    out=[]
    for w in t.split():
        if len(w)>2: w=w[0]+re.sub('[וי]','',w[1:-1])+w[-1]
        out.append(w)
    return out
def build(t):
    gem={}; byamud=collections.defaultdict(list)
    for l in t['gemara']:
        r=parse_ref(l['ref'])
        if not r: continue
        gem[l['id']]=dict(r=r,toks=norm_tokens(l['text']),ref=l['ref'],text=l['text'])
        byamud[r[:2]].append(l['id'])
    return gem,byamud
def tri(toks,n=3): return [tuple(toks[i:i+n]) for i in range(len(toks)-n+1)]
def run(t,mode='first'):
    gem,byamud=build(t)
    out=[]
    for m in t['meiri']:
        r=parse_ref(m['ref'])
        if not r or 'הקדמה' in (m['ref'] or ''): continue
        cands=byamud.get(r[:2],[])
        if not cands: continue
        mt=norm_tokens(m['text']); mpos={}
        for i,g in enumerate(tri(mt)): mpos.setdefault(g,i)
        sc=[]
        for g in cands:
            gt=tri(gem[g]['toks']); 
            hits=[mpos[x] for x in set(gt) if x in mpos]
            n=len(hits); cov=n/max(1,len(set(gt)))
            first=min(hits) if hits else 10**6
            sc.append(dict(g=g,n=n,cov=cov,first=first))
        out.append(dict(mid=m['id'],mref=m['ref'],r=r,sc=sc,linked=t['links'].get(str(m['id'])),mlen=len(mt)))
    return out,gem
def predict(o,minn=3):
    # segment whose quoted material starts earliest in the Meiri paragraph, among segments with >=minn shared trigrams
    good=[s for s in o['sc'] if s['n']>=minn]
    if not good: return None
    good.sort(key=lambda s:(s['first'],-s['n']))
    return good
