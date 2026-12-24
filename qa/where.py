import numpy as np,sys
v,w,h=sys.argv[1],int(sys.argv[2]),int(sys.argv[3])
F=np.stack([np.fromfile(f'/root/q/{v}-{i}.raw',np.uint8).reshape(h,w,4) for i in range(61)]).astype(np.int16)
static=(F==F[0]).all(axis=(0,3)); flat=(F[0]==F[0][0,0]).all(axis=2); excl=static&~flat
near=np.zeros_like(excl)
for dy in range(-3,4):
  for dx in range(-3,4):
    near|=np.roll(np.roll(excl,dy,0),dx,1)
for i in range(1,61):
  if np.abs(F[i]-F[i-1]).max()==0: continue
  k=1; d=np.abs(F[i][0:h-k]-F[i-1][k:h]).max(axis=2); m=~(excl[0:h-k]|excl[k:h]); d[~m]=0
  ys,xs=np.nonzero(d>2)
  if not len(ys): print(i,'clean'); continue
  nn=near[ys,xs]
  far_y,far_x=ys[~nn],xs[~nn]
  print(i,'px>2:',len(ys),'within 3px of pinned:',int(nn.sum()),'far:',len(far_y), ('rows %d-%d cols %d-%d'%(far_y.min(),far_y.max(),far_x.min(),far_x.max())) if len(far_y) else '')
