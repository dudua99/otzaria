import re,sys,collections
rows=collections.defaultdict(list)
for line in open(sys.argv[1],encoding='utf-8'):
    m=re.search(r'run=(\d+) phase=(\w+) .*?linkWindows=(\d+)(?: loadingMs=(\d+))?.*counts=\{(.*)\}',line)
    if not m: continue
    run,ph,lw,lms,c=m.groups()
    d=dict((k.strip(),int(v)) for k,v in (x.split(':') for x in c.split(',') if ':' in x))
    rows[ph].append((int(run),int(lw),lms,d))
for ph in ['down1','up','down2','up2','down500','up500']:
    for run,lw,lms,d in rows.get(ph,[]):
        print(f"{ph}\trun{run}\twindows={lw}\twindowLines={d.get('db.linksInRange.lines',0)-d.get('tll.miss',0)}\ttllSeen={d.get('tll.missSeen',0)}\ttllMiss={d.get('tll.miss',0)}\tcontentSeen={d.get('content.missSeen',0)}\tcontentMiss={d.get('content.miss',0)}\tbuilds={d.get('build.commentaryItem',0)}\tloadingMs={lms}")
