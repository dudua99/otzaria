import re,sys,json,collections,urllib.parse
EXP=sys.argv[1]; SIDECAR=sys.argv[2]; OUT=sys.argv[3]
files={"TES":"Kabbalah/Baal HaSulam/Talmud Eser HaSefirot/merged.json",
"KHC_OC":"Halakhah/Shulchan Arukh/Commentary/Kaf HaChayim/Kaf HaChayim on Shulchan Arukh, Orach Chayim/merged.json",
"KHC_YD":"Halakhah/Shulchan Arukh/Commentary/Kaf HaChayim/Kaf HaChayim on Shulchan Arukh, Yoreh De'ah/merged.json",
"TOS_BK":"Talmud/Bavli/Rishonim on Talmud/Tosafot/Seder Nezikin/Tosafot on Bava Kamma/merged.json",
"MAHARAL":"Jewish Thought/Acharonim/Maharal/Drashot Maharal/merged.json",
"MEY_AVOT":"Mishnah/Modern Commentary on Mishnah/Mishnat Eretz Yisrael/Seder Nezikin/Mishnat Eretz Yisrael on Pirkei Avot/merged.json"}
OPEN=re.compile(r'<a\b[^>]*>',re.I); DR=re.compile(r'\bdata-ref\s*=\s*"([^"]*)"',re.I); HR=re.compile(r'\bhref\s*=\s*"([^"]*)"',re.I)
TAIL=re.compile(r'\.((?:\d+[ab]?)(?:\.\d+[ab]?)*)$')
def from_href(h):
    h=h.strip()
    if not h.startswith('/') or h.startswith('//'): return None
    p=urllib.parse.unquote(h[1:].split('?')[0].split('#')[0]).replace('_',' ').strip()
    m=TAIL.search(p)
    if m and m.start()>0: p=p[:m.start()]+' '+m.group(1).replace('.',':')
    return p or None
def strings(o):
    if isinstance(o,str): yield o
    elif isinstance(o,dict):
        for x in o.values(): yield from strings(x)
    elif isinstance(o,list):
        for x in o: yield from strings(x)
def canon(r): return re.sub(r'\s+',' ',r.strip().strip('"\'')).replace(',','').lower()
RANGE=re.compile(r' ((?:\d+[ab]?)(?::\d+[ab]?)*)-((?:\d+[ab]?)(?::\d+[ab]?)*)$')
def start(c):
    m=RANGE.search(c)
    if not m: return c
    t=c[:m.start()]; s=m.group(1).split(':'); e=m.group(2).split(':')
    if not t.strip() or len(e)>len(s): return c
    return t+' '+':'.join(s)
ADDR=re.compile(r' ((?:\d+[ab]?)(?::\d+[ab]?)*)$')
def prefixes(c):
    m=ADDR.search(c)
    if not m or not c[:m.start()].strip(): return [c]
    t=c[:m.start()]; out=[]; sb=t
    for i,comp in enumerate(m.group(1).split(':')):
        sb+= (' ' if i==0 else ':')+comp; out.append(sb)
    return out
anchors=[]  # (book, ref)
for k,f in files.items():
    d=json.load(open(EXP+'/'+f,encoding='utf-8'))
    for s in strings(d.get('text')):
        pos=0
        while True:
            m=OPEN.search(s,pos)
            if not m: break
            t=m.group(0); dr=DR.search(t); ref=(dr.group(1).strip() if dr and dr.group(1).strip() else None) or (from_href(HR.search(t).group(1)) if HR.search(t) else None)
            close=s.lower().find('</a>',m.end())
            if ref and close>=0: anchors.append((k,ref)); pos=close+4
            else: pos=m.end()
want={canon(r):None for _,r in anchors}; want={start(c) for c in want}
exact=collections.defaultdict(set); pref=collections.defaultdict(dict); bookpaths=collections.Counter()
for line in open(SIDECAR,encoding='utf-8'):
    if line.startswith('#'): continue
    f=line.rstrip('\n').split('\t')
    ref,he,path,li,lid=f[0],f[1],f[2],int(f[3]),int(f[4])
    c=canon(ref)
    for k,frag in (("TES","Talmud Eser HaSefirot"),("TOS_BK","Tosafot on Bava Kamma"),("MAHARAL","Drashot Maharal"),("MEY_AVOT","Mishnat Eretz Yisrael on Pirkei Avot"),("KHC_OC","Kaf HaChayim on Shulchan Arukh, Orach"),("KHC_YD","Kaf HaChayim on Shulchan Arukh, Yoreh")):
        if ref.startswith(frag): bookpaths[(k,path)]+=1
    if c in want: exact[c].add((path,li,lid,he))
    for p in prefixes(c):
        if p in want:
            cur=pref[p].get(path)
            if cur is None or li<cur[1]: pref[p][path]=(path,li,lid,he)
res={}
for c in want:
    e=exact.get(c,set())
    if len({(x[0],x[1]) for x in e})==1: res[c]=('exact',next(iter(e)))
    elif len(e)>1: res[c]=('ambiguous',None)
    elif c in pref and len(pref[c])==1: res[c]=('section',next(iter(pref[c].values())))
    elif c in pref: res[c]=('ambiguous-section',None)
    else: res[c]=('none',None)
cnt=collections.Counter(); w=open(OUT,'w')
for k,r in anchors:
    kind,t=res[start(canon(r))]
    cnt[(k,kind)]+=1
    w.write(f"{k}\t{kind}\t{r}\t{(t[2] if t else '')}\t{(t[0] if t else '')}\n")
for x in sorted(cnt.items()): print(x)
print('book paths:',dict(bookpaths))
