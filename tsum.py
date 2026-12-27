import sys,glob,statistics,collections
def load(f):
    d={}
    for l in open(f):
        x=l.rstrip('\n').split('\t')
        d[(x[0],x[2],x[3])]=(int(x[10])/1000,int(x[11])/1000)
    return d
mode,weak=sys.argv[1],sys.argv[2]
A=[load(f) for f in sorted(glob.glob(f'/tmp/ll/tm.{mode}.{weak}.*.app'))]
B=[load(f) for f in sorted(glob.glob(f'/tmp/ll/tm.{mode}.{weak}.*.br'))]
names={}
for l in open('/tmp/ll/heavy.tsv'):
    p=l.rstrip('\n').split('\t'); names[p[2]]=(p[0],p[7])
keys=list(A[0].keys())
tot=collections.defaultdict(float)
print(f'# {mode} weak={weak} rounds={len(A)} (ms, median over rounds)')
for k in keys:
    if k[2]!='O': continue
    a0=statistics.median(a[k][0] for a in A); b0=statistics.median(b[k][0] for b in B)
    a1=statistics.median(a[k][1] for a in A); b1=statistics.median(b[k][1] for b in B)
    tag=names[k[0]][1]
    tot[tag,'a0']+=a0; tot[tag,'b0']+=b0; tot[tag,'a1']+=a1; tot[tag,'b1']+=b1
    if tag=='heavy' and k[1]=='0' or tag=='none':
        print(f"{names[k[0]][0][:22]:22} win{k[1]:>5} anchors {a0:7.1f} -> {b0:7.1f}   window {a1:7.1f} -> {b1:7.1f}")
for tag in ['heavy','none']:
    print(f"SUM {tag}: anchors {tot[tag,'a0']:.0f} -> {tot[tag,'b0']:.0f}  window {tot[tag,'a1']:.0f} -> {tot[tag,'b1']:.0f}")
