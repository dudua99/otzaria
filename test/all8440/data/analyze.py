import sys, glob, collections
rows=[]; books={}
for f in sorted(glob.glob('/tmp/w/A/s[0-9].tsv')):
    for line in open(f, encoding='utf-8'):
        b,n,kind,q,hits,lh=line.rstrip('\n').split('\t')
        books[b]=int(n)
        if kind!='-': rows.append((int(b),int(n),kind,q,int(hits),int(lh)))
L=[1000,2000,3000,5000,10000]
def bucket(n): return 'עד 5,000 שורות' if n<=5000 else ('5,000-15,000' if n<=15000 else 'מעל 15,000')
groups=collections.OrderedDict()
groups['הכול']=rows
for k in ['עד 5,000 שורות','5,000-15,000','מעל 15,000']: groups[k]=[r for r in rows if bucket(r[1])==k]
names={'rare':'נדירה','word':'מילה רגילה','phrase':'צירוף','common':'נפוצה מאוד'}
for k in ['rare','word','phrase','common']: groups['שאילתה '+names[k]]=[r for r in rows if r[2]==k]
for k in ['rare','word','phrase','common']: groups['שאילתה '+names[k]+' | ספר מעל 5,000']=[r for r in rows if r[2]==k and r[1]>5000]
def pct(rs,lim): return 100.0*sum(1 for r in rs if r[4]<=lim)/len(rs) if rs else float('nan')
def quant(rs,p):
    v=sorted(r[4] for r in rs); return v[min(len(v)-1,int(p*len(v)))] if v else 0
out=open('/tmp/w/A/TABLE_A.tsv','w')
hdr=['קבוצה','זוגות עם הופעות']+[f'<= {l:,}' for l in L]+['p90','p95','p99','מקסימום']
print('\t'.join(hdr)); out.write('\t'.join(hdr)+'\n')
for g,rs in groups.items():
    line=[g,str(len(rs))]+[f'{pct(rs,l):.1f}%' for l in L]+[str(quant(rs,.9)),str(quant(rs,.95)),str(quant(rs,.99)),str(max((r[4] for r in rs),default=0))]
    print('\t'.join(line)); out.write('\t'.join(line)+'\n')
print('books',len(books),'pairs',len(rows))
# books where every one of the 35 non-common queries fits
for lim in L:
    over=set(r[0] for r in rows if r[2]!='common' and r[4]>lim)
    overall=set(r[0] for r in rows if r[4]>lim)
    print(f'limit {lim}: books with some non-common query over it {len(over)} ({100*len(over)/len(books):.2f}%), with any query {len(overall)} ({100*len(overall)/len(books):.2f}%)')
top=sorted(rows,key=lambda r:-r[4])[:15]
for r in top: print(r)
print('--- normal books (<=15,000 lines), no very common word ---')
nb=[b for b,n in books.items() if n<=15000]
for lim in L:
    over=set(r[0] for r in rows if r[2]!='common' and r[1]<=15000 and r[4]>lim)
    rs=[r for r in rows if r[2]!='common' and r[1]<=15000]
    print(f'limit {lim}: books all-fit {100-100*len(over)/len(nb):.2f}% ({len(nb)} books); pairs fit {pct(rs,lim):.2f}%')
print('--- books where all 40 queries fit ---')
for lim in L:
    over=set(r[0] for r in rows if r[4]>lim); print(lim, f'{100-100*len(over)/len(books):.1f}%')
