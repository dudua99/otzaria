# Groups /tmp/w/dpass.log after the 'columns view' act: every build of a
# SimpleTextViewer / PageShapeScreen state with the setState / bloc-builder
# events logged just before it (same frame).
import sys, collections
lines=[l.rstrip('\n').split('\t',1) for l in open(sys.argv[1],encoding='utf-8')]
t0=int(sys.argv[2]) if len(sys.argv)>2 else int(lines[0][0])
ev=[(int(t),m) for t,m in lines if int(t)>=t0]
frames=[]; cur=[]; last=None
for t,m in ev:
    if last is not None and t-last>4000:  # >4 ms gap = new frame/microtask burst
        frames.append(cur); cur=[]
    cur.append((t,m)); last=t
if cur: frames.append(cur)
tot=collections.Counter()
for f in frames:
    c=collections.Counter(m for _,m in f)
    tot.update(c)
    print('%8.1f ms'%((f[0][0]-t0)/1000), '; '.join(f'{k} x{v}' if v>1 else k for k,v in c.items()))
print('TOTAL'); [print(v,k) for k,v in tot.most_common(40)]
