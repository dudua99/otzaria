import sys
a=open(sys.argv[1],'rb').read(); b=open(sys.argv[2],'rb').read(); w=int(sys.argv[3])
pts=[(i//4%w, i//4//w, a[i:i+4].hex(), b[i:i+4].hex()) for i in range(0,len(a),4) if a[i:i+4]!=b[i:i+4]]
xs=[p[0] for p in pts]; ys=[p[1] for p in pts]
print(len(pts), 'bbox x', min(xs), max(xs), 'y', min(ys), max(ys))
for p in pts[:30]: print(p)
