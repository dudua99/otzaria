# Text-evidence matcher: Meiri paragraph -> Bavli segment on the same daf. No neighbour inference.
import json,re,math,collections,sys
HEB_NUM={'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ל':30,'מ':40,'נ':50,'ס':60,'ע':70,'פ':80,'צ':90,'ק':100,'ר':200,'ש':300,'ת':400}
def gnum(s):
    s=re.sub(r'[^א-ת]','',s); return sum(HEB_NUM.get(ch,0) for ch in s)
def parse_ref(ref):
    # 'חולין, ב., א' / 'מאירי על חולין,  עד:, ג' -> (daf int, amud 'a'/'b', seg int)
    if not ref: return None
    p=[x.strip() for x in ref.split(',')]
    if len(p)<3: return None
    d=p[-2]
    if not d or d[-1] not in '.:': return None
    return (gnum(d[:-1]),'a' if d[-1]=='.' else 'b',gnum(p[-1]))
FINAL=str.maketrans('ךםןףץ','כמנפצ')
def norm_tokens(t):
    t=re.sub(r'<[^>]+>',' ',t)
    t=re.sub(r'[\u0591-\u05C7]','',t.replace('\u05BE',' '))
    t=re.sub(r'[^א-ת ]',' ',t).translate(FINAL)
    out=[]
    for w in t.split():
        if len(w)>2: w=w[0]+re.sub('[וי]','',w[1:-1])+w[-1]  # ktiv male/chaser
        out.append(w)
    return out
STOP=set(norm_tokens('של את על אל לא כי אם הוא היא זה זו או מה מן גם כל אין יש שלא ולא אבל אלא וכו כמו לו לה בו בה אמר רבי רב תנא תניא דאמר מאי היכי לן ליה הכא התם נמי ואי איכא ליכא דקאמר קא קמ'))
def build(t):
    gem={}; byday=collections.defaultdict(list)
    for l in t['gemara']:
        r=parse_ref(l['ref'])
        if not r: continue
        toks=norm_tokens(l['text']); gem[l['id']]=dict(r=r,toks=toks,ref=l['ref'],text=l['text'])
        byday[r[0]].append(l['id'])
    return gem,byday
def grams(toks,n): return set(tuple(toks[i:i+n]) for i in range(len(toks)-n+1))
def score_par(mtoks,gem,cands,df,N):
    res=[]
    m1=set(w for w in mtoks if w not in STOP and len(w)>1); m2=grams(mtoks,2); m3=grams(mtoks,3)
    opening=tuple(mtoks[:3])
    for g in cands:
        gt=gem[g]['toks']; g1=set(gt); g2=grams(gt,2); g3=grams(gt,3)
        s=sum(math.log(N/(1+df.get(w,0))) for w in m1&g1)*0.2
        s+=sum(1.0 for _ in m2&g2)+sum(2.0 for _ in m3&g3)
        if len(opening)==3 and opening in g3: s+=5
        res.append((s,g))
    res.sort(reverse=True)
    return res
def run(t,dfN=None):
    gem,byday=build(t)
    df=collections.Counter(); 
    for g in gem.values(): df.update(set(g['toks']))
    N=len(gem)
    out=[]
    for m in t['meiri']:
        r=parse_ref(m['ref'])
        if not r or 'הקדמה' in (m['ref'] or ''): continue
        cands=[g for g in byday.get(r[0],[]) if gem[g]['r'][1]==r[1]]  # same amud
        if not cands: continue
        sc=score_par(norm_tokens(m['text']),gem,cands,df,N)
        out.append(dict(mid=m['id'],mref=m['ref'],r=r,scores=sc[:3],linked=t['links'].get(str(m['id'])),ncand=len(cands)))
    return out,gem
