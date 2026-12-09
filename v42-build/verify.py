"""usage: verify.py v1_split.db v2_split.db v42_release.db
Beit Yosef after the Sefaria phase + splitLineContent, v1 (main) vs v2 (fix), and v1 vs the published v42."""
import sqlite3, re, sys, zstandard
R = re.compile(r'(?<=[\[(])%(?=[א-ת])')
def open_ro(p): return sqlite3.connect(f'file:{p}?mode=ro', uri=True)
v1, v2, rel = map(open_ro, sys.argv[1:4])
d = zstandard.ZstdCompressionDict(rel.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
def t(c): return dec.decompress(c).decode() if isinstance(c, bytes) else c
def book(db): return db.execute("select id from book where title='בית יוסף'").fetchone()[0]
def lines(db):
    return {i: t(c) for i, c in db.execute('select l.id,c.content from line l join line_content c on c.id=l.id where l.bookId=?', (book(db),))}
def editions(db):
    out = {}
    for vid, vt in db.execute('select id,versionTitle from book_version where bookId=?', (book(db),)):
        rows = db.execute('select lineId,content from version_line where versionId=?', (vid,)).fetchall()
        full = [(l, t(c)) for l, c in rows if c is not None]
        out[vt] = (len(rows), len(full), sum(1 for _, c in full if R.search(c)), sum(len(c.encode()) for _, c in full))
    return out
L1, L2, LR = lines(v1), lines(v2), lines(rel)
print('book ids v1/v2/v42:', book(v1), book(v2), book(rel))
for n, L in (('v1', L1), ('v2', L2), ('v42', LR)):
    print(f'{n}: lines {len(L)}, lines with stray % {sum(1 for c in L.values() if R.search(c))}, stray % {sum(len(R.findall(c)) for c in L.values())}')
print('same line ids v1/v2:', L1.keys() == L2.keys(), ' v1/v42:', L1.keys() == LR.keys())
changed = [i for i in L1 if L1[i] != L2[i]]
print('v1->v2 changed lines:', len(changed), ' all == v1 with stray % removed:', all(L2[i] == R.sub('', L1[i]) for i in changed),
      ' removed %:', sum(len(R.findall(L1[i])) for i in changed))
print('v1 == v42 text for every Beit Yosef line:', all(L1[i] == LR.get(i) for i in L1))
for n, db in (('v1', v1), ('v2', v2), ('v42', rel)):
    for vt, (rows, full, pct, size) in editions(db).items():
        print(f'{n} edition {vt!r}: rows {rows}, stored in full {full} ({size} B), with stray % {pct}')
