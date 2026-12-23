import json,re,sys
o=json.load(open('/tmp/w2514b/s/rows.json'))
a,b=int(sys.argv[1]),int(sys.argv[2]); W=int(sys.argv[3]) if len(sys.argv)>3 else 50
files={}
cur=None
for x in o[a-1:b]:
    p=x['p']
    if p not in files: files[p]=open('/tmp/w2514b/lib/'+p,encoding='utf-8',newline='').read().split('\n')
    L=re.sub(r'<[^>]+>','',files[p][x['ln']-1]) if False else files[p][x['ln']-1]
    q=x['pos']
    s=L[max(0,q-W):q]; t=L[q+len(x['w']):q+len(x['w'])+W]
    if x['book']!=cur: print('#####',x['book']); cur=x['book']
    print(f"{x['i']}|{x['ln']}|{x['w']}→{x['c']}|{'?' if x['e']!='ברור' else ''} …{s}[{x['w']}]{t}…")
