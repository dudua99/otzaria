#!/usr/bin/env python3
"""Per-frame numeric analysis of a screen recording.
usage: analyze.py video.mkv [x y w h]  (crop in source pixels; default whole frame)
Prints state segments: runs of frames whose content is stable, with mean luma,
distance to the final frame, and the change magnitude between segments."""
import sys, subprocess, numpy as np
v=sys.argv[1]
crop = list(map(int, sys.argv[2:6])) if len(sys.argv)>=6 else None
W,H=240,135
vf = (f"crop={crop[2]}:{crop[3]}:{crop[0]}:{crop[1]}," if crop else "") + f"scale={W}:{H}:flags=area,format=gray"
probe = subprocess.run(['ffprobe','-v','error','-select_streams','v:0','-show_entries','frame=pts_time','-of','csv=p=0',v],capture_output=True,text=True).stdout.split()
ts=[float(x.strip(',')) for x in probe if x.strip(',')]
raw=subprocess.run(['ffmpeg','-v','error','-i',v,'-vf',vf,'-vsync','passthrough','-f','rawvideo','-'],capture_output=True).stdout
n=len(raw)//(W*H)
fr=np.frombuffer(raw[:n*W*H],np.uint8).reshape(n,H,W).astype(np.float32)
ts=ts[:n]
final=fr[-1]
prevd=[0.0]+[float(np.abs(fr[i]-fr[i-1]).mean()) for i in range(1,n)]
fin=[float(np.abs(fr[i]-final).mean()) for i in range(n)]
# drop identical duplicate frames (ffmpeg pads when capture is slower)
TH=float(sys.argv[6]) if len(sys.argv)>6 else 1.0
segs=[]; start=0
for i in range(1,n+1):
    if i==n or prevd[i]>TH:
        segs.append((start,i-1)); start=i
print(f"frames={n} duration={ts[-1]-ts[0]:.3f}s fps~{(n-1)/max(1e-9,ts[-1]-ts[0]):.1f} threshold={TH}")
print("seg  t_start  t_end   frames  ms     meanLuma  stdLuma  distToFinal  jumpIn  ink%  white%")
for k,(a,b) in enumerate(segs):
    m=fr[a:b+1].mean(axis=0)
    dur=(ts[b]-ts[a])*1000 + (1000/60)
    print(f"{k:3d}  {ts[a]-ts[0]:7.3f} {ts[b]-ts[0]:7.3f} {b-a+1:6d} {dur:6.0f}  {m.mean():8.1f} {m.std():8.1f} {np.abs(m-final).mean():11.2f}  {prevd[a]:6.2f}  {(fr[b]<90).mean()*100:5.1f} {(fr[b]>200).mean()*100:6.1f}")

# shift estimation between consecutive segments (on a finer grid of the same frames)
def best_shift(a,b,R=12):
    best=(1e9,0,0)
    for dy in range(-R,R+1):
        for dx in range(-R,R+1):
            A=a[max(0,dy):H+min(0,dy), max(0,dx):W+min(0,dx)]
            B=b[max(0,-dy):H+min(0,-dy), max(0,-dx):W+min(0,-dx)]
            e=float(np.abs(A-B).mean())
            if e<best[0]: best=(e,dx,dy)
    return best
print("\nboundary  t      rawDiff  bestShift(dx,dy in src px)  residual  verdict")
sx=(crop[2] if crop else 1920)/W; sy=(crop[3] if crop else 1080)/H
for k in range(1,len(segs)):
    a=fr[segs[k-1][1]]; b=fr[segs[k][0]]
    raw=float(np.abs(a-b).mean())
    e,dx,dy=best_shift(a,b)
    verdict = 'SHIFT' if (dx or dy) and e < raw*0.5 else ('CHANGE' if raw>15 else 'redraw')
    print(f"{k:5d}  {ts[segs[k][0]]-ts[0]:7.3f} {raw:7.2f}   ({dx*sx:+6.1f},{dy*sy:+6.1f})              {e:7.2f}   {verdict}")
