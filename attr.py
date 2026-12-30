import re,sys,collections
lines=open(sys.argv[1]).read().split('\n')
start=[i for i,l in enumerate(lines) if l.startswith('MEMORY LEAKS')][0]
def sz(s):
    m=re.match(r'([\d.]+)([KMG]?)',s); v=float(m.group(1)); return v*{'':1e-6,'K':1e-3,'M':1,'G':1e3}[m.group(2)]
blocks=[];cur=None
for l in lines[start+1:]:
    m=re.match(r'^(\s*)([\d.]+[KMG]?) leaked over (\d+) calls from:',l)
    if m:
        cur={'mb':sz(m.group(2)),'mods':[]}; blocks.append(cur); continue
    if re.match(r'^[\d.]+[KMG]? leaked over .*from$',l): cur=None; continue
    m=re.match(r'^\s+in (.*)$',l)
    if m and cur is not None:
        mod=m.group(1).split('/')[-1]
        if not cur['mods'] or cur['mods'][-1]!=mod: cur['mods'].append(mod)
skip={'??','libc.so.6','libstdc++.so.6','libglib-2.0.so.0'}
agg=collections.Counter(); ex={}
for b in blocks:
    sig=[m for m in b['mods'] if m not in skip]
    key=' > '.join(sig[:3]) if sig else '?'
    agg[key]+=b['mb']; ex.setdefault(key,b['mods'][:8])
tot=sum(b['mb'] for b in blocks)
print('covered MB %.1f'%tot)
for k,v in agg.most_common(25): print('%7.1f MB  %s'%(v,k))
