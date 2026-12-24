# cmp.py installed.tsv fresh.tsv -> per object pages diff (MB) + leaf empty %
import sys
def rd(p):
    d={};hdr=None
    for l in open(p):
        a=l.rstrip('\n').split('\t')
        if a[0]=='#pages': hdr=(int(a[1]),int(a[3])); continue
        d[a[0]]=(int(a[2]),int(a[3]),float(a[4]))
    return hdr,d
(hi,i),(hf,f)=rd(sys.argv[1]),rd(sys.argv[2])
mb=16384/1e6
print(f"file pages installed {hi[0]} ({hi[0]*mb:.0f} MB, freelist {hi[1]})  fresh {hf[0]} ({hf[0]*mb:.0f} MB)  diff {(hi[0]-hf[0])*mb:+.1f} MB")
rows=sorted(((i.get(k,(0,0,0))[0]-f.get(k,(0,0,0))[0]),k) for k in set(i)|set(f))
rows.reverse()
for d,k in rows[:int(sys.argv[3]) if len(sys.argv)>3 else 20]:
    a=i.get(k,(0,0,0)); b=f.get(k,(0,0,0))
    print(f"{k:38s} inst {a[0]*mb:8.1f} fresh {b[0]*mb:8.1f} diff {d*mb:+7.1f} MB  leaf-empty inst {100*a[2]:4.1f}% fresh {100*b[2]:4.1f}%")
