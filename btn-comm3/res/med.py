import csv,sys,statistics as st,re
def rows(p):
    return [r for r in csv.DictReader(open(p,encoding='utf-8'),delimiter='\t') if not r['error']]
def med(rs,k):
    v=[float(r[k]) for r in rs if r[k] not in ('',None)]
    return st.median(v) if v else float('nan')
def reads(p):
    n=0;ms=0
    for line in open(p,encoding='utf-8'):
        t=line.rstrip('\n').split('\t')
        if t[1]=='בראשית' and t[3]=='ALL' and t[2]!='0-232':
            n+=1;ms+=float(t[4])
    return n,ms
for prof in ['normal','weak']:
    print('##',prof)
    for side in ['dev','fix']:
        try: r=rows(f'/tmp/w/res/{side}-{prof}.tsv')
        except FileNotFoundError: continue
        timed=[x for x in r if x['phase']!='builds']
        n,ms=reads(f'/tmp/w/res/{side}-{prof}-linkreads.log') if __import__('os').path.exists(f'/tmp/w/res/{side}-{prof}-linkreads.log') else (0,0)
        clicks=len(r)
        b=[x['rebuilds'] for x in r if x['phase']=='builds']
        print(side,'samples',len(timed),'clicks',clicks,'reaction %.0f'%med(timed,'reaction_ms'),'cpu %.0f'%med(timed,'cpu_ms'),'ui_cpu %.0f'%med(timed,'ui_cpu_ms'),'max_build %.1f'%med(timed,'max_build_ms'),'lag_run %.1f'%med(timed,'lag_run_ms'),'lag_wait %.1f'%med(timed,'lag_wait_ms'),'ui_block %.1f'%med(timed,'ui_block_ms'),'rebuilds',b[:5],'row reads',n,'row read ms %.0f'%ms)
