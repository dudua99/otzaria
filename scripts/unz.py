import sys, zstandard
d=zstandard.ZstdDecompressor()
with open(sys.argv[1],'wb') as o:
    class Cat:
        def __init__(s,fs): s.fs=[open(f,'rb') for f in fs]; s.i=0
        def read(s,n):
            while s.i<len(s.fs):
                b=s.fs[s.i].read(n)
                if b: return b
                s.i+=1
            return b''
    d.copy_stream(Cat(sys.argv[2:]),o)
