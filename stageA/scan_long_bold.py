import re,sys,os,collections
roots=sys.argv[1:]
res=collections.defaultdict(lambda:[0,0,0,''])  # count>500, max, total bold-chars, sample
tot=collections.Counter()
for root in roots:
  for dp,_,fs in os.walk(root):
    for f in fs:
      if not f.endswith('.txt'): continue
      p=os.path.join(dp,f); t=open(p,encoding='utf-8').read()
      tot[p]=len(re.sub('<[^>]+>','',t))
      for m in re.finditer(r'<b>(.*?)</b>',t,re.S):
        s=re.sub('<[^>]+>','',m.group(1))
        if len(s)>500:
          r=res[p]; r[0]+=1; r[2]+=len(s)
          if len(s)>r[1]: r[1]=len(s); r[3]=s[:50]
for p,(n,mx,sm,smp) in sorted(res.items(),key=lambda x:-x[1][0]):
  print(f"{n}\t{mx}\t{100*sm/tot[p]:.1f}%\t{os.path.relpath(p)}\t{smp}")
