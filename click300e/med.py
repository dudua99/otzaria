import re,sys,statistics as st
L=[];P=[]
for l in open(sys.argv[1],encoding='utf-8',errors='replace'):
    m=re.search(r'look_ms=([\d.]+) preview_ms=([\d.]+)',l)
    if m: L.append(float(m.group(1)));P.append(float(m.group(2)))
q=lambda a,p: sorted(a)[round(p*(len(a)-1))]
print(f"{sys.argv[1]}: n={len(L)} look median={st.median(L):.0f} p90={q(L,.9):.0f} | preview median={st.median(P):.0f} p90={q(P,.9):.0f} max={max(P):.0f}")
