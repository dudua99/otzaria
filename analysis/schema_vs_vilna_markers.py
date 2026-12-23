import json,re
S=json.load(open('/tmp/l42/sx/zx/schemas/Zohar.json'))
T=json.load(open('/tmp/l42/sx/zx/json/Kabbalah/Zohar/Zohar/merged.json'))['text']
# text: flatten per node key -> list of (siman,seg,text); global seg numbering per node
def node_text(path):
    n=T
    for p in path: n=n[p]
    return n
# build markers by (nodeKeyPath, globalSegIndex)
def flat(n):
    out=[]
    if isinstance(n,list) and n and isinstance(n[0],list):
        for si,s in enumerate(n,1):
            for j,x in enumerate(s,1): out.append(((si,j),x))
    else:
        for j,x in enumerate(n,1): out.append(((j,),x))
    return out
KEYMAP={}
for k in T: KEYMAP[k]=k
def addr_str(v): return f"{(v+1)//2}{'a' if v%2 else 'b'}"
def daf_val(a):
    m=re.match(r'(\d+)([ab])',a); return (int(m.group(1))-1)*2+(1 if m.group(2)=='a' else 2)
results=[]
def walk(n,vol,trail):
    if n.get('nodes'):
        for ch in n['nodes']: walk(ch,vol or (n.get('heTitle') if n.get('heTitle','').startswith('כרך') else None),trail+[n.get('heTitle')])
        return
    refs=n.get('refs') or []
    base=n.get('offset')
    if base is None and n.get('startingAddress'): base=daf_val(n['startingAddress'])-1
    addrs=n.get('addresses')
    for i,r in enumerate(refs):
        v=addrs[i] if addrs and i<len(addrs) else base+1+i
        results.append((vol,'/'.join(x for x in trail[2:]+[n.get('heTitle')] if x),i,r,addr_str(v)))
walk(S['alts']['Daf'],None,[])
# text markers: map ref start -> first marker at or before
def ref_start(r):
    m=re.match(r'Zohar, (.+?) (\d+(?::\d+)*)(?:-.*)?$',r); return m.group(1),[int(x) for x in m.group(2).split(':')]
marks={}
for k,v in T.items():
    nodes=[(k,v)] if not isinstance(v,dict) else [(k+', '+kk,vv) for kk,vv in v.items()]
    for name,nv in nodes:
        fl=flat(nv)
        cur=None; lst=[]
        for idx,(addr,x) in enumerate(fl,1):
            ms=re.findall(r'data-value="(\d+[ab])"',x or '')
            lst.append((addr,idx,ms))
        marks[name]=lst
bad=[]
for vol,path,i,r,a in results:
    name,ad=ref_start(r)
    lst=marks.get(name)
    if lst is None: bad.append((vol,path,r,a,'NO TEXT NODE')); continue
    # ref address: either (siman,seg) or global seg in second position
    if len(ad)==2:
        cand=[x for x in lst if x[0]==tuple(ad)] or [x for x in lst if x[1]==ad[1]]
    else: cand=[x for x in lst if x[0][0]==ad[0]]
    if not cand: bad.append((vol,path,r,a,'ref not found')); continue
    pos=lst.index(cand[0])
    ms=cand[0][2]
    if ms: textpage=ms[0]; how='marker at start'
    else:
        prev=[m for x in lst[:pos] for m in x[2]]
        textpage=prev[-1] if prev else None; how='last marker before'
    if textpage!=a: bad.append((vol,path,r,a,f'text {textpage} ({how})'))
strict=[b for b in bad if "marker at start" in b[4]]; nostart=sum(1 for b in bad if "ref not found" in b[4]); print(len(results),"refs;",len(strict),"disagree where the ref starts on a marker; ref not found:",nostart)
[print(b) for b in strict]
