import sys
exec(open('cmp_mine.py').read().split("dev, br = ")[0])
dev, a, b = load(sys.argv[1]), load(sys.argv[2]), load(sys.argv[3])
def newrows(x, q): 
    d=set(dev[q]['rows']); return [r for r in x.get(q,{'rows':[]})['rows'] if r not in d]
def lostrows(x, q):
    s=set(x.get(q,{'rows':[]})['rows']); return [r for r in dev[q]['rows'] if r not in s]
ca=cb=0; la=lb=0
for q in dev:
    na, nb = newrows(a,q), newrows(b,q)
    if na: ca+=1
    if nb: cb+=1
    if lostrows(a,q): la+=1
    if lostrows(b,q): lb+=1
    if nb or (na and not nb and len(sys.argv)>4):
        print('Q', q, '| new in B:', [r[1] for r in nb][:5], '| lost in B:', [r[1] for r in lostrows(b,q)][:3])
print('queries', len(dev), 'with new rows: A', ca, 'B', cb, '; with lost rows: A', la, 'B', lb)
