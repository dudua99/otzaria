import collections,sys
f=sys.argv[1]
snaps=[];cur=None
for l in open(f):
    if l.startswith('=='): cur={};snaps.append((int(l.split()[1]),cur));continue
    p=l.rstrip('\n').split(' ')
    tid=p[0]; u,s,n=p[-3:]; comm=' '.join(p[1:-3])
    try: cur[tid]=(comm,int(u)+int(s),int(n))
    except: pass
first=snaps[0][1]; last=snaps[-1][1]
print('span',snaps[-1][0]-snaps[0][0],'s')
agg=collections.Counter(); nice={}; cnt=collections.Counter()
for tid,(comm,t,n) in last.items():
    agg[comm]+=t-first.get(tid,(comm,0,0))[1]; nice[comm]=n; cnt[comm]+=1
for k,v in agg.most_common(18): print(f'{v/100:8.1f}s nice={nice[k]} n={cnt[k]} {k}')
