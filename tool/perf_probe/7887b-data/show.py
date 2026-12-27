import sys,json
for fn in sys.argv[1:]:
  for l in open(fn):
    d=json.loads(l); print(fn.split('/')[-1][:-6], d['label'], 'tasks/s %.0f'%d.get('tasksPerSec',0),'polls',d['polls'],'/',d['expectedPolls'],'p50 %.1f p90 %.1f max %.0f'%(d['intervalP50'],d['intervalP90'],d['intervalMax']),'gaps>50',d['gaps>50'],'>100',d['gaps>100'],'blocked %.0f%%'%(100*d['blockedShare']),'frames',d['frames'],'build p50 %.1f p90 %.1f max %.1f'%(d['buildP50'],d['buildP90'],d['buildMax']),'moved %.0f'%d['movedPx'], 'view', d.get('viewMoved'), 'sem', d.get('semantics'))
