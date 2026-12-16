import sqlite3, zstandard, re, html, sys, random
db = sqlite3.connect('file:/home/user/work/rel/seforim.db?mode=ro', uri=True)
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
def txt(lid):
    c = db.execute('select content from line_content where id=?', (lid,)).fetchone()
    c = c[0] if c else None
    t = dec.decompress(c).decode() if isinstance(c, bytes) else (c or '')
    return re.sub(r'\s+',' ',html.unescape(re.sub(r'<[^>]+>','',t)))
rows = db.execute("select l.id, sl.heRef, tl.heRef, l.targetLineId from link l join line sl on sl.id=l.sourceLineId join line tl on tl.id=l.targetLineId where l.sourceBookId=380 and l.targetBookId in (3842,3852,3861) and l.connectionTypeId=1").fetchall()
print(len(rows))
tur_mention = 0
for r in rows:
    t = txt(r[3])
    if re.search(r'טור|הטור|בטור|רבינו|ר"י|הרב|יעקב', t): tur_mention += 1
print('taz lines mentioning טור/הטור/רבינו etc:', tur_mention)
random.seed(7)
for r in random.sample(rows, 8):
    print('---', r[1], '->', r[2]); print('TAZ:', txt(r[3])[:300])

def heb(s):
    v={'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ל':30,'מ':40,'נ':50,'ס':60,'ע':70,'פ':80,'צ':90,'ק':100,'ר':200,'ש':300,'ת':400}
    return sum(v.get(ch,0) for ch in s)
match=nomark=mism=0; tur_word=0; ex=[]
for r in rows:
    t = txt(r[3]); seif = heb(r[1].split(',')[-1].strip())
    head = t[:60]
    m = re.search(r'ס(?:עי|י)?"?([א-ת]{0,2})"?([א-ת])[\s)]', head)
    if 'טור' in t[:80] or 'רבינו' in t[:80]: tur_word += 1
    m = re.search(r'\(?(?:ס(?:י|עיף)?\s?)([א-ת]{0,2})"([א-ת])\b', head)
    if m:
        n = heb(m.group(1)+m.group(2))
        if n == seif: match += 1
        else: mism += 1; ex.append((r[1], head))
    else: nomark += 1
print('lemma cites seif == Tur seif:', match, ' different:', mism, ' no seif marker:', nomark, ' Tur/Rabbeinu in first 80 chars:', tur_word)
for e in ex[:6]: print('  MISMATCH', e)
print('by target book:', db.execute("select targetBookId,count(*) from link where sourceBookId=380 and targetBookId in (3842,3852,3861) and connectionTypeId=1 group by 1").fetchall())
for r in rows:
    if r[2].startswith('הגהות'): print('---', r[1], '->', r[2]); print('   ', txt(r[3])[:200])
