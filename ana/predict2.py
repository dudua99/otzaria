"""lib7315 rule v2 (range-aware). usage: predict2.py db out.tsv"""
import sqlite3, sys, collections, re
db, out = sys.argv[1:3]
c = sqlite3.connect(f"file:{db}?mode=ro", uri=True); q = lambda s, p=(): c.execute(s, p).fetchall()
V = dict(zip("אבגדהוזחטיכלמנסעפצקרשת", [1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400]))
def g(s):
    s = re.sub(r'["\'׳״ ]', '', s.strip())
    return sum(V[ch] for ch in s) if s and all(ch in V for ch in s) else None
LEAF = re.compile(r'(?:סעיף\s+)?([א-ת"\'׳״]{1,6})'); SIMAN = re.compile(r'סימן\s+([א-ת"\'׳״]{1,6})')
def addr(h):
    seg = [x.strip() for x in (h or '').split(',')]
    return (g(seg[-2]), g(seg[-1])) if len(seg) >= 3 else (None, None)
SUS=[]; st = collections.Counter(); demote_all = []; perbook = collections.Counter(); perlinks = collections.Counter()
for sid, book in q("select id, bookId from alt_toc_structure where key='Seifim' order by bookId"):
    rows = q("""select k.id, tl.lineIndex, coalesce(r.endLineIndex, tl.lineIndex), k.sourceBookId, k.sourceLineId, bl.heRef,
                exists(select 1 from link_range r0 where r0.linkId=k.id and r0.side=0)
             from link k join connection_type c on c.id=k.connectionTypeId join book sb on sb.id=k.sourceBookId
             join line bl on bl.id=k.sourceLineId join line tl on tl.id=k.targetLineId
             left join link_range r on r.linkId=k.id and r.side=1
             where k.targetBookId=? and k.baseProvenance=2 and c.name='COMMENTARY' and sb.title like 'שולחן ערוך%'""", (book,))
    if not rows: continue
    groups = collections.defaultdict(list)   # (lineIndex, baseBook) -> links
    span = {}
    for lid, s, e, sb, sl, h, srcRange in rows:
        span[lid] = (s, e, sb)
        for L in range(s, e + 1): groups[(L, sb)].append((lid, sl, h, srcRange))
    ent = {e: (p, t, ln) for e, p, t, ln in q("select e.id, e.parentId, t.text, l.lineIndex from alt_toc_entry e join tocText t on t.id=e.textId left join line l on l.id=e.lineId where e.structureId=?", (sid,))}
    lat = dict(q("select l.lineIndex, a.altTocEntryId from line_alt_toc a join line l on l.id=a.lineId where a.structureId=?", (sid,)))
    sib = collections.defaultdict(list)
    for e, (p, t, ln) in ent.items():
        if ln is not None: sib[p].append(e)
    prev = {}
    for es in sib.values():
        es.sort(key=lambda e: ent[e][2])
        for a, b in zip(es, es[1:]): prev[b] = a
    def seif_of(e):
        m = LEAF.fullmatch(ent[e][1].strip()); return g(m.group(1)) if m else None
    def siman_of(e):
        p = ent[e][0]
        while p is not None and p in ent:
            m = SIMAN.fullmatch(ent[p][1].strip())
            if m: return g(m.group(1))
            p = ent[p][0]
        return None
    def ambiguous(xs): return len({x[1] for x in xs}) > 1
    def suspect(e, seif, sb):
        pe = prev.get(e); anchor = ent[e][2]
        if pe is None or anchor is None: return False
        pv = seif_of(pe)
        if pv is None or seif >= pv: return False
        xs = groups.get((anchor, sb), [])
        return ambiguous(xs) and any((addr(x[2])[1] or 0) >= pv for x in xs)
    outside = collections.defaultdict(set); keep = collections.defaultdict(set)  # linkId -> lines where outside / must keep
    resolved_lines = []
    for (L, sb), xs in groups.items():
        if not ambiguous(xs):
            for x in xs: keep[x[0]].add(L)
            continue
        st["ambiguous"] += 1
        def skip(k):
            st["skip:" + k] += 1
            for x in xs: keep[x[0]].add(L)
        e = lat.get(L)
        if e is None or e not in ent: skip("no-leaf"); continue
        seif = seif_of(e)
        if seif is None: skip("leaf-not-seif"); continue
        if any(x[3] for x in xs): skip("base-side-range"); continue
        if suspect(e, seif, sb): skip("citation-opened-leaf"); SUS.append((book, L, ent[e][2], ent[e][1], ent[prev[e]][1], sorted({addr(x[2]) for x in xs}))); continue
        sim = siman_of(e)
        inside = {x[1] for x in xs if addr(x[2])[1] == seif and (sim is None or addr(x[2])[0] == sim)}
        if len(inside) != 1: skip(f"match={len(inside)}"); continue
        for x in xs:
            (keep if x[1] in inside else outside)[x[0]].add(L)
        resolved_lines.append((L, sb))
    dem = {lid for lid in outside if not keep[lid]}
    st["links kept: outside here but a base elsewhere in their range"] += len([l for l in outside if keep[l]])
    # a line counts as resolved when all its outside links really drop
    for L, sb in resolved_lines:
        xs = groups[(L, sb)]
        if len({x[1] for x in xs if x[0] not in dem}) == 1: st["resolved"] += 1; perbook[book] += 1
        else: st["resolved-blocked-by-range"] += 1
    for lid in dem:
        s, e, sb = span[lid]; demote_all.append((lid, book, s, e, sb)); perlinks[book] += 1
for k, n in sorted(st.items()): print(k, n)
print("links demoted:", len(demote_all), "books:", len(perlinks))
with open(out, "w") as f:
    f.write("linkId\tbookId\ttargetLineIndex\ttargetEndLineIndex\tbaseBookId\n")
    for r in sorted(demote_all): f.write("\t".join(map(str, r)) + "\n")
with open(out + ".perbook", "w") as f:
    f.write("bookId\tresolvedLines\tdemotedLinks\n")
    for b in sorted(perlinks, key=lambda b: -perbook[b]): f.write(f"{b}\t{perbook[b]}\t{perlinks[b]}\n")

with open(out + ".suspect", "w") as f:
    for r in SUS: f.write("\t".join(map(str, r)) + "\n")
