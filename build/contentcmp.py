# usage: contentcmp.py a.db b.db out.tsv -- compare zstd-compressed text columns by decoded text
# tables: line_content(id,content), version_line(versionId,lineId,content), line_note(lineId,noteIndex,body + other cols)
import sqlite3, sys, zstandard
a, b, out = sys.argv[1:4]
def opendb(p):
    c = sqlite3.connect(f"file:{p}?mode=ro", uri=True)
    if not c.execute("select 1 from sqlite_master where name='zstd_dict'").fetchone():
        return c, (lambda x: x)
    d = c.execute("select dict from zstd_dict").fetchone()[0]
    dd = zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(d))
    return c, (lambda x: dd.decompress(x).decode("utf-8") if isinstance(x, bytes) else x)
A, da = opendb(a); B, db = opendb(b)
specs = [("line_content", ["id"], "content", []), ("version_line", ["versionId", "lineId"], "content", ["charCount"]),
         ("line_note", ["lineId", "noteIndex"], "body", ["charPos", "hasMarker"])]
f = open(out, "w", encoding="utf-8")
for t, pk, col, other in specs:
    sel = f'select {",".join(pk + [col] + other)} from "{t}" order by {",".join(pk)}'
    ia, ib = A.execute(sel), B.execute(sel)
    ra, rb = next(ia, None), next(ib, None)
    n = bytesdiff = textdiff = oa = ob = 0
    k = len(pk)
    while ra is not None or rb is not None:
        if rb is None or (ra is not None and ra[:k] < rb[:k]):
            oa += 1; f.write(f"{t}\tonly_v1\t{ra[:k]!r}\t{da(ra[k])!r}\n"); ra = next(ia, None); continue
        if ra is None or rb[:k] < ra[:k]:
            ob += 1; f.write(f"{t}\tonly_v2\t{rb[:k]!r}\t{db(rb[k])!r}\n"); rb = next(ib, None); continue
        n += 1
        if ra[k:] != rb[k:]:
            bytesdiff += 1
            ta, tb = da(ra[k]), db(rb[k])
            if ta != tb or ra[k+1:] != rb[k+1:]:
                textdiff += 1
                f.write(f"{t}\tchanged\t{dict(zip(pk, ra[:k]))!r}\t{ {col: (ta, tb), **{o: (ra[k+1+i], rb[k+1+i]) for i, o in enumerate(other) if ra[k+1+i] != rb[k+1+i]}}!r}\n")
        ra, rb = next(ia, None), next(ib, None)
    print(f"{t}\tcommon {n}\tonly_v1 {oa}\tonly_v2 {ob}\tbytes_differ {bytesdiff}\ttext_or_cols_differ {textdiff}", flush=True)
