import zstandard, sys
d=zstandard.ZstdDecompressor()
class Cat:
    def __init__(s,fs): s.fs=[open(f,'rb') for f in fs]
    def read(s,n=-1):
        while s.fs:
            b=s.fs[0].read(n)
            if b: return b
            s.fs.pop(0)
        return b''
with open('seforim.db','wb') as o:
    d.copy_stream(Cat(sys.argv[1:]),o,read_size=1<<22,write_size=1<<22)
print('ok')
