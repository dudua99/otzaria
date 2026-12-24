import csv,re,statistics,sys,glob,os
M=sys.argv[1] if len(sys.argv)>1 else '/home/user/work/m'
cols=['content_ms','ui_cpu_ms','max_build_ms','frames','frames_over50','lag_run_ms','lag_wait_ms','lag_throttled_ms','cpu_ms']
books={}
for l in open(f'{M}/series.txt'):
    m=re.match(r'(\w)(\d) .*indexing: IndexingInProgress (\d+)/\d+.*after scroll: IndexingInProgress (\d+)/',l)
    if m: books.setdefault(m[1],[]).append(int(m[4])-int(m[3]))
print('kind n '+' '.join(cols)+' books_during_scroll')
for k in 'ABCD':
    f=f'{M}/S-{k}.tsv'
    if not os.path.exists(f): continue
    rows=list(csv.DictReader(open(f),delimiter='\t'))
    vals=[]
    for c in cols:
        xs=[float(r[c]) for r in rows if r.get(c) not in (None,'')]
        vals.append(f'{statistics.median(xs):.0f}[{min(xs):.0f}..{max(xs):.0f}]' if xs else '-')
    b=books.get(k,[])
    print(k,len(rows),' '.join(vals), f'{statistics.median(b):.0f}{b}' if b else '-')
