from db import *
import json,re,collections,random
rows=json.load(open('multi.json'))
def strip(t): return re.sub(r'<[^>]+>','',t or '')
def norm(s): return re.sub(r'[^\u05d0-\u05ea ]','',s.replace('״','').replace('"','')).split()
def dh(t):
    m=re.search(r'<b>(.*?)</b>',t or '')
    if not m: return None
    w=[x for x in norm(strip(m.group(1))) if x not in('כו','וכו','כוליה','גו','וגו')]
    return w[:4] if w else None
def basetxt(he):
    r=c.execute("select id from line where heRef=? and bookId in (382,383,384,385)",(he,)).fetchone()
    return ' '.join(norm(strip(txt(r[0])))) if r else ''
def hit(words,base):
    if not words: return None
    s=' '.join(words[:3]) if len(words)>=3 else ' '.join(words)
    return s in base
st=collections.Counter(); samples=[]
for r in rows:
    flags=[x[4] for x in r['cands']]
    if flags.count(True)!=1: continue
    lid=c.execute("select id from line where bookId=? and lineIndex=?",(r['book'],r['li'])).fetchone()[0]
    t=txt(lid); w=dh(t)
    if not w: st['nodh']+=1; continue
    res=[(x[4],hit(w,basetxt(x[1]))) for x in r['cands']]
    good=[h for f,h in res if f][0]; bad=[h for f,h in res if not f]
    key=('chosen_has_dh' if good else 'chosen_no_dh')+'/'+('other_has_dh' if any(bad) else 'other_no_dh')
    st[key]+=1
    leafn=r['leaf']
    chosen=[x[1] for x in r['cands'] if x[4]][0]
    st['leaf_eq_itag' if leafn and chosen.split(',')[-1].strip()==leafn.replace('סעיף','').strip() else 'leaf_ne_itag']+=1
    samples.append((r['book'],r['li'],r['heRef'],' '.join(w),chosen,[x[1] for x in r['cands'] if not x[4]],key))
print(dict(st))
random.seed(8042); json.dump(random.sample(samples,60),open('sample60.json','w'),ensure_ascii=False)
json.dump(samples,open('itag_unique.json','w'),ensure_ascii=False)
