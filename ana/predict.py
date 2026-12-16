"""Predict the lib7315 rule on a seforim.db: which prov-2 links drop to 0. usage: predict.py db out.tsv [--noguard]"""
import sqlite3, sys, collections, re
db, out = sys.argv[1:3]; guard = "--noguard" not in sys.argv
c = sqlite3.connect(f"file:{db}?mode=ro", uri=True); q = lambda s, p=(): c.execute(s, p).fetchall()
V = dict(zip("אבגדהוזחטיכלמנסעפצקרשת", [1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400]))
def g(s):
    s = re.sub(r'["\'׳״]', '', s.strip())
    return sum(V[ch] for ch in s) if s and all(ch in V for ch in s) else None
LEAF = re.compile(r'(?:סעיף\s+)?([א-ת"\'׳״]{1,6})'); SIMAN = re.compile(r'סימן\s+([א-ת"\'׳״]{1,6})')
structs = dict(q("select id, bookId from alt_toc_structure where key='Seifim'"))
ent = {e: (s, p, t, ln) for e, s, p, t, ln in q("select e.id, e.structureId, e.parentId, t.text, e.lineId from alt_toc_entry e join tocText t on t.id=e.textId join alt_toc_structure s on s.id=e.structureId and s.key='Seifim'")}
lat = {(ln, s): e for ln, s, e in q("select lineId, structureId, altTocEntryId from line_alt_toc where structureId in (select id from alt_toc_structure where key='Seifim')")}
struct_of_book = {b: s for s, b in structs.items()}
links = q("""select l.id, l.targetBookId, l.targetLineId, l.sourceBookId, l.sourceLineId, bl.heRef
 from link l join line bl on bl.id = l.sourceLineId join connection_type ct on ct.id = l.connectionTypeId
 where ct.name='COMMENTARY' and l.baseProvenance=2 and l.targetBookId in (select bookId from alt_toc_structure where key='Seifim')
   and l.sourceBookId in (select id from book where title like 'שולחן ערוך%')""")
grp = collections.defaultdict(list)
for lid, tb, tl, sb, sl, h in links: grp[(tb, tl, sb)].append((lid, sl, h))
def addr(h):
    seg = [x.strip() for x in (h or '').split(',')]
    return (g(seg[-2]), g(seg[-1])) if len(seg) >= 3 else (None, None)
def siman_of(e):
    p = ent[e][1]
    while p is not None and p in ent:
        m = SIMAN.fullmatch(ent[p][2].strip())
        if m: return g(m.group(1))
        p = ent[p][1]
    return None
def leaf_seif(e):
    m = LEAF.fullmatch(ent[e][2].strip()); return g(m.group(1)) if m else None
lineidx = dict(q("select id, lineIndex from line where id in (select lineId from alt_toc_entry where lineId is not null and structureId in (select id from alt_toc_structure where key='Seifim'))"))
sibs = collections.defaultdict(list)
for e, (s, p, t, ln) in ent.items(): sibs[(s, p)].append(e)
prev_of = {}
for k, es in sibs.items():
    es.sort(key=lambda e: lineidx.get(ent[e][3], -1))
    for a, b in zip(es, es[1:]): prev_of[b] = a
anchor_cands = {}  # anchor lineId -> set of (siman, seif) of prov2 SA candidates, per base book
for (tb, tl, sb), xs in grp.items(): anchor_cands[(tl, sb)] = {addr(h) for _, _, h in xs}
def suspect(e, sb):
    if not guard: return False
    s, p, t, ln = ent[e]; pe = prev_of.get(e)
    if ln is None or pe is None: return False
    cands = anchor_cands.get((ln, sb), set())
    if len(cands) < 2: return False
    me, pv = leaf_seif(e), leaf_seif(pe)
    if me is None or pv is None or me >= pv: return False
    return any(seif == pv for _, seif in cands)
st = collections.Counter(); per = collections.Counter(); perlines = collections.Counter(); demote = []
for (tb, tl, sb), xs in grp.items():
    if len({sl for _, sl, _ in xs}) < 2: continue
    st["ambiguous"] += 1
    e = lat.get((tl, struct_of_book[tb]))
    if e is None: st["skip:no-seifim-entry"] += 1; continue
    seif = leaf_seif(e)
    if seif is None: st["skip:leaf-not-seif"] += 1; continue
    if suspect(e, sb): st["skip:suspect-leaf"] += 1; continue
    sim = siman_of(e)
    match = {sl for _, sl, h in xs if addr(h)[1] == seif and (sim is None or addr(h)[0] == sim)}
    if len(match) != 1: st[f"skip:match={len(match)}"] += 1; continue
    st["resolved"] += 1; perlines[tb] += 1
    for lid, sl, h in xs:
        if sl not in match: demote.append((lid, tb, tl, sb, h)); per[tb] += 1
for k, n in sorted(st.items()): print(k, n)
print("links demoted:", len(demote), "books:", len(per))
with open(out, "w") as f:
    f.write("linkId\ttargetBookId\ttargetLineId\tsourceBookId\tbaseHeRef\n")
    for r in sorted(demote): f.write("\t".join(map(str, r)) + "\n")
with open(out + ".perbook", "w") as f:
    f.write("bookId\tresolvedLines\tdemotedLinks\n")
    for b in sorted(perlines, key=lambda b: -perlines[b]): f.write(f"{b}\t{perlines[b]}\t{per[b]}\n")
