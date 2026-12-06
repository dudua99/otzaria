import sys, subprocess, numpy as np
v=sys.argv[1]; t1=float(sys.argv[2]); t2=float(sys.argv[3])
def grab(t):
    raw=subprocess.run(['ffmpeg','-v','error','-ss',str(t),'-i',v,'-frames:v','1','-vf','scale=480:258:flags=area,format=gray','-f','rawvideo','-'],capture_output=True).stdout
    return np.frombuffer(raw,np.uint8).reshape(258,480).astype(np.float32)
a,b=grab(t1),grab(t2); d=np.abs(a-b)>25
print(f"changed px: {d.mean()*100:.1f}%")
if d.any():
    ys,xs=np.where(d); print("bbox (src px): x %d-%d  y %d-%d"%(xs.min()*4,xs.max()*4,ys.min()*4,ys.max()*4))
    # coarse grid 8x6 of changed fraction
    for gy in range(6):
        print(' '.join('%3d'%(d[gy*43:(gy+1)*43, gx*60:(gx+1)*60].mean()*100) for gx in range(8)))
print("mean luma rows (top 120px bands):", [round(float(a[i*6:(i+1)*6].mean()),0) for i in range(5)], [round(float(b[i*6:(i+1)*6].mean()),0) for i in range(5)])
