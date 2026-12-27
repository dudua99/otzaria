import sys,datetime
def t(s): return datetime.datetime.fromisoformat(s)
opens=[];cur=None
for line in open(sys.argv[1]):
    f=line.rstrip('\n').split('\t')
    if len(f)<7 or f[1]!='בראשית': continue
    ts=t(f[0]); ms=int(f[6].rstrip('ms'))
    if f[4]=='anchorOnly=true':
        cur={'anchor_end':ts,'anchor_ms':ms,'reads':[]}; opens.append(cur); continue
    if cur: cur['reads'].append((ts,f[2],f[5],ms))
for i,o in enumerate(opens):
    r=o['reads']
    last=(r[-1][0]-o['anchor_end']).total_seconds()*1000 if r else None
    print(i, 'reads=%d'%len(r), 'sum_ms=%d'%sum(x[3] for x in r), 'last_done_after_anchor_ms=%s'%(int(last) if last is not None else '-'), ' '.join('%s:%s:%d'%(x[1],x[2],x[3]) for x in r))
