"""lib7611 analysis on v1/v2 (plain, before compression). usage: ana7611.py v1.db v2.db"""
import sqlite3, sys, collections
a, b = sys.argv[1:3]
con = sqlite3.connect(f"file:{a}?mode=ro", uri=True)
con.execute(f"ATTACH 'file:{b}?mode=ro' AS v2")
q = lambda s, p=(): con.execute(s, p).fetchall()
boaz = q("select id, title from v2.book where collectiveTitleHe='בועז' order by id")
yachin = q("select id, title from v2.book where collectiveTitleHe='יכין' order by id")
bz = {i for i, _ in boaz}; yc = {i for i, _ in yachin}
print(f"Boaz books {len(boaz)}, Yachin books {len(yachin)}")
ids = ",".join(map(str, bz | yc))
# structures
for db in ("main", "v2"):
    r = q(f"select s.key, s.heTitle, count(distinct s.id) from {db}.alt_toc_structure s where s.bookId in ({ids}) group by 1,2")
    print(db, "structures", r)
def leaves(db, bid):
    return q(f"""select l.heRef, tt.text from {db}.alt_toc_structure s join {db}.alt_toc_entry e on e.structureId=s.id
      join {db}.tocText tt on tt.id=e.textId join {db}.line l on l.id=e.lineId
      where s.bookId=? and s.key='Seifim' and e.hasChildren=0 order by l.lineIndex""", (bid,))
tot = collections.Counter()
for bid, title in boaz:
    l1, l2 = leaves("main", bid), leaves("v2", bid)
    tot["v1 leaves"] += len(l1); tot["v2 leaves"] += len(l2)
    notes = q("select count(*) from v2.line where bookId=? and heRef like ?", (bid, title + ", %, %"))[0][0]
    tot["v2 notes with 2-part heRef"] += notes
    bad = [x for x in l2 if x[0].split(", ")[-1] != x[1]]
    tot["v2 leaf != heRef tail"] += len(bad)
print(dict(tot))
# anchors
def anchors(db, yid=None):
    return q(f"""select k.id, sl.heRef, tl.heRef, a.side, a.charStart, a.charEnd, a.label, sl.charCount
      from {db}.link k join {db}.link_anchor a on a.linkId=k.id join {db}.line sl on sl.id=k.sourceLineId join {db}.line tl on tl.id=k.targetLineId
      where k.sourceBookId in ({",".join(map(str,yc))}) and k.targetBookId in ({",".join(map(str,bz))}) order by k.id""")
a1, a2 = anchors("main"), anchors("v2")
print("Yachin->Boaz anchors v1", len(a1), "v2", len(a2))
side = collections.Counter(x[3] for x in a2); print("v2 sides", side)
endmismatch = [x for x in a2 if x[4] != x[7]]
print("v2 anchors whose charStart != source line charCount:", len(endmismatch), endmismatch[:5])
lbl = [x for x in a2 if x[2].split(", ")[-1] != x[6]]
print("v2 anchor label != Boaz heRef tail:", len(lbl))
links = q(f"""select count(*), sum(case when exists(select 1 from v2.link_anchor a where a.linkId=k.id and a.side=0) then 1 else 0 end)
  from v2.link k join v2.connection_type c on c.id=k.connectionTypeId
  where c.name='COMMENTARY' and k.sourceBookId in ({",".join(map(str,yc))}) and k.targetBookId in ({",".join(map(str,bz))})""")
print("Yachin->Boaz COMMENTARY links (v2), anchored:", links)
# samples: chapter 1 of 5 tractates
for name in ("ברכות", "שבת", "כלים", "אהלות", "קינים"):
    row = [x for x in boaz if x[1].endswith(" " + name)]
    if not row: print("no", name); continue
    bid, title = row[0]
    l1 = dict(leaves("main", bid)); l2 = leaves("v2", bid)
    ch1 = [(h, l1.get(h), t) for h, t in l2 if h.startswith(title + ", א, ")]
    print(f"\n== {title} ({bid}) chapter א: heRef | v1 label | v2 label")
    for h, o, n in ch1: print(f"  {h} | {o} | {n}")
    an = [x for x in a2 if x[2].startswith(title + ", א, ")]
    print("  Yachin anchors:", [(x[1], x[4], x[6]) for x in an])
