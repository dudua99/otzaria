import sqlite3, zstandard, re, html
db = sqlite3.connect('file:/home/user/work/rel/seforim.db?mode=ro', uri=True)
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
def txt(lid):
    c = db.execute('select content from line_content where id=?', (lid,)).fetchone(); c = c[0] if c else None
    t = dec.decompress(c).decode() if isinstance(c, bytes) else (c or '')
    return re.sub(r'\s+',' ',html.unescape(re.sub(r'<[^>]+>','',t)))
linked = {r[0] for r in db.execute("select targetLineId from link where sourceBookId=380 and targetBookId=3842 and connectionTypeId=1")}
TUR = re.compile(r'טור|רבינו|ב"י|בב"י|בית יוסף|הב"י|בהשמטות|ד"מ')
def lemma(t):
    m = re.match(r'\s*[\(\[]([^\)\]]{0,120})[\)\]]', t); return m.group(1) if m else t[:60]
a=[0,0]; b=[0,0]
for (lid,) in db.execute("select id from line where bookId=3842"):
    t = txt(lid)
    if not t.strip(): continue
    hit = bool(TUR.search(lemma(t)))
    if lid in linked: a[0]+=1; a[1]+=hit
    else: b[0]+=1; b[1]+=hit
print(f"Taz CM lines linked from the Tur: {a[0]}, lemma mentions Tur/רבינו/ב\"י/השמטות: {a[1]} ({100*a[1]/a[0]:.0f}%)")
print(f"Taz CM lines NOT linked from the Tur: {b[0]}, lemma mentions: {b[1]} ({100*b[1]/b[0]:.0f}%)")
# also: how many of the Tur-linked Taz lines also have a COMMENTARY link from SA CM
print('Tur-linked Taz lines that ALSO have an SA CM commentary link:', db.execute(f"select count(distinct targetLineId) from link where sourceBookId=385 and targetBookId=3842 and connectionTypeId=1 and targetLineId in ({','.join(map(str,linked))})").fetchone()[0], 'of', len(linked))
