# Re-encode every line_content frame with variants; reports total bytes per variant.
import sqlite3, sys, zstandard as z, time
db = sqlite3.connect('file:%s?mode=ro' % sys.argv[1], uri=True)
step = int(sys.argv[2]) if len(sys.argv)>2 else 1
dictb = db.execute('select dict from zstd_dict').fetchone()[0]
d = z.ZstdCompressionDict(dictb)
dec = z.ZstdDecompressor(dict_data=d)
print('dict id', d.dict_id(), 'size', len(dictb))
levels = [int(x) for x in (sys.argv[3].split(',') if len(sys.argv)>3 else ['3','19'])]
comps = {}
for lv in levels:
    comps['L%d' % lv] = z.ZstdCompressor(level=lv, dict_data=d)
    comps['L%d-bare' % lv] = z.ZstdCompressor(level=lv, dict_data=d, write_content_size=False, write_dict_id=False)
tot = {k:0 for k in comps}; raw=0; cur=0; n=0; nodict_raw_rows=0
t=time.time()
for (rid, c) in db.execute('select id, content from line_content where id %% %d = 0' % step):
    r = dec.decompress(c, max_output_size=16<<20)
    n+=1; raw+=len(r); cur+=len(c)
    for k,cc in comps.items():
        b = cc.compress(r)
        if k.endswith('bare'): b = b[4:]   # magicless: drop the 4-byte magic
        tot[k]+=len(b)
print('rows',n,'raw',raw,'current',cur, 'secs', round(time.time()-t))
for k,v in tot.items(): print(k, v, '%.1f%%' % (100.0*v/cur))
