"""usage: ana.py v1.db v2.db out_prefix  -- per-book ambiguous declared-base lines and links 2->0"""
import sqlite3, sys, collections
a, b, out = sys.argv[1:4]
con = sqlite3.connect(f"file:{a}?mode=ro", uri=True); con.execute(f"ATTACH 'file:{b}?mode=ro' AS v2")
ct = con.execute("select id from connection_type where name='COMMENTARY'").fetchone()[0]
sa = "(select id from {db}.book where title like 'שולחן ערוך%')"
def amb(db):
    q = f"""select targetBookId, count(*) from (select targetBookId, targetLineId, sourceBookId from {db}.link
      where connectionTypeId={ct} and baseProvenance=2 and sourceBookId in {sa.format(db=db)}
      group by targetLineId, sourceBookId having count(*)>1) group by targetBookId"""
    return dict(con.execute(q).fetchall())
A1, A2 = amb("main"), amb("v2")
ch = con.execute("""select x.targetBookId, x.sourceBookId, x.baseProvenance, y.baseProvenance, count(*), count(distinct x.targetLineId)
  from main.link x join v2.link y on x.id=y.id where x.baseProvenance is not y.baseProvenance group by 1,2,3,4""").fetchall()
other = con.execute("""select count(*) from main.link x join v2.link y on x.id=y.id where
  x.sourceBookId is not y.sourceBookId or x.targetBookId is not y.targetBookId or x.sourceLineId is not y.sourceLineId
  or x.targetLineId is not y.targetLineId or x.targetLineIndex is not y.targetLineIndex or x.targetBookOrderIndex is not y.targetBookOrderIndex
  or x.connectionTypeId is not y.connectionTypeId""").fetchone()[0]
title = dict(con.execute("select id,title from main.book").fetchall())
L = collections.Counter(); LL = collections.Counter()
with open(out + "link_per_book.tsv", "w") as f:
    f.write("commentary book\ttitle\tbase book\tbase title\tprov v1->v2\tlinks\tcommentary lines\n")
    for t, s, p1, p2, n, nl in sorted(ch, key=lambda r: -r[4]):
        f.write(f"{t}\t{title.get(t)}\t{s}\t{title.get(s)}\t{p1}->{p2}\t{n}\t{nl}\n"); L[t] += n
with open(out + "ambiguous-per-book-v1-v2.tsv", "w") as f:
    f.write("bookId\ttitle\tambiguous_v1\tambiguous_v2\tlinks_changed\n")
    for k in sorted(set(A1) | set(A2), key=lambda k: -A1.get(k, 0)):
        f.write(f"{k}\t{title.get(k)}\t{A1.get(k,0)}\t{A2.get(k,0)}\t{L.get(k,0)}\n")
print("prov changes:", [(p1, p2, sum(r[4] for r in ch if (r[2], r[3]) == (p1, p2))) for p1, p2 in sorted({(r[2], r[3]) for r in ch})])
print("links changed total", sum(r[4] for r in ch), "books", len(L), "commentary lines", sum(r[5] for r in ch))
print("links with other columns changed:", other)
print(f"ambiguous v1: {sum(A1.values())} lines in {len(A1)} books; v2: {sum(A2.values())} in {len(A2)} books")
