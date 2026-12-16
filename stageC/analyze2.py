"""usage: analyze2.py cmp.tsv orig_book.txt fixed_book.txt v1.db  -> prints a report; exit 1 if anything unexpected"""
import ast, sys, re, collections, sqlite3
cmp, orig, fixed, v1 = sys.argv[1:5]
BOOK = 6016
strip = lambda s: re.sub(r"<[^>]*>", "", s)
R = collections.defaultdict(lambda: {"only_v1": [], "only_v2": [], "changed": []})
for l in open(cmp, encoding="utf-8"):
    t, kind, *rest = l.rstrip("\n").split("\t")
    R[t][kind].append(tuple(ast.literal_eval(x) for x in rest) if kind == "changed" else ast.literal_eval(rest[0]))
bad = []
ol = open(orig, encoding="utf-8").read().split("\n"); fl = open(fixed, encoding="utf-8").read().split("\n")
changed_file = [i for i in range(len(ol)) if ol[i] != fl[i]]
# line: (id, bookId, lineIndex, heRef, tocEntryId, charCount)
o = {(r[1], r[2]): r for r in R["line"]["only_v1"]}; n = {(r[1], r[2]): r for r in R["line"]["only_v2"]}
if set(o) != set(n): bad.append("line keys differ")
if {k[0] for k in o} != {BOOK}: bad.append(f"line books {set(k[0] for k in o)}")
for k in o:
    if o[k][3:] != n[k][3:]: bad.append(f"line {k} non-id cols differ {o[k]} {n[k]}")
lid = {o[k][0]: n[k][0] for k in o}
idx_of = {o[k][0]: k[1] for k in o}
print(f"line: {len(o)} rows re-keyed, all bookId {BOOK}; heRef/tocEntryId/charCount identical: {not any('non-id' in b for b in bad)}; new ids {min(lid.values())}..{max(lid.values())}")
# line_content
oc = dict(R["line_content"]["only_v1"]); nc = dict(R["line_content"]["only_v2"])
if set(oc) != set(lid) or set(nc) != set(lid.values()): bad.append("line_content ids != re-keyed line ids")
file_match = 0; strip_eq = 0; idxs = []
for a_id, b_id in lid.items():
    a, b = oc[a_id], nc[b_id]
    strip_eq += strip(a) == strip(b)
    i = idx_of[a_id]; idxs.append(i)
    file_match += (i < len(ol) and ol[i] == a and fl[i] == b)
print(f"line_content: {len(oc)} rows; stripped text identical {strip_eq}/{len(oc)}; old/new == book file line[lineIndex] before/after fix {file_match}/{len(oc)}")
print(f"  lineIndex set == the 336 changed file lines: {sorted(idxs) == changed_file}")
if strip_eq != len(oc) or file_match != len(oc) or sorted(idxs) != changed_file: bad.append("line_content mismatch")
# line_toc (lineId, tocEntryId)
ot = dict(R["line_toc"]["only_v1"]); nt = dict(R["line_toc"]["only_v2"])
ok = set(ot) == set(lid) and all(nt.get(lid[a]) == ot[a] for a in ot)
print(f"line_toc: {len(ot)} rows, same tocEntryId under the new line id: {ok}"); ok or bad.append("line_toc")
# link (id, srcBook, tgtBook, srcLine, tgtLine, tgtLineIndex, tgtBookOrder, connType, baseProv)
m = lambda x: lid.get(x, x)
ok_ = {r[0]: r for r in R["link"]["only_v1"]}; nk = {r[0]: r for r in R["link"]["only_v2"]}
key = lambda r, f: (r[1], r[2], f(r[3]), f(r[4]), r[5], r[6], r[7], r[8])
nkey = collections.defaultdict(list)
for r in nk.values(): nkey[key(r, lambda x: x)].append(r[0])
linkmap = {}
for r in ok_.values():
    k = key(r, m); c = nkey.get(k)
    if not c: bad.append(f"link {r} has no v2 counterpart"); continue
    linkmap[r[0]] = c.pop(0)
touch = all(r[3] in lid or r[4] in lid for r in ok_.values())
pairs = collections.Counter((r[1], r[2]) for r in ok_.values())
print(f"link: {len(ok_)} rows re-keyed; every one touches a re-keyed line: {touch}; same row after id remap: {len(linkmap)}/{len(ok_)}; (srcBook,tgtBook): {dict(pairs)}")
if not touch: bad.append("link not touching")
# link_range (linkId, side, endLineId, endLineIndex)
orr = R["link_range"]["only_v1"]; nr = set(R["link_range"]["only_v2"])
ok = all((linkmap.get(r[0]), r[1], m(r[2]), r[3]) in nr for r in orr) and len(orr) == len(nr)
print(f"link_range: {len(orr)} rows, same after link/line id remap: {ok}"); ok or bad.append("link_range")
oc2 = R["link_coverage"]["only_v1"]; nc2 = set(R["link_coverage"]["only_v2"])
ok = all((m(r[0]), linkmap.get(r[1]), r[2]) in nc2 for r in oc2) and len(oc2) == len(nc2)
print(f"link_coverage: {len(oc2)} rows, same after remap: {ok}"); ok or bad.append("link_coverage")
for t, d in R.items():
    if t in ("line", "line_content", "line_toc", "link", "link_range", "link_coverage", "sqlite_stat4"): continue
    for kind, rows in d.items():
        for r in rows:
            if t == "book" and r[0] == {"id": BOOK} and set(r[1]) == {"contentHash"}: print(f"book {BOOK}: contentHash {r[1]['contentHash']}"); continue
            if t == "schema_meta" and r[0] == {"key": "db_version"}: print(f"schema_meta db_version {r[1]['value']}"); continue
            bad.append(f"UNEXPECTED {t} {kind} {r}")
s1 = R["sqlite_stat4"]
print(f"sqlite_stat4: {len(s1['only_v1'])}/{len(s1['only_v2'])} ANALYZE sample rows differ (indexes: {sorted({r[0]+'.'+r[1] for r in s1['only_v1']})})")
con = sqlite3.connect(f"file:{v1}?mode=ro", uri=True)
tot = con.execute("select count(*) from line where bookId=?", (BOOK,)).fetchone()[0]
print(f"book {BOOK} lines in v1: {tot}; kept their id: {tot - len(o)}")
print("UNEXPECTED:", bad if bad else "none")
sys.exit(1 if bad else 0)
