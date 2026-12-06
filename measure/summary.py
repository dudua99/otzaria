#!/usr/bin/env python3
"""For each recording: find the first content frame of the PDF (end of the long loading phase), then list every
later visual change in the PDF area with its kind (SHIFT = same content displaced; REDRAW = same place, different
pixels) and how long the displaced state lasted. usage: summary.py run1 run2 ... (names in /root/meas/out)"""
import sys, subprocess, numpy as np
W,H=240,135; X,Y,CW,CH=0,96,1829,936
sx=CW/W; sy=CH/H
def frames(v):
    probe=subprocess.run(['ffprobe','-v','error','-select_streams','v:0','-show_entries','frame=pts_time','-of','csv=p=0',v],capture_output=True,text=True).stdout.split()
    ts=[float(x.strip(',')) for x in probe if x.strip(',')]
    raw=subprocess.run(['ffmpeg','-v','error','-i',v,'-vf',f'crop={CW}:{CH}:{X}:{Y},scale={W}:{H}:flags=area,format=gray','-vsync','passthrough','-f','rawvideo','-'],capture_output=True).stdout
    n=len(raw)//(W*H); return np.frombuffer(raw[:n*W*H],np.uint8).reshape(n,H,W).astype(np.float32), np.array(ts[:n])
def shift(a,b,R=12):
    best=(float(np.abs(a-b).mean()),0,0)
    for dy in range(-R,R+1):
        for dx in range(-R,R+1):
            if not dx and not dy: continue
            A=a[max(0,dy):H+min(0,dy), max(0,dx):W+min(0,dx)]; B=b[max(0,-dy):H+min(0,-dy), max(0,-dx):W+min(0,-dx)]
            e=float(np.abs(A-B).mean())
            if e<best[0]: best=(e,dx,dy)
    return best
for arg in sys.argv[1:]:
    name=arg.split('@')[0]; t_min=float(arg.split('@')[1]) if '@' in arg else 1.5
    fr,ts=frames(f'/root/meas/out/{name}.mkv'); ts=ts-ts[0]; n=len(fr)
    d=np.array([0.0]+[float(np.abs(fr[i]-fr[i-1]).mean()) for i in range(1,n)])
    # loading phase = longest run without a change > 3 that starts after the window appeared (t>1.5s)
    ch=[i for i in range(1,n) if d[i]>3.0]
    runs=[(ch[k],ch[k+1]) for k in range(len(ch)-1)]
    load=max((r for r in runs if ts[r[0]]>t_min), key=lambda r: ts[r[1]]-ts[r[0]])
    first=load[1]  # first content frame
    events=[i for i in ch if i>first]
    out=[]
    for i in events:
        e,dx,dy=shift(fr[i-1],fr[i])
        kind='SHIFT' if (dx or dy) and e<d[i]*0.6 else 'REDRAW'
        out.append(f"{ts[i]-ts[first]:.2f}s {kind}{'(%+.0f,%+.0f)px'%(dx*sx,dy*sy) if kind=='SHIFT' else ''} d={d[i]:.1f}")
    tail=ts[-1]-ts[first]
    nshift=sum(1 for o in out if 'SHIFT' in o)
    print(f"{name}: content@{ts[first]:.2f}s observed {tail:.1f}s after; events={len(out)} shifts={nshift}")
    for o in out: print('    '+o)
