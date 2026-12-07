#!/usr/bin/env python3
"""States of the screen from the first non-black frame until the final frame.
For each stable state: start (ms after first window frame), duration, % of screen differing from the final frame,
bbox of the difference (src px), and whether the difference is confined to the centred LoadingIndicator rect.
usage: txtstates.py video.mkv"""
import sys, subprocess, numpy as np
v=sys.argv[1]; W,H=480,270; S=4
probe=subprocess.run(['ffprobe','-v','error','-select_streams','v:0','-show_entries','frame=pts_time','-of','csv=p=0',v],capture_output=True,text=True).stdout.split()
ts=np.array([float(x.strip(',')) for x in probe if x.strip(',')])
raw=subprocess.run(['ffmpeg','-v','error','-i',v,'-vf',f'scale={W}:{H}:flags=area,format=gray','-vsync','passthrough','-f','rawvideo','-'],capture_output=True).stdout
n=len(raw)//(W*H); fr=np.frombuffer(raw[:n*W*H],np.uint8).reshape(n,H,W).astype(np.int16); ts=ts[:n]
final=fr[-1]
first=next(i for i in range(n) if fr[i].mean()>5)
segs=[]; a=first
for i in range(first+1,n+1):
    if i==n or (np.abs(fr[i]-fr[i-1])>25).mean()>0.0005:
        segs.append((a,i-1)); a=i
t0=ts[first]
print(f"{v}: first window frame at {t0-ts[0]:.3f}s; {len(segs)} states")
for (a,b) in segs:
    d=np.abs(fr[b]-final)>25; pct=d.mean()*100
    if d.any():
        ys,xs=np.where(d); bb=(xs.min()*S,xs.max()*S,ys.min()*S,ys.max()*S)
    else: bb=None
    centre = bb is not None and pct<5 and bb[0]<=870 and bb[1]>=1040 and bb[2]<=450 and bb[3]>=590
    dur=(ts[b]-ts[a])*1000+1000/60
    print(f"  +{(ts[a]-t0)*1000:6.0f}ms  {dur:6.0f}ms  diffFinal {pct:5.2f}%  bbox {bb}  {'INDICATOR' if centre else ''}")
