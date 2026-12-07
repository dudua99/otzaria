import ast, sqlite3, sys, re, collections
diff, db, out, sefdiff = sys.argv[1:5]
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
cc, ct, vl = {}, {}, {}
for l in open(diff):
    p = l.rstrip("\n").split("\t")
    if p[1] != "changed": continue
    pk = ast.literal_eval(p[2]); ch = ast.literal_eval(p[3])
    if p[0] == "line": assert set(ch) == {"charCount"}, ch; cc[pk["id"]] = ch["charCount"]
    if p[0] == "line_content": assert set(ch) == {"content"}; ct[pk["id"]] = ch["content"]
    if p[0] == "version_line": vl[pk["lineId"]] = (pk["versionId"], ch["content"][1])
sef = {ast.literal_eval(l.split("\t")[2])["id"] for l in open(sefdiff)}
assert set(cc) == set(ct) == set(vl) == sef, "id sets differ"
rx = re.compile(r"(?<=[\[(])%(?=[א-ת])")
rows = []; bad = 0; vbad = 0
for lid in cc:
    a, b = ct[lid]
    if rx.sub("", a) != b: bad += 1
    if vl[lid][1] != a: vbad += 1   # edition copy == the v1 (uncleaned) text?
    bid, idx, ref = con.execute("select bookId,lineIndex,heRef from line where id=?", (lid,)).fetchone()
    ex = []
    for m in rx.finditer(a):
        s = re.sub(r"<[^>]+>", "", a[max(0, m.start()-80):m.start()+50]); j = s.find("%")
        ex.append(s[max(0, j-12):j+14])
    rows.append((idx, lid, bid, ref, a.count("%") - b.count("%"), cc[lid], vl[lid][0], ex))
rows.sort()
print("lines", len(rows), "percent", sum(r[4] for r in rows), "books", {r[2] for r in rows},
      "not-regex", bad, "edition copy != v1 text", vbad,
      collections.Counter(r[3].split(",")[1].strip() for r in rows), collections.Counter(r[6] for r in rows))
with open(out, "w") as f:
    f.write("| # | line id | lineIndex | heRef | '%' removed | charCount v1→v2 | version_line (v2 adds the raw text) | before (excerpt per marker; after = the same without the '%') |\n|---|---|---|---|---|---|---|---|\n")
    for n, (idx, lid, bid, ref, k, c, v, ex) in enumerate(rows, 1):
        exs = " · ".join("`" + e.replace("|", "\\|").replace("`", "'") + "`" for e in ex)
        f.write(f"| {n} | {lid} | {idx} | {ref} | {k} | {c[0]}→{c[1]} | {v} | {exs} |\n")
