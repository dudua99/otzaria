import sqlite3, zstandard, re, json, random, sys
db = sqlite3.connect('/tmp/w/lib/seforim.db')
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0])
dec = zstandard.ZstdDecompressor(dict_data=d)
tag = re.compile(r'<[^>]+>'); marks = re.compile('[\u0591-\u05C7]')
random.seed(8533)
# books with many lines
books = [r for r in db.execute('select b.id, b.title from book b where (select count(*) from line l where l.bookId=b.id) > 3000')]
random.shuffle(books)
def text(bid):
    for (c,) in db.execute('select lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex', (bid,)):
        if isinstance(c, bytes):
            try: c = dec.decompress(c).decode('utf-8')
            except Exception: c = c.decode('utf-8', 'replace')
        c = marks.sub('', tag.sub(' ', c)).split()
        yield from c
def pages(bid, n, width=70, lines=35):
    out, line, page = [], '', []
    for w in text(bid):
        if len(line) + len(w) + 1 > width:
            page.append(line); line = ''
            if len(page) == lines:
                out.append('\n'.join(page)); page = []
                if len(out) == n: return out
        line = (line + ' ' + w).strip()
    if page: out.append('\n'.join(page))
    return out
total = int(sys.argv[1]); per = 300
with open(f'/tmp/w/corpus/pages{total}.jsonl', 'w') as f:
    got = 0
    for bid, title in books:
        ps = pages(bid, min(per, total - got))
        if len(ps) < 50: continue
        f.write(json.dumps({'title': title, 'path': f'C:/pdfs/book{bid}.pdf', 'pages': ps}, ensure_ascii=False) + '\n')
        got += len(ps)
        if got >= total: break
print(total, got)
