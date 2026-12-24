#!/usr/bin/env python3
"""pixcmp.py <dirA> <dirB> — count differing pixels per shot (same file names)."""
import os, sys
a, b = sys.argv[1], sys.argv[2]
fa = sorted(f for f in os.listdir(a) if f.endswith('.rgba'))
fb = set(os.listdir(b))
tot = 0
for f in fa:
    if f not in fb:
        print(f"{f}\tMISSING in B"); tot += 1; continue
    x = open(os.path.join(a, f), 'rb').read(); y = open(os.path.join(b, f), 'rb').read()
    if len(x) != len(y):
        print(f"{f}\tSIZE {len(x)} vs {len(y)}"); tot += 1; continue
    diff = sum(1 for i in range(0, len(x), 4) if x[i:i+4] != y[i:i+4])
    print(f"{f}\t{diff}")
    tot += diff > 0
for f in sorted(fb - set(fa)):
    if f.endswith('.rgba'): print(f"{f}\tMISSING in A"); tot += 1
print(f"shots differing: {tot} of {len(fa)}")
