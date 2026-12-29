import sys,collections
def load(p):
    d=collections.OrderedDict()
    for l in open(p):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        q=f[1]; d.setdefault(q,{'rows':[], 'n':None})
        if f[2]=='N': d[q]['n']=f[3]
        elif f[2]!='0': d[q]['rows'].append((f[3],f[4]))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
ch=top=0
for q in a:
    ra=a[q]['rows']; rb=b[q]['rows']
    if ra!=rb or a[q]['n']!=b[q]['n']:
        ch+=1
        t=(ra[:1]!=rb[:1])
        top+=t
        print(('TOP ' if t else 'sub ')+q)
        print('   dev:', ' || '.join(x[1] for x in ra[:3]) or '(none)', '| n=',a[q]['n'])
        print('   fix:', ' || '.join(x[1] for x in rb[:3]) or '(none)', '| n=',b[q]['n'])
print(len(a),'queries; changed',ch,'top1 changed',top, file=sys.stderr)
