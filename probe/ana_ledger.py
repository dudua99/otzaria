import sys,glob,os,re,collections
run=sys.argv[1]
L=os.path.join(run,'ledger')
app=[l.rstrip('\n').split('\t') for f in glob.glob(L+'/app-*.tsv') for l in open(f)]
t_main=min(int(r[0]) for r in app if r[1]=='MAIN'); t_rev=min(int(r[0]) for r in app if r[1]=='REVEAL')
print(f'reveal at {(t_rev-t_main)/1000:.0f} ms after main')
def norm(s):
    s=re.sub(r"'[^']*'","?",s); s=re.sub(r'\b\d+\b','N',s); s=re.sub(r'\(\s*\?(\s*,\s*\?)+\s*\)','(?…)',s); s=re.sub(r'(N\s*,\s*)+N','N…',s)
    return s[:160]
sql=collections.defaultdict(lambda:[0,0,0,0,set(),0])  # count, us, rows, beforeReveal count, isolates, first_t
for f in glob.glob(L+'/sql-*.tsv'):
    iso=re.sub(r'^sql-\d+-|-\d+\.tsv$','',os.path.basename(f))
    for l in open(f):
        p=l.rstrip('\n').split('\t')
        if len(p)<6: continue
        t,kind,us,rows,s,fr=int(p[0]),p[1],int(p[2]),int(p[3]),p[4],p[5]
        top=fr.split(' <- ')[0][:90]
        k=(iso,norm(s),top)
        e=sql[k]; e[0]+=1; e[1]+=us; e[2]+=max(rows,0); e[3]+= t<t_rev; e[5]= e[5] or (t-t_main)
tot=collections.Counter(); totus=collections.Counter()
for (iso,s,top),e in sql.items(): tot[iso]+=e[0]; totus[iso]+=e[1]
print('SQL per isolate (count, ms):',[(i,tot[i],round(totus[i]/1000)) for i,_ in tot.most_common()])
print('\nTOP SQL by time:')
for (iso,s,top),e in sorted(sql.items(),key=lambda x:-x[1][1])[:45]:
    print(f'{e[1]/1000:8.1f}ms n={e[0]:5d} rows={e[2]:7d} preRev={e[3]:4d} first={e[5]/1000:7.0f}ms [{iso}] {s} || {top}')
print('\nTOP SQL by count:')
for (iso,s,top),e in sorted(sql.items(),key=lambda x:-x[1][0])[:25]:
    print(f'n={e[0]:5d} {e[1]/1000:8.1f}ms [{iso}] {s[:120]} || {top}')
