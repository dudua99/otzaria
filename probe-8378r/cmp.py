import sys
def load(p):
    d={};order=[];cur=None
    for l in open(p):
        if l.startswith('Q\t'):
            _,q,n,ms=l.rstrip('\n').split('\t'); cur=q; order.append(q); d[q]=[n,[]]
        else: d[cur][1].append(l.strip().split('\t')[1])
    return d,order
a,order=load(sys.argv[1]); b,_=load(sys.argv[2])
ch=0
for q in order:
    if a[q]!=b[q]:
        ch+=1; print('==',q); print('  A',a[q][0],a[q][1][:3]); print('  B',b[q][0],b[q][1][:3])
print('changed',ch,'of',len(order))
