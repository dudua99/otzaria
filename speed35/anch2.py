exec(open('/tmp/w/anch.py').read().split("for title in sys.argv[1:]:")[0])
import time
def run(title,label,sql,args):
  ts=[]
  for rep in range(4):
    t=time.time(); r=db.execute(sql,args).fetchall(); ts.append((time.time()-t)*1000)
  print(title,label,len(r),' '.join('%.1f'%x for x in ts))
arm2_nojoin=arm2.replace('JOIN line sl ON sl.id = l.sourceLineId JOIN book sb ON sb.id = l.sourceBookId\n','')
arm2_anchor_first=arm2.replace("WHERE ct.name IN (%s)"%ph, "WHERE EXISTS (SELECT 1 FROM link_anchor la0 WHERE la0.linkId = l.id AND la0.side = 1) AND ct.name IN (%s)"%ph)
for title in ['בראשית','שמות','ישעיהו','תהילים','ברכות','משנה ברורה']:
  r=db.execute('select id from book where title=?',(title,)).fetchone()
  if not r: print('no',title); continue
  bid=r[0]
  run(title,'arm1',arm1,[bid,0,60])
  run(title,'arm2',arm2,[bid,0,60]+types)
  run(title,'arm2-nojoin',arm2_nojoin,[bid,0,60]+types)
  run(title,'arm2-anchorfirst',arm2_anchor_first,[bid,0,60]+types)
