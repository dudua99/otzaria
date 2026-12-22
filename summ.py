import re,sys,collections
def load(p):
    d={}
    for l in open(p):
        if not l.startswith('MED'): continue
        m=re.match(r'MED kind=(\S+) q=(.*) counts_ms=(\S+) first_chunk_ms=(\S+) done_ms=(\S+) total=(\d+) n=(\d+)',l.strip())
        d[(m[1],m[2])]=(float(m[3]),float(m[4]),float(m[5]),int(m[6]),int(m[7]))
    return d
files=sys.argv[1:]
ds=[load(f) for f in files]
print('| סוג | שאילתה | '+' | '.join(f.split('/')[-1] for f in files)+' | תוצאות |')
print('|'+'---|'*(len(files)+3))
for k in ds[0]:
    vals=[d.get(k) for d in ds]
    tot={v[3] for v in vals if v}
    print(f'| {k[0]} | {k[1]} | '+' | '.join(f'{v[2]:.0f}' if v else '-' for v in vals)+f' | {"/".join(map(str,sorted(tot)))} |')
