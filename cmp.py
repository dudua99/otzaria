import collections,sys
def load(p):
    d=collections.OrderedDict()
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        i,q,k=f[0],f[1],f[2]
        d.setdefault(q,{'res':[],'n':None})
        if k=='N': d[q]['n']=int(f[3])
        elif k in ('0','-1'): d[q]['err']=f[3]
        else: d[q]['res'].append(f[3]+' | '+f[4])
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
ch=0; fc=0
for q in a:
    ra=a[q]['res']; rb=b[q]['res']
    if ra!=rb:
        ch+=1
        first = (ra[:1]!=rb[:1])
        fc+=first
        gone=[x for x in ra if x not in rb]; new=[x for x in rb if x not in ra]
        print(f'## [{q}] first_changed={first} n {a[q]["n"]}->{b[q]["n"]}')
        print('  dev1:',ra[:1],'| br1:',rb[:1])
        for x in gone[:12]: print('   - gone:',x)
        if len(gone)>12: print('   - ... +%d gone'%(len(gone)-12))
        for x in new[:12]: print('   + new:',x)
        if len(new)>12: print('   + ... +%d new'%(len(new)-12))
print('queries',len(a),'changed',ch,'first changed',fc, file=sys.stderr)
