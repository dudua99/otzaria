import json,glob,statistics as st,collections,re,sys
rows=collections.defaultdict(lambda: collections.defaultdict(list))
for f in glob.glob('/tmp/w/out/log_*r[0-9].txt'):
    for line in open(f):
        line=line.strip()
        if line.startswith('{"phase"'):
            d=json.loads(line); side=re.sub(r'r\d+$','',d['phase']); kind='cold' if d['run']=='cold' else 'warm'
            for k in ('textOnScreenMs','markedOnScreenMs','commentaryOnScreenMs'):
                if d.get(k) is not None: rows[(side,kind)][k].append(d[k])
for (side,kind),m in sorted(rows.items()):
    out=[]
    for k in ('textOnScreenMs','markedOnScreenMs','commentaryOnScreenMs'):
        v=sorted(m.get(k,[]))
        if v: out.append(f"{k[:-10]} med={st.median(v):.0f} n={len(v)} [{v[0]:.0f}-{v[-1]:.0f}]")
    print(f"{side:5} {kind:4} | "+" | ".join(out))
