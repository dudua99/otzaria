import sys, zstandard, hashlib
d = zstandard.ZstdDecompressor()
h = hashlib.sha256()
class Cat:
    def __init__(s, fs): s.fs=[open(f,'rb') for f in fs]; s.i=0
    def read(s, n=-1):
        while s.i < len(s.fs):
            b = s.fs[s.i].read(n)
            if b: return b
            s.i += 1
        return b''
with open(sys.argv[1],'wb') as o:
    r = d.stream_reader(Cat(sys.argv[2:]), read_size=1<<22)
    while True:
        b = r.read(1<<24)
        if not b: break
        h.update(b); o.write(b)
print(h.hexdigest())
