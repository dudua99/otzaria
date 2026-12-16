"""ID-independent comparison of the alt-toc tables of two seforim.db files.
usage: altcmp.py v1.db v2.db out_prefix
Every structure is keyed by (bookId, key); every entry by (bookId, key, ordinal in the structure by id).
An entry's content = (level, text, lineId, parent ordinal, isLastChild, hasChildren, number).
line_alt_toc rows are compared as (lineId, bookId, key, entry ordinal).
Reports which (bookId,key) structures differ in content, and how many rows differ only by id."""
import sqlite3, sys, collections
def load(p):
    c = sqlite3.connect(f"file:{p}?mode=ro", uri=True)
    st = {sid: (b, k) for sid, b, k in c.execute("select id, bookId, key from alt_toc_structure")}
    titles = {sid: (t, h) for sid, t, h in c.execute("select id, title, heTitle from alt_toc_structure")}
    num = dict(c.execute("select altTocEntryId, number from alt_toc_entry_number"))
    ents = collections.defaultdict(list)
    for r in c.execute("select e.id, e.structureId, e.parentId, t.text, e.level, e.lineId, e.isLastChild, e.hasChildren from alt_toc_entry e join tocText t on t.id = e.textId order by e.id"):
        ents[r[1]].append(r)
    canon = {}; content = {}; eid2key = {}
    for sid, rows in ents.items():
        sk = st[sid]
        ordn = {r[0]: i for i, r in enumerate(rows)}
        for r in rows: eid2key[r[0]] = (sk, ordn[r[0]])
        content[sk] = [(r[4], r[3], r[5], ordn.get(r[2]), r[6], r[7], num.get(r[0])) for r in rows]
    for sid, sk in st.items(): content.setdefault(sk, [])
    lat = collections.defaultdict(set)
    for lineId, sid, eid in c.execute("select lineId, structureId, altTocEntryId from line_alt_toc"):
        k = eid2key.get(eid, (st.get(sid), None))
        lat[k[0]].add((lineId, k[1]))
    stid = {v: k for k, v in st.items()}
    return st, content, lat, stid, titles, c
a = load(sys.argv[1]); b = load(sys.argv[2]); out = sys.argv[3]
sa, ca, la, ia, ta, _ = a; sb, cb, lb, ib, tb, _ = b
keys = sorted(set(ca) | set(cb))
same = diff = 0; idshift = 0; rep = open(out + "_structures.tsv", "w")
rep.write("bookId\tkey\tv1_structId\tv2_structId\tv1_entries\tv2_entries\tv1_line_alt_toc\tv2_line_alt_toc\tcontent\n")
for k in keys:
    x = ca.get(k); y = cb.get(k); lx = la.get(k, set()); ly = lb.get(k, set())
    s1 = ia.get(k); s2 = ib.get(k)
    eq = x == y and lx == ly and (ta.get(s1) == tb.get(s2))
    if eq:
        same += 1
        if s1 != s2: idshift += 1
    else:
        diff += 1
    if not eq or s1 != s2:
        rep.write(f"{k[0]}\t{k[1]}\t{s1}\t{s2}\t{len(x or [])}\t{len(y or [])}\t{len(lx)}\t{len(ly)}\t{'IDENTICAL (ids only)' if eq else 'DIFFERENT'}\n")
print(f"structures (bookId,key): {len(keys)}; identical content {same} (of which structure id changed: {idshift}); different {diff}")
for k in keys:
    x = ca.get(k); y = cb.get(k)
    if x != y or la.get(k, set()) != lb.get(k, set()):
        print("DIFFERENT:", k, "v1 entries", len(x or []), "v2 entries", len(y or []), "v1 leaves", sum(1 for e in (x or []) if not e[5]), "v2 leaves", sum(1 for e in (y or []) if not e[5]), "line_alt_toc", len(la.get(k, set())), "->", len(lb.get(k, set())))
