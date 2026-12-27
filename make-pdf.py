# Builds /tmp/w/pdf/gen.html: the text of בראשית from library v44, one <h1>פרק X</h1> per chapter
# (Chromium turns the h1 headings into the PDF outline). Then: NODE_PATH=$(npm root -g) node mk.js
import sqlite3,os,re,zstandard,html
p=os.path.expanduser('~/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db')
c=sqlite3.connect('file:'+p+'?mode=ro',uri=True)
dz=zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(c.execute('select dict from zstd_dict').fetchone()[0]))
def txt(i):
    r=c.execute('select content from line_content where id=?',(i,)).fetchone()
    return re.sub(r'<[^>]+>','',dz.decompress(r[0],max_output_size=10**7).decode()) if r else ''
toc=c.execute("select t.text,l.lineIndex from tocEntry e join tocText t on t.id=e.textId join line l on l.id=e.lineId where e.bookId=1 and e.level=1 order by l.lineIndex").fetchall()
lines=c.execute("select id,lineIndex from line where bookId=1 order by lineIndex").fetchall()
out=['<html dir="rtl" lang="he"><head><meta charset="utf-8"><style>body{font-family:"Noto Serif Hebrew",serif;font-size:15pt;line-height:1.7} h1{page-break-before:always;font-size:20pt}</style></head><body>']
bounds=[t[1] for t in toc]+[10**9]
for k,(title,start) in enumerate(toc):
    out.append(f'<h1>{html.escape(title)}</h1>')
    for i,li in lines:
        if start<li<bounds[k+1]: out.append('<p>'+html.escape(txt(i))+'</p>')
out.append('</body></html>')
open('/tmp/w/pdf/gen.html','w').write('\n'.join(out))
