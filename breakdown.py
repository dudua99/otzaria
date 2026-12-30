import os, re, sys, collections
for d in sys.argv[1:]:
    s = collections.Counter(); n = collections.Counter()
    for f in os.listdir(d):
        p = os.path.join(d, f)
        if not os.path.isfile(p): continue
        k = re.sub(r'^[0-9a-f]{32}(\.[0-9]+)?', 'SEG', f)
        s[k] += os.path.getsize(p); n[k] += 1
    print('==', d, sum(s.values()))
    for k, v in s.most_common(): print(f'  {k:30s} {v:12d}  x{n[k]}')
