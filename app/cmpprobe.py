import sys, collections
def load(p):
    d={}
    for l in open(p).read().splitlines()[1:]:
        b,i,m,n,r=(l.split("\t")+[""]*5)[:5]; d[(int(b),int(i))]=(m,int(n),r)
    return d
a,b=load(sys.argv[1]),load(sys.argv[2])
st=collections.Counter(); ex=collections.defaultdict(list)
for k in sorted(set(a)|set(b)):
    x=a.get(k); y=b.get(k)
    if x is None or y is None: st["row only in "+("new" if x is None else "old")]+=1; ex["only"].append((k,x,y)); continue
    if x[2] and x[2]==y[2]: st["resolved before, unchanged"]+=1
    elif x[2] and x[2]!=y[2]: st["RESOLVED BEFORE, CHANGED"]+=1; ex["chg"].append((k,x,y))
    elif not x[2] and y[2]: st["newly resolved"]+=1; ex["new"].append((k,x,y)) 
    elif x[1]>1: st["still ambiguous"]+=1; ex["amb"].append((k,x,y))
    else: st["unresolved, not ambiguous (unchanged)"]+=1
for k,v in sorted(st.items()): print(f"{k}\t{v}")
for t in ("chg","only","amb","new"):
    print("##",t, len(ex[t]))
    for e in ex[t][:int(sys.argv[3]) if len(sys.argv)>3 else 8]: print("  ",e)
