import sqlite3, sys, collections
db = sqlite3.connect(sys.argv[1])
MZ, AA, SA = 3875, 8576, 382
def toc(book):
    rows = db.execute("""select t.id, t.parentId, t.level, tt.text, l.lineIndex from tocEntry t
      join tocText tt on tt.id=t.textId left join line l on l.id=t.lineId where t.bookId=?""", (book,)).fetchall()
    ents = {r[0]: dict(id=r[0], parent=r[1], level=r[2], text=r[3].strip(), idx=r[4]) for r in rows}
    hs = sorted([e for e in ents.values() if e['idx'] is not None], key=lambda e: (e['idx'], e['level']))
    return ents, hs
def loc(ents, e):
    inner = None
    while e is not None:
        t = e['text']
        if t.startswith('סימן '): return (t, inner)
        if t.startswith('סעיף ') and inner is None: inner = t
        e = ents.get(e['parent'])
    return None
import bisect
class Idx:
    def __init__(s, book):
        s.ents, s.hs = toc(book); s.keys = [h['idx'] for h in s.hs]
        s.lines = {}
        for h in s.hs:
            t = h['text']
            if not (t.startswith('סימן ') or t.startswith('סעיף ')): continue
            l = loc(s.ents, h)
            if l is not None: s.lines.setdefault(l, h['idx'])
        s.headlines = set(s.keys)
    def at(s, line):
        i = bisect.bisect_right(s.keys, line)
        return None if i == 0 else loc(s.ents, s.hs[i-1])
def lines(book):
    return dict(db.execute("select lineIndex, id from line where bookId=?", (book,)).fetchall())
def sa_of(book):
    # book line index -> set of SA line indexes (SA -> book SUPER_COMMENTARY, exact)
    m = collections.defaultdict(set)
    for tl, sl in db.execute("""select t.lineIndex, s.lineIndex from link l join line t on t.id=l.targetLineId
        join line s on s.id=l.sourceLineId join connection_type ct on ct.id=l.connectionTypeId
        where l.sourceBookId=? and l.targetBookId=? and ct.name='SUPER_COMMENTARY'""", (SA, book)):
        m[tl].add(sl)
    return m
idx = {MZ: Idx(MZ), AA: Idx(AA)}
sa = {MZ: sa_of(MZ), AA: sa_of(AA)}
first_on_sa = {}
for b in (MZ, AA):
    d = {}
    for l, ss in sa[b].items():
        for s in ss: d[s] = min(d.get(s, 10**9), l)
    first_on_sa[b] = d
nlines = {b: db.execute("select count(*) from line where bookId=?", (b,)).fetchone()[0] for b in (MZ, AA)}
def base_near(b, line):
    # like baseLinksNear: look back up to 8 lines, stop at a heading line (no forward part here)
    for i in range(line, max(-1, line-9), -1):
        if i in sa[b]: return sa[b][i]
        if i in idx[b].headlines: return None
    return None
def seif_of(b, line):
    # SA seif of a target line: its own link, or the next lines until the next heading
    for i in range(line, line + 6):
        if i in sa[b]: return sa[b][i]
        if i != line and i in idx[b].headlines: break
    return None
def sa_siman(saline):
    return None
for lead, other in ((MZ, AA), (AA, MZ)):
    c = collections.Counter()
    for line in range(nlines[lead]):
        if line not in sa[lead]: c['no SA link on the line'] += 1; continue
        truth = set(sa[lead][line])
        c['lines with SA link'] += 1
        # dev
        p = idx[lead].at(line)
        dev = None if p is None else (idx[other].lines.get(p) or idx[other].lines.get((p[0], None)))
        if dev is None: c['dev: no target'] += 1
        else:
            s = seif_of(other, dev)
            if s and s & truth: c['dev: right seif'] += 1
            else: c['dev: other seif'] += 1
        # fix: first companion line on the same SA line
        tgt = [first_on_sa[other][s] for s in truth if s in first_on_sa[other]]
        if tgt: c['fix: right seif'] += 1
        else: c['fix: companion has no comment on this SA seif'] += 1
    print('lead', 'MZ' if lead == MZ else 'AA', dict(c))

if len(sys.argv) > 2:
    n = 0
    for line in range(nlines[MZ]):
        if line not in sa[MZ]: continue
        p = idx[MZ].at(line)
        if p is None or p[1] is None: continue
        dev = idx[AA].lines.get(p)
        if dev is None: continue
        s = seif_of(AA, dev)
        truth = sa[MZ][line]
        if s and s & truth: continue
        tgt = [first_on_sa[AA][x] for x in truth if x in first_on_sa[AA]]
        if not tgt: continue
        t = min(tgt)
        sah = db.execute("select heRef from line where bookId=382 and lineIndex=?", (min(truth),)).fetchone()[0]
        print(p, 'MZ line', line, '-> dev AA', dev, idx[AA].at(dev), '| SA', sah, '-> fix AA', t, idx[AA].at(t))
        n += 1
        if n >= 4: break
