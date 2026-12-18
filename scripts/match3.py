import json,re,math,collections
from match import parse_ref,FINAL
PREF='והבלמשכד'
STOPW=None
def base_tokens(t):
    t=re.sub(r'<[^>]+>',' ',t)
    t=re.sub(r'[\u0591-\u05C7]','',t.replace('\u05BE',' '))
    t=re.sub('[״"\'׳]','',t)
    t=re.sub(r'[^א-ת ]',' ',t).translate(FINAL)
    return t.split()
def lem(w):
    # strip up to 2 prefix letters (keep >=3 letters), drop inner vav/yod (ktiv male/chaser)
    k=0
    while k<2 and len(w)>3 and w[0] in PREF: w=w[1:]; k+=1
    if len(w)>2: w=w[0]+re.sub('[וי]','',w[1:-1])+w[-1]
    return w
STOP=set(lem(w) for w in 'של את על אל לא כי אם הוא היא הם זה זו זהו או מה מן גם כל אין יש אבל אלא וכו כמו לו לה בו בה בהם אמר אמרו רבי רב תנא תניא מאי היכי לן ליה הכא התם נמי איכא ליכא קא קמ כאן אותו אותה שהוא שהיא היה הוי דהא הא אי מר דמר והא אף עוד אחר כך כן ואם שאם לפי כלומר פירוש כגון ר״ל רל שם לומר שאין שיש אינו אינה ומה אבל'.split())
def toks(t): return [x for x in (lem(w) for w in base_tokens(t)) if x not in STOP and len(x)>=2]
def build(t):
    gem={}; byamud=collections.defaultdict(list)
    for l in t['gemara']:
        r=parse_ref(l['ref'])
        if not r: continue
        gem[l['id']]=dict(r=r,toks=toks(l['text']),ref=l['ref'],text=l['text'])
        byamud[r[:2]].append(l['id'])
    return gem,byamud
def grams(ts,n): return [tuple(ts[i:i+n]) for i in range(len(ts)-n+1)]
def run(t):
    gem,byamud=build(t)
    out=[]
    for m in t['meiri']:
        r=parse_ref(m['ref'])
        if not r or 'הקדמה' in (m['ref'] or ''): continue
        cands=byamud.get(r[:2],[])
        if not cands: continue
        mt=toks(m['text']); mpos={}
        for i,g in enumerate(grams(mt,2)): mpos.setdefault(g,i)
        # bigram -> how many candidate segments on the amud contain it (discriminativeness)
        segg={g:set(grams(gem[g]['toks'],2)) for g in cands}
        cnt=collections.Counter(x for s in segg.values() for x in s)
        sc=[]
        for g in cands:
            hits=sorted((mpos[x],x) for x in segg[g] if x in mpos)
            uniq=[h for h in hits if cnt[h[1]]==1]
            sc.append(dict(g=g,n=len(hits),u=len(uniq),cov=len(hits)/max(1,len(segg[g])),first=hits[0][0] if hits else 10**6,ufirst=uniq[0][0] if uniq else 10**6))
        out.append(dict(mid=m['id'],mref=m['ref'],r=r,sc=sc,linked=t['links'].get(str(m['id'])),mlen=len(mt)))
    return out,gem
def best(o):
    good=[s for s in o['sc'] if s['u']>=1]
    if not good: return None,None
    good.sort(key=lambda s:(s['ufirst'],-s['u']))
    b=good[0]
    rivals=[s for s in good[1:] if s['ufirst']-b['ufirst']<8]
    return b,rivals
