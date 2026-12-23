import json,collections
s=json.load(open('/tmp/w1589/dl/schema.json'))
def tonum(a): n=int(a[:-1]); return 2*n-1+(1 if a[-1]=='b' else 0)   # 1a=1,1b=2
def tostr(i): return f"{(i+1)//2}{'a' if i%2 else 'b'}"
res=collections.defaultdict(list)
def walk(n,vol,path):
    if 'refs' in n:
        if 'addresses' in n:
            addrs=n['addresses']; assert len(addrs)==len(n['refs']),(path,len(addrs),len(n['refs']))
        else:
            st=tonum(n['startingAddress']); sk=set(n.get('skipped_addresses',[])); addrs=[]; a=st
            for r in n['refs']:
                while a in sk: a+=1
                addrs.append(a); a+=1
        for a,r in zip(addrs,n['refs']): res[vol].append((a,tostr(a),path,r))
    for c in n.get('nodes',[]):
        walk(c, c.get('heTitle') if vol is None else vol, path+[c.get('heTitle','')])
for v in s['alts']['Daf']['nodes']: walk(v,v['heTitle'],[v['heTitle']])
json.dump(res,open('/tmp/w1589/res.json','w'),ensure_ascii=False)
for vol,L in res.items():
    nums=sorted(a for a,*_ in L); c=collections.Counter(nums)
    dups=[tostr(a) for a,k in c.items() if k>1]
    full=set(range(nums[0],nums[-1]+1)); missing=sorted(full-set(nums))
    order_breaks=[(tostr(L[i][0]),tostr(L[i+1][0]),L[i+1][2][-1]) for i in range(len(L)-1) if L[i+1][0]<L[i][0]]
    print(vol,'entries',len(L),'range',tostr(nums[0]),tostr(nums[-1]))
    print('  missing:',[tostr(m) for m in missing])
    print('  duplicates:',dups[:40], len(dups))
    print('  order breaks:',order_breaks[:20], len(order_breaks))
