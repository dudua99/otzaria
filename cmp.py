import collections,sys
def load(p):
    d=collections.defaultdict(list)
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4 or f[2]=='N': continue
        f+=['']*7; d[f[1]].append((f[3],f[4],f[5]) if f[2]!='0' else ('NONE',))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
same=add=other=0
for q in a:
    if a[q]==b[q]: same+=1
    elif b[q][1:]==[x for x in a[q] if x!=b[q][0]] and b[q][0] not in a[q][:1]:
        add+=1; print('ADD',q,b[q][0][0],b[q][0][1],b[q][0][2],'moved' if b[q][0] in a[q] else 'new',sep='\t')
    else:
        other+=1; print('OTHER',q,a[q][:3],b[q][:3],sep='\t')
print('same',same,'add',add,'other',other,file=sys.stderr)
