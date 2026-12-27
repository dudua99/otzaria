import sys,json
for fn in sys.argv[1:]:
  for l in open(fn, errors='replace'):
    if not l.startswith('HTPHASE '): continue
    d=json.loads(l[8:])
    tf=d['timersFired']; rp=sum(v for k,v in tf.items() if '_onReadingPosition' in k)
    print(f"{fn.split('/')[-1]:8s} {d['phase']:22s} frames {d['frames']:3d} builds {d['builds']:6d} buildMsMax {d['buildMsMax']:7.1f} sum {d['buildMsSum']:7.1f} tasks {d['tasks']:5d} readingPosTimers {rp}")
