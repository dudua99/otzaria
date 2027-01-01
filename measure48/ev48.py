# usage: ev48.py <run dir>... -> per run: REVEAL, FIRST_FRAME (ms from launch), event counts + wall ms, index state after
import json,sys,collections,os
for d in sys.argv[1:]:
    L=int(open(d+'/launch_epoch_ms').read()); p=json.load(open(d+'/probe.json'))
    rev=p.get('REVEAL',{}).get('epoch_ms',0)-L; ff=p.get('FIRST_FRAME',{}).get('epoch_ms',0)-L; ll=p.get('LOAD_LIBRARY',{}).get('epoch_ms',0)-L
    ev=[]
    try: ev=json.load(open(d+'/probe.json.events.json'))
    except Exception: pass
    c=collections.defaultdict(lambda:[0,0,None])
    for name,s,e,caller in ev:
        k=name.split('{')[0].split('[')[0] if not name.startswith('batch') else name[:60]
        x=c[k]; x[0]+=1; x[1]+=e-s; x[2]=x[2] if x[2] is not None else s-L
    idx=open(d+'/index_after.txt').read().strip() if os.path.exists(d+'/index_after.txt') else ''
    print(f"{os.path.basename(d)}: reveal {rev} firstFrame {ff} loadLibrary {ll} | {idx}")
    for k,(n,ms,first) in sorted(c.items(), key=lambda kv: kv[1][2]):
        if k in ('buildBookOrder','invalidateBookOrder','readLibraryVersion','buildLibraryCatalog','prepareLibraryIndex','openLibraryIndexNeeds','LibraryIndexJob.start') or n>=1 and ms>=200:
            print(f"   {k:40s} n={n:3d} wall={ms:6d} ms first_at={first}")
