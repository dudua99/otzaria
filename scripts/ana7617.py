"""lib7617 analysis (before compressLineContent). usage: ana7617.py v1.db v2.db sim.tsv v2-build.log outdir
Per changed line_content row: every difference must be inside an anchor (visible text identical);
classify anchors linked/stripped per book; validate every inline-link (title unique, index -> line, ref == heRef);
compare targets with the offline simulation (sidecar line ids)."""
import sqlite3, sys, re, collections, urllib.parse, html, zstandard
v1, v2, sim, blog, out = sys.argv[1:6]
con = sqlite3.connect(f"file:{v1}?mode=ro", uri=True); con.execute(f"ATTACH 'file:{v2}?mode=ro' AS b")
q = lambda s, p=(): con.execute(s, p).fetchall()
DEC = {}
for schema in ("main", "b"):
    for did, d in q(f"select id, dict from {schema}.zstd_dict"):
        zd = zstandard.ZstdCompressionDict(d); DEC[zd.dict_id()] = zstandard.ZstdDecompressor(dict_data=zd)
def dec(v):
    if v is None or isinstance(v, str): return v
    fid = zstandard.get_frame_parameters(v).dict_id
    return DEC[fid].decompress(v).decode("utf-8")
TAG = re.compile(r'<[^>]*>')
def visible(s): return TAG.sub('', s)
OPEN = re.compile(r'<a\b[^>]*>', re.I)
rows = q("""select l.id, l.bookId, l.lineIndex, a.content, c.content from main.line l
  join main.line_content a on a.id=l.id join b.line_content c on c.id=l.id where a.content <> c.content""")
books = dict(q("select id, title from b.book"))
titles = collections.Counter(t for t in books.values())
per = collections.defaultdict(lambda: collections.Counter()); bad = []; links = []
rows = [(lid, bid, li, dec(a), dec(c)) for lid, bid, li, a, c in rows]
for lid, bid, li, a, c in rows:
    if visible(a) != visible(c): bad.append((lid, 'visible text differs'))
    na = len([m for m in OPEN.finditer(a) if 'data-ref' in m.group(0) or 'href="/' in m.group(0)])
    nl = [m.group(0) for m in OPEN.finditer(c) if 'otzaria://inline-link' in m.group(0)]
    left = [m.group(0) for m in OPEN.finditer(c) if 'data-ref' in m.group(0) or 'href="/' in m.group(0)]
    if left: bad.append((lid, 'sefaria anchor left'))
    per[bid]['lines'] += 1; per[bid]['anchors_v1'] += na; per[bid]['linked'] += len(nl); per[bid]['stripped'] += na - len(nl)
    for t in nl:
        href = html.unescape(re.search(r'href="([^"]*)"', t).group(1)); u = urllib.parse.urlparse(href); p = urllib.parse.parse_qs(u.query)
        title = p['path'][0][:-4] if p['path'][0].endswith('.txt') else None; idx = int(p['index'][0]); ref = p.get('ref', [None])[0]
        links.append((lid, bid, title, idx, ref))
# validate links
tgt = {}
for lid, bid, title, idx, ref in links:
    ids = [k for k, v in books.items() if v == title]
    if len(ids) != 1: bad.append((lid, f'title not unique/missing: {title} n={len(ids)}')); continue
    r = q("select id, heRef from b.line where bookId=? and lineIndex=?", (ids[0], idx - 1))
    if not r: bad.append((lid, f'no line {title}#{idx}')); continue
    if ref is not None and r[0][1] != ref: bad.append((lid, f'ref mismatch {ref} vs {r[0][1]}'))
    tgt.setdefault(lid, []).append((ids[0], r[0][0]))
# simulation compare (linked target line ids, multiset per source book)
simt = collections.Counter(); sims = collections.Counter()
for l in open(sim, encoding='utf-8'):
    k, kind, ref, tl, path = l.rstrip('\n').split('\t')
    if k == 'MEY_AVOT': continue
    if tl: simt[int(tl)] += 1
    else: sims[k] += 1
got = collections.Counter(t[1] for v in tgt.values() for t in v)
o = open(f"{out}/per_book.tsv", "w"); o.write("bookId\ttitle\tlines_changed\tanchors_v1\tlinked\tstripped\n")
for bid, c in sorted(per.items()): o.write(f"{bid}\t{books.get(bid)}\t{c['lines']}\t{c['anchors_v1']}\t{c['linked']}\t{c['stripped']}\n")
o.close()
o = open(f"{out}/stripped_refs.tsv", "w"); o.write("lineId\tref\n")
for l in open(blog, encoding='utf-8', errors='replace'):
    m = re.search(r"Inline Sefaria ref stripped: line (\d+) ref '(.*)'$", l.rstrip())
    if m: o.write(f"{m.group(1)}\t{m.group(2)}\n")
o.close()
o = open(f"{out}/links.tsv", "w"); o.write("sourceLineId\tsourceBookId\ttargetTitle\tindex1\ttargetLineId\n")
for lid, bid, title, idx, ref in links:
    t = dict(tgt.get(lid, [])) ; o.write(f"{lid}\t{bid}\t{title}\t{idx}\t{';'.join(str(x[1]) for x in tgt.get(lid, []))}\n")
o.close()
print("changed line_content rows:", len(rows)); print("per book:", {b: dict(c) for b, c in per.items()})
print("links:", len(links), "stripped:", sum(c['stripped'] for c in per.values()))
print("problems:", len(bad), bad[:10])
# version_line: rows that differ between v1 and v2
vrows = q("""select a.versionId, a.lineId, a.content, c.content, l.bookId from main.version_line a join b.version_line c
  on c.versionId=a.versionId and c.lineId=a.lineId join main.line l on l.id=a.lineId where a.content is not c.content""")
vo = open(f"{out}/version_line_changes.tsv", "w"); vo.write("versionId\tlineId\tbookId\tv1\tv2\tvisible_equal\tanchors_left\n")
for vid, lid, a, c, bid in vrows:
    a, c = dec(a), dec(c)
    ok = a is not None and c is not None and visible(a) == visible(c)
    left = c is not None and bool([m for m in OPEN.finditer(c) if 'data-ref' in m.group(0) or 'href="/' in m.group(0)])
    vo.write(f"{vid}\t{lid}\t{bid}\t{'NULL' if a is None else 'text'}\t{'NULL' if c is None else 'text'}\t{ok}\t{left}\n")
    if not ok or left: bad.append((lid, f'version {vid} row: v1 {a is None} v2 {c is None} visible_equal {ok} left {left}'))
vo.close()
print("version_line rows changed:", len(vrows))
print("problems after version check:", len(bad), bad[:10])
print("targets equal to offline simulation (multiset of line ids):", got == simt, "sim linked", sum(simt.values()), "got", sum(got.values()))
