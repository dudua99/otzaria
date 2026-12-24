import sys, time, zstandard as z
"""zs.py LEVEL FILE... -> compressed size of the concatenation (zstd, 4 threads, streaming), seconds"""
lvl = int(sys.argv[1]); t = time.time()
p = z.ZstdCompressionParameters.from_level(lvl, threads=4)
c = z.ZstdCompressor(compression_params=p); n = 0
class W:
    def write(self, b):
        global n; n += len(b); return len(b)
    def flush(self): pass
with c.stream_writer(W(), closefd=False) as w:
    for fn in sys.argv[2:]:
        with open(fn, 'rb') as f:
            while True:
                b = f.read(1 << 24)
                if not b: break
                w.write(b)
print(lvl, ' '.join(sys.argv[2:]), n, round(time.time() - t, 1), flush=True)
