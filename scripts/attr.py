"""Attribute every changed row in cmp_rows.tsv to a book. usage: attr.py v1.db v2.db cmp_rows.tsv"""
import sqlite3, sys, ast, collections
a, b, tsv = sys.argv[1:4]
con = sqlite3.connect(f"file:{b}?mode=ro", uri=True)
con.execute(f"ATTACH 'file:{a}?mode=ro' AS v1")
q = lambda s, p=(): con.execute(s, p).fetchall()
coll = dict(q("select id, coalesce(collectiveTitleHe,'') from book"))
title = dict(q("select id, title from book"))
def sbook(db, sid):
    r = q(f"select bookId from {db}.alt_toc_structure where id=?", (sid,)); return r[0][0] if r else None
res = collections.Counter(); books = collections.defaultdict(collections.Counter)
for line in open(tsv, encoding="utf-8"):
    t, kind, *rest = line.rstrip("\n").split("\t")
    if t.startswith("sqlite_stat") or t == "tocText": continue
    if kind == "changed":
        pk = ast.literal_eval(rest[0])
        if t == "alt_toc_entry": bid = q("select s.bookId from alt_toc_entry e join alt_toc_structure s on s.id=e.structureId where e.id=?", (pk["id"],))[0][0]
        elif t == "alt_toc_structure": bid = q("select bookId from alt_toc_structure where id=?", (pk["id"],))[0][0]
        elif t == "line_alt_toc": bid = q("select bookId from line where id=?", (pk["lineId"],))[0][0]
        else: bid = None
    else:
        row = ast.literal_eval(rest[0])
        db = "v1" if kind == "only_v1" else "main"
        if t == "alt_toc_entry": bid = sbook(db, row[1])
        elif t == "line_alt_toc": bid = q("select bookId from line where id=?", (row[0],))[0][0]
        elif t == "link_anchor":
            s, tg = q("select sourceBookId, targetBookId from link where id=?", (row[0],))[0]
            bid = tg; res[f"link_anchor src={coll[s]} tgt={coll[tg]} side={row[1]} charEnd={row[3]}"] += 1
        else: bid = None
    res[(t, kind, coll.get(bid, "?"))] += 1
    books[(t, kind)][bid] += 1
for k, v in sorted(res.items(), key=str): print(v, k)
for k, c in books.items(): print(k, "books:", len(c))
