import json,sys
def load(p,root):
    suites={};tests={};res={}
    for line in open(p,encoding='utf-8'):
        try:e=json.loads(line)
        except:continue
        t=e.get('type')
        if t=='suite':suites[e['suite']['id']]=e['suite']['path'].replace(root,'')
        elif t=='testStart':tests[e['test']['id']]=(e['test']['suiteID'],e['test']['name'])
        elif t=='testDone':
            if e.get('hidden'):continue
            s,n=tests[e['testID']]
            r='skip' if e.get('skipped') else e['result']
            res[(suites.get(s,'?'),n)]=r
        elif t=='error':
            s,n=tests[e['testID']]; res[(suites.get(s,'?'),n)]='error'
    return res
u=load(sys.argv[1],'/root/u/');d=load(sys.argv[2],'/root/d/')
from collections import Counter
for nm,r in (('union',u),('dev',d)):
    c=Counter('fail' if v in('failure','error') else v for v in r.values());print(nm,dict(c))
fu={k for k,v in u.items() if v in('failure','error')};fd={k for k,v in d.items() if v in('failure','error')}
print('fail only on union:');[print(' ',k,'dev=',d.get(k)) for k in sorted(fu-fd)]
print('fail only on dev:');[print(' ',k,'union=',u.get(k)) for k in sorted(fd-fu)]
print('fail on both:',len(fu&fd));[print(' ',k) for k in sorted(fu&fd)]
