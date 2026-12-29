import sys, collections
def load(p):
    d = collections.OrderedDict()
    for l in open(p):
        f = l.rstrip('\n').split('\t')
        if len(f) < 4 or not f[0].isdigit(): continue
        e = d.setdefault(f[1], {'rows': [], 'n': 0, 'us': 0})
        if f[2] == 'N': e['n'] = int(f[3]); e['us'] = int(f[4])
        elif f[2] == '-1': e['rows'].append(('ERROR', f[4]))
        elif f[2] != '0': e['rows'].append((f[3], f[4]))
    return d
dev, br = load(sys.argv[1]), load(sys.argv[2])
same = top_changed = lost_q = new_q = errors = 0
lines = []
for q in dev:
    a, b = dev[q]['rows'], br.get(q, {'rows': []})['rows']
    if any(r[0] == 'ERROR' for r in b): errors += 1
    if a == b: same += 1; continue
    ta = a[0] if a else ('(none)', ''); tb = b[0] if b else ('(none)', '')
    books_a = list(dict.fromkeys(r[0] for r in a)); books_b = list(dict.fromkeys(r[0] for r in b))
    lost = [x for x in books_a if x not in books_b]
    new = [x for x in books_b if x not in books_a]
    if ta != tb: top_changed += 1
    if lost: lost_q += 1
    if new: new_q += 1
    lines.append(f'Q {q}\n  dev  top: {ta[0]} | {ta[1]}  (n={dev[q]["n"]})\n  br   top: {tb[0]} | {tb[1]}  (n={br[q]["n"]})\n  lost books: {lost[:8]}\n  new books: {new[:8]}')
print('queries', len(dev), 'identical', same, 'changed', len(dev) - same, 'top1 changed', top_changed, 'with lost books', lost_q, 'with new books', new_q, 'errors', errors)
md = sorted(e['us'] for e in dev.values()); mb = sorted(e['us'] for e in br.values())
print('median us dev %d branch %d; total s dev %.1f branch %.1f' % (md[len(md)//2], mb[len(mb)//2], sum(md)/1e6, sum(mb)/1e6))
open(sys.argv[3], 'w').write('\n'.join(lines) + '\n')
