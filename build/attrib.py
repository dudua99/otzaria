# usage: attrib.py v1.db v2.db cmp.tsv out_summary.tsv -- attribute every differing row (from cmpdb.py) to a book
import sqlite3, sys, ast, collections
a, b, tsv, out = sys.argv[1:5]
A = sqlite3.connect(f"file:{a}?mode=ro", uri=True); B = sqlite3.connect(f"file:{b}?mode=ro", uri=True)
def one(con, q, p):
    r = con.execute(q, p).fetchone(); return r
title = {}
def bt(bid):
    if bid not in title:
        r = one(B, "select title from book where id=?", (bid,)) or one(A, "select title from book where id=?", (bid,))
        title[bid] = r[0] if r else "?"
    return title[bid]
def line_book(lid):
    r = one(B, "select bookId from line where id=?", (lid,)) or one(A, "select bookId from line where id=?", (lid,))
    return r[0] if r else None
def link_books(kid):
    r = one(B, "select sourceBookId,targetBookId from link where id=?", (kid,)) or one(A, "select sourceBookId,targetBookId from link where id=?", (kid,))
    return f"{r[0]}->{r[1]}" if r else None
cols_cache = {}
def cols(t):
    if t not in cols_cache:
        cols_cache[t] = [r[1] for r in B.execute(f'pragma table_info("{t}")')]
    return cols_cache[t]
cnt = collections.Counter(); samples = collections.defaultdict(list)
for ln in open(tsv, encoding="utf-8"):
    p = ln.rstrip("\n").split("\t")
    t, kind = p[0], p[1]
    if kind == "changed":
        d = ast.literal_eval(p[2]); chg = ast.literal_eval(p[3]); key = d
    else:
        row = ast.literal_eval(p[2]); d = dict(zip(cols(t), row)); chg = None; key = d
    bk = None
    if "bookId" in d: bk = str(d["bookId"])
    elif t in ("book",) and "id" in d: bk = str(d["id"])
    elif t in ("line", "line_content") and "id" in d: bk = str(line_book(d["id"]))
    elif "lineId" in d: bk = str(line_book(d["lineId"]))
    elif "linkId" in d: bk = link_books(d["linkId"])
    elif t == "link" and "id" in d: bk = link_books(d["id"])
    if bk and "->" not in bk and bk != "None":
        bk = f"{bk} {bt(int(bk))}"
    elif bk and "->" in bk:
        s, g = bk.split("->"); bk = f"{s} {bt(int(s))} -> {g} {bt(int(g))}"
    what = ",".join(sorted(chg)) if chg else ""
    k = (t, kind, what, bk or "-")
    cnt[k] += 1
    if len(samples[k]) < 3: samples[k].append((key, chg))
with open(out, "w", encoding="utf-8") as f:
    f.write("table\tkind\tchanged_columns\tbook\trows\tsamples\n")
    for k, n in sorted(cnt.items(), key=lambda x: (x[0][0], -x[1])):
        f.write("\t".join(map(str, k)) + f"\t{n}\t{repr(samples[k])[:600]}\n")
print(len(cnt), "groups", sum(cnt.values()), "rows")
