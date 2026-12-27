import sys,glob,os,re,statistics as st
def run_stats(run):
    L=run+'/ledger'
    app=[l.rstrip('\n').split('\t') for f in glob.glob(L+'/app-*.tsv') for l in open(f)]
    t0=min(int(r[0]) for r in app if r[1]=='MAIN'); tr=min(int(r[0]) for r in app if r[1]=='REVEAL')
    # first content: first ApplyBookContentRange / LoadContent change? use first blocChange to TextBookLoaded
    tl=[int(r[0]) for r in app if r[1]=='blocChange' and r[3].startswith('TextBookBloc:TextBookLoaded')]
    n=0; us=0; sz=0; szus=0; pre=0; preus=0
    for f in glob.glob(L+'/sql-*.tsv'):
        rows=[l.split('\t') for l in open(f)]
        isSZ=any('tocEntry t JOIN tocText' in r[4] for r in rows) and len(rows)>100 or any('NULL AS isPersonal FROM book' in r[4] or 'isBaseBook, heRef, sourceId' in r[4] for r in rows)
        for r in rows:
            if len(r)<6: continue
            n+=1; us+=int(r[2])
            if int(r[0])<tr: pre+=1; preus+=int(r[2])
            if isSZ: sz+=1; szus+=int(r[2])
    return dict(reveal=(tr-t0)/1000, loaded=((min(tl)-t0)/1000 if tl else None), stmts=n, sql_ms=us/1000, pre_reveal_stmts=pre, pre_reveal_sql_ms=preus/1000, sz_stmts=sz, sz_sql_ms=szus/1000)
groups={}
for g in sys.argv[1:]:
    name,pat=g.split('=')
    rs=[run_stats(r) for r in sorted(glob.glob(pat)) if glob.glob(r+'/ledger/app-*.tsv')]
    groups[name]=rs
    keys=rs[0].keys()
    print(f'{name} (n={len(rs)}): '+', '.join(f"{k}={st.median([x[k] for x in rs if x[k] is not None]):.0f}" for k in keys))
    for x in rs: print('   ',{k:(round(v) if isinstance(v,float) else v) for k,v in x.items()})
