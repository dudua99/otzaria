"""Classify long bold (>500 chars of text) in NLI books by shape."""
import re,sys,os,collections
L=500
def strip(s): return re.sub('<[^>]+>','',s)
rows=[]
for root in sys.argv[1:]:
  for dp,_,fs in os.walk(root):
    for f in fs:
      if not f.endswith('.txt'): continue
      p=os.path.join(dp,f); t=open(p,encoding='utf-8').read()
      c=collections.Counter()
      for m in re.finditer(r'<b>((?:(?!</?b>).)*)</b>',t):
        s=strip(m.group(1))
        if len(s)<=L: continue
        pre=t[max(0,m.start()-40):m.start()]
        if pre.endswith('</b>'): k='A:after-bold-run (<b>x</b><b> long</b>)'
        elif pre.endswith('<span style="color:#999">'): k='G:whole gray gloss bold'
        elif pre.endswith('</span>'): k='P:after gray span'
        elif re.search(r'(^|\n)$',pre): k='L:whole line starts bold'
        else: k='O:other'
        c[k]+=1
      if c: rows.append((sum(c.values()),os.path.basename(p)[:-4],dict(c)))
for n,b,c in sorted(rows,key=lambda r:-r[0]): print(n,b,c,sep='\t')
