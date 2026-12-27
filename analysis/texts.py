import json,os,re,glob
ROOT='/home/user/data/sx/json/Tanakh'
IDX={}
for p in glob.glob(ROOT+'/**/merged.json',recursive=True):
    IDX[os.path.basename(os.path.dirname(p))]=p
_cache={}
def book(title):
    if title not in _cache:
        p=IDX.get(title); _cache[title]=json.load(open(p))['text'] if p else None
    return _cache[title]
def get(ref):
    title,addr=ref.rsplit(' ',1)
    t=book(title)
    if t is None and ', ' in title:
        b,node=title.split(', ',1)
        t=book(b)
        for k in node.split(', '):
            t=t.get(k) if isinstance(t,dict) else None
    if isinstance(t,dict): t=t.get('')
    if t is None: return None
    parts=addr.split('-')[0].split(':')
    try:
        for x in parts: t=t[int(x)-1]
    except (IndexError,TypeError,ValueError,KeyError): return None
    if isinstance(t,list): t=' '.join(map(str,t))
    return t
TAG=re.compile(r'<[^>]+>'); NIK=re.compile(r'[\u0591-\u05C7]')
def clean(s): return re.sub(r'\s+',' ',NIK.sub('',TAG.sub(' ',(s or '').replace('\u05be',' ')))).strip()
def verse(ref):
    title,addr=ref.rsplit(' ',1)
    ch,v=addr.split(':'); a=v.split('-'); out=[]
    for i in range(int(a[0]),int(a[-1])+1): out.append(clean(get(f"{title} {ch}:{i}")))
    return ' '.join(x for x in out if x)
