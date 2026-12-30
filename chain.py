import re,bisect,collections
rows=[]
for l in open('/tmp/w/aot2/nm.txt'):
    p=l.split()
    if len(p)>=4 and len(p[1])==16: rows.append((int(p[0],16),int(p[1],16),' '.join(p[3:])))
rows.sort(); starts=[r[0] for r in rows]
def fn(a):
    i=bisect.bisect_right(starts,a)-1
    return rows[i] if i>=0 and a<rows[i][0]+rows[i][1]+1 else None
calls=collections.defaultdict(list)  # target -> list of ret addrs
retinfo={}
pat=re.compile(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )+)\s*call\s+(0x[0-9a-f]+|.*)$')
for l in open('/tmp/w/aot2/dis.txt'):
    if 'call' not in l: continue
    m=pat.match(l)
    if not m: continue
    addr=int(m.group(1),16); n=len(m.group(2).split()); ret=addr+n
    t=m.group(3).strip()
    tgt=int(t,16) if t.startswith('0x') else None
    retinfo[ret]=tgt
    if tgt is not None: calls[tgt].append(ret)
import pickle
pickle.dump((rows,dict(calls),retinfo),open('/tmp/w/aot2/calls.pkl','wb'))
first=[r for r in rows if r[2]=='_RegExp.firstMatch']
print(first)
for f in first:
    print('callers of firstMatch:',len(calls[f[0]]))
