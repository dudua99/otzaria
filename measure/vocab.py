import sqlite3, re, zstandard, sys, json
c=sqlite3.connect('/root/lib41/seforim.db')
d=zstandard.ZstdCompressionDict(c.execute("select dict from zstd_dict").fetchone()[0])
dec=zstandard.ZstdDecompressor(dict_data=d)
tag=re.compile(r'<[^>]+>'); marks=re.compile('[\u0591-\u05C7]')
word=re.compile('[\u05D0-\u05EA]+')
vocab=set(); n=0
for (blob,) in c.execute("select content from line_content"):
    try: t=dec.decompress(blob).decode('utf-8','ignore')
    except Exception:
        try: t=zstandard.ZstdDecompressor().decompress(blob).decode('utf-8','ignore')
        except Exception: continue
    t=marks.sub('',tag.sub(' ',t))
    vocab.update(word.findall(t)); n+=1
    if n%1000000==0: print(n,len(vocab),file=sys.stderr,flush=True)
open('/root/vocab/vocab.txt','w').write('\n'.join(sorted(vocab)))
print('lines',n,'vocab',len(vocab))
