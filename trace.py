import sys,collections,re
L=[x for x in (l.rstrip('\n').split('\t') for l in open(sys.argv[1],errors='replace')) if len(x)>2 and x[0] in ('MARK','SQL','REQ') and x[1].isdigit()]
# segments between MARK x and MARK x-end
segs=[];cur=None
for r in L:
    if r[0]=='MARK':
        if r[2].endswith('-end'):
            if cur: cur[2]=int(r[1]); segs.append(cur); cur=None
        else: cur=[r[2],int(r[1]),None]
only=sys.argv[2] if len(sys.argv)>2 else None
for k,(name,a,b) in enumerate(segs):
    if only and name!=only: continue
    rows=[r for r in L if r[0]!='MARK' and a<=int(r[1])<=b]
    sql=[r for r in rows if r[0]=='SQL']; req=[r for r in rows if r[0]=='REQ']
    print(f'== seg {k} {name}: {len(req)} worker requests, {len(sql)} SQL, {sum(int(r[4]) for r in sql)/1000:.1f} ms SQL')
    c=collections.Counter((r[2],r[4]) for r in req)
    for (m,fr),n in c.most_common(20): print(f'  REQ x{n} {m} <- {fr[:230]}')
    s=collections.defaultdict(lambda:[0,0,0])
    for r in sql:
        key=(r[2],re.sub(r"'[^']*'|\b\d+\b",'?',r[6])[:150]); s[key][0]+=1; s[key][1]+=int(r[4]); s[key][2]+=max(0,int(r[5]))
    for (iso,q),(n,us,rows_) in sorted(s.items(),key=lambda x:-x[1][1])[:25]: print(f'  SQL x{n} {us/1000:7.1f}ms rows={rows_} [{iso}] {q}')
