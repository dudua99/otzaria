import sys,collections
def load(p):
    d=collections.OrderedDict()
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4 or f[2]=='N': continue
        d.setdefault(f[1],[]).append(tuple(f[3:7]))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
ch=[q for q in a if a[q]!=b.get(q)]
print('queries',len(a),'changed',len(ch))
kinds=collections.Counter()
for q in ch:
    A,B=a[q],b[q]
    first_changed = A[0]!=B[0]
    lost=[r for r in A if r not in B]; added=[r for r in B if r not in A]
    kinds[(first_changed,len(lost),len(added))]+=1
    print('Q',q,'| dev1:',A[0][1],A[0][3],'| br1:',B[0][1],B[0][3],'| lost',len(lost),'added',len(added),'| n',len(A),len(B))
    for r in lost: print('   -',r[0],'|',r[1],r[2],r[3])
    for r in added: print('   +',r[0],'|',r[1],r[2],r[3])
print(kinds)
