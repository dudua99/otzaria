import sys,json,glob,statistics as st,re
def load(fn):
    d={}
    for l in open(fn,errors='replace'):
        if l.startswith('HTPHASE '):
            j=json.loads(l[8:]); d[j['phase']]=j
    return d
groups={}
for fn in sorted(glob.glob('/home/user/m/r2/*.log')):
    b=fn.split('/')[-1][:-4]; k=('lh2' if re.fullmatch(r'lh2\d',b) else 'lh' if re.fullmatch(r'lh\d',b) else re.sub(r'\d+$','',b)); groups.setdefault(k,[]).append(load(fn))
phases=['idle-5s','scroll-active-30','font-size-up','font-size-back','dark-on','dark-off','switch-to-hidden-text','switch-back','font-size-up-2','switch-to-hidden-after-font','drag-and-back-hidden','font-size-back-2','minimized-idle-5s']
for g,runs in groups.items():
    runs=[r for r in runs if 'font-size-up' in r]
    print(f'== {g} n={len(runs)}')
    for p in phases:
        vals=[r[p] for r in runs if p in r]
        if not vals: continue
        m=lambda k: st.median(v[k] for v in vals)
        print(f"{p:28s} buildMsMax {m('buildMsMax'):7.1f} sum {m('buildMsSum'):7.1f} builds {m('builds'):7.0f} tasks {m('tasks'):6.0f} frames {m('frames'):4.0f}  maxes {[round(v['buildMsMax'],1) for v in vals]}")
