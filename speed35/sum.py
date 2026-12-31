import re,sys,collections
def parse(path):
  res=[];cur=None
  for l in open(path,encoding='utf-8',errors='replace'):
    l=l.rstrip('\n')
    m=re.match(r'\[S35\] act (\S.*) (\d+)$',l)
    if m: cur=dict(name=m.group(1),t0=int(m.group(2)),start=None,fin=None,pre=0,post=0,toc=None); continue
    if not cur: continue
    m=re.match(r'\[S35\] phase content \d+ (\d+)$',l)
    if m and cur['start'] is None: cur['start']=int(m.group(1))
    m=re.match(r'\[S35\] finish \S+ \d+ (\d+)$',l)
    if m and cur['fin'] is None: cur['fin']=int(m.group(1))
    m=re.match(r'\[S35\] db (req|batch|temp) (\S+)',l)
    if m and not (m.group(1)=='req' and m.group(2)=='batch'):
      if cur['fin'] is None: cur['pre']+=1
      else: cur['post']+=1
    m=re.match(r'\[S35\] toc n=(\d+) read=(\d+)',l)
    if m and cur['toc'] is None: cur['toc']=(int(m.group(1)),int(m.group(2))//1000)
    m=re.search(r'\] \S+ (\S+\|.*) (cold|warm)#\d+ reaction=(\S+) content=(\S+).*ui_cpu=(\S+)',l)
    if m:
      f=lambda x: -1 if x=='null' else float(x)
      c=cur; ms=lambda a,b: (b-a)//1000 if a and b else -1
      res.append(dict(name=m.group(1),kind=m.group(2),content=f(m.group(4)),ui=f(m.group(5)),pre_bloc=ms(c['t0'],c['start']),bloc=ms(c['start'],c['fin']),after=(f(m.group(4))-ms(c['t0'],c['fin'])) if c['fin'] and f(m.group(4))>0 else -1,pre=c['pre'],post=c['post'],toc=c['toc']))
      cur=None
  return res
if __name__=='__main__':
  for r in parse(sys.argv[1]):
    print('%-34s %-4s content=%5.0f  until-load=%3d load=%3d after-load=%4.0f  db-before=%d db-after=%d toc=%s'%(r['name'][:34],r['kind'],r['content'],r['pre_bloc'],r['bloc'],r['after'],r['pre'],r['post'],r['toc']))
