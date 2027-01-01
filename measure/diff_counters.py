import json, sys
rows = [json.loads(l) for l in open(sys.argv[1]) if l.startswith('{')]
a0, a1 = int(sys.argv[2]), int(sys.argv[3])
pick = lambda t: min(rows, key=lambda r: abs(r['t'] - t))
A, B = pick(a0), pick(a1)
print(f"window t={A['t']}..{B['t']}s frames {B['frames'] - A['frames']}")
d = {k: v - A['fires'].get(k, 0) for k, v in B['fires'].items() if v - A['fires'].get(k, 0) > 0}
for k, v in sorted(d.items(), key=lambda x: -x[1]): print(v, k)
