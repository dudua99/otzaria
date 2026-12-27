import json,re,collections,random,sys
from texts import *
cand=json.load(open('/home/user/data/cand.json'))
W=re.compile(r'[\u05d0-\u05ea]+')
def words(s): return W.findall(s or '')
def dh(c):  # first words up to first period / dash
    m=re.split(r'[.:]| - |–', c, maxsplit=1)[0]
    return words(m)[:4]
def inv(ws, v):
    vw=set(words(v))
    return sum(1 for w in ws if w in vw and len(w)>1)
out=[]
st=collections.Counter()
for dep,base,homes,dt in cand:
    ct=clean(get(dep)); 
    if not ct: st['notext']+=1; out.append((dep,base,homes,dt,'notext')); continue
    bv=verse(base); hv=' '.join(verse(h) for h in homes)
    d=dh(ct)
    a=inv(d,bv); b=inv(d,hv)
    if not d: k='nodh'
    elif b>a: k='dh_home'
    elif a>b: k='dh_BLANK'
    elif a==0: k='dh_none'
    else: k='dh_both'
    st[k]+=1; out.append((dep,base,homes,dt,k))
print(dict(st))
json.dump(out,open('/home/user/data/ev.json','w'),ensure_ascii=False)
