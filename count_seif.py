import sqlite3, re, sys, zstandard, collections
db = sqlite3.connect(sys.argv[1])
dicts = {}
for (d,) in db.execute("SELECT dict FROM zstd_dict"):
    zd = zstandard.ZstdCompressionDict(d)
    dicts[zd.dict_id()] = zstandard.ZstdDecompressor(dict_data=zd)
plain = zstandard.ZstdDecompressor()
def text(v):
    if v is None: return None
    if isinstance(v, str): return v
    did = zstandard.get_frame_parameters(v).dict_id
    return (dicts[did] if did else plain).decompress(v, max_output_size=16<<20).decode('utf-8')
opening = re.compile(r'^(?:\s|<[^>]*>)*\(([^()\s]+)\)')
rows = db.execute("""
SELECT s.bookId, (SELECT title FROM book WHERE id=s.bookId), l.lineIndex, t.text, c.content
FROM alt_toc_structure s JOIN alt_toc_entry e ON e.structureId=s.id JOIN tocText t ON t.id=e.textId JOIN line l ON l.id=e.lineId
LEFT JOIN line_content c ON c.id=l.id
WHERE s.key='Seifim' AND e.hasChildren=0 AND NOT EXISTS (SELECT 1 FROM book_base_text bb WHERE bb.bookId=s.bookId)""").fetchall()
stat = collections.Counter(); samples = collections.defaultdict(list)
for b, title, li, label, content in rows:
    line = text(content)
    if not label.startswith('סעיף '):
        stat[(title,'label-not-seif')] += 1; continue
    want = label[len('סעיף '):].strip()
    m = opening.match(line or '')
    tok = m.group(1) if m else None
    if tok == want: k = 'match'
    elif tok is not None and re.sub("['\u05f3\u2019\u0027]", '', tok) == re.sub("['\u05f3\u2019]", '', want): k = 'geresh-only-diff'
    elif tok is not None: k = 'other-token'
    else: k = 'no-bracket'
    stat[(title,k)] += 1
    if len(samples[(title,k)]) < 6: samples[(title,k)].append((li, label, (line or '')[:90]))
for k,v in sorted(stat.items()): print(k, v)
for k,v in samples.items():
    if k[1] != 'match':
        print('==', k)
        for s in v: print('  ', s)
