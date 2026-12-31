import sqlite3, re, zstandard, sys, collections
c=sqlite3.connect('/root/lib41/seforim.db')
d=zstandard.ZstdCompressionDict(c.execute("select dict from zstd_dict").fetchone()[0])
dec=zstandard.ZstdDecompressor(dict_data=d)
tag=re.compile(r'<[^>]+>'); marks=re.compile('[\u0591-\u05C7]')
word=re.compile('[\u05D0-\u05EA\u0591-\u05C7]+')
var=collections.defaultdict(set); n=0
for (blob,) in c.execute("select content from line_content"):
    try: t=dec.decompress(blob).decode('utf-8','ignore')
    except Exception: continue
    for w in word.findall(tag.sub(' ',t)):
        if marks.search(w): var[marks.sub('',w)].add(w)
    n+=1
with open('/root/vocab/variants.tsv','w') as f:
    for k,v in var.items(): f.write(f'{k}\t{len(v)}\n')
print('lines',n,'plain words with marked forms',len(var),'marked forms',sum(len(v) for v in var.values()))
