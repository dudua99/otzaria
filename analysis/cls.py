import json,collections,re
cand=json.load(open('/home/user/data/cand.json'))
PT=re.compile(r'^(\d+):(\d+)(?:-(\d+))?$')
def rng(ref):
    m=PT.match(ref.rsplit(' ',1)[-1]); a=int(m.group(2)); return int(m.group(1)),a,int(m.group(3) or a)
def cls(c):
    dep,base,homes,dt=c
    ch,a,b=rng(base); hs=[rng(h) for h in homes]
    kind='range' if b>a else 'point'
    after=all(a>h2 for _,h1,h2 in hs); before=all(b<h1 for _,h1,h2 in hs)
    adj=any(a==h2+1 or b==h1-1 for _,h1,h2 in hs)
    return f"{kind}-{'after' if after else 'before' if before else 'mixed'}-{'adj' if adj else 'far'}"
cnt=collections.Counter(cls(c) for c in cand)
print(cnt)
