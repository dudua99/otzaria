import sys,glob,os,re
for run in sys.argv[1:]:
    L=run+'/ledger'
    app=[l.split('\t') for f in glob.glob(L+'/app-*.tsv') for l in open(f)]
    t0=min(int(r[0]) for r in app if r[1]=='MAIN'); tr=min(int(r[0]) for r in app if r[1]=='REVEAL')
    for f in glob.glob(L+'/sql-*.tsv'):
        rows=[l.split('\t') for l in open(f)]
        if not any('tocEntry t JOIN tocText' in r[4] for r in rows): continue
        ts=[int(r[0]) for r in rows]; us=sum(int(r[2]) for r in rows)
        print(f'{os.path.basename(run)}: shamor-zachor isolate: {len(rows)} stmts, sql {us/1000:.0f} ms, span {(min(ts)-t0)/1000:.0f}..{(max(ts)-t0)/1000:.0f} ms after main (reveal {(tr-t0)/1000:.0f})')
