import sqlite3, sys, collections, re
db = sys.argv[1]
c = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
q = lambda s, p=(): c.execute(s, p).fetchall()
ct = dict(q("select name,id from connection_type"))
print("connection types:", ct)
com = ct["COMMENTARY"]
# all prov2 commentary links into books that have a Seifim structure
seif_books = dict(q("select bookId, id from alt_toc_structure where key='Seifim'"))
print("Seifim books:", len(seif_books))
rows = q(f"""select l.targetBookId, l.targetLineId, l.sourceBookId, l.sourceLineId, bl.heRef, l.id
 from link l join line bl on bl.id=l.sourceLineId
 where l.baseProvenance=2 and l.connectionTypeId={com} and l.sourceBookId in (select id from book where title like 'שולחן ערוך%')""")
by_line = collections.defaultdict(list)
for tb, tl, sb, sl, href, lid in rows: by_line[(tb, tl)].append((sb, sl, href, lid))
amb = {k: v for k, v in by_line.items() if len({x[1] for x in v}) > 1}
print("lines with >1 prov2 commentary base line:", len(amb), " in books:", len({k[0] for k in amb}))
same = {k: v for k, v in amb.items() if len({x[0] for x in v}) == 1}
print("  of which all from one base book:", len(same))
# entries
ent = {}
for eid, sid, pid, txt, lineId in q("select e.id, e.structureId, e.parentId, t.text, e.lineId from alt_toc_entry e join tocText t on t.id=e.textId where e.structureId in (select id from alt_toc_structure where key='Seifim')"):
    ent[eid] = (sid, pid, txt, lineId)
lat = {}
for lineId, sid, eid in q("select lineId, structureId, altTocEntryId from line_alt_toc where structureId in (select id from alt_toc_structure where key='Seifim')"):
    lat[lineId] = eid
def seg(h):
    p = [s.strip() for s in h.split(',')] if h else []
    return p
bad=collections.Counter(); stat = collections.Counter(); per = collections.Counter(); perall = collections.Counter()
for (tb, tl), v in amb.items():
    perall[tb] += 1
    if tb not in seif_books: stat["no-seifim-structure"] += 1; continue
    eid = lat.get(tl)
    if eid is None: stat["line-not-in-seifim"] += 1; continue
    sid, pid, txt, anchor = ent[eid]
    m = re.fullmatch(r"(?:סעיף )?([א-ת]{1,4})", txt.strip())
    if not m: stat["entry-not-seif"] += 1; bad[tb]+=1; continue
    seif = m.group(1)
    bybook = collections.defaultdict(list)
    for x in v: bybook[x[0]].append(x)
    res = []
    for b, xs in bybook.items():
        if len({x[1] for x in xs}) < 2: continue
        match = [x for x in xs if seg(x[2]) and seg(x[2])[-1] == seif]
        if len({x[1] for x in match}) == 1: res.append("fixed")
        elif not match: res.append("nomatch")
        else:
            psimn = ent[pid][2] if pid in ent else None
            res.append("multi")
    if not res: stat["cross-book-only"] += 1; continue
    k = "+".join(sorted(set(res))); stat[k] += 1
    if res == ["fixed"] * len(res) and len(bybook) == 1: per[tb] += 1
for k, n in stat.most_common(): print(f"  {k}: {n}")
print("fully resolved lines (single base book):", sum(per.values()))

import subprocess
tsv={}
for l in open(sys.argv[2]).read().splitlines()[1:]:
    b,t,d,a=l.split("|"); tsv[int(b)]=(t,int(a))
print("book|title|tsv_amb|my_amb_SA|resolved|notseifleaf|hasSeifim")
for b in sorted(set(tsv)|set(perall), key=lambda b:-perall[b]):
    print(b, tsv.get(b,("?",0))[0][:30], tsv.get(b,("",0))[1], perall[b], per[b], bad[b], b in seif_books, sep="|")
