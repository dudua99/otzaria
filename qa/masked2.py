# usage: masked.py <variant>  — frames all-<variant>-0..60.raw (875x577 RGBA, מראה, dpr 1.25, steps of 0.1 logical px)
import numpy as np,sys
v=sys.argv[1]; w,h=int(sys.argv[2]),int(sys.argv[3])
F=np.stack([np.fromfile(f'/root/q/{v}-{i}.raw',np.uint8).reshape(h,w,4) for i in range(61)]).astype(np.int16)
static=(F==F[0]).all(axis=(0,3))            # pixel identical in all 61 frames
flat=(F[0]==F[0][0,0]).all(axis=2)           # background colour in frame 0
excl=static&~flat                            # non-background, never moves = not scrolled content
tog_exact=tog_tol=0; worst=[]; moved_px=[]
for i in range(1,61):
  best=None
  for k in range(0,3):
    a=F[i][0:h-k]; b=F[i-1][k:h]
    m=~(excl[0:h-k]|excl[k:h])
    d=np.abs(a-b).max(axis=2)[m]
    r=(int((d>0).sum()),int((d>2).sum()),int(d.max()),k)
    if best is None or r[:2]<best[:2]: best=r
  if best[0]==0: tog_exact+=1
  if best[1]==0: tog_tol+=1
  worst.append(best)
print(f'{v}: static non-background pixels excluded: {int(excl.sum())}')
print(f'{v}: together exact {tog_exact}/60, together within 2 levels {tog_tol}/60')
print(f'{v}: worst step (px>0, px>2, maxdiff, k):', max(worst,key=lambda r:r[1]))
print(f'{v}: median px>2 per step:', int(np.median([r[1] for r in worst])))
